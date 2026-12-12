---
value: false
status: lean
lean: TopologyByExample.CodedCylinderSpace.not_paracompactSpace
---
## Proof

Every neighbourhood of the empty word $e$ is dense. Given any word
$s$, choose a path $p\in S_s$. It also belongs to $S_e$. There are
[arbitrarily long words](core-compact.md) supported at $p$ with
heights below both $h(s)$ and $h(e)$. By the
[neighbourhood description](results/deep-words.md), all sufficiently
long such words lie in both prescribed neighbourhoods.

Consequently a locally finite open cover has only finitely many
nonempty members, by considering local finiteness at $e$. If the
space were paracompact, refining an arbitrary open cover would give
a finite subcover. But even $e$ has [no compact neighbourhood](weakly-locally-compact.md). $\blacksquare$
