---
value: true
status: lean
lean: TopologyByExample.FilippovDisk.locallyPathConnectedSpace
lean_proof: TopologyByExample.FilippovDisk.locallyPathConnectedSpace required_pos_ch
---
## Proof

Let $z \in F(L)$ and let $W \subseteq F(L)$ be an open neighbourhood of $z$. We find a
path-connected open neighbourhood $V \subseteq W$ of $z$.

*Case 1: $\pi(z) \notin L$.* Choose $r > 0$ such that
$V = \pi^{-1}(B(\pi(z), r) \cap \overline{D}) \subseteq W$. Then $V$ is an open neighbourhood of
$z$. For any $w \in V$, if $\pi(w) = \pi(z)$ then $w = z$. Otherwise, the straight line segment
$[\pi(z), \pi(w)]$ lies in the convex set $B(\pi(z), r) \cap \overline{D}$, so the lifted segment
from [the proof of connectedness](connected.md) stays inside $V$ and joins $z$ to a point $w'$
with $\pi(w') = \pi(w)$. If $\pi(w) \notin L$ then $w' = w$; if $\pi(w) = p' \in L$, then the
entire circle fibre $\pi^{-1}(\{p'\})$ lies in $V$, joining $w'$ to $w$ inside $V$. Thus $V$ is
path connected.

*Case 2: $\pi(z) = p \in L$.* Choose an open set $A \subseteq S^1$ with $z$ having direction
$u_0 = \omega(p) \in A$ and $r > 0$ such that $U(p, A, r) \subseteq W$. Choose $\delta \in (0, \pi / 2]$
small enough that the open arc
$A_0 = \{u_0 e^{it} : t \in (-\delta, \delta)\} = \{v \in S^1 : \operatorname{Re}(v\overline{u_0}) > \cos\delta\}$
satisfies $A_0 \subseteq A$. Then $A_0$ is open and path connected in $S^1$, and
$V = U(p, A_0, r) \subseteq W$ is an open neighbourhood of $z$.

We join $z$ to any $w \in V$ inside $V$. If $\pi(w) = p$, then $z$ and $w$ both lie in
$\{(p, \omega) \in F(L) : \omega(p) \in A_0\} \subseteq V$, which is path connected because $A_0$
is. If $\pi(w) \ne p$, put $v = (\pi(w) - p)/|\pi(w) - p| \in A_0$. First move inside the fibre
over $p$ along $A_0$ from $z$ to the point $z_v$ with $\pi(z_v) = p$ and $\omega(p) = v$. Next
follow the lifted segment $\gamma$ from $p$ to $\pi(w)$: it starts at $z_v$, and for every
$t \in (0, 1)$ its projection $\pi(\gamma(t))$ lies on the open segment $(p, \pi(w))$, so
$|\pi(\gamma(t)) - p| < |\pi(w) - p| < r$ and the direction from $p$ to $\pi(\gamma(t))$ equals
$v \in A_0$, keeping the entire path inside $V$. Finally, if $\pi(w) = p' \in L$, the entire circle
fibre $\pi^{-1}(\{p'\})$ lies in $V$ (since $|p' - p| < r$ and $(p' - p)/|p' - p| = v \in A_0$),
joining $\gamma(1)$ to $w$ inside $V$. Thus $V$ is path connected. $\blacksquare$
