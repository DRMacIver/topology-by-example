---
name: 'Continuous maps depend on countably many coordinates'
status: lean
lean: TopologyByExample.HomogeneousSigma.factors
order: 16
when: [second-countable]
---
## Statement

Suppose $X$ is second countable and $Y$ is second countable and
$T_1$. For every continuous $f:S(X,I)\to Y$ there is a countable
$E\subseteq A$ and a continuous $g:X^E\to Y$ with $f=g p_E$.

## Proof

Take a countable base $\mathcal B$ of $Y$. Choose a
[retraction](preserved-sets.md) $r=e_Ep_E$ preserving each closed
set $f^{-1}(Y\setminus U)$ for $U\in\mathcal B$.
If $f(r(x))\ne f(x)$, take a basic neighbourhood $U$ of
$f(r(x))$ missing $f(x)$, using $T_1$. Then $x$ belongs to the
corresponding closed set and $r(x)$ does not, a contradiction.
Thus $g=f e_E$ works. $\blacksquare$
