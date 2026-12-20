---
name: Pseudoradial $G_\delta$ spaces are sequential
kind: implication
hypotheses: [gdelta-space, pseudoradial]
conclusion: sequential
status: lean
lean: TopologyByExample.GDeltaSpace.sequential
lean_proof: "@TopologyByExample.GDeltaSpace.sequential X t h1 h2"
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[$G_\delta$ space](../properties/gdelta-space.md) is
[sequential](../properties/sequential.md).

## Proof

Specialisation is symmetric. Indeed, if $y\in\overline{\{x\}}$,
every open neighbourhood of $y$ contains $x$. Since $\overline{\{y\}}$
is an intersection of such neighbourhoods, it contains $x$.

Suppose a sequentially closed set $A$ is not closed. Take a
transfinite sequence in $A$ converging to some $x\notin A$. No term
$y$ can belong to $\overline{\{x\}}$, since by symmetry the constant
sequence at $y$ would converge to $x$.

Write $\overline{\{x\}}=\bigcap_n U_n$ with each $U_n$ open. For
each $n$ choose a threshold beyond which all terms belong to $U_n$.
These thresholds are cofinal, since any term past all of them would
belong to $\overline{\{x\}}$. Taking successive finite maxima of the
thresholds gives an ordinary sequence of terms in $A$ converging to
$x$, a contradiction. $\blacksquare$
