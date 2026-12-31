---
name: Spaces with a dispersion point that are not $T_D$ are finite
kind: implication
hypotheses: [has-dispersion-point, ~t-d]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_hasDispersionPoint_of_not_tdSpace
---
## Statement

Every space that [has a dispersion point](../properties/has-dispersion-point.md) and is not [$T_D$](../properties/t-d.md) is [finite](../properties/finite.md).

## Proof

Let $p$ be a dispersion point of $X$, so $X \setminus \{p\}$ is totally disconnected and hence [$T_1$](totally-disconnected-implies-t1.md). Every singleton $\{y\}$ with $y \neq p$ is closed in $X \setminus \{p\}$, so $\overline{\{y\}} \setminus \{p\} = \{y\}$. If $\{p\}$ were locally closed, say $\{p\} = U_0 \cap F_0$ with $U_0$ open and $F_0$ closed, then every singleton $\{y\}$ with $y \neq p$ would also be locally closed: if $p \notin \overline{\{y\}}$, then $\{y\} = \overline{\{y\}}$; if $p \in \overline{\{y\}}$, then $y \in U_0$ and hence $y \notin F_0$, so $\{y\} = F_0^c \cap \overline{\{y\}}$. That would make $X$ a $T_D$ space, contrary to hypothesis.

Thus $\{p\}$ is not locally closed, and in particular not closed. Consequently $S = \overline{\{p\}} \setminus \{p\}$ is nonempty, and every open neighbourhood $U$ of $p$ meets $S$ (otherwise $U \cap \overline{\{p\}} = \{p\}$, making $\{p\}$ locally closed). It follows that $S$ is connected: if $U$ and $V$ are open in $X$ with $S \subseteq U \cup V$ and both $U \cap S$ and $V \cap S$ nonempty, then $p$ must lie in both $U$ and $V$ (since every open neighbourhood of a point in $S \subseteq \overline{\{p\}}$ contains $p$), so $U \cap V$ is an open neighbourhood of $p$ and therefore meets $S$. Because $S \subseteq X \setminus \{p\}$ and $X \setminus \{p\}$ is totally disconnected, $S = \{q\}$ for a unique point $q \neq p$.

Now $p$ and $q$ are topologically indistinguishable: every open neighbourhood of $p$ meets $S = \{q\}$ and thus contains $q$, while $q \in \overline{\{p\}}$ implies that every open neighbourhood of $q$ contains $p$. Define $f : X \to X \setminus \{p\}$ by $f(p) = q$ and $f(x) = x$ for $x \neq p$. Because $p$ and $q$ belong to the same open sets, $f$ is continuous, and it is surjective onto $X \setminus \{p\}$. Since $X$ is connected (by [definition of having a dispersion point](../properties/has-dispersion-point.md)), $X \setminus \{p\} = f(X)$ is connected as well as totally disconnected, hence a singleton $\{q\}$. Therefore $X = \{p, q\}$ is finite. $\blacksquare$
