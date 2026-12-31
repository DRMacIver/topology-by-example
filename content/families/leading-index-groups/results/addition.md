---
name: 'Addition is jointly continuous'
order: 1
status: lean
lean: TopologyByExample.Alpha.Leading.addition
---
## Statement

For every choice of labels, addition $G\times G\to G$ is continuous.

## Proof

Given a neighbourhood $N(a+b,U)$, take $N(a,U)$ and $N(b,U)$.
For $c,d$ in these respective sets, translation gives
$c+b\in N(a+b,U)$ and $c+d\in N(c+b,U)$. The latter set is contained
in $N(a+b,U)$ by the rule for two successive steps. $\blacksquare$
