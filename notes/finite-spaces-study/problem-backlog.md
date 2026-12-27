# Problem backlog from the finite-space automation

Interesting questions met while reducing, sampling and resolving witnesses for the 32-property
finite T0 study. These are candidates for the open-problems catalogue, not catalogue entries:
before admission each needs a literature check and an honest `literature_search` sentence, and
none is claimed to be new. Status: **open** (not settled here), **settled here** (with how), or
**known** (answered in the literature; kept for the record).

Every worker and agent round on this programme appends here: the question, where it came from
(row, sample digest, file), what was tried, and its status.

## Entries

1. **Smaller finite models of Higman's complex.** The witnesses XB, XC and their relatives use
   K, a 97-point finite model of Higman's presentation complex (acyclic, π₁ Higman's group).
   What is the least number of points of a finite T0 space weakly equivalent to it, or of any
   finite space that is acyclic with π₁ infinite and torsion-free (aspherical or not)? Status:
   open. Source: witness reduction, `notes/finite-spaces-study/witness-reduction.md`.

2. **Least size per row.** For each realisable row, the least number of points of a witness.
   Random sampling cut several aspherical / fixed-point rows by factors of 2–4 (e.g. 227 → 60,
   131 → 35), which suggests the current values are far from optimal in that region. Natural
   single questions: the least finite space that is aspherical with nonabelian π₁ and has the
   fixed-point property; the least finite space with the fixed-point property and the homology
   of S³ (XB has 792 points). Status: open (upper bounds in `work/finite-poset-study/`).
   Source: `notes/finite-spaces-study/random-sampling.md`.

3. **⟨a, b | a·u·a⁻¹ = u², u = bab⁻¹⟩.** Met as a pending candidate (sample 5e1dffa9): no
   nonabelian image in S_n (n ≤ 10, partly random) or PSL(2, p) (p ≤ 13); abelian iff a = 1. It
   resembles the Baumslag–Gersten group, whose finite quotients are all cyclic (not checked
   against the source). The two-generator one-relator rule R13 in
   `tools/finite_t0_rules_groups.py` should decide abelianness. Status: settled here. Lean proves the
   group nonabelian and torsion-free. Source: `work/finite-poset-study/PEND-finite-results.json`.

4. **Small cancellation through finite models.** A presentation satisfying C(6) or C(4)–T(4)
   rarely still satisfies it after the round trip finite model → edge-path presentation → Tietze
   simplification. Is there a simplification procedure that provably preserves small
   cancellation (or recovers a small-cancellation presentation when one exists)? Status: open
   (tooling question; may be known in the literature on presentation recognition).

5. **Least finite space with the fixed-point property weakly equivalent to S¹.** 11 points
   found and proved to have the property in Lean; minimality computed only. Barmak's related
   question is answered in arXiv:1307.1722. Status: known / computed.
   Source: `notes/finite-spaces-study/fpp-models.md`.

6. **Six small two-relator presentations: aspherical or not, torsion-free or not.**
   ⟨a,b | BAbaabA, aBabAAb⟩ (sample 4aba8e28); ⟨a,b,c | abACBc, CCCabaB⟩ (0a9d5d5e);
   ⟨a,b,c | CBACAB, CaCA⟩ (2f2da69a); ⟨a,b,c | bCBCb, ACBACb⟩ (39e5de8d);
   ⟨a,b,c | ccACCbAb, AbbA⟩ (082b4bbc); ⟨a,b,c | CaabbaaCB, bbcabbbac⟩ (917c0b5b). (Capitals are
   inverses.) All infinite and nonabelian. Tried: Tietze, small cancellation (whole and per
   block), an HNN rule, Nielsen search, Todd–Coxeter, permutation representations, Knuth–Bendix
   torsion search. Status: settled here, in Lean. All six groups are
   torsion-free. `4aba8e28` is ℤ² ⋊ ℤ and its 65-point space is not aspherical. The 52-point
   space of `2f2da69a` is aspherical. For the other four, `Theorems/PresentationPeaks/Examples.lean`
   proves that a path-connected finite T₀ space of height at most two with the group is aspherical
   exactly when its Euler characteristic is zero. For `917c0b5b` this is checked on the exact
   84-point poset (`Theorems/PresentationModel/Case917c0b5b.lean`).
   Source: `work/finite-poset-study/PEND-aspherical-results.json`.

7. **Least finite space that is connected, not aspherical, with nonabelian torsion-free π₁.**
   Current bests 23–26 points. Natural candidates: P ∨ S² for a one-relator complex P, or a
   presentation complex with a relator in the normal closure of the others. Status: open
   (minimality).

8. **Certifying non-asphericity when π₁ is torsion-free.** The automation has only "a relator was
   dropped" and "free π₁ with higher homology". A general check would exhibit a nonzero identity
   among relations (kernel of the Fox-derivative matrix over ℤG), computing in ℤG with a confluent
   rewriting system. Status: open as tooling; the theory is standard.

9. **Identify small deficiency-0 two-generator groups with torsion.** E.g. ⟨a,b | bbABabA, abAABa⟩
   has (aB²)⁵ = 1 with aB² ≠ 1; relatives from the 57–69-point samples (8bd3e718, 784bab43) have
   elements of order 2, 3, 5. Torsion settled here (Knuth–Bendix plus a permutation
   representation); the displayed group is
   the semidirect product of the cyclic group of order five by ℤ acting by cubing
   (`Theorems/PresentationPairs/Cyclic.lean`). The relatives 8bd3e718 and 784bab43 are not
   identified. Status: settled here for the displayed group.

10. **Is 29 points minimal for an aspherical model of (S¹ ∨ S¹) × S¹ with no fixed-point
    property?** (row 00000011000001000000100100100101; two independent 29-point witnesses).
    Status: open (minimality).

This note was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
