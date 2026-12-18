---
value: false
status: lean
lean: TopologyByExample.SequentialBridgeTree.not_torsionHomeomorphismGroup
---
Choose an injective map $\iota\colon\mathbb Z\to I$. Let $\sigma$ be the permutation of $I$
with $\sigma(\iota(n))=\iota(n+1)$ for every $n$ and $\sigma(i)=i$ for $i$ outside the
countable set $\iota(\mathbb Z)$. By the
[result on autohomeomorphisms](results/autohomeomorphisms.md) there is a homeomorphism $g$
with $g(a_i)=a_{\sigma(i)}$. By induction $g^m(a_{\iota(0)})=a_{\iota(m)}$ for $m\ge 0$, and
$\iota(m)\neq\iota(0)$ for $m\ge1$. So no positive power of $g$ is the identity. $\blacksquare$
