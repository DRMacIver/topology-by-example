---
name: A space that is pseudometrizable is perfectly normal
kind: implication
hypotheses:
- pseudometrizable
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.f11_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is perfectly normal](../properties/perfectly-normal.md).

## Proof

Fix a pseudometric $d$ inducing the topology. For a nonempty closed
set $F$ put
$$
f(x)=\min\{1,\inf_{y\in F}d(x,y)\}.
$$
The triangle inequality gives $|f(x)-f(z)|\le d(x,z)$, so $f$ is
continuous. It vanishes on $F$ and is positive at each point outside
$F$, since that point has a ball of positive radius missing $F$.
For $F=\emptyset$ take $f$ constantly equal to $1$. Thus every closed
set is the zero set of a continuous function into $[0,1]$, which gives
[perfect normality](../properties/perfectly-normal.md). $\blacksquare$
