---
name: The one-point compactification of the line with two origins
status: lean
lean: TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint
order: 2
---
## Statement

The circle with two origins is homeomorphic to the
[one-point compactification](../../../operators/one-point-compactification.md) of the
[line with two origins](../../../families/lines-with-origins/index.md).

## Proof

Let $L$ be the line with two origins: the quotient of $\mathbb{R} \times \{0, 1\}$ identifying
$(x, 0)$ with $(x, 1)$ for $x \ne 0$, with $g_k(x) = [x, k]$ for $k \in \{0, 1\}$. Let
$L^* = L \cup \{\infty\}$ be its one-point compactification. The map $f([x, k]) = x$ from $L$ to the
real line is continuous, since $f \circ g_0$ and $f \circ g_1$ are the identity.

The circle is [homeomorphic to the one-point compactification](../../circle/results/one-point-compactification.md)
$\mathbb{R} \cup \{\infty\}$ of the real line; composing with a rotation of the circle, which is a
homeomorphism, there is a homeomorphism $h : \mathbb{R} \cup \{\infty\} \to S^1$ with $h(0) = 1$.
Put $c = h(\infty) \ne 1$. Define $\Phi : L^* \to X$ by $\Phi(\infty) = c$ and
$\Phi([x, k]) = [h(x), k]$. It is well defined and bijective, since $h$ is a bijection and $x = 0$
exactly when $h(x) = 1$, so the identifications on the two sides correspond. Its inverse $\Psi$
sends $c$ to $\infty$ and $[z, k]$, for $z \ne c$, to $[h^{-1}(z), k]$.

*Compact subsets of $L$.* Let $C \subseteq \mathbb{R}$ be compact. The set
$\widehat{C} = g_0(C) \cup g_1(C)$ is compact, and closed in $L$, since
$g_k^{-1}(\widehat{C}) = C$ for both $k$. Conversely, for $K \subseteq L$ closed and compact, each
$g_k^{-1}(K)$ is closed in the real line and contained in the compact set $f(K)$, as
$f \circ g_k$ is the identity, so it is compact.

*$\Psi$ is continuous.* Since $X$ carries the quotient topology, it suffices that each
$\Psi \circ \varphi_k$ is continuous, where $\varphi_k(z) = [z, k]$. Now
$\Psi \circ \varphi_k = \widehat{g}_k \circ h^{-1}$, where $\widehat{g}_k : \mathbb{R} \cup \{\infty\} \to L^*$
extends $g_k$ by $\widehat{g}_k(\infty) = \infty$. The map $\widehat{g}_k$ is continuous at the
points of $\mathbb{R}$, since $g_k$ is continuous and $\mathbb{R}$ and $L$ are open in their
one-point compactifications. At $\infty$: a neighbourhood of $\infty$ in $L^*$ contains
$\{\infty\} \cup (L \setminus K)$ for some closed compact $K \subseteq L$, and $\widehat{g}_k$ maps
the neighbourhood $\{\infty\} \cup (\mathbb{R} \setminus g_k^{-1}(K))$ of $\infty$ into it, since
$g_k^{-1}(K)$ is closed and compact.

*$\Phi$ is continuous.* On the open subset $L$ of $L^*$, $\Phi \circ g_k = \varphi_k \circ h$ is
continuous for both $k$, so $\Phi$ is continuous on $L$, which carries the quotient topology,
and hence at every point of $L$. At $\infty$: let $N$ be a neighbourhood of $c = [c, 0]$ in $X$.
Then $\varphi_0^{-1}(N)$ is a neighbourhood of $c$ in the circle, so it contains a neighbourhood
$V$ of $c$ with $1 \notin V$. The set $h^{-1}(V)$ is a neighbourhood of $\infty$, so it contains
$\{\infty\} \cup (\mathbb{R} \setminus C)$ for some compact $C \subseteq \mathbb{R}$, which we may
take to contain $0$. The set $\widehat{C}$ is closed and compact in $L$, so
$\{\infty\} \cup (L \setminus \widehat{C})$ is a neighbourhood of $\infty$ in $L^*$. Its points
other than $\infty$ are $[x, k]$ with $x \notin C$; then $h(x) \in V$ and $h(x) \ne 1$, so
$\Phi([x, k]) = [h(x), k] = [h(x), 0] \in \varphi_0(V) \subseteq N$. And $\Phi(\infty) = c \in N$.

So $\Phi$ is a homeomorphism. $\blacksquare$
