---
value: false
status: lean
lean: TopologyByExample.SpokedCircle.not_semiContractible
---
Take the subspace $T$ of the [tips together with the root](results/tips.md).
Each tip $\alpha_q(1)$ is isolated in $T$, since it is the only point
of $T$ with $m_q>0$. If $o$ had a neighbourhood whose inclusion in $X$
were null-homotopic, then the inclusion $T\hookrightarrow X$ would be
[null-homotopic as well](../../theorems/null-homotopy-isolated-domain.md),
since $X$ is [path connected](path-connected.md). A path from the
resulting constant value to $o$ would then deform this inclusion into
the core, contradicting the [obstruction on $T$](results/tips.md).
$\blacksquare$
