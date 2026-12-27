---
name: 'The signs determine every bidual element'
order: 4
status: lean
lean: TopologyByExample.Leptin.bidual_ext
---
## Statement

Two continuous characters on $\widehat Y$ agreeing on all
[coordinate signs](signs.md) agree everywhere.

## Proof

For $\chi\in\widehat Y$ restrict the array to a finite set of cells $T$,
setting all other entries to zero, and apply $\chi$. The resulting
character $\chi_T$ is a finite product of signs. Indeed, split the
truncated array into single occupied cells. A cell contributes its
sign precisely if $\chi$ takes the value $-1$ on its singleton.

Direct the $T$ by inclusion. On each compact set of arrays
$\chi_T$ eventually agrees everywhere with $\chi$. There are only
[finitely many active rows](active-rows.md) for $\chi$, and on each
of them the compact set uses only
[finitely many columns](signs.md). It suffices to take $T$
containing all those cells. Thus $\chi_T\to\chi$. Agreement on the
$\chi_T$ passes to their limit by continuity. $\blacksquare$
