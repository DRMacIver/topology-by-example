---
value: true
status: lean
lean: TopologyByExample.RationalProductGadgets.KSPPOsc.fpp
---
The [acyclic](../poincare-homology-sphere-minus-open-ball/acyclic.md) complex $K$ and the [rationally acyclic](../suspended-projective-plane/rationally-acyclic.md) suspension have the rational homology of a point. By the Künneth formula, projection from $Y$ to $\mathbb{CP}^2$ induces an isomorphism of rational cohomology rings. Thus $H^*(Y;\mathbb{Q}) = \mathbb{Q}[u]/(u^3)$, where $u$ has degree two. Indeed, in the projective plane the class dual to a line squares to the class dual to a point, since two distinct lines meet transversely in one point.

If a self-map of $Y$ sends $u$ to $du$ in cohomology, it sends $u^2$ to $d^2u^2$. Its Lefschetz number is $1+d+d^2>0$, so it has a fixed point by the Lefschetz fixed-point theorem for finite CW-complexes.

The [oscillating cylinder](../oscillating-cylinder/index.md) also has the fixed-point property. It is [contractible](../oscillating-cylinder/contractible.md), hence [rationally acyclic](../../theorems/contractible-implies-rationally-acyclic.md), and [rationally acyclic compact CW-complexes have the fixed-point property](../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md). The proof of the [closed-point wedge theorem](../../theorems/wedge-fixed-point-property.md) works at the chosen vertices. Given a continuous self-map $f$, choose a summand $A$ containing $f(v)$, where $v$ is the common vertex. Let $r$ be the retraction onto $A$ collapsing the other summand to $v$. A fixed point of $r\circ f|_A$ is fixed by $f$, since $r^{-1}(x)=\{x\}$ for $x\in A\setminus\{v\}$ and $r(f(v))=f(v)$. $\blacksquare$
