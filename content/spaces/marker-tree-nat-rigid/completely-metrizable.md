---
value: true
status: lean
lean: TopologyByExample.MarkerNat.MarkerRigidNat.isCompletelyMetrizableSpace
---
## Proof

The argument is written for every base $Z$ allowed in the [definition](index.md); here $Z = \mathbb{N}$. It uses that $\iota(Z)$ is a $G_\delta$ subset of $\ell^\infty$. We show that $X$ is a $G_\delta$ subset of a complete metric space. In a metric space open sets and closed sets are $G_\delta$, as are finite unions and countable intersections of $G_\delta$ sets.

*The pieces.* The set $Q_\varnothing = \iota(Z) \times \{0\}$ is $G_\delta$ in $V$. In $P_m$, the part $E \times \{0\}$ is closed, and it remains to show that the bridge $B_m$ is $G_\delta$. Write a point of the ambient space of the bridge as $m^{-2}(u - F(0), w, t)$ with $u = (u_1, u_2) \in \ell^2 \times \mathbb{R}$, and let $K_j = \{0\} \cup \{1/(n + 1) : \lambda_n = j\}$, a closed subset of $\mathbb{R}$. The set $F(E) \cup \{(0, 0)\}$ is [closed](../complete-erdos-dispersion-space/completely-metrizable.md) in $\ell^2 \times \mathbb{R}$. The point lies in $B_m$ if and only if
1. $u \in F(E) \cup \{0\}$, and for some $j \in \{1, \dots, m - 1\}$ both $w = j(1 - u_2)$ and $t \in K_j$;
2. if $t = 0$, then $u = 0$ or $u = F(0)$;
3. if $t \ne 0$, then $u \ne 0$.

With $t = 0$ these give the end $e_j$ (when $u = 0$) and the origin (when $u = F(0)$), and with $t = 1/(n + 1)$ they give the floor $\Phi_n(E)$. Condition 1 defines a closed set, and conditions 2 and 3 each define a union of an open set and closed sets. So $B_m$, and therefore every $Q_\mu$, is $G_\delta$.

*The tree.* The set $W$ is the intersection, over all nodes $\mu$ and all $k$, of the sets $\{x : x_\mu \in Q_\mu\}$ and the closed sets $\{x : x_{\mu k} = 0 \text{ or } x_\mu = a_\mu(k)\}$. Coordinates are continuous for the $\ell^1$ norm, so $W$ is $G_\delta$ in the complete space $L$ of all summable families.

*The space.* The set $C = \{(u, t) \in L \times \mathbb{R} : 0 \le t \le 1,\ \lVert u \rVert = t - t^2\}$ is closed, hence complete, and $C = F(L) \cup \{p\}$. Here $F$ maps $L$ homeomorphically onto the open subset $C \setminus \{p\}$ of $C$. So $F(W)$ is $G_\delta$ in $C$, and therefore so is $X = F(W) \cup \{p\}$. Finally, [a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md). $\blacksquare$
