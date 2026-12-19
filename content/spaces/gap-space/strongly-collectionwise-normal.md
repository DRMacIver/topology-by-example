---
value: false
status: lean
lean: TopologyByExample.GapSpace.not_strong
---
## Proof

Let $R$ contain every ordered pair except $(p_n,q_n)$ for
$n\in\mathbb N$. This is a neighbourhood of the diagonal. At
each ordinal point $e_\alpha$, the [clopen set](zero-dimensional.md)
$L_\alpha$ has square contained in $R$, since $A_\alpha$ and
$B_\alpha$ are disjoint. At isolated points use singletons.

Suppose $S$ is a neighbourhood of the diagonal with $S\circ S\subseteq R$.
For $\alpha>0$ choose an open neighbourhood $U_\alpha$ of $e_\alpha$
whose square is contained in $S$. Take $b_\alpha<\alpha$ and finite
$F_\alpha$ with $N(b_\alpha,\alpha,F_\alpha)\subseteq U_\alpha$.

*Finding a common point.* For some $i<\omega_1$, unboundedly many
$\alpha$ satisfy $b_\alpha<i$. Otherwise let $f(i)$ bound all such
$\alpha$. Choose a strictly increasing sequence $i_n$ of countable
ordinals with $i_{n+1}>f(i_n)$. Its [supremum is countable](../omega-one/results/countable-sets-bounded.md),
say $\delta$. Then $b_\delta<i_n$ for some $n$, contradicting
$f(i_n)<\delta$.

*Separating the gap.* Let $W$ be the union of the $U_\alpha$ for
$\alpha>i$ with $b_\alpha<i$. They all contain $e_i$, so
$W\times W\subseteq S\circ S\subseteq R$. Thus the sets
$P=\{n:p_n\in W\}$ and $Q=\{n:q_n\in W\}$ are disjoint.

Given any $\xi<\omega_1$, choose one of these $\alpha$ above $\xi$.
Then $D_\xi\setminus D_i$ lies in $W$ apart from points in the
finite sets $D_\xi\setminus D_\alpha$, $D_{b_\alpha}\setminus D_i$
and $F_\alpha$. Consequently
$$
A_\xi\setminus A_i\subseteq^* P,\qquad
B_\xi\setminus B_i\subseteq^* Q,
$$
where $\subseteq^*$ allows finitely many exceptions. Any $A_\xi$
and $B_\eta$ meet only finitely by comparison at the larger ordinal.
It follows that $L=A_i\cup(P\setminus B_i)$ contains almost all of
each $A_\xi$ and meets each $B_\xi$ only finitely, contradicting the
[gap property](../../theorems/hausdorff-gap.md). $\blacksquare$
