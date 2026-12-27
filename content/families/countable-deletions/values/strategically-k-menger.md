---
property: strategically-k-menger
value: true
when: [sigma-compact]
status: lean
lean: TopologyByExample.CountableDeletion.strategic_k_menger
---
Write $X=\bigcup_n K_n$ with $K_n$ compact and increasing. Fix a
sequence $(m_n)$ in which each nonnegative integer occurs infinitely
often. Since [compact sets of $X'$ are finite](anticompact.md), the
task is to catch each finite set in a single chosen member.

*One round.* Given the $k$-cover $\mathcal U_n$ and a finite set $A_n$
to be specified, consider each tuple $x\in K_n^{m_n}$. Choose a member
$U_x$ containing $A_n$ and all entries of $x$. Each entry lies in an
open set of $X$ contained in $U_x$ apart from countably many points.
Their union $V_x$ contains all the entries and $V_x\setminus U_x$ is
countable. Choose finitely many boxes $V_x^{m_n}$ covering $K_n^{m_n}$
and play the corresponding $U_x$. For $m_n=0$ the empty tuple gives
one such choice. Let $C_n$ be the union of the differences
$V_x\setminus U_x$ for these choices.

*Remembering the exceptions.* Fix increasing finite sets $C_n(k)$ with
union $C_n$ and take
$$
A_n=\bigcup_{i<n}C_i(n).
$$
Make all choices by fixed rules, so the strategy uses only covers seen
so far. Each point in any $C_i$ belongs to $A_n$ for all sufficiently
large $n$.

*The win.* Given a finite set $B$, choose $n$ with $m_n=|B|$ so late that
$B\subseteq K_n$ and $B\cap\bigcup_i C_i\subseteq A_n$. List $B$ as a
tuple. The chosen box containing this tuple gives a single $U_x$
containing $B\setminus C_n$ as well as $A_n$, hence all of $B$. $\blacksquare$
