---
name: Irreducible closed families of finite sets
kind: general
concerns:
  properties: [quasi-sober, sober]
  operators: [finite-lower]
status: lean
lean: TopologyByExample.FiniteLower.eq_inside
---
## Statement

Let $\mathcal I$ be an [irreducible closed](../glossary/irreducible-closed-set.md)
subset of the [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$. Put $C=\{x:\{x\}\in\mathcal I\}$. Then $\mathcal I$ consists of
all nonempty finite subsets of $C$.

## Proof

*Closure under unions.* Take $A,B\in\mathcal I$. For any open
neighbourhood $W$ of $A\cup B$, continuity of the
[union map](finite-lower-coherent.md) gives open neighbourhoods $U,V$
of $A,B$ such that $D\cup E\in W$ for $D\in U$, $E\in V$.
By irreducibility, some $D\in\mathcal I$ belongs to $U\cap V$.
Then $D=D\cup D\in W$. Closedness gives $A\cup B\in\mathcal I$.

*Recovery from singletons.* Since open families are upward closed
under inclusion, $\mathcal I$ is downward closed. Every element of
a member of $\mathcal I$ therefore belongs to $C$. Conversely,
every nonempty finite subset of $C$ is a finite union of singletons
belonging to $\mathcal I$, so belongs to $\mathcal I$. $\blacksquare$
