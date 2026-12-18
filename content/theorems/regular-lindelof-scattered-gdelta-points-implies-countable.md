---
name: 'Counting a scattered Lindelöf space with Gδ points'
kind: implication
hypotheses: [regular, lindelof, scattered, gdelta-points]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_scattered_gdelta
cross_ids:
  pi-base: [T000508]
---
## Statement

Every regular scattered Lindelöf space with $G_\delta$ points is countable.

## Proof

Let $S$ consist of the points having no countable neighbourhood.
If $S$ is nonempty, isolate some $x$ in $S$ and use regularity to
choose a closed neighbourhood $K$ meeting $S$ only at $x$.

Since $\{x\}$ is a $G_\delta$, the set $K\setminus\{x\}$ is a countable
union of closed sets. Each is Lindelöf and covered by countable open
sets, hence countable. This makes $K$ countable, contradicting $x\in S$.

Thus all points have countable neighbourhoods, and a final application
of the Lindelöf property gives the result.
$\blacksquare$
