# A Q-set on a moving branch

There is a [model](../../../lean/TopologyByExample/Forcing/Orbit/Result.lean)
in which every perfectly normal compact Hausdorff space is separable,
some countably tight compact Hausdorff space is nonsequential, and there
is an uncountable $Q$-set. There are no Souslin trees and
$$
\mathfrak t=\aleph_1<\mathfrak s=\mathfrak b=
\operatorname{cov}(\mathcal M)=\mathfrak c=2^{\aleph_1}=\aleph_2 .
$$
Thus $L$ and $¬A$ hold together. The [covered node model](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Nodes.lean)
gives $¬L$ with the same [profile](matrix.md), `realised_tower_qset_noTree`.
The [other free set construction with a Q-set](free-qset.md) has
$\mathfrak s=\aleph_1$.

## Two ways to choose a list

Start in the constructible universe and write $W=\omega_1$. A
[coherent Souslin tree](../../../lean/TopologyByExample/Forcing/OrbitTree/Result.lean)
adds a branch $b⊆W$. For each finite $g⊆W$, changing the bits in $g$
is an automorphism taking $b$ to $b\mathbin\triangle g$. Give each
possible node
$$
  t(g,\xi)=(\xi,(b\mathbin\triangle g)\cap(\xi+1))
$$
its own ground model real $z_t$ in Cantor space. The real at a given
node stays fixed. The list $(z_{t(\varnothing,\xi)})_{\xi<W}$ moves
with the branch.

We want this list to be a $Q$-set. We also want a particular list of
$W$ distinct reals chosen **before adding the branch** to fail to be
a $Q$-set. Indeed, if the second list were a $Q$-set, a real could
code a sequence of closed sets whose union picks out precisely its
terms indexed by members of $b$. We shall arrange that some singleton
flip fixes any proposed name for such a code and a condition forcing
it to work. The two interpretations of the code would have to give
different answers on the same real. This
[obstruction](../../../lean/TopologyByExample/Forcing/OrbitReals/Negative.lean)
keeps $\mathfrak t=\aleph_1$, since sets of reals of size below
$\mathfrak t$ are $Q$-sets.

## Which changes are invisible

Use a finite support iteration of length $\omega_2$ with ccc orders on
$W$. The tree comes first. Let $\Gamma=[W]^{<\omega}$ with symmetric
difference as addition. At each later stage $\alpha$ choose a ground
set $C_\alpha⊆W$. A flip $g$ acts on the labels at that coordinate by
translating an array indexed by $\Gamma$ by $g\setminus C_\alpha$.
In particular, a flip contained in $C_\alpha$ leaves every label at
$\alpha$ fixed. We specify this action before choosing the orders.

The [sets of heights](../../../lean/TopologyByExample/Forcing/OrbitHulls/Result.lean)
are obtained from countable elementary submodels $K$ containing the
relevant ground data. Include $\delta=K\cap W$ in $C_\alpha$ when
$\alpha\in K$. The flip at $\delta$ fixes every condition in $K$.
Its finite support is contained in $K$, and a tree condition in $K$
cannot reach high enough to see the flip.

* Any countable ground family of conditions can be included in such
  a $K$. Apply this to the antichains deciding a real and to a given
  condition to get the obstruction above.
* At each proper prefix, enumerate all conditions in $W$ in advance.
  For a countable ground family, bound the indices by $\xi<W$.
  Every singleton flip at a member of $C_\alpha$ above $\xi$ fixes
  every member of the family.
* The schedule gives names for relations and for tests on finite sets
  of ordinals. For $\delta\in C_\alpha$ the relevant model contains
  every ordinal below $\delta$. It contains all the conditions in the
  countable entries of these names indexed below $\delta$.
  Thus if $g,h⊆C_\alpha$ are finite and $t(g,\xi)=t(h,\xi)$, the
  [answers agree](../../../lean/TopologyByExample/Forcing/Orbit/Agreement.lean)
  on inputs through $\xi$. Every bit of $g\mathbin\triangle h$ is
  above $\xi$.

## Choosing orders invariantly

Suppose the flips already act by automorphisms of the prefix $P$
at a positive stage $\alpha$. Write $H=[C_\alpha]^{<\omega}$.
[Coarsen the order](../../../lean/TopologyByExample/Forcing/Orbit/Preorder.lean)
on the same conditions by setting $p\leq_*q$ if $p\leq gq$ for some
$g\in H$. For $P$-generic $G$ the union $G_*=\bigcup_{g\in H}gG$
is generic for this preorder. It generates a submodel of the
$G$-extension. Both extensions satisfy CH, since the prefix has size
at most $\aleph_1$ and the coarser order is still ccc.

The two models agree on [countable subsets](../../../lean/TopologyByExample/Forcing/Orbit/Countable.lean)
of sets of size at most $\aleph_1$ in the smaller model. To see the
key case of subsets of $W$, take a countable ground family of
conditions deciding the membership tests for a countable enumeration.
Choose $\xi$ as above and $p\in G$ deciding the node through $\xi$.
For a condition $q$ in the family,
$$
  q\in G\quad\Longleftrightarrow\quad
  (\exists r\in G_*)\ r\leq p,\ q
$$
in the original order. Indeed, if $r\in gG$ then $p,q\in gG$. Since
$p$ decides the same node in both filters, $g$ fixes $q$. This recovers
all the required decisions from $G_*$.

A [parameter](../../../lean/TopologyByExample/Forcing/Orbit/Parameter.lean)
contained in a ground set and given by a name invariant under $H$
also belongs to the smaller extension. Read the conditions forcing
each membership assertion against $G_*$. A condition from any translate
gives a correct answer by invariance, and $G$ already supplies every
positive answer.

Now choose the [identity factor](../../../lean/TopologyByExample/Forcing/Orbit/Selection.lean).
Use the first suitable presentation on $W$ in a fixed ground list of
names evaluated at $G_*$. The list suffices since each order is a
subset of $W^2$. The [agreement on countable sets](../../../lean/TopologyByExample/Forcing/OrbitChoice/Lift.lean)
ensures that a presentation in the smaller extension works in the
larger one. For example an ultrafilter on $\omega$ still measures all
sets of integers, and the countable promises of the free set order
are unchanged. At an invalid request a harmless default suffices.
The search itself is unchanged under every flip in $H$.

At coordinate $d\in\Gamma$ of the product take the identity factor
computed at $dG$. Changing $G$ by $g$ now merely
[translates the factors](../../../lean/TopologyByExample/Forcing/Orbit/Transport.lean)
by $g\setminus C_\alpha$. This is precisely the action specified on
the labels, so each flip acts on the next prefix too. For the
[chain condition](../../../lean/TopologyByExample/Forcing/OrbitProduct/Product.lean)
thin the finite supports of the product to a $\Delta$-system. In its
finite root use the centred decompositions or the free set compatibility
argument, using a common uniform ultrafilter to find two indices
compatible throughout the root.

## The four kinds of product

Projecting to the identity factor suffices for the applications.

* Cofinally many Hechler stages raise $\mathfrak b$ and
  $\operatorname{cov}(\mathcal M)$.
* Cofinally many Laver–Prikry stages raise $\mathfrak s$.
  Each family of size $\aleph_1$ appears in a proper prefix. The
  [two kinds of stages](../../../lean/TopologyByExample/Forcing/OrbitCardinals/Result.lean)
  handle the families of old reals there. The size of the iteration
  and GCH give the matching upper bounds.
* For a name for a subset of $W$, read its value $X_g$ on $gG$ for
  each $g\in H$. Take the [single promise set](../../../lean/TopologyByExample/Forcing/Orbit/Separation.lean)
  $Y=\{z_{t(g,\xi)}:g\in H,\ \xi\in X_g\}$. Changing the reference
  filter by a member of $H$ permutes these requests. At shared nodes
  the answers agree, so $Y$ picks out exactly $X_\varnothing$ on the
  moving list. The [separation forcing](free-qset.md#two-lists-of-reals)
  writes this trace as a relative $F_\sigma$. Scheduling all names
  gives a $Q$-set.
* For a [thin relation](free-branches.md) first take a
  [name](../../../lean/TopologyByExample/Forcing/FreeBranches/TotalName.lean)
  that gives the empty relation whenever the original name fails
  to be thin. Take nice names recording its edges and which finite
  sets of levels have a common strict upper bound. The
  [schedule](../../../lean/TopologyByExample/Forcing/OrbitList/Stage.lean)
  reaches a stage beyond both supports. Every generic for this
  prefix extends to a generic for the whole iteration with the
  same two readings. Thus the first name gives a thin relation
  $S_g$ and the second is correct for every translate. Put
  every $S_g$ for $g\in H$ on its own branch of nodes and take
  the union, numbering nodes increasingly by level. This parameter
  too is invariant.

Here is why the [union is thin](../../../lean/TopologyByExample/Forcing/OrbitFree/Result.lean).
At any target node all incoming edges can be read on any permitted
branch containing that node. Indeed the branches agree on the
predecessor nodes and on the corresponding tests. Given a finite
set of vertices, we can therefore avoid its edges arbitrarily high
on the identity branch by avoiding the edges of its preimage there.

An uncountable bounded set of vertices would have to form a chain of
nodes, since any two have a common target. Their levels are unbounded,
and on each initial segment only finitely many bits have been changed.
Thus all the changes together are finite, since a countable sequence
of changes would be bounded below $W$. The chain is on one permitted
branch. Each finite nonempty part has a common target, possibly on
another branch. Read its edges on that branch and use agreement of
the **second** tests at the largest level in the finite part. A
common upper bound exists on the branch of the chain as well. This
contradicts thinness there.

The [free set forcing](../../../lean/TopologyByExample/Forcing/Orbit/Free.lean)
for the union gives uncountably many free points on the identity branch.
This gives the free or bounded principle, hence $L$ and the absence of
Souslin trees.

## Adding the nonsequential compactum

Interleave the [Dow construction](handoff.md#a-nonsequential-compactum-with-martins-axiom)
with the four kinds of product. Its neighbourhood orders have
[labels invariant under translation](../../../lean/TopologyByExample/Forcing/OrbitDow/Labels.lean)
of the arrays. Their tests of the earlier neighbourhoods therefore
give the same answers on all translates. There is one further issue.
A request to meet a countably infinite set might itself move.

Instead, [schedule ground sets](../../../lean/TopologyByExample/Forcing/OrbitDow/Result.lean).
Every countably infinite set of ordinals below $\omega_2$ in the
extension has a countable ground cover by ccc and appears in a proper
prefix. Request the cover at a later stage. For every infinite subset
of it present at that stage and still uncovered by finite unions of
earlier neighbourhoods, the new neighbourhood meets that subset
[infinitely often](../../../lean/TopologyByExample/Forcing/DowCompacta/BlockGeneric.lean).
This follows by choosing each fresh centre in the subset, which still
gives a legal block for the larger request. Thus the compactum has
the required capture property in the same model.

## Permuting the promises

We can obtain an uncountable $Q$-set and the same cardinal values
with a [nontrivial automorphism](../../../lean/TopologyByExample/Forcing/OrbitTower/Model.lean)
of $\mathcal P(\omega)/\mathrm{fin}$. This gives $¬Tr$ by Stone duality.
With all four kinds of product we get $¬C,L,¬Tr$ together. If we omit
the free set products, a second Souslin tree can survive. The
[Mathias iterations](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/MathiasRow.lean)
give $Tr$ in both profiles.

In place of the stages used to construct the Dow compactum, reserve a
cofinal set of stages for a [tower of permutations](../../../lean/TopologyByExample/Forcing/FilledTowers/Automorphism.lean).
Put the first tower stage at $1$ and include every nonzero limit stage.
Stage $0$ remains available for the tree. A tower condition has a finite
permutation as stem and a finite set of promises. A promise $(\zeta,\nu)$
refers to an earlier tower permutation and a countable name for a set of
integers. It asks that the two permutations send this set to the
same set modulo finite error, and that every sufficiently late cut of
the new permutation be a cut of the earlier one.

There is a difficulty in specifying the action. A change of branch can
move conditions appearing in $\nu$. So the action on a label must
take account of the names attached to it. But we use the action to
determine which names a change fixes.

Keep label zero for the weakest condition. At a tower stage $\beta$,
[number the positive labels](../../../lean/TopologyByExample/Forcing/OrbitTower/Numbers.lean)
by triples $(a,\xi,d)\in W\times W\times\Gamma$. Here $a$ is a label
in the original enumeration of stems and promises. For a change $g$
send the triple to
$$
  \bigl(a,\xi,d\mathbin\triangle
  (g\setminus(C_\beta\setminus(\xi+1)))\bigr).
$$
The function recovering $\xi$ from the label can be included in every
elementary submodel used to choose the sets of heights. Thus for a
label in such a submodel $K$ we have $\xi<K\cap W$. If $\beta\in K$
as well, the flip at $K\cap W$ fixes that label. The argument for
[fixing conditions](../../../lean/TopologyByExample/Forcing/OrbitHulls/Local.lean)
therefore still works.

Now give $(a,\xi,d)$ the stem of $a$. Inspect all conditions used by
the promises of $a$. If some flip at a member of $C_\beta$ above
$\xi$ moves one of them, give the new label no promises. Otherwise
[translate all the promises](../../../lean/TopologyByExample/Forcing/OrbitTower/Changes.lean)
by $d$, acting on the conditions in the names and keeping their
levels unchanged. The test uses a countable family in the prefix
of length $\beta$. Some $\xi$ therefore passes it, so taking
$d=\varnothing$ recovers every original entry.

The omitted part of $g$ is a finite union of singleton changes fixing
all the relevant conditions. Hence changing the label translates its
promises by exactly the action of $g$. Translation commutes with
restricting the promises to earlier levels. In particular, if a
condition uses a single family of promises restricted at the various
coordinates, its translate does too. These are the normal conditions
used to read the permutations. Their stems do not change. In the moved
filter the translated names have their original values, so the
[comparison of conditions](../../../lean/TopologyByExample/Forcing/OrbitTower/Transport.lean)
is preserved.

The [cofinal tower](../../../lean/TopologyByExample/Forcing/OrbitTower/Regular.lean)
now gives the automorphism. For the variant with a Souslin tree, take
the two trees of the [independent pair](../../../lean/TopologyByExample/Forcing/OrbitPair/Result.lean)
and use just the first at stage zero. The product of the iteration
with the second tree stays ccc. At the ordinary stages this follows
from the product test for the first three kinds of orders, and at
tower stages from the compatibility argument for normal conditions.
Thus the second tree [is still Souslin](../../../lean/TopologyByExample/Forcing/OrbitTower/Tree.lean).

## A diagonal automorphism

Suppose the ground Cantor reals stay nonmeagre. We can then use a
different automorphism in the profile `realised_qset_tree`, where
$\mathrm{non}(\mathcal M)=\aleph_1<\mathrm{cov}(\mathcal M)$.
Act on the forcing by finite subsets of $\omega$, with symmetric
difference as the group operation. Require that for every condition
$p$ there be a number $m$ such that changes disjoint from $m$ fix $p$.
Write $g_n$ for the change at the single coordinate $n$.

Given a name for a subset of $\omega$, evaluate a different bit at each
of the translated filters. More precisely, set

$$
D(\dot x_G)=\{n:n\in\dot x_{g_nG}\}.
$$

[This operation](../../../lean/TopologyByExample/Forcing/Diagonal/Result.lean)
is well defined modulo finite sets. Indeed, if $\dot x_G\subseteq^*\dot y_G$,
a condition in $G$ forces this inclusion with a particular finite bound.
For all sufficiently large $n$ the same condition is in $g_nG$. Thus
$D$ preserves almost inclusion. To apply $D$ twice, present each name
by a table whose $n$th row is hit by the filter exactly when the set
contains $n$. Translate that row by $g_n$. Translating again restores
the original table, so the induced map on the quotient is an involution.

It fixes every ground real, but takes a designated Cohen real to its
complement. If a map on $\omega$ moving infinitely many points induced
this automorphism by inverse images, the reals it fixed modulo finite
sets would be meagre. Indeed, beyond each proposed finite bound the
equalities $x(n)=x(f(n))$ define a closed set with empty interior.
No map moving only finitely many points can complement the Cohen real.

### Keeping the changes small

Start with GCH and a Souslin tree. Add $\aleph_1$ Cohen reals. The
Cantor reals of the original model form the set $X$ that will become a
$Q$-set. In the second model iterate with finite supports to $\omega_2$.
Use [Cohen stages](../../../lean/TopologyByExample/Forcing/DiagonalCoin/Result.lean)
at the start and cofinally often, with the same finite change on each
Cohen real. At the other stages consider names for subsets $Y$ of $X$.
We need the separator for $Y$ to move along with $Y$, while any
particular condition is fixed by all sufficiently late changes.

For each $m$ index rows by finite $s\subseteq\omega$. Only rows with
$s\subseteq m$ enter the separation argument. An [active promise](../../../lean/TopologyByExample/Forcing/DiagonalQ/Active.lean)
in row $(m,s)$ excludes $x\in X$ from the open set of that row when
$x\in\dot Y_{gG}$ for **every** $g$ with $g\cap m=s$. A change $h$
[permutes the rows](../../../lean/TopologyByExample/Forcing/DiagonalQ/Compare.lean)
by adding $h\cap m$ to the second index. Every condition uses only
finitely many rows. In comparing conditions, ignore all inactive
promises. The [resulting order](../../../lean/TopologyByExample/Forcing/DiagonalQ/Order.lean)
is still $\sigma$-centred. One can combine conditions with the same
finite list of positive choices by taking the union of their promises.

If $x\in Y$, a condition witnessing membership is fixed by every
change avoiding some $m$. Thus $x$ has an active promise available in
each sufficiently late row $(m,\varnothing)$, and densely often one is
used. If $x\notin Y$, the identity change shows no such promise is
active. In each of these rows one can [cover the point](../../../lean/TopologyByExample/Forcing/DiagonalQ/Dense.lean)
by a basic open set avoiding the finitely many prohibited points.
Consequently $Y$ is the union, relative to $X$, of the closed
complements in those rows. The [schedule](../../../lean/TopologyByExample/Forcing/DiagonalQ/QSet.lean)
handles all subsets of $X$ in the final model.

The [linked colouring](../../../lean/TopologyByExample/Forcing/DiagonalQ/Linked.lean)
for ordinary separators pulls back along the map discarding inactive
promises. This keeps the family of $\aleph_1$ Cohen reals nonmeagre.
The $\sigma$-centred stages preserve the tree. The
[final model](../../../lean/TopologyByExample/Forcing/DiagonalQ/Model.lean)
has $\mathfrak c=2^{\aleph_1}=\aleph_2$, a Souslin tree, an uncountable
$Q$-set and $¬Tr$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
