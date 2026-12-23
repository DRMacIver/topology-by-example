---
value: true
status: lean
lean: instance
---
For $A\subseteq X$ write $A'=A\cap B$, regarded as a subset of $\mathbb R$.

*Compact sets.* Let $K$ be compact, and let $C\subseteq B$ be closed in $\mathbb R$. The set $C$ is closed and discrete in
the space, so $K'\cap C$ is finite. In particular $K'$ contains no infinite closed subset of $\mathbb R$. It is therefore
bounded, since an unbounded set contains the range of a sequence whose absolute values tend to infinity. No point
$z\in C$ is a limit in $\mathbb R$ of points of $K'\setminus C$. Otherwise there would be a sequence of distinct points of
$K'\setminus C$ converging to $z$. Together with $z\in B$ it would form a closed subset of $\mathbb R$ contained in $B$
and meeting $K'$ in infinitely many points. So the closure of $K'\setminus C$ in $\mathbb R$ is compact and disjoint
from $C$. Fix a countable base of $\mathbb R$. There is a finite union $W$ of basic open sets with
$K'\setminus C\subseteq W$ and $W\cap C=\varnothing$.

*The subfamily.* Let $\mathcal U$ be an open $k$-cover. For each finite union $W$ of basic open sets and each finite
$G\subseteq\mathbb R$ choose $U(W,G)\in\mathcal U$ containing $p$ such that $(W\cup G)\cap B\subseteq U(W,G)$, if such a
member exists. Otherwise let $U(W,G)$ be any member of $\mathcal U$ containing $p$. The complement of $U(W,G)$ is
contained in a subset of $B$ closed in $\mathbb R$. Such sets are countable, since $\mathbb R\setminus B$ meets every
uncountable closed set.

Let $Z_0=\varnothing$, and let $Z_{n+1}$ be the union of $Z_n$ and the complements of all $U(W,G)$ with $G\subseteq Z_n$.
Each $Z_n$ is countable, and so is $Z=\bigcup_n Z_n$. We show that the countable family of all $U(W,G)$ with
$G\subseteq Z$ is a $k$-cover.

Let $K$ be compact. Then $K\cup\{p\}$ is contained in some $V\in\mathcal U$, and there is a set $C\subseteq B$ closed in
$\mathbb R$ with $B\setminus C\subseteq V$. Choose $W$ for $K$ and $C$ as above, and let $G=K'\cap C\cap Z$, which is
finite. Then $V$ contains $p$ and $(W\cup G)\cap B$, so $U=U(W,G)$ contains these points too. Let $x\in K'$. If
$x\notin C$, then $x\in W$ and so $x\in U$. If $x\in C\cap Z$, then $x\in G$ and so $x\in U$. Finally let
$x\in C\setminus Z$. As $G$ is finite, $G\subseteq Z_n$ for some $n$, and the complement of $U$ is contained in
$Z_{n+1}\subseteq Z$. So $x\in U$. Hence $K\subseteq U$. $\blacksquare$
