from setuptools import setup
from setuptools.dist import Distribution


class MelonDistribution(Distribution):
    # NOTE:
    # setuptools usually only looks for setup.cfg by name; Here we are pointing it
    # to melon.cfg which is our setup config file for melon neural network.
    def parse_config_files(self, filenames=None, ignore_option_errors=False):
        super().parse_config_files(
            ["melon.cfg", "pyproject.toml"], ignore_option_errors
        )


setup(distclass=MelonDistribution)
