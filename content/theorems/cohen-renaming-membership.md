---
name: Renaming Cohen coordinates preserves forced membership
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenSymmetry.forces_iff_renamed
---
## Statement

Let $M$ be a countable transitive model of ZFC and $P$ the Cohen
forcing of finite partial functions from $\kappa\times\omega$ to
$\{0,1\}$, for $\kappa\in M$. Let $d,\tau,\sigma,A,B\in M$, where
$\tau,\sigma$ are names and $A,B$ are subsets of $P$ witnessing
membership as in [the nice name construction](cohen-countable-support.md).
Thus for all $M$-generic $G$,
$$
d\in\tau^G\iff G\cap A\ne\varnothing,\qquad
d\in\sigma^G\iff G\cap B\ne\varnothing.
$$

Let $\rho$ be a bijection between two subsets of $\kappa$. Renaming
a condition sends each assignment at $(i,m)$ to the same assignment
at $(\rho(i),m)$, discarding assignments with $i$ outside the domain
of $\rho$. Suppose the renaming of every $a\in A$ extends some $b\in B$,
and the reverse renaming of every $b\in B$ extends some $a\in A$.
If $p,q\in P$ have exactly corresponding assignments on the domain
and range of $\rho$, then
$$
p\Vdash\check d\in\tau\quad\Longleftrightarrow\quad
q\Vdash\check d\in\sigma.
$$

## Proof

The left side means that every extension of $p$ is compatible with
some member of $A$. Indeed, failure of this condition gives a generic
filter through such an extension missing $A$. If the condition holds,
the extensions of members of $A$ are dense below $p$, so every generic
filter containing $p$ meets $A$.

Suppose the left side holds and take any extension $s$ of $q$. Rename
$s$ backwards and combine it with $p$. These assignments agree wherever
both are defined. The union belongs to $M$ since it is a finite set of
elements of $M$, even if $\rho$ is external. Choose $a\in A$ compatible
with this union. Its renaming is compatible with $s$ and extends some
$b\in B$. Thus $s$ is compatible with $b$. This proves the right side
by the same criterion, and reversing the roles gives the converse.
$\blacksquare$
