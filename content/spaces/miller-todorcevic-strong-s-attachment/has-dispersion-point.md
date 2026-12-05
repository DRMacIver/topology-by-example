---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_hasDispersionPoint
lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_hasDispersionPoint required_pos_ch
---
## Proof

Let $x \in X$. We exhibit a connected subset of $X \setminus \{x\}$ with at least two points.

*Case 1: $x \in D$.* Because $M$ has no dispersion point, $M^{\circ} = M \setminus \{p_0\}$ is a
connected subset of $X \setminus \{x\}$ containing at least two points (indeed, uncountably many).

*Case 2: $x \in M^{\circ}$.* Choose an open ball $B \subseteq M^{\circ}$ around $x$ missing a
neighbourhood of $p_0$ and avoiding all sufficiently small annuli $A_{\langle n, k \rangle}$.
Since $p_0 \notin \Delta_0$ and $M$ has no dispersion point, $M \setminus \{x\}$ is connected, and
its preimage $X \setminus \{x\} = q^{-1}(M \setminus \{x\})$ under the quotient map $q : X \to M$
is connected because $D$ is closed, $M^{\circ} \setminus \{x\}$ is dense in $X \setminus \{x\}$,
and every point of $D$ lies in the closure of $M^{\circ} \setminus \{x\}$. Since $X \setminus \{x\}$
has at least two points, $x$ is not a dispersion point. $\blacksquare$
