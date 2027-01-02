---
name: 'Reflecting a nonmeagre family to an early stage of a finite support iteration'
kind: general
status: lean
lean: TopologyByExample.Forcing.Nonmeagre.exists_early_catches
---
## Statement

Let $M$ be a countable transitive model of ZFC and
[CH](../axioms/ch.md). Take a finite support iteration of
[forcings with the countable chain condition](../glossary/forcing.md)
in $M$ of length $\lambda=\omega_2^M$, with the conditions of
each iterand labelled by $\omega_1^M$. The *support* of a condition
is the finite set of stages at which it specifies a label.
For a generic filter $G$ write $V_\beta=M[G\restriction\beta]$
for $\beta\le\lambda$.

Let $\mathcal I$ be a [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
family of subsets of $\mathbb N$ in $V_\lambda$, with category
computed in Cantor space there. There are an $\alpha<\lambda$
and a subfamily $\mathcal K\subseteq\mathcal I$ in $V_\lambda$
of size at most $\aleph_1$ there such that

* all members of $\mathcal K$ belong to $V_\alpha$, and
* for each sequence $(T_n)\in V_\alpha$ of subsets of $\mathbb N$
  there is a single $A\in\mathcal K$ for which $H(A)$ meets
  every [good test](alpha-hitting-tests.md) among the $T_n$.

Here $H(A)$ is the [set of measure codes](alpha-hitting-tests.md)
whose net value on the prescribed side of $A$ meets the threshold
of their level. The family $\mathcal K$ itself need only belong
to $V_\lambda$.

## Proof

We first obtain witnesses in the last model, then close an
initial stage under a choice of their names.

*Dense open sets.* In $V_\lambda$ fix a good test $T$. The
condition $H(A)\cap T\ne\varnothing$ on $A$ is open since one
code witnesses it using finitely many bits. It is dense too.
Fix a prefix of length $m$ and take $(b,f)\in T$ at the witnessing
level $b=(c,k)$ with $f$ valid at $m$. Extend the prefix so every
entry of the list of $f$ belongs to $A^c$, the side of $A$
specified by $c$. Then $N_f(A^c)\ge0$, also for an empty list.
Thus $(b,f)\in H(A)$.

For a sequence $(T_n)$ use these open sets at the good tests
and the whole space at the other indices. The intersection has
meagre complement and so contains some member of $\mathcal I$.

*Counting names.* The iteration has the countable chain condition
by the [finite support argument](transversal-directed-random.md).
At a successor the preceding forcing preserves $\omega_1$, and
the last forcing has only countable antichains there. At a limit
the [finite $\Delta$-system lemma](finite-delta-system.md) reduces
compatibility to an earlier stage containing a common root.
Thus all stages preserve cardinals and cofinalities.

A sequence $(T_n)$ can be coded by a subset of $\mathbb N^2$.
As in the [nice name argument](cohen-countable-support.md) use
one countable deciding antichain per bit, retaining the conditions
deciding it positively. Such names have countable support. Each
iteration of length $\beta<\lambda$ has at most $\aleph_1$
conditions in the finite label presentation. Hence at most
$(\aleph_1)^{\aleph_0}=\aleph_1$ nice names are needed at $\beta$,
by CH in $M$. This applies to single reals as well.

*Closing a stage.* Fix a name for $\mathcal I$ and a condition
in $G$ forcing the existence of witnesses for all sequences as
above. In $M$, for each $\beta<\lambda$ and each of the nice
names at $\beta$, choose a name for a witnessing real below
this condition. This uses the forcing theorem, combining names
along a maximal antichain deciding witnesses. Replace the chosen
names by nice names in the whole iteration. Their supports for a
fixed $\beta$ have union of size at most $\aleph_1$, so are bounded
below $\lambda$.

Build in $M$ a strictly increasing continuous sequence of stages
of length $\omega_1$, at each successor going beyond this bound
for the previous stage. Its supremum $\alpha$ is below $\lambda$
and has cofinality $\omega_1$. Every sequence of tests in $V_\alpha$
has a nice name whose countable support is bounded by some stage
on this list. Hence it has a witness from $V_\alpha$ which belongs
to $\mathcal I$ in $V_\lambda$.

Finally form
$\mathcal K=\mathcal I\cap\mathcal P(\mathbb N)^{V_\alpha}$
in the last model. The count of real names at $\alpha$ gives
its size bound, and the preceding choices give the simultaneous
witness for each early sequence. $\blacksquare$

Under a condition on the iterands this same family
[splits each sequence in the final extension](alpha-hitting-preservation.md).
