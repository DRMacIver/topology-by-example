# Coherent choices on countable supports

This is the iteration lemma used in the [eight models](README.md).
The aim is to allow countably many simultaneous restrictions while
retaining the countable chain condition. We keep a prescribed part
of each condition, called its guide. For an ultrafilter tree it is
the stem. Two conditions with the same guide have a common refinement
at that guide. On the overlap of two supports the guides may disagree
only finitely often.

The two issues at limits are distinct. We prove the chain condition
by choosing the allowed patterns of guides in a preliminary forcing.
We prove pure decision in the resulting model, using ranks and the
fact that every disagreement on an overlap lies below a sufficiently
late cut.

## The preparation

Let $\kappa=\omega_2$. Start with CH, after any preliminary forcing
used to obtain the [sign tables](labels.md). At each $i<\kappa$ fix
a nonempty alphabet of guides, countably infinite or of size $\aleph_1$,
with these sizes specified in advance. Use a standard indexing, so
the interpretation of a guide can depend on the earlier generic.

For $\delta\le\kappa$ let $A_\delta$ consist of countable families of
partial assignments on countable subsets of $\delta$. Assignments in
the family agree modulo finite on their pairwise overlaps. Order by
adding assignments. We allow several on the same domain. Every countable
domain can be included. Given a sequence of old assignments, use the
first one covering each coordinate, filling in arbitrarily elsewhere.
This disagrees with any given assignment at only finitely many places
on the overlap. In the same way one can extend an assignment already
in the family to a larger domain, giving it first priority.

The forcing is countably closed by union. It has the $\aleph_2$-chain
condition by the countable-set $\Delta$-system lemma under CH, applied
to the unions of domains. Thin to identical families of restrictions
on the root and take unions in pairs. It has size at most $\aleph_2$,
and size at most $\aleph_1$ for $\delta<\kappa$, by CH.

Restriction of all assignments gives a projection to $A_i$, $i<\delta$.
An extension of the restrictions can simply be adjoined to the original
family. The quotient over $A_i$ is countably closed. In fact any
countably many restrictions in the generic have their union there.
They form an old sequence, and it is dense either to include the union
or to be incompatible with one of them. Here a union of families is
used, with the assignments kept separate.

Write $W$ for the extension by $A_\kappa$. In it let $T_D$, for
$D\subseteq\kappa$, be the order by extension of countable partial
assignments on $D$ coherent with the generic family. We call its
conditions *patterns*. On any fixed countable domain there is one
pattern up to finite changes. Every finite change is allowed. Every
countable domain can be added to a pattern, and agreement on the
overlap suffices for compatibility. Restriction splits this order as
a product for any finite partition of its domain. Write $T_{[i,j)}$
for intervals and $T_i=T_{[i,\kappa)}$. A generic for $T_D$ gives a
total assignment $h$ on $D$, and a pattern belongs to the generic
exactly when it is contained in $h$.

Over the $A_i$ extension, the remaining preparation through $\delta$
followed by $T_{[i,\delta)}$ has a dense countably closed presentation.
Decide the pattern, extend it over all the current tail domains and
adjoin it to the family. At countable limits take the union of the
families, adding also the increasing union of the designated patterns.
The latter is coherent since every old tail domain at that point
was covered at some earlier step. This proves in $W$ that $T_i$
adds no countable sequences of ordinals and preserves the ccc of
every old ccc order from the $A_i$ extension. Use a factor of this
product for shorter intervals. In particular old countable data include
codes for nice names for sequences of ordinals over such an order.
The suffix adds no countable sequences also after forcing first
with the old ccc order. Commute the forcings and use countable
antichains in that order for the names.

When the guides are countable, $T_0\times Z$ is ccc for every ccc
order $Z$ from before the preparation. Here is the extra argument.
Take an $A_\kappa$-name for a maximal antichain. Grow a pattern
covering the current domains alongside the preparation condition, as
in the closed presentation. At a task use a finite modification of
the current pattern. As long as the conditions of $Z$ collected at
this task are not maximal as an antichain, take a $z$ incompatible with
all of them. Strengthen the preparation to find a member of the named
antichain compatible with the modified pattern paired with $z$.
Decide this member. Extend the pattern to include its pattern, and
take a common $Z$-refinement as the next collected condition. Extend
the pattern over any new domains. This can be continued at countable
limits as above, so it must stop countably by ccc of $Z$. Undo the
original finite modification. The resulting pattern, with that
modification made again, now secures members of the named antichain
whose $Z$ parts are predense.

Dovetail these tasks over all finite modifications of the growing
pattern, including all letters, and add the union pattern as an
assignment at the end. Every pattern can be extended over this
countable domain, where it differs from the union only finitely.
The corresponding task secured compatible antichain members for
every $Z$ condition, since subsequent extensions kept the earlier
pattern. Thus the countably many secured members are predense,
as required. This last ccc assertion is only used with countable
alphabets.

## The orders

We use this argument for several iterations. Write $P_i$ for the
one with trivial initial forcing and $\Theta_{i,n}$ for the ones
starting with $J^n$ from [the initial construction](vertices.md).
Thus $\Theta_{i,0}=P_i$. For this lemma fix $n$ and write $Q_i$ for
$\Theta_{i,n}$. The recipes at cut $i$ must be available over the
$A_i$ extension. The additional parameters for the recipes with
$n>0$ are the initial $J$-generics. The [next note](extensions.md)
specifies these recipes and proves that they work together.

At each step assume a ccc forcing with the following presentation.

1. A condition is given with a guide, and each guide admits a weakest
   condition at that guide. Intersection at the same guide gives a
   common refinement at that guide. The order may change the guide
   when strengthening. It is enough to use a dense presentation, with
   the order comparing the underlying conditions.
2. At every guide a name for a finite value has a pure decision, that
   is, a condition at that guide deciding it. A name for a word on the
   [specified alphabets](vertices.md) admits a list of any specified
   width and a condition at that guide forcing inclusion at all indices.
   Finite intersections allow these requirements also below a given
   condition of the guide.
3. Conditions at a given guide are coded by countable data, allowing
   ordinal labels. The presentation on old codes and its order are
   unchanged under passage from the preparation up to the cut to
   the full preparation, with the earlier forcing fixed.

We use [ultrafilter trees, Boolean algebras with ultrafilters, and
discrete choices](guides.md). In a Boolean algebra the conditions of
a guide are the elements of its ultrafilter, including the unit. The
guides together must cover a dense set, also in each auxiliary order.
In the discrete case there is only the indicated letter at a guide.

A $Q_\delta$ condition specifies an initial condition, a pattern on
a countable support $D\subseteq\delta$, and at $j\in D$ a $Q_j$-name
for a condition at the specified guide, forced to be such by its
prefix. The order enlarges supports and strengthens the initial
condition and all the old entries, as forced by the stronger prefixes.
Use any fixed weakest choice as a default when defining a name away
from the required prefix. At a successor this is forcing-equivalent
to the usual two-step order, by strengthening the prefix to select
a guide. Indeed a single change of guide is allowed. At an arbitrary
cut restriction is a projection, since any stronger prefix can be
attached to the same tail. Two conditions with compatible prefixes
and agreeing tail patterns on the overlap are compatible. Use a
common prefix, the union of the tail patterns and intersections at
the shared guides.

In particular at a limit of uncountable cofinality the order is
the union of the earlier ones. At every proper cut the orders have
dense subsets of size at most $\aleph_1$, by induction using CH and
countable antichains of earlier conditions to present the entry names.
Take such nice codes throughout. For a limit of size $\aleph_1$
there are still only $\aleph_1$ countable lists of these data. At
$\kappa$ the size bound is $\kappa$. In this induction ccc at earlier
cuts is used for the name bound and for CH in their extensions.
The remaining preparation preserves ccc there and adds no countable
data, so the earlier presentations can always be used unchanged.

### The chain condition with uncountable guide alphabets

At a limit $\delta$ we show in the $A_\delta$ extension that $Q_\delta$
is ccc. This proof also works when $T_0$ itself fails ccc. Take a
name for an antichain. Once more grow a pattern covering the current
domains, this time on all of $\delta$. Here is a task for any cut
$i<\delta$.

Pass temporarily to the $A_i$ extension with the current restrictions
in the generic. The prefix order $Q_i$ is now fixed and ccc. In the
quotient preparation continue the pattern on $[i,\delta)$. Whenever
possible strengthen the preparation and choose a member of the named
antichain whose tail pattern agrees with the current one on the overlap,
and whose $Q_i$ prefix is incompatible with the prefixes already
collected in this task. Decide the prefix and the countable tail
pattern. Include that tail pattern in the growing pattern, extending
over all new tail domains and adding the result to the family. Countable
limits of such choices are possible by the closed presentation. Thus
the task must stop countably, since otherwise we construct an
uncountable antichain in $Q_i$ in the $A_i$ extension. At stopping,
any antichain member matching the resulting tail pattern has compatible
prefix with some chosen member. Its tail matches that member on their
entire overlap, so it must be the same member.

This gives a strengthened preparation condition back in the original
universe. Indeed the quotient condition, the pattern and the countable
list of indices of the selected members (use a name for an enumeration)
are countable data, decided by strengthening in $A_i$. Combine the
restrictions used with the quotient condition and extend the original
pattern below $i$ over all new prefix domains. This preserves the result
of the task. No changes to the pattern on its old domain were needed.

Perform countably many tasks with cuts so that every member of the
union of the domains is eventually strictly below a cut. This is
possible also when $\delta$ has uncountable cofinality, since one
only needs to pass all coordinates so far. Include the union pattern
in the final preparation condition. Every antichain member now differs
on the overlap with that union in finitely many places. Above one
of our cuts it agrees and hence was among the countably many selected
members. This proves ccc. The successor case uses the assumed ccc
of the next forcing. This completes the simultaneous induction with
the size bound.

With countably many guides at each coordinate we also have
$P_\delta\times Z$ ccc for any original ccc $Z$, by the proof for
$T_0\times Z$ and compatibility at equal guides. More generally a
quotient $P_j/G_i$ times $T_j$ has a map to $T_i$ taking compatibility
of patterns back to compatibility of conditions. Combine the prefix
conditions in $G_i$ and intersect the common tail entries. This is
a statement about the fixed old orders and stays true in further
extensions. Thus preservation of ccc of $T_i$ suffices for preservation
of ccc of this product.

## Deciding a bit along a pattern

For $i\le j$ consider a $Q_j$ event $b$. In
$Q_i\times T_{[i,j)}$, with generics $G_i,h$, define its *pure truth*
$\rho_{i,j}(b)$ by
$$
 \exists p\in Q_j\quad
 p\Vdash b,\quad p\restriction i\in G_i,\quad
 \text{the pattern of }p\text{ on }[i,j)\text{ is contained in }h.
$$
An initial condition at cut zero is included in the restriction.
A witness can be combined with any other matching condition whose
prefix is in $G_i$. One may freely interpret this definition in
the quotient over $G_i$. The test is an event in the product, a
join of rectangles. We prove it gives a Boolean homomorphism for
**finite** operations. Finite meets follow by amalgamation, and
opposite answers cannot both have witnesses.

We use the same test with a common trailing factor $T_{[j,\delta)}$,
so it takes events in $Q_j\times T_{[j,\delta)}$ to events in
$Q_i\times T_{[i,\delta)}$. Work first after the trailing factor.
There $Q_j$ is still ccc and all its Boolean values have old countable
antichain codes. For an old event the density of witnesses for an
answer, once established, persists, since all orders and their elements
are the same. Thus the version with a trailing factor follows from
the ordinary one. Also, once complements are respected, these maps
compose. A direct witness, truncated at a middle cut, gives the
iterated answer, and the same is true for the opposite answer.

Induct on the upper cut, for all starting cuts. At a successor, first
make a one-step pure decision at the final guide and then decide its
answer using the preceding segment with that final guide fixed.
Attach the one-step witness as a name. This gives a direct witness
for one answer. At uncountable cofinality a countable antichain deciding
the bit lives at an earlier cut, and that case follows as well.

### Countable cofinality

Let $i=i_0<i_1<\cdots$ tend to $\delta$. In
$Q_{i_n}\times T_{[i_n,\delta)}$ let $H_n$ say that some member of
a fixed countable maximal antichain $\mathcal A$ of $Q_\delta$
deciding the bit has prefix in the generic and remaining pattern
contained in the given assignment. Write $\rho_n$ for the map on the
next segment with the trailing factor. In the respective complete
Boolean algebras form
$$
 R_n^0=H_n,\qquad
 R_n^{\gamma+1}=H_n\vee\rho_n(R_{n+1}^{\gamma}),
 \qquad R_n^\lambda=\bigvee_{\gamma<\lambda}R_n^\gamma
 \quad(\lambda\text{ limit}).
$$
The increasing sequences stabilize simultaneously by set size. On
the union give a state its least rank. More precisely, use the
Boolean differences from the join of the previous values. Elsewhere
call it a failure. A failure gives pure truth of failure at the
next cut, by complementation. At a positive rank one can purely force
smaller rank there.

At rank zero take the answer of a matched member of $\mathcal A$.
It is unique by compatibility. Define the answer at rank
$\gamma+1$ by taking $\rho_n$ of the answer already defined at the
next cut on ranks at most $\gamma$, with arbitrary default elsewhere.
One can force the smaller rank and the corresponding answer together
by the finite meet property.

We detail the use of these instructions, since the pattern forcing
may have uncountable antichains. Fix a generic $h$ on $[i,\delta)$.
In the extension by just $h\restriction[i_n,\delta)$, use ccc of
$Q_{i_n}$ to take a countable maximal antichain of prefixes deciding
rank or failure and the proposed answer when applicable. Refine it
to specify, at failure or positive rank, a witnessing condition for
the next segment, with matching guides, whose prefix the given piece
extends. At rank zero specify instead the matched member of $\mathcal A$.
In doing this we use the definition over the common trailing factor.
The next event to be forced has already been evaluated at
$h\restriction[i_{n+1},\delta)$ and is given by an old Boolean value.
Ranks, too, can be given by old countable antichains after evaluation.

All these lists are old. In the extension by $h$ their whole sequence,
and the restriction of $h$ to the countable union of their tail supports
and those of $\mathcal A$, are old as well. The resulting instructions
are just assertions of order and predensity on the old posets and
of membership in old Boolean values. They hold back in $W$. We have
used ccc of $Q_{i_n}$ only after the *disjoint tail*. We need no
preservation of that ccc after adding the part of $h$ below $i_n$.

Now mix the prescribed choices at each segment over its prefix
antichain. Use the common restriction of $h$ on the specified supports,
filling missing coordinates by the weakest entry at their guide.
If a terminal member was already selected, continue its tail instead,
with the same filling convention. These instructions give a single
condition above the starting prefix, in the sense of a tail that
can be attached to it. Indeed on each segment all possible choices
are made by earlier names with the very same pattern. Their coordinate
names can be mixed, using defaults off the relevant prefixes. The
union of the segment supports carries the old pattern supplied by
$h$. On each prefix piece the assembled condition forces the
selected segment witness into the next generic, since the prefix
piece refines its restriction and the mixed entries refine its tail.
One can start on any piece of the first prefix antichain or
below it.

On a failure piece the condition would force failure at every subsequent
cut. But any deciding member met by the generic has all but finitely
many of its guides agreeing with $h$ on its tail support. Its prefix
is then present and its remaining pattern matches at some cut,
contradicting failure there. Consequently there are no failure pieces.
On the remaining pieces the decreasing ordinals must reach zero and
the terminal member of $\mathcal A$ forces the propagated answer.
This gives a matching witness for one answer at the original cut,
as required.

We will use two features of this argument again. The transition
instructions can be passed to another order whenever the earlier
prefixes give generics for the first order and the matching segments
can be amalgamated. And a matched terminal member remains matched
at the next cut on a segment-pure event, simply by using that member
on the segment.

## Lists along the iteration

For a name for a word on the specified alphabets the following holds
on every segment $[i,\delta)$.

* For $G_i,h$ as in the pure truth test there is a list in $W[G_i]$
  of the requested width, with a matching witness forcing inclusion
  at every index.
* In $W[G_i]$ one list of the requested width is forced by the unit
  of the quotient to cover the name eventually.

The first assertion implies the second. It gives such conditions densely,
by starting with a pattern extending the guides of any proposed condition
and intersecting. Use ccc to take a countable maximal antichain of
witnesses at square root width, and at $k$ use the union of the first
$\lfloor\sqrt{h(k)}\rfloor$ lists for width $h(k)$. We can obtain
both conclusions with one list for a designated matching witness.
Use a smaller positive power for both lists and take their union.
If necessary use finite pure decisions to handle the finitely many
initial indices on the designated witness.

Prove the first assertion by induction on $\delta$. It holds for a
single step by hypothesis. At successors compose two localizations
at square root widths, using the codes of the possible final lists
and taking their unions. At uncountable cofinality use boundedness of
a countable family of antichains. The argument with trailing factors is
as for bits. The list or word names required after evaluating a trailing
factor have old countable codes over the relevant prefix. Membership
of a witness for inclusion at every index is expressed by the individual
old forced values and remains true in the old orders.

At a countable limit use the cuts $i_n$ and fix a generic assignment
on the tail as above. Use $w(k)=\lfloor m_k^\epsilon\rfloor$ for
the requested width. Let $f_n(k)$ be the pure answer for $f(k)$
at cut $i_n$ evaluated at the remaining assignment. These are old
$Q_{i_n}$-names. The pure answer on the next segment for $f_{n+1}(k)$
is $f_n(k)$ by composition. For each $k$ the sequence of answers
eventually equals $f(k)$ along the generic. To see this, include
the supports of countable deciding antichains in the countable
restriction of the assignment. A deciding member in the generic
has only finitely many disagreements with it and gives the answer
at every sufficiently late cut.

For $m\ge1$ start with $L_{m,m}(k)=\{f_m(k)\}$ and work backwards
through the first $m$ segments. At $i_a$ obtain $L_{m,a}$ of width
$\lfloor m_k^{\epsilon/2^{a+1}}\rfloor$ by localizing the codes of
$L_{m,a+1}$ at width $\lfloor m_k^{\epsilon/2^{a+2}}\rfloor$ and
taking unions. Arrange for
$$
 L_{m,a+1}(k)\subseteq L_{m,a}(k)
$$
eventually by the unit, and for $a=m-1$ also at all indices by a
designated matching condition. Put $L_{0,0}(k)=\{f_0(k)\}$.

At $i_{m-1}$ choose a threshold $K_{m-1}$, strictly increasing with
$m$, past all the eventual inclusion thresholds for this $m$ through
$a<m-1$. Those inclusions concern only earlier generics. Require
$m_k^{\epsilon/2}\ge m+1$ for $k\ge K_{m-1}$. On the segment to $i_m$
impose the designated last inclusion and also
$$
 f_m(k)=f_{m-1}(k)\qquad(k<K_{m-1}).
$$
These finitely many equalities have matching witnesses. As before
all choices at $i_a$ can be made after just the tail from $i_a$
and recorded on old countable prefix antichains. Previously chosen
thresholds used in such a choice are by then old names. If a
threshold depends on a prefix generic, first decide it on the prefix
antichain and use the corresponding finite intersections. Collect
all these data and the assignment on their supports in $W$, by
distributivity, and mix on each segment exactly as for bits.

This condition forces that for $K_{m-1}\le k<K_m$ the answer
$f(k)$ equals $f_m(k)$ and belongs to $L_{m,0}(k)$. Below $K_0$ it
equals $f_0(k)$. At each $k$ take the first
$\lfloor m_k^{\epsilon/2}\rfloor$ lists $L_{m,0}$, starting at $m=0$.
Their union has the required width and proves the first assertion.

In particular for $Q_\delta$ starting with $J^n$, every name has an
eventual list in $W$ forced by the unit, by composing with the Sacks
property and using ccc once more. These lists, being reals, are in
the pre-preparation ground model. This conclusion for all finite
$n$ will give simultaneous localization on the old set $U$.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
