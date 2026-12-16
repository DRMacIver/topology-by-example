# Fully normal search checkpoint, 16 December 2026

The [ledger](coverage.csv) at `64423c5ca` partitions the 9,943 original
targets as follows. Row numbers start at zero. See the [replay instructions](README.md)
for the assumptions and the distinction between open problems and exclusions.

| Status | Rows |
| --- | ---: |
| Unconditional witness | 6,536 |
| Excluded in ZFC | 1,117 |
| Excluded under a consistency assumption | 407 |
| Assigned to a declared open problem | 1,099 |
| Unresolved | 784 |

All seven countable targets are accounted for. The conditional exclusions
split into 238 under Martin’s axiom at ℵ₁, 60 under the negation of
`continuum-power-aleph-one`, 100 under PFA and nine under CH. In particular,
the PFA cases retain the stronger consistency assumption described in the README.

## What the query engine added

Starting from the 855 blanks at `3ea3793a7`, profile enumeration and batch
construction search supplied 71 additional recipes. For example, row 431
uses the sum of a discrete space larger than the power set of the reals and
the dense graph on the double arrow square. Reusing the graph with other
summands gives rows 247, 248 and 364.

To repeat the search on a later catalogue, rebuild the engine snapshot from
that catalogue. Use the header of [rows.csv](rows.csv) as the property order,
with bit zero for the first column. Match only complete witnessed profiles
against rows with both ledger fields empty. Try unary chains to depth three,
all operators to depth two, then batch combinations of the resulting
profiles with existing examples, including sums, products and wedges.
Time limits make these searches incomplete. A missed row says nothing about
existence. Keep the recipe for each hit.

For acceptance, check that each leaf has Lean evidence and no extra
assumptions. Recompute the construction with the branch's canonical rules
and require every signed property of the target. Run the full ledger replay
after updating the recipes. This last check is independent of the experimental
engine and its caches. The exact 71 recipes can be recovered with
`git diff 3ea3793a7 64423c5ca -- notes/sat-sampling/main-68/fully-normal/coverage.csv`.

## How the existing Lipham constructions fit together

The key invariant is that every nontrivial connected subset meets a large
set of apexes for the same free ultrafilter. Two such sets have a common
apex. In a bouquet the copies can therefore share all but one apex, while
the remaining port varies over a totally disconnected label space.
Projection has totally disconnected fibres, so a nontrivial connected set
still has nontrivial connected image. This separates the choice of labels
from the argument for biconnectedness.

| Construction | What to reuse | Recorded batch |
| --- | --- | ---: |
| Port adjunction and uniform bridge bouquets | Extend locally finite covers from the spine, then refine away from it | 7 at `968599020` |
| Marked punctured fan | Change category while retaining an embedded copy of the original obstruction | 9 at `4127c71ee` |
| Fan test bouquets | Transfer convergence properties through the copies | 11 at `eda6fe76e` |
| Shared ports in a product | Use compact labels and a closed quotient for Lindelöf examples | 22 at `56a47724b` |
| Pruned fan tree | Restrict labels and tests to control cardinality | 12 at `f1cd7ae9d` |
| Countable apex tree and bouquets | Change the index ultrafilter to obtain a countable dispersion set | 18 at `3ea3793a7` |

The [small cube proof](../../../../lean/TopologyByExample/Theorems/SmallBridgeCube.lean)
restricts supports to a σ-algebra. It retains the evaluation and ultrafilter
tests as well as enough measurable sets to separate coordinates. The
[pruned tree](../../../../lean/TopologyByExample/Theorems/SmallFanTree.lean)
retains the tests whose terms and limit all survive. With countably many
apexes, deleting the apex set destroys every nontrivial connected subset.
Deleting any one point still leaves a connected family over the other roots.
With a uniform ultrafilter on the uncountable index, countably many roots
can be omitted at once.

## Where to resume

Among the blanks, 286 are biconnected without a dispersion point. Of these,
72 are Fréchet–Urysohn and fail to be Lindelöf. The 72 split by the following
choices, with one row per combination.

* Countable dispersion set or none.
* First countable or not.
* Cardinality continuum, two to the continuum, or larger.
* Perfectly normal, completely normal but not perfectly normal, or not completely normal.
* Meagre or of second category.

The following count uses the two CSV files in this directory.

```python
import csv
from collections import Counter

with open("rows.csv") as f, open("coverage.csv") as g:
    rows = [r for r, c in zip(csv.DictReader(f), csv.DictReader(g), strict=True)
            if not c["exclusion"] and not c["witness"]]
lipham = [r for r in rows if r["biconnected"] == "1" and r["has-dispersion-point"] == "0"]
target = [r for r in lipham if r["frechet-urysohn"] == "1" and r["lindelof"] == "0"]
keys = ("has-countable-dispersion-set", "first-countable", "cardinality-c",
        "cardinality-at-most-2-to-c", "completely-normal", "perfectly-normal", "second-category")
profiles = Counter(tuple(r[k] for k in keys) for r in target)
print(len(rows), len(lipham), len(target), len(profiles), max(profiles.values()))
```

### Proved in Lean, awaiting catalogue integration

[MetricBridge](../../../../lean/TopologyByExample/Theorems/MetricBridge.lean)
restricts the metric fan bridge tree to labels, sequences and limits in the
small cube. The retained rows still let a clopen test follow a convergent
sequence through the feet. The small cube argument then reaches a large set
of apexes. The subspace inherits metrizability. Bounded ranks give a meagre
cover, and a closed discrete family indexed by the power set of the index
type rules out Lindelöfness.

The countable index gives a countable dispersion set and size continuum.
The uniform index rules out countable dispersion sets and gives an **upper
bound** of two to the continuum. Both models obstruct dispersion points
even in spaces containing an embedded copy. A marked row is available for
the second-category decoration.

[MetricBouquet](../../../../lean/TopologyByExample/Theorems/MetricBouquet.lean)
proves two general transfer results for discrete labels. Closure is the union
of the closures on individual copies, because the extra points in a copy
lie among closed discrete ports. This preserves the Fréchet–Urysohn property.
At a shared port approached by nonports, a proposed countable neighbourhood
basis would let us select one nonport per neighbourhood on distinct copies.
The selected set is closed on every copy and misses the port, a contradiction.

### Proposed next steps

Start with the 12 perfectly normal targets lacking first countability.
Apply the two transfers above to the plain and decorated models. Check the
shared port hypothesis and prove the decorated case Fréchet–Urysohn by the
finite closed cover. Use discrete labels to set the size. The uniform model's
upper bound suffices for labels of size at least two to the continuum, leaving
its two continuum-sized targets uncertain. Register the constructions and
replay all 68 signs before counting any gains. None are included above.

For the remaining targets, investigate labels with a nondiscrete topology.
One possible construction gives product neighbourhoods along the ports and
separate open copies away from them, then identifies each port fibre except
one. Compact labels might give countable bases at the identifications by a
tube argument. Test the double arrow, the Alexandroff duplicate of the Cantor
space and the double arrow square. Preservation of the separation properties,
the connectedness argument and size control still need proofs.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
