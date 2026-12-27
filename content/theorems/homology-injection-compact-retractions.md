---
name: Compact subsets suffice to test a left inverse on homology
kind: general
concerns:
  properties: [compact, trivial-first-homology, acyclic]
status: lean
lean: TopologyByExample.injective_singularHomologyMap_of_compact
---
## Statement

Let $i:Y\to X$ be continuous. Suppose that for each compact $K\subseteq Y$
there is a continuous $g:X\to Y$ with $g(i(y))=y$ for $y\in K$.
Then $i_*:H_n(Y;R)\to H_n(X;R)$ is injective for every $n\ge 0$
and every commutative ring $R$.

## Proof

A singular cycle is a finite sum. The images of its simplices lie in
a compact set $K$, so its homology class $\alpha$ comes from a class
on $K$. Choose $g$ for this $K$. The composite $g\circ i$ agrees with
the identity on $K$, and hence $g_*i_*(\alpha)=\alpha$. In particular
$i_*(\alpha)=0$ implies $\alpha=0$. $\blacksquare$
