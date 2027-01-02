---
name: 'Incompatible splitting decisions on disjoint groups of rows'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.split_rows
---
## Statement

Let $(S_\xi)_{\xi<\kappa}$ be a well-ordered family of
[simultaneous splitters](transversal-coded-splitter.md)
on $\mathbb N$. For a sequence of infinite sets $R_n\subseteq\mathbb N$
there are

* an injection $e:\mathbb N^2\to\mathbb N$,
* infinite sets $Z_{k,m}\subseteq R_{e(k,m)}$, and
* pairwise incompatible binary sequences $\tau_k$ of lengths
  $a_k<\kappa$

such that for each $k$ and each $\xi<a_k$, all but finitely many
$Z_{k,m}$ are almost contained in the side of $S_\xi$ indicated
by $\tau_k(\xi)$. The finite set of exceptions may depend on $\xi$.
Two sequences are incompatible if they disagree at some position
below both their lengths. Here side $1$ is $S_\xi$ and side $0$ its complement.

## Proof

Consider arrays $V_n\subseteq R_n$ with infinitely many infinite
entries. Call the indices of these entries active. Let $a$ be the
first index such that on each side of $S_a$ infinitely many entries
have infinite intersection with that side. Such an index exists
by simultaneous splitting on the active entries.

For each $\xi<a$, exactly one side of $S_\xi$ almost contains
all but finitely many entries. Indeed, one side meets only finitely
many entries infinitely, whereas infinitely many entries are active.
Record the sides giving almost containment as a binary sequence
of length $a$.

Intersect every entry with side $0$ of $S_a$ to get one child
array and with side $1$ to get the other. Both have infinitely
many active entries. Each child and every further subarray with
infinitely many active entries must keep the earlier decisions
and the new decision at $a$. Thus its first splitting position
is strictly later than $a$.

Starting with $R$, save the first child and continue on the second,
repeating this indefinitely. The sequences $\tau_k$ of the saved
arrays are pairwise incompatible, since each later array lies
on the other side of the split at which the earlier one was saved.

Enumerate $\mathbb N^2$. For $(k,m)$ take a fresh active index
$e(k,m)$ from saved array $k$ and let $Z_{k,m}$ be its entry.
Injectivity preserves the assertion about finitely many exceptions. $\blacksquare$
