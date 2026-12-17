---
property: sequential
value: true
status: lean
when: [ordinary]
lean: TopologyByExample.MarkedFanWedge.Fans.sequential
lean_proof: "by subst c; exact TopologyByExample.MarkedFanWedge.Fans.sequential"
---
A sequentially closed set has closed trace in each copy. If it
misses $p$ it contains only finitely many marks, since every
subsequence of the marks converges to $p$. Thus its complement
is open. $\blacksquare$
