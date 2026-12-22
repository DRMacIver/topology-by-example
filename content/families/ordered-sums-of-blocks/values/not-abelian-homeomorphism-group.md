---
property: abelian-homeomorphism-group
value: false
when: [integers-repeated-both-ways]
status: lean
lean: TopologyByExample.WordSum.not_abelianHomeomorphismGroup
---
Let $I$ be a block $\mathbb{Z}$ given by the word $Z$. Let $f$ be the shift of the blocks given by
$Z$ by one copy of $Z$, and let $g$ be the translation of $I$ by $1$. Both are homeomorphisms, by
the result on [translations](../results/translations.md). For $x\in I$ the point $f(g(x))$ is the
successor of $f(x)$, while $g(f(x))=f(x)$, because $f(x)$ lies in another block. So $f$ and $g$ do
not commute. $\blacksquare$
