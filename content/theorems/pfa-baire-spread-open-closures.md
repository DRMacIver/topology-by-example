---
name: Refining open set closures in Baire spaces of countable spread under PFA
kind: general
concerns:
  properties: [baire, countable-spread, countable-pi-weight]
axioms: [pfa]
status: lean
lean: TopologyByExample.BaireSpread.small
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be a [Baire space](../properties/baire.md) of
[countable spread](../properties/countable-spread.md). There is a
countable family $\mathcal D$ of nonempty open sets such that the
closure of each nonempty open set contains a member of $\mathcal D$.

## Proof

Write $L$ for the nonempty open sets of $X$ and $U^*=X\setminus\overline U$
for the exterior of $U$. Call $F\subseteq L$ bounded if countably many
members of $L$ suffice to refine the closures of the members of $F$.
Suppose $L$ is unbounded.

We use [almost hereditary Lindelöfness](pfa-countable-spread-almost-hereditarily-lindelof.md)
in two ways. First, if a union of open sets is dense, some countable
subunion is dense. Indeed, choose countably many of the open sets whose
closures cover the union. Later we need the covering conclusion itself.

### A class of families of open sets

We seek a class of families $F\subseteq L$, called good, with the
following properties. Write $F_x=\{U\in F:x\in U^*\}$.

1. Singletons fail to be good. No countable collection of families
   failing to be good covers $L$.
2. Each good family is nonempty and has a countable good subfamily.
3. For each good $F$, the family $F_x$ is good whenever $x$ belongs
   to a suitable countable intersection of dense open sets.

First try calling $F$ good if it contains a sequence $(U_j)$ such that
each $W\in L$ meets $U_j^*$ for all sufficiently large $j$. Singletons
fail, and (2) holds. For (3), the exteriors in each tail of the sequence
have dense open union. On the intersection of these unions we can pass
to a subsequence in $F_x$.

If this choice fails, write $L=\bigcup_n B_n$ with no $B_n$ admitting
such a sequence. Then **each dense union of open sets has a finite
subunion meeting every member of $B_n$**, for any fixed $n$. Indeed,
choose a countable dense subunion. If every initial finite union misses
some $U_j\in B_n$, take one such $U_j$ at each stage $j$. Its exterior
contains the initial union, giving the forbidden sequence.

For a finite word $w$ of natural numbers define open sets $E(F,w)$ by
$$
 E(F,\varnothing)=\bigcup_{U\in F}U^*,
 \qquad
 E(F,nw)=\{x:\text{some finite }H\subseteq F_x
 \text{ has } E(H,w)\text{ meeting every member of }B_n\}.
$$
Here $nw$ prefixes $n$ to $w$. A witness $H$ works throughout the
intersection of the exteriors of its members, proving openness.
The sets increase with $F$, and each is the union of $E(H,w)$ over
the finite subfamilies $H\subseteq F$.

Now call $F$ good if every $E(F,w)$ is dense. The empty word rules out
singletons and the empty family. Taking a countable dense subunion for
each word gives (2). For $x$ in every $E(F,nw)$, the set $E(F_x,w)$ meets
every member of every $B_n$, so (3) holds.

### Why failures cannot cover

Use ultrafilters $p$ on $X$ containing all dense open sets. For each
$W\in L$ there is such a $p$ containing $W$, by the finite intersection
property. For $U\in L$ exactly one of $U,U^*$ belongs to $p$, as their
union is dense open. Write $F_p=\{U\in F:U^*\in p\}$.

Suppose $W\in L$ misses $E(F,nw)$. For every such $p$ containing $W$,
the set $E(F_p,w)$ fails to be dense. Otherwise the finite subunion
property for $B_n$ applied to the sets $E(H,w)$ for finite $H\subseteq F_p$
would give one such $H$ with $E(H,w)$ meeting every member of $B_n$.
Here we combine the finitely many witnesses by taking their union.
A point of $W$ in every $U^*$ for $U\in H$ would belong to $E(F,nw)$.

If $E(F,w)$ fails to be dense, finitely many of these ultrafilters
suffice to contain every member of $F$ in at least one of them.
Indeed, pick $W\in L$ disjoint from $E(F,w)$ and take $p$ containing
$W$. At the empty word $p$ alone suffices. At a longer word use $p$
for the members outside $F_p$, and apply induction to $F_p$.

Thus a countable cover by families failing to be good would give a
countable collection of ultrafilters containing between them every
member of $L$. Given this collection, a second induction proves that
each $F$ with $E(F,w)$ missing some $W\in L$ is bounded. For the empty
word $W$ itself refines every closure. For a longer word it still
refines $\overline U$ whenever $U^*$ misses $W$. Each remaining $U$
belongs to $F_p$ for some $p$ in our collection containing $W\cap U^*$.
For each of the countably many $p$ containing $W$, induction bounds
$F_p$. This proves the claim. The countable cover would therefore
bound $L$, a contradiction proving (1).

### Simultaneous choices

We use the [finite chains of supports](alpha-two-dichotomy.md) with
points drawn from $L$. Here the small sets are the families failing
to be good, and the sample of a good family is a fixed countable good
subfamily. We describe the argument to account for the dependence
of the choices on one another.

For a predicate $P$ on finite subsets of $L$ put $P_0=P$, and let
$P_{j+1}(w)$ say that $T(P,j,w)=\{U:P_j(w\cup\{U\})\}$ is good.
A support $M$ is a countable collection of codes for members of $L$,
families of them, predicates, countable ordinals and sequences of codes.
Require it to name the empty family and be closed under the following rules.

* Record the terms of named sequences, the singleton of each named
  member of $L$ and the intersections of named families.
* For each named good family record its sample and every member of
  the sample.
* For every named predicate $P$ and finite set $w$ of named members of
  $L$, record all $T(P,j,w)$.

Countably many iterations close any countable collection. Give $M$
four labels, an enumeration of $M$, a countable ordinal above every
ordinal named by $M$, a set $U_M\in L$ outside all named small families,
and $B_M=\{V\in L:x_M\in V^*\}$ for a point $x_M\in U_M$. Use (1) for
$U_M$, then (3) and the Baire property to choose $x_M$ so that
$F\cap B_M$ is good for each good $F$ named by $M$.

Conditions are finite chains of supports in increasing order of their
ordinal labels. Each support must name the four labels of each earlier
one, so it contains all earlier codes. The sets $U_M$ in a chain are
distinct by the singleton rule. An extension keeps the old supports,
requiring $U_M\in B_N$ whenever $M$ is newly inserted below an old $N$.

### Properness and the contradiction

In the [properness game](../axioms/pfa.md), start with the labels of
the initial condition. After each move close the codes under the support
rules and two more rules for each dense set $D$ played so far.

* For every chain $a$ whose labels are recorded, record the predicate
  $P(w)$ that some condition in $D$ begins with $a$ and has $U_N\in w$
  for every further support $N$.
* For every such predicate and finite set $w$ of named members of $L$
  satisfying it, record the labels of a fixed witnessing condition.

Respond with all conditions whose labels are recorded. These are
countably many since an enumeration determines its support.
The union $M$ of the successive collections is closed under all rules.
Append $M$ above the initial condition. Given a further extension and
a played dense set $D$, extend again into $D$. Split this condition into
the chain $a$ below $M$ and the tail $b$ starting with $M$.

The family of sets $U_N$ for $N$ in $b$ satisfies the predicate $P$ for
$D,a$, named by $M$. Remove these sets in reverse order. At each step
removing $U_N$ leaves a family $w$ with $U_N\in T(P,j,w)$, where $j$ is
the number previously removed. The test is named by $N$, so it is good.
We obtain $P_{|b|}(\varnothing)$.

Reverse these steps with sets named by $M$ and belonging to every
$B_N$ for $N$ in $b$. At each step the required test is good and
named by $M$. Intersect its sample with the $B_N$ in increasing order.
Each intersection remains good because the preceding family is named
by $N$. A member of the final intersection works. The resulting family
satisfies $P$ and its recorded witness in $D$ occurred in a response.
Appending $b$ to the witness extends both the witness and the condition
split into $a,b$. This proves properness.

It is dense to have a support above any specified countable ordinal,
by appending one at the top. Take a filter meeting these requirements
and let $Y$ consist of all its sets $U_M$. For every countable
$T\subseteq Y$ choose $N$ above the supports for $T$. In any filter
condition containing $N$ there are just finitely many earlier supports.
Every other support for $T$ appears in a common extension, so $x_N\in U_N$
lies outside the closures of all but finitely many members of $T$.

Finally, choose a countable subfamily of $Y$ whose closures cover $\bigcup Y$.
Remove that subfamily and repeat on the remaining family,
countably often. Let $T$ be the union of the chosen subfamilies.
The point $x_N$ just obtained lies in $U_N\in Y\setminus T$, so each
round supplies a different member of $T$ whose closure contains $x_N$.
This contradiction proves the theorem. $\blacksquare$
