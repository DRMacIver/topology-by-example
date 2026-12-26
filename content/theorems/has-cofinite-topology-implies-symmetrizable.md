---
name: Every cofinite topology is symmetrizable
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: symmetrizable
status: lean
lean: TopologyByExample.HasCofiniteTopology.symmetrizable
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [symmetrizable](../properties/symmetrizable.md).

## Proof

A finite cofinite space is discrete, so singleton balls suffice. Suppose
$X$ is infinite. We first construct a [weak base](../properties/weakly-first-countable.md)
and then make its balls symmetric.

Well-order $X$. Consider the initial segments $J$ of this order, including
$X$ itself. There are at most $|X|$ of them, as a proper initial segment
is determined by the least point outside it. For each $J$ that can be
written as
$$
J=\{y:y<u_i\text{ for some }i\in\mathbb N\}
$$
with $u_0<u_1<\cdots$, fix one such sequence. Put
$T_n(J)=\{y\in J:u_n<y\}$. For all other $J$ put $T_n(J)=\varnothing$.
Each family $T_n(J)$ decreases to the empty set.

For every infinite $D\subseteq X$ there is a $J$ for which every
$T_n(J)$ meets $D$. Indeed, take the first $\omega$ elements of $D$
in increasing order and form their initial segment as above. They
are cofinal there, so they also pass each term of the fixed sequence
for this segment.

Label the points of $X$ bijectively by the pairs $(k,J)$ consisting of
a natural number and an initial segment. For $x$ labelled $(k,J)$ let
$V_n(x)$ contain $x$, all points whose first label is at least $n$, and
the set $T_n(J)$, with no other points. These sets decrease to $\{x\}$,
so every cofinite neighbourhood of $x$ contains some $V_n(x)$.
Conversely, suppose $U$ is nonempty and contains such a set at each of
its points. Then it contains all points with first label sufficiently
large. If $X\setminus U$ were infinite, take $J$ as in the preceding
paragraph. A point of $U$ with second label $J$ would have no $V_n$
contained in $U$.

Finally set
$$
B_n(x)=V_n(x)\cup\{y:x\in V_n(y)\}.
$$
These balls are symmetric and still decrease to $\{x\}$. Thus every
cofinite neighbourhood of $x$ contains a ball. A set containing a ball
at each of its points already contains a $V_n$ at each point, so it is
open by the preceding argument. $\blacksquare$
