# Special subsets of the real line: coverage audit

Status: incomplete, 1 December 2026. This audits Example 32 of the second edition,
pp. 60–61. Its chart row is blank because the heading collects several examples.
The table distinguishes existing identifications from work still needed.

| Item | Spaces or constructions | Coverage |
| --- | --- | --- |
| 1 | The positive reciprocal sequence, and its union with a disjoint closed interval | The sequence is countably infinite and discrete. Record its exact identification with the discrete family; account separately for the interval union. |
| 2 | The reciprocal sequence together with zero | Already identified with the countable Fort space by `FortSpaces.exists_homeomorph_harmonicSet`, exposed in `content/families/fort-spaces/results/convergent-sequence.md`. The ordinal representative is identified by the same family's ordinal result. |
| 3 | The sequence alternating reciprocals with one plus reciprocals | Its range contains the point 1, which is also a limit of the translated reciprocals. It is not a discrete space. Account for its decomposition into a convergent sequence with its limit and an infinite discrete summand. |
| 4 | Shrinking open intervals about 1, their intersection and interiors | Open intervals and the singleton have existing representatives. Record the concrete identifications and distinguish the ambient set operations from properties of these subspaces. |
| 5 | An open interval with its midpoint removed | Two disjoint open intervals; account for the sum of two real lines. The regular-open-set calculations are ambient statements. |
| 6 | Two closed intervals meeting at one endpoint | Each interval and their union are closed-interval spaces; their intersection is a singleton. Record the exact identifications. |
| 7 | An open and a closed interval, with embeddings into one another | Existing real-line and closed-interval representatives. Record the displayed embeddings; they do not establish a homeomorphism. |
| 8 | A closed interval and two isolated points in different orders on the line | Account for their common topological sum. The failure of an ambient homeomorphism is a separate assertion. |
| 9 | The composite subset used for the fourteen closure–complement sets | Audit the displayed set and its summands against the diagram, then account for the resulting subspace types. This item remains unfinished; the initial subset alone does not account for all the displayed sets. |
| 10 | Positive integers with the ordinary and reciprocal-distance metrics | Both topologies are discrete. Record the exact metric identification; failure of completeness for a chosen metric does not imply failure of complete metrizability. |

The theorem for item 2 is already part of the canonical Lean library and has a
reader-facing proof. No new source cross-identification is added for Example 32
until the remaining items are accounted for. The presence of an existing space
with the same property values is not, by itself, an identification of these
subsets.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
