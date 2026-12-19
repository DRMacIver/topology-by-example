---
name: Finitely many translates detecting escape by powers
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_sampled_trapping
concerns:
  properties: [locally-compact, t2, first-countable, admits-topological-group-structure]
---
## Statement

Let $G$ be a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group and let $X\subseteq G$
be compact. Suppose $B$ is a compact neighbourhood of $1$, $R$ is open
with $B\subseteq R$, and $K$ is compact with $1\in K$ and
$R(B^2)^{-1}\subseteq K$.

For each $m\in\mathbb N$ there is a finite $T\subseteq G$ with the
following property. For every symmetric $Q$ containing $1$ and every
$n>0$ with $Q^n\subseteq B$, where $Q^n$ denotes products of $n$ members
of $Q$, there is a continuous $\Phi:G\to\mathbb R$ such that for
$x\in X$ and $q\in Q$,
$$
\bigl(\forall t\in T,\ \Phi(tx)=\Phi(txq)\bigr)
\quad\Longrightarrow\quad
q^j\in K\quad(0\le j\le mn).
$$

## Proof

We find the translates before choosing $Q$ and $n$, by comparing
increments of the averaged weight in
[quantitative trapping](locally-compact-group-quantitative-trapping.md).

*Choosing the translates.* Take left Haar measure $\mu$ and a continuous
$\eta:G\to[0,1]$ equal to one on $B$ and zero outside $R$. Put
$O=\operatorname{int} B$ and choose $\varepsilon>0$ with
$m\varepsilon\mu(B^3)<\mu(O)$. For each pair $(a,x)\in K\times X$
take $t=ax^{-1}$. Then
$$
|\eta(ay)-\eta(txy)|<\varepsilon\qquad(y\in B^3).
$$
By compactness of $B^3$ the same $t$ works throughout a neighbourhood
of the pair. A finite subcover gives $T$ so that every pair has such a
$t\in T$.

*Detecting a drop.* Given $Q$ and $n$, take
$$
\psi(y)=\sum_{j=0}^{n-1}\mathbf 1_{Q^jO}(y),\qquad
\Phi(a)=\int_G\eta(ay)\psi(y)\,d\mu(y).
$$
As in quantitative trapping, $\Phi(1)\ge n\mu(O)$ and $\Phi$ vanishes
off $K$. The integrand is bounded by $n\mathbf 1_{B^2}$ and continuous
in $a$. Dominated convergence and first countability give continuity
of $\Phi$.

Fix $x\in X$ and $q\in Q$ with equal sample values as in the statement.
The increment $D(a)=\Phi(aq)-\Phi(a)$ is the integral with $\psi(y)$
replaced by $\psi(q^{-1}y)-\psi(y)$, a function of absolute value at
most one vanishing outside $B^3$. For $a\in K$ use a translate $t$
chosen for $(a,x)$. Then
$$
|D(a)|=|D(a)-D(tx)|\le\varepsilon\mu(B^3).
$$
If $q^j$ is the first power outside $K$, summing the increments up to
that exit gives $n\mu(O)\le j\varepsilon\mu(B^3)$. Thus $j>mn$.
$\blacksquare$
