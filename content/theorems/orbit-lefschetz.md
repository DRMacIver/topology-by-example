---
name: Lefschetz numbers from a free resolution of the deck group
kind: general
concerns:
  properties: [cw-complex, compact, aspherical]
status: lean
lean: TopologyByExample.OrbitLefschetz.formula
---
## Statement

Let $p:U\to X$ be a covering of a compact CW complex by a contractible
space. Let $G$ act by deck transformations, freely and transitively
on each fibre. Suppose $f:X\to X$ has a lift $L:U\to U$ satisfying
$L(gu)=\phi(g)L(u)$ for an endomorphism $\phi$ of $G$.

Take an exact augmented complex of $G$-modules
$$
\cdots\longrightarrow\mathbb Z[B_1]\longrightarrow
\mathbb Z[B_0]\longrightarrow\mathbb Z\longrightarrow0
$$
with augmentation given by summing coefficients. Each $B_i$ is a
free $G$-set with finitely many orbits, empty for $i>N$.
Let $T$ be a chain endomorphism preserving the augmentation and
satisfying $T(gc)=\phi(g)T(c)$. Write $\bar T_i$ for its map on
$\mathbb Q[G\backslash B_i]$. Then
$$
L(f)=\sum_{i=0}^N(-1)^i\operatorname{tr}(\bar T_i).
$$

## Proof

The augmented singular chains of $U$ are exact by contractibility.
The action on simplices is free by evaluation at a vertex. Every
simplex downstairs lifts, and two lifts agreeing at a vertex coincide.
Thus the orbits are the singular simplices of $X$.

Choose equivariant chain maps in both directions between the two
complexes, lifting the identity of $\mathbb Z$. In degree zero choose
images of augmentation one for representatives of the basis orbits.
In each subsequent degree fill the prescribed boundary of each image
by exactness and extend equivariantly.

Two maps lifting the identity and satisfying the same twisting rule
are chain homotopic by a homotopy satisfying that rule. Indeed
subtract the maps and, inductively, subtract the homotopy already
constructed applied to the boundary. The result on each generator
is a cycle, of augmentation zero in degree zero. Fill on orbit
representatives and extend using the twist.

Apply this first to the two composites of the comparison maps and
the respective identities. Then compare $T$ with the composite that
goes to singular chains, applies $L$ and comes back. Passing to
orbits and rational coefficients preserves these homotopies.
Thus $\bar T$ acts on homology as $f$ does, under the comparison
isomorphism.

In each degree a basis adapted to boundaries and cycles splits
the trace into traces on boundaries, on homology and on boundaries
one degree lower. The boundary terms cancel in the alternating sum.
$\blacksquare$
