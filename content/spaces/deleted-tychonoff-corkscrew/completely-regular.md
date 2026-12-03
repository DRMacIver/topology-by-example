---
value: false
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.not_completelyRegularSpace
references:
  - {source: steen-seebach-2e, locator: 'Examples 90–91, item 6'}
---
Since the Tychonoff corkscrew is Hausdorff (being [regular](../tychonoff-corkscrew/regular.md)
and T₁), choose disjoint open neighbourhoods $U$ of $a^-$ and $V$ of $a^+$ in the Tychonoff
corkscrew. If the deleted Tychonoff corkscrew were completely regular, there would be a
continuous function $f$ from the deleted Tychonoff corkscrew to $I = [0, 1]$ with $f(a^+) = 0$
and $f(x) = 1$ for all $x \notin V$.

Extend $f$ to a function $F$ on the Tychonoff corkscrew by setting $F(a^-) = 1$. Since $U$ is
disjoint from $V$, $F$ takes the constant value $1$ on the open neighbourhood $U$ of $a^-$, so
$F$ is continuous at $a^-$. On the open subspace $\{a^-\}^{\mathrm c}$, $F$ coincides with the
continuous function $f$, so $F$ is continuous everywhere on the Tychonoff corkscrew. However,
$F(a^+) = 0 \ne 1 = F(a^-)$, contradicting the fact that every continuous real-valued function
on the Tychonoff corkscrew [takes the same value at both ends](../tychonoff-corkscrew/results/ideal-values.md).
$\blacksquare$
