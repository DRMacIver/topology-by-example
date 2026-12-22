---
value: true
status: lean
lean: TopologyByExample.DescendingTree.semiregular
---
## Proof

We show that the least neighbourhood $U=\{y:x\le y\}$ of each point $x$ is regular open. Let $y$ belong to the interior of the closure of $U$. Every isolated point $z\ge y$ is then in the closure of $U$, and hence in $U$. So $x\le z$ for every isolated point $z\ge y$. We have to show that $x\le y$. This is clear if $y$ is isolated.

Let $y=v_s$ with $s$ nonempty. Then $x\le p_s$ and $x\le e_s$. As $p_s\ne e_s$ are maximal, $x$ is a vertex, and $v_s$ is the only vertex below $p_s$. So $x=y$.

Let $y=v_\varnothing$. Then $x\le e_{\{0\}}$ and $x\le e_{\{1\}}$, so $x$ is a vertex again. The vertices below these two points are $v_{\{0\}},v_\varnothing$ and $v_{\{1\}},v_\varnothing$. So $x=v_\varnothing=y$. $\blacksquare$
