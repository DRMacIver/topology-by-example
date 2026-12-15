---
name: 'Proximal $T_0$ spaces are strongly KC'
kind: implication
hypotheses: [proximal, t0]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SatA.proximal_t0_stronglyKC
---
## Statement

Every proximal $T_0$ space is strongly KC.

## Proof

A proximal space is completely regular and a $W$-space. A completely regular $T_0$ space is Hausdorff,
and a $W$-space is Fréchet–Urysohn, hence sequential. A Hausdorff sequential space is strongly KC.
$\blacksquare$
