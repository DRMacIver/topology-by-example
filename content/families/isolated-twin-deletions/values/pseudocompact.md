---
property: pseudocompact
value: false
status: lean
lean: TopologyByExample.IsolatedTwins.Data.not_pseudocompact
lean_proof: 'TopologyByExample.IsolatedTwins.Data.not_pseudocompact D'
---
Fix a code $a\in C$ and take the traces of the two ambient patches
at $a$. Their union is countable and [clopen](../results/cuts.md).
On this union set $f=0$. Elsewhere let $f(x)$ be the first
position where $p(x)$ differs from $a$. This depends locally on
finitely many digits, so $f$ is continuous. Each cylinder about
$a$ contains uncountably many codes. Taking lower points outside
the two patches therefore gives arbitrarily large values. $\blacksquare$
