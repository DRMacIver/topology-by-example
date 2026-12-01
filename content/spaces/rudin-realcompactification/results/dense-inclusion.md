---
name: The original space embeds densely
status: lean
lean: TopologyByExample.RudinRealcompactification.isDenseEmbedding_inclusion
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

The coordinate-preserving inclusion $X\hookrightarrow Y$ is a dense embedding.

## Proof

Intersecting a defining box of $Y$ with $X$ gives exactly the corresponding box of $X$, so the inclusion is an embedding. To meet a nonempty box $(a,x]$ in $Y$, put $y(n)=a(n)+\omega_1$. Uncountable cofinality of $x(n)$ gives $a(n)+\omega_1\leq x(n)$. Every $y(n)$ has cofinality $\aleph_1$, so $y\in X\cap(a,x]$. $\blacksquare$
