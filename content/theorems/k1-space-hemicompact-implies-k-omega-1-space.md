---
name: 'Hemicompact $k_1$-spaces are $k_{\omega,1}$-spaces'
kind: implication
hypotheses: [k1-space, hemicompact]
conclusion: k-omega-1-space
status: lean
lean: TopologyByExample.CompactTests.one_hemi_omega
---
## Statement

Hemicompact $k_1$-spaces are $k_{\omega,1}$-spaces.

## Proof

Replace the cofinal compact sets $K_n$ by their increasing finite
unions $K_0\cup\cdots\cup K_n$. If a set has closed trace on these
unions, it has closed trace on every compact subset, since each lies in
one of the unions. The $k_1$ property now gives closedness. $\blacksquare$
