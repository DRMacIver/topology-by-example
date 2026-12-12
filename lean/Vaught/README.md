# Infinitary Vaught counterexample

The entry point is `Palomar.Solution`. Its theorem
`PalomarChallenge.independent_challenge` gives a countable relational language and
an infinitary sentence with exactly ℵ₁ isomorphism classes of countably infinite
models and no nonempty perfect set of pairwise nonisomorphic model codes.

The 910 Lean files here are the transitive source dependencies of this theorem,
including its own module, from the [Ackerman–Freer–Knight formalization](https://github.com/cameronfreer/vaught-conjecture-palomar/tree/032ccb7a25b0ff6227128aa0aeba549c5901ea9a).
Cameron Freer carried out the formalization with Nathanael Ackerman and Robin Knight.
The upstream Apache 2.0 license is included in [LICENSE](LICENSE). The article is
[*A counterexample to Vaught's conjecture for infinitary logic*](https://arxiv.org/abs/2610.15217).
The argument concerns infinitary logic. The first-order conjecture is a separate question.

## Port

This copy uses the catalogue's Lean and Mathlib versions. It preserves the module
names and namespaces. Changes include removing blueprint annotations and the
Architect dependency, updating imports and API names, adapting proof elaboration
and typeclass parameters, removing redundant tactics, adjusting layout, and
marking the adaptations in the headers. It uses Lean's default linters and the
upstream libraries' elaboration settings. The catalogue modules retain Mathlib's
standard linter set. No precompiled proof files are required.

Build the counterexample from the `lean` directory with
`lake build --wfail Palomar.Solution`.

The port registers a topology on permutations of the natural numbers using both
the permutation and its inverse. The catalogue uses the permutation alone.
Specify the catalogue topology with `let := sInfinityTop` in proofs that import both.

This port was made by Codex (OpenAI's AI model) under the direction of Deklan Webster.
