---
name: Subcontinua crossing a sine fibre contain the fibre
kind: general
status: lean
lean: TopologyByExample.SineInsertion.fiber_subset_of_crossing
references:
  - {source: nadler-continuum-theory, locator: "2.27, pp. 28–30 (sine-insertion method)"}
---
## Statement

For a metric space $X$ and a point $p \in X$, define the *radial sine resolution*
$$R_p(X) = \{(x, t) \in X \times [-1, 1] : x = p \text{ or } t = \sin(1 / d(x, p))\},$$
with the subspace topology from $X \times [-1, 1]$, and let $\pi : R_p(X) \to X$ be the projection $\pi(x, t) = x$.
If a compact [connected](../properties/connected.md) subset $C \subseteq R_p(X)$ meets both $\pi^{-1}(\{p\})$ and $R_p(X) \setminus \pi^{-1}(\{p\})$, then $\pi^{-1}(\{p\}) \subseteq C$.

## Proof

Choose points $a, b \in C$ with $\pi(a) = p$ and $\pi(b) \ne p$.
The continuous function $w \mapsto d(\pi(w), p)$ maps the connected set $C$ onto a connected subset of $\mathbb{R}$ containing $0$ and $d(\pi(b), p) > 0$, so its image contains the whole interval $[0, d(\pi(b), p)]$.

Fix any $(p, s) \in \pi^{-1}(\{p\})$, where $s \in [-1, 1]$, and let $\varepsilon > 0$.
For sufficiently large $k \in \mathbb{N}$, the number $\arcsin(s) + 2k\pi$ is positive and its reciprocal $r = (\arcsin(s) + 2k\pi)^{-1}$ satisfies $0 < r < \min(\varepsilon, d(\pi(b), p))$ and $\sin(1/r) = s$.
By the intermediate value property above, there is a point $(x, t) \in C$ with $d(x, p) = r$.
Since $r > 0$, we have $x \ne p$, and the definition of $R_p(X)$ forces $t = \sin(1/r) = s$.
Thus $(x, t) = (x, s)$ lies in $C$ and in the basic product neighbourhood $B_X(p, \varepsilon) \times (s - \varepsilon, s + \varepsilon)$ of $(p, s)$.

Because $\varepsilon > 0$ was arbitrary, $(p, s) \in \overline{C}$.
Since $R_p(X)$ is Hausdorff (as a subspace of the metric space $X \times [-1, 1]$), the compact set $C$ is closed, so $(p, s) \in C$. $\blacksquare$
