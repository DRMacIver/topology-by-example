---
name: Absorbing countable products of finite spaces
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_prod
order: 2
---
## Statement

Let $(Y_k)_{k \in K}$ be a countable family of nonempty finite spaces. Then
$\mathcal{B} \times \prod_{k \in K} Y_k$ is homeomorphic to $\mathcal{B}$.

## Proof

Write $\mathcal{N} = \prod_{(X, n) \in \mathcal{F} \times \mathbb{N}} X$, the product in which
every $X \in \mathcal{F}$ occurs countably infinitely often.

*Step 1: a countable product of nonempty finite spaces in which every homeomorphism class occurs
infinitely often is homeomorphic to $\mathcal{N}$.* Let $(Z_k)_{k \in L}$ be such a family. For
each $X \in \mathcal{F}$ the set $L_X$ of indices $k$ with $Z_k$ homeomorphic to $X$ is countably
infinite, and the sets $L_X$ partition $L$, since distinct members of $\mathcal{F}$ are not
homeomorphic. Choosing bijections $L_X \to \{X\} \times \mathbb{N}$ gives a bijection
$L \to \mathcal{F} \times \mathbb{N}$ matching each factor with a homeomorphic one, and the
product of these homeomorphisms is a homeomorphism $\prod_k Z_k \to \mathcal{N}$.

*Step 2: for every finite $E \subseteq \mathcal{F}$, the product $\prod_{X \notin E} X$ is
homeomorphic to $\mathcal{N}$.* Write $I_n$ for the indiscrete space on $n$ points. Choose distinct
primes $p_{(X, m)}$, one for each $(X, m) \in \mathcal{F} \times \mathbb{N}$, with $p_{(X,m)}$
greater than $|X|$ and than the cardinality of every member of $E$. Let $\varphi(X, m)$ be the
member of $\mathcal{F}$ homeomorphic to $X \times I_{p_{(X,m)}}$. Its cardinality
$|X| \, p_{(X,m)}$ exceeds the cardinality of every member of $E$, so $\varphi(X, m) \notin E$;
and $\varphi$ is injective: if $|X| \, p = |X'| \, p'$ for distinct primes $p = p_{(X,m)}$ and
$p' = p_{(X',m')}$, then $p$ divides $|X'|$, so $p \leq |X'| < p'$, and symmetrically
$p' \leq |X| < p$, which is impossible. Splitting
the factors outside $E$ into those in the image of $\varphi$ and the rest $R$,
$$\prod_{X \notin E} X \;\cong\; \prod_{(X,m)} \bigl(X \times I_{p_{(X,m)}}\bigr) \times
\prod_{X \in R} X \;\cong\; \mathcal{N} \times \prod_{(X,m)} I_{p_{(X,m)}} \times
\prod_{X \in R} X .$$
The right-hand side is a countable product of nonempty finite spaces in which every class occurs
infinitely often (already in $\mathcal{N}$), so by Step 1 it is homeomorphic to $\mathcal{N}$.
Taking $E = \emptyset$, $\mathcal{B}$ is homeomorphic to $\mathcal{N}$.

*Step 3.* By Step 2, $\mathcal{B} \times \prod_k Y_k$ is homeomorphic to
$\mathcal{N} \times \prod_k Y_k$, a countable product of nonempty finite spaces in which every
class occurs infinitely often. By Step 1 it is homeomorphic to $\mathcal{N}$, hence to
$\mathcal{B}$. $\blacksquare$

In particular $\mathcal{B} \times Y \cong \mathcal{B}$ for every nonempty finite space $Y$.
