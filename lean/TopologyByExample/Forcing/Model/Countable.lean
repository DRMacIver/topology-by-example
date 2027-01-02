/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Logic.Transitive
public import TopologyByExample.Forcing.Model.Mostowski
public import TopologyByExample.Forcing.Model.Naturals
import Mathlib.ModelTheory.Skolem

/-!
# Countable transitive models of ZF and its extensions

Let `S` be a nonempty subset of a transitive model `N` of ZF such that every formula has the same
meaning in `S` and in `N` for assignments with values in `S`. Then the Mostowski collapse of `S` is
a transitive model of ZF. With the downward Löwenheim–Skolem theorem it follows that for every
transitive model `N`, in particular for the class of all sets, there is a countable transitive model
which satisfies the same sentences as `N`. Hence a sentence which holds in all countable transitive
models of ZFC holds in the universe.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver. The transfer via the first-order axioms was written
by Codex (OpenAI's AI model) working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Collapse

variable {S N : Set ZFSet.{u}} [TransitiveZF N]

/-- If all formulas have the same meaning in `S` as in the transitive model `N ⊇ S`, then `S` is
extensional. -/
theorem isExtensionalIn_of_realize_iff (hSN : S ⊆ N)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ)) : IsExtensionalIn S := by
  intro x hx y hy hxy
  let ρ : ℕ → ZFSet.{u} := envCons x fun _ => y
  have h := (hS ((ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)) ρ
    (by rintro (_ | i) <;> assumption)).mpr
  simp only [realize_imp, realize_all, realize_iff, realize_mem, realize_eq, envCons_zero,
    envCons_succ, ρ] at h
  have hN : IsTransitiveClass N := TransitiveModel.trans
  exact h (fun h => ZFSet.ext fun z => ⟨fun hz => (h z (hN (hSN hx) hz)).mp hz,
    fun hz => (h z (hN (hSN hy) hz)).mpr hz⟩) hxy

/-- Sentence equivalence of a nonempty elementary substructure after collapse. -/
theorem satisfies_mostowskiCollapse (hSN : S ⊆ N) (hne : S.Nonempty)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ))
    (φ : ZFFormula) (hφ : φ.IsSentence) :
    Satisfies (mostowskiCollapse S '' S) φ ↔ Satisfies N φ := by
  obtain ⟨x, hx⟩ := hne
  rw [← realize_of_isSentence hφ (mostowskiCollapse S ∘ fun _ => x),
    ← realize_of_isSentence hφ fun _ => x]
  exact (realize_mostowskiCollapse_image (isExtensionalIn_of_realize_iff hSN hS)
    φ _ fun _ ↦ hx).trans (hS φ _ fun _ ↦ hx)

/-- Transfer every axiom, including each instance of each schema, by the same argument. -/
theorem transitiveZF_mostowskiCollapse (hSN : S ⊆ N) (hne : S.Nonempty)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ)) :
    TransitiveZF (mostowskiCollapse S '' S) :=
  TransitiveZF.of_satisfies (isTransitiveClass_mostowskiCollapse_image S) fun φ hφ ↦
    (satisfies_mostowskiCollapse hSN hne hS φ (isSentence_zfTheory φ hφ)).mpr
      (satisfies_zfTheory φ hφ)

end Collapse

/-- The collapse of an elementary substructure also preserves Choice if present. -/
theorem transitiveModel_mostowskiCollapse {S N : Set ZFSet.{u}} [TransitiveModel N]
    (hSN : S ⊆ N) (hne : S.Nonempty)
    (hS : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ S) →
      (Realize S φ ρ ↔ Realize N φ ρ)) :
    TransitiveModel (mostowskiCollapse S '' S) where
  toTransitiveZF := transitiveZF_mostowskiCollapse hSN hne hS
  holds :=
    (satisfies_zfcChoice_iff (isTransitiveClass_mostowskiCollapse_image S)).mp
      ((satisfies_mostowskiCollapse hSN hne hS zfcChoice rfl).mpr
        ((satisfies_zfcChoice_iff TransitiveZF.trans).mpr TransitiveModel.choice))

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) :=
  isExtensionalIn_of_realize_iff (Set.subset_univ _) (realize_elementarySubstructure_iff S)

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive model of
ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
  transitiveModel_mostowskiCollapse (Set.subset_univ _)
    ⟨_, (Classical.arbitrary S).property⟩ (realize_elementarySubstructure_iff S)

/-- A ZF model has a countable transitive model with the same sentences.
This also transfers failures of axioms, not just positive assumptions. -/
theorem exists_countableZF_equiv (N : Set ZFSet.{u}) [TransitiveZF N] :
    ∃ M : CTMOf.{u} NoExtra, ∀ φ : ZFFormula, φ.IsSentence →
      (Satisfies M.carrier φ ↔ Satisfies N φ) := by
  let : setLang.Structure N :=
    ⟨fun f => Empty.elim f, fun {n} r xs => match n, r with | 2, () => (xs 0).val ∈ (xs 1).val⟩
  have : Infinite N := Infinite.of_injective
    (fun n : ℕ => (⟨zfNat n, TransitiveModel.trans TransitiveModel.omega_mem
      (zfNat_mem_omega n)⟩ : N)) fun _ _ h => zfNat_injective (congrArg Subtype.val h)
  obtain ⟨S, -, hcard⟩ := FirstOrder.Language.exists_elementarySubstructure_card_eq
    (L := setLang) (M := N) ∅ Cardinal.aleph0.{0} le_rfl (by simp)
    (by simpa using setLang_card_le_aleph0) (by simp)
  let e : S → ZFSet.{u} := fun x => x.val.val
  have hSN : Set.range e ⊆ N := by rintro _ ⟨x, rfl⟩; exact x.val.property
  have hS (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ Set.range e) :
      Realize (Set.range e) φ ρ ↔ Realize N φ ρ := by
    have h := realize_range_iff_of_elementaryEmbedding S.subtype (e' := Subtype.val)
      Subtype.val_injective (fun _ => Iff.rfl) φ ρ hρ
    rwa [Subtype.range_coe] at h
  have hc : (Set.range e).Countable := by
    have : Countable S := Cardinal.mk_le_aleph0_iff.mp (by simpa using hcard.le)
    exact Set.countable_range e
  obtain ⟨x⟩ : Nonempty S := inferInstance
  have hx : ∀ _ : ℕ, e x ∈ Set.range e := fun _ => ⟨x, rfl⟩
  have := transitiveZF_mostowskiCollapse hSN ⟨_, hx 0⟩ hS
  exact ⟨{ carrier := mostowskiCollapse (Set.range e) '' Set.range e
           model := TransitiveZF.noExtra _
           countable := hc.image _ },
    satisfies_mostowskiCollapse hSN ⟨_, hx 0⟩ hS⟩

/-- Countable reflection of an entire axiom system above ZF. -/
theorem exists_countable_model_of_satisfies (T : AxiomSystem) (N : Set ZFSet.{u})
    [TransitiveZF N] (hT : ∀ φ, T.theory φ → Satisfies N φ) :
    ∃ M : CTMOf.{u} T.TrueIn, ∀ φ : ZFFormula, φ.IsSentence →
      (Satisfies M.carrier φ ↔ Satisfies N φ) := by
  obtain ⟨M, he⟩ := exists_countableZF_equiv N
  exact ⟨M.withHypothesis (Γ := T.TrueIn)
    (fun φ hφ ↦ (he φ (T.isSentence hφ)).mpr (hT φ hφ)), he⟩

/-- Every transitive model of ZFC, in particular the class of all sets, satisfies the same sentences
as some countable transitive model. -/
theorem exists_ctm_equiv (N : Set ZFSet.{u}) [TransitiveModel N] :
    ∃ M : CTM.{u}, ∀ φ : ZFFormula, φ.IsSentence → (Satisfies M.carrier φ ↔ Satisfies N φ) := by
  obtain ⟨M, he⟩ := exists_countableZF_equiv N
  have hc : ChoiceIn M.carrier := (satisfies_zfcChoice_iff TransitiveZF.trans).mp
    ((he zfcChoice rfl).mpr ((satisfies_zfcChoice_iff TransitiveZF.trans).mpr
      TransitiveModel.choice))
  exact ⟨M.withHypothesis hc, he⟩

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := (exists_ctm_equiv Set.univ).nonempty

/-- A sentence satisfied by every countable transitive model of ZFC in `ZFSet.{u}` is satisfied by
the universe `Set.univ : Set ZFSet.{u}`. -/
theorem satisfies_univ_of_forall_ctm {φ : ZFFormula} (hφ : φ.IsSentence)
    (h : ∀ M : CTM.{u}, Satisfies M.carrier φ) : Satisfies (Set.univ : Set ZFSet.{u}) φ :=
  let ⟨M, hM⟩ := exists_ctm_equiv (Set.univ : Set ZFSet.{u})
  (hM φ hφ).mp (h M)

/-- If every countable transitive model satisfies `φ → ψ`, then `ψ` holds in the universe whenever
`φ` does. -/
theorem satisfies_univ_imp_of_forall_ctm {φ ψ : ZFFormula} (hφ : φ.IsSentence)
    (hψ : ψ.IsSentence) (h : ∀ M : CTM.{u}, Satisfies M.carrier φ → Satisfies M.carrier ψ)
    (hu : Satisfies (Set.univ : Set ZFSet.{u}) φ) : Satisfies (Set.univ : Set ZFSet.{u}) ψ :=
  let ⟨M, hM⟩ := exists_ctm_equiv (Set.univ : Set ZFSet.{u})
  (hM ψ hψ).mp (h M ((hM φ hφ).mpr hu))

end TopologyByExample.Forcing
