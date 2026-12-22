---
name: Well-filtered Bernstein extensions
kind: transfer
operator: bernstein-extension
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.BernsteinExtension.wellFilteredSpace_iff
---
## Statement

The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [well-filtered](../properties/well-filtered.md) if and only if $X$ and $N$ are.

## Proof

A set is saturated if and only if it contains, with each point $p$, every point $q$ that lies in all neighbourhoods of $p$. The set
$X$ is saturated in the extension, since the complement of each copy of $N$ is open. The copies are open and hence saturated.

*If the extension is well-filtered.* Let $A$ be $X$ or a copy of $N$. A compact saturated subset of the subspace $A$ is compact and
saturated in the extension, because $A$ is saturated. Let $\mathcal K$ be a filtered family of such sets with
$\bigcap\mathcal K\subseteq O$, where $O$ is open in $A$. Then $O=V\cap A$ for an open set $V$ of the extension, and some member of
$\mathcal K$ is contained in $V$, and thus in $O$.

*If $X$ and $N$ are well-filtered.* Let $\mathcal K$ be a filtered family of compact saturated sets in the extension with
$\bigcap\mathcal K\subseteq U$, where $U$ is open. The set $X$ and the copies are closed. So the traces of the members of $\mathcal K$ on each of these subspaces
form a filtered family of compact saturated sets. Hence some $K_0\in\mathcal K$ satisfies $K_0\cap X\subseteq U$. The set
$K_0\setminus U$ is compact and contains no point of $X$. The set $X$ together with all copies is closed. So by
fact (A) on [compact sets](../operators/bernstein-extension.md) with $E=X$, the set $K_0\setminus U$ meets only finitely many copies.
For each of these copies $N_j$ some $K_j\in\mathcal K$ satisfies $K_j\cap N_j\subseteq U$. As $\mathcal K$ is filtered, some
$K\in\mathcal K$ is contained in $K_0$ and in these finitely many sets $K_j$. Then $K\subseteq U$. $\blacksquare$
