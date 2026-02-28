FROM debian:13
#  sha256:3615a749858a1cba49b408fb49c37093db813321355a9ab7c1f9f4836341e9db

RUN apt update && apt -y install git python3-venv qt5-qmake qtbase5-dev

RUN git clone https://github.com/tmagik/gui_tool -b pkg_resources_hack

WORKDIR gui_tool

RUN python3 -m venv genv

# work around a license failure confirmation check
# https://stackoverflow.com/questions/66546886/pip-install-stuck-on-preparing-wheel-metadata-when-trying-to-install-pyqt5
RUN . genv/bin/activate && pip3 install pyqt5 --config-settings --confirm-license= --verbose
RUN . genv/bin/activate && pip3 install .
