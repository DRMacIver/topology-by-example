---
name: Finite powers of oscillation groups
aliases: [Peng–Wu power thresholds]
parameters: 'two integers $n,k\geq 0$'
conditions:
  - {id: positive, statement: '$n>0$', lean: '0 < n'}
  - {id: power, statement: '$k>0$', lean: '0 < k'}
  - {id: lower, statement: '$k\leq n$', lean: 'k ≤ n'}
  - {id: upper, statement: '$k>n$', lean: 'n < k'}
lean:
  binders: '(n k : ℕ)'
  space: TopologyByExample.PengWuPowers.Power n k
  module: TopologyByExample.Spaces.PengWuPowers.Values
forms:
  subject: a finite power of an oscillation group
references:
  - source: peng-wu-2018-lindelof-group
    locator: Theorems 1 and 4, pp. 216 and 218
    note: 'Existence of groups with the indicated finite-power behaviour. The construction here uses a countable family of coefficient functions.'
---
## Definition

For each $n\geq 0$ we construct an additive group $G_n\subseteq\mathbb R^{\omega_1}$.
Give $G_n$ the subspace topology and $G_n^k$ the product topology.
The parameter $n$ specifies the last Lindelöf power.

### Columns

Use the [walks on countable ordinals](../../spaces/peng-wu-group/index.md)
to define the oscillation count $o(a,b)$ for $a<b<\omega_1$.
Label the rows $a$ with $n$ frequencies $t_{a,r}$, $r<n$, and each
column $b$ with one phase $s_b$. Take these numbers at distinct indices
from the linearly independent family modulo one used in the same
construction. Put $\delta=1/(4(n+1))$ and write
$$
 f(u)=\frac{\sin(1/u)}u\quad (0<u<1),\qquad f(0)=0.
$$
With $\{v\}$ denoting fractional part, the column $w_b$ is
$$
 w_b(a)=
 \begin{cases}
 z_b+\displaystyle\sum_{r<n} f(\{t_{a,r}o(a,b)+s_b\}) & a<b,\\
 0 & a\geq b.
 \end{cases}
$$
Choose $z_b>1+n/\delta$ so that no entry below $b$ vanishes. This
excludes only countably many values.

### Blocks and coefficients

Choose rows $a_\xi>\xi$ and blocks of $n+1$ columns
$b_{\xi,0},\ldots,b_{\xi,n}$, for $\xi<\omega_1$. Each block follows
its row and precedes all later rows. Require
$$
 \max_{j\leq n} w_{b_{\eta,j}}(a_\xi)\geq 1
 \qquad(\xi\leq\eta).
$$
The [spacing argument](results/blocks.md) provides these choices.

Fix a [countable dense additive subgroup](results/coefficients.md)
$D\subseteq\mathbb R^{\omega_1}$ containing the constant one such
that evaluation at any row is injective on $D$. The elements of $G_n$
are all finite sums of the selected columns with coefficients in $D$.
Multiplication is pointwise, so a term $c\,w_b$ has value $c(a)w_b(a)$
at row $a$.

## Description

For $n>0$ the positive powers through $n$ are L-spaces. They are
[hereditarily Lindelöf](values/hereditarily-lindelof.md),
[Hausdorff](values/t2.md), [perfectly normal](values/perfectly-normal.md)
and [nonseparable](values/separable.md). Already in the next power
the blocks form an [uncountable closed discrete set](results/discrete.md).
Every higher finite power fails
[Lindelöfness](values/lindelof.md), [normality](values/normal.md)
and [metacompactness](values/metacompact.md).

The [countable chain condition](values/countable-chain-condition.md)
and [Fréchet–Urysohn property](values/frechet-urysohn.md) persist.
For instance the [square of $G_2$](../../spaces/oscillation-lindelof-power/index.md)
and the [cube of $G_2$](../../spaces/oscillation-nonnormal-power/index.md)
have the same [density](results/density.md) and
[weight](results/weight.md), despite their different covering properties.
