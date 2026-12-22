---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.frechet
---
## Proof

*Claim: $N$ is Fréchet–Urysohn.* Let $x\in N$ lie in the closure of $A\subseteq N$. We construct countable sets $J_0\subseteq J_1\subseteq\cdots$ of indices. Let $J_0=\{j:x_j\neq\sqrt2\}$. Given $J_n$, choose a point of $A$ in every box around $x$ which restricts only coordinates in $J_n$. There are countably many such boxes. Let $J_{n+1}$ be the union of $J_n$ and the sets $\{j:y_j\ne\sqrt2\}$ for the chosen points $y$. Put $J=\bigcup_nJ_n$, and let $A'\subseteq A$ be the countable set of all chosen points.

All points $z\in A'\cup\{x\}$ satisfy $z_j=\sqrt2$ for $j\notin J$. Let $B$ be a box around $x$, given by a finite set $F$. The box obtained by keeping only the conditions on the coordinates in $F\cap J$ contains a point of $A'$, and this point lies in $B$, since it agrees with $x$ outside $J$. So $x\in\overline{A'}$. The subspace $A'\cup\{x\}$ embeds in $\mathbb R^J$, which is metrizable. Hence a sequence in $A'$ converges to $x$, which proves the claim.

Now let $z\in\overline A$ with $A\subseteq X$. We find a sequence in $A$ converging to $z$. We may assume that $z\notin A$. Then $z$ is not isolated. If $z\in N$, then $z$ lies in the closure of $A\cap N$, because $N$ is open, and the claim applies. If $z=\omega$, then $A$ is not empty, and a constant sequence in $A$ converges to $z$. Let $z=\ell_x$. If $c(x)\in A$ or $d_x\in A$, the constant sequence at this point converges to $\ell_x$. Otherwise every neighbourhood $\{\ell_x,c(x),d_x\}\cup V$ of $\ell_x$ meets $A$ in a point of $V$, so $x$ lies in the closure of $A\cap N$. By the claim a sequence in $A\cap N$ converges to $x$, and it also converges to $\ell_x$. $\blacksquare$
