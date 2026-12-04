---
name: Non-T₁ dispersion-free biconnected spaces are finite
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_not_t1_biconnected_not_dispersion
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is neither
[T₁](../properties/t1.md) nor possesses a
[dispersion point](../properties/has-dispersion-point.md) is
[finite](../properties/finite.md).

## Proof

Let $X$ be a non-T₁ biconnected space without a dispersion point, and choose distinct
points $a, b \in X$ with $b \in \overline{\{a\}}$. Since $\{a, b\}$ is nondegenerate
and connected, biconnectedness forces $X \setminus \{a, b\}$ to be totally
disconnected. We show that $|X \setminus \{a, b\}| \le 1$, so $|X| \le 3$ (and in
fact $|X| = 3$).

Suppose for contradiction that $X \setminus \{a, b\}$ has at least two points. Note
first that any connected subset $Y$ containing two distinct points $p, q$ whose
complements $Y \setminus \{p\}$ and $Y \setminus \{q\}$ are both totally disconnected
must equal $\{p, q\}$: otherwise a point $z \in Y \setminus \{p, q\}$ would sit inside
a separation of $Y \setminus \{p\}$ or $Y \setminus \{q\}$ yielding two disjoint
nondegenerate connected sets, or forcing a singleton dispersion component. Using this
fact, no point $x \notin \{a, b\}$ can lie in the closure of $\{a\}$ or $\{b\}$ nor
contain $a$ or $b$ in its closure: if $\{x, a\}$ or $\{x, b\}$ were connected, then
every nondegenerate connected subset $C \subseteq X \setminus \{a\}$ would have both
$b$ and $x$ as dispersion points (forcing $C = \{b, x\}$), after which $X \setminus \{x\}$
would be connected with both $a$ and $b$ as dispersion points, contradicting
$|X \setminus \{a, b\}| \ge 2$. In particular, $\{a, b\}$ is closed in $X$.

Because $b$ is not a dispersion point, $X \setminus \{b\}$ contains a nondegenerate
connected subset $C$; it must contain $a$ and at least two points of
$X \setminus \{a, b\}$ (since no pair $\{a, z\}$ is connected). Splitting the totally
disconnected set $C \setminus \{a\}$ into two nonempty separated pieces $U$ and $V$
gives two nondegenerate connected subsets $U \cup \{a\}$ and $V \cup \{a\}$. Because
$b \in \overline{\{a\}}$ and $\{a, b\}$ is closed, the map $\psi : X \setminus \{b\} \to X$
sending $a$ to $b$ and fixing $X \setminus \{a, b\}$ is continuous: the preimage of
an open set $W$ is $W \cap (X \setminus \{b\})$ when $b \in W$ (since $a \in W$),
and $W \setminus \{a, b\}$ when $b \notin W$ (open because $\{a, b\}$ is closed).
Thus $\psi(V \cup \{a\}) = V \cup \{b\}$ is a nondegenerate connected set disjoint
from $U \cup \{a\}$, contradicting biconnectedness. $\blacksquare$
