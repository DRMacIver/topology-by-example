---
name: 'Countably compact regular $G_\delta$ spaces are compact when $\mathfrak t>\aleph_1$'
kind: implication
hypotheses: [countably-compact, regular, gdelta-space]
conclusion: compact
axioms: [~tower-number-aleph-one]
status: lean
lean: TopologyByExample.compactSpace_of_countablyCompact_regular_gdelta
lean_proof: "TopologyByExample.compactSpace_of_countablyCompact_regular_gdelta a1"
---
## Statement

Assume that [the tower number is larger than $\aleph_1$](../axioms/tower-number-aleph-one.md). Every [countably compact](../properties/countably-compact.md) [regular](../properties/regular.md) [$G_\delta$ space](../properties/gdelta-space.md) is [compact](../properties/compact.md).

## Proof

A countably compact [Lindelöf](../properties/lindelof.md) space is compact, so suppose that such a space $X$ is not Lindelöf. We derive a contradiction.

*Uncountable separated families.* There is no family of points $(z_i)_{i\in I}$ with $I$ uncountable and open sets $Q_i\ni z_i$ such that $z_j\notin Q_i$ for $j\ne i$. Given such a family, write the open set $\bigcup_i Q_i$ as a union of closed sets $F_n$ for $n\in\mathbb N$. Some $F_n$ contains $z_i$ for infinitely many $i$. A sequence of these points with distinct indices has a cluster point $x\in F_n$. Then $x$ lies in some $Q_i$, which must contain infinitely many terms of the sequence, a contradiction.

*A separated sequence.* Take an open cover of $X$ with no countable subcover. Recursively choose points $y_\alpha$ and members $U_\alpha\ni y_\alpha$ of the cover, for $\alpha<\omega_1$, such that $y_\alpha\notin\bigcup_{\beta<\alpha}U_\beta$. By regularity take an open $V_\alpha\ni y_\alpha$ with $\overline{V_\alpha}\subseteq U_\alpha$. Then $y_\beta\notin\overline{V_\alpha}$ whenever $\alpha<\beta$. The open set $\bigcup_\alpha V_\alpha$ is a countable union of closed sets, one of which, $F$, contains $y_\alpha$ for all $\alpha$ in some uncountable set $S$.

*A countable set with a large closure.* We show that some countable $C\subseteq S$ has $y_\alpha\in\overline{\{y_\gamma:\gamma\in C\}}$ for uncountably many $\alpha\in S$. Otherwise there is a strictly increasing sequence $(\mu_\xi)_{\xi<\omega_1}$ in $S$ such that $y_{\mu_\xi}\notin\overline{\{y_{\mu_\eta}:\eta<\xi\}}$ for every $\xi$. The points $y_{\mu_\xi}$ and the open sets
$$
V_{\mu_\xi}\setminus\overline{\{y_{\mu_\eta}:\eta<\xi\}}
$$
form an uncountable separated family, which is impossible.

*The contradiction.* The set $C$ is nonempty. List it as $\gamma_0,\gamma_1,\dots$, with repetitions if necessary, and put $d_n=y_{\gamma_n}$. For a finite set $s\subseteq\omega_1$ let
$$
A_s=\{n\in\mathbb N:d_n\notin V_\beta\text{ for all }\beta\in s\}.
$$

Suppose first that every $A_s$ is infinite. Since $A_s\cap A_t=A_{s\cup t}$, the family of the sets $A_s$ has the strong finite intersection property, and it has at most $\aleph_1$ members. By [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md) the pseudo-intersection number exceeds $\aleph_1$, so there is an infinite $B\subseteq\mathbb N$ with $B\setminus A_s$ finite for every $s$. The sequence $(d_n)_{n\in B}$ has a cluster point $x$ in the closed set $F$, and $x\in V_\beta$ for some $\beta$. Hence $d_n\in V_\beta$ for infinitely many $n\in B$, contradicting that $B\setminus A_{\{\beta\}}$ is finite.

Suppose now that some $A_s$ is finite. Let $t=s\cup\{\gamma_n:n\in A_s\}$, a finite set. Every $d_n$ lies in $V_\beta$ for some $\beta\in t$, so $\overline{\{d_n:n\in\mathbb N\}}\subseteq\bigcup_{\beta\in t}\overline{V_\beta}$. Choose $\alpha\in S$ above every member of $t$ with $y_\alpha$ in the closure on the left. Then $y_\alpha\in\overline{V_\beta}$ for some $\beta<\alpha$, a contradiction. $\blacksquare$
