---
name: A countable relatively compact cover in countably tight pseudoradial spaces
kind: implication
hypotheses: [countable-tightness, pseudoradial, strategically-k-menger]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaRelative_of_tight_pseudo
lean_proof: "@TopologyByExample.CoverGames.sigmaRelative_of_tight_pseudo X t h1 h2 h3"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[pseudoradial](../properties/pseudoradial.md) space with
[countable tightness](../properties/countable-tightness.md) is
[σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

Follow the [transfinite argument for $k_1$-spaces](k1-strategic-k-menger-sigma-relative.md).
If the conclusion fails it gives an uncountable indexed family of
points $x_\alpha$ such that each compact set meets only finitely many
$F_\alpha=\overline{\{x_\alpha\}}$. It suffices to show that every
union of these closed sets is closed, since the same Lindelöf argument
then gives a contradiction.

First consider a countable union. It contains all limits of sequences
in it, since the range of a convergent sequence together with its
limit is compact and meets only finitely many $F_\alpha$. If the union
were not closed, a transfinite sequence in it would converge outside
it by pseudoradiality. For each closed set in the union take a
threshold beyond which the sequence avoids that set. These countably
many thresholds are cofinal, since a term beyond them all would lie
outside the union. Hence an ordinary sequence in the union converges
outside it, a contradiction.

Finally, every point in the closure of an arbitrary union lies in
the closure of a countable subset by countable tightness. This subset
lies in a countable subunion, which is closed by the preceding argument. $\blacksquare$
