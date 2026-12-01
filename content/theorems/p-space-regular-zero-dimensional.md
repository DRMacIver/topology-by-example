---
name: Regular P-spaces are zero-dimensional
kind: implication
status: lean
lean: TopologyByExample.PSpace.zeroDimensionalSpace
references:
- source: misra-1972
  locator: Proposition 3.2 and the following corollary
hypotheses:
- p-space
- regular
conclusion: zero-dimensional
---
## Statement

Every regular P-space is zero-dimensional.

## Proof

Fix a point $x$ and an open neighbourhood $U$. Regularity gives open neighbourhoods $V_n$ of $x$ with $V_0\subseteq U$ and $\overline{V_{n+1}}\subseteq V_n$ for every $n$. The intersection $V=\bigcap_n V_n$ is open by the P-space property. Moreover $V=\bigcap_n\overline{V_n}$: one inclusion follows from $V_n\subseteq\overline{V_n}$, and the other from the shrinking condition. Thus $V$ is closed, contains $x$, and lies in $U$. These clopen neighbourhoods form a base. $\blacksquare$
