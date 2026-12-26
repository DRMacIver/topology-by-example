---
value: false
status: lean
lean: TopologyByExample.RowColour.Bounded.not_baire
---
For $n\in\mathbb N$ let $i_n$ have its only $1$ in position $n$.
Choose $c\in D$ with $c(i_n)=n$ for all $n$. Each open cone
$\uparrow\{(i_n,c)\}$ contains the row $\{i_n\}\times D$ and is
therefore dense by [hyperconnectedness](hyperconnected.md).
A point common to all these cones would be a test $t$ with
$V_c(t)=\mathbb N$. This is impossible, so the countable intersection
of these dense open sets is empty. $\blacksquare$
