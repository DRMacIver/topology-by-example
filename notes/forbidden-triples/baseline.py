"""Read the inputs to the original search, before the resulting clauses were published."""

from contextlib import contextmanager
from pathlib import Path
import subprocess
import tarfile
from tempfile import TemporaryDirectory

from topology_by_example.content import load_content

REVISION = "da64afa008eb2d7b49fa74125888501e4e11dec1"
ROOT = Path(__file__).resolve().parents[2]
CATALOGUE = "notes/open-problems-survey/catalogue.json"
SOLUTIONS = "data/open-problems/solutions"
PROBLEMS = "lean/TopologyByExample/OpenProblems"


def add_baseline(parser):
    parser.add_argument("--baseline", type=Path, metavar="ROOT",
                        help=f"existing checkout of {REVISION} (default: extract from Git)")


@contextmanager
def baseline(path, *, catalogue=False):
    """Never feed the published theorems back into their own reconstruction."""
    if path is not None:
        yield load_content(path / "content"), path
        return
    paths = ["content"]
    if catalogue:
        paths.extend([CATALOGUE, SOLUTIONS, PROBLEMS + "/FrontierMined", PROBLEMS + "/*.lean"])
    with TemporaryDirectory() as temp:
        root = Path(temp)
        archive = root / "source.tar"
        subprocess.run(["git", "archive", "-o", str(archive), REVISION, "--", *paths],
                       cwd=ROOT, check=True)
        with tarfile.open(archive) as source:
            source.extractall(root, filter="data")
        yield load_content(root / "content"), root
