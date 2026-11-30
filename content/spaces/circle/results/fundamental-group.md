---
name: The fundamental group is $\mathbb{Z}$
status: lean
lean: TopologyByExample.Circle.nonempty_fundamentalGroup_mulEquiv_int
order: 1
---
## Statement

A *loop* at $x \in S^1$ is a continuous map $\gamma : [0, 1] \to S^1$ with
$\gamma(0) = \gamma(1) = x$. Two loops $\gamma$ and $\eta$ at $x$ are *homotopic*
if there is a continuous map $H : [0, 1] \times [0, 1] \to S^1$ with
$H(u, 0) = \gamma(u)$, $H(u, 1) = \eta(u)$ and $H(0, s) = H(1, s) = x$ for all
$u, s$. The *fundamental group* $\pi_1(S^1, x)$ is the set of homotopy classes of
loops at $x$, with the product $[\gamma][\eta] = [\gamma \cdot \eta]$, where
$\gamma \cdot \eta$ runs through $\gamma$ on $[0, 1/2]$ and then through $\eta$ on
$[1/2, 1]$, each at double speed.

For every point $x \in S^1$, the fundamental group $\pi_1(S^1, x)$ is isomorphic to
the additive group $\mathbb{Z}$ of integers.

## Proof

Let $p : \mathbb{R} \to S^1$, $p(t) = e^{it}$. It is continuous and surjective, and
$p(s) = p(t)$ exactly when $s - t \in 2\pi\mathbb{Z}$. We define the winding number
of a loop by lifting it through $p$, show that it is unchanged by homotopy, and
show that it is an isomorphism.

*Step 1: local inverses of $p$.* An open interval $(a, b)$ with
$b - a \le 2\pi$ is mapped by $p$ onto the open arc about $e^{i(a + b)/2}$ of
half-width $(b - a)/2$, which is open in $S^1$ (see the definition). Every open
subset of $\mathbb{R}$ is a union of such intervals, so $p$ is an open map. For
$z = e^{i\theta} \in S^1$ let $U_z = S^1 \setminus \{-z\}$. Then
$p^{-1}(U_z)$ is the disjoint union of the open intervals
$V_n = (\theta - \pi + 2\pi n, \theta + \pi + 2\pi n)$, $n \in \mathbb{Z}$, and $p$
maps each $V_n$ bijectively onto $U_z$. Being continuous and open, $p$ restricts
to a homeomorphism of $V_n$ onto $U_z$.

*Step 2: lifting paths.* Let $\gamma : [0, 1] \to S^1$ be continuous and let
$t_0 \in \mathbb{R}$ with $p(t_0) = \gamma(0)$. We show that there is exactly one
continuous $\tilde\gamma : [0, 1] \to \mathbb{R}$ with $p \circ \tilde\gamma = \gamma$
and $\tilde\gamma(0) = t_0$, the *lift* of $\gamma$ from $t_0$.

*Uniqueness.* If $\tilde\gamma$ and $\hat\gamma$ are two such lifts, the function
$(\tilde\gamma - \hat\gamma)/2\pi$ is continuous, takes integer values, and is
$0$ at $0$. By the intermediate value theorem it is constantly $0$.

*Existence.* The sets $\gamma^{-1}(U_z)$, $z \in S^1$, form an open cover of the
compact metric space $[0, 1]$. By the Lebesgue number lemma there is a partition
$0 = a_0 < a_1 < \dots < a_k = 1$ such that each $\gamma([a_{j-1}, a_j])$ lies in
some $U_{z_j}$. Suppose that $\tilde\gamma$ has been defined and is continuous on
$[0, a_{j-1}]$, with $p \circ \tilde\gamma = \gamma$ there (for $j = 1$, put
$\tilde\gamma(0) = t_0$). The point $\tilde\gamma(a_{j-1})$ lies over
$\gamma(a_{j-1}) \in U_{z_j}$, so in one of the intervals $V$ of Step 1 for
$U_{z_j}$. Let $q : U_{z_j} \to V$ be the inverse of $p$ on $V$, and put
$\tilde\gamma(u) = q(\gamma(u))$ for $u \in [a_{j-1}, a_j]$. At $a_{j-1}$ both
definitions give the unique point of $V$ over $\gamma(a_{j-1})$, so they agree, and
$\tilde\gamma$ is continuous on $[0, a_j]$, being continuous on the two closed
pieces. After $k$ steps $\tilde\gamma$ is defined on $[0, 1]$.

*Step 3: the winding number.* Fix $t_0$ with $p(t_0) = x$. For a loop $\gamma$ at
$x$, the lift $\tilde\gamma$ from $t_0$ ends over $x$, so
$\tilde\gamma(1) = t_0 + 2\pi n$ for a unique integer $n = \deg \gamma$.

*Step 4: homotopic loops have the same winding number.* First let $\alpha$ and
$\beta$ be loops at $x$ such that $\beta(u) \ne -\alpha(u)$ for every $u$. The
function $d = \tilde\beta - \tilde\alpha$ is continuous with $d(0) = 0$. If
$d(u) = \pi + 2\pi k$ for some integer $k$, then
$\beta(u) = p(\tilde\alpha(u) + \pi + 2\pi k) = -\alpha(u)$, which is excluded. So
$d$ never takes a value in $\pi + 2\pi\mathbb{Z}$, and by the intermediate value
theorem $d(u) \in (-\pi, \pi)$ for all $u$. Since $d(1)$ is a multiple of $2\pi$,
$d(1) = 0$, and $\deg \alpha = \deg \beta$.

Now let $H$ be a homotopy from $\gamma$ to $\eta$, and for $s \in [0, 1]$ let
$\gamma_s(u) = H(u, s)$, a loop at $x$. The map $H$ is uniformly continuous on the
compact metric space $[0, 1]^2$, so there is $\delta > 0$ with
$|H(u, s) - H(u, s')| < 2$ whenever $|s - s'| < \delta$. Antipodal points of $S^1$
are at distance $2$, so for such $s, s'$ the loops $\gamma_s$ and $\gamma_{s'}$ are
never antipodal, and $\deg \gamma_s = \deg \gamma_{s'}$. Passing from $s = 0$ to
$s = 1$ in steps shorter than $\delta$ gives $\deg \gamma = \deg \eta$. So
$\deg$ is well defined on $\pi_1(S^1, x)$.

*Step 5: $\deg$ is a homomorphism.* Let $\gamma$ and $\eta$ be loops at $x$ with
$\deg \gamma = m$ and $\deg \eta = n$. The path equal to $\tilde\gamma(2u)$ for
$u \le 1/2$ and to $\tilde\eta(2u - 1) + 2\pi m$ for $u \ge 1/2$ is well defined,
since $\tilde\gamma(1) = t_0 + 2\pi m = \tilde\eta(0) + 2\pi m$, and continuous,
starts at $t_0$, and lies over $\gamma \cdot \eta$, since $p$ has period $2\pi$. By
uniqueness it is the lift of $\gamma \cdot \eta$, and it ends at
$\tilde\eta(1) + 2\pi m = t_0 + 2\pi(m + n)$. So
$\deg(\gamma \cdot \eta) = \deg \gamma + \deg \eta$.

*Step 6: $\deg$ is surjective.* For $n \in \mathbb{Z}$ the loop
$u \mapsto p(t_0 + 2\pi n u)$ at $x$ has the lift $u \mapsto t_0 + 2\pi n u$, so its
winding number is $n$.

*Step 7: $\deg$ is injective.* Let $\deg \gamma = 0$. Then $\tilde\gamma(0) =
\tilde\gamma(1) = t_0$. The map $G(u, s) = (1 - s)\tilde\gamma(u) + s t_0$ is
continuous on $[0, 1]^2$, with $G(u, 0) = \tilde\gamma(u)$, $G(u, 1) = t_0$ and
$G(0, s) = G(1, s) = t_0$. So $p \circ G$ is a homotopy from $\gamma$ to the
constant loop at $x$, and $[\gamma]$ is the identity of $\pi_1(S^1, x)$. A
homomorphism with trivial kernel is injective.

So $\deg$ is an isomorphism of $\pi_1(S^1, x)$ onto $\mathbb{Z}$. $\blacksquare$
