---
name: Extending finitely many tuples by a common point
kind: general
concerns:
  properties: [t2, countable-pi-weight, baire]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.Tests.refine_extensions
---
## Statement

Suppose $P$ has [countable $\pi$-weight](../properties/countable-pi-weight.md),
$X$ is Hausdorff, and the continuous map $f\colon P\to X$ has
[closed tests](k-cover-parameter-tests.md) $W_m$ for compact bounds.
Call $A\subseteq P$ *small* if some $W_m$ accepts all finite tuples
from $A$. For an open relation $R$, one open set in each finite power
of $P$, put
$$
   R_s=\{p:(s,p)\in R\},\qquad
   E_m(R)=\{s:\text{some tuple from }R_s\text{ fails }W_m\}.
$$
Suppose that, for each $h$, the only open relation $R\subseteq W_h$
satisfying $R\subseteq\overline{E_m(R)}$ for every $m$ is the empty
one. All operations on relations are taken separately at each length.

For each $h$ define decreasing open relations by
$$
 R^h_\alpha=\operatorname{int}\left(W_h\cap
     \bigcap_{\beta<\alpha}\bigcap_m\overline{E_m(R^h_\beta)}\right).
$$
Let $Y$ be a [Baire space](../properties/baire.md). For finitely many
indices $i$ fix continuous open maps $v_i\colon Y\to P^{n_i}$ and
tests $W_{h_i}$. Given nonempty open $U\subseteq Y$ and open
$V\subseteq P$ with $f[V]$ contained in no compact set, there is a
nonempty open rectangle $U'\times V'\subseteq U\times V$ with the
following property. Whenever $(y,p)\in U'\times V'$ and $v_i(y)$
passes $W_{h_i}$, some ordinal $\alpha$ satisfies
$$
   v_i(y)\in R^{h_i}_\alpha,\qquad
   (v_i(y),p)\notin R^{h_i}_\alpha.
$$

## Proof

We first shrink $U$ so that for each $y$ we need only avoid finitely
many small sets of possible last entries. We then find an open rectangle
on which the avoidance holds simultaneously.

*Removing tuples.* Fix $h$ and suppress it from the notation. The
relations $R_\alpha$ decrease and eventually stabilise. For each
tuple ever removed, take one stage at which it is absent and bound
all these ordinals by a single ordinal. The stable relation $R$
satisfies $R\subseteq\overline{E_m(R)}$ for every $m$ by the recursion
at the next stage. It is therefore empty.

In any nonempty open subset $O$ of $P^n$ we can pass to a nonempty
open set outside $W_h$ if $O$ meets its complement. Otherwise
$O\subseteq W_h$. Take the first $\alpha$ for which some
$\overline{E_m(R_\alpha)}$ fails to contain $O$. Such a stage exists,
since otherwise $O$ survives at every stage. By minimality and
openness, $O\subseteq R_\alpha$. Remove this closure from $O$.
At every remaining tuple $s$ the set $(R_\alpha)_s$ is small,
since $W_m$ accepts all its tuples.

*Controlling the last entry.* Apply this argument to the image of
$U$ under $v_i$ and restrict $U$ to the inverse image of the
resulting open set. Repeat for all $i$, retaining a nonempty open
set $U_0$. Where the test already fails there is no restriction.
In every other case we have fixed a stage $\alpha$ for this index,
and the pairs $(y,p)$ with $(v_i(y),p)\in R^{h_i}_\alpha$ form
an open set whose fibres over $U_0$ are small. Let $D$ be the union
of these finitely many open sets.

*Avoiding the fibres.* For small $A$ the image of
$\operatorname{int}\overline A$ lies in a compact set. Indeed, by
closedness the test accepting all tuples from $A$ accepts all tuples
from $\overline A$. Tuples from its interior thus lie in the interior
of the test, giving the bound. For finitely many small sets remove
from $V$ the preimage of the union of these compact bounds. What
remains is nonempty and open, and the closures of the small sets are
nowhere dense there. Thus some nonempty open part of $V$ avoids all
the given sets.

For each member $B$ of a countable $\pi$-base of $P$, let $G_B$ be the
open projection on $Y$ of $D\cap(Y\times B)$. Choose $y\in U_0$
outside all the boundaries of the $G_B$, using the Baire property.
The preceding paragraph gives a $\pi$-base member $B\subseteq V$
missing the fibre $D_y$. Hence $y\notin G_B$, so also
$y\notin\overline{G_B}$. The rectangle
$(U_0\setminus\overline{G_B})\times B$ has the required property.
$\blacksquare$
