---
value: false
status: lean
lean: TopologyByExample.UltrafilterColumns.not_metacompact
---
Take an open refinement of the cover by rows and columns. Assign each
member to one block containing it. As in the
[argument for full columns](../ultrafilter-columns-full/meta-lindelof.md),
for each $a$ there is a number $f(a)$ such that every point of
$\widehat C_a$ on a row with index at least $f(a)$ is covered by a
member assigned to $\widehat C_a$.

Choose $n$ for which $A=\{a:f(a)=n\}$ is uncountable. There is $c\in A$
such that every finite prefix of $c$ occurs in some other member of
$A$. Otherwise a distinguishing finite prefix for each member would
inject $A$ into the countable set of finite binary strings.

Choose $z_i\in A\setminus\{c\}$ agreeing with $c$ on the first $n+i$
bits. Infinitely many distinct labels occur, since each fixed label
different from $c$ can occur only finitely often. If $z_i(k)\ne c(k)$,
then $k\ge n+i\ge i$. Thus $(n,c,z)$ belongs to $C_{z_i}$ for every
$i$. The principal ultrafilter at this triple lies in members assigned
to infinitely many different columns, contradicting point-finiteness.
$\blacksquare$
