---
name: Uniform cones with lexicographic height preserve complete regularity
kind: transfer
operator: pathless-cone
rule: all-implies
property: completely-regular
lean: instance
status: lean
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) over
a [completely regular](../properties/completely-regular.md) space is completely
regular.

## Proof

Let $C_K(X) = \{v\} \cup \bigl(X \times (K \setminus \{0_K\})\bigr)$ be the
uniform cone with lexicographic height over a completely regular space $X$, with
apex $v$, height space $K$, endpoints $0_K < 1_K$, and height function
$h : C_K(X) \to K$. Let $z \in U$ with $U \subseteq C_K(X)$ open. We construct a
continuous function $F : C_K(X) \to I$ with $F(z) = 0$ and $F = 1$ outside $U$.

The [lexicographically ordered Hilbert cube](../spaces/lexicographic-hilbert-cube/index.md)
$K$ is [completely linearly orderable](../spaces/lexicographic-hilbert-cube/complete-linearly-orderable.md),
hence compact and Hausdorff, and therefore completely regular.

*Case $z = v$.* By definition of the cone topology, there is $\varepsilon \in K$
with $\varepsilon > 0_K$ such that $\{v\} \cup (X \times (0_K, \varepsilon)) \subseteq U$.
Since $[0_K, \varepsilon)$ is an open neighbourhood of $0_K$ in $K$, complete
regularity of $K$ gives a continuous function $g : K \to I$ with $g(0_K) = 0$
and $g = 1$ on $[\varepsilon, 1_K]$. Then $F = g \circ h$ is continuous,
satisfies $F(v) = g(0_K) = 0$, and equals $1$ on $C_K(X) \setminus U$.

*Case $z = (x, t)$ with $t > 0_K$.* The open cylinder $X \times (K \setminus \{0_K\})$
is a product of completely regular spaces, hence completely regular, and
$U' = U \cap \bigl(X \times (K \setminus \{0_K\})\bigr)$ is an open neighbourhood
of $z$ in it. There is therefore a continuous function
$f : X \times (K \setminus \{0_K\}) \to I$ with $f(z) = 0$ and $f = 1$ on
$\bigl(X \times (K \setminus \{0_K\})\bigr) \setminus U'$.

Since $K$ is densely ordered, we may choose $a \in K$ with $0_K < a < t$. Because $(a, 1_K]$ is an
open neighbourhood of $t$ in $K$, complete regularity of $K$ gives a continuous
function $g : K \to I$ with $g(t) = 0$ and $g = 1$ on $[0_K, a]$. Define
$F : C_K(X) \to I$ by
$$
F(x', t') = \max\{f(x', t'), g(t')\} \quad \text{for } (x', t') \in X \times (K \setminus \{0_K\}),
\qquad F(v) = 1.
$$
Then $F$ is continuous on the open cylinder $X \times (K \setminus \{0_K\})$,
and it is identically $1$ on the open neighbourhood
$\{v\} \cup (X \times (0_K, a))$ of $v$, so $F$ is continuous on all of $C_K(X)$.
Moreover $F(z) = \max\{f(x, t), g(t)\} = 0$, while $F = 1$ outside $U$.
$\blacksquare$
