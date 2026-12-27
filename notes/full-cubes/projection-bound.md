# The upper bound of 42 is exact for the theorems at `fcbacb6c9`

*Theorems added since then [rule out all thirteen saved 42-sets](lowering-the-bound.md).
The search has not been rerun with them. The bound is still 42, but it is no longer known to be
exact for the current theorems. "Present" and "recorded" below refer to `fcbacb6c9`.*

**No further SAT calculation with the present theorems can lower the bound of 42.**
There are sets of 42 properties on which every sign pattern is consistent
with every recorded theorem. This does *not* give a full cube of dimension 42.
Consistency supplies no spaces, and the largest constructed cube still
has dimension 34. Lowering the bound needs a new theorem.

**Every such set of 42 contains the same 21 properties.** Excluding a single
sign pattern on these 21 would therefore lower the bound to 41.

| Group | Properties in every 42-set |
| --- | --- |
| Homeomorphism group | `abelian-homeomorphism-group`, `compact-open-homeo-group`, `countable-homeomorphism-group`, `nontrivial-point-stabilizers`, `torsion-homeomorphism-group` |
| Homotopy and homology | `aspherical`, `euler-characteristic-zero`, `finitely-generated-fundamental-group`, `finitely-generated-homology`, `torsion-free-fundamental-group`, `torsion-free-homology`, `trivial-first-homology` |
| Covering, local and other properties | `countable-dimensional`, `countable-pi-character`, `cozero-complemented`, `has-cut-point`, `k-lindelof`, `k1-space`, `nowhere-locally-compact`, `omega-choose-groupable`, `pseudocompact` |

The other 21 places vary. The [saved selections](bounds/projection42.json)
include several choices of them. The list depends on the theorems at
`fcbacb6c9`. Neither `h-space` nor `finitely-many-orbits` is on it, although
all twenty of the 34-cubes use both.

## The six untried prefixes

At `e60217fab` the search described in [frontier.md](frontier.md) stopped
with six untried prefixes. Replaying it gave the same input fingerprint and
the following six. The bound of 42 was used directly in this replay
instead of repeating the calculation with 160 rows. Candidates are
the properties which the search could still add at each prefix.

| Prefix | Candidates | Largest size allowed |
| --- | ---: | ---: |
| empty | 310 | 42, attained |
| `2-markov-menger` | 261 | 41, attained |
| ... and `abelian-fundamental-group` | 229 | 38, attained |
| ... and `aleph-space` | 103 | at most 33 |
| ... and `aspherical` | 92 | at most 33 |
| ... and `connected` | 74 | at most 27 |

"Attained" means that some selection of this size passes all the theorems.
The last three prefixes cannot improve on 34 and need no further
search. The first three stay open. Finishing the search below them would not
settle the global bound either, since 7,655 other branches of that
run are suspended at a missing construction.

## Method

The [necessary row test](growth.md#testing-necessary-rows) fixes a list of
sign patterns in advance, so a positive answer may just mean that the
list was too short. Choose the patterns in response to each selection instead.

1. Find a set of at least $k$ properties containing none of the known
   forbidden supports.
2. Look for a sign pattern on it which contradicts the theorems under one
   of the 20 certified sets of extra assumptions. Reduce the pattern to a
   minimal contradiction, add its support and return to step 1.
3. If the search finds nothing, decide the projection exactly. Split
   it into subcubes, each with one assignment to the other properties
   which satisfies all clauses for every point of the subcube.

If step 1 has no solution, no full cube has $k$ or more
coordinates. If step 3 covers the whole projection, the theorems alone cannot
exclude this set. For the common properties, repeat step 1 at the maximum
size requiring that one of the properties shared so far is absent. A
negative answer completes the list.

## Checks

* CaDiCaL ruled out 43 occupied classes using only the pair and triple
  supports and the minimal contradictions found in step 2. An exploratory
  script and the final tool did this in separate runs.
* A separate script, sharing no code with the search apart from the exported
  clauses, checked the 42-set under `checked` in the saved file. It verified
  each subcube clause by clause, and their sizes add up to $2^{42}$ in each
  of the 20 clause sets.
* The [unit tests](../../tests/test_cube_bound.py) compare the bound and the
  common properties with full enumeration on random small theories.

These are external solver calculations on the clauses extracted from the
theorems, like the earlier bound. They are not Lean proofs.

## Replay

~~~sh
uv run python tools/cube_bound.py --below 44 --warm 60 --common >work/bound42.json
uv run python tools/cube_bound.py --state work/global.state --below 43 --above 34 \
    >work/prefixes.json
~~~

The second command takes a checkpoint from `tools/grow_cubes.py` and uses
the bound of 42 as its starting point. In the output, `proved` is false
if the reported bound still depends on that starting point, as it does
for the empty prefix. The first command took 35 minutes from
scratch on a four-core machine. It reported 42 with `proved` and `complete`
true and the same 21 common properties.

## Where a new theorem could come from

The indexed constructions realise every pair of signs on the 21 common
properties, but at three properties 511 sign patterns have no witness.
Many involve an abelian homeomorphism group or a point with trivial
stabiliser, together with torsion or infinite generation in homology
or in the fundamental group. A missing witness is no evidence of
an obstruction, and none of these patterns has been excluded.
They are useful in both directions. A space realising one fills a gap
in the constructions, and a proof that one is impossible gives the bound 41. All $2^{21}$
patterns [have since been realised](core-cube.md) in ZFC, so a new bound has to come
from other properties.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
