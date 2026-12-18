---
name: Evaluation points form a noncompact set
kind: general
concerns: {properties: [compact, t1]}
status: lean
lean: TopologyByExample.EvaluationGlue.ev_not_compact
---
## Statement

For a nontrivial $T_1$ space $V$ the set of evaluations $e_n(g)=g(n)$
in $V^{V^{\mathbb N}}$ is noncompact.

## Proof

Fix distinct points $a,b\in V$. To isolate $e_n$, use the
coordinate $g$ taking value $a$ at $n$ and $b$ everywhere else.
The open condition $y(g)\ne b$ holds for $e_n$ and for no other
evaluation. Thus the evaluations form an infinite discrete subspace. $\blacksquare$
