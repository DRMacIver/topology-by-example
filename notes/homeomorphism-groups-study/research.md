# Checking the Homeomorphism Groups frontier

The 0.17.0 tables give 3,044 candidates and 466 unconditional examples for
the same 23 signs over T₀ spaces. These are respectively an upper and a
lower bound. In particular the two unfilled rigid cases, 768 unfilled
countably infinite group cases and 1,132 unfilled uncountable abelian or
torsion cases are disjoint. The text's count of three countably infinite
examples needs checking against the 63 in the table.

## Research assignments

All proposed implications and witnesses below require proof. Use the signs
in the slice definition, the independently replayed candidate set and the selected
recipes. Keep informal proofs with the corresponding staged work and check
statements against the existing property definitions before formalising.

* Countable actions. Look for restrictions on countable groups with the
  compact-open group topology, especially in the presence of orbits or
  homogeneity. Own the countability and compact-open arguments.
* Local actions. Test the interaction of torsion with strong local
  homogeneity, including separation assumptions and clopen pieces.
  Own the local-support arguments.
* Rigid spaces. Identify both missing patterns and seek constructions or
  obstructions. Own the rigid examples.
* Integration. Replay witnesses, search for further constructions, study
  the other obstructions, check all implications and review the exposition
  separately. Record the first unsolved mathematical question precisely
  if the evidence does not suffice to settle it.

## Recount and recovery

At main `555552869` the projection with T₀ gives 3,044 candidates.
Omitting T₀ from the search had given 3,434. The study had always used
T₀, so its original count stands. Testing each word for extendibility
and excluding the whole list from the Boolean theory verified the projection.
The original witnesses realised 63 countably infinite groups.

Starting with the named spaces and previously selected expressions, we
closed under the point extensions, decorated suspensions, refinement and
duplication operations and tested sums with rigid and homogeneous spaces.
We replayed every selected recipe against the canonical implications and
transfer rules. A separate pass took the existence theorems in the catalogue
of homeomorphism profiles, retaining only proofs for one space that yield T₀
and all 23 literals. Equivalences were left out.

* 466 earlier constructions and 195 further constructions give 661 profiles.
* 215 additional proved catalogue profiles include two of these 195.
* This gives 874 different witnesses and 2,170 unchecked possibilities.
  The inventory Git blob is `81581f57def2e20081d76ef14874ab318802409b`.
  The countably infinite group stratum now has 262 witnesses in 831 candidates.

The regression tests for the study updater and sparse studies passed (62 tests).
The generated TeX compiled with the monograph build and its log checks.
A separate review checked the revised exposition and the use of TBE-OP-6171
and TBE-OP-6398 against the proofs.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
