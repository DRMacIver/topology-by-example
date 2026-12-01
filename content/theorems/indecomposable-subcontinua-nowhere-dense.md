---
name: Proper subcontinua of indecomposable continua are nowhere dense
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.isNowhereDense
references:
- source: nadler-continuum-theory
  locator: 6.3, p. 88; 6.18–6.19, pp. 96–97
---
## Statement

A *continuum* is a nonempty compact connected Hausdorff space. A continuum
is *indecomposable* if it cannot be expressed as the union of two proper
subcontinua. Every proper subcontinuum of an indecomposable continuum is
nowhere dense.

## Proof

First observe that if two closed sets $M,N$ cover a connected space and
$M\cap N$ is connected, then $M$ is connected. A separation of $M$ into
disjoint closed sets $A,B$ places $M\cap N$ entirely in one of them, say
$A$. Then $B$ and $N\cup A$ form a closed separation of the whole space,
forcing $B$ to be empty. Exchanging the roles of $M$ and $N$ gives the
same conclusion for $N$.

Let $C$ be a proper subcontinuum of an indecomposable continuum $X$.
Its complement is connected. Indeed, if disjoint relatively open sets
separated $X\setminus C$, represent them by open sets $U,V$ of $X$.
The closed sets $C\cup(X\setminus U)$ and $C\cup(X\setminus V)$ cover
$X$ and intersect in $C$. By the observation they are connected; if both
parts of the separation are nonempty, both closed sets are proper,
contradicting indecomposability.

The sets $C$ and $\overline{X\setminus C}$ are compact and connected
and cover $X$. Since $C$ is proper, indecomposability gives
$\overline{X\setminus C}=X$. Thus $C$ has empty interior. It is closed,
so it is nowhere dense. $\blacksquare$
