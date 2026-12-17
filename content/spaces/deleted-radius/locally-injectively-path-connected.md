---
value: true
status: lean
lean: TopologyByExample.DeletedRadius.locallyInjectivelyPathConnectedSpace
---
We show that every basic open neighbourhood $B_r(p)$ is injectively path connected. Since the space is
[submetrizable](submetrizable.md), it is Hausdorff, so any continuous injective map from the
compact space $I$ into $B_r(p)$ is an arc in $B_r(p)$.

If $q \in B_r(p)$ has $q_2 \ne p_2$, the straight-line segment $\gamma(t) = (1 - t)p + t q$
($t \in I$) lies on a non-horizontal line, stays inside $D_r(p)$ by convexity, and meets the
horizontal line through $p$ only at $p$, so it lies in $B_r(p)$. Its
[parametrisation is continuous](results/non-horizontal-lines.md) and injective, giving an arc in
$B_r(p)$ from $p$ to $q$.

If $q \in B_r(p) \setminus \{p\}$ has $q_2 = p_2$ (so $q_1 < p_1$), set $w = (p_1, p_2 + r/2) \in B_r(p)$.
By convexity of $D_r(p)$, both straight-line segments from $q$ to $w$ and from $p$ to $w$ lie in
$D_r(p)$, are non-horizontal, and have every point except their lower endpoints strictly above the
horizontal line through $p$, so both lie in $B_r(p)$ and give arcs to $w$. By
[joining arcs in a Hausdorff space](../../theorems/joining-arcs-in-hausdorff-spaces.md), $q$ is
joined to $p$ by an arc in $B_r(p)$. Applying the same theorem once more joins any two distinct
points of $B_r(p)$ by an arc in $B_r(p)$. $\blacksquare$
