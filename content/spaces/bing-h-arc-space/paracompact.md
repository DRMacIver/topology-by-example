---
value: false
status: lean
lean: TopologyByExample.BingHArcSpace.not_paracompactSpace
---
## Proof

The vertex map $v : X \to A(X)$ is a closed embedding of [Bing’s Example H](../bing-example-h/index.md)
into $A(X)$. If $A(X)$ were paracompact, then $X$ would be paracompact because
[closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md).
Since $X$ is [perfectly normal](../bing-example-h/perfectly-normal.md) and hence normal,
paracompactness of $X$ would imply that $X$ is fully T₄ (by
[normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md)),
contradicting that [Bing’s Example H is not fully T₄](../bing-example-h/fully-t4.md). $\blacksquare$
