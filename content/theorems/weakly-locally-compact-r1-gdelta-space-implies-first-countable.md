---
name: 'Countable bases from compact neighbourhoods and closed Gδ sets'
kind: implication
hypotheses: [weakly-locally-compact, r1, gdelta-space]
conclusion: first-countable
status: lean
lean: TopologyByExample.first_of_weak_r1_gdelta
cross_ids:
  pi-base: [T000517]
---
## Statement

Every weakly locally compact $R_1$ space in which closed sets are $G_\delta$ is first countable.

## Proof

The space is [completely regular](weakly-locally-compact-r1-implies-completely-regular.md).
Fix $x$, a compact neighbourhood $K$ and a sequence of open sets whose
intersection is $\overline{\{x\}}$. By regularity choose a closed
neighbourhood of $x$ inside each of these open sets and inside $K$.
Take successive finite intersections to obtain decreasing compact
neighbourhoods whose intersection is $\overline{\{x\}}$.

Every open neighbourhood of $x$ contains this closure by $R_0$.
If it contained none of the compact neighbourhoods, their intersections
with its complement would be decreasing nonempty closed subsets of $K$
with empty intersection.
$\blacksquare$
