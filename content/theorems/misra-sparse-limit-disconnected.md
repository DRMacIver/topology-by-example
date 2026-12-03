---
name: Disconnectedness of the sparse Misra attachment limit
kind: general
status: lean
lean: TopologyByExample.MisraSparse.not_connectedSpace
concerns:
  spaces: [misra-e0]
references:
- source: misra-1972
  locator: Example 5.3 and Theorem 5.4, pp. 358–360
  note: The sparse attachment pattern described here admits a nonconstant continuous
    Boolean-valued function, contrary to the printed connectedness assertion.
---
## Statement

Let $e : \omega_1 \to \omega_1$ be injective. In a copy of [Misra's $E_0$](../spaces/misra-e0/index.md), a *strand* is either the family $(c_\beta)_{\beta < \omega_1}$ or one of the families $(a_{\alpha\beta})_{\beta < \omega_1}$ and $(b_{\alpha\beta})_{\beta < \omega_1}$ for a fixed $\alpha < \omega_1$.

Start at stage $0$ with one copy of $E_0$. At each stage $n + 1$, along each strand $(d_\beta)_{\beta < \omega_1}$ in each copy of $E_0$ added at stage $n$, attach a fresh copy of $E_0$ with its two apices $a$ and $b$ identified respectively with the two points of each ordered pair
$$
(d_\beta, d_{\beta+1}) \qquad \text{and} \qquad (d_{e(\beta)}, d_\beta) \qquad (\beta < \omega_1),
$$
giving each stage the quotient topology. Let $L$ be the quotient of the disjoint union of all finite stages by the successive inclusion identifications, again with the quotient topology. Then $L$ is not connected.

## Proof

We construct a continuous nonconstant map $L \to \{0, 1\}$, where $\{0, 1\}$ carries the discrete topology.

First, choose a countable set $C \subseteq \omega_1$ containing $0$ such that for every $\beta < \omega_1$, we have $\beta \in C$ if and only if $\beta + 1 \in C$, and $\beta \in C$ if and only if $e(\beta) \in C$. To build $C$, define partial inverses $s^-, e^- : \omega_1 \to \omega_1$ by sending $\gamma$ to the unique $\beta$ with $\beta + 1 = \gamma$ (respectively $e(\beta) = \gamma$) if one exists, and to $0$ otherwise. Let $C$ be the closure of $\{0\}$ under the four maps $\beta \mapsto \beta + 1$, $e$, $s^-$ and $e^-$. As the set of values of finite compositions of four functions applied to $0$, the set $C$ is countable. Because $\beta \mapsto \beta + 1$ and $e$ are injective, $s^-(\beta + 1) = \beta$ and $e^-(e(\beta)) = \beta$ for all $\beta$, giving both directions of invariance.

On stage $0$ (the initial copy of $E_0$), set $U = \{a_{0\beta} : \beta \in C\}$. Each cell $a_{0\beta}$ is isolated in $E_0$, so $U$ is open. Because $U$ is countable and $E_0$ is a [Hausdorff](../spaces/misra-e0/t2.md) [P-space](../spaces/misra-e0/p-space.md), $U$ is also [closed](p-space-countable-closed.md). Hence its indicator function $f_0 : E_0 \to \{0, 1\}$ is continuous, with $f_0(a_{00}) = 1$ and $f_0(a) = 0$. On the strand $(a_{0\beta})_{\beta < \omega_1}$, the invariance of $C$ implies $f_0(a_{0\beta}) = f_0(a_{0,\beta+1})$ and $f_0(a_{0,e(\beta)}) = f_0(a_{0\beta})$ for all $\beta < \omega_1$; every other strand is disjoint from $U$, so $f_0$ is identically $0$ on it. Thus $f_0$ takes the same value at both points of every stage-$1$ attachment pair.

Define $f_n$ on stage $n$ recursively so that $f_n$ is continuous, extends $f_{n-1}$, and is constant on every copy of $E_0$ newly added at stage $n$. For stage $1$, extend $f_0$ to each attached copy of $E_0$ by assigning that copy the common value of $f_0$ at its two attachment endpoints. This agrees on the identifications and is continuous on each copy, so it descends to a continuous map $f_1$ on stage $1$. For $n \ge 1$, every strand used at stage $n + 1$ lies in a copy of $E_0$ added at stage $n$, on which $f_n$ is already constant; extending $f_n$ by that constant value on each newly attached copy produces a continuous map $f_{n+1}$ on stage $n + 1$.

The compatible family $(f_n)_{n \in \mathbb{N}}$ descends to a continuous map $f : L \to \{0, 1\}$. Because the images of $a_{00}$ and $a$ from stage $0$ map to $1$ and $0$ respectively, $f$ is nonconstant, so $L$ is not connected. $\blacksquare$

The increasing enumeration of the countable limit ordinals is one such injection $e : \omega_1 \to \omega_1$; in that case the second pair takes the form $(d_\gamma, d_{i(\gamma)})$ for limit ordinals $\gamma < \omega_1$, where $i$ is the inverse enumeration.
