---
value: false
status: lean
lean: TopologyByExample.UntippedRightRays.not_semi
---
Suppose there are symmetric neighbourhood bases $B_n(x)$, so
$y\in B_n(x)$ exactly when $x\in B_n(y)$. Choose $n(x)$ so that
$B_{n(x)}(x)\subseteq [x,\omega_1)$, using the open tail starting
at $x$. For $x,y$ with $n(x)=n(y)=k$, membership of $y$ in $B_k(x)$
would imply both $x\le y$ and $y\le x$. Thus each set
$\{x:n(x)=k\}$ is discrete and in particular zero-dimensional.
These countably many sets would cover the space, contradicting
[failure of countable dimension](countable-dimensional.md). $\blacksquare$
