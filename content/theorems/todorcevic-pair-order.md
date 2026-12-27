---
name: Transitivity of comparison at the first difference on a common domain
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Lex.trans
concerns:
  spaces: [todorcevic-left, todorcevic-right]
---
## Statement

For each countable [ordinal](../glossary/ordinal-and-cofinality.md) $\alpha$ let $e_\alpha:\alpha\to\mathbb N$ be the [coherent function](../spaces/omega-one/results/coherent-sequence.md) at $\alpha$. Write $\alpha\prec\beta$ if there is a first coordinate $\xi<\min\{\alpha,\beta\}$ at which the two functions differ, and $e_\alpha(\xi)<e_\beta(\xi)$. If they agree on their common domain, neither strict comparison holds.

Define $\alpha\preccurlyeq_L\beta$ to mean $\alpha=\beta$ or $\alpha\prec\beta$, and $\alpha\preccurlyeq_R\beta$ to mean $\alpha=\beta$ or $\beta\prec\alpha$. For either choice of $d\in\{L,R\}$, the relation $\preccurlyeq_d$ is transitive.

## Proof

Suppose $\alpha\prec\beta$ and $\beta\prec\gamma$, with first differences at $\xi$ and $\eta$ respectively. The smaller of $\xi,\eta$ lies in all three domains, and below it all three functions agree. If $\xi<\eta$, then $e_\alpha(\xi)<e_\beta(\xi)=e_\gamma(\xi)$. If $\eta<\xi$, then $e_\alpha(\eta)=e_\beta(\eta)<e_\gamma(\eta)$. If $\xi=\eta$, both inequalities at this coordinate are strict. Thus $\alpha\prec\gamma$ in every case.

Adding equality preserves transitivity, as does reversing both comparisons. This gives the assertion for $\preccurlyeq_L$ and $\preccurlyeq_R$. $\blacksquare$
