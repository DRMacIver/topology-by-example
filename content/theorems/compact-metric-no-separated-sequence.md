---
name: Compact metric sets contain no infinite uniformly separated sequence
kind: general
status: lean
lean: TopologyByExample.CompleteErdos.no_compact_separated_sequence
concerns:
  spaces:
  - complete-erdos-space
---
## Statement

Let $K$ be a compact subset of a metric space and let $\varepsilon > 0$. There is no sequence $(x_n)_{n \in \mathbb{N}}$ in $K$ with $d(x_n, x_m) \ge \varepsilon$ whenever $n \ne m$.

## Proof

Suppose such a sequence $(x_n)_{n \in \mathbb{N}}$ exists. Because $K$ is a compact metric space, it is sequentially compact, so there is a strictly increasing map $\varphi : \mathbb{N} \to \mathbb{N}$ such that $(x_{\varphi(k)})_{k \in \mathbb{N}}$ converges. Then $d(x_{\varphi(k)}, x_{\varphi(k+1)}) \to 0$ as $k \to \infty$. On the other hand, $\varphi(k) \ne \varphi(k + 1)$ for every $k$, so $d(x_{\varphi(k)}, x_{\varphi(k+1)}) \ge \varepsilon$ for all $k$, contradicting $\varepsilon > 0$. $\blacksquare$
