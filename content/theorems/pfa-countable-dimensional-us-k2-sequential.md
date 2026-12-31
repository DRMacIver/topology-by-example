---
name: 'Sequentiality of countable-dimensional $k_2$-spaces with unique sequential limits under PFA'
kind: implication
hypotheses: [k2-space, countable-tightness, unique-sequential-limits, countable-dimensional]
conclusion: sequential
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.OrdinalCopies.sequential_countable
lean_proof: "TopologyByExample.OrdinalCopies.sequential_countable (TopologyByExample.SetTheory.PFAFor.base a1) a2"
references:
- source: bella-dow-hernandez-gutierrez-2019
  locator: 'Section “Forcing copies of $\omega_1$”'
  note: The forcing argument is adapted to distinguish images of points in compact Hausdorff spaces.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [countable-dimensional](../properties/countable-dimensional.md)
[$k_2$-space](../properties/k2-space.md) of
[countable tightness](../properties/countable-tightness.md) with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[sequential](../properties/sequential.md).

## Proof

Let $X$ satisfy the hypotheses. It is $T_1$ and
[pseudoradial](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
Consequently its countable compact subsets are closed. Indeed, a countable
compact space is sequentially compact. Uniqueness of sequential limits
therefore makes each such subset sequentially closed in $X$. A well-ordered
sequence in the subset converging outside it would eventually avoid each
of its points. The countably many resulting bounds are cofinal, giving an
ordinary sequence converging outside the subset.

Suppose $A\subseteq X$ is sequentially closed but not closed. Choose a
continuous $g:K\to X$ on a compact Hausdorff space with $H=g^{-1}(A)$
not closed, and fix $z\in\overline H\setminus H$. For each $y\in H$ take
a closed neighbourhood $V_y$ of $z$ missing $g^{-1}(\{g(y)\})$.

We shall choose $y_\alpha\in H$ for $\alpha<\omega_1$ so that
$y_\beta\in V_{y_\alpha}$ for all $\beta>\alpha$, with
$\alpha\mapsto g(y_\alpha)$ continuous in the order topology.
This suffices. The image of each closed initial segment is compact and
countable, hence closed. By countable tightness the whole image is closed,
since every countable subset is contained in such an initial image. A
cluster point in $K$ of the tails must therefore map to some $g(y_\alpha)$,
whereas it lies in $V_{y_\alpha}$.

### Neighbourhood tests

For every nonempty closed $T\subseteq K$ we first find $y\in T$ and open
neighbourhoods $U_i$ of $y$ for $i<\omega_1$ such that
$$
T\cap\bigcap_{i<\omega_1}\overline{U_i}\subseteq g^{-1}(\{g(y)\}).
$$
Consider all nonempty closed $P\subseteq T$ cut out in $T$ by at most
$\aleph_1$ open sets in $K$. A smaller piece is a refinement. A piece can
be refined into any open set it meets, by intersecting with a closed
$G_\delta$ containing a point of that intersection, obtained by successively
shrinking open neighbourhoods with their closures. Every downward directed
family of at most $\aleph_1$ pieces has its intersection as a refinement
by compactness.

Call $x\in X$ persistent on $P$ if every neighbourhood of $x$ meets
$g[Q]$ for every refinement $Q$ of $P$. Every piece has a refinement
$Q$ with a persistent point in $g[Q]$. Otherwise the refinements of one
piece would be [conditions in the pseudoradiality argument](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
Indeed, failure of persistence at $g(y)$ gives a refinement avoiding a
neighbourhood of $g(y)$. Countable tightness and the countable-dimensional
cover rule out these conditions under the stated axioms.

Write $X=\bigcup_n D_n$ with each $D_n$ zero-dimensional. Suppose no piece
has singleton image. For each $n$ we can refine any piece so that no
further refinement has a persistent point of its image in $D_n$. First
try to avoid $D_n$ entirely. If this fails, every refinement has image
meeting $D_n$. If a persistent image point in $D_n$ occurs on any
refinement, pass to that refinement and then avoid this one point, using
$T_1$ and the assumption that every image has at least two points. A
second distinct persistent point in $D_n$ on any further refinement is
impossible. Take open neighbourhoods of the two points disjoint on
$D_n$, and refine successively into their inverse images. Persistence is
inherited by refinements, so both steps are possible, contrary to the
requirement that the image meet $D_n$.

After countably many steps take the intersection. This contradicts the
existence of a persistent image point on some refinement. Thus a piece
has singleton image. Choose $y$ in it and shrink the defining open sets
at $y$, with closures inside them, to obtain the tests.

Suppose now that $T=\bigcap_{B\in\mathcal L}\overline B$ for a nonempty
countable family $\mathcal L$ of nonempty countable subsets of $H$
directed downwards by inclusion. Compactness gives $T\ne\varnothing$.
The point $y$ selected above belongs to $H$. Otherwise, on the countable
set $\bigcup\mathcal L$ the sets $B\in\mathcal L$ and the traces of all
$U_i$ have infinite finite intersections. Indeed, each intersection
contains the part of some $B$ in a neighbourhood of $y$, and $y$ lies
in $\overline B\setminus B$. By $\mathfrak p>\aleph_1$, a consequence
of $\mathsf{PFA}$, choose an infinite pseudointersection. All cluster
points in $K$ of its injective enumeration belong to $T$ and to every
$\overline{U_i}$. Their common image is $g(y)$, so compactness forces
the image sequence to converge to $g(y)$. Sequential closedness gives
$g(y)\in A$ as claimed.

### Countable supports

Fix choices of $y$ and the tests for each such family. We may work with
a subspace $Y\subseteq H$ of size at most $\mathfrak c$, closed under
these choices of $y$ and meeting every finite intersection of $V_b$ with
$b\in Y$. Start with a point of $H$ and add the chosen points and finite
intersection witnesses for $\omega_1$ stages. The witnesses exist since
$z\in\overline H$, and all operations have countable arity. Hence the
union has the required size and closure properties. In $Y$ the same
conclusion about tests holds for intersections of closures in $Y$, by
restricting the open sets. Taking the family of tails of any sequence
also shows that $Y$ is countably compact.

Take all further closures in $Y$. Put
$$
B^*=\bigcup\{\overline C:C\subseteq B,\ C\text{ countable}\}.
$$
Choose a maximal family $\mathcal F$ containing all $V_b\cap Y$ for
$b\in Y$ such that the sets $B^*$ for $B\in\mathcal F$ have the finite
intersection property. Call the members of $\mathcal F$ large.
Every finite intersection of their countable closures is large, since
$(B^*)^*=B^*$. For any $B$ fix a large $D(B)$ equal to $B$ if $B$ is
large, and otherwise satisfying $D(B)^*\cap B=\varnothing$. In the
latter case maximality supplies a finite intersection of countable
closures disjoint from $B^*$.

A support $M$ is a countable set of codes for points and subsets of $Y$,
countable ordinals, sets of finite tuples, and enumerations of supports.
Use distinct types of codes, with an enumeration coding a support built
from earlier codes. Formally these codes can be built inductively,
allowing countably many inputs in the enumeration constructor. Write
$S_M$ for the points coded in $M$ and $\mathcal F_M$ for the large sets
coded there. Impose the following closure rules.

* Include $D(\varnothing)$, all entries of any coded enumeration and
  $V_b\cap Y$ for $b\in S_M$.
* For each finite $\mathcal C\subseteq\mathcal F_M$ include
  $\bigcap_{B\in\mathcal C}B^*$ and a countable set of sample points
  whose closures within the respective $B$ have a common adherent
  point. More precisely, include the points of a fixed countable $S$
  for which $\bigcap_{B\in\mathcal C}\overline{B\cap S}\ne\varnothing$.
  Also include witnesses to $b\in B^*$ whenever $B\in\mathcal F_M$
  and $b\in S_M\cap B^*$, namely a countable subset of $B$ with
  $b$ in its closure.
* For $T$ a set of tuples let $T_b$ be the set of tails after the first
  entry $b$. Declare $T$ good at length zero if it contains the empty
  tuple. At length $k+1$ it is good if
  $B_k(T)=\{b:T_b\text{ is good at length }k\}$ is large.
  For each coded $T$ include $T_b$ for $b\in S_M$ and $D(B_k(T))$
  for every $k$.

All choices in the rules are fixed in advance. Each rule has finitely
many premises and countably many outputs, so countable sets can be
enlarged to supports by countable iteration. The trace of $M$ is
$$
T_M=\bigcap_{B\in\mathcal F_M}\overline{B\cap S_M}
    =\bigcap_{B\in\mathcal F_M}\overline{B^*\cap S_M}.
$$
The witness rule gives equality, and the family on the right before
taking closures is directed downwards with nonempty members. Choose a
point $x_M$ in this trace with tests $U_i(M)$ as above.

For a coded $T$, if $T_{x_M}$ is good at length $k$, then $T$ is good at
length $k+1$. Otherwise $x_M\in B_k(T)$ would belong to $D(B_k(T))^*$
by the trace condition, contradicting the choice of $D$. Conversely if
$T$ is good at length $k+1$, then $B_k(T)$ itself is coded and large.
Thus every neighbourhood of $x_M$ meets $B_k(T)\cap S_M$.

### A proper forcing

Give each support $M$ a height, a countable ordinal strictly above all
ordinals coded in $M$. A label consists of $M$ with a finite set of
additional codes called tags. Its record consists of its tags and the
codes of a fixed enumeration of $M$, its height and its point $x_M$.
Order the labels by putting $a$ before $b$ if the support of $b$ contains
the record of $a$. This relation is transitive since the supports are
then nested. Heights strictly increase. Moreover the later point belongs
to $V_{x_M}$ if $M$ is the earlier support, by the trace condition and
closedness of $V_{x_M}\cap Y$.

Conditions are finite chains of labels. An extension retains all old
labels. If the first old label above a new label is $a$, with support
$M$, the new point must lie in the intersection $W(a)$ of all open
neighbourhoods of $x_M$ tagged at $a$ or higher in the old condition.
This rule is transitive. Indeed, in a second extension an intervening
label already lies in every required open set, so the same tags apply
to insertions immediately below it. We can always add a label at the
top by closing a countable set containing all earlier records under the
support rules.

We verify properness in the countable game. Start with a condition $p_0$.
After each dense set is played, close the records of $p_0$ under the
support rules and the following additional rules for each dense set $D$
played so far. For every chain $p$ with records present, include the
code for the set $T(D,p)$ of tuples of points of new labels in end
extensions of $p$ in $D$, read in increasing order. For each tuple in
this set whose entries are all coded, include the records of one fixed
witnessing extension. These are again rules with finitely many premises
and countably many outputs. Respond with all chains whose records are
present. There are only countably many, since the enumeration code
determines the support and the tags are finite.

The union $M$ of the increasing supports so obtained satisfies all the
rules for every dense set played. Append $M$ to $p_0$ with empty tags.
For each played $D$ we show that the members of $D$ among the responses
are predense above this new condition. Extend any further condition to a
chain $r\in D$ and write $p$ for its part strictly below the label of
$M$. All records of $p$ are in $M$. The remaining $k$ labels, beginning
with the label of $M$, have their point tuple in $T(D,p)$.

This tuple shows that $T(D,p)$ is good at length $k$. Indeed, the
successive sets of tails are coded in the corresponding supports by
nesting and the rule for tuples. Starting with the empty tuple at the
end, apply the first implication about goodness backwards along the
labels. Now apply the converse $k$ times within $M$, using the same
open neighbourhood $W$ at every step, namely the intersection prescribed
by $r$ immediately below the label of $M$. We obtain a tuple in $T(D,p)$
whose points all lie in $S_M\cap W$. Its recorded witness $s\in D$ has
every record in $M$, so appeared in a response at a finite stage.
The union of $r$ and $s$ extends both. The extra labels of $s$ fit
between $p$ and the label of $M$, and their points lie in $W$. The
extra labels of $r$ all go above $s$. This proves the required predensity.

### The ordinal selection

Require labels of arbitrarily large heights. For each countable ordinal
$\delta$, each $n\in\mathbb N$ and each $i<\omega_1$, also require either
that no extension contain a label at height $\delta$, or that such a
label with support $M$ be present and the following two requirements
hold for all subsequent insertions immediately below it.

1. The inserted support contains the $n$th code of $M$.
2. The inserted point lies in $U_i(M)$.

These conditions are dense. If possible, first arrange the label of
height $\delta$. Add a top label tagged with $U_i(M)$ for the second
requirement. For the first, if an insertion is possible, keep one such
new label immediately below the specified label and give it just the
$n$th code as tag. The tag is in $M$ and every higher support, and all
future insertions in the remaining interval must inherit it. If no
insertion is possible the requirement holds vacuously.

Apply $\mathsf{PFA}$ to these $\aleph_1$ dense sets. The union of the
chains in the resulting filter is ordered by its heights, which form an
unbounded subset of $\omega_1$. Enumerate its points in this order as
$(y_\alpha)_{\alpha<\omega_1}$. We already have the required inclusions
$y_\beta\in V_{y_\alpha}$ for $\alpha<\beta$.

At a nonzero limit index let $M$ be the corresponding support. Along any
increasing cofinal sequence of predecessors every code of $M$ eventually
belongs to the preceding supports and the points eventually lie in each
$U_i(M)$. For every $B\in\mathcal F_M$ the points therefore eventually
belong to $\overline{B\cap S_M}$, by nesting and the trace condition.
Every cluster point in $Y$ belongs to $T_M$ and to every
$\overline{U_i(M)}$, hence has image $g(x_M)$. If continuity of the images
failed, a cofinal sequence could be chosen with images outside a fixed
neighbourhood of $g(x_M)$. Countable compactness of $Y$ gives a cluster
point there whose image lies outside this neighbourhood, a contradiction.
This completes the selection and the proof. $\blacksquare$
