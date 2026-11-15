{%- from tpldir ~ "/map.jinja" import mysql with context %}

{% if grains['os_family'] == 'Debian' %}
mysqlclient-build-tools:
  pkg.installed:
    - pkgs:
      - build-essential
      - pkgconf

mysqlclient-dev-pkg:
  pkg.installed:
    - pkgs:
      - libmariadb-dev
{% elif grains['os_family'] == 'Suse' %}
mysqlclient-build-tools:
  pkg.installed:
    - pkgs:
      - gcc
      - make
      - pkgconf-pkg-config

mysqlclient-dev-pkg:
  pkg.installed:
    - pkgs:
      - libmariadb-devel
{% else %}
# Fedora, CentOS, AlmaLinux, Rocky, Amazon Linux, ...
mysqlclient-build-tools:
  pkg.installed:
    - pkgs:
      - gcc
      - make
      - pkgconf-pkg-config

mysqlclient-dev-pkg:
  pkg.installed:
    - pkgs:
        - mariadb-connector-c-devel
        # In Fedora this became an alias for mariadb-devel.
{% endif %}

mysqlclient-pip-pkg-installed:
  pip.installed:
    - name: mysqlclient
    - reload_modules: true
    - required:
        - pkg: mysqlclient-build-tools
        - pkg: mysqlclient-dev-pkg
{# ## The above replaces the installation of mysql.pythonpkg
   ##
   ## On current distributions with the requirement to install saltext-mysql,
   ## using the mysqlclient pip package that includes the C compiler dependency
   ## is the only thing that consistently works.
   ##
   ## Maybe in the future the pure Python implementation PyMySQL will play nice 
   ## again with saltext-mysql. At that point, consider reintroducing this
   ## functionality. The alternative should be to clean-up all the mysql.python
   ## configuration.
# mysql_python:
#   pkg.installed:
#     - name: {{ mysql.pythonpkg }}
#     - reload_modules: true
#}

saltext-mysql-pip-pkg-installed:
  pip.installed:
    - name: saltext-mysql
    - reload_modules: true
    - required:
        - pkg: mysqlclient-pip-pkg-installed
