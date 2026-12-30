---
name: 'The image of the moved points is small'
order: 7
status: lean
lean: TopologyByExample.SequenceApex.small
---
## Statement

Every continuous $f\colon X\to X$ satisfies
$$
|f[\{x:f(x)\ne x\}]|<\mathfrak c.
$$

## Proof

Choose a [dense sequence](../separable.md) $(a_n)$ in $X$ and use
the code $d=((a_n,f(a_n)))$, viewing the points in $Z$.
This code [predicts](../index.md) $f(x)$ at each graph point $x$.
Indeed for an ambient neighbourhood $V$ of $f(x)$, continuity gives
a refined neighbourhood of $x$ mapping into $V$. Its ambient open
part contains the two required tails.

There is at most one prediction at a given entry. For two different
values choose disjoint neighbourhoods. The corresponding ambient
open sets both contain tails of the same sequence, so have nonempty
open intersection. This would contain some $a_n$ by density in $Z$,
forcing $f(a_n)$ into both disjoint neighbourhoods.

Thus the [prediction bound](predictions.md) applies.
Let $E$ consist of the apex and the graph points with labels in
the resulting small set $B$. Each label occurs at most once, so
$|E|<\mathfrak c$. Each moved point outside $E$ must be sent into
$E$, giving the claimed bound by $|E\cup f[E]|$. $\blacksquare$
