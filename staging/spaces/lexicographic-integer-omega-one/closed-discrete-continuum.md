---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
---
## Proof

Choose distinct coordinates $\alpha_n$ for $n\in\mathbb N$, and choose a countable ordinal $\beta$ greater than all of them. Let $D$ consist of functions that vanish at every coordinate at least $\beta$. It is closed: a function outside $D$ has a nonzero coordinate $\gamma\ge\beta$, and its cylinder of length $\gamma+1$ misses $D$. It is discrete because $C_\beta(x)\cap D=\{x\}$ for each $x\in D$. Arbitrary integer sequences can be placed at the coordinates $\alpha_n$, with all other coordinates zero, giving an injection $\mathbb Z^{\mathbb N}\to D$. Thus $|D|\ge\aleph_0^{\aleph_0}=\mathfrak c$. $\blacksquare$
