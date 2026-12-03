---
value: false
status: lean
lean: TopologyByExample.Gao.isMeagre_univ
lean_proof: "fun h ↦ h TopologyByExample.Gao.isMeagre_univ"
references:
  - {source: gao-2024, locator: Remark 2}
---
The closed sets $K_n$ ($n \in \mathbb{Z}$) cover $X$. As shown in the proof of [hyperconnectedness](hyperconnected.md), every nonempty open subset of $X$ contains words of arbitrarily large length, so no $K_n$ contains a nonempty open set; thus each $K_n$ is closed with empty interior, hence nowhere dense. Therefore $X$ is a countable union of nowhere dense sets, so it is not of second category. $\blacksquare$
