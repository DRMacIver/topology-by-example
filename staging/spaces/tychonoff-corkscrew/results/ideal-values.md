---
name: Continuous functions at the ends
status: lean
lean: TopologyByExample.TychonoffCorkscrew.ideal_values_eq
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 90, item 3'}
---
## Statement

Every continuous map from the corkscrew to a metric space takes the same
value at $a^-$ and $a^+$.

## Proof

Let $f$ be such a map and write $f_n$ for its restriction to $P_n$.
For each $n$ there is a countable ordinal $b_n$ beyond which $f_n$ is
[constant along each row](../../deleted-tychonoff-plank/results/eventually-constant-rows.md).
Write $c_n=f_n(b_n,\omega)$. On the top edge this is the value at every
ordinal at least $b_n$.

If $P_n$ and $P_{n+1}$ share their top edge, evaluating at an ordinal at
least $\max(b_n,b_{n+1})$ gives $c_n=c_{n+1}$. If they share their right
edge, the sequence $f_n(\omega_1,k)$ is the same in both planks. Its
terms are $f_n(b_n,k)$ by constancy along the finite-height rows, so
its limit is $c_n$ by continuity on the column of $b_n$. The same
sequence has limit $c_{n+1}$ in the adjacent plank. Uniqueness of limits
again yields equality.

All the $c_n$ therefore have a common value $c$. The points represented
by $(b_n,\omega)$ in $P_n$ tend to $a^+$ as $n\to+\infty$ and to $a^-$
as $n\to-\infty$. Their images are constantly $c$, so both ends have
image $c$. $\blacksquare$
