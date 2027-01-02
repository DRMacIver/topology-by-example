---
name: Amalgamation of convergent sets in the Laver model
kind: implication
hypotheses: [alpha-2]
conclusion: alpha-1
axioms: [laver-principles]
status: lean
lean: TopologyByExample.Alpha.one_of_two_of_laver
references:
  - source: dow-1990-two-classes
    locator: 'pp. 241–247'
    note: 'The implication in the Laver model, as attributed in §4 of Miller and Tsaban.'
  - source: miller-tsaban-laver
    locator: 'Proof of Theorem 3.4, Proposition 3.7 and §4 before Corollary 4.4'
    note: 'The hitting-family argument for covers and the statement for arbitrary spaces.'
---
## Statement

Assume [small $\omega$-hitting subfamilies and a large bounding number](../axioms/laver-principles.md).
Every [$\alpha_2$ space](../properties/alpha-2.md) is then
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x\in X$ and countably infinite sets $S_n$ converging to $x$.
We seek one set converging to $x$ that contains all but finitely many
points of each $S_n$. By [heredity](alpha-properties-hereditary.md)
we may pass to the subspace $\{x\}\cup\bigcup_n S_n$ and enumerate
it by $\mathbb N$. The sets $S_n$ may overlap.

*An $\omega$-hitting family.* Let $\mathcal H$ consist of the infinite
sets $B$ for which some $V$ converges to $x$ and
$$
 (S_n\cap B)\setminus V\quad\text{is finite for every }n.
$$
Here convergence means that only finitely many points of $V$ lie outside
each neighbourhood of $x$.

Consider a sequence of infinite test sets $A_i$. Whenever some
$A_i\cap S_n$ is infinite, choose one such intersection as $T_i$.
For the remaining indices put $T_i=S_0$. All $T_i$ converge to $x$,
so $\alpha_2$ gives a set $V$ converging to $x$ and meeting every
$T_i$ infinitely often.

For each remaining index $i$, add to $V$ the infinite set
$A_i\setminus\bigcup_{n\le i}S_n$. Call the resulting set $B$.
It meets every $A_i$ infinitely often. Only the additions with $i<n$
can meet $S_n$, and each of these meets $S_n$ in finitely many points.
Thus $B\in\mathcal H$, proving the claim.

*One bound for all the rows.* Choose an $\omega$-hitting
$\mathcal G\subseteq\mathcal H$ of size at most $\aleph_1$.
For each $B\in\mathcal G$ fix a witness $V_B$ and a function $b_B$
such that every point of $(S_n\cap B)\setminus V_B$ has index at most
$b_B(n)$. Choose $g$ eventually dominating all $b_B$. Put
$$
 W=\bigcup_n\{j\in S_n:j>g(n)\}.
$$
This set contains almost all of every $S_n$.

Let $U$ be a neighbourhood of $x$. If $W\setminus U$ were infinite,
some $B\in\mathcal G$ would meet it infinitely often, by applying
the hitting property to the constant sequence. Take $N$ such that
$b_B(n)\le g(n)$ for $n\ge N$. Then
$$
 B\cap(W\setminus U)\subseteq
 (V_B\setminus U)\cup\bigcup_{n<N}(S_n\setminus U).
$$
The right hand side is finite, a contradiction. Thus $W$ converges
to $x$. $\blacksquare$

Under [CH](../axioms/ch.md), the
[first matrix example](../spaces/matrix-alpha-1-5/index.md) has
[$\alpha_{1.5}$](../properties/alpha-1-5.md), hence
[$\alpha_2$](alpha-1-5-implies-alpha-2.md), and fails $\alpha_1$.

The [Cohen trace hypothesis](../axioms/cohen-row-traces.md) separates
the two universal implications. It gives
[$\alpha_{1.5}\Rightarrow\alpha_1$](cohen-alpha-1-5-implies-alpha-1.md)
together with [a countable counterexample](cohen-alpha-2-without-1-5.md)
to $\alpha_2\Rightarrow\alpha_1$, since
[$\alpha_1$ implies $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).

When $\mathfrak b=\mathfrak c$ there is an
[exact hitting criterion](alpha-hitting-two.md) for this implication.
