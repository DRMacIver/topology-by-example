---
name: Countable enlargements preserve the tail condition
order: 11
when: [generic]
status: lean
lean: TopologyByExample.MichaelModification.Generic.union_countable
---
## Statement

Let $L\subseteq X$ be the range of a sequence satisfying the
[tail condition](../index.md). For any countable $E\subseteq X$
the set $L\cup E$ is again the range of such a sequence.

## Proof

Write the sequence as $(x_\alpha)_{\alpha<\omega_1}$. On the first
$\omega$ indices replace its terms by an enumeration with repetitions
of the nonempty countable set
$\{x_n:n<\omega\}\cup E$. This gives the desired range. Every previous
tail bound $\beta$ can be replaced by $\max\{\beta,\omega\}$, since
nothing changed at or beyond that index. $\blacksquare$
