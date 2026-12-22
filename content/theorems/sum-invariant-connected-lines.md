---
name: Invariant summands distinguished by an infinite group on connected fibres
kind: general
concerns: {properties: [finite-homeomorphism-group, connected]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_lines
---
## Statement

Suppose $X$ has [finite homeomorphism
group](../properties/finite-homeomorphism-group.md) and $Y$ is
[connected](../properties/connected.md) with infinite homeomorphism
group. For any space $S$ every homeomorphism of $X\sqcup(S\times Y)$
preserves both summands.

## Proof

Suppose $f$ takes a point of $\{s\}\times Y$ into $X$. By
connectedness it takes the whole line there.

For each homeomorphism $g$ of $Y$, use the map $h_g$ acting by $g$
on every vertical line and fixing $X$ pointwise. It preserves every
clopen subset since each line is connected. Thus $fh_gf^{-1}$ preserves
$X$. Its restriction to $X$ determines $g$ by its action on the image
of $\{s\}\times Y$. This injects an infinite group into a finite one,
a contradiction. Apply the same argument to $f^{-1}$ to get equality.
$\blacksquare$
