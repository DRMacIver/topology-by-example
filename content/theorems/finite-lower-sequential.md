---
name: Sequentiality of the finite lower Vietoris hyperspace
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.countable, ~arg1.locally-compact, ~arg1.sequential, result.sequential]
status: lean
lean: TopologyByExample.FiniteLower.sequential
lean_proof: 'fun h k s ↦ @TopologyByExample.FiniteLower.sequential X _ h k s'
---
## Statement

If $X$ is countable, locally compact and sequential, the
[finite lower Vietoris hyperspace](../operators/finite-lower.md)
$\mathcal F_-(X)$ is sequential.

## Proof

Every sequentially closed family $A$ is downward closed under nonempty
subsets. Indeed, the constant sequence at a finite set converges to
each of its nonempty subsets.

We show by induction on the size of $F$ that for every sequentially
closed family $A$ missing $F$, the complement of $A$ is a neighbourhood
of $F$. If $F=\{x\}$, the set $U=\{y:\{y\}\notin A\}$ is open by
continuity of the singleton map and sequentiality of $X$. Then $H(U)$
contains $F$ and misses $A$ by downward closure.

Write $F=B\cup\{x\}$ with $B$ nonempty and $x\notin B$. The map
$f(y,C)=C\cup\{y\}$ is continuous by continuity of the singleton map
and [binary union](finite-lower-coherent.md). The set of $y$ with
$f(y,B)\in A$ is sequentially closed in $X$, hence closed. Choose
a compact neighbourhood $K$ of $x$ missing this set. The family
$$D=\{C:f(y,C)\in A\text{ for some }y\in K\}$$
is sequentially closed by the
[projection argument](product-sequential-countable-locally-compact.md)
applied to $f^{-1}(A)$. Since $B\notin D$, the induction hypothesis
gives an open neighbourhood $V$ of $B$ disjoint from $D$.

Open families are upward closed, so $F\in V$. The neighbourhood
$V\cap H(\operatorname{int}K)$ of $F$ misses $A$. Indeed, if $C$ belongs
to it, choose $y\in C\cap K$. Then $C=f(y,C)\notin A$ since $C\notin D$.
This completes the induction and proves that $A$ is closed. $\blacksquare$
