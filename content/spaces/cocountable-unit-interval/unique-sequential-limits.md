---
value: true
status: lean
lean: TopologyByExample.CocountableUnitInterval.uniqueSequentialLimitsSpace
---
We show that any sequence $(x_n)$ converging to $z$ in $X$ also converges to $z$
in the Euclidean topology on $[0, 1]$. Suppose otherwise; then for some
$\varepsilon > 0$ there is a subsequence $(x_{\varphi(n)})$ with
$|x_{\varphi(n)} - z| \ge \varepsilon$ for all $n$. By compactness of Euclidean
$[0, 1]$, a further subsequence $(x_{\varphi(\psi(k))})$ converges Euclidean-wise
to some $w \in [0, 1]$, necessarily with $w \neq z$. The set
$C = \{w\} \cup \{x_{\varphi(\psi(k))} : k \in \mathbb{N}\}$ is countable,
Euclidean-closed, and omits $z$, so $[0, 1] \setminus C$ is an open neighbourhood
of $z$ in $X$ missing the entire subsequence — contradicting $x_n \to z$ in $X$.
Since Euclidean $[0, 1]$ is Hausdorff, every convergent sequence in $X$ has a
unique limit. $\blacksquare$
