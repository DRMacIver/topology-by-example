---
name: 'Selection near one label'
order: 10
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.selection
---
## Statement

Let $A_n\subseteq X$ have $q[A_n]\subseteq U_n(y)$ and suppose
$\bigcap_n\overline{p[A_n]}$ is uncountable. There exist $a\in C$
and $x_n\in A_n$ with $x_n\to(a,y)$ and $p(x_n)\ne a$ for all $n$.

## Proof

For each $n$ take a sequence of points from $A_n$ with codes
dense in $p[A_n]$, using second countability. Make these the
entries on side $0$ in row $n$. On side $1$ copy their codes
with a fixed label $z\ne y$.

The uncountable closed set $\bigcap_n\overline{p[A_n]}$ contains
a copy of Cantor space by the perfect set theorem. Use the same
injection into this set on both sides. It witnesses eligibility
because the codes in each column coincide and the labels at the two
limits are different. Richness gives the selection on side $0$. $\blacksquare$
