---
value: false
status: lean
lean: TopologyByExample.LadderTree.not_strategicMenger
---
A set $C\subseteq\omega_1$ is *club* if it is unbounded and contains every countable limit ordinal $\delta>0$ in which
$C\cap\delta$ is unbounded. A set is *stationary* if it meets every club set. Countable intersections of club sets are
club. If $C_\beta$ is club for each $\beta<\omega_1$, then so is the diagonal intersection
$\{\delta:\delta\in C_\beta\text{ for all }\beta<\delta\}$. There are only countably many nodes with all terms below a
given countable ordinal. So if $C_t$ is club for each node $t$, there is a club set of limit ordinals $\delta$ that
belong to $C_t$ for every node $t$ with all terms below $\delta$. We call this *diagonalising over nodes*. The same holds
for club sets indexed by finite sequences of nodes.

*Claim.* Let $T$ be a set of nodes containing an initial segment of every missing sequence. Then there is a club set $C$
such that for every limit ordinal $\delta\in C$ some initial segment of $b_\delta$ belongs to $T$.

Suppose not. Then the set $E$ of all limit ordinals $\delta>0$ such that no initial segment of $b_\delta$ belongs to $T$
is stationary. Let $S$ be the set of nodes $t$ such that $E_t=\{\delta\in E:t\text{ is an initial segment of }b_\delta\}$
is stationary. The empty sequence belongs to $S$, and initial segments of members of $S$ belong to $S$.

*Members of $S$ have extensions in $S$ with arbitrarily large terms.* Let $t\in S$ and $\beta<\omega_1$, and suppose that
no $u\in S$ extending $t$ has a term above $\beta$. For each node $u$ extending $t$ with a term above $\beta$ there is a
club set $C_u$ disjoint from $E_u$. Put $C_u=\omega_1$ for the other nodes. Diagonalising over nodes gives a
$\delta\in E_t$ with $\delta>\beta$ that belongs to $C_u$ for each node $u$ with all terms below $\delta$. Take for $u$
an initial segment of $b_\delta$ that extends $t$ and has a term above $\beta$. Then $\delta\in E_u\cap C_u$, a
contradiction.

*Two members of $S$ are incomparable.* Otherwise any two members of $S$ of the same length are equal, so $S$ is countable
and the terms of its members are bounded in $\omega_1$. This contradicts the previous step.

*A missing sequence.* Start with incomparable $p_0,q_0\in S$. Given $p_n$ and $q_n$, choose $p_{n+1}\in S$ extending
$p_n$ with a term above all terms of $p_n$ and $q_n$. Then choose $q_{n+1}\in S$ extending $q_n$ with a term above all
terms of $q_n$ and $p_{n+1}$. The $p_n$ and the $q_n$ are the initial segments of two infinite sequences $c$ and $c'$. If
both were branches, their suprema would be equal by construction, so $c=c'$, although $p_0$ and $q_0$ are incomparable.
So one of them, say $c$, is missing, as the argument for $c'$ is the same. All its initial segments belong to $S$, and
one of them, $t$, belongs to $T$. As $E_t$ is nonempty, $t$ is an initial segment of some $b_\delta$ with $\delta\in E$.
This contradicts the definition of $E$, and the claim is proved.

*The game.* Fix a strategy for the second player in the [Menger game](../../properties/strategically-menger.md). For a
missing sequence $c$ let $\mathcal W_c$ be the increasing open cover of $X$ by the
[sets $X\setminus[c|n]$](index.md). The first player will use only these covers. After a finite history $h$, let $T_h$ be
the set of nodes $t$ for which there is a missing sequence $c$ such that the response to $\mathcal W_c$ after $h$ misses
$[t]$. Choose such a sequence $c(h,t)$ for each $t\in T_h$. A finite subset of $\mathcal W_c$ has its union contained in
some $X\setminus[c|n]$. So $T_h$ contains an initial segment of every missing sequence, and the claim gives a club set
$C_h$.

A finite sequence $(t_0,\dots,t_{k-1})$ of nodes describes the history in which the first player successively presents
the covers for $c(h_i,t_i)$, where $h_i$ is the history before the $i$th inning, as long as $t_i\in T_{h_i}$ for each
$i$. Diagonalising over these sequences, we get a limit ordinal $\delta>0$ that belongs to $C_h$ for every history $h$
described by nodes with all terms below $\delta$.

The first player now plays so that no response covers $b_\delta$. After a history $h$ described by nodes with all terms
below $\delta$, some initial segment $t$ of $b_\delta$ belongs to $T_h$, since $\delta\in C_h$. The first player presents
$\mathcal W_{c(h,t)}$, and the response misses $[t]$, which contains $b_\delta$. The terms of $t$ are below $\delta$, so
the play continues in this way. The second player loses, and the strategy is not winning. $\blacksquare$
