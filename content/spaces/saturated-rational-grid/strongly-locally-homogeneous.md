---
value: true
status: lean
lean: instance
---
Fix $x,y\in S\cap V$ for a basic open set $V$. We construct
homeomorphisms converging pointwise to a homeomorphism of the plane
carrying $x$ to $y$, preserving $S$ and fixing everything outside $V$.

Start with $e$ the identity and $B=V$. At each step $e\in H$ and
$B\subseteq V$ is a basic neighbourhood of both $e(x)$ and $y$.
Choose a small basic neighbourhood $A$ of $x$ in $e^{-1}[B]$.
The [choice of motions](index.md) gives $g\in H$ fixing the complement
of $B$ and carrying $y$ into $e[A]$, since this open set contains a
basic set meeting $B$. Put $u=g^{-1}\circ e$. Take a small basic
neighbourhood $D$ of $y$ inside $u[A]\subseteq B$. Similarly choose
$k\in H$ fixing the complement of $A$ and sending $x$ into $u^{-1}[D]$.
Replace $e$ by $u\circ k$ and $B$ by $D$.

The new inverse image of $D$ lies in $A$. The new map agrees with
the old one outside $e^{-1}[B]$, and the inverses agree outside $B$.
Take the diameters of $A$ and $D$ tending to zero. Thus the successive
source and target neighbourhoods decrease to $x$ and $y$ respectively.
The maps stabilise locally off $x$, and the inverses stabilise locally
off $y$. At each stage all subsequent maps take the source neighbourhood
onto the target neighbourhood. Hence the two limits, with $x\mapsto y$
and $y\mapsto x$, are continuous at the exceptional points as well.
The stable values are inverse to each other, since points outside a
source neighbourhood map outside the matching target neighbourhood.
Both limits preserve $S$ by stabilisation and the choice of $x,y\in S$.
Restricting to $S$ gives the required local motion. $\blacksquare$
