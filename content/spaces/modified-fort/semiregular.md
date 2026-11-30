---
value: false
status: lean
lean: TopologyByExample.ModifiedFort.not_semiregularSpace
---
We show that every regular open set $V$ containing $\infty_1$ also contains $\infty_2$. Then the
open set $\{\infty_2\}^c$, which contains $\infty_1$, contains no regular open set containing
$\infty_1$, so the regular open sets do not form a base.

The set $V$ is open and contains $\infty_1$, so it contains all but finitely many points of $N$. First,
$\infty_2 \in \overline{V}$: by the result that
[the new points have no disjoint neighbourhoods](results/no-disjoint-neighbourhoods.md), every open
set containing $\infty_2$ meets $V$. Second, $V \cup \{\infty_2\}$ is open, since it contains all
but finitely many points of $N$, and it lies in $\overline{V}$. So $\infty_2$ lies in the interior of
$\overline{V}$, which is $V$, as $V$ is regular open. $\blacksquare$
