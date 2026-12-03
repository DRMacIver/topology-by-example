---
name: An unbounded increasing scale
status: lean
lean: TopologyByExample.TodorcevicStrongS.chosenScale_spec
order: 1
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Under [$\mathfrak{b} = \aleph_1$](../../../axioms/bounding-number-aleph-one.md), there is an unbounded family $(f_\alpha)_{\alpha < \omega_1}$ of strictly increasing functions in $\mathbb{N}^{\mathbb{N}}$ such that $f_\alpha <^* f_\beta$ whenever $\alpha < \beta$.

## Proof

A family $\mathcal{F} \subseteq \mathbb{N}^{\mathbb{N}}$ is *unbounded* if no function $h \in \mathbb{N}^{\mathbb{N}}$ eventually dominates every member of $\mathcal{F}$ (meaning $g(n) \le h(n)$ for all sufficiently large $n$). Since $\mathfrak{b} = \aleph_1$, fix an unbounded family $\{g_\alpha : \alpha < \omega_1\} \subseteq \mathbb{N}^{\mathbb{N}}$.

We construct $(f_\alpha)_{\alpha < \omega_1}$ by transfinite recursion on $\alpha < \omega_1$. At stage $\alpha$, the set $\{f_\beta : \beta < \alpha\}$ is countable. If $\alpha = 0$, put $d_0(n) = 0$ for all $n \in \mathbb{N}$; otherwise enumerate $\{f_\beta : \beta < \alpha\}$ as $(h_k)_{k \in \mathbb{N}}$ (allowing repetitions) and set $d_\alpha(n) = \max_{k \le n} h_k(n)$. Then $h_k(n) \le d_\alpha(n)$ for all $n \ge k$, so $d_\alpha$ eventually dominates every $f_\beta$ with $\beta < \alpha$.

Now define $f_\alpha : \mathbb{N} \to \mathbb{N}$ recursively by
$$f_\alpha(0) = \max(g_\alpha(0), d_\alpha(0)) + 1, \qquad f_\alpha(n + 1) = \max(f_\alpha(n), g_\alpha(n + 1), d_\alpha(n + 1)) + 1.$$
By construction, $f_\alpha$ is strictly increasing, satisfies $g_\alpha(n) < f_\alpha(n)$ for all $n \in \mathbb{N}$, and satisfies $f_\beta(n) \le d_\alpha(n) < f_\alpha(n)$ for all sufficiently large $n$ whenever $\beta < \alpha$, so $f_\beta <^* f_\alpha$.

Finally, $\{f_\alpha : \alpha < \omega_1\}$ is unbounded: any $h \in \mathbb{N}^{\mathbb{N}}$ eventually dominating every $f_\alpha$ would also eventually dominate every $g_\alpha$, contradicting the unboundedness of $\{g_\alpha : \alpha < \omega_1\}$. $\blacksquare$
