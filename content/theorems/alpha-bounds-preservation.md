---
name: 'Closure under countable sections survives ccc forcing'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Robust.extension
---
## Statement

Let $M$ be a countable transitive model of ZFC, let $P$ be a
[forcing poset with the countable chain condition](../glossary/forcing.md)
in $M$, and let $G$ be $P$-generic over $M$. Put $\kappa=\omega_2^M$.
Suppose an array $(e_i(j))_{i<\kappa,\ j<\omega}$ has the
[closure property in $M$](alpha-bounds-closure.md).

Then it has the closure property in $M[G]$.

## Proof

Cardinal preservation gives $\omega_2^{M[G]}=\kappa$.
The two models have the same finite subsets of $\kappa$, since
any finite list of ground elements can be formed in $M$ by
pairing and union. Thus $X=\omega\times[\kappa]^{<\omega}$
is the same set in both models.

Take a relation $R$ as in the closure property in $M[G]$.
By the [covering theorem for sections](alpha-bounds-sections.md)
with ground sets $X$ and $\kappa$, there is a ground relation
$S$ containing $R$ with countable sections in $M$.
Apply the closure property in $M$ to $S$ and write $L_i$ for
the resulting list range. It belongs to $M[G]$, still contains
$\omega$ and still omits $i$.

Every finite $A\subseteq L_i$ in the extension belongs to $M$.
Hence for all such $A$ and all $n<\omega$ we have
$$
 R(n,A)\subseteq S(n,A)\subseteq L_i.
$$
This is the required closure in $M[G]$. $\blacksquare$
