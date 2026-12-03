---
value: true
status: lean
lean: instance
---
## Proof

For each $n \ge 1$ and each finite tuple of rational cut points $q = (q_1, \dots, q_n) \in (\mathbb{Q} \cap I)^n$, define a map $\Phi_q : I^n \to H$ sending $h = (h_1, \dots, h_n) \in I^n$ to the nondecreasing step function
$$
\Phi_q(h)(t) = \max\bigl(\{0\} \cup \{h_i : 1 \le i \le n,\ q_i \le t\}\bigr) \qquad (t \in I).
$$
At each $t \in I$, the value $\Phi_q(h)(t)$ depends continuously on $h$, so $\Phi_q$ is continuous. Because $I^n$ is separable, the image $S_q = \Phi_q(I^n)$ is a separable subspace of $H$. There are only countably many such tuples $q$, so the union $S = \bigcup_q S_q$ is a countable union of separable subspaces and therefore contains a countable dense subset of $S$.

We show that $S$ is dense in $H$. Given $f \in H$ and any nonempty basic open neighbourhood of $f$ specified at finitely many points $t_1 < \dots < t_n$ in $I$ (with $n \ge 1$), choose rationals $q_1 = 0 \le t_1$ and $q_i \in (t_{i-1}, t_i]$ for $2 \le i \le n$, and set $h_i = f(t_i)$. For each $k \in \{1, \dots, n\}$, we have $q_i \le t_k$ if and only if $i \le k$; since $0 \le h_1 \le \dots \le h_k$, it follows that $\Phi_q(h)(t_k) = h_k = f(t_k)$. Thus $\Phi_q(h) \in S$ agrees with $f$ at every $t_k$ and lies in the basic neighbourhood. Hence $S$ is dense in $H$, so its countable dense subset is dense in $H$. $\blacksquare$
