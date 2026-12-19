---
name: Two-valued functions on a free ultrafilter obstruct the Reznichenko property
kind: general
concerns:
  properties: [reznichenko, t1, subsingleton]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.ReznichenkoUltrafilter.not_reznichenko
---
## Statement

Let $X$ be [a free ultrafilter in Cantor space](../spaces/free-ultrafilter-in-cantor-space/index.md),
and let $Y$ be a [$T_1$ space](../properties/t1.md) with at least two points.
Then $C_p(X,Y)$ fails the [Reznichenko property](../properties/reznichenko.md).

## Proof

Choose distinct $a,b\in Y$. Regard each point $x$ of $X$ as a subset
of $\mathbb N$, and let $f_i(x)$ be $a$ if $i\in x$ and $b$ otherwise.
These functions are continuous by the clopen coordinate tests.
The point $\mathbb N\setminus\{i\}$ distinguishes $f_i$ from all
the other $f_j$ and from the constant $a$.

The constant $a$ belongs to the pointwise closure of $\{f_i:i\in\mathbb N\}$.
Indeed, finitely many members of the ultrafilter have a common index
$i$, so $f_i$ agrees with the constant on all of them.

For any sequence of pairwise disjoint finite sets of these functions,
let $D$ be the set of indices of functions used in even blocks.
If $D$ belongs to the ultrafilter, take $x=D$ and consider the odd
blocks. Otherwise take $x=\mathbb N\setminus D$ and consider the even
blocks. On every block of the chosen parity, all functions take
value $b$ at $x$. Thus the neighbourhood $\{g:g(x)\ne b\}$ of the
constant $a$ misses infinitely many blocks. $\blacksquare$
