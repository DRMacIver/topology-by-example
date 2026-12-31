---
name: 'Extending a visible limit to the group'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.lift_tendsto
order: 8
---
## Statement

Let $\mathcal F$ be a filter on $I$. Suppose a family
$(x_i,y_i)_{i\in I}$ in $K\times Y$ satisfies $y_i(\beta)=\chi_\beta(x_i)$ for every $i$ and $\beta\ge\alpha$,
and $(x_i,y_i|_\alpha)$ tends to $(x,z)$ along the filter. If
$x_i-x$ belongs eventually to some set prescribed by the end of
[stage $\alpha$](construction.md), then $(x_i,y_i)$ converges to
$(x,y)\in G$ where $y|_\alpha=z$ and
$y(\beta)=\chi_\beta(x)$ for $\beta\ge\alpha$.

## Proof

The proposed limit belongs to $G$ because $\alpha$ is countable.
For each $\beta\ge\alpha$, the character $\chi_\beta$ vanishes on
the prescribed set apart from a finite set of nonzero points.
The differences $x_i-x$ tend to zero in the Hausdorff cube, so they
eventually avoid this finite set. Thus $y_i(\beta)=\chi_\beta(x)$
eventually. This gives convergence in every remaining coordinate.
$\blacksquare$
