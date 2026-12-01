---
name: Countable metacompactness and van Douwen's space
status: lean
lean: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
references:
  - {source: daniels-1982, locator: 'pp. 208–210', note: 'The description of van Douwen’s $\Omega$ on the full powerset of the natural numbers.'}
---
## Statement

The Ellentuck space is countably metacompact if and only if van Douwen's space
$\Omega$ is countably metacompact. Here $\Omega$ consists of all subsets of
$\mathbb N$, with basic neighbourhoods
$$
U(A,F)=\{B:A\subseteq B\subseteq\mathbb N\setminus F\},
\qquad F\subseteq\mathbb N\setminus A\text{ finite}.
$$

## Proof

Taking complements embeds the Ellentuck space in $\Omega$. Indeed, if $X$ is
infinite and $s\subseteq X$ is finite, the inverse image of $U(\mathbb N\setminus X,s)$
is the Ellentuck neighbourhood $[s,X]$. The image consists of the sets with
infinite complement. It is closed, since every superset of a cofinite set is
cofinite.

For the other embedding, let $E$ be the set of even natural numbers and put
$$
e(A)=E\cup\{2n+1:n\notin A\}.
$$
Its image consists of all sets containing $E$. This is closed because any set
missing an even number has an Ellentuck neighbourhood all of whose members
miss that number. The odd coordinates determine $A$. At $e(A)$ the inverse
image of $[s,e(A)]$ is $U(A,\{n:2n+1\in s\})$, and every finite
$F\subseteq\mathbb N\setminus A$ occurs by taking $s=\{2n+1:n\in F\}$.
Thus $e$ induces the topology of $\Omega$ on its image.

Countable metacompactness passes to closed subspaces, so each embedding gives
one implication. $\blacksquare$
