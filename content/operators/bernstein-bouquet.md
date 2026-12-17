---
name: Bernstein bouquet
arity: 1
lean: TopologyByExample.BernsteinBouquet.Space {arg1}
notation: 'B_\ast({arg1})'
phrase: the Bernstein bouquet indexed by {arg1}
---
## Definition

Let $B$ be [Bernstein's connected set](../spaces/bernstein-connected-set/index.md)
with its plane metric $d$, and fix a point $p\in B$. For a space $X$, use
its underlying set to index copies of $B$. For $i\in X$ and $b\in B$, let
$e_i(b)\colon X\to B$ have value $b$ at $i$ and $p$ elsewhere.

The **Bernstein bouquet** $B_\ast(X)$ consists of all these functions
$e_i(b)$, with the [uniform metric](../theorems/bernstein-bouquet-metrizable.md)
$$
D(f,g)=\sup_{j\in X}d(f(j),g(j)).
$$
For nonempty $X$ the branches $e_i[B]$ meet at the constant function with
value $p$, called the *tip*. The bouquet on the empty index set is empty.

## Notes

For nonempty $X$, the bouquet is
[connected](../theorems/bernstein-bouquet-connected.md) and
[locally connected](../theorems/bernstein-bouquet-locally-connected.md),
yet [every path is constant](../theorems/bernstein-bouquet-totally-path-disconnected.md).
The bouquet remains [meagre](../theorems/bernstein-bouquet-meagre.md) for
arbitrarily large index sets. With uncountably many branches it is
[nonseparable](../theorems/bernstein-bouquet-separable.md).
