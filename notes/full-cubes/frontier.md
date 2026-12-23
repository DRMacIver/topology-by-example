# Where the full-cube search stopped

**The search stopped on 22 December 2026 with the largest size known to lie
between 34 and 42.** A maximum-size full cube has not been established.

* **34 is reached.** We know [72 full cubes of size 34](maximality.md), and none of them
  can be extended by any of the 312 properties counted at the time. For the twelve with countable tightness
  this assumes that the Proper Forcing Axiom is consistent, which is known
  from a supercompact cardinal. The implications are in Lean, and combining them is a computation.
* **43 is impossible**, by a [SAT calculation](projection-bound.md) on the theorems recorded then.
  Those theorems cannot lower the bound further. [Later ones](lowering-the-bound.md) rule out twelve
  of the thirteen saved 42-sets, but the search has not been rerun with them, so 42 stands.
* **No full cube of size 35 is known.** The closest one found
  [lacks two spaces](beta-nat/README.md).

These statements concern the 312 properties counted in the bounds at that date. The 39 later
[dropped from the bounds](../../data/row-awards/README.md#dropping-properties-from-the-bounds) include
the cardinality bound $2^{\mathfrak c}$, which every known 34-cube observes. Among the 273 properties
still counted, the largest known full cube has size 33, and 43 remains impossible.

"Paper" below means an informal proof that is not in Lean.

## Sets of 35 one swap away

A larger cube must use a different set of properties. These routes were tried.

| Change to a 34-cube | Outcome |
| --- | --- |
| exchange radial for pseudoradial, add countable tightness | [ruled out](exclusions/README.md#two-sets-of-35-that-fail) by PFA, implication in Lean |
| exchange countable metacompactness for countable paracompactness and submetacompactness | [ruled out](exclusions/README.md#two-sets-of-35-that-fail) by V = L, implication in Lean |
| exchange countable tightness for pseudoradial and a copy of $\beta\mathbb N$ | open, [two spaces missing](beta-nat/README.md) |
| exchange cardinality at most $2^{\mathfrak c}$ for exactly $2^{\mathfrak c}$ and a torsion homeomorphism group | open, about 24 spaces missing, and one for exactly $2^{\mathfrak c}$ |
| exchange a closed discrete subset of size continuum for pseudonormal and D-space | open, about 25 spaces missing |

The last four rows start from the six [countable tightness cubes](maximality.md#twelve-cubes-with-countable-tightness)
that observe density at most $\mathfrak c$.
We tested the sets of 35 obtained from these by dropping one property and adding two.
After the recorded theorems and the implications from PFA and V = L (some only on paper), only
[14 sets](swaps35.json) remain, six in each of the third and fourth rows and two in the
last. This list of exclusions was not checked separately. The count covers only those six
starting cubes. Passing the test does not show that a set is full.

The numbers in the last two rows come from a search of 47,742 indexed products and
extensions. Many of the values involved are unknown, not false, so the numbers may fall. In the
fourth row the present sum construction also does not treat "exactly $2^{\mathfrak c}$" as a
coordinate, which would need a new argument.

A heuristic search further from the known cubes found nothing better. Its best sets lack
at least four spaces, or two for variants of the third row, and have further unknown values.

For the fourth row it was unclear whether the conditions exclude each other.
They do not: ZFC has [a space with exactly $2^{\mathfrak c}$ points and a torsion homeomorphism
group](torsion-size.md) with the main conditions (paper). It is not coherent,
so it is not one of the spaces these six sets need.

To resume, start with the two spaces for the third row. Test the
missing patterns of any new candidate against PFA and V = L before looking for examples.

## Counts and bounds

The [34-cube](orbit-h34.json) gives $2^{34}=17{,}179{,}869{,}184$
assignments. The [original twenty choices](growth.md#the-h-space-extension-to-34)
of coordinates now extend to [sixty](torsion.md#sixty-projections-of-one-family).
The same space can realise rows on several of these projections.
Counting [disjoint families of profiles](growth.md#counting-separately-by-the-h-space-property)
instead gives at least **372,665,012,104** profiles using several projections.
Do not add this number to the cube count or to a separate count of known spaces
without controlling the overlap.

**The maximum over the 312 properties counted at that date is still between 34 and 42.**
The following are different searches.

* At `160b90e49` the construction search from the empty cube reaches
  34 and proves optimality for the [indexed rules](growth.md#the-h-space-extension-to-34).
  The relaxed sum problem reaches 32 on 82,504 inputs and 232 columns.
  Restricting to the Euler-zero face gives 32 on 37,487 inputs and 176
  columns. The two extra switches are the homeomorphism fixed point
  property and vanishing Euler characteristic. A different construction
  can escape this bound.
* The [necessary row test](growth.md#testing-necessary-rows) at `e60217fab`
  uses 160 sign patterns and 556,756 propagated triples. It gives 42
  for both the rigorous and the working upper bounds with no deferrals.
  This is an external SAT calculation on unconditional implications.
  The solver can rule out a dimension this way but cannot certify fullness.
  This run still had six untried prefixes. Their
  [outcomes](projection-bound.md#the-six-untried-prefixes) are now recorded.
* The [triples on 21 properties](forced-triples.md) which every 42-set must
  contain give no obstruction so far. Recipes realise all 389 assignments
  that had no known example.
  An [informal search for new obstructions](obstruction-search.md) found
  none, and rules out the local contractibility lead.
* The bound 42 is [exact for the theorems recorded at that search](projection-bound.md).
  Lowering it needs a new theorem. Excluding any one sign pattern on
  the 21 properties listed there would give 41, but an informal argument
  finds a [space for every such pattern](core-cube.md) in ZFC, so a lower
  bound has to come from other properties.
* The tests of extensions below start with specific parents. Even exhausting
  those tests would leave the possibility of a larger cube elsewhere.

## How far the construction search got

Of 48,516 pairs, 39,872 have witnesses for all four assignments,
8,526 are excluded and 118 are unresolved. For the twenty 34-cubes
there are 5,500 distinct ways of adding one coordinate. Exactly 5,480
are excluded. The [two obstructions at size six](growth.md#two-obstructions-at-size-six)
account for all twenty attempts to add asphericity, even though
every one of their 83,700 five-property faces containing asphericity is full.

The other twenty extensions all add a **torsion homeomorphism
group**. They are now [excluded as well](maximality.md), so the counts below
are a record of the search and not a list of work to do. A space has this property when each of its self-homeomorphisms
has finite order. The following counts are for faces containing this
coordinate, identifying the same face across parents.

| Size | Distinct | Full | Missing witnesses on this face | Awaiting a smaller face |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 0 | 0 |
| 2 | 40 | 40 | 0 | 0 |
| 3 | 768 | 768 | 0 | 0 |
| 4 | 9,444 | 8,788 | 656 | 0 |

The [private leaves and chains](growth.md#private-leaves-and-rigid-extensions)
and [five-point correction](growth.md#a-five-point-euler-correction) together
reduced the number of missing triple assignments from 98 to 42. The
[chain extension](growth.md#the-chain-extension) filled 18 more, products with a
[rigid Higman order](growth.md#products-with-a-rigid-higman-order) supplied all
nine that required the failure of an H-space structure, and the two
[finite-subset-order spaces](finite-subset-orders.md) supplied all twelve with
finitely many orbits. The [stars of chains](growth.md#stars-of-chains) supplied
the last three, so every triple is now full. Products with a
[finite three-sphere](growth.md#products-with-a-finite-three-sphere) and further
recipes supplied 1,359 of the 2,127 assignments missing at size four (reaching
8,788 of 9,444 full quadruples; the remaining 656 lack 768 assignments at
`ed840e63a`). Separately, four spaces built from
[finite-set orders and trees](growth.md#finite-set-orders-and-trees) raised the
pre-three-sphere total from 8,036 to 8,336 (at `602da0f7`); a combined replay
with both additions and the [connector extension](connector-extension.md) has
not yet been recorded here.

A separate test starts with 704 cubes of dimension 33 and joins pairs
of compatible additions. It excludes 120 of 140 joins. The other 20
all add pseudoradiality and a copy of $\beta\mathbb N$. Each would
require a space with both properties and $\alpha_4$.
[Deklan Webster's construction under CH](../../data/open-problems/solutions/TBE-OP-11337.yaml)
settled the consistency direction of TBE-OP-11337, and
[a space built from chains of ultrafilters](../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatPseudoradial.lean)
now has all three properties in ZFC. The joins remain open. Each also
needs witnesses that keep the other properties of its cube, and this
space is not known to have them. See [what is still missing](beta-nat/README.md).

## The missing assignments of size four

Every entry requires `+torsion-homeomorphism-group` and three other signs.
These are the signs occurring most often. An assignment is counted once
for each sign it contains.

| Sign | Assignments |
| --- | ---: |
| `+finitely-many-orbits` | 364 |
| `-weakly-lindelof` | 153 |
| `-finitely-generated-fundamental-group` | 151 |
| `+euler-characteristic-zero` | 134 |
| `+finite-dimensional` | 100 |
| `-countable-extent` | 72 |
| `+cardinality-at-most-2-to-c` | 67 |

All entries are gaps in the construction search. None has been used as
a forbidden assignment. The commands below print the full list.

## Replay

Run in the repository root. Use fresh checkpoint paths for a clean
run. The JSON report on standard output is separate from the state
file used to resume the search.

For exact comparisons, use the indicated revision for each growth
run. The `inputs` field of the saved state identifies the search
inputs. A later checkout can have a different construction catalogue
even when the list of properties is unchanged.

| Run | Revision | Input fingerprint |
| --- | --- | --- |
| Torsion faces (finite three-sphere) | `ed840e63a` | `fda230f9da2a6fe1d08fc6935b802aff042a0d4cb793f7abc58e6df9d1ad5f1d` |
| Torsion faces (finite-set orders and trees) | `602da0f7` | `013cae587bffd4bf39bd1528e1ec22091f36fa2739ac0f98e76cea2c2d82b143` |
| Torsion faces (stars of chains) | `16d67ddf` | `f2c897dc26faf07bb70e07fca5748eeb3cacf3a11e92c5d674679fa5eb98d8dd` |
| Torsion faces (chain extension) | `f6e21ded` | `d4afbfe612d0e91bc6467f399fc0ffdba145fccc90ab05e711d23702f872ad59` |
| Torsion faces (rigid Higman products) | `5e9b8aeae` | `195f1f2ec2c5ce83ff6543050529b80e30b65edffbe2fc31e55c3c9a93372906` |
| Global bound | `e60217fab` | `42f5288c6ea7929dc5ea513ae944f58f4094200e9bd94fd86931f89601790c77` |

```sh
mkdir -p work
uv run python tools/full_cubes.py --replay notes/full-cubes/orbit-h34.json
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 4 \
    --addition torsion-homeomorphism-group \
    --state work/torsion.state >work/torsion.json
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1200000 --bound-rows 160 \
    --state work/global.state >work/global.json
```

The first growth command spends almost no effort on the global bound.
Use the second for that calculation. To print the missing signs in the
first report, ordered by the number of proposed extensions using the face,
run the following.

```sh
uv run python - <<'PY'
import json
from pathlib import Path

report = json.loads(Path("work/torsion.json").read_text())
axis = "torsion-homeomorphism-group"
layers = report["extensions"]["faces"][axis]
quadruples = next(layer for layer in layers if layer["size"] == 4)
for face in sorted(quadruples["gaps"], key=lambda g: -g["children"]):
    for row in face["missing"]:
        print(face["children"], *(("+" if value else "-") + key
                                  for key, value in sorted(row.items())))
PY
```

## Older construction ideas

These informal leads concern faces with a torsion homeomorphism group. No known
34-cube can be extended by that property, so they matter only for a cube
on other properties. They have contributed no witnesses or cuts to the counts above.

1. **Look for variants of the stars of chains.** The
   [trees of finite sets](growth.md#finite-set-orders-and-trees) reverse the order of
   the chains and are finite-dimensional, semiregular and well-filtered. Of the 52
   assignments with `-weakly-lindelof` still missing, 31 ask for
   `+euler-characteristic-zero` and 12 for `+finitely-many-orbits`.
2. **For large spaces with finitely many orbits**, try to generalise the
   [incidence construction](../../content/families/incidence-spaces/index.md).
   The countable construction uses finite multiplicities to
   distinguish differences up to inversion. There are too few such
   multiplicities for an uncountable group. An
   [order on finite subsets of a well-ordered set](finite-subset-orders.md)
   replaces them and fills the twelve triples. The larger faces containing
   these triples are the next ones to test.

After each change, replay the smallest affected faces first. If a
missing sign is impossible, prove the implication and feed it back
before attempting any larger face containing it. The known 34-cubes have
no extensions left, so a general search would resume the unrestricted branch and
bound from smaller validated faces.

This note was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver. Codex (OpenAI’s GPT-6) updated the cube counts under the
direction of Evgenii Pavlov.
