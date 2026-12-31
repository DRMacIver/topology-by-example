---
name: 'Extending limits from the visible product'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.lift_tendsto
order: 5
---
## Statement

Suppose $(x_i,y_i)$ in $G$ follow the exact graph at every
coordinate $\beta\ge\alpha$, and along some filter their visible
parts $(x_i,y_i|_\alpha)$ tend to $(x,z)$. Suppose also that
$x_i-x$ eventually lies in one set prescribed by the end of
[stage $\alpha$](construction.md). Then $(x_i,y_i)$ tends to the
point $(x,y)$ with $y|_\alpha=z$ and $y(\beta)=\chi_\beta(x)$
for $\beta\ge\alpha$.

## Proof

The proposed limit lies in $G$ since $\alpha$ is countable. Each
$\chi_\beta$ for $\beta\ge\alpha$ vanishes on the prescription
apart from a finite set disjoint from zero. The differences $x_i-x$
tend to zero in $K$ and so eventually avoid this exceptional set.
By additivity $y_i(\beta)=\chi_\beta(x)$ eventually. This gives
convergence in all coordinates. $\blacksquare$
