# A monothetic Polish group answering Glasner’s question

The entry point is [Glasner/Result.lean](Glasner/Result.lean). Its theorem
`Katznelson.Glasner.glasner` constructs a commutative Polish group with a dense
cyclic subgroup and no nontrivial continuous character into the circle. The group
acts continuously on a nonempty compact metrizable space, and the generator moves
every point. This answers both TBE-OP-0078 and TBE-OP-0079.

## Source

This directory contains the 196 Lean files in the transitive import closure of
`Glasner.Result`, including that module, from
[Sohail Farhangi’s Lean-Certificates](https://github.com/Sohail-Farhangi/Lean-Certificates/tree/edd249e3a16cdc65c8fc4aa1650309e15cfd32ec).
The upstream [formalization record](https://github.com/Sohail-Farhangi/Lean-Certificates/blob/edd249e3a16cdc65c8fc4aa1650309e15cfd32ec/formalization.yaml)
credits OpenAI Codex with producing the proof and names Sohail Farhangi as
responsible maintainer. The original [Apache 2.0 license](LICENSE) applies.

The 112 Katznelson modules and 71 NilBohr modules supply the finite rotation
construction from [Extensions of Katznelson's Question and a hierarchy of recurrence properties](https://github.com/Sohail-Farhangi/Extensions-of-Katznelsons-Question-and-a-hierarchy-of-recurrence-properties/tree/f1505581dfffdf5140bb9b40c9d9a3554d103c19).
The 13 Glasner modules use these finite approximations to form a compact shift
system and the closure of the powers of its shift. For any proposed character,
a sequence of powers converges to the generator while the character values on
that sequence converge to one. By continuity the character is one on the
generator, and hence on the entire group.

## Port

This port by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599)
retains the original module names and namespaces. It adds attribution headers
and adapts the files to the catalogue’s pinned Lean and Mathlib versions.
The source originally targeted Lean 4.36.0-rc1. The vendored modules use upstream
elaboration settings and Lean’s default linters. Catalogue code retains its own
settings. Build the theorem from the `lean` directory with
`lake build --wfail Glasner.Result`.

The version changes here update the spelling of subtype continuity lemmas,
induction case labels, measure evaluation and division lemmas. The torus
argument qualifies the Fourier characters and imports the group integral
lemma directly. A few long lines have been wrapped.
