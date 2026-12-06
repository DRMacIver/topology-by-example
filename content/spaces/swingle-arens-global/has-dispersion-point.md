---
value: false
status: lean
lean: TopologyByExample.SwingleArensGlobal.not_hasDispersionPoint
---
## Proof

By the [biconnectedness argument](biconnected.md), the space is connected and each connected subset with at least two points is dense. Fix $q$. If its complement admitted a separation, adding $q$ to both sides would give two closed proper subsets covering the space and meeting only at $q$. Each is connected: a relatively clopen piece missing $q$ would be clopen in the whole space. Each contains $q$ and another point, contradicting density. The puncture is therefore a connected set with more than one point and cannot be totally disconnected. $\blacksquare$
