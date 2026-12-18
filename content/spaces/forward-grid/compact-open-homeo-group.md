---
value: false
status: lean
lean: TopologyByExample.ForwardGrid.not_compactOpen
---
Consider the unmarked positions in the copies $(i,j)$ with $i\ge0$.
Their union is open in the original grid and stable under every
positive horizontal translation, hence open in the forward topology.
It contains $+\infty$ in copy $(0,0)$, but none of its images under
$T_{-n!}$. Thus $T_{-n!}$ fails the compact-open convergence test at
this singleton. Since $T_{n!}$ [converges to the identity](results/translations.md),
inversion is discontinuous. $\blacksquare$
