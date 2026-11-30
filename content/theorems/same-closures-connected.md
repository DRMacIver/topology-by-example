---
name: A topology in which open sets have the same closures as in a connected topology is connected
kind: general
status: lean
lean: TopologyByExample.preconnectedSpace_of_closure_eq
concerns:
  properties: [connected]
references:
  - {source: steen-seebach-2e, locator: "Examples 66–69, items 3 and 4, pp. 88–89", note: "the argument, for the indiscrete and pointed extensions of the real line"}
---
## Statement

Let $\tau$ and $\tau'$ be topologies on a set $X$ such that $(X, \tau)$ is
[connected](../properties/connected.md) and every $\tau'$-open set $U$ has the same closure in
$\tau'$ as in $\tau$. Then $(X, \tau')$ is connected.

## Proof

Let $A$ be open and closed in $\tau'$. Since $A$ is $\tau'$-open, its $\tau$-closure equals its
$\tau'$-closure, which is $A$ because $A$ is $\tau'$-closed. So $A$ is $\tau$-closed. The
complement $X \setminus A$ is also open and closed in $\tau'$, so by the same argument it is
$\tau$-closed, and $A$ is $\tau$-open. Since $(X, \tau)$ is connected, $A = \emptyset$ or
$A = X$. So the only sets open and closed in $\tau'$ are $\emptyset$ and $X$, and $(X, \tau')$ is
connected. $\blacksquare$

The theorem is used when $\tau'$ is finer than $\tau$, so that $\tau'$-closures are a priori
smaller, and the hypothesis says that for open sets they are not.
