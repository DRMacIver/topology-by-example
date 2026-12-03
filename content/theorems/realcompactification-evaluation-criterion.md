---
name: Identifying a realcompactification by real functions
kind: general
status: lean
lean: TopologyByExample.HewittRealcompactification.homeomorph
---
## Statement

Let $i : X \to Y$ be a continuous map with dense image into a
[realcompact](../properties/realcompact.md) space $Y$, and suppose that every
continuous function $f : X \to \mathbb{R}$ factors through $i$ via a continuous
function $E(f) : Y \to \mathbb{R}$ satisfying $E(f) \circ i = f$. Then $Y$ is
homeomorphic to the closure $\overline{e_X(X)}$ of the evaluation image
$$
e_X(X) \subseteq \mathbb{R}^{C(X, \mathbb{R})},
\qquad e_X(x)(f) = f(x),
$$
by a homeomorphism sending $i(x)$ to $e_X(x)$ for every $x \in X$.

## Proof

Put $P = \mathbb{R}^{C(X, \mathbb{R})}$ and $Q = \mathbb{R}^{C(Y, \mathbb{R})}$.
Define $F : Y \to P$ by $F(y)(f) = E(f)(y)$. Since each coordinate map $E(f)$
is continuous, $F$ is continuous, and $F(i(x))(f) = E(f)(i(x)) = f(x)$, so
$F \circ i = e_X$.

Define $R : P \to Q$ by $R(z)(g) = z(g \circ i)$ for $g \in C(Y, \mathbb{R})$;
then $R$ is continuous. For every $g \in C(Y, \mathbb{R})$, the continuous
functions $E(g \circ i)$ and $g$ on $Y$ agree on the dense set $i(X)$, and
because $\mathbb{R}$ is Hausdorff they are equal: $E(g \circ i) = g$. Hence
$R(F(y))(g) = E(g \circ i)(y) = g(y)$, so $R \circ F = e_Y$. Because $Y$ is
realcompact, the evaluation map $e_Y : Y \to Q$ is a
[closed embedding](realcompact-evaluation-criterion.md). Since $F$ is
continuous and $R \circ F = e_Y$ is an embedding, $F$ is an embedding with
inverse $e_Y^{-1} \circ R$ on $F(Y)$.

To see that $F(Y)$ is closed in $P$, put $A = R^{-1}(e_Y(Y))$, which is closed
in $P$ because $e_Y(Y)$ is closed in $Q$, and define the continuous map
$J = e_Y^{-1} \circ R|_A : A \to Y$. Then $F(Y) \subseteq A$, and for $z \in A$
we have $z \in F(Y)$ if and only if $F(J(z)) = z$ (since $z = F(y)$ implies
$J(z) = e_Y^{-1}(R(F(y))) = y$). Because $P$ is Hausdorff, the equaliser
$\{z \in A : F(J(z)) = z\}$ is closed in $A$ and hence closed in $P$.

Finally, continuity of $F$ and density of $i(X)$ in $Y$ give
$F(Y) = F(\overline{i(X)}) \subseteq \overline{F(i(X))} = \overline{e_X(X)}$.
Conversely, since $F(Y)$ is closed in $P$ and contains $e_X(X) = F(i(X))$, we
have $\overline{e_X(X)} \subseteq F(Y)$. Thus $F(Y) = \overline{e_X(X)}$, and
corestricting the embedding $F$ to $\overline{e_X(X)}$ gives the required
homeomorphism with $F(i(x)) = e_X(x)$ for all $x \in X$. $\blacksquare$

In particular, when $X$ is a dense subspace of a realcompact space $Y$ and
every continuous real-valued function on $X$ extends continuously to $Y$, taking
$i$ to be the inclusion identifies $Y$ with $\overline{e_X(X)}$ via a
homeomorphism fixing $X$ pointwise in this sense.
