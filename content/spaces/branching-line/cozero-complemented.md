---
value: false
status: lean
lean: TopologyByExample.BranchingLine.not_cozero
---
Let $f(t,S)=t-\min(S\cup\{t\})$. It is zero on $b_\varnothing$
and on each other branch $b_F$ it is $\max(0,t-\min F)$. Thus
$f$ is continuous.

Suppose $g$ is continuous and real-valued and vanishes wherever
$f$ is nonzero. For any $x\in\mathbb R$, the function $g\circ b_{\{x\}}$
vanishes at all $t>x$, hence also at $x$. For $t<x$ this branch
coincides with $b_\varnothing$. By continuity from the left,
$g(b_\varnothing(x))$ is therefore zero too.

The union of the two cozero sets misses the whole
[open branch](results/branches.md) $b_\varnothing(\mathbb R)$,
so it cannot be dense. $\blacksquare$
