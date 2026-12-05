---
value: false
status: lean
lean: TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
---
## Proof

The vertex map $v : X \to B(X)$ is a closed embedding of [Bing’s Example H](../bing-example-h/index.md)
into $B(X)$. If $B(X)$ were paracompact, then $X$ would be paracompact because
[closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md).
Since $X$ is [perfectly normal](../bing-example-h/perfectly-normal.md) and hence normal, $X$ would
then be fully T₄ (by
[normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md)),
contradicting that [Bing’s Example H is not fully T₄](../bing-example-h/fully-t4.md). $\blacksquare$
