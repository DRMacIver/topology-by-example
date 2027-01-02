---
name: 'Every Alexandrov $T_0$ space is quasi-metrizable'
kind: implication
hypotheses: [alexandrov, t0]
conclusion: quasi-metrizable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [$T_0$](../properties/t0.md)
space is [quasi-metrizable](../properties/quasi-metrizable.md).

## Proof

Write $\le$ for the [specialisation order](../glossary/specialisation-preorder.md).
Put $d(x,y)=0$ if $x\le y$ and $d(x,y)=1$ otherwise.
Reflexivity gives $d(x,x)=0$. Since the space is $T_0$, antisymmetry
gives $x=y$ if $d(x,y)=d(y,x)=0$. If $d(x,y)+d(y,z)$ vanishes,
transitivity gives $d(x,z)=0$. Otherwise the sum is at least one, so
the triangle inequality holds in either case.

The forward balls of radii $0<r\le 1$ at $x$ all equal
$\uparrow x=\{y:x\le y\}$. This is the intersection of all open
neighbourhoods of $x$, which is open by the Alexandrov assumption.
Larger balls are the whole space. Hence $d$ is compatible. $\blacksquare$
