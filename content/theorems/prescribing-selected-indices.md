---
name: 'Prescribing exactly the indices retained by a selection'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.PrefixSelection.exists_section
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Let $A\notin I$. Suppose $H$ maps subsets of $\mathbb N$ to subsets
of $\mathbb N$, with $H(B)\subseteq B$ and
$H(B\cap[0,n))=H(B)\cap[0,n)$ for every $B,n$.
Assume $H(B)$ is infinite for every infinite $B\subseteq A$.

There are a positive $T\subseteq A$ and a map $\theta$ on subsets of
$\mathbb N$ such that, for each $C\subseteq T$,
$$
\theta(C)\subseteq A,\qquad
\theta(C)\cap T=H(\theta(C))=C.
$$
For $C,C'\subseteq T$ and $k\in T$, agreement of $C$ and $C'$ on
$[0,k]$ implies agreement of $\theta(C)$ and $\theta(C')$ there. In particular the restriction $2^T\to 2^A$ is continuous,
since $T$ is unbounded.

## Proof

For a finite prefix $s\subseteq A\cap[0,n)$, all but finitely many
$k\in A$ admit an extension $u\subseteq A\cap[0,k]$ with
$$
u\cap[0,n)=s,\qquad H(u)=H(s)\cup\{k\}.
$$
Otherwise append to $s$ all the failing indices from $n$ onwards.
The resulting infinite set has a first newly selected index $k$.
Truncating just after $k$ gives the forbidden extension.

Let $R_n$ consist of the $k\in A$ above $n$ admitting such extensions
for all prefixes at all cutoffs up to $n$. There are only finitely
many of these prefixes, so $R_n$ is cofinite in $A$ and positive.
Take a positive diagonal $T$ for this decreasing sequence.

Fix an extension for each admissible choice. Starting from the empty
set, process $k\in T$ in order, using cutoff zero initially and one
past the preceding element of $T$ thereafter. If $k\in C$ take the
chosen extension. It includes $k$ since the output lies in the input,
and it adds exactly $k$ to the output. Otherwise leave the prefix
unchanged through $k$. Later steps preserve both the input and output
through $k$. The union defines $\theta(C)$ with the required dependence
on prefixes. Set $\theta(C)=\emptyset$ for $C\not\subseteq T$. $\blacksquare$
