---
name: Regular countably compact spaces are strongly Choquet
kind: implication
hypotheses: [regular, countably-compact]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.HomogeneousSigma.stronglyChoquet_of_regular_countablyCompact
---
## Statement

Every [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

When the first player marks $x_n$ in $U_n$, choose an open
neighbourhood $V_n$ of $x_n$ whose closure lies in $U_n$.
The nonempty closed sets $\overline{V_n}$ decrease. By countable
compactness their intersection is nonempty, and any point of it
lies in every $U_n$. This is the one-piece case of the
[strategy from countably compact pieces](regular-countably-compact-pieces-strongly-choquet.md).
$\blacksquare$
