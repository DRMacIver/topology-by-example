---
name: The square is not pseudocompact
status: lean
lean: TopologyByExample.NovakSpace.not_pseudocompactSpace_square
references:
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
---
## Statement

The square $X\times X$ is not pseudocompact.

## Proof

The graph of the involution $f$ is closed in
$\beta\mathbb N\times\beta\mathbb N$. Its intersection with $X\times X$ is
$$D_f=\{(\hat n,f(\hat n)):n\in\mathbb N\},$$
since $P\cap f(P)=\varnothing$ excludes every nonprincipal point of the graph.
Each principal ultrafilter is isolated, so every point of $D_f$ is isolated in
$X\times X$. The set $D_f$ is infinite and closed. A space with
[an infinite closed set of isolated points is not pseudocompact](../../../theorems/closed-discrete-isolated-not-pseudocompact.md).
$\blacksquare$
