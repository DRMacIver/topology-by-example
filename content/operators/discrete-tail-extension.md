---
name: Discrete tail extension
arity: 1
lean: TopologyByExample.DiscreteTailExtension {arg1}
notation: 'D_\omega({arg1})'
phrase: the discrete tail extension of {arg1}
---
## Definition

The **discrete tail extension** $D_\omega(X)$ consists of a copy of $X$
and isolated points $d(x,n)$, one for every $x\in X$ and $n\in\mathbb N$.
Call the points of the copy of $X$ the *roots*, and the added points
the *leaves*. The map $p$ fixes each root and sends $d(x,n)$ to $x$.
Write
$$
T_n=X\cup\{d(x,k):x\in X,\ k\ge n\}.
$$
A neighbourhood base at a root $x$ consists of the sets
$$
B(U,n)=p^{-1}(U)\cap T_n
$$
for open neighbourhoods $U$ of $x$ in $X$ and $n\in\mathbb N$.
Intersecting two such sets intersects their open sets and takes
the larger of their two indices.

The roots form a closed copy of $X$, since the complement is open
and the basic neighbourhoods have traces $U$. The projection $p$
is continuous because $p^{-1}(U)=B(U,0)$ for open $U$. Each $T_n$
is clopen, and every subset of a fixed row $\{d(x,n):x\in X\}$ is
clopen. Indeed it is open by isolation and its complement contains
$T_{n+1}$ around every root.

## Notes

At a root $x$, the sequence $d(x,n)$ converges to $x$. The rows give
a [σ-locally finite π-base](../theorems/discrete-tail-extension-sigma-locally-finite-pi-base.md).
The extension preserves and reflects
[normality](../theorems/discrete-tail-extension-normal.md) and
[countable paracompactness](../theorems/discrete-tail-extension-countably-paracompact.md).
