---
name: 'Quotients with singleton fibres off a closed set of covering dimension zero'
kind: general
concerns:
  properties: [finite-dimensional, dim-at-most-one, ultranormal]
status: lean
lean: TopologyByExample.OstaszewskiFan.quotient_dimension
---
## Statement

Let $q\colon X\to Y$ be a quotient map. Suppose $D$ is a closed
subspace of $Y$ with covering dimension at most zero, meaning that every
finite open cover of $D$ has a disjoint open shrinking. Suppose every
fibre over $Y\setminus D$ is a singleton.

If $X$ has [covering dimension](../properties/finite-dimensional.md)
at most $n$, then so does $Y$.

## Proof

Let $(U_i)$ be a finite open cover of $Y$. Shrink the traces on $D$
to a disjoint open cover $(V_i)$ of $D$. Choose open sets $O_i$ of $Y$
with $V_i=D\cap O_i$, and put
$$
W_i=U_i\cap\bigl(O_i\cup(Y\setminus D)\bigr).
$$
Thus $(W_i)$ still covers $Y$, and each point of $D$ belongs to
exactly one $W_i$.

Shrink $(q^{-1}W_i)$ to an open cover $(G_i)$ of $X$ of order at most
$n+1$. Each $G_i$ is a union of fibres. Indeed, over any point of $D$
only one member of the original cover was available, so the entire
fibre must still be in that member after shrinking. Elsewhere the
fibres are singletons.

Hence $q^{-1}q[G_i]=G_i$, making $q[G_i]$ open by the quotient
property. These images cover $Y$, shrink the given cover, and have the
same order as $(G_i)$. $\blacksquare$
