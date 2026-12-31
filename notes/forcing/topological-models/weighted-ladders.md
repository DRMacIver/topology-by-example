# Separating each cut without separating every point

There is a [model of GCH and diamond](../../../lean/TopologyByExample/Forcing/VariableLadders/Result.lean)
in which every completely normal Corson compactum is hereditarily
paracompact, yet a normal first-countable $T_1$ space has a closed
discrete set of size $\aleph_1$ without disjoint neighbourhoods.
This gives $Hp$ and $¬F$ in the [conditional table](conditional.md).
The role of diamond in the ground model is to protect a single
obstruction to disjointness. In the extension there is a direct
way to read a diamond sequence from the generic function.

## The space

Put $W=\omega_1$. On a stationary set $S$ of countable limit ordinals
take strictly increasing cofinal maps $h_e\colon\omega\to e$ and
weights $f_e\colon\omega\to\omega$. Join $e$ to $h_e(i)$ by an
edge of weight $i$ at the upper end and $f_e(i)$ at the lower end.
Take one isolated point for each edge and one further point for
each vertex. A basic neighbourhood of a vertex consists of that vertex
and the incident edges of weight at least $n$ there.

Here is the [condition on the weights](../../../lean/TopologyByExample/Forcing/VariableLadders/Edges.lean).
For every cut $A\subseteq W$ there should be a $g\colon W\to\omega$
such that for each $e\in S$, for all sufficiently large $i$,

$$
 f_e(i)<g(h_e(i))\quad\text{or}\quad(e\in A\iff h_e(i)\in A).
$$

Raise $g(e)$ past the exceptional indices on the ladder at $e$.
Now the two sides of the cut have disjoint open neighbourhoods.
This proves normality. For two disjoint closed sets, choose the cut
to separate their vertices, remove from each neighbourhood the
opposite closed set, then add the isolated points on the appropriate
side. Each edge has finite weight, so the space is $T_1$.

The vertices form a closed discrete set. Pairwise disjoint basic
neighbourhoods would give a single $g$ satisfying the strict inequality
eventually on every ladder, with no colour alternative. We shall prevent
this. See the [weighted graph lemma](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Edges.lean)
and its [application to ladders](../../../lean/TopologyByExample/Forcing/VariableLadders/Bridge.lean).

## The forcing

Start with GCH and diamond. Write $\lambda=\omega_2$. A
[condition](../../../lean/TopologyByExample/Forcing/VariableLadders/Cuts.lean)
is a countable partial function $p\colon\lambda\times W\to\omega$,
ordered by extension, with the following restriction. Each strip
$c<\lambda$ is assigned a name for a cut $A_c$ using earlier strips.
For each $e\in S$, eventually in $i$, if $p(c,h_e(i))$ is defined,
then either

* $p(c,h_e(i))>f_e(i)$, or
* $p$ decides the same colour in $A_c$ for $e$ and $h_e(i)$.

A positive label for $x\in A_c$ is a condition on strips below $c$.
Decide yes by extending one such label and no by conflicting with them
all. Both decisions persist under extension. Two conditions that agree
on their common domain have [legal union](../../../lean/TopologyByExample/Forcing/VariableLadders/Union.lean).
Thus decisions are dense. They only depend on the restriction below $c$,
and replacing an initial segment by a strengthening preserves legality.

[Bookkeeping](../../../lean/TopologyByExample/Forcing/VariableLadders/Book.lean)
lists every hereditarily small relation cofinally often, retaining
at strip $c$ only pairs of a vertex and a legal label below $c$.
Here small means of cardinality at most $\aleph_1$. By CH the
[$\aleph_2$ chain condition](../../../lean/TopologyByExample/Forcing/VariableLadders/ChainCondition.lean)
follows by thinning countable supports to a $\Delta$-system and agreeing
on the root. Hence every name for a cut has [small positive labels](../../../lean/TopologyByExample/Forcing/VariableLadders/Labels.lean)
on a bounded set of strips and occurs on some later strip.

Any finite assignment on fresh positions is legal. We can also
[fill a strip](../../../lean/TopologyByExample/Forcing/VariableLadders/Cover.lean)
up to any countable height. On the new positions choose values high
enough eventually on each of the countably many ladders ending at or
below that height, using almost disjointness of their ranges. Higher
ladders use only finitely many of the positions. In particular for
any fixed ladder a single condition in the generic filter assigns
all values on it at a given strip. This yields the required
[separator for the cut](../../../lean/TopologyByExample/Forcing/VariableLadders/Colourings.lean).

Keep a stationary set of heights outside $S$. For a countable elementary
submodel $K$ with such a height $e=K\cap W$, meet the dense sets in
$K$ by conditions in $K$ below a prescribed member. Their
[union is legal](../../../lean/TopologyByExample/Forcing/VariableLadders/Masters.lean).
All positions have height below $e$, and on each participating strip
the dense sets ensure that every bounded initial segment below $e$
is filled by a single condition. The only ladder needing a further
check would be the one at $e$. This gives no new countable sequences
of ground elements. Together with the chain condition and size bound
this [preserves GCH](../../../lean/TopologyByExample/Forcing/VariableLadders/Run.lean).

## Making a simultaneous separator fail

This time we need a model $K$ at a height $e$ **in** $S$. Write
$s_i=\{(h_e(l),f_e(l)):l<i\}$. A test $T$ is a set of tuples
$(s,x,j,m,t)$ consisting of a finite history, a vertex, a natural
number, a countable ordinal and a condition. At stage $a\le\lambda$
a condition $q$ on strips below $a$ is
[good for $K$](../../../lean/TopologyByExample/Forcing/VariableLadders/Tests.lean)
if for each test $T\in K$ and arbitrarily large $i$ one of the following holds.

1. No $(s_i,e,j,m,t)\in T$ has $t$ on strips below $a$ compatible with $q$.
2. Some $(s_i,h_e(i),f_e(i),m,t)\in T$ has $m<h_e(i+1)$ and
   $t\in K$ on strips below $a$ contained in $q$.

Goodness persists when $q$ is strengthened at the same stage.
To see its force, at the last stage take the test asking for a positive
label for $g(x)=j$, with any history and $m=0$. Start below a condition
where values of the function are densely available at every argument.
The first alternative is impossible. The second gives
$g(h_e(i))=f_e(i)$ for arbitrarily large $i$ on **one** ladder.
The [genericity argument](../../../lean/TopologyByExample/Forcing/VariableLadders/Witness.lean)
therefore needs a good strengthening for some suitable $K$ below
each starting condition.

### At stage zero

[Arrange the ladders](../../../lean/TopologyByExample/Forcing/VariableLadders/Prediction.lean)
so that for any prescribed parameters there is such a $K$ containing
them for which the empty condition is good at zero. Only tuples with
$t=\varnothing$ matter. Code the relevant relations by subsets of
$W$ and use diamond to guess their restrictions below $e$ in a
countable list. More precisely, take an elementary hull of size
$\aleph_1$ and code its elements by ordinals below $W$. Use the
guesses at closure points of the coding and hull operations. The
elements with codes below $e$ then form $K$, and the relations
belonging to $K$ have their restrictions on the list. Reserve an
unused tag in the code. This leaves stationarily many heights with
the full initial segment as guess outside the ladder domain.

At $e$ [run through the list](../../../lean/TopologyByExample/Forcing/VariableLadders/Paths.lean)
with each entry visited infinitely often, imposing lower bounds cofinal
in $e$ on $x$. If possible with the current history, choose a tuple
with $x$ above the bound and above the previous $x$ and $m$, and set
$h_e(i)=x$, $f_e(i)=j$. Otherwise take an arbitrary sufficiently high
$x$ and weight zero. If a tuple at $e$ exists in the original relation,
elementarity gives one below $e$ above the prescribed bounds, since
the finite history belongs to $K$. This proves the
[initial assertion](../../../lean/TopologyByExample/Forcing/VariableLadders/Zero.lean).

### Extending a good condition

The [induction](../../../lean/TopologyByExample/Forcing/VariableLadders/Induction.lean)
lifts a good condition $q$ at $a$ to a good condition at $b\ge a$
extending also a prescribed $r\in K$ on $b$ whose restriction to $a$
is contained in $q$. Both stages belong to $K$.

At a [successor](../../../lean/TopologyByExample/Forcing/VariableLadders/Successor.lean)
$b=a+1$, strengthen $q$ to decide the colour $w$ of $e$ at strip $a$.
Extend $r$ successively inside $K$, keeping its initial segment
contained in $q$. Handle every test and lower bound on $i$, and fill
strip $a$ cofinally below $e$. At each step
[project the test](../../../lean/TopologyByExample/Forcing/VariableLadders/Projection.lean)
to stage $a$. Keep the history, $x$ and $j$. Replace its condition
$t$ by the restriction of a common extension $u$ of $t$ and the
current $r$. Enlarge $m$ if necessary. Require the following.

* The restriction of $u$ decides colour $w$ at $x$.
* On strip $a$, $u$ covers the history and any newly assigned value
  there strictly exceeds the corresponding weight.
* All positions of $u$ on that strip have height below $m$.

Apply goodness at $a$, choosing $i$ large enough for the desired
amount of filling. In the second alternative take witnesses inside
$K$. Any new ladder position on strip $a$ has index at most $i$
by the bound on $m$. At smaller indices its value is high. At index
$i$ the colours agree by the choice of $w$. In the first alternative
just extend $r$ by covering the finite history with high values where
needed. In either case fill the remaining holes below $h_e(i)$.
Every further extension containing $q$ and this enlarged $r$ preserves
the answer. Indeed, a compatible request at $e$ in the first case
would, by taking a union and bounding its strip, contradict the
projected refusal. The union at the end is legal even at $e$ since
the initial $r$ is bounded there and all new ladder entries are safe.

At a limit $b$ take a second countable elementary model $H$
containing $K$ and the data, with height outside $S$. Work up
[successive stages](../../../lean/TopologyByExample/Forcing/VariableLadders/Progress.lean)
cofinal in $K\cap b$, keeping $r$ in $K$ and the good approximation
in $H$. Project a test as above using just a common extension and its
restriction. A positive answer supplies witnesses in $K$, while a
refusal persists under further extension. Lift to the next stage
using the induction hypothesis inside $H$. Arrange also to fill the
participating strips up to heights cofinal in $H\cap W$. The
[final union](../../../lean/TopologyByExample/Forcing/VariableLadders/Combine.lean)
is legal as at a height outside $S$. It extends all the conditions
from $K$ because their strips lie in $K\cap b$.

## Why the extension satisfies Hp

Use the [unpredictability principle](../../../lean/TopologyByExample/Forcing/TreeNormality/UnpredictableModel.lean).
For stationary $E\subseteq W$ and a relation $Q$, we want a subset $A$
of $W$ defeating every $r\colon W\to W$. At height $e$ the answer at
$n$ is yes if $Q(e,n,x,r(x))$ for some $x<e$. For each $r$ and
$h\colon W\to W$ there must be a positive $e\in E$ closed under $h$
at which arbitrarily late answers disagree with membership of $e$ in $A$.
This [implies $Hp$](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ConeRules.lean).

Take labels for $E,Q$ on strips below $a$ and set $A=\{e:G(a,e)=1\}$,
where $G$ denotes the generic matrix. For $r,h$ begin with a condition
in the filter below which values of both are densely available. We need
to decide the answers before assigning $(a,e)$, even if $e$ carries
a ladder.

Work in the extension, with ground conditions extending the starting
one and having their restriction below $a$ in the generic filter. Each
ground dense requirement below the starting condition is still
[dense here](../../../lean/TopologyByExample/Forcing/VariableLadders/Refinement.lean).
Indeed one can extend the prefix first, meet the requirement and
then retain the resulting prefix by genericity. This order also permits
finite fresh assignments on strips at or above $a$.

Choose a countable elementary model of height $e\in E$. Run through
its dense sets inside it, activating finitely many strips at or above
$a$ at each step, eventually including every such strip in the model.
For a given dense set choose a function selecting an extension in it.
There is a [bound](../../../lean/TopologyByExample/Forcing/VariableLadders/Heights.lean)
$\beta<e$ such that for every finite fresh addition on the active
strips below $\beta$ the selected extension has all positions below
$\beta$. Obtain such a bound by closure under the function on finite
additions, then use elementarity. Before applying the function put
high values on every missing ladder position below $\beta$ on the
active strips if $e\in S$. There are only finitely many. Thus no
new low value is added along that ladder on an active strip.

The [resulting sequence](../../../lean/TopologyByExample/Forcing/VariableLadders/Fusion.lean)
lies in the ground model since there are no new countable sequences
of ground elements. Combine its union with a single generic prefix
extending all the prefixes and deciding membership in $E$ at $e$ and
the relevant countably many bits of $Q$. Such simultaneous decisions
follow from the [dense set argument](../../../lean/TopologyByExample/Forcing/VariableLadders/Many.lean)
at heights outside $S$. The union is legal. The prefix handles strips
below $a$ and activation protects the others at $e$. Decisions in the
elementary model give values of $r,h$ below $e$ at arguments below
$e$, so all the answers are settled. The position $(a,e)$ is free.
Put zero there if yes occurs arbitrarily late, and one otherwise.
This produces the required [dense failure of prediction](../../../lean/TopologyByExample/Forcing/VariableLadders/Unpredictable.lean).

## Reading diamond from the rows

Guess $D_e=\{x<e:G(x,e)=1\}$. For a name for $A\subseteq W$ and a
club, choose a function taking each ordinal to a higher member of the
club. Take a countable elementary model at a height outside $S$ as
in the proof of preservation. Its dense sets ensure that the
[union](../../../lean/TopologyByExample/Forcing/VariableLadders/GuessHeight.lean)
decides $A$ below its height $e$ and closes $e$ under the function,
so $e$ belongs to the club. No entry at height $e$ has been touched.
[Write the entire guess](../../../lean/TopologyByExample/Forcing/VariableLadders/GuessRow.lean)
at once, putting a one or zero at each $(x,e)$ for $x<e$. This adds only
one entry per strip. Hence the condition is legal, and the
[guesses are correct stationarily often](../../../lean/TopologyByExample/Forcing/VariableLadders/Diamond.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
