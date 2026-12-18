---
value: false
status: lean
lean: TopologyByExample.MixedLimits.not_hspace
---
Suppose a multiplication $\mu$ has homotopy unit $e$.
Choose distinct limits $y,z$ of the kind
[forcing constant self-maps at $e$](results/forced-images.md).
The unit homotopies give paths from $\mu(e,y)$ to $y$ and from
$\mu(z,e)$ to $z$. These [paths are constant](results/limit-paths.md).
Consequently $x\mapsto\mu(x,y)$ is constantly $y$, and
$x\mapsto\mu(z,x)$ is constantly $z$. The two values of $\mu(z,y)$
contradict $y\ne z$. $\blacksquare$
