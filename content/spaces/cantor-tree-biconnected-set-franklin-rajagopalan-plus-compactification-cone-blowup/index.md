---
name: "Cone blow-up of the Cantor tree biconnected set over the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamConeFranklin.FranklinPlusCone.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamConeFranklin.FranklinPlusCone.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamConeFranklin.FranklinPlusCone.nontrivial}
lean:
  type: TopologyByExample.LiphamConeFranklin.FranklinPlusCone
  module: TopologyByExample.Spaces.LiphamConeFranklin
forms:
  subject: "the cone blow-up of the Cantor tree biconnected set over the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology"
---
## Definition

Let $M$ be the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), a subset of the
plane with metric $d$, let $D$ be its countable dense core, and fix a point $p \in M \setminus D$.
Let $F$ be the [disjoint sum](../../operators/sum.md) of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md) and the [one-point compactification of the rational sequence topology](../rational-sequence-compactification/index.md). It is separable, Hausdorff and totally disconnected. Let $C_u(F)$ be the [uniform-height cone](../../operators/uniform-cone.md) over $F$, with apex $v$
and further points $(f, t)$, $0 < t \le 1$.

Choose a dense sequence $(f_n)$ in $F$ and a sequence $(n_k)_{k \ge 0}$ of natural numbers that takes
every value infinitely often. Cut $(0, 1]$ into the intervals $I_k = (1/(k+2), 1/(k+1)]$, and let
$\tau_k \colon I_k \to [0, 1]$ be the tent function, equal to $0$ at both ends of $I_k$, to $1$ at its
midpoint, and linear on each half. Define a continuous curve $\gamma \colon (0, \infty) \to C_u(F)$ by
$\gamma(s) = (f_{n_k}, \tau_k(s))$ if $s \in I_k$ and $\tau_k(s) > 0$, and $\gamma(s) = v$ otherwise.
The space is the subspace of $M \times C_u(F)$
$$X = \{(x, \gamma(d(x, p))) : x \in M \setminus \{p\}\} \cup \{(p, (f, 1)) : f \in F\}.$$

The first of these two sets, $G$, is open in $X$ and homeomorphic to $M \setminus \{p\}$. The second,
$\Phi$, is closed and homeomorphic to $F$. A neighbourhood base at the point $(p, (f, 1))$ of $\Phi$
is formed by the sets $N(V, \varepsilon)$, where $V$ is an open neighbourhood of $f$ in $F$ and
$0 < \varepsilon < 1$: such a set consists of the points $(p, (f', 1))$ with $f' \in V$ and the points
of $G$ with $d(x, p) < \varepsilon$ and $\gamma(d(x, p)) = (f', t)$ for some $f' \in V$ and
$t > 1 - \varepsilon$. Since $M$ is connected, $d(x, p)$ takes all small positive values, and each
$f_n$ is used on infinitely many of the intervals $I_k$; so $G$ is dense in $X$. The first coordinate gives a continuous surjection $\pi \colon X \to M$ whose fibre
over $p$ is $\Phi$ and whose other fibres are single points.

## Description

The space is [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md) but a
[countable dispersion set](has-countable-dispersion-set.md). It is [Hausdorff](t2.md) and
[separable](separable.md), and it is neither [locally connected](locally-connected.md),
[σ-compact](sigma-compact.md) nor [compact](compact.md). The points of $G$ have metrizable
neighbourhoods while some point of $\Phi$ has none, so it is neither [homogeneous](homogeneous.md) nor
[countable dense homogeneous](countable-dense-homogeneous.md). It is [normal](normal.md), [completely regular](completely-regular.md) and [regular](regular.md) but
neither [perfectly normal](perfectly-normal.md) nor [paracompact](paracompact.md). It is neither
[first countable](first-countable.md) nor [Lindelöf](lindelof.md).
