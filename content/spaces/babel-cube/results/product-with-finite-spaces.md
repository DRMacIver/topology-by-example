---
name: Absorbing countable products of finite T₀ spaces
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_prod
order: 2
---
## Statement

Let $(Y_k)_{k \in K}$ be a countable family of nonempty finite T₀ spaces. Then
$\mathcal{B} \times \prod_{k \in K} Y_k$ is homeomorphic to $\mathcal{B}$.

## Proof

Write $\mathcal{N} = \prod_{(X, n) \in \mathcal{F} \times \mathbb{N}} X$, the product in which
every $X \in \mathcal{F}$ occurs countably infinitely often. For $p \ge 1$ let $L_p$ be the chain
$1 < 2 < \dots < p$ whose open sets are the upper sets $\{j, j + 1, \dots, p\}$ and $\emptyset$.
It is T₀, since of two points $i < j$ the open set $\{j, \dots, p\}$ contains $j$ and not $i$.
A product of T₀ spaces is T₀: two distinct points differ in some coordinate, an open set of that
factor contains exactly one of the two coordinates there, and its preimage under the projection
contains exactly one of the two points. So $X \times L_p$ is a finite T₀ space with $|X| \, p$
points for every $X \in \mathcal{F}$.

*Step 1: a countable product of nonempty finite T₀ spaces in which every homeomorphism class of
$\mathcal{F}$ occurs infinitely often is homeomorphic to $\mathcal{N}$.* Let $(Z_k)_{k \in L}$ be
such a family. Each $Z_k$ is a nonempty finite T₀ space, so it is homeomorphic to exactly one
member of $\mathcal{F}$. For each $X \in \mathcal{F}$ the set $L_X$ of indices $k$ with $Z_k$
homeomorphic to $X$ is therefore countably infinite, and the sets $L_X$ partition $L$. Choosing
bijections $L_X \to \{X\} \times \mathbb{N}$ gives a bijection $L \to \mathcal{F} \times \mathbb{N}$
matching each factor with a homeomorphic one, and the product of these homeomorphisms is a
homeomorphism $\prod_k Z_k \to \mathcal{N}$.

*Step 2: for every finite $E \subseteq \mathcal{F}$, the product $\prod_{X \notin E} X$ is
homeomorphic to $\mathcal{N}$.* Choose distinct primes $p_{(X, m)}$, one for each
$(X, m) \in \mathcal{F} \times \mathbb{N}$, with $p_{(X,m)}$ greater than $|X|$ and than the
cardinality of every member of $E$. Let $\varphi(X, m)$ be the member of $\mathcal{F}$
homeomorphic to $X \times L_{p_{(X,m)}}$. Its cardinality $|X| \, p_{(X,m)}$ exceeds the
cardinality of every member of $E$, so $\varphi(X, m) \notin E$; and $\varphi$ is injective: if
$|X| \, p = |X'| \, p'$ for distinct primes $p = p_{(X,m)}$ and $p' = p_{(X',m')}$, then $p$
divides $|X'|$, so $p \leq |X'| < p'$, and symmetrically $p' \leq |X| < p$, which is impossible.
Splitting the factors outside $E$ into those in the image of $\varphi$ and the rest $R$,
$$\prod_{X \notin E} X \;\cong\; \prod_{(X,m)} \bigl(X \times L_{p_{(X,m)}}\bigr) \times
\prod_{X \in R} X \;\cong\; \mathcal{N} \times \prod_{(X,m)} L_{p_{(X,m)}} \times
\prod_{X \in R} X .$$
The right-hand side is a countable product of nonempty finite T₀ spaces in which every class of
$\mathcal{F}$ occurs infinitely often (already in $\mathcal{N}$), so by Step 1 it is homeomorphic
to $\mathcal{N}$. Taking $E = \emptyset$, $\mathcal{B}$ is homeomorphic to $\mathcal{N}$.

*Step 3.* By Step 2, $\mathcal{B} \times \prod_k Y_k$ is homeomorphic to
$\mathcal{N} \times \prod_k Y_k$, a countable product of nonempty finite T₀ spaces in which every
class of $\mathcal{F}$ occurs infinitely often. By Step 1 it is homeomorphic to $\mathcal{N}$,
hence to $\mathcal{B}$. $\blacksquare$

In particular $\mathcal{B} \times Y \cong \mathcal{B}$ for every nonempty finite T₀ space $Y$.
The hypothesis T₀ cannot be dropped: $\mathcal{B}$ is [T₀](../spectral.md), while for a space $Y$ that
is not T₀ the product $\mathcal{B} \times Y$ contains the copy $\{b\} \times Y$ of $Y$ and so is
not T₀.
