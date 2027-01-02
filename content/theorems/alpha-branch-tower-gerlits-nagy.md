---
name: 'The Gerlits–Nagy property of a generalised tower with the finite sets'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.gerlitsNagy
references:
  - source: szewczak-wludecka-towers
    locator: 'arXiv:1912.02528v1, Theorem 4.1'
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Identify subsets of $\mathbb N$ with their characteristic functions
in [Cantor space](../spaces/cantor-set/index.md). Put
$Y=\{x[\mathbb N]:x\in X\}$ and $L=\mathrm{Fin}\cup Y$, where
$\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

The subspace $L$ has the [Gerlits–Nagy property](selection-principles.md)
$S_1(\Omega,\Gamma)$. From each of a sequence of open
[$\omega$-covers](gamma-and-omega-covers.md) of $L$ one can
choose a member so that the family of choices is a $\gamma$-cover
of $L$.

## Proof

Let the covers be $\mathcal U_n$. We construct one row of open
sets for each cover. At each stage we include the countably many
exceptional points from all earlier stages among the points to
cover explicitly.

*One row.* Fix $n$ and a countable $A\subseteq Y$. List
$\mathrm{Fin}\cup A$ as $z_0,z_1,\dots$. This set is countably
infinite since the finite subsets of $\mathbb N$ form a countable
union of finite families and include all singletons. For each $i$
choose a member of $\mathcal U_n$ containing all $z_j$ with $j<i$.
Write it as $L\cap V_i$ with $V_i$ open in Cantor space.

For each $k$ choose $i(k)\ge k$ and $\ell(k)>k$ so that $V_{i(k)}$
contains every point missing $[k,\ell(k))$. Indeed, every finite
set belongs to all sufficiently late $V_i$, so the
[initial segment argument](alpha-branch-tower-diagonal.md)
applies. By the [common gaps theorem](alpha-branch-tower-gaps.md)
there are an infinite $K\subseteq\mathbb N$ and a countable
$E\subseteq Y$ such that every $z\in Y\setminus E$ misses
$[k,\ell(k))$ for all sufficiently large $k\in K$.

List $K$ in increasing order as $(k_m)_{m\in\mathbb N}$ and set
$U_{n,m}=V_{i(k_m)}$. Each $z\in Y\setminus E$ belongs to all
sufficiently late entries of the row by the gaps. So does every
$z\in\mathrm{Fin}\cup A$ by the choice of $V_i$, since
$i(k_m)\ge k_m\ge m$.

*Successive rows.* Start with $A_0=\emptyset$. At stage $n$
apply the construction to $A_n$, obtain $E_n$ and put
$A_{n+1}=A_n\cup E_n$. All these sets are countable. Each finite
set belongs eventually to every row. For $z\in Y$ outside every
$E_n$ this holds too. If $z\in E_j$ then $z\in A_n$ for every
$n>j$, so $z$ belongs eventually to every row after row $j$.

*The choice from each cover.* The
[diagonal selection theorem](alpha-branch-tower-diagonal.md)
gives $p$ such that each $z\in L$ belongs to $U_{n,p(n)}$ for
all sufficiently large $n$. Take $L\cap U_{n,p(n)}\in\mathcal U_n$.
Each chosen set is proper, so none can recur infinitely often,
as a point outside it would be missed each time. Thus the chosen
family is infinite and each point belongs to all but finitely
many of its members. $\blacksquare$
