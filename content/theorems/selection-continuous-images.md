---
name: Continuous-image characterisations of Hurewicz and Menger spaces
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.continuous_image_characterisations
references:
- source: tsaban-zdomskyy-2010-scales
  locator: Theorem 2.1
---
## Statement

Let $X$ be a [zero-dimensional](../properties/zero-dimensional.md)
[Lindelöf](../properties/lindelof.md) space, and equip
$\mathbb{N}^{\mathbb{N}}$ with the product topology of discrete copies of
$\mathbb{N}$. Then:

- $X$ is [Hurewicz](selection-principles.md) if and only if every continuous
  image of $X$ in $\mathbb{N}^{\mathbb{N}}$ is
  [eventually bounded](bounding-dominating-splitting-numbers.md).
- $X$ is [Menger](selection-principles.md) if and only if no continuous image
  of $X$ in $\mathbb{N}^{\mathbb{N}}$ is
  [dominating](bounding-dominating-splitting-numbers.md).

## Proof

*Bounded or nondominating images give selections.*
If $X$ is empty, both selection properties hold vacuously. Suppose $X$ is
nonempty, and let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open
covers of $X$ (with no finite subcovers, in the Hurewicz case). Because $X$ is
zero-dimensional and Lindelöf, each $\mathcal{U}_n$ can be refined to a
nonempty countable cover by clopen sets, which we enumerate (with repetitions
if finite) as $(V_{n,m})_{m \in \mathbb{N}}$, choosing $U_{n,m} \in \mathcal{U}_n$
with $V_{n,m} \subseteq U_{n,m}$. Define $f : X \to \mathbb{N}^{\mathbb{N}}$ by
$$
f(x)(n) = \min \{m \in \mathbb{N} : x \in V_{n,m}\}.
$$
Then $f$ is continuous, because for each $n, m \in \mathbb{N}$ the coordinate
preimage $\{x \in X : f(x)(n) = m\} = V_{n,m} \setminus \bigcup_{k < m} V_{n,k}$
is clopen.

Suppose first that $f(X)$ is eventually bounded by $g \in \mathbb{N}^{\mathbb{N}}$,
and set $\mathcal{F}_n = \{U_{n,0}, \dots, U_{n, g(n)}\}$ and
$W_n = \bigcup \mathcal{F}_n$. For every $x \in X$, $f(x)(n) \le g(n)$ holds
for all sufficiently large $n$, so $x \in V_{n, f(x)(n)} \subseteq W_n$ for all
sufficiently large $n$. When no $\mathcal{U}_n$ has a finite subcover, every
$W_n$ is a proper open subset of $X$. Moreover, $\{W_n : n \in \mathbb{N}\}$
must be infinite: if it were finite, some proper subset $W$ would appear as
$W_n$ for infinitely many $n$, and any point $x \in X \setminus W$ would fail
to lie in $W_n$ for infinitely many $n$. Thus $\{W_n : n \in \mathbb{N}\}$ is a
$\gamma$-cover, proving that $X$ is Hurewicz.

Suppose next that $f(X)$ is not dominating, and choose
$g \in \mathbb{N}^{\mathbb{N}}$ that is not eventually dominated by $f(x)$ for
any $x \in X$. Then for each $x \in X$ there exists $n \in \mathbb{N}$ with
$f(x)(n) \le g(n)$, so $x \in V_{n, f(x)(n)} \subseteq \bigcup_{k \le g(n)} U_{n,k}$.
The finite selections $\mathcal{F}_n = \{U_{n,0}, \dots, U_{n, g(n)}\}$
therefore have union covering $X$, proving that $X$ is Menger.

*Selections control continuous images.*
Let $f : X \to \mathbb{N}^{\mathbb{N}}$ be continuous. If every coordinate
$i \in \mathbb{N}$ is bounded on $f(X)$, say $f(x)(i) \le g(i)$ for all
$x \in X$, then $f(X)$ is bounded pointwise by $g$ (hence eventually bounded,
and not dominating because no $f(x)$ eventually dominates $g + 1$).

Otherwise choose a coordinate $j \in \mathbb{N}$ such that
$\{f(x)(j) : x \in X\}$ is unbounded. For each $n, m \in \mathbb{N}$, put
$$
U_{n,m} = \{x \in X : f(x)(i) \le m \text{ for all } i \le n + j\}.
$$
Each $U_{n,m}$ is clopen and increases with $m$, and
$\mathcal{U}_n = \{U_{n,m} : m \in \mathbb{N}\}$ covers $X$ (taking
$m = \max_{i \le n + j} f(x)(i)$ for a given $x$). Because $j \le n + j$ and
the $j$-th coordinate is unbounded on $X$, no $U_{n,m}$ equals $X$, so
$\mathcal{U}_n$ has no finite subcover.

If $X$ is Hurewicz, choose finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$
whose unions $V_n = \bigcup \mathcal{F}_n$ form a $\gamma$-cover of $X$. Since
the $U_{n,m}$ increase with $m$, choose $g(n) \in \mathbb{N}$ with
$V_n \subseteq U_{n, g(n)}$. Because a $\gamma$-cover is infinite, choose a
strictly increasing sequence $e(0) < e(1) < \cdots$ such that the sets
$V_{e(k)}$ are pairwise distinct. Every $x \in X$ belongs to $V_{e(k)}$ for all
sufficiently large $k$. Since $k \le e(k) \le e(k) + j$, membership in
$V_{e(k)} \subseteq U_{e(k), g(e(k))}$ gives $f(x)(k) \le g(e(k))$ for all
sufficiently large $k$. Thus $k \mapsto g(e(k))$ eventually bounds $f(X)$.

If $X$ is Menger, apply the Menger property to each tail
$(\mathcal{U}_{n+r})_{n \in \mathbb{N}}$ ($r \in \mathbb{N}$) to obtain finite
subfamilies $\mathcal{F}^{(r)}_n \subseteq \mathcal{U}_{n+r}$ whose union
covers $X$. For each $m \in \mathbb{N}$, put
$\mathcal{G}_m = \bigcup_{r \le m} \mathcal{F}^{(r)}_{m-r} \subseteq \mathcal{U}_m$;
this is finite, and every $x \in X$ lies in $\bigcup \mathcal{G}_m$ for
infinitely many $m$ (for each $r$, pick $n$ with
$x \in \bigcup \mathcal{F}^{(r)}_n \subseteq \bigcup \mathcal{G}_{n+r}$).
Choose $g(m) \in \mathbb{N}$ with $\bigcup \mathcal{G}_m \subseteq U_{m, g(m)}$.
If $f(X)$ were dominating, some $x \in X$ would satisfy
$f(x)(m) \ge g(m) + 1$ for all sufficiently large $m$; choosing such an $m$
with $x \in \bigcup \mathcal{G}_m \subseteq U_{m, g(m)}$ yields
$f(x)(m) \le g(m)$ (since $m \le m + j$), a contradiction. $\blacksquare$
