# Property clamping: settling the most restrictive properties

Fixing one property can leave very few full profiles (an assignment of true or false to all 312 properties).
`python -m topology_by_example.property_clamp` lists the literals with at most 1000 profiles allowed by the ZFC
theorems and what is left of each (`docs/agents/tools.md`, "Property clamping"). This note records the first pass,
of 2026-12-22.

| Literal | Allowed before | Unresolved before | Allowed now | ZFC examples | Independent | Above a measurable |
|---|---|---|---|---|---|---|
| `empty-space-property` | 1 | 0 | 1 | 1 | | |
| `subsingleton`, `~nondegenerate` | 2 each | 0 | 2 each | 2 | | |
| `~at-least-three-points` | 5 | 0 | 5 | 5 | | |
| `~at-least-four-points` | 21 | 12 | 14 | 14 | | |
| `discrete` | 14 | 6 | 14 | 8 | 5 | 1 |
| `indiscrete` | 14 | 7 | 14 | 8 | 5 | 1 |
| `ordinal-space` | 745 | 732 | 58 | 26 | 27 | 5 |

No other property or negated property allows at most 1000 profiles. The next smallest were `stonean` (1208),
`has-cofinite-topology` (3158) and `partition-topology` (3391). Every other literal allows more than 6000.

**Ordinal spaces.** The 58 profiles are 16 countable ones and 42 uncountable ones. Up to homeomorphism the
uncountable examples come from the initial ordinal $E$ of a cardinal $\kappa$ and its one-point compactification $A$:
$E$, $A$, $A \sqcup A$, $A \sqcup \mathbb N$ and $A \times \mathbb N$, one of each for each class of $\kappa$ that the
cardinality properties distinguish. The first uncountable ordinal has a profile of its own, with one version under CH
and one under its negation. The implications that cut 745 profiles to 58 are the theorems
`content/theorems/ordinal-space-*` on first countability, finite Cantor–Bendixson rank, the Lindelöf property and
the compact-open topology.

**Measurable cardinals.** The seven profiles of the last column say that the cardinality is at least a measurable
cardinal. ZFC with no measurable cardinals excludes them. If a measurable cardinal exists, they are realised: see the
general theorems `existence-discrete-above-measurable`, `existence-indiscrete-above-measurable` and
`existence-ordinal-profiles-above-measurable`. The consistency of a measurable cardinal does not follow from that of
ZFC, so these profiles cannot be independent in the sense used elsewhere, and the tool marks them `excluded*`.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
