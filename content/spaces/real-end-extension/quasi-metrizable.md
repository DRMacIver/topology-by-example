---
value: false
status: lean
lean: TopologyByExample.RealEndExtension.not_quasiMetrizable
---
Suppose $d$ is a compatible quasi-metric. By the
[specialisation order](results/order.md),
$d(A,B)=0$ exactly when $A\preceq B$. The triangle inequality gives
$$
d(A,B)\le d(C,D)
\quad\text{whenever}\quad A\preceq C,\quad D\preceq B.
$$

Choose a sequence $(\varepsilon_n)$ in which each $1/(k+1)$ for
$k\in\mathbb N$ occurs infinitely often. We construct sets $A_n$ and
real numbers $l_n<h_n$ with $A_n\subseteq(-\infty,l_n)$.
Start with $A_0=\varnothing$, $l_0=0$ and $h_0=1$. At stage $n$ choose
an end extension $A_{n+1}$ of $A_n$ and numbers
$$
l_n<l_{n+1}<h_{n+1}<h_n,\qquad A_{n+1}\subseteq(-\infty,l_{n+1}).
$$
Whenever possible, choose them so that
$d(A_{n+1},A_n)\ge\varepsilon_n$. Otherwise keep $A_{n+1}=A_n$ and
choose any two intermediate numbers.

Put $A=\bigcup_n A_n$ and $a=\sup_n l_n$. Then
$a\le h_{n+1}<h_n$ for every $n$, and every member of $A$ lies
strictly below $a$. Thus $B=A\cup\{a\}$ properly end extends $A$.
At every stage $n$, the set $B$ was an admissible choice for
$A_{n+1}$, since both new bounds could have been chosen strictly
between $a$ and $h_n$.

Choose $\varepsilon=1/(k+1)<d(B,A)$, possible since $B\not\preceq A$.
By the [directed union property](d-space.md), some $A_N$ belongs to
the forward $\varepsilon$-ball at $A$. Take $n\ge N$ with
$\varepsilon_n=\varepsilon$. Since $d(B,A_n)\ge d(B,A)>\varepsilon$,
the rule forced $d(A_{n+1},A_n)\ge\varepsilon$. Yet
$$
d(A_{n+1},A_n)\le d(A,A_N)<\varepsilon,
$$
a contradiction. $\blacksquare$
