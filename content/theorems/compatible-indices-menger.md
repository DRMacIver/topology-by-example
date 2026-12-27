---
name: Compatible indices on normal paracompact Menger spaces
kind: general
concerns:
  properties: [menger, normal, paracompact]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_menger
---
## Statement

A normal paracompact [Menger space](../properties/menger.md)
[admits compatible indices](weak-dimension-compatible-indices.md).

## Proof

Suppose the space is nonempty, and let $(E_{ij})_j$ be the increasing
open covers. Start with $s_0=0$. At step $n$ choose $k_n$ and put
$$
s_{n+1}=\max\{s_n+1,k_n\}.
$$
Use [adaptive selection](adaptive-open-cover-selection.md) on the
sum of countably many copies of $X$. This sum is Menger, since one
can split any sequence of covers into infinite subsequences and use
one for each copy. At state $s$ take as the $j$th open set the union
of the copies of $E_{sj}$ in summands numbered $0$ through $j$.
These sets form an increasing cover. A selection covering the sum
puts each $x$ in $E_{s_n,k_n}$ at arbitrarily late stages, since
finitely many choices reach only finitely many copies of $x$.

Set $V_{s_n}=E_{s_n,k_n}$ and put $V_i=\varnothing$ at the unused
indices. Every point lies in $V_i$ arbitrarily late. Since
$s_m\ge k_n$ for $m>n$, we have $V_{s_n}\subseteq E_{s_n,s_m}$.
Apply the [open set test](compatible-indices-closed-sets.md).
For the empty space the conclusion is immediate. $\blacksquare$
