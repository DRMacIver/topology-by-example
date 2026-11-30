---
name: Weakly locally compact metrizable spaces are completely metrizable
kind: implication
hypotheses: [metrizable, weakly-locally-compact]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000065]
---
## Statement

Every [metrizable](../properties/metrizable.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[completely metrizable](../properties/completely-metrizable.md).

## Proof

Let $X$ be metrizable and weakly locally compact, and choose a metric $d$
inducing its topology. Let $(\hat X, \hat d)$ be the completion of $(X, d)$: a
complete metric space containing $X$ as a dense subset on which $\hat d$
restricts to $d$. Then $X$, with the topology of $d$, is a subspace of
$\hat X$. We show that $X$ is open in $\hat X$ and that an open subset of a
complete metric space is completely metrizable.

*Claim 1: $X$ is open in $\hat X$.* Let $x \in X$. Choose a compact set
$K \subseteq X$ and a set $W$ open in $X$ with $x \in W \subseteq K$, and write
$W = O \cap X$ with $O$ open in $\hat X$. The set $K$ is compact as a subset of
$\hat X$, so it is closed in the Hausdorff space $\hat X$. Every point
$z \in O$ lies in $\overline{O \cap X}$ (closure in $\hat X$): an open set $N$
containing $z$ gives a nonempty open set $N \cap O$, which meets the dense set
$X$. Hence
$$O \subseteq \overline{O \cap X} = \overline{W} \subseteq \overline{K} = K \subseteq X,$$
and $O$ is an open set of $\hat X$ with $x \in O \subseteq X$. So $X$ is open in
$\hat X$.

*Claim 2: if $(M, \rho)$ is a complete metric space and $U \subseteq M$ is open,
then $U$ is completely metrizable.* If $U = M$ there is nothing to prove.
Otherwise $F = M \setminus U$ is closed and nonempty, and
$\rho(x, F) = \inf_{z \in F} \rho(x, z)$ satisfies
$|\rho(x, F) - \rho(y, F)| \le \rho(x, y)$, so it is continuous, and
$\rho(x, F) > 0$ for $x \in U$, since $F$ is closed. So
$\varphi(x) = 1 / \rho(x, F)$ is a continuous real function on $U$. For
$x, y \in U$ let
$$\rho'(x, y) = \rho(x, y) + |\varphi(x) - \varphi(y)|.$$
This is a metric on $U$: it is symmetric, $\rho'(x, y) = 0$ only if
$\rho(x, y) = 0$, that is $x = y$, and the triangle inequality holds for each
of the two terms, hence for their sum.

The metric $\rho'$ induces the subspace topology of $U$. Since
$\rho \le \rho'$, every $\rho$-ball of $U$ contains the $\rho'$-ball of the same
centre and radius. Conversely, let $x \in U$ and $\varepsilon > 0$. By
continuity of $\varphi$ there is $\delta > 0$ with
$|\varphi(x) - \varphi(y)| < \varepsilon / 2$ whenever $y \in U$ and
$\rho(x, y) < \delta$; then the $\rho$-ball in $U$ of centre $x$ and radius
$\min(\delta, \varepsilon / 2)$ lies in the $\rho'$-ball of radius
$\varepsilon$.

The metric $\rho'$ is complete. Let $(x_n)$ be a $\rho'$-Cauchy sequence in $U$.
It is $\rho$-Cauchy, so it converges in $M$ to some point $p$, and
$(\varphi(x_n))$ is a Cauchy sequence of reals, so $\varphi(x_n) \le B$ for some
$B > 0$ and every $n$. Then $\rho(x_n, F) \ge 1 / B$ for every $n$, and by continuity
$\rho(p, F) \ge 1 / B > 0$, so $p \notin F$, that is $p \in U$. Since $x_n \to p$
for $\rho$ and the two metrics induce the same topology on $U$, $x_n \to p$ for
$\rho'$.

*Conclusion.* By Claim 1, $X$ is an open subset of the complete metric space
$\hat X$, and its topology is the subspace topology. By Claim 2 it is
completely metrizable. $\blacksquare$
