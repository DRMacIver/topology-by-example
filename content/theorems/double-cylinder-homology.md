---
name: Homology equivalences in a double mapping cylinder
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWSquare.CylinderMV.homologyIso_left
---
## Statement

Let $X\xleftarrow{f}R\xrightarrow{g}Y$ be monotone maps between
partially ordered sets with their upper-set topologies. The *double
mapping cylinder* $D(f,g)$ is the disjoint union of $X,Y,R$, retaining
their internal orders and adding the comparisons
$$
x\le r\ \Longleftrightarrow\ x\le f(r),\qquad
y\le r\ \Longleftrightarrow\ y\le g(r)
$$
for $x\in X,y\in Y,r\in R$.

Fix a commutative coefficient ring. If $g$ induces an isomorphism
on singular homology in every degree, then so does the inclusion
$X\to D(f,g)$.

## Proof

The open sets $X\cup R$ and $Y\cup R$ retract to $X$ and $Y$
by sending $r$ to $f(r)$ and $g(r)$ respectively. Each retraction,
followed by inclusion, is pointwise below the identity, hence
homotopic to it. The intersection is $R$. Thus the map from the
homology of the intersection to the direct sum in the Mayer–Vietoris
sequence identifies with $(f_*,-g_*)$.

This pair is injective in every degree, so the connecting maps vanish.
In each degree, including degree zero, the homology of the cylinder
is the quotient of $H_*(X)\oplus H_*(Y)$ by the image of that pair.
Every coset has a unique representative of the form $(a,0)$ since
$g_*$ is bijective. The inclusion of $X$ gives this identification.
$\blacksquare$
