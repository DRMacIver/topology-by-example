---
name: Decreasing intersections of compact connected sets
kind: general
status: lean
lean: TopologyByExample.CompactLimits.isConnected_iInter
concerns:
  properties: [compact, connected, normal]
---
## Statement

Let $K_0\supseteq K_1\supseteq\cdots$ be nonempty compact closed connected
subsets of a normal space. Their intersection is nonempty and connected.

## Proof

The finite intersection property gives nonemptiness. Suppose disjoint
closed sets $A,B$ cover the intersection. Normality gives disjoint open
neighbourhoods $U,V$ of $A,B$. Some $K_N$ lies in $U\cup V$: otherwise
the decreasing compact sets $K_n\setminus(U\cup V)$ would have nonempty
intersection. Connectedness forces $K_N$ wholly into one of $U,V$.
The intersection therefore lies wholly in the corresponding one of
$A,B$. This proves connectedness. $\blacksquare$
