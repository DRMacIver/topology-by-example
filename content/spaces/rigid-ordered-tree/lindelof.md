---
value: false
status: lean
lean: TopologyByExample.Spaces.OrderedTree.notLindelof
---
Fix a rank $a$ below $\kappa$ of the empty word, and let $D$ be the set of left children of the empty word of rank $a$; it is uncountable. We show that $D$ is closed and discrete, so the space is not Lindelöf. Choose a rank $b > a$. The open interval between the children of the empty word of rank $b$ contains the empty word and no point of $D$, since children of lower rank lie outside it. For every other word $z$, the set of words extending $z$ is an open neighbourhood of $z$, and since a one-letter word extends only itself and the empty word, the only point of $D$ it can contain is $z$. So every point has a neighbourhood meeting $D$ in at most that point. $\blacksquare$
