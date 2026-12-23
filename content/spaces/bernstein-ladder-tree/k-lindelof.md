---
value: true
status: lean
lean: inferInstance
---
The space is [sequential](sequential.md) and [has unique sequential limits](unique-sequential-limits.md), so
[compact sets are closed](../../theorems/sequential-unique-sequential-limits-implies-kc.md). We use that compact sets are
sequentially compact. To see this, let $(x_n)$ be a sequence in a compact set $K$ without convergent subsequence. It takes
each value only finitely often. For each $m$ the set $\{x_n:n\ge m\}$ contains the limits of its convergent sequences, so
it is closed. These decreasing nonempty closed subsets of $K$ have a common point, and this point occurs infinitely often in
the sequence, a contradiction. Conversely, a sequentially compact set is closed, because limits are unique and $X$ is
sequential. It is then compact, because $X$ is [Lindelöf](../../properties/lindelof.md) as a
[continuous image](omega-rothberger.md) of a Lindelöf space.

For a countable limit ordinal $\delta>0$ let $X_\delta$ be the set of all nodes and leaves at nodes with all terms below
$\delta$, all branches $b_\varepsilon$ with $\varepsilon<\delta$ and all $e_\alpha$ with $\alpha<\delta$. Every point
$x\notin X_\delta$ other than $b_\delta$ is either a point $e_\alpha$ with $\alpha\ge\delta$ or belongs to $[t\alpha]$ for a
node $t\in X_\delta$ and some $\alpha\ge\delta$. In the second case $t$ is unique, and we call it the *exit* of $x$.

*A list of sets.* Let $\mathcal N_\delta$ be the family of the following sets: the sets $\{x\}$ with $x\in X_\delta$, the
sets
$$
C(t,N)=\bigcup\{[t\alpha]:r(\alpha)\notin N\},\qquad E(N)=\{e_\alpha:r(\alpha)\notin N\},
$$
where $t\in X_\delta$ is a node and $N\subseteq\mathcal C$ is open and closed. As $X_\delta$ is countable and $\mathcal C$
has countably many open and closed subsets, $\mathcal N_\delta$ is countable.

*Claim 1.* Let $K$ be compact and $U\supseteq K$ open. Then finitely many members of $\mathcal N_\delta$ that are
contained in $U$ cover $K\cap X_\delta$.

Otherwise let $N_0,N_1,\dots$ be the members of $\mathcal N_\delta$ contained in $U$, and choose
$x_n\in K\cap X_\delta$ outside $N_0\cup\dots\cup N_n$. A subsequence converges to some $x\in K$. It takes the value
$x$ only finitely often, as otherwise $\{x\}$ is one of the $N_i$. So $x$ is a node $t$. By the
[description of sequences converging to a node](results/convergent-sequences.md) we may pass to a further subsequence
$(x_{n_k})$ with $x_{n_k}\in[t\alpha_k]$ or $x_{n_k}=e_{\alpha_k}$, where $r(\alpha_k)\to y\in P_t$. In the first case let
$S=\{\alpha:[t\alpha]\not\subseteq U\}$, and note that $t\in X_\delta$, since the terms of $t$ are terms of
$x_{n_0}\in X_\delta$. In the second let $S=\{\alpha:e_\alpha\notin U\}$. The set $S$ is small for $t$, so there is an open
and closed $N\supseteq\overline{r(S)}$ with $y\notin N$. The set $C(t,N)$ or $E(N)$ is contained in $U$ and is one of the
$N_i$. It contains $x_{n_k}$ for all large $k$, a contradiction.

*Claim 2.* Let $K$ be compact. Then there is a compact $K'\supseteq K$ that contains the empty sequence and the exits of all
points of $K\setminus X_\delta$ that have one.

Let $K'$ consist of $K$, the empty sequence and these exits. We show that $K'$ is sequentially compact. It suffices to
consider a sequence of exits $t_n$ of points $x_n\in K\cap[t_n\alpha_n]$, where $\alpha_n\ge\delta$ and $(x_n)$ converges to
some $x\in K$. If $x_n=x$ for infinitely many $n$, then $t_n$ is the same node for all these $n$. Otherwise $x$ is a node
$s$, and after passing to a subsequence $x_n\in[s\beta_n]$, where $r(\beta_n)$ converges to a point of $P_s$. If
$s\notin X_\delta$, then all $t_n$ are equal to the exit of $s$. Let $s\in X_\delta$. If $\beta_n\ge\delta$ for infinitely
many $n$, then $t_n=s\in K$ for these $n$. If $\beta_n<\delta$ for all large $n$, then $s\beta_n$ is an initial segment of
$t_n$, so $t_n\in[s\beta_n]$ and $t_n\to s$.

*Closing off.* Let $\mathcal U$ be a $k$-cover. For each finite set $G$ of sets $\{x\}$, $C(t,N)$ and $E(N)$ choose
$U_G\in\mathcal U$ with $\bigcup G\subseteq U_G$ if there is one, and any $U_G\in\mathcal U$ otherwise. For a node
$t\in U_G$ let $S(G,t)$ be the set of all $\alpha$ with $[t\alpha]\not\subseteq U_G$ or $e_\alpha\notin U_G$. It is
[countable](index.md). Let $C$ be the set of all countable limit ordinals $\delta>0$ such that $S(G,t)\subseteq\delta$ for
every finite $G\subseteq\mathcal N_\delta$ and every node $t\in X_\delta\cap U_G$. For each $\beta<\omega_1$ only countably
many such $G$ and $t$ have all their ordinals below $\beta$, and every finite $G\subseteq\mathcal N_\delta$ has all its
ordinals below some $\beta<\delta$. So $C$ contains a closed unbounded subset of $\omega_1$, which we denote by $C$ again.

*Claim 3.* Let $\delta\in C$ and let $K$ be compact with $b_\delta\notin K$. Then $K\subseteq U_G$ for some finite
$G\subseteq\mathcal N_\delta$.

Take $K'$ as in Claim 2 and a member $U$ of $\mathcal U$ containing $K'$. By Claim 1 there is a finite
$G\subseteq\mathcal N_\delta$ with $K'\cap X_\delta\subseteq\bigcup G\subseteq U$. So $K'\cap X_\delta\subseteq U_G$. Let
$x\in K\setminus X_\delta$. If $x=e_\alpha$ with $\alpha\ge\delta$, then $\alpha\notin S(G,\varnothing)$, as the empty
sequence $\varnothing$ belongs to $U_G$, and so $x\in U_G$. Otherwise $x\in[t\alpha]$, where $t\in K'\cap X_\delta$ is the
exit of $x$ and $\alpha\ge\delta$. As $t\in U_G$ and $\alpha\notin S(G,t)$, we get $x\in[t\alpha]\subseteq U_G$.

*Claim 4.* There are $\delta_0,\delta_1,\dots\in C$ such that no compact set contains all the branches $b_{\delta_n}$.

For a node $t$ let $S_t$ be the set of all $\delta\in C$ such that $t$ is an initial segment of $b_\delta$. Call $t$
*large* if $S_t$ meets every closed unbounded subset of $\omega_1$. The empty sequence is large. If $t$ is large, then so is
some $t\alpha$. Otherwise choose for each $\alpha$ a closed unbounded set $D_\alpha$ disjoint from $S_{t\alpha}$. The set of
all $\delta$ with $\delta\in D_\alpha$ for all $\alpha<\delta$ is closed and unbounded, so it contains some $\delta\in S_t$.
Let $\alpha$ be the term of $b_\delta$ that follows $t$. Then $\alpha<\delta$ and $\delta\in S_{t\alpha}\cap D_\alpha$, a
contradiction.

So there is an infinite sequence $c$ all of whose finite initial segments $c|n$ are large. As $S_{c|n}$ is unbounded, there
is $\delta_n\in S_{c|n}$ with $b_{\delta_n}\ne c$. Suppose that a compact set contains all $b_{\delta_n}$. Then a
subsequence converges to some $x$, and $x\in[c|m]$ for all $m$, since these sets are closed. So $x$ is not a node. Hence
$x$ is isolated and equal to some $b_{\delta_n}$. This gives $b_{\delta_n}=c$, a contradiction.

*Conclusion.* The sets $U_G$, where $G$ is a finite subset of some $\mathcal N_{\delta_n}$, form a countable subfamily of
$\mathcal U$. By Claims 3 and 4 every compact set lies in one of them. $\blacksquare$
