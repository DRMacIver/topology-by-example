---
value: true
status: lean
lean: TopologyByExample.LabelledCones.Space.countablePiCharacter
---
The rationals have a countable base, hence a
[countable $\pi$-base](../../theorems/second-countable-implies-countable-pi-weight.md).
The [refinement preserves countable $\pi$-weight](../../theorems/nowhere-dense-refinement-countable-pi-weight.md).
Fix a countable $\pi$-base $\mathcal B$ of $Y$.

At $(y,s)$ use the family $\{C(s,V):V\in\mathcal B\}$ of nonempty
open sets. For an open neighbourhood $U$ of $y$, the set
$U\setminus\{y\}$ is open and nonempty because $Y$ is
[Hausdorff without isolated points](anticompact.md). It contains
some $V\in\mathcal B$. Then $C(s,V)$ lies inside the corresponding
basic neighbourhood at $(y,s)$. $\blacksquare$
