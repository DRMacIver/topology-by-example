---
name: 'Prescribing the first uncountably many traces'
order: 13
status: lean
lean: TopologyByExample.GammaTowers.Chain.realise_iff
---
## Statement

The chain $C$ is [realisable](../index.md) if and only if
[$\mathfrak t>\aleph_1$](../../../axioms/tower-number-aleph-one.md)
or $C$ is hitting. In a realisation the equalities
$C_i=\mathbb N\setminus T_{i+1}$ are exact.

## Proof

*Sufficiency.* First construct sets $B_i$ with
$$
 C_j\subseteq^* B_i\subseteq^* C_i\quad(j<i),
 \qquad |C_i\setminus B_i|=\aleph_0 .
$$
Set $B_0=\varnothing$ and $B_{j+1}=C_j$. At a nonzero limit
$i$, the countably many sets $C_i\setminus C_j$ for $j<i$
decrease modulo finite sets and are infinite. Take an infinite
pseudointersection inside $C_i$ by choosing successively larger
points in successive finite intersections. Remove it from
$C_i$ to obtain $B_i$. The sets $D_i=\mathbb N\setminus B_i$
now decrease strictly modulo finite sets, and
$D_{i+1}=\mathbb N\setminus C_i$.

If $C$ is hitting, these $D_i$ have no infinite
pseudointersection. They already form a tower of
[least length](least.md). Otherwise $\mathfrak t>\aleph_1$.
An infinite set $S$ meeting every $C_i$ finitely is almost
contained in every $D_i$. Choose an injection $e\colon
\mathbb N\to S$ and a tower $(V_j)_{j<\tau}$ of least length
$\tau$. Put
$$
 T_j=
 \begin{cases}
 D_j & j<\omega_1,\\
 e[V_j] & \omega_1\le j<\tau .
 \end{cases}
$$
Here [$\tau>\omega_1$](../../../theorems/tower-length-initial-ordinal.md).
Each new term is almost contained in $D_{i+1}$ for every
$i<\omega_1$, so is strictly below $D_i$ modulo finite sets.
An infinite pseudointersection would be almost contained
in the range of $e$. Its preimage would be an infinite
pseudointersection of the tail of $V$, hence of all $V$.
This proves the required tower property.

*Necessity.* Suppose $\mathfrak t=\aleph_1$. A tower of least
length then has length $\omega_1$. Its successor terms are
cofinal, so a set almost contained in all of them is almost
contained in every term. For a tower realising $C$, this rules
out an infinite set meeting each $C_i$ only finitely. $\blacksquare$
