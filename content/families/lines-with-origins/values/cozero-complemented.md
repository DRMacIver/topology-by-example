---
property: cozero-complemented
value: true
when:
- nonempty
status: lean
lean: TopologyByExample.CozeroMore.lines
---
Choose one origin. The line $Y$ through this origin is dense, and sending every origin to the chosen one gives a continuous retraction onto $Y$.
Let $U$ be a cozero set and take the exterior $E=Y\setminus\overline{U\cap Y}$ in $Y$.
Since $Y$ is metrizable, $E$ is a cozero set. Its inverse image $V$ under
the retraction is cozero. The open set $U\cap V$ misses $Y$, so is empty.
The union $U\cup V$ is dense since it contains a dense subset of $Y$. $\blacksquare$
