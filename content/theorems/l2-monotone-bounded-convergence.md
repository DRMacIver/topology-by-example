---
name: Monotone bounded convergence in real ℓ²
kind: general
status: lean
lean: TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
concerns:
  spaces:
  - complete-erdos-space
---
## Statement

Let $(u^{(n)})_{n \in \mathbb{N}}$ be a sequence in $\ell^2(\mathbb{N}, \mathbb{R})$
with nonnegative coordinates such that each coordinate sequence
$(u^{(n)}_i)_{n \in \mathbb{N}}$ is nondecreasing and $\|u^{(n)}\|_2 \le C$ for
every $n \in \mathbb{N}$. Then there exists $u \in \ell^2(\mathbb{N}, \mathbb{R})$
such that $u^{(n)} \to u$ in norm, $\|u\|_2 \le C$, and
$0 \le u^{(n)}_i \le u_i$ for all $n, i \in \mathbb{N}$.

## Proof

For every $n$ and $i$, we have $0 \le u^{(n)}_i \le \|u^{(n)}\|_2 \le C$, so
each nondecreasing coordinate sequence $(u^{(n)}_i)_{n \in \mathbb{N}}$ is
bounded above by $C$ and converges to its supremum $u_i \ge 0$, with
$0 \le u^{(n)}_i \le u_i$. For every finite set $F \subseteq \mathbb{N}$,
passing to the limit as $n \to \infty$ in
$\sum_{i \in F} (u^{(n)}_i)^2 \le C^2$ gives $\sum_{i \in F} u_i^2 \le C^2$.
Hence $u \in \ell^2(\mathbb{N}, \mathbb{R})$ with $\|u\|_2 \le C$.

Because $0 \le u^{(n)}_i \le u_i$, the squared differences satisfy
$0 \le (u^{(n)}_i - u_i)^2 \le u_i^2$ for all $n$ and $i$, and converge to $0$
coordinatewise as $n \to \infty$. Since $\sum_i u_i^2 < \infty$, dominated
convergence for series gives $\|u^{(n)} - u\|_2^2 \to 0$, and hence
$u^{(n)} \to u$ in norm. $\blacksquare$
