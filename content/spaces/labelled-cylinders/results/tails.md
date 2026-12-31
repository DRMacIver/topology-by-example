---
name: Meeting all tails
order: 2
status: lean
lean: TopologyByExample.LabelledCylinders.touches
---
## Statement

For every row $r$ there is an $s\in M$ such that
$V_{r,a}\cap V_{s,b}\ne\emptyset$ for every pair of cutoffs $a,b$.

## Proof

Suppose first that $r$ is admissible. If $r\in M$ take $s=r$.
Two tails of the same row contain the cell with index $\max\{a,b\}$.
Otherwise, if no such $s$ existed, $r$ would have disjoint tails
with each member of $M$, contradicting [maximality](prescribed.md).

For an arbitrary row $r$, choose a word $e_n$ in each $C_{r,n}$.
By compactness of $[0,1]$ there is a subsequence $(e_{n_j})$
whose heights converge. Use these words as the centres of a new row
$q$ with the same splitting coordinate and lengths $m_{n_j}+1$.
These lengths are at least two, so every word in a cell of $q$
has the height of its centre. Thus $q$ is admissible.

The new prefixes include the old label, giving
$C_{q,j}\subseteq C_{r,n_j}$. Since $n_j\ge j$, each $V_{q,a}$
is contained in $V_{r,a}$. The row $s$ obtained for $q$ therefore
works for $r$ as well. $\blacksquare$
