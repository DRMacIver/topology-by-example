---
name: R₁ spaces are R₀
kind: implication
hypotheses: [r1]
conclusion: r0
status: lean
lean: instance
---
## Statement

R₁ spaces are R₀.

## Proof

If $y$ lies in the closure of $\{x\}$ then $x$ and $y$ cannot
have disjoint neighbourhoods. They must therefore be indistinguishable,
so $x$ lies in the closure of $\{y\}$. $\blacksquare$
