---
name: Countable metacompactness from open envelopes
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_open_envelopes
concerns:
  properties: [countably-metacompact]
---
## Statement

Suppose that every decreasing sequence of closed subsets $F_n$ of $X$
with empty intersection admits open sets $G_n\supseteq F_n$ with empty
intersection. Then $X$ is countably metacompact.
Together with the [forward implication](countably-metacompact-decreasing-closed-sets.md),
this is a characterization of countable metacompactness.

## Proof

Let $\{U_n:n\in\mathbb N\}$ be a countable open cover, allowing repeated
sets, and put $F_n=X\setminus\bigcup_{i\le n}U_i$.
Choose the stipulated open envelopes $G_n$, and define
$$W_n=U_n\cap\bigcap_{i<n}G_i.$$
These sets are open and refine the cover. If $n$ is the first index with
$x\in U_n$, then $x\in F_i\subseteq G_i$ for every $i<n$, so $x\in W_n$.
Thus the $W_n$ cover $X$. Choose $i$ with $x\notin G_i$. Then $x\notin W_n$
for every $n>i$, so only finitely many refinement members contain $x$.
The empty cover occurs only on the empty space and refines itself.
$\blacksquare$
