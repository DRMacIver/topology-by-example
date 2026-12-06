---
name: First-countable compact Hausdorff spaces have cardinality at most continuum
kind: implication
hypotheses:
- compact
- t2
- first-countable
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
---
## Statement

Every [first-countable](../properties/first-countable.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

If $X$ is empty the bound is trivial; otherwise fix $x_0 \in X$ and, for each $x \in X$, choose a countable open neighbourhood base $\mathcal{B}(x)$ at $x$. Construct an increasing transfinite chain $\langle F_\alpha : \alpha < \omega_1 \rangle$ of closed subsets of $X$, together with open families $\mathcal{U}_\alpha = \bigcup_{x \in F_\alpha} \mathcal{B}(x)$, by transfinite recursion so that $|F_\alpha| \le \mathfrak{c}$ for all $\alpha < \omega_1$: set $F_0 = \{x_0\}$; at a limit ordinal $\lambda < \omega_1$ let $F_\lambda = \overline{\bigcup_{\alpha < \lambda} F_\alpha}$; and at a successor stage $\alpha + 1$, pick one point $p(\mathcal{G}) \in X \setminus \bigcup \mathcal{G}$ for every finite subfamily $\mathcal{G} \subseteq \mathcal{U}_\alpha$ that does not cover $X$, and let $F_{\alpha+1}$ be the closure of $F_\alpha$ together with all chosen points $p(\mathcal{G})$.

Because $X$ is first-countable and Hausdorff, every point in the closure of a subset $A \subseteq X$ is the limit of a sequence in $A$, and limits of sequences are unique; hence $|\overline{A}| \le |A|^{\aleph_0}$. Together with $|\mathcal{U}_\alpha| \le \aleph_0 \cdot |F_\alpha| \le \mathfrak{c}$ and $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$, induction shows $|F_\alpha| \le \mathfrak{c}$ for every $\alpha < \omega_1$. Put $F = \bigcup_{\alpha < \omega_1} F_\alpha$; then $|F| \le \aleph_1 \cdot \mathfrak{c} = \mathfrak{c}$.

First-countability ensures that $F$ is closed: any point $y \in \overline{F}$ is the limit of a sequence $(y_n)$ in $F$, and because $\omega_1$ has uncountable cofinality there is some $\alpha < \omega_1$ with $\{y_n : n \in \mathbb{N}\} \subseteq F_\alpha$, giving $y \in \overline{F_\alpha} = F_\alpha \subseteq F$. Suppose for contradiction that there exists $z \in X \setminus F$. For each $x \in F$ pick $U_x \in \mathcal{B}(x)$ with $z \notin U_x$. Since $F$ is closed in the compact space $X$, it is compact and therefore covered by finitely many sets $U_{x_1}, \dots, U_{x_k}$. Choose $\alpha < \omega_1$ with $\{x_1, \dots, x_k\} \subseteq F_\alpha$. Then $\mathcal{G} = \{U_{x_1}, \dots, U_{x_k}\}$ is a finite subfamily of $\mathcal{U}_\alpha$ that misses $z$ and thus does not cover $X$. By construction, the chosen point $p(\mathcal{G})$ lies in $F_{\alpha+1} \subseteq F$ yet outside $\bigcup \mathcal{G}$, contradicting $F \subseteq \bigcup \mathcal{G}$. Hence $X = F$ and $|X| \le \mathfrak{c}$. $\blacksquare$
