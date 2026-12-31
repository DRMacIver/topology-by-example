---
name: 'In a refinement by external sequences a point is in the closure of a set not containing it exactly when infinitely many terms of one of its sequences are in the original closure'
kind: general
concerns:
  properties: [countable-tightness, sequentially-discrete]
status: lean
lean: TopologyByExample.SequenceApex.Trace.closure_iff
---
## Statement

Let $X$ be a subset of a space $Z$ and let $I$ be a set. For each $x\in X$
and $i\in I$ fix a sequence $s_{x,i}\colon\mathbb N\to Z\setminus X$
converging to $x$ in $Z$. These are the *external sequences* assigned to $x$. In the *refinement by external sequences*,
a basic neighbourhood of $x$ has the form
$$
\{x\}\cup(X\cap O),
$$
where $O$ is open in $Z$ and contains a tail of each $s_{x,i}$.
Write $X^*$ for the refined space. For $x\notin A\subseteq X$,
$$
x\in\overline A^{X^*}
\quad\Longleftrightarrow\quad
\text{for some }i,\ s_{x,i}(n)\in\overline A^Z
\text{ for infinitely many }n.
$$

## Proof

Every ordinary neighbourhood of $x$ contains the indicated tails.
The specified basic neighbourhoods are closed under finite intersections
at $x$. At any other point of one of them, the same open set $O$
works, so this is a basis for a topology refining the subspace topology.

If the right hand side holds then $O$ contains a point of
$\overline A^Z$, so meets $A$. Otherwise $Z\setminus\overline A^Z$
itself contains all the required tails and gives a basic neighbourhood
missing $A$. $\blacksquare$
