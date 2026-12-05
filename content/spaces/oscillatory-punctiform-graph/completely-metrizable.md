---
value: true
status: lean
lean: instance
---
Let $C$ be the closure of $G$ in $\mathbb R^2$. At an irrational number $x$,
[continuity of $g$](results/continuity-points.md) implies that $(x,g(x))$ is the only
point of $C$ with first coordinate $x$. Hence
$$
G=C\cap\bigcap_{n\in\mathbb N}
\left(\{(x,y):x\ne q_n\}\cup\{(x,y):y=g(q_n)\}\right).
$$
Each set inside the intersection is the union of an open set and a closed set
in the plane, and is therefore a $G_\delta$ set. The closed set $C$ is also a
$G_\delta$ set. Thus $G$ is a $G_\delta$ subset of the complete metric space
$\mathbb R^2$, and is [completely metrizable](../../theorems/g-delta-completely-metrizable.md).
$\blacksquare$
