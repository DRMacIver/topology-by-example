---
name: 'Parametrised Halpern–Läuchli for tests with the Baire property'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.baire_levels
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$ and a nonnegative integer $d$. Put
$X=(2^{\mathbb N})^d$.
For each $k\in\mathbb N$ and finite $t\subseteq\mathbb N$ suppose
$g(k,t,\cdot)$ colours $X$ by a fixed nonempty finite set $D$.
Suppose each colour class has the *Baire property*, meaning that it
differs from an open set by a [meagre set](../glossary/meagre-and-nowhere-dense.md).

There are a positive $A\subseteq S$, a colour $e$ and a product
$P=\prod_{j<d}P_j$ of nonempty perfect subsets of $2^{\mathbb N}$
such that
$$
H(B)=\{k\in B:g(k,B\cap[0,k),x)=e\text{ for all }x\in P\}
$$
is infinite for every infinite $B\subseteq A$.
Moreover there are a positive $T\subseteq A$ and a map $\theta$
on subsets of $\mathbb N$ such that, for every $C\subseteq T$,
$$
\theta(C)\subseteq A,\qquad H(\theta(C))=\theta(C)\cap T=C.
$$
For $C,C'\subseteq T$ and $k\in T$, agreement of $C$ and $C'$ on
$[0,k]$ implies agreement of $\theta(C)$ and $\theta(C')$ there.

## Proof

Choose open representatives $O_{k,t,c}$ for the colour classes.
There are only countably many, so all agree with their classes on
one dense $G_\delta$ set $V=\bigcap_i V_i$, where each $V_i$ is
dense open. Indeed, remove the closures of the nowhere dense sets
covering the errors and use the [Baire category theorem](completely-metrizable-implies-baire.md).

Let a [box certify](halpern-lauchli-simultaneous-decisions.md)
$c$ for $(k,t)$ when it is contained in
$O_{k,t,c}\cap\bigcap_{i\le k}V_i$. Certification persists under
refinement. Every box contains a point of $V$, so by taking its
colour and shrinking the box about that point we obtain a certificate.

Extend $\{S\setminus F:F\in I\}$ to a [free ultrafilter](../glossary/filter-and-ultrafilter.md) $U$.
Every member is positive. Apply the
[diagonal levels theorem](halpern-lauchli-diagonal-levels.md)
to these decisions, obtaining $e$ and $(R_n)$ in $U$. A positive
diagonal $A$ for $(S\cap R_n)$ gives the product $P$.
For each infinite $B\subseteq A$, infinitely many $k\in B$ have
$$
P\subseteq O_{k,B\cap[0,k),e}\cap\bigcap_{i\le k}V_i.
$$
These $k$ are unbounded, so $P\subseteq V$ and every one of them
belongs to $H(B)$. Finally $H(B)\subseteq B$ and truncating $B$ at
any cutoff truncates $H(B)$ there too. The
[theorem on prescribing selected indices](prescribing-selected-indices.md)
therefore gives $T$ and $\theta$. $\blacksquare$
