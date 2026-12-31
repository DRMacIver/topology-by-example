---
name: 'The one-point compactification of a Dieudonné complete Fréchet–Urysohn space is Fréchet–Urysohn'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.dieudonne-complete, ~arg1.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.frechet_onePoint_dieudonne
lean_proof: "fun h k ↦ @TopologyByExample.Alpha.frechet_onePoint_dieudonne X t h k"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [Dieudonné complete](../properties/dieudonne-complete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
Fréchet–Urysohn.

## Proof

Fix a compatible complete uniformity on $X$. Write
$E[x]=\{y:(y,x)\in E\}$ for an entourage $E$.

At each point of the open subspace $X$ we can use its Fréchet–Urysohn
property. At $\infty$ a constant sequence suffices if the given set
contains $\infty$. Suppose then that $A\subseteq X$ and
$\infty\in\overline A$ in the compactification. The closure of $A$
in $X$ cannot be compact.

For some entourage $E$ no finite family of sets $E[x]$ covers $A$.
Indeed, if such finite covers existed for every entourage, then every
[ultrafilter](../glossary/filter-and-ultrafilter.md) on the closure
of $A$ in $X$ would be Cauchy. To see this, for any entourage $D$
choose a symmetric entourage $V$ with $V^4\subseteq D$. The closures
of finitely many sets $V[x]$ would cover the closure of $A$. Each
such closure lies in $V^2[x]$, so any two points of it are related
by $D$. The ultrafilter would contain one of these closed sets
relative to the closure of $A$. Completeness would now give a limit
there, proving compactness.

Choose $a_n\in A$ outside $\bigcup_{i<n}E[a_i]$. Take a symmetric
entourage $R$ with $R^2\subseteq E$. Each $R[x]$ contains at most
one term of the sequence, and the interiors of these sets cover
$X$. Hence each compact set contains only finitely many terms.
Thus $a_n\to\infty$. $\blacksquare$
