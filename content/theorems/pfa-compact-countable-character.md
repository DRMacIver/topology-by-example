---
name: 'A point of countable character under PFA'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.exists_countable_character_of_pfa
concerns:
  properties: [compact, t2, countable-tightness, first-countable]
references:
  - source: dow-juhasz-2023
    locator: Theorem 3.1 (finite conditions and pressing down)
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every nonempty
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $X$ of [countable tightness](../properties/countable-tightness.md)
has a point with a countable neighbourhood base.

## Proof

By [lifting a local base](countable-character-gdelta-subspace.md) from
a singleton, it suffices to find a singleton $G_\delta$. Suppose there
is none. Call a nonempty closed $G_\delta$ set a *region*. Each region
has more than one point and can be shrunk into any open set meeting
it, by intersecting with a suitable zero set. The intersection of a
decreasing countable sequence of regions is a region by compactness.

### A countable choice of points

A label $y$ consists of a region $G_y$, a point $x_y\in G_y$, a region
$F_y\subseteq G_y$ missing $x_y$, and an ordinal $\xi_y<\omega_1$.
Fix an open neighbourhood $U_y$ of $x_y$ with
$\overline{U_y}\cap F_y=\varnothing$.

Suppose a relation between labels $y$ and regions $H\subseteq F_y$
is preserved under shrinking $H$. Suppose also that in every region
$E$ inside a given region $B$ we can find a related pair with
$x_y\in E$ and $H\subseteq E$. Then some region $Q\subseteq B$
is related to countably many labels whose points have $Q$ in their
closure.

Indeed, otherwise we can choose pairs $(y_\alpha,H_\alpha)$ for
$\alpha<\omega_1$. The intersection of $B$ with the earlier $H_\beta$
is related to all the earlier labels. Shrink this intersection to a
region missing the closure of the earlier points and choose the next
pair there. At each cut of the sequence the closure of the initial
segment misses the closure of the tail. This contradicts compactness
and countable tightness by the [tail argument](closed-gdelta-countable-hull.md).

### Tests on lists

A test $R$ is a set of finite lists of labels. Let $R_y$ consist of
lists that belong to $R$ after $y$ is prepended. Say $R$ is *large*
at length zero on a region if it contains the empty list. An option
at length $n+1$ in $E$ is a label $y$ with $x_y\in E$ together with
a region $H\subseteq E\cap F_y$ on which $R_y$ is large at length
$n$. Largeness at length $n+1$ on $B$ means there is an option in
every subregion of $B$.

For each test and positive length, shrink $B$ to a region with no
option if possible. Otherwise the preceding argument gives a region
$Q\subseteq B$ and countably many labels $y$ whose points have $Q$
in their closure, with $Q\subseteq F_y$ and $R_y$ large at length $n$
on $Q$ for each of them. The original test is large at length $n+1$
on $Q$. Either conclusion persists under further shrinking. Fix such
choices for each input.

### Marks and finite chains

A mark carries a label $b$ and a countable record $M_b$ of labels,
tests and codes for countable records. Codes can be sequences of tests.
Indeed a label can be coded by a singleton test on one-letter lists,
and countably many tagged sequences of tests can be interleaved into one.
Use the following requirements.

* The index $\xi_b$ exceeds the indices of labels in $M_b$. If $R,y$
  occur in $M_b$, then $R_y$ occurs there.
* If $R\in M_b$ has an option at length $n+1$ in $G_b$, then $R$
  is large there at that length. For every open set $W$ meeting $G_b$
  some label $y\in M_b$ satisfies $x_y\in W$, $G_b\subseteq F_y$
  and $R_y$ is large at length $n$ on $G_b$.

For this purpose close a countable record under the operations above,
including the chosen labels and encoding each chosen region by a label
with that region as its $G$. Start with any recorded region and perform
the choices successively for all the tests and positive lengths in the
closed record. Their nested intersection serves as $G_b$. Choose $x_b$
and $F_b$ inside it, and $\xi_b$ above all recorded indices and any
prescribed countable ordinal.

Write $a<b$ if $M_b$ contains $M_a$ as a subset, its code and the
label $a$, and if $G_b\subseteq F_a$. This is transitive and implies
$\xi_a<\xi_b$. Conditions are finite chains. An extension retains the
old marks. For each inserted $a$ and old $b$ above it require
$x_a\in U_b$ whenever every old mark strictly between them has its
point in $U_b$. This rule is transitive. In two successive extensions
the rule first puts all relevant intermediate marks from the first
extension in $U_b$, so the second extension must respect it too.

### The properness game

For a dense set $D$ and a finite chain $p$, let $R(D,p)$ consist
of the lists containing all extra labels of some chain in $D$ formed
by adding marks above $p$. Fix one such witness for every qualifying
list.

Start with the labels, records and codes of the initial condition and
a label recording $X$. At each round add the results of the countable
operations above on data already seen. For all dense sets played so
far add the tests $R(D,p)$ for chains whose labels and record codes
have been seen. For lists of labels already seen add all the data of
the corresponding witnesses whenever they exist. Respond with all
chains whose labels and codes are now present. This response is
countable. Every finite collection of data in the union $M$ occurs
together at some round.

Add a mark $b$ above the starting condition using $M_b=M$, taking
$G_b$ inside the last old $F$, or inside $X$ if the condition was
empty. To prove the strategy wins, extend any further condition to
$t\in D$ for a played $D$. Let $p$ be the part of $t$ below $b$.
Its data lie in $M$, hence $R(D,p)\in M$.

This test is large on $G_b$ at the length of the part of $t$ from
$b$ onwards. Indeed remove those labels in increasing order, passing
from $R$ to $R_y$ at each step. Each test belongs to the record at the
corresponding step, and the last removal leaves a test containing the
empty list. Work backwards. At each mark its own label gives an option
using the next region $G$, or its own $F$ at the last mark. The mark
requirement therefore gives largeness.

Let $W$ be the intersection of all $U_c$ for marks $c$ of $t$ with
$x_b\in U_c$. Use the second mark requirement repeatedly at $b$ to
read off a list in $R(D,p)$ with all labels $y$ in $M$, all
$x_y\in W$ and all $F_y$ containing $G_b$. Its chosen witness $s$
has occurred in a response. Every extra mark of $s$ lies between
$p$ and $b$, since all its data occur in $M$. The union of $s$ and
$t$ extends both. For $s$ this only adds marks at the top. For $t$,
whenever an old neighbourhood is required of an insertion, it
contains $x_b$, so it contains $W$. This proves predensity and hence
properness.

### Pressing down

The requirement of a mark with index at least $\alpha$ is dense for
each $\alpha<\omega_1$, by adding a top mark. Apply PFA. For each
nonzero $\alpha$ choose a chain from the resulting filter meeting
the requirement and let $b_\alpha$ be its first mark with index at
least $\alpha$. The greatest index below $\alpha$ in this chain,
taken as zero if absent, is a regressive function. By Fodor's lemma
it has a constant value $\gamma$ on an unbounded set $S$ of ordinals
above $\gamma$.

For $\alpha,\beta\in S$ with $\xi_{b_\alpha}<\beta$, take a common
extension. The mark $b_\alpha$ has to be inserted just before
$b_\beta$ relative to the old chain for $\beta$. Hence
$x_{b_\alpha}\in U_{b_\beta}$, whereas $x_{b_\beta}\in F_{b_\alpha}$.

By compactness take a point in the closures of all tails of
$(x_{b_\alpha})_{\alpha\in S}$. By countable tightness countably
many of the points suffice to have it in their closure. Choose
$\beta\in S$ above every $\xi_{b_\alpha}$ for these countably many points. The point then belongs to
$\overline{U_{b_\beta}}$ and, by the tail property, to $F_{b_\beta}$.
These sets are disjoint. $\blacksquare$
