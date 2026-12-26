---
name: Prescribing the unions of the paired layers
order: 8
status: lean
lean: TopologyByExample.TwoSidedGap.exists_prescribed_partition
---
## Statement

Let $(J_\alpha)_{\alpha<\omega_1}$ be subsets of $\mathbb N$ with infinite
complements. Suppose that for each $\alpha$ there is a set
$O\subseteq J_\alpha$ such that $J_\alpha\setminus O$ is infinite and
$J_\beta\subseteq^* O$ for all $\beta<\alpha$. Then there is a gap as in
the [definition](../index.md) with $A_0$ infinite and
$A_\alpha\cup B_\alpha=J_\alpha$ for every $\alpha$.

## Proof

We construct the pairs by transfinite recursion, keeping both layers
infinite and strictly increasing modulo finite sets. We also impose
the Hausdorff condition that for each $\alpha$ and $n\in\mathbb N$,
$$
\{\beta<\alpha:A_\alpha\cap B_\beta\subseteq[0,n)\}
\quad\text{is finite}.
$$

*Extending the earlier layers.* At stage $\alpha$ choose $O$ as in the
statement and write $D_\beta=B_\beta\cap O$ for $\beta<\alpha$.
The Hausdorff condition still holds at every $\gamma<\alpha$ with $D_\beta$
in place of $B_\beta$. Indeed, a bound on $A_\gamma\cap D_\beta$ can be
enlarged by a bound on the finite set $A_\gamma\setminus O$, independently
of $\beta$.

We seek $L\subseteq O$ almost containing each earlier $A_\beta$, meeting
each earlier $D_\beta$ in a finite set, and satisfying the Hausdorff
condition at $\alpha$ in place of $A_\alpha$. For $\alpha=0$ take
$L=\varnothing$. Otherwise take a nondecreasing cofinal sequence
$(\gamma_k)_{k\in\mathbb N}$ in $\alpha$, allowing repetitions.
For each $k$ choose $m_k\geq k$ so that
$$
L_k=(A_{\gamma_k}\cap O)\setminus[0,m_k)
$$
misses $D_{\gamma_j}$ for $j<k$. This is possible because opposite
layers have finite intersection. Then $L'=\bigcup_kL_k$ almost contains
every earlier left layer. It meets each $D_{\gamma_j}$ in only finitely
many points, so also each $D_\beta$.

*Correcting exceptions.* Call $\beta<\alpha$ exceptional if
$L_k\cap D_\beta=\varnothing$ whenever $\beta<\gamma_k$. For fixed $j$
only finitely many exceptional $\beta$ are at most $\gamma_j$, by the
Hausdorff condition at $\gamma_j$ with bound $m_j$.

For each exceptional $\beta$ let $k(\beta)$ be the first $k$ with
$\beta\leq\gamma_k$. Choose $x_\beta>k(\beta)$ in $D_\beta$ outside all
$D_{\gamma_j}$ for $j<k(\beta)$. Such points exist by strict increase
modulo finite sets, since any nonempty finite list of earlier right layers lies almost
inside the last of them. When the list is empty use the infinitude of $D_\beta$. Put
$L=L'\cup\{x_\beta:\beta\text{ exceptional}\}$. Only the finitely many
exceptional $\beta\leq\gamma_j$ can contribute new points to $D_{\gamma_j}$.

Fix $n$ and suppose $L\cap D_\beta\subseteq[0,n)$. If $\beta$ is exceptional, then
$k(\beta)<n$, allowing only finitely many such $\beta$. Otherwise there
is a $k$ with $\beta<\gamma_k$ and $L_k\cap D_\beta\ne\varnothing$.
Then $k\leq m_k<n$ and $A_{\gamma_k}\cap D_\beta\subseteq[0,n)$.
For each of these finitely many $k$, only finitely many $\beta$ qualify by
the Hausdorff condition at $\gamma_k$.

*Completing the pair.* Split $J_\alpha\setminus O$
into two infinite sets $P,Q$. Put $A_\alpha=L\cup P$ and
$B_\alpha=J_\alpha\setminus A_\alpha$. The earlier layers are almost
contained in their respective successors, and $P,Q$ ensure strict
increase since each earlier union lies almost inside $O$. The condition on
$L$ gives the Hausdorff condition at $\alpha$.

*Excluding a separator.* Suppose $S$ almost separates the two sides.
Let $I_n$ be the set of indices $\alpha$ for which
$(A_\alpha\setminus S)\cup(S\cap B_\alpha)\subseteq[0,n)$.
These sets cover $\omega_1$. For $\beta<\alpha$ in $I_n$ we have
$A_\alpha\cap B_\beta\subseteq[0,n)$. Each element of $I_n$ therefore has
only finitely many predecessors in $I_n$. Counting them gives an injection
of $I_n$ into $\mathbb N$. This would make $\omega_1$ countable.
$\blacksquare$
