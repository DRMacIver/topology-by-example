---
value: false
status: lean
lean: TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
---
## Proof

The map $\beta : D \to B(D)$ is a closed embedding of [Bing’s Example H](../bing-example-h/index.md)
into $B(D)$. If $B(D)$ were paracompact, then $D$ would be paracompact because
[closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md).
Since $D$ is [perfectly normal](../bing-example-h/perfectly-normal.md) and hence normal, $D$ would
then be fully T₄ (by
[normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md)),
contradicting that [Bing’s Example H is not fully T₄](../bing-example-h/fully-t4.md). $\blacksquare$
