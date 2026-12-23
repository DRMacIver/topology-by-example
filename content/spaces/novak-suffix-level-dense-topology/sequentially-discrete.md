---
value: true
status: lean
lean: instance
---
*Claim 1. Every countable set $B\subseteq E$ is nowhere dense in $E$.* Let $U\subseteq E$ be open and let $x\in U$. There is a set $S\in x$ with $N(S,\lambda(x))\subseteq U$, and $S$ is infinite, because $x$ is free. The set $S$ has uncountably many infinite subsets any two of which have a finite intersection. A free ultrafilter contains at most one of them. So there is an infinite set $T\subseteq S$ that belongs to no element of $B$. By the choice of the marks there is a mark $m$ of level $\lambda(x)$ with $T\in m$. The open set $N(T,\lambda(x))$ is contained in $U$, contains $m$ and does not meet $B$. Hence $U\not\subseteq\overline B$.

*Claim 2. Let $x\in E$, and let $(u_n)$ be a sequence in $E$ with $u_n\ne x$ for infinitely many $n$. Then there is a set $S\in x$ with $S\notin u_n$ for infinitely many $n$.* If some $u\ne x$ occurs infinitely often, any $S\in x\setminus u$ will do. Otherwise there are infinitely many different values, and [as in the first step here](../novak-space/results/selection.md) there are pairwise disjoint sets $A_i\subseteq\mathbb N$ and different indices $n_i$, for $i\in\mathbb N$, with $A_i\in u_{n_i}$. Let $W=\bigcup_iA_{2i}$. Then $W\in u_{n_i}$ if and only if $i$ is even. One of the sets $W$ and $\mathbb N\setminus W$ belongs to $x$, and it fails to belong to infinitely many terms $u_n$.

Now let $(u_n)$ converge to $x$ in $X$, and suppose that $u_n\ne x$ for infinitely many $n$. Let $S$ be as in Claim 2, and let $B$ be the set of all terms $u_n$ with $S\notin u_n$. By Claim 1 the set $G=E\setminus\overline B$, with the closure taken in $E$, is dense and open in $E$. So it is open in $X$. It contains $x$, because the neighbourhood $N(S,\lambda(x))$ does not meet $B$. But infinitely many terms $u_n$ lie outside $G$, a contradiction. $\blacksquare$
