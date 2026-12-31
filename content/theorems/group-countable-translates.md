---
name: 'Countably many translates in a weakly Lindelöf image'
kind: general
concerns:
  properties: [weakly-lindelof, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.countable_translates
---
## Statement

Let $f:X\to G$ be a continuous map from a
[weakly Lindelöf](../properties/weakly-lindelof.md) space to a
[topological group](../properties/admits-topological-group-structure.md).
For every identity neighbourhood $U$ there is a countable set
$D\subseteq X$ such that $f(X)\subseteq\bigcup_{y\in D}f(y)U$.

## Proof

Choose a symmetric open identity neighbourhood $V$ with $VV\subseteq U$.
The open sets $f^{-1}(f(y)V)$, for $y\in X$, cover $X$. Choose a
countable set $D$ of indices for which the union is dense. Given $x\in X$,
the open neighbourhood $f^{-1}(f(x)V)$ meets some $f^{-1}(f(y)V)$ with
$y\in D$. Thus $f(x)V$ meets $f(y)V$, giving $f(x)\in f(y)VV^{-1}\subseteq f(y)U$. $\blacksquare$
