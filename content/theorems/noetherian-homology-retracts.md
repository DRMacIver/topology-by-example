---
name: Only finitely many independent retracts contribute to Noetherian homology
kind: general
concerns:
  properties: [finitely-generated-homology, trivial-first-homology, acyclic]
status: lean
lean: TopologyByExample.IndependentRetracts.finite_nontrivial
---
## Statement

Suppose $i_j:A_j\to Y$ and $p_j:Y\to A_j$ are continuous maps for
$j\in J$. Assume $p_j i_j$ is homotopic to the identity on $A_j$
and $p_j i_k$ is homotopic to a constant for $j\ne k$.

An $R$-module is *Noetherian* if every submodule is finitely generated.
For a commutative ring $R$ and a positive integer $n$, if $H_n(Y;R)$ is Noetherian,
then $H_n(A_j;R)$ is nonzero for only finitely many $j$.

## Proof

The submodule
$$
M=\sum_{j\in J}\operatorname{im}(i_j)_*
$$
has a finite generating set. Each generator is a sum of classes
from finitely many of the images. Taking the union of these finite
sets of indices gives a finite $F\subseteq J$ with
$M=\sum_{j\in F}\operatorname{im}(i_j)_*$.

For $k\notin F$ and $x\in H_n(A_k;R)$, write $(i_k)_*x$ as
a sum of classes from the images indexed by $F$. Subtract the sum
and apply [independence](independent-retracts-homology.md)
on $F\cup\{k\}$. It follows that $x=0$. $\blacksquare$
