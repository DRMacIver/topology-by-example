# The 25-coordinate core

Consider a subspace $Y$ of $X$. On each space retain emptiness, having at most one point,
finiteness, discreteness, $T_0$, $T_1$, Hausdorffness, compactness and connectedness.
Here and throughout the experiment, `connected` allows the empty space. Retain all seven
image conditions from the [experiment](README.md). There are **2,463** possibilities.

This is a finite calculation with informal mathematical proofs. The
[program](../../src/topology_by_example/subspaces/core.py) computes two sets of masks
independently. The first consists of explicit spaces obtained from the constructions below.
The second consists of every mask satisfying elementary necessary conditions. They agree
mask for mask. The full SAT projection also agrees with both sets. Lean checks a number
of the ingredients, including the [discrete subspace arguments](../../lean/TopologyByExample/Theorems/Subspaces/Core.lean)
and [sum formulas](../../lean/TopologyByExample/Theorems/Subspaces/Sums.lean).
The complete enumeration has no Lean certificate.

Run `uv run python tools/subspaces.py --core-only --core work/core.tsv` to reproduce the first
two sets without loading the inventory. Omitting `--core-only` checks the full projection too.
Each row gives the mask, all 25 signs, and its first construction. The least significant bit
is the first sign. Numerical arguments of operations refer to earlier masks, except for the
last argument of a point extension, which says whether to put the new point in $Y$.

## Necessary conditions

There are 24 choices on one side. An empty space has at most one point. A space with at most
one point is connected, discrete and finite. A discrete space is Hausdorff, which implies
$T_1$, which implies $T_0$. A finite space is compact and a finite $T_1$ space is discrete.
A compact discrete space is finite. A connected discrete space has at most one point.

For each of the $24^2$ pairs and each of the $2^7$ image patterns apply the following tests.

* The first seven ordinary signs pass from $X$ to $Y$. Equality forces identical signs
  and an open, closed, dense image. The only subset of the empty space is itself.
  A proper subset of a singleton is empty. Closed and dense together imply equality.
* The empty image is clopen, nowhere dense, locally closed and has compact closure.
  Open or closed implies locally closed. A locally closed dense set is open, being
  relatively open in its closure. An open nowhere dense set is empty. A dense nowhere
  dense set forces $X$ empty.
* Compact $X$ gives compact closure. For a dense image this condition is equivalent to
  compactness of $X$, and for a closed image to compactness of $Y$. A compact subset
  of a Hausdorff space is closed, as is a finite subset of a $T_1$ space.
* In a $T_1$ or finite $T_0$ space every singleton is locally closed. For the finite
  case intersect all open neighbourhoods of the point and take the trace on its closure.
  Any other point of this trace would have exactly the same neighbourhoods. In either
  case every discrete subset is locally closed. At each of its points take an open
  neighbourhood isolating the point in the subset and making it relatively closed.
  The subset is closed in the union of these neighbourhoods. In a discrete ambient
  space every image is clopen.
* The closure of a connected set is connected. A connected space has no nonempty
  proper clopen subset. In such a space a proper discrete subset which is closed,
  or whose ambient space is $T_1$, is nowhere dense. Indeed, a locally closed set
  whose closure has interior itself has interior, by relative openness and density
  there. For a discrete set this would give an open singleton. This singleton is
  closed in either case, a contradiction. The same interior argument shows that
  a locally closed set of at most one point is open or nowhere dense.

## Starting examples

For every preorder on at most four labelled points take the topology of upper sets and
all subsets. Equivalently, list least open neighbourhoods $U_i$ with $i$ in $U_i$
and $U_j$ contained in $U_i$ whenever $j$ belongs to $U_i$. Subspaces use intersections
with these neighbourhoods. Distinct neighbourhoods characterize $T_0$, and all of
discreteness, $T_1$ and Hausdorffness mean every neighbourhood is a singleton at
minimum. Connectedness is reachability along undirected edges joining a point to
members of its least neighbourhood. A point belongs to the closure precisely when
its least neighbourhood meets the set. This computes all the image signs, including
local closedness by testing openness relative to that closure. The
[tests](../../tests/test_subspace_core.py) also compute these facts from open sets directly.

The sixteen infinite examples are as follows.

* Take the identities of the line, the unit interval, the discrete naturals and
  the cofinite naturals. In the last space every nonempty open set is cofinite,
  so it is compact, connected and $T_1$, and fails Hausdorffness.
* Take the integers in the line. In the unit interval take its interior, the
  sequence $1/n$ for positive $n$ without zero, a singleton and the closed left half.
  The integers are closed discrete and noncompact. The sequence has only zero as
  a missing limit point. Both sets are nowhere dense, as is the singleton.
* Delete the limit of a convergent sequence. Also take the discrete sequence
  in a space with two distinct limits, where neighbourhoods at each contain a
  tail and may omit the other limit. Both ambients are compact and disconnected.
  The second is $T_1$ and the limits cannot be separated. Each image is open dense.
* Add one boundary point to the interior of the closed square. The resulting
  connected dense subset is neither open nor compact. It lies between a connected
  set and its closure, and the omitted boundary accumulates at the added point.
* Give the integers with an extra greatest point the topology whose proper
  nonempty opens are the final segments beginning at an integer. Take just the
  greatest point. It is dense and fails to be open. The ambient is $T_0$,
  hyperconnected and noncompact, as witnessed by the cover by those segments.
* Replace each point of the interval by two points, or replace one point by two,
  or replace one point by countably infinitely many. A basic neighbourhood uses
  the chosen point and all fibres over a punctured open neighbourhood of its
  projection. Take a section. It is a copy of the interval, connected and dense,
  forcing the ambient connected. The ambient is $T_1$ with inseparable points
  in a split fibre. With finitely many choices it is a finite union of compact
  sections. An infinite fibre is closed discrete, precluding compactness. The
  section is open exactly in the two examples that split just one point.

## Operations on inclusions

For disjoint sums take conjunction on each side except that two nonempty summands
destroy connectedness and the at-most-one-point condition. Every image condition
is a conjunction across the summands except properness, which is a disjunction.
The traces on the clopen summands compute closure and interior separately.

For products of nonempty inclusions use conjunction for each space sign. Each
factor is both a subspace and a continuous image. For the image use conjunction
except for properness and nowhere density, which are disjunctions. Closures and
interiors of rectangles are computed coordinatewise, and relative openness of
the rectangle in its closure is likewise tested in both factors. An empty factor
gives the actual signs of the empty product space or empty image as appropriate.

For the **closed extension** add a generic point. Every nonempty open set consists
of this point and an old open set, possibly empty. For the **open extension** add
a point whose only open neighbourhood is the whole space, retaining all old open
sets. Both extensions are connected and have the original finiteness and $T_0$
signs. Unless the old space is empty, neither is $T_1$ or discrete. The closed
extension is compact exactly when the old space is, and the open extension is
always compact. Apply the same description to the subspace if the new point is included.

* Omit the generic point. The old closure is unchanged, nowhere dense in the
  extension. Closedness and local closedness persist in both directions, and
  openness requires an empty image. Include it instead and the image is dense,
  with openness tested on the old space and closedness equivalent to equality.
* Omit the point of the open extension. Openness and local closedness are tested
  in the old space. For a nonempty image the closure gains the new point so
  closedness fails and density has its old value. Include the point instead and
  closedness and density have their old values. Openness requires equality,
  and relative openness in the closure requires closedness. In both variants
  nowhere density has its old value except when the new point alone fills the
  whole space. Every closure in this extension is compact.

For a proper inclusion one may **double an exterior point**. Give the double the
inverse image topology by the collapse map. This destroys $T_0$. Alternatively,
when $X$ is $T_1$, also make the original copy open, giving a $T_0$ space with the
two points comparable and hence failure of $T_1$. In each case the old space embeds,
the new point is inseparable from its twin and compactness is equivalent by
the collapse and the finite addition. The closure of $Y$ is the inverse image of
its old closure. This and the fact that the collapse is open give the same image
signs, including compactness of the closure by the same finite addition argument.

Finally let $X$ be connected with at least two points and let $Y$ be nonempty.
Join spaces at one point by the quotient of their disjoint union. Each piece
embeds and is a retract. The union is connected, compact exactly when both pieces
are compact, and retains $T_0$, $T_1$ or Hausdorffness precisely when both have
the respective property. For separation one can use the two retractions, which
together distinguish points.

* For $T_1$ ambient and a point outside $Y$, join two copies of $X$ at that point,
  retaining the two copies of $Y$. The subspace becomes their disjoint sum. The
  closure is the union of the two closures, and all image signs persist. Instead
  attach an interval or a closed ray at that exterior point and keep only the
  original $Y$. Density is lost and the ray makes the ambient noncompact.
* For $T_1$ ambient attach cofinite naturals or cocountable reals at a point of
  $Y$. Both attachments are connected $T_1$ spaces which fail Hausdorffness. The
  second fails compactness, having an infinite closed discrete countable subset.
  The inclusion becomes proper, nonopen and nondense. In both attachment cases
  the old ambient is closed, so closure and relative openness in it are unchanged.
  Nowhere density is unchanged too. A nonempty open subset of the old closure
  in the old ambient contains a point away from the junction, since the connected
  nontrivial $T_1$ ambient has no isolated points. Away from the junction the old
  open sets remain open.
* Without $T_1$, attach an exterior ray only when $Y$ is open, closed or nowhere
  dense. The old ambient remains closed, since the endpoint of the ray is closed.
  Nowhere density persists by restriction to the old space, since an open subset
  of the closure must be contained there. When it fails, an open $Y$ already
  gives interior away from the junction, and for closed $Y$ the junction is
  outside the closure. Thus this operation also has exactly the advertised signs.

Every operation adds only witnessed masks. Iterating until no new ones appear
terminates in the finite set of masks. Agreement with the necessary conditions
then gives the stated classification.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
