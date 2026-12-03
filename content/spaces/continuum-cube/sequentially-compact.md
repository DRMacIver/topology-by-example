---
value: false
status: lean
lean: TopologyByExample.ContinuumCube.not_seqCompactSpace
---
Since $|I| = \mathfrak{c} = |\mathcal{P}(\mathbb{N})|$, fix a bijection
$\Phi : \mathcal{P}(\mathbb{N}) \to I$. For each $n \in \mathbb{N}$, define $f_n \in I^I$ by
$f_n(\Phi(A)) = 1$ if $n \in A$ and $f_n(\Phi(A)) = 0$ otherwise.

Let $\varphi : \mathbb{N} \to \mathbb{N}$ be strictly increasing, and set
$A = \{\varphi(2k) : k \in \mathbb{N}\}$ and $x = \Phi(A)$. Because $\varphi$ is strictly
increasing, $\varphi(2k) \in A$ while $\varphi(2k + 1) \notin A$ for every $k \in \mathbb{N}$. Hence
$f_{\varphi(2k)}(x) = 1$ and $f_{\varphi(2k + 1)}(x) = 0$ for all $k \in \mathbb{N}$. Thus the
subsequence $(f_{\varphi(m)})$ does not converge at coordinate $x$, and therefore does not converge
in $I^I$. $\blacksquare$
