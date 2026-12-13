---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_countablyTightSpace
references:
  - {source: pi-base, locator: "S000109, P000081"}
---
Write $B=\beta\mathbb N$ and $X$ for Novák’s space. Every infinite closed subset of $B$ meets $X$. By the [universal property](../stone-cech-naturals/results/universal-property.md), a dense sequence in $B^3$ extends to a continuous map $B\to B^3$. Its image is compact and dense, so it is onto. Denote its first two coordinates by $u,v$. Each fibre of $(u,v)$ is infinite by the third coordinate, so $(u,v)[X]=B^2$.

Choose $A\subseteq B$ and $p\in\overline A$ witnessing [uncountable tightness](../../theorems/contains-beta-nat-implies-not-countable-tightness.md) in $B$. Put $D=X\cap u^{-1}(A)$. By compactness, $(u,v)[\overline D]$ contains $\overline A\times B$, with closure taken in $B$. Hence $\overline D\cap u^{-1}(p)$ is infinite and closed, so contains a point of $X$. No countable subset of $D$ has this point in its closure, by continuity of $u$. $\blacksquare$
