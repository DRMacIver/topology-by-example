---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.not_scatteredSpace
---
## Proof

Suppose for a contradiction that $Y$ is scattered. Because $\iota_1 : X \to Y$ is a continuous injection and [spaces admitting a continuous injection into a scattered space are scattered](../../theorems/injective-continuous-scattered.md), Bernstein's connected set $X$ is scattered. Since $X$ is [metrizable](../bernstein-connected-set/metrizable.md), it is Hausdorff (since [metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md)) and hence T₁, so $X$ is totally disconnected (since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)). Because $X$ is [connected](../bernstein-connected-set/connected.md), $X$ has at most one point (since [connected totally disconnected spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)), contradicting that $X$ has [cardinality $\mathfrak{c}$](../bernstein-connected-set/cardinality-c.md). $\blacksquare$
