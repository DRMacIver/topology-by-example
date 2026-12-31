/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HighRank.Run

/-!
# Local and global separating characters

Close the support of a nonzero element under the countable dependencies
of its codes. After solving the equations on that closure, use triangular
recursion to extend the character to all generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open Wallace Wallace.TransfiniteExtension Wallace.FiniteCombinatorics

variable {I : Type} [LinearOrder I]

/-- Restriction of a prepared difference sequence to any set containing
all its coordinates preserves both injectivity and independence. -/
theorem prepared_restrict {D : Set I} {s : ℕ → I →₀ ℤ} {i : I}
    (hi : i ∈ D) (hs : ∀ n j, j ∈ (s n).support → j ∈ D)
    (hp : Prepared (fun n ↦ s n - Finsupp.single i 1)) :
    Prepared (fun n ↦ Finsupp.subtypeDomain (· ∈ D) (s n) -
      Finsupp.single (⟨i, hi⟩ : D) (1 : ℤ)) := by
  classical
  let f : (D →₀ ℤ) →+ (I →₀ ℤ) := Finsupp.embDomain.addMonoidHom (.subtype (· ∈ D))
  let t n := Finsupp.subtypeDomain (· ∈ D) (s n) - Finsupp.single (⟨i, hi⟩ : D) (1 : ℤ)
  have he n : f (t n) = s n - Finsupp.single i 1 := by
    unfold t
    rw [map_sub]
    change Finsupp.embDomain (.subtype (· ∈ D)) _ - Finsupp.embDomain (.subtype (· ∈ D)) _ = _
    rw [Finsupp.embDomain_single, ← Finsupp.extendDomain_eq_embDomain_subtype,
      Finsupp.extendDomain_subtypeDomain _ (hs n)]
    rfl
  refine ⟨fun m n h ↦ hp.1 ((he m).symm.trans ((congrArg f h).trans (he n))), fun l ↦ ?_⟩
  apply boundedIndependent_of_image f (Finsupp.embDomain_injective _)
  rw [Finset.image_image]
  exact (show f ∘ t = _ from funext he).symm ▸ hp.2 l

theorem closed_countable (E : Data.{0, 0} I) (x : I →₀ ℤ) :
    ∃ D : Set I, D.Countable ∧ (∀ i ∈ x.support, i ∈ D) ∧ ClosedUnderPreparedSupports E D := by
  let F (c : E.Code) := ⋃ n, ((E.prepared c n).support : Set I)
  have hF c : (F c).Countable := countable_iUnion fun n ↦
    (E.prepared c n).support.finite_toSet.countable
  let D := dependencyClosure E.codeIndex F (x.support : Set I)
  refine ⟨D, countable_dependencyClosure _ _ hF x.support.finite_toSet.countable,
    fun _ hi ↦ subset_dependencyClosure _ _ _ hi, fun c hc n i hi ↦ ?_⟩
  exact dependency_subset_closure_of_index_mem E.codeIndex F _ hc (mem_iUnion.mpr ⟨n, hi⟩)

/-- Extend the solution at a countable subsystem to an admissible
character separating any given nonzero vector. -/
theorem separate [WellFoundedLT I] (E : Data.{0, 0} I) (L : Limits E.Code blocks)
    (he : E.p = L.p)
    (hs : ∀ c, Prepared (fun n ↦ E.prepared c n - Finsupp.single (E.codeIndex c) 1))
    {x : I →₀ ℤ} (hx : x ≠ 0) :
    ∃ χ : (I →₀ ℤ) →+ UnitAddCircle, χ x ≠ 0 ∧
      ∀ c, Tendsto (χ ∘ E.prepared c) (E.p c) (𝓝 (χ (Finsupp.single (E.codeIndex c) 1))) := by
  classical
  obtain ⟨D, hD, hxD, hd⟩ := closed_countable E x
  have : Countable D := hD.to_subtype
  let y := Finsupp.subtypeDomain (· ∈ D) x
  have hy : y ≠ 0 := fun h ↦ hx ((Finsupp.subtypeDomain_eq_zero_iff hxD).mp h)
  let A := {c : E.Code | E.codeIndex c ∈ D}
  obtain ⟨W, hw, hdj⟩ := L.thin A (hD.preimage E.codeIndex.injective)
  let t (c : A) (n : ℕ) := Finsupp.subtypeDomain (· ∈ D) (E.prepared c.val n) -
    Finsupp.single (⟨E.codeIndex c.val, c.property⟩ : D) (1 : ℤ)
  have ht (c : A) : Prepared (t c) :=
    prepared_restrict (D := D) (i := E.codeIndex c.val) (s := E.prepared c.val)
      c.property (hd _ c.property) (hs c.val)
  obtain ⟨ψ, hψ, htψ⟩ := local_character hy t ht W hdj (fun c ↦ L.p c.val)
    (fun c ↦ L.free c.val) hw
  refine ⟨globalCharacter E D ψ, ?_, globalCharacter_admissible E D ψ hd ?_⟩
  · rw [globalCharacter_eq_local_restriction _ _ _ _ hxD]
    exact hψ
  intro c hc
  rw [he]
  let a : A := ⟨c, hc⟩
  have h := (htψ a).add_const (ψ (Finsupp.single (⟨E.codeIndex c, hc⟩ : D) (1 : ℤ)))
  simpa [a, t, Function.comp_def] using h

end TopologyByExample.OpenProblems.Resolved.HighRank
