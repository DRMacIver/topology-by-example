---
name: Semilocally contractible spaces are semilocally simply connected
kind: implication
hypotheses: [semilocally-contractible]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_of_semiContractible
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
space is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

At $x\in X$ take a neighbourhood $U$ and a homotopy $H$ from the inclusion
of $U$ in $X$ to a constant map with value $y$. Let $a$ be the path
$t\mapsto H(t,x)$ from $x$ to $y$. Given a loop $p$ in $U$ based at $x$,
consider the square $(s,t)\mapsto H(t,p(s))$.

The two routes along the edges of the square from $(0,0)$ to $(1,1)$ are
homotopic fixing their endpoints by straight-line interpolation. Their
images are $p$ followed by $a$, and $a$ followed by the constant path at $y$.
Appending the reverse of $a$ to both paths and contracting the retraced
segment shows that $p$ contracts in $X$ with basepoint fixed. $\blacksquare$
