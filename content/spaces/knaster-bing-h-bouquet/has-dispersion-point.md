---
value: true
status: lean
lean: TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
---
## Proof

We show that the apex $a$ is a dispersion point of $B(D)$: $B(D)$ is connected and
$B(D) \setminus \{a\}$ is totally disconnected.

*Connectedness.* For each $x \in D$, define $\iota_x : K \to B(D)$ by $\iota_x(p) = a$,
$\iota_x(b_0) = \beta(x)$, and $\iota_x(z) = \pi(x, z)$ for $z \in K^{\circ}$. By conditions
(1)–(3), $\iota_x$ is continuous. Because the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md)
is connected, each petal $\iota_x(K)$ is a connected subset of $B(D)$ containing $a$. Their union
is all of $B(D)$, so $B(D)$ is connected.

*Total disconnectedness of $B(D) \setminus \{a\}$.* Let $C \subseteq B(D) \setminus \{a\}$ be a
connected subset with at least two points. The projection $\rho : B(D) \setminus \{a\} \to D$
sending both $\beta(x)$ and $\pi(x, z)$ to $x$ is continuous, since $\rho^{-1}(V)$ is open in
$B(D) \setminus \{a\}$ whenever $V \subseteq D$ is open. Because
[Bing’s Example H is zero-dimensional](../bing-example-h/zero-dimensional.md) and Hausdorff, it is
totally separated (by
[zero-dimensional T₀ spaces are totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md))
and hence totally disconnected. Thus $\rho(C)$ is a singleton $\{x\}$, so $C$ lies in the single
punctured petal $\{\beta(x)\} \cup \{\pi(x, z) : z \in K^{\circ}\}$, which is homeomorphic to
$K \setminus \{p\}$. Because $p$ is a dispersion point of $K$, $K \setminus \{p\}$ is totally
disconnected, contradicting that $C$ has at least two points. Therefore $B(D) \setminus \{a\}$ is
totally disconnected. $\blacksquare$
