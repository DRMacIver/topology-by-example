---
value: true
status: lean
lean: TopologyByExample.FilippovDisk.preconnectedSpace
lean_proof: TopologyByExample.FilippovDisk.preconnectedSpace required_pos_ch
---
## Proof

We show that $F(L)$ is path connected, and hence connected.

*Lifting straight line segments.* Let $a, b \in \overline{D}$ be distinct, and set
$u = (b - a)/|b - a| \in S^1$. Every straight line segment $[a, b] \subseteq \mathbb{C}$ is closed
with empty interior in $\mathbb{C}$ (moving perpendicular to $b - a$ leaves the segment), so it is
nowhere dense in $\mathbb{C}$. Because $L$ is a Luzin set, the parameter set
$S = \{t \in (0, 1) : (1 - t)a + tb \in L\}$ is countable. Choose an injection
$\operatorname{idx} : S \to \mathbb{N}$, set $w(s) = 2^{-(\operatorname{idx}(s) + 1)}$, and define
$$
h_-(t) = t + \sum_{s \in S,\, s < t} w(s), \qquad
h_+(t) = t + \sum_{s \in S,\, s \le t} w(s), \qquad M = h_+(1) \ge 1.
$$
For $x \in [0, M]$, set $\tau(x) = \sup\{t \in [0, 1] : h_-(t) \le x\}$. Using left approximation
of $h_-$ and right approximation of $h_+$, $\tau : [0, M] \to [0, 1]$ is continuous and
surjective with $\tau(0) = 0$, $\tau(M) = 1$, $0 < \tau(x) < 1$ for $0 < x < M$, and
$\tau(x) = s$ precisely on $[h_-(s), h_+(s)]$ for each $s \in S$.

Define $\gamma : I \to F(L)$ by setting $x(r) = M r$, $q(r) = (1 - \tau(x(r)))a + \tau(x(r))b \in \overline{D}$,
and for each $p \in L$:

- $\omega_p(r) = u$ if $p = a$, and $\omega_p(r) = -u$ if $p = b$;
- if $p = (1 - s)a + sb$ for some $s \in S$,
  $\omega_p(r) = (-u)\exp\!\bigl(i \pi \min(1, \max(0, (x(r) - h_-(s))/w(s)))\bigr)$;
- otherwise $\omega_p(r) = (q(r) - p)/|q(r) - p|$.

Each coordinate of $\gamma$ is continuous and satisfies $|q(r) - p|\,\omega_p(r) = q(r) - p$ for
every $p \in L$ (for $p = (1 - s)a + sb$, the direction is $-u$ when $x(r) < h_-(s)$, traverses a
semicircle while $q(r) = p$ on $[h_-(s), h_+(s)]$, and equals $(-u)e^{i\pi} = u$ when
$x(r) > h_+(s)$). Thus $\gamma$ is a continuous path in $F(L)$ with $\pi(\gamma(0)) = a$,
$\pi(\gamma(1)) = b$, $\pi(\gamma(r)) \in (a, b)$ for $r \in (0, 1)$, $\omega_a(0) = u$ when
$a \in L$, and $\omega_b(1) = -u$ when $b \in L$.

*Path connectedness.* Since $1 \notin D \supseteq L$, there is a unique point $z_0 \in F(L)$ with
$\pi(z_0) = 1$. Given any $z \in F(L)$, if $\pi(z) = 1$ then $z = z_0$. Otherwise, the lifted
segment from $1$ to $\pi(z)$ joins $z_0$ to a point $z'$ with $\pi(z') = \pi(z)$; if
$\pi(z) \notin L$ then $z' = z$, while if $\pi(z) = p \in L$ then $z'$ and $z$ are joined inside
the path-connected fibre $\pi^{-1}(\{p\}) \cong S^1$. Thus $F(L)$ is path connected and therefore
connected. $\blacksquare$
