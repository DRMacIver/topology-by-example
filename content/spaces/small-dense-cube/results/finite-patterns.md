---
name: Finite patterns of values
order: 2
status: lean
lean: TopologyByExample.SmallDenseCube.exists_twisted
---
## Statement

Let $S\subseteq C$ be finite, let $v\colon C\to\{0,1\}$ be a function and let $m\in\mathbb N$. There are a finite set $F\subseteq\mathbb R$ with at least $m$ elements, $n\in\mathbb N$ and a function $f$ that is twisted over $(F,n)$ with $f(s)=v(s)$ for all $s\in S$.

## Proof

For any two distinct members of $S$ choose a pair $(x,i)$ at which they differ. Let $F$ be a finite set of at least $m$ reals that contains all these $x$, and let $n$ be larger than all these $i$. So a member of $S$ is determined within $S$ by its values on $F\times\{0,\ldots,n-1\}$.

For $s\in C$ let $\pi(s)\in\{0,1\}$ be the parity of the number of the $x\in F$ with $s(x,n)=1$. Define $g(s)=v(r)+\pi(r)$, modulo $2$, if some $r\in S$ agrees with $s$ on $F\times\{0,\ldots,n-1\}$, and $g(s)=0$ otherwise. There is at most one such $r$. Put $f(s)=g(s)+\pi(s)$ modulo $2$.

Then $f(s)$ depends only on the values of $s$ on $F\times\{0,\ldots,n\}$. A change of $s$ at a pair $(x,n)$ with $x\in F$ does not change $g(s)$ and changes $\pi(s)$, so it changes $f(s)$. For $s\in S$ we have $f(s)=v(s)+\pi(s)+\pi(s)=v(s)$. $\blacksquare$
