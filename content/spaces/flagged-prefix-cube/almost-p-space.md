---
value: true
status: lean
lean: TopologyByExample.FlaggedCube.almostP
---
Take a point $p=(m,x,t)$ in a nonempty $G_\delta$ set $G$.
Inside each open set in the countable intersection choose a basic
neighbourhood of $p$. These impose restrictions on the level and
on only countably many entries and flags altogether. Thus there
is a prescription satisfied by $p$ such that every point satisfying
it belongs to $G$. Use the exact level $m$ and list the required
positions, padding with repetitions or an arbitrary position as needed.

Starting with the countably many positions in this prescription,
add all positions mentioned in the prescriptions of their flags.
Repeat this step countably many times and let $D$ be the union.
It is countable, and every prescription indexed by a member of $D$
uses only positions in $D$.

Set all flags outside $D$ to zero. This leaves a point of $G$,
since every remaining active flag still has its prescription
satisfied. Now choose $i\notin D$ carrying the original prescription
for $G$ and set its flag to one. This change does not affect any
requirements of the previously active flags. The open set
$t(i)=1$ in $X$ is therefore nonempty and lies in $G$.
$\blacksquare$
