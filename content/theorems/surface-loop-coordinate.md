---
name: A smooth plane coordinate along a level circle
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Atlas.Level.loop_coordinate
---
## Statement

Let $\varphi$ be a plane homeomorphism and let $W=\varphi(S^1)$.
Suppose an open neighbourhood of $W$ has an atlas of plane
charts with $C^2$ changes of coordinates. Suppose also that for
some $f\colon\mathbb C\to\mathbb R$ each point of $W$ has a
compatible chart in the atlas domain in which $f-1$ is the
vertical coordinate and $W$ is the horizontal axis.

There is a map $F\colon\mathbb C\to\mathbb C$ taking $W$
bijectively onto $S^1$ which is a $C^2$ local diffeomorphism
at each point of $W$ in this atlas.

## Proof

The direction of $\varphi^{-1}(x)$ gives a circle coordinate $Q$
on $W$. This defines $Q$ everywhere except at $\varphi(0)$,
where we choose a value arbitrarily. It is continuous at every
point of $W$ and restricts there to $\varphi^{-1}$.

Apply [angular smoothing](surface-smooth-angle.md) to obtain $R$
and put $F=fR$. On $W$ we have $f=1$, so $F$ still maps $W$
bijectively onto $S^1$. $\blacksquare$
