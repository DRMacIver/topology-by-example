---
name: 'Lower limits in the original system'
order: 14
status: lean
lean: TopologyByExample.IsolatedTwins.original_selection
---
## Statement

The [scheduled paired patch system](../../paired-cantor-patches/results/schedule.md)
admits lower selections.

## Proof

Given sets $E_n\subseteq X$ with uncountable common projected
closure, take [countable lists](../../paired-cantor-patches/results/sampling.md)
in the $E_n$ preserving their projected closures. Use the list
from $E_n$ in both positions $2n$ and $2n+1$ of a request,
with the zero sequence as every auxiliary label.

In the [branch construction](../../paired-cantor-patches/results/branches.md)
the lower twin receives one child from each even position. Its
children therefore give one point of every $E_n$. They converge
to that lower twin, and their codes all differ from its code. $\blacksquare$
