---
property: has-dispersion-point
value: true
status: lean
lean: TopologyByExample.DyadicTree.dispersion
---
Any clopen set containing $p$ contains $T_N$ for some $N$, so meets
every line. Two [adjacent integers](t2.md) on a line cannot lie on
opposite sides of a clopen partition. Moving up from $c_N(s)$ therefore
puts every point of the line in the clopen set. This proves connectedness.

In the complement of $p$, fix a position counted from the right end
of a word and a label $j$. The condition that the word has $j$ in
this position defines a clopen set. Indeed, prefixing a label other
than $j$ preserves the truth or falsity of the condition, even if the
word was too short to have that position. Such labels form a cofinite
set. These tests distinguish any two different words, so a connected
subset lies in a single line.

Each line is discrete. For a point on it, take that point together with
all points on lines indexed by longer words. This set is open and meets
the line at just the chosen point. Thus removing $p$ leaves a totally
disconnected space. $\blacksquare$
