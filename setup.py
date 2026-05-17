from setuptools import setup, find_packages

setup(
    name="recon47",
    version="1.0.0",
    author="Forhad",
    description="Recon47 - Automated Reconnaissance and Vulnerability Scanner",
    long_description=open("README.md", encoding="utf-8").read(),
    long_description_content_type="text/markdown",
    packages=find_packages(),
    include_package_data=True,
    package_data={
        "recon47": ["data/*.txt", "report/templates/*.j2", "report/static/*"],
    },
    install_requires=[
        "typer[all]>=0.12.0",
        "rich>=13.7.0",
        "httpx>=0.27.0",
        "beautifulsoup4>=4.12.0",
        "dnspython>=2.6.0",
        "jinja2>=3.1.0",
        "python-dateutil>=2.9.0",
        "validators>=0.28.0",
    ],
    entry_points={"console_scripts": ["recon47=recon47.cli:app"]},
    python_requires=">=3.10",
)
