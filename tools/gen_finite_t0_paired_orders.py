"""Attach pairs of marked orders at the two minima of a finite sphere."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from gen_finite_t0_paired_seeds import BLOCKS, opposite
from finite_poset_constructions import add_maximal_points

OUTPUT = finite.DIRECTORY / "FiniteT0PairedOrders.lean"

# First word, central sphere, group summand, optional Moore summands.
FAMILIES = [
    (1610620928, 6, 32, False),
    (1677729792, 6, 45, False),
    (3825213440, 8, 45, False),
    (1073750016, 6, 32, True),
    (1140858880, 6, 45, True),
    (3221233664, 8, 32, True),
    (3288342528, 8, 45, True),
]


def steps(sphere, group, moore):
    """Yield each new order, joint and embedding of the new piece."""
    order = BLOCKS[sphere]
    anchors = {32: (0, 3), 45: (4, 0)}
    root, branch = anchors[group]
    attachments = [(group, root if moore else branch, i) for i in range(2)]
    for n, source, joint in attachments:
        labels = list(range(len(order), len(order) + n - 1))
        labels.insert(source, joint)
        assert BLOCKS[n][source] == 1 << source and order[joint] == 1 << joint
        order += tuple(sum(1 << labels[j] for j in projected.bits(mask))
                       for i, mask in enumerate(BLOCKS[n]) if i != source)
        yield order, joint, labels
        if moore and n == group:
            attachments.append((15, 1, labels[branch]))


def mark(order):
    """Distinguish a vertex and an edge in both Moore summands by beat points."""
    n = len(order)
    rows = list(order)
    for start in (n - 28, n - 14):
        for source, above in [(0, [14]), (5, [12, 13, 14])]:
            leaf = len(rows)
            rows.append(rows[start + source - (source > 1)] | (1 << leaf))
            for i in above:
                rows[start + i - 1] |= 1 << leaf
    labels = sorted(range(len(rows)), key=lambda i: rows[i].bit_count())
    return projected.restrict(tuple(rows), labels)


def models(family, ab):
    word, s, g, m = family
    x = list(steps(s, g, m))[-1][0]
    if m and ab:
        return mark(x)
    if not m and not ab:
        return add_maximal_points(x, [0, 1, 0, 1])
    return x


def separate(order):
    """Add a leaf when the strict upper bounds fail to determine a nonmaximum.

    Working downwards, every strict upper bound is already determined by
    its maximal upper bounds, so intersecting their ideals suffices.
    """
    up = projected.ups_of(order)
    tips = []
    for i, mask in enumerate(up):
        meet = (1 << len(order)) - 1
        if mask == 1 << i:
            continue
        for j in projected.bits(mask ^ (1 << i)):
            meet &= order[j]
        if meet != order[i]:
            tips.append(i)
    return add_maximal_points(order, tips)


def rows(index):
    family = FAMILIES[index]
    word = family[0]
    orders = {}
    for ab in (False, True):
        order = models(family, ab)
        w = word | (128 if ab else 0)
        orders[w] = order
        orders[w | 1024] = separate(order)
    return orders


def gluing(sphere, group, moore):
    body = []
    left = f"centre{sphere}"
    for i, (order, joint, labels) in enumerate(steps(sphere, group, moore)):
        n = len(order)
        a = len(labels)
        e = list(range(a - 1, n))
        g = [n - 1 - j for j in reversed(labels)]
        finite_group = i == 0 and group == 32
        tf = group == 45
        th = a != 15
        flags = " ".join(str(b).lower() for b in (finite_group, tf, th))
        body.append(projected.wrap(f"""/-- Dual order after attachment {i + 1}. -/
def stage{i} : Code := ⟨{list(opposite(order))}, by decide +kernel⟩

theorem stage{i}_agrees : (values {flags}).Agrees stage{i}.Space :=
  attachCode {left} piece{a} ⟨{n - joint - 1}, by decide +kernel⟩
    (m := {sum(1 << j for j in e)}) (n := {sum(1 << j for j in g)})
    (e := {e})
    (g := {g})
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
"""))
        left = f"(centreOfValues stage{i}_agrees)"
    rev = list(reversed(range(n)))
    body.append(projected.wrap(f"""/-- The paired order with its original orientation. -/
def pairedCode : Code := ⟨{list(order)}, by decide +kernel⟩

/-- Homotopy coordinates transported back across order reversal. -/
def pairedData : ComponentHomotopyData pairedCode :=
  ⟨values {flags}, reverseValues stage{i}_agrees
    (e := {rev})
    (g := {rev})
    (by decide +kernel)⟩

assert_standard_axioms pairedData
"""))
    return order, body


# Families 0 and 3 also supply literal orders to the pair certificates.
SPARSE = {1, 2, 4, 5, 6}


def completions(words):
    """Add the semiregular models after the two direct proofs."""
    blocks = {}
    for i, w in enumerate(words):
        target = w | 1024
        beat = (f"fun _ ↦ SparseSemi.noBeat (c := w{i:03}) (by decide +kernel)"
                if w & 128 else "fun h ↦ Bool.false_ne_true h |>.elim")
        blocks[target] = f"""/-- Add the separating leaves to the model of word {w}. -/
def row{target} : Certified {target} :=
  SparseSemi.complete (.ofCode row{w})
    ({beat})
    (by decide +kernel)

assert_standard_axioms row{target}
"""
    return blocks


def generate(index):
    _, s, g, m = FAMILIES[index]
    imports = ["PairedSeeds", "FastPerm", "FastPairs", "FastPieces"]
    if index in SPARSE:
        imports.append("SparseSemi")
    header = finite.graphs.header(imports, f"Two exchanged {g}-point orders on a {s}-point sphere",
                                  """Use duality to check the gluings as open wedges.
The map and automorphism certificates use the original orientation.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_paired_orders.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    namespace = f"TopologyByExample.FinitePoset.PairedOrders{index}"
    order, stages = gluing(s, g, m)
    body = [header, f"""namespace {namespace}

open PairedBlocks MapSearch
""", *stages]
    orders = rows(index)
    direct = sorted(w for w in orders if index not in SPARSE or not w & 1024)
    text = finite.row_body(body, namespace, [("paired", order)], orders, direct,
                           derived=completions(direct) if index in SPARSE else None,
                           try_squares=True, reuse_free_aut=True, sat_maps=True,
                           reverse_domains=True, compact_maps=True)
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


def path(index):
    return OUTPUT.with_name(f"FiniteT0PairedOrders{index}.lean")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--part", type=int, choices=range(len(FAMILIES)))
    args = parser.parse_args()
    for index in range(len(FAMILIES)) if args.part is None else [args.part]:
        if args.check:
            if path(index).read_text() != generate(index):
                raise SystemExit(f"Stale file {path(index)}")
        else:
            path(index).write_text(generate(index))
