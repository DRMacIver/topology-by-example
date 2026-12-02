---
name: Uncountable powers of the discrete naturals are not normal
kind: general
status: lean
lean: TopologyByExample.StoneProduct.not_normalSpace
concerns:
  properties: [normal]
references:
  - {source: stone-1948-products, locator: "Theorem 3, pp. 980–981"}
---
## Statement

For every uncountable set $I$, the product $\mathbb N^I$ of discrete copies
of the natural numbers is not normal.

## Proof

For $k=0,1$, let $A_k$ consist of the functions whose fibres at values other
than $k$ have at most one element. Each $A_k$ is closed: a failure is detected
by fixing two coordinates with the same value different from $k$. A function
in both sets would be injective, impossible because $I$ is uncountable.

Suppose open sets $U,V$ contain $A_0,A_1$, respectively. A finite assignment
will mean an injective assignment of values at least $2$ to a finite subset
of $I$. Extend it by zero outside its domain to obtain a point of $A_0$.
Choose a finite-coordinate neighbourhood of this point inside $U$, and extend
the assignment's domain to include all coordinates of that neighbourhood,
using fresh values where necessary. Repeating this gives compatible finite
assignments $p_n$ with increasing domains $D_n$.

Define $y$ by the union of these assignments on $\bigcup_nD_n$, and by $1$
elsewhere. Then $y\in A_1\subseteq V$. Choose a finite set $G$ such that
agreement with $y$ on $G$ ensures membership in $V$. For sufficiently large
$n$, all coordinates of $G$ which ever enter an assignment already belong to
$D_n$. Let $F_n$ be the coordinates of the chosen neighbourhood in $U$ at
stage $n$. On $F_n$, use the zero-extension of $p_n$; elsewhere use $y$.
This function lies in $U$. It also agrees with $y$ on $G$: a coordinate in
$G\cap F_n$ belongs to $D_{n+1}$, hence already to $D_n$, where the assigned
values agree. Thus $U\cap V$ is nonempty, proving nonnormality.
$\blacksquare$
