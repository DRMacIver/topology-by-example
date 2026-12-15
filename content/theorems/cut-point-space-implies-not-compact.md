---
name: 'Every nonempty compact connected space has a non-cut point'
kind: implication
hypotheses: [cut-point-space]
conclusion: ~compact
status: lean
lean: TopologyByExample.CutPointSpace.not_compact
---
## Statement

No [cut-point space](../properties/cut-point-space.md) is
[compact](../properties/compact.md).

## Proof

Fix $b\in X$. At each $p\in X$, choose a separation $A_p,B_p$ of the
punctured space with $b\notin A_p$. Each side misses the closure of the
other, so $\overline{A_p}\subseteq A_p\cup\{p\}$.

The set $B_p\cup\{p\}$ is connected. Indeed, if it had a separation
$C,D$ with $p\in C$, then $D\subseteq B_p$ would be separated both
from $A_p$ and from $C$. Thus $A_p\cup C,D$ would separate $X$.

For $q\in A_p$, the connected set $B_p\cup\{p\}$ avoids $q$ and
contains $b$. It must lie in $B_q$, so $A_q\cup\{q\}\subseteq A_p$.

Define $p\prec q$ by $q\in A_p$. This is a strict partial order and
has no maximal element, since every $A_p$ is nonempty.
Suppose $X$ is compact. Along a nonempty chain the nonempty closed
sets $\overline{A_p}$ are nested, so they have a common point $q$.
For every $p$ of the chain, either $q=p$ or $p\prec q$.
Any $z\in A_q$ is then a strict upper bound of the chain.
This contradicts Zorn's lemma. $\blacksquare$
