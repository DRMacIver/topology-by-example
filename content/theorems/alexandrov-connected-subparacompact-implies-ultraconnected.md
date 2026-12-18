---
name: 'Connected subparacompact Alexandrov spaces are ultraconnected'
kind: implication
hypotheses: [alexandrov, connected, subparacompact]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.Refinements.ultraconnected_of_alexandrov_subpara
cross_ids:
  pi-base: [T000732]
---
## Statement

Every connected subparacompact Alexandrov space is ultraconnected.

## Proof

Cover the space by the least open neighbourhoods of its points.
For each $x$ some open refinement covers $x$ exactly once.
The member containing $x$ contains $\overline{\{x\}}$, since any
open set meeting this closure contains $x$. Thus the closure lies
in the least open neighbourhood of some $p$, so $p$ lies in the
closure of each singleton from $\overline{\{x\}}$.

Fix $a$ and let $S$ consist of points $x$ whose singleton closure
meets that of $a$. If $x\in S$ and $y\in\overline{\{x\}}$,
the point $p$ just constructed lies both in $\overline{\{y\}}$ and
in the closure of any common specialization of $a,x$. Thus $y\in S$.
Conversely $y\in S$ implies $x\in S$ whenever $y\in\overline{\{x\}}$.
In an Alexandrov space these two implications make $S$ clopen.
Since $a\in S$, connectedness gives $S=X$. $\blacksquare$
