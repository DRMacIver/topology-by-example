---
name: Covering non-dense sets by finitely many branches with their labels
order: 2
when: [nondense]
status: lean
lean: TopologyByExample.VanDouwen.finite_cover_of_not_dense
references:
  - source: xu-xu-ji-qiu-2026-kernel-retracts
    locator: 'Proposition 3.3, p. 4'
    note: 'The finite covering argument for proper closed sets.'
---
## Statement

If $S$ is not dense in $X$, there is a finite $\mathcal F\subseteq\mathcal A$
such that $S\subseteq\bigcup_{A\in\mathcal F}P_A$.

## Proof

Choose a point outside the closure of $S$. A finite intersection
of subbasic open sets contains this point and misses $S$.
The complementary subbasic closed sets therefore cover $S$.
Each is contained in the corresponding $P_A$. $\blacksquare$
