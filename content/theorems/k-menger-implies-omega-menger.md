---
name: A space that is k-Menger is ω-Menger
kind: implication
hypotheses:
- k-menger
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.k14_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k14_1 _ _ h1 hn)
---
## Statement

If a space $X$ [is k-Menger](../properties/k-menger.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

We first show how to use finitely many members of an $\omega$-cover to
cover all small finite sets near a given compact set. We then apply
the $k$-Menger property separately for each bound on the size of the
finite sets.

*Finite selections near a compact set.* Fix an $\omega$-cover
$\mathcal U$ of $X$ and a compact set $K\subseteq X$. We claim that for
each $n\in\mathbb N$ and each finite $F\subseteq X$ there are an open
set $V\supseteq K$ and a finite $\mathcal W\subseteq\mathcal U$ with
the following property. For every $G\subseteq V$ with $|G|\le n$,
some member of $\mathcal W$ contains $F\cup G$.

For $n=0$ take $V=X$ and a single member containing $F$. Suppose the
claim holds for $n$ and all finite $F$. To prove it for $n+1$, fix $F$
and apply the induction hypothesis for each $x\in K$ with $F\cup\{x\}$
in place of $F$. Denote the resulting open set and finite family by
$V_x$ and $\mathcal W_x$. Let $B_x$ be the intersection of all members
of $\mathcal W_x$ containing $x$. At least one such member exists by
taking $G=\emptyset$, and $B_x$ is an open neighbourhood of $x$.

Choose a finite $T\subseteq K$ such that the $B_x$ for $x\in T$ cover
$K$. Put
$$
V=\left(\bigcup_{x\in T}B_x\right)\cap\left(\bigcap_{x\in T}V_x\right).
$$
This is an open set containing $K$. Take for $\mathcal W$ the union of
the families $\mathcal W_x$ for $x\in T$ together with one member of
$\mathcal U$ containing $F$. This last member handles $G=\emptyset$.
For nonempty $G\subseteq V$ of size at most $n+1$, take $y\in G$ and
$x\in T$ with $y\in B_x$. The set $G\setminus\{y\}$ lies in $V_x$
and has size at most $n$. Some member of $\mathcal W_x$ therefore
contains $F\cup\{x\}\cup(G\setminus\{y\})$. Since it contains $x$, it
contains $B_x$ and hence $y$. This proves the claim.

*Selections for a sequence of covers.* Given $\omega$-covers
$(\mathcal U_i)_{i\in\mathbb N}$, partition $\mathbb N$ into disjoint
infinite sets $I_n$ indexed by $n\ge 1$. Fix $n$. For each $i\in I_n$
let $\mathcal V_i$ consist of all open sets $V$ for which some finite
$\mathcal W\subseteq\mathcal U_i$ has the property in the claim with
$F=\emptyset$ and bound $n$. For each $V\in\mathcal V_i$ fix one such
family $\mathcal W_{i,V}$. The claim puts every compact subset of $X$
in some member of $\mathcal V_i$.

If $X\in\mathcal V_i$ for some $i\in I_n$, select $\mathcal W_{i,X}$
at that index and nothing at the other indices in $I_n$. Otherwise all
the $\mathcal V_i$ for $i\in I_n$ are $k$-covers. Apply the $k$-Menger
property to this sequence, selecting finitely many sets from each
$\mathcal V_i$ to form a $k$-cover. From $\mathcal U_i$ take the union
of the finite families $\mathcal W_{i,V}$ for the selected $V$.

In either case each set $G$ of at most $n$ points lies in one original
member selected at an index in $I_n$. In the second case this follows
because $G$ is compact, so it lies in a single selected $V$ and hence
in some member of $\mathcal W_{i,V}$. Combining the choices for all
$n$ gives finitely many sets from each $\mathcal U_i$. Each chosen set
is proper and open, and every finite set lies in one of them, as required. $\blacksquare$
