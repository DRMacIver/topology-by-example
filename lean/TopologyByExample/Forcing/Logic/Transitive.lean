/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.Logic.ChoicePresentations

/-!
# From the first-order axioms back to the transitive-model interface

Collection follows from functional Replacement in ZF. We instantiate
Separation and the derived Collection at the free-variable bound of
the formula, so this works for arbitrary assignments with parameters.
Transitivity is an external hypothesis. The construction does not
assert that an arbitrary membership structure is well-founded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}}

/-- Instantiate a block of universal quantifiers with the front of an assignment. -/
theorem realize_allN_apply {n : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) (h : Realize M (allN n φ) (fun i ↦ ρ (i + n))) :
    Realize M φ ρ := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [allN, realize_all] at h
    have h' := h (ρ n) (hρ n)
    rw [show envCons (ρ n) (fun i ↦ ρ (i + (n + 1))) = fun i ↦ ρ (i + n) from by
      funext i
      cases i <;> simp [Nat.succ_add, Nat.add_assoc]] at h'
    exact ih h'

/-- Instantiate a universally closed sentence in an external assignment. -/
theorem satisfies_allN_apply {n : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) (hs : (allN n φ).IsSentence) (h : Satisfies M (allN n φ)) :
    Realize M φ ρ :=
  realize_allN_apply hρ ((realize_of_isSentence hs _).mpr h)

/-- The library's first-order presentation of ZF is sufficient for every
operation supplied by `TransitiveZF`. -/
theorem TransitiveZF.of_satisfies (ht : IsTransitiveClass M)
    (h : ∀ φ, zfTheory φ → Satisfies M φ) : TransitiveZF M where
  trans := ht
  nonempty := by
    have hi := h zfcInfinity (.inl ⟨.omegaInfinity, trivial, rfl⟩)
    obtain ⟨w, hw, _⟩ := hi
    exact ⟨w, hw⟩
  upair_mem := by
    intro x y hx hy
    have hu := h zfcPairing (.inl ⟨.pairing, trivial, rfl⟩)
    unfold Satisfies zfcPairing at hu
    simp only [realize_all, realize_ex] at hu
    obtain ⟨w, hw, he⟩ := hu x hx y hy
    have e : w = {x, y} := (realize_isUPair ht hw).mp he
    exact e ▸ hw
  sUnion_mem := by
    intro x hx
    have hu := h zfcUnion (.inl ⟨.union, trivial, rfl⟩)
    unfold Satisfies zfcUnion at hu
    rw [realize_all] at hu
    obtain ⟨w, hw, he⟩ := hu x hx
    rw [realize_and, realize_ball_of_transitive ht (by simpa using hx),
      realize_ball_of_transitive ht hw] at he
    suffices w = ZFSet.sUnion x from this ▸ hw
    ext z
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hz
      have hy := he.2 z hz
      rw [realize_bex_of_transitive ht (by simpa using hx)] at hy
      exact hy
    · rintro ⟨y, hy, hz⟩
      have hy' := he.1 y hy
      rw [realize_ball_of_transitive ht (ht hx hy)] at hy'
      exact hy' z hz
  omega_mem := by
    have hi := h zfcInfinity (.inl ⟨.omegaInfinity, trivial, rfl⟩)
    unfold Satisfies zfcInfinity at hi
    rw [realize_ex] at hi
    obtain ⟨w, hw, he⟩ := hi
    have e : w = ZFSet.omega := (realize_isOmega_iff ht hw).mp he
    exact e ▸ hw
  powerset := by
    intro x hx
    have hp := h zfcPowerset (.inl ⟨.powerset, trivial, rfl⟩)
    unfold Satisfies zfcPowerset at hp
    simp only [realize_all, realize_ex] at hp
    obtain ⟨p, hp, he⟩ := hp x hx
    refine ⟨p, hp, fun y ↦ ?_⟩
    have hiff (hy : y ∈ M) : y ∈ p ↔ y ⊆ x := by
      have hy' := he y hy
      rw [realize_iff, realize_mem, realize_subset ht hy] at hy'
      exact hy'
    exact ⟨fun hy ↦ ⟨ht hp hy, (hiff (ht hp hy)).mp hy⟩,
      fun ⟨hy, hs⟩ ↦ (hiff hy).mpr hs⟩
  separation := by
    intro φ ρ hρ a ha
    let n := φ.freeBound
    have hb : φ.freeBound ≤ n + 1 := Nat.le_succ _
    have he := h (zfcSeparation φ n) (.inl ⟨.separation, trivial, φ, n, hb, rfl⟩)
    have hs := satisfies_allN_apply hρ (isSentence_zfcSeparation hb) he
    simp only [realize_all, realize_ex] at hs
    obtain ⟨b, hm, he⟩ := hs a ha
    refine ⟨b, hm, fun x ↦ ?_⟩
    have hiff (hx : x ∈ M) : x ∈ b ↔ x ∈ a ∧ Realize M φ (envCons x ρ) := by
      have h' := he x hx
      rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at h'
      exact h'.trans (and_congr Iff.rfl (realize_congr fun i _ ↦ by cases i <;> rfl))
    exact ⟨fun hx ↦ (hiff (ht hm hx)).mp hx, fun hx ↦ (hiff (ht ha hx.1)).mpr hx⟩
  collection := by
    intro φ ρ hρ a ha hex
    let n := φ.freeBound
    have hb : φ.freeBound ≤ n + 2 := Nat.le_add_right _ _
    have d := AxiomSystem.zf_equivalence.2 (zfcCollection φ n)
      (.inl ⟨.collection, trivial, φ, n, hb, rfl⟩)
    have hs := realize_allN_apply (n := n) hρ <|
      d.sound (fun ψ hψ σ _ ↦ (realize_of_isSentence (isSentence_zfTheory ψ hψ) σ).mpr (h ψ hψ))
        (fun i ↦ ρ (i + n)) (fun _ ↦ hρ _)
    rw [realize_all] at hs
    have h' := hs a ha
    rw [realize_imp, realize_ball_of_transitive ht ha, realize_ex] at h'
    obtain ⟨b, hm, hh⟩ := h' fun x hx ↦ by
      obtain ⟨y, hy, hr⟩ := hex x hx
      refine ⟨y, hy, ?_⟩
      rw [realize_reindex]
      exact (realize_congr fun i _ ↦ by rcases i with _ | _ | i <;> rfl).mpr hr
    rw [realize_ball_of_transitive ht (by simpa using ha)] at hh
    refine ⟨b, hm, fun x hx ↦ ?_⟩
    have hw := hh x hx
    rw [realize_bex_of_transitive ht (by simpa using hm)] at hw
    obtain ⟨y, hy, hr⟩ := hw
    rw [realize_reindex] at hr
    exact ⟨y, hy, (realize_congr fun i _ ↦ by rcases i with _ | _ | i <;> rfl).mp hr⟩

/-- No additional closure assumptions are hidden in the transitive-model class. -/
theorem transitiveZF_iff_models (ht : IsTransitiveClass M) (hne : M.Nonempty) :
    TransitiveZF M ↔ (MembershipModel.ofClass M hne).Models AxiomSystem.zf.theory :=
  ⟨fun _ ↦ TransitiveZF.models M, fun h ↦ TransitiveZF.of_satisfies ht fun φ hφ ↦
    (MembershipModel.holds_ofClass hne (isSentence_zfTheory φ hφ)).mp (h φ hφ)⟩

/-- A transitive model of ZF models ZFC precisely when it satisfies Choice. -/
theorem TransitiveZF.models_zfc_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Models AxiomSystem.zfc.theory ↔
      ChoiceIn M := by
  rw [MembershipModel.models_zfc_ordinal, and_iff_right (TransitiveZF.models M),
    MembershipModel.holds_ofClass (φ := zfcChoice) _ rfl,
    satisfies_zfcChoice_iff TransitiveZF.trans]

/-- A transitive model with explicit failure of Choice. -/
theorem TransitiveZF.models_zfNotChoice_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Models AxiomSystem.zfNotChoice.theory ↔
      ¬ ChoiceIn M := by
  rw [MembershipModel.models_zfNotChoice_ordinal, and_iff_right (TransitiveZF.models M),
    MembershipModel.holds_ofClass (φ := zfcChoice) _ rfl,
    satisfies_zfcChoice_iff TransitiveZF.trans]

/-- The ZFC shorthand has exactly one extra requirement. -/
theorem transitiveModel_iff_models (ht : IsTransitiveClass M) (hne : M.Nonempty) :
    TransitiveModel M ↔ (MembershipModel.ofClass M hne).Models AxiomSystem.zfc.theory := by
  rw [MembershipModel.models_zfc_ordinal, ← transitiveZF_iff_models ht hne,
    MembershipModel.holds_ofClass (φ := zfcChoice) _ rfl, satisfies_zfcChoice_iff ht]
  exact ⟨fun h ↦ ⟨h.toTransitiveZF, h.holds⟩, fun ⟨h, hc⟩ ↦
    { toTransitiveZF := h, holds := hc }⟩

/-- A hypothesis on a class of sets determined by a first-order axiom system. -/
def AxiomSystem.TrueIn (T : AxiomSystem) (M : Set ZFSet.{u}) : Prop :=
  ∀ φ, T.theory φ → Satisfies M φ

theorem AxiomSystem.trueIn_iff (T : AxiomSystem) (hne : M.Nonempty) :
    T.TrueIn M ↔ (MembershipModel.ofClass M hne).Models T.theory :=
  ⟨fun h φ hφ ↦ (MembershipModel.holds_ofClass hne (T.isSentence hφ)).mpr (h φ hφ),
   fun h φ hφ ↦ (MembershipModel.holds_ofClass hne (T.isSentence hφ)).mp (h φ hφ)⟩

end TopologyByExample.Forcing
