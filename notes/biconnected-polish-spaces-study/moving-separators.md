# Moving countable separators in the Polish biconnected problem

The [fixed list argument](descriptive-complexity.md) uses a colouring of
one countable set. Here the positions of the marks may change with the cut.
In particular their union can be uncountable. This yields a structural
constraint on **any** counterexample in certain models of set theory.

A *candidate* is a nondegenerate biconnected Polish space without a
dispersion point. A *cut* of a space $X$ consists of two nonempty disjoint
open sets $U,V$. Its remainder $X\setminus(U\cup V)$ is a closed separator.
A set is split by a colouring if it contains points of both colours.

## Statements

A region consists of two nonempty disjoint open sets $L,R$ in $X$ and
an analytic set $E$ of eligible points in $W=X\setminus(L\cup R)$.
We require that **each quasicomponent of $W$ contain only finitely
many points of $E$**. In other words, for each $x\in E$, all but
finitely many $y\in E$ can be separated from $x$ by a relatively
clopen subset of $W$, possibly different for different $y$.

A cut uses the region when $L\subseteq U$, $R\subseteq V$ and the
remainder is a countable subset of $E$. A region *captures* a set $S$
if the remainder of some cut using it is contained in $S$. The sides
can change when passing to the smaller separator.

Let $\mathfrak p$ be the least size of a family of infinite subsets
of $\mathbb N$ whose finite intersections are infinite and which has
no infinite pseudointersection. Such a pseudointersection would be
almost contained in every family member. We use
$\aleph_1\leq\mathfrak p\leq\mathfrak c$.

**Theorem.** Suppose $\aleph_1\leq\kappa<\mathfrak p$. Fix at most
$\kappa$ regions of a second countable Hausdorff analytic space $X$
which stays connected after every finite deletion.

1. We can colour at most $\kappa$ points of $X$ so that **every**
   completion of this partial colouring splits every cut using these
   regions.
2. If $X$ is a candidate, there is a countably infinite closed separator
   of $X$ captured by none of the regions.

In particular, in a model of Martin's axiom with $\mathfrak c>\aleph_1$,
any stock of regions capturing all countable closed separators of a
candidate must have size at least $\mathfrak c$. There are enough
regions if we allow one for each cut. A countable closed remainder is
zero-dimensional, so one can take the sides themselves as anchors and
the entire remainder as the eligible set. There are at most continuum
many pairs of open sets.

**Independence of a variant.** Consider the assertion that there is
a candidate with a countable stock of regions such that every colouring
of the whole space admits a monochromatic cut using one of them.
This follows from $V=L$ by the fixed list result. It implies
$\mathfrak p=\aleph_1$ and fails under $\mathrm{MA}_{\aleph_1}$.
The countable list of eligible sets may consist of uncountable analytic
sets. The bit and region can depend on the colouring. Requiring the
stock to capture every countable closed separator would be stronger.
We make no such assertion about the example in $L$.

The [Lean theorems][Obs] are named `split_regions`, `escaped_separator`
and `p_le_of_captured_separators`. The [split certificate][Split] has the
same scope as in the [fixed list note](descriptive-complexity.md).
All candidates have the finite deletion property by
[the finite removal theorem][Finite].

## One analytic family

Fix a region and one bit $b$. Take a jointly open family of cuts
$U_z,V_z$ with the given anchors, for $z\in Z=\mathbb N^{\mathbb N}$.
Suppose continuous maps $d_n:Z\to E$ enumerate at least the omitted
points of each cut. They may repeat points and include extra ones.

We prove that
$$
A(Z)=\{c\in 2^E:\exists z\in Z\ \forall n\ c(d_n(z))=b\}
$$
is meagre, using the product topology, even if $E$ is uncountable.
We need no regularity assumption on $A(Z)$. The proof produces a
continuous function $f:W\to Z$ if $A(Z)$ is nonmeagre. Apart from
finitely many $x\in E$, the list indexed by $f(x)$ then avoids $x$.

### The case where distinct sites can always be separated

First suppose distinct points of $E$ are separated by clopens of $W$.
For $P\subseteq Z$ use $A(P)$ for the corresponding set of colourings.
Call $P$ positive when $A(P)$ is nonmeagre. Here are three basic facts.

* If a positive $P$ is covered by open sets, one of them cuts out a
  positive part of $P$. Use the countable base of $Z$. Consequently
  some $z\in P$ has positive intersection with $P$ in every neighbourhood.
* For each positive $P$ there is a finite $B\subseteq E$ such that
  avoiding any finite $H\subseteq E\setminus B$ still leaves a positive
  family in $P$. To see this, take a finite coordinate cylinder in
  $2^E$ on every nonempty open part of which $A(P)$ is nonmeagre.
  Such a cylinder exists by the [local criterion for meagreness][Local].
  Take its coordinates as $B$. Prescribe $1-b$ on $H$. All the witnesses
  for the remaining colourings avoid $H$. We may drop from $B$ any
  points unused by every list in $P$.
* At any given position $n$, a positive $P$ has a positive subfamily
  with constant $d_n$, or some clopen $C$ of $W$ divides $P$ into
  two positive subfamilies according as $d_n$ lies in $C$ or outside.
  For the latter, take $z$ as in the first fact. Discard its label
  fibre, which by assumption is small. Take another such $z'$ in the
  remaining family and separate their labels by a clopen. Continuity
  gives positivity on both sides.

Call $(P,B)$ as in the second fact a node, and the points of $B$ its
pins. The pins can change on passing to a subfamily. A point declared
forbidden before making a refinement need never appear among its new
pins. See [Pins][Pins] and [Alternatives][Alt].

### Three refinements

At step $n$ start with a node $(P,F)$. Make three child nodes
$(P_i,B_i)$ satisfying the following conditions.

1. Each $P_i\subseteq P$ lies in a parameter cylinder of length $n+1$.
2. The three sets $B_i\setminus F$ are pairwise disjoint.
3. Each pair of the three sets $d_n(P_i)\setminus F$ can be separated
   by a clopen of $W$.

For the first two conditions choose the children in order. Before each
choice forbid the new pins of all earlier choices. For the third
condition, refine the three pairs successively. In each pair keep the
third child's new pins forbidden. Previously established clopen
separations persist on passing to subfamilies.

Here are the details for a pair. Forbid the other two children's new
pins on the first child. If the $n$th label can be made constant, say
$x$, on a positive subfamily, take it and choose pins for that subfamily.
If $x\in F$ the first set to separate is empty. Otherwise on the
second child forbid $x$ as well as all the new pins on the first and
third children. The forbidden points miss the current pins of the
second child, by the preceding choices. The resulting positive family
has labels different from $x$. Separate $x$ from the label of one of
its points of positivity, and retain the positive subfamily on that
side of the clopen.

In the other case, retain **two** alternatives for the first child
on opposite sides of a clopen $C$. On the second child forbid the
union of the new pins of both alternatives and of the third child.
Choose any positive refinement of the second child deciding membership
of its label in $C$. Keep the opposite alternative for the first child.
This proves all three conditions.

We can now choose a child locally constantly on $W$. Each of the two
triples of sets in conditions 2 and 3 has pairwise disjoint clopen
supersets. For condition 2 use finite intersections and unions of
clopen separators for the finitely many pins. In either case if $C_{ij}$
contains set $i$ and misses set $j$, use
$$
C_{12}\cap C_{13},\quad C_{12}^c\cap C_{23},\quad C_{13}^c\cap C_{23}^c.
$$
At most one child is forbidden by the first triple at the current
point and at most one by the second. Take the first remaining child.
This is the reason for three choices. See [Three][Three].

### The limit and the contradiction

Starting with $P=Z$, iterate the construction at $x\in W$. Each finite
stage is locally constant in $x$, and parameter prefixes lengthen.
The unique limit $f(x)$ is continuous in $x$ and is in the closure of
every chosen parameter family. All parameters in $Z$ code valid cuts,
so the families themselves need not be closed.

For $x\in E$ outside the finite initial pins, induction keeps $x$ out
of the pins along the entire chosen branch. At step $n$ all possible
$n$th labels lie in a clopen missing $x$ together with the finitely
many parent pins. This is a closed set missing $x$. Continuity gives
$d_n(f(x))\ne x$. See [Selection][Selection].

Paste using the original anchors and the side decisions at $f(x)$
on $W$. The sides are open by joint openness, as in the
[fixed list proof](descriptive-complexity.md). Only the finitely
many initial pins could be left over. Their deletion would disconnect
the space. This contradiction proves meagreness.

### Allowing finite classes of sites

Let $q:W\to 2^{\operatorname{Clop}(W)}$ record clopen membership.
It is continuous, and on $E$ its fibres are finite. For a fixed $b$
send a colouring of $E$ to one of $q(E)$ by giving a class colour $b$
if any member has colour $b$. The map is continuous since every class
is finite. It is open because through each colouring there is a
continuous section. For a changed class bit, give all points of that
class the new bit. Otherwise keep their original colours.

Preimages of meagre sets under continuous open maps are meagre.
If $A(Z)$ is nonmeagre, the colourings admitting a witness for the
lists $q\circ d_n$ are therefore nonmeagre. Apply the preceding
selection to these lists in the binary cube, and compose the result
with $q$. The initial exceptions are finitely many classes, hence
only finitely many sites. The same pasting argument gives the
contradiction. Restriction from $2^X$ to $2^E$ is also continuous
and open. See [Quasi][Quasi] and [Regions][Regions].

## From one family to all cuts

A code for a cut using the region is a pair of open-set codes and a
sequence of parameters for a continuous surjection $Z\to E$. Empty
$E$ cannot support a cut. Require the sides to contain the anchors,
be disjoint and cover everything except possibly the points on the
list. Failure is witnessed by a single point of $X$, with a Borel
test on the code and a parameter for that point. The valid codes
therefore form a coanalytic set in a Polish space.

The crucial order of quantifiers is to take a rank on the **uncoloured**
codes first. Evaluation of an arbitrary colouring at a moving point
is unnecessary in this descriptive argument. The rank gives $\aleph_1$
analytic pieces, each of which can be parametrized continuously by
$Z$ if nonempty. The preceding proof applies on each piece. Every
actual countable monochromatic remainder has some exact enumeration,
so we have the needed cover by meagre sets. See [Enumeration][Enum].

The total number of meagre sets for all the regions and both bits
is at most $\kappa$. Use the forcing of finite partial functions
$X\to 2$ ordered by extension. This is $\sigma$-centred since
$|X|\leq\mathfrak c$ and $2^X$ is separable by the
Hewitt–Marczewski–Pondiczery theorem. For each member of a countable
dense set, the conditions it extends form a centred family.
Avoiding each meagre set requires meeting only countably many dense
open sets. By Bell's theorem $\kappa<\mathfrak p$ suffices for the
relevant instance of Martin's axiom. Keep just one finite condition
from the filter for each dense open set. Their union is a partial
colouring on at most $\kappa$ points and any completion works. This
proves part 1. See [Cubes][Cubes].

For a candidate, complete the colouring so both colours meet every
uncountable closed set. There are at most continuum many such sets
and each has size continuum by the perfect set theorem. At each
stage fewer than continuum many points have already been used.
This argument does not require regularity of the continuum.

If both colours met every closed separator, each would be connected
by complete normality. Indeed a separation of a colour class gives
disjoint ambient open sides covering it, so their complement would
be a missed separator. Neither class could be a singleton, since any
single point can be avoided by a separator. This contradicts
biconnectedness. Consequently some closed separator is monochromatic.
It is countable, is infinite by finite deletion, and cannot contain
the remainder of any cut using the proposed regions. This proves
part 2. See [Bernstein][Bernstein] and [Obstruction][Obs].

## Remaining issue

Even a countable dispersion set only tests which points connected
subsets must meet. The theorem above imposes no common dispersion
set on the cuts. Its remaining extra hypothesis is control of
quasicomponents of the closed regions between common open anchors.
The distinction between total disconnectedness and total separation
is important here. A totally disconnected noncompact space may have
large quasicomponents. No implication from the known countable
dispersion theorem to the required control has been proved.

[Finite]: ../../lean/TopologyByExample/Theorems/BiconnectedFiniteRemoval.lean
[Local]: ../../lean/TopologyByExample/Theorems/LocalMeagre.lean
[Pins]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Pins.lean
[Alt]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Alternatives.lean
[Three]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Three.lean
[Selection]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Selection.lean
[Quasi]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Quasi.lean
[Regions]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Regions.lean
[Enum]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Enumeration.lean
[Cubes]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Cubes.lean
[Bernstein]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Bernstein.lean
[Obs]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Obstruction.lean
[Split]: ../../lean/TopologyByExample/Wip/LiphamComplexity/VariableSplit.lean

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
