---
name: Small subsets witnessing closure
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.exists_small_closure_witness
references:
  - {source: juhasz-1980-cardinal, locator: '§1, character and tightness; §2', note: 'The local-base proof is given directly.'}
---
## Statement

Let $x\in\overline S$ in a topological space $X$. If $\kappa$ is infinite
and $\chi(x,X)\le\kappa$, then some $A\subseteq S$ satisfies
$|A|\le\kappa$ and $x\in\overline A$.
Here $\chi$ denotes [local character](local-character-bases.md).

## Proof

Choose a local base $(U_i)_{i<\kappa}$ at $x$, with repetitions if necessary.
For each finite $a\subseteq\kappa$, choose a point
$f(a)\in S\cap\bigcap_{i\in a}U_i$. Put $A=\{f(a):a\subseteq\kappa
\text{ is finite}\}$. Then $A\subseteq S$ and $|A|\le\kappa$.
Every neighbourhood of $x$ contains some $U_i$, and therefore contains
$f(\{i\})$. Hence $x\in\overline A$. $\blacksquare$
