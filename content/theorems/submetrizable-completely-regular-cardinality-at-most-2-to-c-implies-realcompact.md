---
name: Completely regular submetrizable spaces of cardinality at most $2^{\mathfrak{c}}$ are realcompact
kind: implication
hypotheses: [submetrizable, completely-regular, cardinality-at-most-2-to-c]
conclusion: realcompact
axioms: []
status: lean
lean: TopologyByExample.realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
references:
  - source: engelking
    locator: "3.11.B, 3.11.D"
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[submetrizable](../properties/submetrizable.md) space of
[cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md)
is [realcompact](../properties/realcompact.md).

## Proof

The argument proceeds in three steps.

1. *Discrete spaces of cardinality at most $2^{\mathfrak{c}}$ are realcompact.* If a
   discrete space $S$ is realcompact, then the discrete space $\{0, 1\}^S$ is also
   realcompact: given an ultrafilter $\mathcal{F}$ on $\{0, 1\}^S$ along which every
   real-valued function converges, define $f \in \{0, 1\}^S$ by setting $f(s) = 1$ if
   and only if $\{x : x(s) = 1\} \in \mathcal{F}$. If $\{f\} \notin \mathcal{F}$, pick
   for each $x \ne f$ a coordinate $g(x) \in S$ with $x(g(x)) \ne f(g(x))$. Pushing
   $\mathcal{F}$ forward along $g$ gives a real-convergent ultrafilter on discrete $S$,
   which must be principal at some $s_0 \in S$; hence $\{x : x(s_0) \ne f(s_0)\} \in \mathcal{F}$,
   a contradiction. Starting from the countable discrete space $\mathbb{N}$ (which is
   Lindelöf and hence realcompact) and applying this step twice shows that the discrete
   space of cardinality $2^{\mathfrak{c}}$, and therefore every discrete space of
   cardinality at most $2^{\mathfrak{c}}$, is realcompact.
2. *Metric spaces of cardinality at most $2^{\mathfrak{c}}$ are realcompact.* Let $M$
   be a metric space with $|M| \le 2^{\mathfrak{c}}$ and suppose for contradiction that
   a real-convergent ultrafilter $\mathcal{F}$ on $M$ has no limit. Cover $M$ by open
   sets $U_x \ni x$ with $U_x \notin \mathcal{F}$. Well-ordering the index set and
   forming Stone's $\sigma$-discrete open refinement $\{V_{n, i}\}_{n \in \mathbb{N}, i}$
   with $V_{n, i} \subseteq U_i$, build for each $n$ a continuous function
   $f_n : M \to [0, 1]$ supported on $\bigcup_i V_{n, i}$ so that
   $G(z) = \sum_{n=0}^\infty 2^{-n} f_n(z) > 0$ everywhere. Because $1 / G$ is
   continuous, $\lim_{\mathcal{F}} G > 0$, so some $f_m$ has limit $c > 0$ along
   $\mathcal{F}$. On the set $W = \{z : f_m(z) > 0\} \in \mathcal{F}$, each point lies
   in a unique $V_{m, h(z)}$. For any real function $\varphi$ on the nonempty index set
   $I'$ of level $m$, the weighted sum $\tilde{\varphi}$ matching $\varphi(i) f_m$ on
   $V_{m, i}$ is continuous on $M$, so $\varphi \circ h = \tilde{\varphi} / f_m$ on $W$
   converges along $\mathcal{F}$. Since $|I'| \le |M| \le 2^{\mathfrak{c}}$, the
   discrete space $I'$ is realcompact, forcing $V_{m, i_0} \in \mathcal{F}$ for some
   $i_0$, contradicting $U_{i_0} \notin \mathcal{F}$.
3. *Reduction from submetrizable to metric.* Let $d$ be a metric inducing a coarser
   metrizable topology $\tau'$ on $X$, and let $\mathcal{F}$ be a real-convergent
   ultrafilter on $X$. Then $\mathcal{F}$ is also real-convergent for $\tau'$, so by
   step 2 it converges in $\tau'$ to some $x_0 \in X$. If $\mathcal{F}$ failed to
   converge to $x_0$ in $X$, complete regularity would give an open neighbourhood $V$
   of $x_0$ with $V \notin \mathcal{F}$ and a continuous $h : X \to [0, 1]$ with
   $h(x_0) = 0$ and $h \equiv 1$ on $X \setminus V$. Then
   $k(x) = d(x, x_0) + (1 - h(x))$ is continuous, strictly positive everywhere on $X$,
   and converges to $0$ along $\mathcal{F}$, contradicting the convergence of $1 / k$
   along $\mathcal{F}$. Thus every real-convergent ultrafilter on $X$ converges, so $X$
   is realcompact. $\blacksquare$
