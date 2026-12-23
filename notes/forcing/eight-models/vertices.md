# A set of reals and a family of perfect trees

This is the initial construction for the [eight models](README.md).
Work in a ground model $V$ of $\diamondsuit$ on $\omega_1$, and write
$\kappa=\omega_2$. We shall use both $2^{\aleph_1}=\aleph_2$ and
$2^{\aleph_1}=\aleph_3$. Neither value enters this construction.

## Two requirements on the set of reals

Use a sequence $m_j$ of integers starting at $m_0\ge 16$. Put
$e_0(n)=n$ and $e_{r+1}(n)=2^{e_r(n)}$. Take
$m_{j+1}=e_{j+3}(m_j)$. In particular for each fixed $r$,
$$
 \left(\prod_{k<j} e_r(m_k)\right)^j=m_j^{o(1)}.
$$
A **list** for an alphabet sequence $H_j$ is a sequence of subsets
$L_j\subseteq H_j$. It covers $v$ eventually if $v(j)\in L_j$ for all
sufficiently large $j$. We use alphabets of size at most $e_r(m_j)$
for some fixed $r$, with width bounds $\lfloor m_j^\epsilon\rfloor$ for
arbitrary positive rational $\epsilon$. It suffices to use the standard
integer alphabets of these sizes. This convention allows taking powers,
products, alphabets of lists and vectors of length polynomial in $m_j$
by increasing $r$. The convention for widths allows any fixed finite
number of successive square roots with rounding down.

We want a fixed sequence $U=\{u_\nu:\nu<\omega_1\}$ of distinct
points of $2^\omega$ with two properties, required again in intermediate
extensions. Borel on a finite power of $U$ always means the restriction
of an ambient Borel test or map. Include arity zero.

* **Section property.** For each Borel relation $B(x,y)$ with $y$ a
  single variable there is a countable $D\subseteq U$ such that for
  every $x$, if there is a $y\in U$ distinct from all the entries of $x$
  satisfying $B(x,y)$, there is such a $y$ in $D$.
* **Localization.** For any Borel map $g:U^n\to\prod_j H_j$ there
  is a list of the requested width covering $g(x)$ eventually for
  every $x\in U^n$. The ends of the exceptional initial segments
  may depend on $x$. We shall even get the list in $V$.

In the first property one can avoid any given finite number of
additional vertices, by including them in $x$. Use unions for countably
many tests. Existential quantification over $U$ preserves Borelness on
finite powers of $U$, since one can search the countable set and the
diagonals. This also works for any finite string of quantifiers.

## The auxiliary forcing

We construct a ccc partial order $J$ of perfect subsets of $2^\omega$
ordered by inclusion, containing the cylinders and closed under nonempty
restrictions to cylinders. We use the corresponding trees and their
closed sets of branches interchangeably. For every finite $l$, $J^l$
is ccc and has the following Sacks property. Given a name for a function
in $\omega^\omega$, any condition and any positive ground width
$h(j)\to\infty$, a refinement forces inclusion at *every* $j$ in a
ground list of width $h(j)$. We also arrange the following facts.

1. Every condition of $J$ contains $u_\nu$ for unboundedly many $\nu$.
2. For every countable elementary model $M$ of a sufficiently large
   structure containing the construction, any tuple of distinct members
   of $U\setminus M$ supplies a $J^l$-generic over $M$. A condition
   in the model belongs to the generic just when each corresponding
   point belongs to its closed set.

Here and below generics over countable models refer to their transitive
collapses, with old objects labelled by the elements of the original
model. We keep the empty tuple and trivial product in this convention.

### Induction

Build a continuous increasing sequence of countable orders $J_\alpha$
starting with the cylinders. Keep old incompatibility permanent, and
keep a countable collection of predense sets in various finite powers
permanently predense. Say a set has been *sealed* when it has been
added to this collection. At a limit take unions. At each stage admit
the scheduled sets which are already present and predense. Schedules
are described below.

At stage $\alpha$ choose a filter $g_\alpha$ on $J_\alpha$ refining
a scheduled condition. Meet the dense open sets giving a unique point
$u_\alpha$, avoiding all previous points and all intersections of
incompatible conditions of $J_\alpha$. In fact such an intersection is
closed nowhere dense relative to every old tree, since otherwise some
cylinder restriction of that tree would be a common refinement. Meet
all sealed unary predense sets. For a sealed set $A$ in a higher
power, in every position require that the section
$$
 \{q:\text{inserting some }p\in g_\alpha
             \text{ into }q\text{ at that position gives a member of }A\}
$$
be predense in the remaining power. This takes countably many dense
requirements. For a given tuple of remaining conditions use predensity
of $A$ with any proposed first condition, then refine that first
condition below the corresponding component of a compatible member of
$A$. Seal these sections before passing to the next stage.

Consequently for a previously sealed $A$, distinct vertices chosen
at or after its sealing stage meet $A$ jointly, in any assigned order.
Use the section for the earliest vertex, then the one for the next,
and so on. In this argument the sections formed at a stage need only
be used with *later* vertices.

### Adding trees

At the successor step add finitely many perfect trees below prescribed
conditions and all their nonempty cylinder restrictions. In particular
we can add a different tree for each coordinate of any one finite
product condition. Each new tree is built by fusion. At a finite step
it has a finite front of disjoint cylinders carrying old perfect
conditions. Narrow any live condition by an old refinement, and
periodically split each into two disjoint cylinder restrictions, with
diameters tending to zero. The intersection of the decreasing unions
is perfect.

For each pair of incompatible old conditions make all fronts miss their
intersection, using relative nowhere denseness. To preserve predensity
of a sealed $A$, consider all tuples whose entries are old conditions
or cylinder restrictions of the proposed trees. These are countably
many requests, including repetitions of a proposed tree. Wait until
each requested cylinder is empty or contains enough leaves to assign
distinct ones to the occurrences of its tree. One can implement this
by revisiting requests infinitely often. For each fixed request with
nonempty final cylinders, unbounded splitting and small diameters
eventually suffice. Choose the leaves, use predensity in the old order
and narrow them to common refinements with the corresponding entries
of a single member of $A$. For the old coordinates take old common
refinements. The chosen leaves survive as restrictions to cylinders
in the new order, giving the desired compatibility. This construction
works alongside any schedule of splits with unboundedly many splitting
steps.

At a stage with a request for the Sacks property we are given a condition
of a product, a width $h$ and a sequence of sealed antichains with
integer labels deciding the coordinates of a name. Add trees below its
components. Schedule splitting slowly enough that when treating $j$
there are at most $h(j)$ tuples of current leaves, starting with one.
This is possible even for nonmonotone $h$ by using the minimum of its
tail. For each tuple in turn narrow the leaves below a member of the
$j$th antichain and record its label. Further narrowing respects the
earlier decisions. The ordinary fusion tasks can be interleaved between
these decisions. The product of the new trees forces the value into
the recorded list at every $j$, since restrictions to the corresponding
finite fronts are predense below the product.

### Scheduling and verification

Use CH to schedule every real code unboundedly often. In this way
schedule requests to start $g_\alpha$ below each condition, to seal
countable predense sets, and to give the above refinements. Ignore
a request until its hypotheses hold. In addition use $\diamondsuit$
to guess the initial parts of maximal antichains in the final finite
powers, and seal the guessed families whenever predense. For example
give each new condition an ordinal index, using a successive countable
block at each stage. Code finite tuples of indices by ordinals, with
the arity recorded. On a club of stages all these codings restrict to
the stage, by closure under the coding and decoding functions and under
the stage and index maps. A maximal antichain has predense trace on a
club of stages. Close under the choice of a compatible member and a
common refinement for each tuple. Thus one of its predense traces was
sealed, and the whole antichain equals that countable trace. This proves
ccc in every finite power. A countable maximal antichain is predense
as soon as all its members are present by permanence of incompatibility.
So it eventually gets sealed by the CH schedule too. It follows that
every name and condition for the Sacks property is handled, using
countable maximal antichains deciding the individual integers.

All the sealing stages for antichains belonging to $M$ can be taken
in $M$. Thus the joint meeting assertion gives genericity for the
tuples in (2). The filters on the model conditions really are filters.
For instance for any two conditions from the model use the dense set
of conditions refining both or incompatible with one of them. Take
a maximal antichain in this dense set in the model. The same argument
works for products. The avoidance of incompatible intersections
identifies membership with belonging to the closed sets. This proves
(1) and (2).

## Consequences

For later use let $\pi$ be projection of Boolean values from $J^{n+k}$
to $J^n$, that is, least Boolean cover. Fix $b$ of the larger algebra
in $M$ and distinct $x\in(U\setminus M)^n$ (distinctness refers to the
entries). Then $\pi b$ belongs to the induced generic on $x$ if and
only if for every countable set to be avoided one can adjoin $k$ distinct
fresh vertices $y$, outside the model, the entries of $x$ and that set,
with $b$ in the induced generic on $(x,y)$. Indeed write $b$ in the model
as a countable join of rectangles. Projection preserves joins and the
generic meets the corresponding dense set, so some first block belongs
to the generic. Use (1) for the other coordinates and (2) for the whole
tuple. The reverse direction is projection. We call this the
**extension property**.

For the section property put a Borel code into $M$. Treat the entries
in $M$ as constants and identify repetitions. A true test on distinct
outside vertices is witnessed by a rectangle in the model forcing it.
If the last vertex is outside the model, it can therefore be replaced
by any fresh vertex in the last condition of the rectangle. Take
$U\cap M$ and infinitely many vertices outside $M$ in each of the
countably many conditions in $J\cap M$. These suffice. For localization
also put the code into $M$. The value at each tuple is read in the
corresponding extension of the collapse by a finite power of $J$, so
it is covered by a list in $M$ of width $\lfloor m_j^{\epsilon/2}\rfloor$.
The family of these lists is countable externally. Take the union
at $j$ of the first $\lfloor m_j^{\epsilon/2}\rfloor$ lists.

We shall make countably closed preparations before using $J$.
Such forcing preserves the ccc of each old ccc order, as a contrary
antichain name would yield an old antichain by recursion of length
$\omega_1$, taking lower bounds at countable limits. It adds no
countable sequences of old objects. In particular the Sacks property
persists by countable antichain codes, and the argument with the sealing
schedule still applies to countable models containing the construction.
The lists used above belong to $V$.

## A second sequence of points

For the $Q$-set constructions, in $V$ choose
$$
 X=\{x_\xi:\xi<\omega_1\}\subseteq\prod_j m_j
$$
with distinct members eventually different, such that for each ground
list of width $\lfloor\sqrt{m_j}\rfloor$ all but countably many members
eventually avoid it. Enumerate the lists by CH. At $\xi$ avoid the first
$\xi$ lists and all previous words eventually, by avoiding a sufficiently
slowly increasing finite number at each $j$. This also gives avoidance
for lists obeying the bound only eventually. We use the original $X$
throughout. It is $U$ that will have strong measure zero, and $X$ that
will be a $Q$-set. The localization property above makes the exceptional
indices for any one suitably small Borel family of lists countable
*uniformly* in the parameters.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
