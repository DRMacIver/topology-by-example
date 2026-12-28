---
value: false
status: lean
lean: TopologyByExample.PrefixCube.not_selectivelySequentiallyPseudocompact
---
Each finite level $\{n\}\times R_n$ is open and nonempty, since
one can use the default value everywhere. Choose any
$(n,x_n)$ on each such level and consider a subsequence with
indices $n_k$. Take a string $b$ whose values $b(n_k)$ alternate.
The union $\bigcup_n E_n(x_n,b)$ is countable, so there is a
string $a$ outside it. Then $x_{n_k}(b,a)=b(n_k)$ alternates.
Convergence in the product would force eventual constancy in this
coordinate, so the subsequence does not converge. $\blacksquare$
