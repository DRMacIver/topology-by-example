---
name: Perfectly normal Čech-complete spaces are first countable
kind: implication
hypotheses: [cech-complete, perfectly-normal]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_cech_perfectlyNormal
---
## Statement

Perfectly normal Čech-complete spaces are first countable.

## Proof

Fix $x$ and write $\{x\}=\bigcap_n V_n$ with each $V_n$ open, possible by
perfect normality and the Hausdorff axiom. Choose closed neighbourhoods
$F_n$ of $x$ inside $V_n$. Let $U_n(x)$ be as in the
[cover criterion](cech-complete-cover-criterion.md).
Any ultrafilter containing all $U_n(x)\cap F_n$ converges, and its
limit lies in every $F_n$, so is $x$.

Thus the finite intersections of these neighbourhoods form a countable
base at $x$. Otherwise the complement of some neighbourhood of $x$
would meet every finite intersection, and adjoining this complement
would give a family extending to an ultrafilter that cannot converge to $x$. $\blacksquare$
