---
name: Cover refinements for chains with tests
kind: general
concerns:
  properties: [weakly-lindelof, submetacompact, metacompact, meta-lindelof]
status: lean
lean: TopologyByExample.ScottIncidence.Pattern.coverings
---
## Statement

Use the [construction with chains and tests](scott-incidence-spaces.md).
The sets $P_{i,n}$ are open in $S$, decrease with $n$ and, for each
$t\in S$, there is some $n$ with $t\notin P_{i,n}$ for all $i$.
No other hypotheses on $S$ or the intersections are needed.

The space $X$ is [weakly Lindelöf](../properties/weakly-lindelof.md)
and [submetacompact](../properties/submetacompact.md). For a function
$f\colon I\to\mathbb N$ put
$$
D_f(t)=\{i\in I:t\in P_{i,f(i)}\}.
$$

* $X$ is [metacompact](../properties/metacompact.md) if and only if
  some $f$ makes $D_f(t)$ finite for every $t\in S$.
* $X$ is [meta-Lindelöf](../properties/meta-lindelof.md) if and only if
  some $f$ makes $D_f(t)$ countable for every $t\in S$.

## Proof

*Refining covers.* Every open cover has a member containing the root
and hence $R$. This member is dense, since every neighbourhood of $d_i$
contains $q_i\in R$. This proves weak Lindelöfness.

At each foot choose a basic neighbourhood contained in a cover member.
The thresholds so obtained give a function $g\colon I\to\mathbb N$
such that for every $f\ge g$ the open cover
$$
\mathcal V_f=\{R\}\cup\{\{d_i\}\cup U_{i,f(i)}:i\in I\}
$$
refines the given cover. Each point outside $S$ belongs to at most two
members of $\mathcal V_f$. Take $f_m(i)=\max\{g(i),m\}$. Each test
belongs only to $R$ for all sufficiently large $m$, proving
submetacompactness.

*From thresholds to refinements.* Given a function $f$ as in either
criterion, replace it by $\max\{f,g\}$ pointwise. This only shrinks
$D_f(t)$. Besides $R$, the members of the resulting cover containing
$t$ are indexed by this smaller set, giving the required point-finite
or point-countable refinement.

*From refinements to thresholds.* Take a point-finite or point-countable
open refinement of $\mathcal V_0$. For each $i$ choose a member $W_i$
containing $d_i$. These members are distinct since no member of
$\mathcal V_0$ contains two feet. Choose $f(i)$ with
$\{d_i\}\cup U_{i,f(i)}\subseteq W_i$. If $i\in D_f(t)$ then $t\in W_i$,
so each $D_f(t)$ is finite or countable, respectively. $\blacksquare$
