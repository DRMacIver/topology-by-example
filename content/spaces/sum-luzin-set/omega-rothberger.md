---
value: false
status: lean
lean: TopologyByExample.SumLuzinSpace.not_omegaRothberger
lean_proof: TopologyByExample.SumLuzinSpace.not_omegaRothberger required_pos_ch
---
For $n\in\mathbb N$ let $\mathcal U_n$ consist of the sets $U\cap L$, where $U$ is a finite union of open intervals such that
$U+U=\{x+y:x,y\in U\}$ has Lebesgue measure at most $2^{-n}$. Each $c\in[0,5]$ is $c_\alpha=x_\alpha+(c_\alpha-x_\alpha)$ for some
$\alpha$, so $[0,5]\subseteq L+L$. Hence $L\not\subseteq U$ for each such $U$. Every finite subset of $L$ lies in such a $U$, namely in the
union of sufficiently short intervals around its points. So $\mathcal U_n$ is an $\omega$-cover of $L$.

Suppose that sets $U_n\cap L\in\mathcal U_n$ form an $\omega$-cover of $L$. For each $c\in[0,5]$ there are $x,y\in L$ with $x+y=c$, and some $n$ with
$x,y\in U_n$. So the sets $U_n+U_n$ cover $[0,5]$. But their total measure is at most $2$, a contradiction. $\blacksquare$
