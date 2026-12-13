"""Check the Higman extension independently of its generated row proof."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_higman as gen  # noqa: E402
from finite_poset_search import PROPERTIES, decoration_values  # noqa: E402


def test_higman_extension():
    assert gen.generate() == gen.OUTPUT.read_text()
    down = tuple(gen.blocks.encode(gen.blocks.build_higman()).rows)
    (_, _, _, core), = gen.finite.reduced.components(down)
    extension = gen.extension(core)
    assert (len(down), len(core), len(extension)) == (161, 97, 146)
    (_, _, _, reduced), = gen.finite.reduced.components(extension)
    assert core == reduced
    for key, value in decoration_values(extension).items():
        assert value == bool(gen.WORD & (1 << PROPERTIES.index(key)))
