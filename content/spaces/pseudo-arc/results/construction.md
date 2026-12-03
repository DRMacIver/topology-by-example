---
name: Crooked plane-chain refinements
status: lean
lean: TopologyByExample.PseudoArcConstruction.ChartChain.exists_next
---
## Statement

Let $C$ be the image under a Lipschitz homeomorphism $h : \mathbb{R}^2 \to \mathbb{R}^2$
fixing $(0, 0)$ and $(1, 0)$ of the straight rectangular chain with $N + 1$
links ($N \ge 1$) and vertical half-height $H_0 > 0$. For every $\rho > 0$,
there is a chain $D$ of the same form (also with its homeomorphism fixing
$(0, 0)$ and $(1, 0)$) that closure-refines $C$ and satisfies the *metric
crookedness* property with bound $\rho$: whenever $i \le j$, there exist
indices $i \le k \le l \le j$ such that
$$
d(x, y) < \rho \quad (x \in D_k,\ y \in D_j),
\qquad
d(x, y) < \rho \quad (x \in D_l,\ y \in D_i).
$$
In particular, taking $i = j$ gives $d(x, y) < \rho$ for any two points $x, y$
in the same link of $D$.

## Proof

*Finite crooked walks.* For each integer $n \ge 0$, we construct by induction on
$n$ a finite integer walk $w_0, \dots, w_L$ in $\{0, \dots, n\}$ from $w_0 = 0$
to $w_L = n$ with steps $|w_{r+1} - w_r| \le 1$. For $n \le 2$, take the
straight walk $0, \dots, n$. Given walks of heights $n + 1$ and $n + 2$,
construct a walk of height $n + 3$ by concatenating a walk of height $n + 2$,
the reflection $r \mapsto (n + 2) - v_r$ of a walk $v$ of height $n + 1$, and a
copy of the walk of height $n + 2$ shifted up by $1$. The three pieces run from
$0$ to $n + 2$, back down to $1$, and then up to $n + 3$.

We check by induction on $n$ that $w$ has the *return property*: whenever
$a \le b$ and $w_b - w_a > 2$, there exist indices $a \le c \le d \le b$ with
$w_c \ge w_b - 1$ and $w_d \le w_a + 1$ (and symmetrically, whenever $a \le b$
and $w_a - w_b > 2$, there exist $a \le c \le d \le b$ with $w_c \le w_b + 1$
and $w_d \ge w_a - 1$). For $n \le 2$ the hypothesis is vacuous. For height
$n + 3$, split by which of the three pieces contain $a$ and $b$:

- If $a$ and $b$ lie in the same piece, the inductive hypothesis applies
  directly (reflection exchanges upward and downward passages).
- If $a$ lies in the first piece and $b$ in the third, then for an upward
  passage the two junctions (at height $n + 2 \ge w_b - 1$ and height
  $1 \le w_a + 1$) provide $c$ and $d$. For a downward passage, we have
  $1 \le w_b < w_a \le n + 2$; because the middle piece runs from $n + 2$
  to $1$ with steps of size at most $1$, it visits $w_a$ at some index $a'$
  and thereafter visits $w_b$ at some $b' > a'$, so the inductive hypothesis
  on the middle piece produces $a' \le c \le d \le b'$ inside $[a, b]$.
- If the passage crosses a single junction, then one of the two adjacent pieces
  runs between its endpoint and the junction through both $w_a$ and $w_b$ (the
  first piece for an upward passage across $n + 2$, the middle piece for a
  downward passage across $n + 2$ or $1$, and the third piece for an upward
  passage across $1$); because steps have size at most $1$, restricting to a
  sub-passage inside that piece with endpoint heights $w_a$ and $w_b$ yields
  $c$ and $d$ by the inductive hypothesis.

Because every step has size at most $1$, every intermediate integer level
between any two visited heights is visited. Consequently, for any $a \le b$,
there exist $a \le c' \le d' \le b$ with $|w_{c'} - w_b| \le 2$ and
$|w_{d'} - w_a| \le 2$: take $c' = a$ and $d' = b$ when $|w_a - w_b| \le 2$; if
$w_b - w_a > 2$, take $c' \in [a, c]$ with $w_{c'} = w_b - 1$ and
$d' \in [c', d]$ with $w_{d'} = w_a + 1$, and symmetrically when $w_a - w_b > 2$.

*Drawing the traversal.* Extend the walk $w$ of height $n \ge 1$ to a
$1$-Lipschitz function $\tilde{w} : \mathbb{R} \to [0, n]$ by piecewise linear
interpolation on $[0, L]$, setting $\tilde{w}(u) = 0$ for $u \le 0$ and
$\tilde{w}(u) = n$ for $u \ge L$. Normalising gives a continuous
$(L/n)$-Lipschitz function $p : \mathbb{R} \to [0, 1]$, defined by
$p(t) = \tilde{w}(Lt)/n$, with $p(i/L) = w_i/n$, $p(0) = 0$, and $p(1) = 1$.
For any $\varepsilon > 0$, the map $H : \mathbb{R}^2 \to \mathbb{R}^2$ given by
$$
H(t, s) = \bigl(p(t) + s,\ \varepsilon(t - p(t) - s)\bigr)
$$
is a Lipschitz homeomorphism of $\mathbb{R}^2$ fixing $(0, 0)$ and $(1, 0)$,
with inverse
$$
H^{-1}(x, y) = \bigl(x + y/\varepsilon,\ x - p(x + y/\varepsilon)\bigr).
$$

Transport the straight rectangular chain $S'$ of $L + 1$ links and vertical
half-height $\eta > 0$ by $H$. For any point $(t, s)$ in the closure of the
$i$th link of $S'$, we have $|Lt - i| \le 3/4 < 1$, $-1 \le t \le 2$,
$0 \le p(t) \le 1$, and $|s| \le \eta$. Since $\tilde{w}$ is $1$-Lipschitz,
$|p(t) - w_i/n| \le |Lt - i|/n < 1/n$, so the image $(x, y) = H(t, s)$ lies in
the rectangle
$$
|x - w_i/n| \le \frac{1}{n} + \eta,
\qquad
|y| \le \varepsilon(2 + \eta).
$$
Consequently, any two points in links $H(S'_r)$ and $H(S'_s)$ whose integer
levels satisfy $|w_r - w_s| \le 2$ are at distance at most
$$
\max\left\{\frac{4}{n} + 2\eta,\ 2\varepsilon(2 + \eta)\right\}
$$
in the maximum metric $d$. By the return property of $w$, the chain $H(S')$
satisfies metric crookedness with any bound strictly larger than this maximum.

*Fitting the coarser chain.* Each normalised height $w_i/n \in [0, 1]$ lies
within $1/(2N)$ of a link centre $m/N$ ($0 \le m \le N$) of the coarse straight
chain. Thus the closure of each link $H(S'_i)$ lies inside the corresponding
coarse straight link whenever
$$
\frac{1}{n} + \eta < \frac{1}{4N}
\qquad\text{and}\qquad
\varepsilon(2 + \eta) < H_0.
$$
Let $K > 0$ be a Lipschitz constant for $h$. Choosing $n$ sufficiently large and
$\eta > 0$ sufficiently small so that $1/n + \eta < 1/(4N)$ and
$4/n + 2\eta < \rho/K$, and then choosing $\varepsilon > 0$ sufficiently small
so that $\varepsilon(2 + \eta) < H_0$ and $2\varepsilon(2 + \eta) < \rho/K$, we
obtain a chain $H(S')$ that closure-refines the coarse straight chain and has
metric crookedness bound $\rho/K$. Setting $D = (h \circ H)(S')$ preserves
closure refinement (since $h$ is a homeomorphism), fixes $(0, 0)$ and $(1, 0)$,
and multiplies distances by at most $K$, giving metric crookedness bound $\rho$.
$\blacksquare$
