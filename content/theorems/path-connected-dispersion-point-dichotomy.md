---
name: Neighbourhood dichotomy at a dispersion point
kind: general
concerns: {properties: [path-connected, has-dispersion-point, locally-path-connected, ultraconnected]}
status: lean
lean: TopologyByExample.dispersion_specialization_dichotomy
references:
  - {source: gao-path-dispersion, locator: "answer of 2 November 2024"}
---
## Statement

Let $p$ be a [dispersion point](../properties/has-dispersion-point.md) of a
[path-connected](../properties/path-connected.md) space $X$. Then either
$\overline{\{p\}} = X$, or $p \in \overline{\{q\}}$ for every $q \in X$
(equivalently, every open neighbourhood of $p$ is $X$).

## Proof

For every $q \in X \setminus \{p\}$, we have $\overline{\{q\}} \subseteq \{p, q\}$:
otherwise some $z \in \overline{\{q\}} \setminus \{p, q\}$ would give a subset
$\{q, z\}$ lying between $\{q\}$ and $\overline{\{q\}}$, which is
[connected](preconnected-between-closure.md) with two points in the totally
disconnected subspace $X \setminus \{p\}$.

We first show that every $q \in X$ satisfies either $q \in \overline{\{p\}}$ or
$p \in \overline{\{q\}}$. Suppose instead that $q \notin \overline{\{p\}}$ and
$p \notin \overline{\{q\}}$. Then $q \ne p$, so $\overline{\{q\}} \subseteq \{p, q\}$
together with $p \notin \overline{\{q\}}$ forces $\overline{\{q\}} = \{q\}$,
meaning that $\{q\}$ is closed in $X$. Since $X$ is path-connected, there is a
continuous path $\gamma : I \to X$ with $\gamma(0) = q$ and $\gamma(1) = p$.
Set $F = \gamma^{-1}(\{q\})$; then $F$ is closed in $I$.

To see that $F$ is also open in $I$, take any $t \in F$. Then $\gamma(t) = q \in X \setminus \overline{\{p\}}$,
which is open in $X$. By continuity of $\gamma$ and local connectedness of $I$,
there is a connected open neighbourhood $A$ of $t$ in $I$ such that
$\gamma(A) \subseteq X \setminus \overline{\{p\}} \subseteq X \setminus \{p\}$.
Then $\gamma(A)$ is a connected subset of the totally disconnected subspace
$X \setminus \{p\}$ containing $q$, so $\gamma(A) = \{q\}$ and hence
$A \subseteq F$. Thus $F$ is clopen in $I$, with $0 \in F$ and $1 \notin F$
(since $p \ne q$), contradicting the connectedness of $I$.

Now suppose $\overline{\{p\}} \ne X$, and choose $q \in X \setminus \overline{\{p\}}$.
By the preceding paragraph, $p \in \overline{\{q\}}$. Let $x \in X$. If
$x \in \overline{\{p\}}$, then
$x \in \overline{\{p\}} \subseteq \overline{\{q\}} \subseteq \{p, q\}$; since
$q \notin \overline{\{p\}}$, we have $x \ne q$ and therefore $x = p$, so
$p \in \overline{\{x\}}$. If instead $x \notin \overline{\{p\}}$, then the
preceding paragraph gives $p \in \overline{\{x\}}$. Hence $p \in \overline{\{x\}}$
for every $x \in X$, which means that every open neighbourhood of $p$ contains
every point of $X$. $\blacksquare$
