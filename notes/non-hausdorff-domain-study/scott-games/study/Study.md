# Adding W to the domain theory study

This is an independent trial against
[PR 3098 at f4bc700](https://github.com/DRMacIver/topology-by-example/tree/f4bc7004a73b4a7dda8bbe3db968698a3c24354c).
Keep the ambient $T_0$ assumption and append `w-space` to the 23 coordinates in their existing
order. [properties.txt](properties.txt) gives the complete list. The two crucial old coordinates are
Scott topology and core-compactness. A Scott dcpo has both `scott` and `d-space`.

## The count

| Selection from the initial candidate list | Initial candidates | Realized in ZFC | Excluded in ZFC | Independent |
|---|---:|---:|---:|---:|
| All | 1,768 | 1,725 | 15 | 28 |
| Scott topology | 451 | 408 | 15 | 28 |
| Scott dcpo | 201 | 184 | 5 | 12 |
| Locally compact Scott dcpo | 89 | 76 | 5 | 8 |

The 15 excluded rows would disappear on adding the new ZFC implication. This leaves 1,753 rows
realizable in some model, including the 28 independent ones. There are **exactly two possible
totals**, 1,725 and 1,753. Each of the 28 is individually equivalent over ZFC to the existence of a
nonsober locally compact Scott W dcpo. All 28 occur with a Luzin set and all are excluded by
$\mathrm{MA}(\aleph_1)$. One can even keep $\mathfrak c=2^{\aleph_1}=\aleph_2$ throughout.
Independence here concerns realizability of each complete row with no restriction on the cardinality
of the realizing space beyond the listed bits.

The original 1,494 words have unconditional witnesses at the pinned commit.
[w-space.json](w-space.json) supplies 1,700 recipes using the existing catalogue and operators after
adding W. It uses only ground-level rules already present at that commit. Each of the
[68 remaining candidates](w-space.gaps) has W and fails first countability.
[decisions.tsv](decisions.tsv) gives the proof or construction for each one.

| Number | What decides the row |
|---:|---|
| 15 | A Scott W-space with a compact-open basis is first countable. |
| 24 | Take an old witness in the trial and form its disjoint sum with the unrestricted complete lattice below. |
| 24 | The same construction with the lattice from a Luzin set preserves core-compactness. |
| 4 | Use the nonsober example, optionally adjoining a least point and an isolated greatest point. |
| 1 | The space of rows with tips supplies the remaining $T_1$ case. |

**Why they cannot split further.** All 28 rows require a core-compact Scott W-space failing first
countability. The [equivalence theorem](../Equivalence.md) converts any one of these into both a
nonsober and non-Baire locally compact Scott W dcpo and a locally compact Scott W complete lattice
as in the restricted construction below. The two endpoint operations and the sum recipes therefore
supply all 28. In Lean,
[Exact.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Exact.lean) proves
these equivalences for the two parameterized patterns. The sum statement takes the old
first-countable witness as a hypothesis, checked against the trial in the finite calculation.

The [proof of the game theorems](../Proof.md) explains the exclusions, the models, and the nonsober
witness. The rest of this note gives the supporting examples.

## Two complete lattices

Let $I=\omega_1$. Use a least element $(0,I)$ and pairs $(h,E)$ for $0<h\le 1$ real and
$E\subseteq I$. Order by increasing height and reverse inclusion of supports. In the
**unrestricted** version allow all countable supports. In the **restricted** version use the
single-token masks from the [construction](../Construction.md). Fix the cell $(1,0)$. For every
rational $0<t<h$ require $E$ to fit the wide bound there at $t$. Equivalently for the construction,
we can use any of the systems $\mathcal H_t$ of
[closed families with countable members](../Equivalence.md), requiring $E\in\mathcal H_t$ for every
rational $0<t<h$. In either version positive-height supports are countable. Singletons and the empty
support are always permitted.

The join of a family takes the supremum of the heights in $[0,1]$ and the intersection of the
supports. This also works for the empty family. To check admissibility at a positive threshold below
the supremum, use one member strictly above it. Thus these are complete lattices.

Away from the bottom a Scott basis consists of
$$
 B(t,F)=\{(h,E):h>t,\ E\cap F=\varnothing\}
 \quad(0<t<1\text{ rational},\ F\subseteq I\text{ finite}).
$$
These tests are Scott open by the join formula. For the converse, let a Scott open $U$ contain
$(h,E)$. Lower the height to a positive rational $s$ with $(s,E)\in U$, using the directed supremum
of lower points with the same support. Take rational $s<t<h$. If no finite set works, for every
finite $F\subseteq I\setminus E$ choose $(h_F,E_F)\in B(t,F)\setminus U$. In an ultrafilter
containing the inclusion tails, the membership limit $E'$ of the $E_F$ is contained in $E$.

In the restricted version the sets $E_F$ satisfy the wide bounds at $t$, hence the narrow bounds at
$s$. The tail argument of the construction gives $F_n$ and decreasing supports $A_n$ admissible at
height $s$, with $E_{F_n}\subseteq A_n$ and $\bigcap_n A_n=E'$. With general families choose a
sequence converging in membership by the same diagonal argument, then thin using the union condition
from $t$ to $s$. In the unrestricted version it suffices to choose $F_n$ so each ordinal outside
$E'$ that has been seen eventually disappears. Enumerate each previously seen countable support and
check longer finite initial segments of the first few lists. Use
$A_n=E'\cup\bigcup_{j\ge n}E_{F_j}$. Now the increasing points $(s,A_n)$ are outside $U$ but have
supremum $(s,E')\ge(s,E)$, a contradiction.

**Common properties.** Compactness comes from the bottom. Every nonempty open contains the top, so
the space is Baire. An irreducible closed set contains its join. Each separate test of height or
absence at the join holds at a member, hence every finite conjunction holds somewhere in the set by
irreducibility. This proves sobriety. Similarly a filter converging to two points converges to their
join. Apply this to ultrafilters on the intersection of two compact saturated sets to prove
coherence.

At positive heights, restrict to the open positive part. Every reply there misses only countably
many of the subbasic neighbourhoods of the target. The usual list strategy wins. At the bottom every
play converges. At the top $(1,\varnothing)$ no countable local base exists. Countably many basic
neighbourhoods omit only countably many ordinals in total, so $(1,\{\alpha\})$ belongs to them all
for some $\alpha$.

**Different compactness behaviour.** In the unrestricted version, the positive part is covered by
the opens omitting individual ordinals outside any prescribed finite $F$. No finite subfamily covers
$B(t,F)$, since at height one we can take exactly the finite set of tested ordinals as support. This
rules out core-compactness at the top. In the restricted version the band $h\ge t$ with $F$ absent
is compact. For an ultrafilter on the band take the membership limit of the supports and use height
$t$. For every rational $s<t$ the bound at $s$ is closed under membership limits. The basic tests
give convergence. Raising $t$ slightly now provides compact neighbourhoods. This proves local
compactness.

Consequently the issue of character alone is independent even for a **compact, coherent, sober,
Baire, locally compact Scott space of a complete lattice**. See
[Lattice.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Lattice.lean) and
[Outcomes.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Outcomes.lean).

**Using the lattices.** All 24 bits of a binary topological sum are the conjunctions of the two
input bits. For each of the 48 sum recipes, change only the first-countability bit of the target to
true. The resulting word already has a recipe in `w-space.json`. Taking the sum with the indicated
lattice clears precisely this bit. All other negative bits of the lattice are already negative in
that word. The
[Lean transfer](../../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Sums.lean) proves
this for the full parameterized pattern, and `check.py` verifies the input words and conjunctions.

## Four nonsober profiles

Use the locally compact Scott W dcpo from the [construction](../Construction.md). It is noncompact
and non-Baire. Adjoining a least point makes it compact. The old open part remains dense, so the
dense open sequence with empty intersection still witnesses non-Baireness. Nonsobriety persists, for
instance by the original irreducibility and absence of a greatest point. Adjoining an isolated
greatest point makes the space Baire, preserves the compactness bit, and leaves the nonsober old
space closed. This gives all four combinations. The W strategy on the old points extends to the new
space, with a trivial strategy at either new point. The remaining negative bits follow from the
general implications. In particular sobriety would follow from well-filteredness with local
compactness, from coherence with core-compactness, or from first countability by PR 3098. See
[Four.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Four.lean) and
[Study.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Study.lean).

## A compact $T_1$ W-space

For each $\alpha<\omega_1$ take a countably infinite row $R_\alpha$ and a point $b_\alpha$, its tip.
A nonempty open set contains all but finitely many entire ordinary rows. Its trace on the tips is
empty or cofinite. If it contains $b_\alpha$, it contains cofinitely many points of $R_\alpha$.

Singletons are closed. The space is Baire since countably many nonempty opens contain a common whole
row. A set $K$ is compact exactly when $K\cap R_\alpha$ infinite implies $b_\alpha\in K$. Necessity
follows by exposing the points of that row one at a time while covering everything outside the row
and its tip. For sufficiency use one open to cover almost all ordinary rows, and if necessary one
containing a tip to cover almost all tips. Finitely many more cover the remaining tips, leaving
finitely many ordinary points. This proves compactness of the space and coherence. The tips form an
infinite cofinite subspace, so an infinite proper subset of the tips is compact and nonclosed.
Well-filteredness fails using the filtered family of cofinite subsets of the set of tips, with empty
intersection. At an ordinary point no neighbourhood is way below the open set of all ordinary
points. Every neighbourhood contains a full row which can be exposed one point at a time in an open
cover of that open set.

A countable list of neighbourhoods contains a common ordinary point different from the target. For
the game, stay in the ordinary part at an ordinary target. After each reply forbid its whole row
including the tip, except for the target. When the target is the tip of the reply's row, forbid only
the reply if it differs from the target. Intersect the restrictions so far. Any fixed neighbourhood
can be missed only finitely often, since at an included tip only finitely many points of its own row
are exceptional. See
[RowExample.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/RowExample.lean).

## Reproduction and scope

Run `python3 check.py` here for the finite calculation. To verify the initial catalogue and exact
candidate sets, run `PYTHONPATH=src python /path/to/scott-games/study/check.py --project` from the
root of a checkout of the pinned PR with its Python dependencies installed. The script reads the
checkout and checks the supplied data. It does not register the study or modify its files. The
replay, the new Lean results and the arithmetic of the table are separate checks. No claim is made
that the checkout already contains these new recipes, or that the Python enumeration was formalized.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
