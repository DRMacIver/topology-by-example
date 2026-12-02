---
name: A countable closed discrete cover
status: lean
lean: TopologyByExample.BingExampleH.closed_discrete_cover
---
## Statement

The distinguished set $M$ and the sets
$$L_n=\{x\notin M:x(\varnothing)\le n\},\qquad n\in\mathbb N,$$
form a countable cover by closed discrete subspaces.

## Proof

The complement of $M$ consists of isolated points, so $M$ is closed.
A spike at $x_p$ meets $M$ only in its centre, making $M$ discrete.
Every $L_n$ consists of isolated points; it is closed because sufficiently
high spikes avoid it. Every point outside $M$ lies in the level indexed
by its value at the empty coordinate. $\blacksquare$
