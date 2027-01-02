---
name: 'The comparison forcing for row bounds has the Knaster property'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.knaster
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$.

In $M$ the [comparison forcing](alpha-bounds-forcing.md) $P(e)$
has the *Knaster property*. Every sequence $(p_\xi)_{\xi<\omega_1}$
of conditions has an uncountable set of indices on which the
conditions are pairwise [compatible](../glossary/forcing.md).

## Proof

Work in $M$. The cardinal $\aleph_1$ is regular since a countable
union of countable sets is countable. Apply the
[$\Delta$-system lemma for finite sets](finite-delta-system.md)
to the sequence of supports, allowing repetitions. This gives an
uncountable $W\subseteq\omega_1$ and a finite root $R$ such that
the supports at any two distinct indices in $W$ intersect in $R$.

Put $C=R\cup\omega$. Restrict each $p_\xi$ for $\xi\in W$ to
$C\times C\times\omega$. There are only countably many possible
restrictions, since these are finite partial functions from a
countable set to $\omega$. One restriction occurs uncountably often.
On that set of indices [agreement gives compatibility](alpha-bounds-compatibility.md).
$\blacksquare$

In particular $P(e)$ has the
[countable chain condition](../glossary/forcing.md) in $M$, since
an uncountable antichain would give a sequence of $\omega_1$
distinct pairwise incompatible conditions.
