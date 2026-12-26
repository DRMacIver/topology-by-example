---
name: 'Countably paracompact branch spaces and $\Delta$-sets'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.branches.countablyParacompactSpace_iff
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: '§5, p. 12 of the preprint, preceding Proposition 5.6'
---
## Statement

For $T\subseteq 2^{\mathbb N}$, the
[Ψ-space of its branches](../families/psi-spaces/index.md) is
[countably paracompact](../properties/countably-paracompact.md)
if and only if $T$ is a *$\Delta$-set*. This means that for
every decreasing sequence of subsets $S_n$ of $T$ with empty
intersection there are relatively open sets $U_n\supseteq S_n$
with empty intersection.

## Proof

*Sufficiency.* Take $(S_n)$ and $(U_n)$ as above. Let $Z_n$ consist
of codes of strings $s$ for which all extensions of $s$ in $T$ lie
in $U_n$. Every $x\in S_n$ has this property for all sufficiently
long prefixes, since $U_n$ is relatively open. Every $x\in T$
lies outside some $U_n$ and has no prefix with code in that $Z_n$.
These are the required
[expansions of decreasing families of tips](../families/psi-spaces/results/countably-paracompact.md).

*Necessity.* Given $(S_n)$ as in the statement, choose $Z_n$ by
the same expansion criterion. For each $k$ let $U_k$ consist of
the $x\in T$ such that for every $n\le k$ there is a prefix of
$x$ of length at least $k$ with code in $Z_n$. These conditions
are relatively open. The set $U_k$ contains $S_k$ since
$S_k\subseteq S_n$ for $n\le k$. Each $x\in T$ has only finitely
many prefix codes in some $Z_n$. For $k$ larger than $n$ and
than all their lengths we have $x\notin U_k$. $\blacksquare$
