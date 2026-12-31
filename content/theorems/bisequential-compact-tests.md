---
name: Two incompatible ultrafilter tests for compact sets
kind: general
concerns:
  properties: [k-lindelof]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.impossible
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[$k$-Lindelöf](../properties/k-lindelof.md) and $q$ an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $X$.
For each $A\in q$ fix a countable sample $S_A\subseteq A$.

The following conditions cannot both hold.

1. For each countable $\mathcal F\subseteq q$ a compact set meets
   every $S_A$ with $A\in\mathcal F$.
2. For each countable $\mathcal F\subseteq q$ closed under finite
   intersections, including the empty intersection, there is a sequence
   of open sets covering every compact set by a single member such
   that each member misses a point of
   $A\cap\bigcup_{B\in\mathcal F}S_B$ for every $A\in\mathcal F$.

## Proof

Suppose both hold. We construct a sequence of covers contradicting
the [bound on first covering times](bisequential-capacity.md).

### Patterns and tests

A pattern is a finite subset of $\mathbb N\times X$. Call the natural
numbers colours. Write $w_c=\{x:(c,x)\in w\}$. For a predicate $P$
on patterns and a finite list $l$ of colours define
$$
P_{\varnothing}(w)=P(w),\qquad
P_{c::l}(w)\ \Longleftrightarrow\
\{x:P_l(w\cup\{(c,x)\})\}\in q.
$$
Here $c::l$ is the list with first term $c$ and subsequent terms $l$.
The *test* for $P,w,c,l$ is the one of the set on the right and
its complement that belongs to $q$. Adding $(c,x)$ with $x$ in this
test preserves the truth value when the first colour is removed.
Thus successive choices from the tests carry the initial value
$P_l(\varnothing)$ to the value of $P$ on the completed pattern.

### Supports

A support $M$ is a countable collection of codes. We use distinct
kinds of codes for points, sets of points, predicates on patterns,
countable ordinals and sequences of codes. A support must satisfy the
following closure conditions.

* With a sequence it records all its terms.
* With a member $A$ of $q$ it records the points of $S_A$.
  It records all finite intersections of recorded members of $q$.
* With a predicate $P$ and all the points of $w$, it records the
  tests for $P,w,c,l$ for all $c,l$.

These countable requirements on finite collections of codes can
be satisfied starting with any countable collection, by iterating
the rules countably often.

Fix a code enumerating each support and a height $h(M)<\omega_1$
above all ordinals it records. Apply the two conditions to the
family $\mathcal F_M$ of recorded members of $q$. Fix a resulting
compact set $K_M$ and sequence $(U_{M,n})_n$. Notice two facts
about $A\in\mathcal F_M$.

* For every $n$ there is a point of $A\setminus U_{M,n}$ recorded
  in $M$.
* If $M\subseteq N$ then some point of $A\cap K_N$ is recorded in
  $M$, since $K_N$ meets $S_A$.

### The partial order

A condition consists of a finite chain of supports of strictly
increasing heights and a natural number $d$, its depth. Each higher
support must record the enumeration code and height of every lower
one, so in particular contains the lower supports. Extension preserves
old supports and may increase the depth. If a new $L$ is inserted
below an old $N$, require
$$K_N\not\subseteq U_{L,n}\quad(n<d)$$
for the old depth $d$. These rules are transitive since intermediate
extensions only increase the depth.

### Properness

For a set $E$ of conditions, an initial chain $a$ and integers $e,d$,
define a predicate $P$ on patterns. It holds if some condition in $E$
begins with $a$ and each of its further supports $L$ satisfies
$$
w_c\setminus U_{L,n}\ne\varnothing
\quad(c<e,\ n<d).
$$
For every accepted pattern fix one such condition as witness.

In the [properness game](../axioms/pfa.md) start by recording the
enumeration codes and heights of the supports in the initial condition.
After each dense set is played close the collection under the support
rules and two additional rules for each dense set $E$ played so far.
For every finite chain $a$ whose supports are recorded by code and
height, and all $e,d$, record the corresponding predicate. For each
accepted pattern of recorded points, record the codes and heights of
the supports of its witness.

Again there are only countably many consequences of finite premises.
Respond with all conditions whose supports are now recorded by code
and height. This is a countable set. The union $M$ of the successive
collections is a support satisfying all the rules, since any finite
premise was available at some stage.

Add $M$ above the starting chain. To verify predensity for a played
dense set $E$, extend any further condition to $p\in E$. Write
$p$ as an initial segment $a$ below $M$ followed by the supports
at and above $M$, listed as $N_0,\ldots,N_{e-1}$. Take $d$ to be
the depth of $p$. The predicate $P$ for $E,a,e,d$ is recorded by $M$.

Use one request for colour $c$ for each triple $(L,c,n)$ with $L$
in the upper list, $c<e$ and $n<d$. Order the requests by increasing
height of $L$, breaking ties arbitrarily. Make two passes through
this list, each starting with the empty pattern.

* In the first pass use a point outside $U_{L,n}$ in the current
  test and recorded by $L$. This is possible by the first fact
  about supports. All points used earlier are recorded by $L$,
  so the required test is recorded there. The final pattern is
  accepted, with $p$ itself as witness.
* In the second pass use a point of $K_{N_c}$ in the current test
  and recorded by $M$. The second fact about supports allows this
  at every step. The final pattern is again accepted because the
  two passes have the same initial truth value.

The witness $s$ for the second pattern is recorded by $M$ and
therefore occurred in a response. All its supports have height
below $h(M)$. Append to $s$ the upper list from $p$, taking the
larger depth. This extends $s$. It also extends $p$, since every
support inserted below the upper list satisfies the required
escapes by the witness condition and $w_c\subseteq K_{N_c}$.
This proves properness.

### Applying the forcing axiom

It is dense to require any lower bound on the depth and a top
support above any given countable ordinal. Close a set of codes
containing that ordinal and the codes and heights of the old
supports, and append the resulting support. By the forcing axiom
obtain a filter meeting all these requirements. Its supports form
one chain of unbounded height, so choose a strictly increasing
sequence $(M_\alpha)_{\alpha<\omega_1}$ from it.

Fix $\delta<\omega_1$ and $d\in\mathbb N$. Take a condition in
the filter containing $M_\delta$ with depth at least $d$. Each
$M_\alpha$ with $\alpha<\delta$ absent from this condition occurs
in a common extension with it. Hence
$K_{M_\delta}\not\subseteq U_{M_\alpha,n}$ for every $n<d$, with
only the finitely many old supports excepted. Thus the first
covering times of $K_{M_\delta}$ are finite-to-one on $\delta$.
This is the required contradiction. $\blacksquare$
