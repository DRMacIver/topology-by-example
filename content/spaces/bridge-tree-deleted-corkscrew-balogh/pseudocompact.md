---
value: false
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_pseudocompactSpace
---
## Proof

Let $\varphi(t) = \max(0, \min(1, 8(t - 1/8)))$, so $\varphi(t) = 0$ for $t < 1/8$ and $\varphi(1/4) = 1$. Define $f$ recursively on the bridge tree by $f(a_n) = n$, $f(b) = 0$ for $b \in S$, and $f(v) = f(w) + (n - f(w))\varphi(y)$ for a child $v$ of $w$ corresponding to $((c, y), n) \in Z \times \{n\}$. Then $f$ is constant on $S$, agrees with a continuous function on each clopen copy $Z \times \{n\}$ of every bridge (matching $n$ at $r_n$), and is constantly $f(w)$ on the open neighbourhood $\{y < 1/8\}$ of $e$ in the bridge at $w$. Hence $f$ is continuous in the final topology and unbounded since $f(a_n) = n$. $\blacksquare$
