---
name: Private sequence extension
arity: 1
lean: TopologyByExample.FiniteLeafExtension {arg1}
notation: 'L({arg1})'
phrase: the private sequence extension of {arg1}
---
## Definition

The **private sequence extension** $L(X)$ adjoins a row of isolated
points $d(x,n)$, $n\in\mathbb N$, to each $x\in X$. Write $\pi$ for the
map fixing $X$ and sending $d(x,n)$ to $x$. Put $E(A)=\pi^{-1}(A)$.

At an original point $x$ take as basic neighbourhoods
$$
B(U,F)=E(U)\setminus F,
$$
where $U$ is an open neighbourhood of $x$ in $X$ and $F$ is a finite
set of added points. The bound on the number of deletions applies
across all rows together. Intersecting two such sets intersects their
open sets and takes the union of their finite exceptions.

The original copy of $X$ is closed since its complement consists of
isolated points. The traces of the basic neighbourhoods give its
original topology, and $\pi$ is continuous. Every added singleton
is clopen, since it can be deleted from $E(X)$.

## Notes

For each $x$, the sequence $(d(x,n))_n$ converges to $x$. These
sequences show that the basic neighbourhoods are [regular open](../theorems/finite-leaf-extension-basis.md)
even when $X$ itself is not semiregular.
