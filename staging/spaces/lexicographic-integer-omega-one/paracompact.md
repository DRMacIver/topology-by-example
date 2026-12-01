---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
---
## Proof

Refine an open cover by prefix cylinders. For each point $x$, choose the least ordinal $\alpha(x)$ such that $C_{\alpha(x)}(x)$ lies in some member of this cylinder cover. Two cylinders that meet are nested, with the shorter prefix giving the larger cylinder. If two chosen cylinders met and had different lengths, the smaller length would also work at the point assigned the larger length, contradicting minimality. Thus the distinct chosen cylinders form a disjoint open cover refining the original cover. This cover is locally finite: each chosen cylinder meets only itself. $\blacksquare$
