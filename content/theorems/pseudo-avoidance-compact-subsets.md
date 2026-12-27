---
name: Compact subsets after a pseudo-deformation
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.UnstablePoint.PseudoAvoids.subcontinuum
---
## Statement

Let $X$ be nonempty, compact and connected. If there is a
[pseudo-deformation off $S$](pseudo-unstable-point-criterion.md),
every compact subset of $X\setminus S$ is contained in a nonempty
compact connected subset of $X\setminus S$.

## Proof

Let $H:X\times T\to X$ give the pseudo-deformation, with initial
parameter $a$. Choose $b\ne a$ in $T$. For compact
$K\subseteq X\setminus S$ take
$$
L=H(X\times\{b\})\ \cup\ H(K\times T).
$$
This set is compact and contains $K$, since $H(x,a)=x$. It misses
$S$, including on $K\times\{a\}$. The first image is nonempty and
connected. Each connected set $H(\{x\}\times T)$ with $x\in K$
meets it at $H(x,b)$, so $L$ is connected. $\blacksquare$
