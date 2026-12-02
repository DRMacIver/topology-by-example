---
name: Normality of finite-height subspaces
status: lean
lean: TopologyByExample.NyikosDowker.height_normal_and_countable_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 266, 270–271"}
---
## Statement

Each $H_k$ is normal. Every countable relatively closed subset of $H_k$ is
contained in a countable clopen subset of $H_k$.

## Proof

For a countable relatively closed $F\subseteq H_k$, choose a stage with
$A_\lambda=F$. If $F$ is closed in the earlier stage, $Z_\lambda\cap H_k$
is a countable clopen envelope in $H_k$. Otherwise $W_{\lambda,k}$ is such an
envelope. The relevant clopen traces are preserved at all later stages.

If two relatively closed subsets of $H_k$ were both uncountable, each would
have an uncountable intersection with some horizontal line of height below $k$.
Their closures contain upper-right rectangles, whose intersections with $H_k$
remain in the original relatively closed subsets. Those two intersections
meet at a height below $k$. Hence disjoint relatively closed sets have a
countable member. Separating inside its countable clopen envelope proves
normality as in the [whole-space argument](countable-envelopes.md). $\blacksquare$
