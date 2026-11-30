"""The layered layout of implication diagrams (``site/dag.py``), on small synthetic graphs."""

from __future__ import annotations

import re

import pytest

from topology_by_example.site.dag import (
    EdgeInfo,
    NodeInfo,
    Style,
    assign_layers,
    layout,
    render_svg,
    text_width,
    transitive_reduction,
    wrap_label,
)

#: a small hierarchy: a => b => c, a => d, e => d, and f alone
NODES = ["a", "b", "c", "d", "e", "f"]
EDGES = [("a", "b"), ("b", "c"), ("a", "d"), ("e", "d")]
LABELS = {"a": "Alpha", "b": "Beta", "c": "Gamma", "d": "Delta", "e": "Epsilon", "f": "Phi"}


def _overlap(b1, b2) -> bool:
    return (abs(b1.x - b2.x) < (b1.w + b2.w) / 2) and (b1.y < b2.y + b2.h and b2.y < b1.y + b1.h)


def test_transitive_reduction():
    edges = [("a", "b"), ("b", "c"), ("a", "c"), ("c", "d"), ("a", "d"), ("a", "b")]
    kept, other = transitive_reduction(["a", "b", "c", "d"], edges)
    assert kept == [("a", "b"), ("b", "c"), ("c", "d")]
    # the implied edges and the repeated one, in the given order
    assert other == [("a", "c"), ("a", "d"), ("a", "b")]
    assert transitive_reduction(["a", "b"], []) == ([], [])


def test_cycle_rejected():
    with pytest.raises(ValueError, match="cycle"):
        assign_layers(["a", "b"], [("a", "b"), ("b", "a")], {"a": 10, "b": 10}, 100, 5)


@pytest.mark.parametrize("direction", ["down", "right"])
def test_layers_respect_edges(direction):
    lay = layout(NODES, EDGES, LABELS, direction=direction)
    assert lay.direction == direction
    for a, b in EDGES:
        assert lay.layer_of(a) < lay.layer_of(b)
        ba, bb = lay.boxes[a], lay.boxes[b]
        # every arrow points the same way: downwards, or to the right
        if direction == "down":
            assert ba.y + ba.h <= bb.y
        else:
            assert ba.x + ba.w / 2 <= bb.x - bb.w / 2
    # no two boxes overlap, and all lie inside the canvas
    boxes = list(lay.boxes.values())
    for i, b1 in enumerate(boxes):
        assert b1.x - b1.w / 2 >= 0 and b1.x + b1.w / 2 <= lay.width and b1.y >= 0 and b1.y + b1.h <= lay.height
        for b2 in boxes[i + 1:]:
            assert not _overlap(b1, b2), (b1.id, b2.id)


@pytest.mark.parametrize("direction", ["down", "right"])
def test_isolated_node_in_a_row_beneath(direction):
    lay = layout(NODES, EDGES, LABELS, direction=direction)
    assert lay.isolated == ["f"]
    assert all("f" not in row for row in lay.layers)
    f = lay.boxes["f"]
    assert all(f.y >= b.y + b.h for n, b in lay.boxes.items() if n != "f")


def test_long_edges_go_round_boxes():
    """a => c spans two layers (a => b => c is longer): it is routed through a dummy node, so no
    point of its path lies inside a box."""
    edges = [("a", "b"), ("b", "c"), ("a", "c2"), ("x", "c")]
    nodes = ["a", "b", "c", "c2", "x"]
    lay = layout(nodes, edges + [("a", "c")], {n: n.upper() for n in nodes}, direction="down")
    route = next(r for r in lay.routes if (r.source, r.target) == ("a", "c"))
    assert len(route.points) > 3  # through the middle layer
    for x, y in route.points[1:-2]:
        for n, b in lay.boxes.items():
            assert not (b.x - b.w / 2 < x < b.x + b.w / 2 and b.y < y < b.y + b.h), n


def test_crossings_removed():
    """Two parallel implications given in crossing order are drawn without a crossing."""
    nodes = ["a", "b", "c", "d"]
    lay = layout(nodes, [("a", "d"), ("b", "c")], {n: n for n in nodes}, direction="down")
    assert lay.crossings == 0
    assert (lay.boxes["a"].x < lay.boxes["b"].x) == (lay.boxes["d"].x < lay.boxes["c"].x)


def test_deterministic():
    one = layout(NODES, EDGES, LABELS)
    two = layout(list(NODES), list(EDGES), dict(LABELS))
    assert one == two
    svg = lambda lay: render_svg(lay, {n: NodeInfo(LABELS[n], f"{n}.html", LABELS[n]) for n in NODES},
                                 [EdgeInfo(a, b, f"{a}-{b}.html", f"{a} implies {b}") for a, b in EDGES], "g", "T", "D")
    assert svg(one) == svg(two)


def test_auto_direction_prefers_down():
    lay = layout(NODES, EDGES, LABELS)
    assert lay.direction == "down"
    # a wide fan of sinks fits better from left to right
    sinks = [f"s{i}" for i in range(9)]
    labels = {n: f"A long label {n}" for n in ["top"] + sinks}
    wide = layout(["top"] + sinks, [("top", s) for s in sinks], labels, Style())
    assert wide.direction == "right"


def test_labels_wrap_and_measure():
    assert wrap_label("Weakly locally compact", 14, 100) == ["Weakly locally", "compact"]
    assert wrap_label("Compact", 14, 100) == ["Compact"]
    assert text_width("mm", 10) > text_width("ii", 10)


def test_svg_links_chain_and_text():
    lay = layout(NODES, EDGES, LABELS)
    nodes = {n: NodeInfo(LABELS[n], None if n == "f" else f"{n}.html", LABELS[n]) for n in NODES}
    edges = [EdgeInfo("a", "b", "ab.html", "Alpha implies Beta"),
             EdgeInfo("b", "c", "#chain", "Beta implies Gamma (by two theorems together)", chain=True),
             EdgeInfo("a", "d", "ad.html", "Alpha implies Delta", pending=True),
             EdgeInfo("e", "d", None, "Epsilon implies Delta")]
    svg = render_svg(lay, nodes, edges, "g", "Title & co", "Desc")
    assert svg.startswith('<svg class="dag-svg" id="g" viewBox="0 0 ')
    assert '<title id="g-t">Title &amp; co</title><desc id="g-d">Desc</desc>' in svg
    assert 'role="group" aria-labelledby="g-t g-d"' in svg
    assert '<a class="dag-edge" href="ab.html" aria-label="Alpha implies Beta">' in svg
    assert '<a class="dag-edge dag-chain" href="#chain"' in svg
    assert '<a class="dag-edge dag-pending" href="ad.html"' in svg
    assert '<g class="dag-edge" role="img" aria-label="Epsilon implies Delta">' in svg
    assert len(re.findall(r'<a class="dag-node" href="[a-e]\.html"', svg)) == 5
    assert '<g class="dag-node dag-isolated" role="img" aria-label="Phi">' in svg
    # each edge: a wide invisible hit target, the line and its arrowhead
    assert svg.count('class="dag-hit"') == svg.count('class="dag-line"') == svg.count('class="dag-head"') == 4
    assert "<script" not in svg and "http" not in svg
