---
name: 'Pseudometrization by a locally finite sequence of network families'
kind: implication
hypotheses: [regular, first-countable, sigma-locally-finite-k-network]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.NetworkMetric.pseudo
cross_ids:
  pi-base: [T000820]
---
## Statement

A regular first-countable space with a $\sigma$-locally finite $k$-network is pseudometrizable.

## Proof

Write the network as a union of locally finite families and let $A_n$
consist of the closures of the members of the first $n$ families. Each
$A_n$ is locally finite.

For every neighbourhood $U$ of $x$, some $A_n$ has the following property.
The union of its members containing $x$ and contained in $U$ is a neighbourhood
of $x$. Otherwise choose a closed neighbourhood $K\subseteq U$ of $x$ and,
using a decreasing countable local base, choose $x_n\to x$ in the interior
of $K$ outside the corresponding union for $A_n$. Finitely many network
members inside the interior of $K$ cover this sequence and its limit.
Those whose closures miss $x$ eventually miss the sequence. All the other
closures belong to $A_n$ for large $n$ and lie in $U$, a contradiction.

Fix $n,m$ and write $H(d)$ for the members of $A_n$ meeting $d$. For each
subfamily $F$ of $A_n$ take the open set
$$\operatorname{int}\bigcup F\ \cap\
\operatorname{int}\bigcup\{d\in A_m:H(d)\text{ is finite and }F\subseteq H(d)\}.$$
These sets are locally finite. Near any point only finitely many $d$ can
contribute, each allowing only finitely many choices for $F$.

Given $x$ and $U$, take $n$ as above and let $F$ be the members of $A_n$
containing $x$ and contained in $U$. Choose a neighbourhood $S$ of $x$
meeting only finitely many members of $A_n$. Apply the same neighbourhood
property to $S$ to obtain $m$. Every $d\in A_m$ containing $x$ and contained
in $S$ has finite $H(d)$ containing $F$. Thus the displayed open set contains
$x$ and lies in $U$. This gives a $\sigma$-locally finite base, so the
pseudometric form of the Nagata–Smirnov theorem applies.
$\blacksquare$
