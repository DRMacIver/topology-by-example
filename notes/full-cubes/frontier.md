# Where to resume the full-cube search

The [34-cube](orbit-h34.json) gives $2^{34}=17{,}179{,}869{,}184$
assignments. There are [twenty choices](growth.md#the-h-space-extension-to-34)
of the coordinates. Some of their rows can be realised by the same space.
Counting [disjoint families of profiles](growth.md#counting-separately-by-the-h-space-property)
instead gives at least **372,665,012,104** profiles using several projections.
Do not add this number to the cube count or to a separate count of known spaces
without controlling the overlap.

**The maximum over all 312 properties is still between 34 and 42.**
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
  This run still had six untried prefixes.
* The tests of extensions below start with specific parents. Even exhausting
  those tests would leave the possibility of a larger cube elsewhere.

## How far the construction search got

Of 48,516 pairs, 39,872 have witnesses for all four assignments,
8,526 are excluded and 118 are unresolved. For the twenty 34-cubes
there are 5,500 distinct ways of adding one coordinate. Exactly 5,480
are excluded. The [two obstructions at size six](growth.md#two-obstructions-at-size-six)
account for all twenty attempts to add asphericity, even though
every one of their 83,700 five-property faces containing asphericity is full.

The remaining twenty extensions all add a **torsion homeomorphism
group**. A space has this property when each of its self-homeomorphisms
has finite order. The following counts are for faces containing this
coordinate, identifying the same face across parents.

| Size | Distinct | Full | Missing witnesses on this face | Awaiting a smaller face |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 0 | 0 |
| 2 | 40 | 40 | 0 | 0 |
| 3 | 768 | 753 | 15 | 0 |
| 4 | 9,444 | 7,220 | 1,170 | 1,054 |

The [private leaves and chains](growth.md#private-leaves-and-rigid-extensions)
and [five-point correction](growth.md#a-five-point-euler-correction) together
reduced the number of missing triple assignments from 98 to 42. The
[chain extension](growth.md#the-chain-extension) filled 18 more, and products with a
[rigid Higman order](growth.md#products-with-a-rigid-higman-order) supplied all
nine that required the failure of an H-space structure, leaving 15.

A separate test starts with 704 cubes of dimension 33 and joins pairs
of compatible additions. It excludes 120 of 140 joins. The other 20
all add pseudoradiality and a copy of $\beta\mathbb N$. Each would
require a space with both properties and $\alpha_4$.
[Deklan Webster's construction under CH](../../data/open-problems/solutions/TBE-OP-11337.yaml)
settles the consistency direction of TBE-OP-11337. A ZFC construction
is still needed here. Neither the consistency result nor the lack of
a ZFC witness excludes these joins from the global search.

## The 15 missing assignments

Every entry requires `+torsion-homeomorphism-group`. Choose the first
sign in a row and **one** partner in the same row. The signs refer to
the identifiers in [the property list](../../content/properties).
For example, the first entry asks for finitely many homeomorphism
orbits on a space of size greater than $2^{\mathfrak c}$, with every
homeomorphism of finite order.

| First sign | Partners, one per assignment | Count |
| --- | --- | ---: |
| `+finitely-many-orbits` | `-cardinality-at-most-2-to-c`, `-compact-open-homeo-group`, `-countable-pi-character`, `-cozero-complemented`, `-density-at-most-c`, `-finitely-generated-fundamental-group`, `-k2-space`, `-locally-connected`, `-meta-lindelof`, `-radial`, `-weakly-lindelof`, `-countable-extent` | 12 |
| `-weakly-lindelof` | `+euler-characteristic-zero`, `+finitely-generated-homology`, `+pseudocompact` | 3 |

Fourteen incomplete triples occur in all twenty extensions. The other
occurs in ten (the one involving countable extent).
All entries are gaps in the construction search. None has been used as
a forbidden assignment.

Two of the quadruples ready to work on still need a space without an H-space
structure. Both also require a torsion homeomorphism group and vanishing
Euler characteristic. One requires the homeomorphism fixed point property
and the other requires infinitely many homeomorphism orbits. The products
with the 84-point order would supply the first if there were a $T_1$ space $Y$ with
these other properties. For the second it would suffice that $Y$ is $T_1$
with vanishing Euler characteristic, a torsion homeomorphism group and
infinitely many orbits.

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
triples = next(layer for layer in layers if layer["size"] == 3)
for face in sorted(triples["gaps"], key=lambda g: -g["children"]):
    for row in face["missing"]:
        print(face["children"], *(("+" if value else "-") + key
                                  for key, value in sorted(row.items())))
PY
```

## Construction ideas to check next

These are informal leads. They have contributed no witnesses or cuts to
the counts above.

1. **Find a rigid space that is not weakly Lindelöf.** The three remaining
   assignments outside the finitely-many-orbits row of the table need this together
   with pseudocompactness, finitely generated homology or, after
   adding the five-point space, vanishing Euler characteristic. The
   [chain extension](growth.md#the-chain-extension) of a separable space is
   separable, so it cannot help. A candidate is the following order with its
   upper sets as open sets. Take a point $r$, and for each
   $\alpha<\omega_1$ a chain of order type $\alpha+1$ whose least point also
   lies below $r$. The chains have distinct types, which suggests rigidity.
   Collapsing each chain to its least point and then everything to $r$
   suggests contractibility. The least neighbourhoods of the least points
   suggest failure of the weak Lindelöf property.
3. **For large spaces with finitely many orbits**, try to generalise the
   [incidence construction](../../content/families/incidence-spaces/index.md).
   The countable construction uses finite multiplicities to
   distinguish differences up to inversion. There are too few such
   multiplicities for an uncountable group. One possible replacement
   uses the product of two copies of the group of finite
   subsets of a well-ordered set under symmetric difference. Use
   distinct relations for changing one coordinate in either copy,
   for simultaneous changes at the same index, and for simultaneous
   changes at increasing indices. The aim is to recover the index
   order from incidence and leave only translations. This needs
   a proof that the relations are recoverable from the topology
   using finitely many orbits. Also check the individual covering
   and cardinal properties before using such an example.

After each change, replay the smallest affected faces first. If a
missing sign is impossible, prove the implication and feed it back
before attempting any larger face containing it. If the search runs out
of extensions of these parents, resume the unrestricted branch and
bound from smaller validated faces.

This note was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
