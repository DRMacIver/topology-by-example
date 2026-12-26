# Disjoint sums

Prove the four unrestricted disjoint sum equivalences for a basis of
contractible open sets, a basis of simply connected open sets, $LC$
and $LC^1$. The other four weak and semilocal rules are already recorded.
Work in `Wip/LocalHomotopySum.lean` and
`staging/theory/local-homotopy-sum/`. Check the four transfer records
against the compiled declarations. Leave integration to the coordinator.

Expected proof for all four rules. A summand is open. Intersect a given
neighbourhood with the summand containing the point, work there and
transport the smaller neighbourhood back by the inclusion. A contraction
or a path homotopy in that intersection composes with its inclusion
into the original neighbourhood. Conversely, any neighbourhood inside a
summand is a neighbourhood in the sum, so a witness there lies entirely
in the summand. This argument also covers empty summands.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
