---
name: An unbounded increasing scale
status: lean
lean: TopologyByExample.TodorcevicStrongS.chosenScale_spec
order: 1
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Under $\mathfrak b=\aleph_1$, there is an unbounded family $(f_\alpha)_{\alpha<\omega_1}$ of strictly increasing functions in $\mathbb N^{\mathbb N}$ such that $f_\alpha<^*f_\beta$ whenever $\alpha<\beta$.

## Proof

Enumerate an unbounded family as $(g_\alpha)_{\alpha<\omega_1}$. At stage $\alpha$, the earlier functions form a countable family, so a diagonal maximum eventually dominates them all. Choose $f_\alpha$ strictly increasing, pointwise at least $g_\alpha$, and eventually strictly above every earlier $f_\beta$; taking successive partial sums of positive integers above the required bounds does this. Any eventual bound for the resulting family would also bound every $g_\alpha$, which is impossible. $\blacksquare$
