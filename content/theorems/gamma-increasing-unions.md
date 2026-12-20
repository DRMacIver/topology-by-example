---
name: The γ-property in increasing unions
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_monotone
references:
  - {source: orenshtein-tsaban-2011, locator: "Theorem 2.8 and Lemmas 2.7 and 2.9"}
---
## Statement

Let $X=\bigcup_n X_n$ with $X_n\subseteq X_{n+1}$. Suppose every open
[$\omega$-cover](gamma-and-omega-covers.md) of each $X_n$ contains a
$\gamma$-cover. Then the same holds for $X$.

## Proof

Take an open $\omega$-cover $\mathcal U$ of $X$. If every $X_n$ lies in a
member, pick one such member at each stage. Each point eventually belongs
to the choices. Otherwise discard an initial segment so no member contains
any $X_n$. On each $X_n$ the traces form an open $\omega$-cover. Choose
$U_{n,m}\in\mathcal U$ whose traces in row $n$ are distinct members of a
$\gamma$-subcover.

Start with all column indices available. At stage $j$, for every $n\ge j$
and $r\in\mathbb N$ offer all $X_j\cap U_{n,m}$ with available $m\ge r$.
Each row still has infinitely many indices, and all but finitely many
sets in that row contain any given finite subset of $X_j$. Enumerate the
pairs $(n,r)$ and [choose one index per pair](gamma-indexed-open-families.md)
so each point of $X_j$ belongs to all but finitely many choices. In each
row $n\ge j$ retain just the chosen indices. They are unbounded since
$r$ is arbitrary. For each $x\in X_j$ every retained member of every
sufficiently late row contains $x$.

Take a member of row $n$ just after stage $n$. Later thinnings respect
earlier ones, so each point of $X$ eventually belongs to these choices.
In either case no proper set can occur infinitely often, and the range
is a $\gamma$-cover. $\blacksquare$
