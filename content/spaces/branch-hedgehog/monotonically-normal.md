---
value: false
status: lean
lean: TopologyByExample.BranchHedgehog.not_monotone
---
## Proof

On each arm $w$ let $A_w$ consist of the points at heights
$r_k=k/(k+1)$ for $k\in\mathbb N$. Its closure contains the tip
$a_w(1)$. Suppose the space were monotonically normal.
Apply the [approximation theorem](../../theorems/monotone-normal-approximations.md)
at $o$ to select $s_w=a_w(r_{k_w})$ so that whenever selected
points converge to $o$, the corresponding tips converge to $o$.

Since $e$ is injective, take a branch $h$ with $h(e(w))=k_w$
for all $w$. Write $w_n$ for its initial segment of length $n$.
Then $s_{w_n}\to o$. Indeed, each fixed arm coordinate is
eventually zero. The coordinate $q_h$ vanishes at all these points
by the choice of heights. Each other $q_g$ is eventually zero since
$g$ and $h$ disagree at some finite position.

Yet $q_h(a_{w_n}(1))=1$ for every $n$, so these tips cannot
converge to $o$. $\blacksquare$
