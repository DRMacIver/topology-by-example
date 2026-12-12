---
name: Nonempty first-countable zero-dimensional T₁ spaces admit H-space structures
kind: implication
hypotheses: [first-countable, zero-dimensional, t1]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_firstCountable_zeroDimensional
---
## Statement

Every nonempty [first-countable](../properties/first-countable.md)
[zero-dimensional](../properties/zero-dimensional.md) [T₁](../properties/t1.md)
space admits an [H-space structure](../properties/h-space.md).

## Proof

Fix a point $e$. Take a countable neighbourhood base at $e$ and shrink
each member to a clopen neighbourhood $U_n$ of $e$. Their intersection
is $\{e\}$ since the space is T₁.

For $x\ne e$ let $r(x)$ be the first index $n$ with $x\notin U_n$,
and put $r(e)=\infty$. Define $xy$ to be the argument with smaller
rank, choosing $x$ in a tie. Thus $ex=xe=x$.

For each finite $n$, both $r=n$ and $r>n$ define clopen sets.
Consequently at any pair other than $(e,e)$ the comparison can be
decided on a neighbourhood by finitely many clopen tests, and the
multiplication there is a projection. At $(e,e)$ it is continuous
because two arguments in any neighbourhood of $e$ have their product
in that same neighbourhood. $\blacksquare$
