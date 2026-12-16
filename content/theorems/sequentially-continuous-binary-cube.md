---
name: Sequentially continuous binary functions on a Cantor cube
kind: general
status: lean
lean: TopologyByExample.SequentialCube.continuous_of_belowMeasurable
references:
  - source: choodnovsky-1978
    locator: "Theorem 2.4 and Corollary 2.5"
---
## Statement

Let $J$ have [cardinality below every measurable cardinal](../properties/below-measurable.md).
Every sequentially continuous function $f\colon 2^J\to 2$ is continuous,
where $2=\{0,1\}$ is discrete and the cube has the product topology.
Here *sequentially continuous* means that $x_n\to x$ implies
$f(x_n)\to f(x)$.

## Proof

*From discontinuity to a family of subsets.* Fix $x\in 2^J$. There is a
finite $H\subseteq J$ such that changing finitely many coordinates of $x$
outside $H$ preserves $f(x)$. Otherwise choose successive finite changes
to $x$ reversing its value, each avoiding all the coordinates used earlier.
The resulting sequence converges to $x$, a contradiction.

Suppose $f$ is discontinuous at $x$. Choose $y$ agreeing with $x$ on $H$
with $f(y)\ne f(x)$. Call $S\subseteq J$ *positive* if using $y$ on $S$
and $x$ elsewhere changes the value of $f$ at $x$, and *negative* otherwise.
Then $J$ is positive and all finite sets are negative. Moreover, whenever
sets converge pointwise, meaning that their indicators converge in $2^J$,
their signs eventually agree with the sign of the limit.

Consider intervals $[A,D]$ of subsets ordered by inclusion, with $D$ positive
and every $S$ in the interval with $S\setminus A$ finite negative.
This includes $[\varnothing,J]$. Even if $S\setminus A$ is countable, $S$
is negative, by taking a pointwise limit of finite enlargements of $A$.

*Making positive sets overlap.* In any such interval we can shrink the
positive upper endpoint so that any two positive sets in the smaller
interval have infinitely many common points outside $A$. Otherwise, starting
with $D_0=D$, choose positive $D_{n+1},V_n\in[A,D_n]$ with
$(D_{n+1}\cap V_n)\setminus A$ finite. Let $E$ be the countable union of
these finite sets. Outside $A\cup E$ every point belongs to at most one
$V_n$, since every later $V_m$ lies in $D_{n+1}$. On $E$ take a subsequence
of the $V_n$ converging pointwise, by compact metrizability of $2^E$.
This subsequence converges on all of $J$ to a set between $A$ and $D$
differing from $A$ by at most countably many points. Its sign would have
to be both positive and negative.

*Making positivity upward closed.* Shrink the upper endpoint further so
that supersets within the interval of positive sets are positive.
If this is impossible, starting at the current upper endpoint $D_0$ choose
$A\subseteq D_{n+1}\subseteq V_n\subseteq D_n$ with $D_{n+1}$ positive
and $V_n$ negative. Both sequences converge to $\bigcap_n D_n$, which is
impossible.

*Making negativity closed under unions.* For an interval so obtained,
call $S\subseteq J$ accepted if $A\cup(S\cap D)$ is positive. Acceptance
is upward closed and disjoint sets cannot both be accepted. If some two
rejected sets have accepted union, remove their intersection from one of
them, so they are disjoint. Their images under $S\mapsto A\cup(S\cap D)$
are negative sets $B,C$ with $B\cap C=A$ and positive union $Z$.
At least one of $B,C$ has no positive finite enlargement inside $Z$,
since two such enlargements would have only finitely many common points
outside $A$. Use that one as the new lower endpoint $A'$ and $D'=Z$
as the new upper endpoint. The other is a negative set $T$ between $A$
and $D$ containing $D'\setminus A'$.

Repeat the two shrinking steps and this last step as long as possible.
An infinite repetition would give nested intervals $[A_n,D_n]$ with positive
upper endpoints and negative $T_n\in[A_n,D_n]$ containing
$D_{n+1}\setminus A_{n+1}$. Then $T_n$ converges to $\bigcap_n D_n$.
Indeed, a point of the intersection either eventually belongs to every $A_n$
or always lies in $D_{n+1}\setminus A_{n+1}$. Points outside the intersection
eventually lie outside $D_n$. Again the limit would have both signs.

*The contradiction.* At termination the rejected sets are closed under
finite unions. Exactly one of each complementary pair is accepted,
since $J$ is accepted and no disjoint pair is accepted. Thus the accepted
sets form an ultrafilter. It is free since finite sets are rejected. It is
countably complete since the finite partial intersections of any sequence
of its members converge pointwise to the full intersection, and acceptance
is preserved under pointwise limits of sequences. This contradicts the
hypothesis on $J$. $\blacksquare$
