---
value: true
status: lean
lean: instance
---
*Boxes.* For $L\in\mathbb N$ and sets $A_0,\dots,A_{L-1}\subseteq\mathbb N$, each of which is finite or has a finite complement, call $B=\{u\in U:u_i\in A_i\text{ for all }i<L\}$ a *box*. It is open and closed in $U$. For each $p$ and $e$ the sequence $(u^{p,e}_n)_n$ is eventually in $B$ or eventually outside $B$, because only one coordinate of $u^{p,e}_n$ depends on $n$, and this coordinate is $n$.

*Closures.* Let $B$ be a box, and let $K_p\subseteq Z^p$ be open sets such that $z^p_e\in\overline{K_p}$ implies that $u^{p,e}_n\in B$ for almost all $n$. Here the closure is taken in $Z^p$. Then $W=B\cup\bigcup_pK_p$ is open in $X$. Its closure is contained in the set $C$ that consists of $B$, of the sets $\overline{K_p}$, and of all points $z^p_e$ for which $u^{p,e}_n\in B$ for almost all $n$. To see this we show that $X\setminus C$ is open. Its trace on $U$ is $U\setminus B$, and its trace on $Z^p$ arises from the complement of $\overline{K_p}$ by removing at most two points. If $z^p_e\notin C$, then the sequence $u^{p,e}_n$ is not eventually in $B$, so it is eventually outside $B$.

*Separation.* Let $B,(K_p)$ and $B',(K'_p)$ be two such systems with $B\cap B'=\emptyset$ and $\overline{K_p}\cap\overline{K'_p}=\emptyset$ for all $p$. Then the open sets $W=B\cup\bigcup_pK_p$ and $W'=B'\cup\bigcup_pK'_p$ have disjoint closures. Otherwise there is a common point of the corresponding sets $C$ and $C'$. It lies in some $Z^p$ but not in both $\overline{K_p}$ and $\overline{K'_p}$, so it is a point $z^p_e$. Then $u^{p,e}_n\in B$ for almost all $n$ and $u^{p,e}_n\in B'$ for almost all $n$, which is impossible.

*Near boxes.* For $p=(\sigma_0,\sigma_1)$, $e\in\{0,1\}$ and $k,L\in\mathbb N$ let $B^{p,e}_{k,L}$ be the set of all $u\in U$ that satisfy the following conditions for $i<L$: the term $u_i$ is the term of $\sigma_e$ with index $i$ if $i<|\sigma_e|$, it is at least $k$ if $i=|\sigma_e|$, and it is $c(p,e)$ if $i>|\sigma_e|$. This is a box, and it contains $u^{p,e}_n$ for all $n\ge k$.

Now let $x\ne y$ be points of $X$.

*Two points of $U$.* The sequences $x$ and $y$ differ in a coordinate $i$. We use the boxes $\{u:u_i=x_i\}$ and $\{u:u_i=y_i\}$ with all $K_p$ and $K'_p$ empty.

*A point $x\in U$ and a point $y\in Z^p$.* There is an $e$ with $y\ne z^p_{1-e}$. Since $Z$ [is regular](../corkscrew-sequences/regular.md) and Hausdorff, $y$ has an open neighbourhood $K'_p$ in $Z^p$ with $z^p_{1-e}\notin\overline{K'_p}$. Let the other sets $K'_q$ and all sets $K_q$ be empty. We choose $k$ and $L$ such that $B'=B^{p,e}_{k,L}$ does not meet the box $B$ of all $u\in U$ that agree with $x$ in the first $L$ coordinates. If $x$ has the form $\sigma_e\frown(n,c(p,e),c(p,e),\dots)$, take $k=n+1$ and $L=|\sigma_e|+1$. Otherwise $x$ violates one of the equations for some index $i\ne|\sigma_e|$, and we take $k=0$ and $L=i+1$. Both systems satisfy the condition above, because $\overline{K'_p}$ contains at most the point $z^p_e$ of $z^p_0,z^p_1$.

*Two points $x\in Z^p$ and $y\in Z^q$.* There are $e$ and $e'$ with $x\ne z^p_{1-e}$, $y\ne z^q_{1-e'}$ and $(p,e)\ne(q,e')$. This is clear for $p\ne q$. Let $p=q$. We take $e'=1-e$, so we need an $e$ with $x\ne z^p_{1-e}$ and $y\ne z^p_e$. If $e=0$ does not have this property, then $x=z^p_1$ or $y=z^p_0$. In both cases $e=1$ has it, because $x\ne y$. Choose open neighbourhoods $K_p\ni x$ in $Z^p$ and $K'_q\ni y$ in $Z^q$ with $z^p_{1-e}\notin\overline{K_p}$ and $z^q_{1-e'}\notin\overline{K'_q}$, and with $\overline{K_p}\cap\overline{K'_q}=\emptyset$ if $p=q$. Let the other sets be empty. Let $L\ge\ell+2$, where $\ell$ is the largest length of the finite sequences in $p$ and $q$. The boxes $B=B^{p,e}_{0,L}$ and $B'=B^{q,e'}_{0,L}$ are disjoint, because their elements have the terms $c(p,e)\ne c(q,e')$ at the index $L-1$. $\blacksquare$
