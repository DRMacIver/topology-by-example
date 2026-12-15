---
name: 'Čech-complete hemicompact spaces are weakly locally compact'
kind: implication
hypotheses: [cech-complete, hemicompact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.SatA.cech_hemicompact_weaklyLocallyCompact
---
## Statement

Every Čech-complete hemicompact space is weakly locally compact.

## Proof

Let $X$ be Čech-complete and hemicompact, with compact sets $K_1, K_2, \ldots$ such that every compact
subset of $X$ lies in some $K_n$. Let $x \in X$. Suppose that $x$ has no compact neighbourhood.

*Claim: $x$ lies in a compact set $C$ with open sets $W_1 \supseteq W_2 \supseteq \cdots \supseteq C$ such
that every open set containing $C$ contains some $W_n$.* The space $X$ is Tychonoff, and it is a
$G_\delta$-set in its Stone–Čech compactification $\beta X$, say $X = \bigcap_n G_n$ with each $G_n$
open. By regularity of $\beta X$ choose open sets $V_n \ni x$ of $\beta X$ with
$\overline{V_1} \subseteq G_1$ and $\overline{V_{n+1}} \subseteq V_n \cap G_{n+1}$. Then
$D = \bigcap_n \overline{V_n} = \bigcap_n V_n$ is a compact subset of $\bigcap_n G_n = X$ containing
$x$. If $O$ is open in $\beta X$ and contains $D$, the closed sets $\overline{V_n} \setminus O$ of the
compact space $\beta X$ decrease and have empty intersection, so one of them is empty, and
$\overline{V_n} \subseteq O$ for some $n$. Put $C = D$ and $W_n = V_n \cap X$. Every open subset of $X$
containing $C$ has the form $O \cap X$ with $O$ open in $\beta X$ and $O \supseteq D$, so it contains
some $W_n$, which proves the claim.

Since $x$ has no compact neighbourhood and $W_n$ is an open neighbourhood of $x$, the set $W_n$ is not
contained in $K_n$. Choose $y_n \in W_n \setminus K_n$ and put $S = C \cup \{y_n : n \ge 1\}$. We show
that $S$ is compact. Given an open cover of $S$, finitely many members cover $C$; their union is an
open set containing $C$, so it contains some $W_m$ and therefore every $y_n$ with $n \ge m$. Finitely
many further members cover $y_1, \ldots, y_{m-1}$. Hence $S$ is compact. By hemicompactness $S \subseteq K_m$
for some $m$, contradicting $y_m \notin K_m$. $\blacksquare$
