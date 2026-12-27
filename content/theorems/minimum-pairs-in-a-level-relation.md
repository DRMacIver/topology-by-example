---
name: Pairs of minimum points lie in the diagonal component of a level relation
kind: general
concerns:
  properties: [compact, connected, t2]
status: lean
lean: TopologyByExample.ProductWinding.minimum_pair
---
## Statement

Let $X$ be compact, connected and Hausdorff. For a continuous
$u:X\to\mathbb R$, let $M\subseteq X^2$ be a closed set containing
every pair $(x,y)$ with $u(x)=u(y)$. If $a,b\in X$ both minimise
$u$, then $(a,b)$ and $(a,a)$ lie in the same component of $M$.

## Proof

If the conclusion failed, a [clopen subset](compact-t2-component-quasi-component.md)
of $M$ would contain $(a,a)$ but miss $(a,b)$. It would contain
the entire diagonal by connectedness. This set and its complement
in $M$ are closed in the [normal](compact-t2-implies-normal.md)
space $X^2$. By [Urysohn's lemma](urysohns-lemma.md) choose a
continuous $g:X^2\to[-1,1]$ equal to $1$ on the chosen set and
$-1$ on its complement in $M$.

The function
$$
f(x,y)=u(x)-u(y)+i g(x,y)
$$
never vanishes, since a zero of the real part puts $(x,y)$ in $M$.
On $\{a\}\times X$ the real part is nonpositive, so this section
misses the nonnegative real axis. On $X\times\{b\}$ the real part
is nonnegative, so this section misses the nonpositive real axis.
Adjoin the diagonal to the latter section. The union is connected
since the sets meet at $(b,b)$, and it still maps off the
nonpositive real axis since $f=i$ on the diagonal. But it contains
$(a,b)$ and $(a,a)$, where the values of $f$ are $-i$ and $i$.
This contradicts the [logarithm branch obstruction](product-winding-branches.md).
$\blacksquare$
