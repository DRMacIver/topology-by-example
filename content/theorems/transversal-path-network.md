---
name: 'A countable $k$-network from the finite-support paths'
kind: general
concerns:
  properties: [countable-k-network, countable, t2, almost-discrete]
  spaces: [finite-support-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.first_network
---
## Statement

The [grid tested at finite-support paths](../spaces/finite-support-grid/index.md)
has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

The set $R$ of binary sequences of finite support is countable.
Use the [cone notation](transversal-path-tests.md) and put
$E_{z,n}=D\setminus C(z,n)$ for $z\in R$. A set converging to $o$
is contained in some $E_{z,n}$ for each $z$. Conversely, if
$A\setminus E_{z,n}$ is finite, increasing $n$ beyond the lengths
of its finitely many words makes the remainder empty. Thus these sets
give [countably many tests for convergence](transversal-countable-tests.md).
The grid is [countable](../spaces/finite-support-grid/countably-infinite.md)
and [Hausdorff](../spaces/finite-support-grid/t2.md), and points other
than $o$ are isolated, so that theorem applies. $\blacksquare$
