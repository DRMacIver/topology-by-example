---
name: 'Countable spread and local compactness give countable tightness'
kind: implication
hypotheses: [weakly-locally-compact, regular, countable-spread]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CountableSpread.tight
cross_ids:
  pi-base: [T000804]
---
## Statement

Every weakly locally compact regular space of countable spread has countable tightness.

## Proof

Suppose $x\in\overline A$ and take a compact neighbourhood $K$
of $x$. Then $x$ lies in the closure of $A\cap K$. Identify the
topologically indistinguishable points of $K$ to obtain a compact
Hausdorff quotient $Q$. A discrete subspace of $Q$ lifts to a discrete
subspace of $K$ by taking one representative per point. Thus $Q$ has
countable spread.

If $Q$ lacked countable tightness, the free sequence theorem for compact
Hausdorff spaces would give a sequence $(q_\alpha)_{\alpha<\omega_1}$
whose initial segment before each index and remaining tail have disjoint
closures. Each $q_\alpha$ then lies outside the closures of both the
strictly earlier and the strictly later terms, by cutting at $\alpha$
and $\alpha+1$. This contradicts countable spread.

Choose countably many points in the image of $A\cap K$ whose closure
contains the image of $x$, and lift them back into $A\cap K$. Every
open neighbourhood of $x$ in $K$ is the full inverse image of an open
neighbourhood in $Q$, so it meets the lifted set.
$\blacksquare$
