/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.TightModel.LabelGraph

/-!
# Size bounds inside an intermediate model

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


/-- A cardinal bound together with membership in the ground set universe. -/
structure Sized (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (X : ZFSet.{u}) : Prop where
  /-- Internal set. -/
  mem : X ∈ V
  /-- Cardinal bound. -/
  inj : HasInjectionIn V X (alephNatIn V n)

/-- The relevant power set bound at a stage. -/
abbrev PowBound (V : Set ZFSet.{u}) [TransitiveModel V] :=
  HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)

namespace Sized

variable {n : ℕ} {a b : ZFSet.{u}}

/-- Bound by the indicated initial ordinal itself. -/
theorem initial (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    Sized V n (alephNatIn V n) :=
  ⟨alephNatIn_mem n, hasInjectionIn_refl (alephNatIn_mem n)⟩

/-- An embedding into a bounded set. -/
theorem of_inj (h : Sized V n X) (hy : Y ∈ V) (hi : HasInjectionIn V Y X) : Sized V n Y :=
  ⟨hy, hasInjectionIn_trans hy h.mem (alephNatIn_mem _) hi h.inj⟩

/-- Subsets inherit the size bound. -/
theorem sub (h : Sized V n X) (hy : Y ∈ V) (hs : Y ⊆ X) : Sized V n Y :=
  h.of_inj hy (hasInjectionIn_of_subset hy hs)

/-- The first uncountable bound implies the second. -/
theorem up (h : Sized V 1 X) : Sized V 2 X :=
  (initial V 2).of_inj h.mem (hasInjectionIn_trans h.mem aleph1In_mem aleph2In_mem
    h.inj (hasInjectionIn_of_subset aleph1In_mem (isOrdinal_aleph2In.subset_of_mem
      aleph1In_mem_aleph2In)))

/-- A singleton tag, of arbitrary rank. -/
theorem tag (n : ℕ) (ha : a ∈ V) : Sized V n {a} :=
  (initial V n).of_inj (singleton_mem ha)
    (hasInjectionIn_trans (singleton_mem ha) (insert_mem ha (alephNatIn_mem n))
      (alephNatIn_mem n) (hasInjectionIn_of_subset (singleton_mem ha)
        (fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp h))))
      (hasInjectionIn_insert_card (alephNatIn_mem n) (omega_subset_alephNatIn n) ha))

/-- Product of two bounded sets. -/
theorem prod (h : Sized V n X) (k : Sized V n Y) : Sized V n (ZFSet.prod X Y) :=
  ⟨prod_mem h.mem k.mem, hasInjectionIn_prod_of_bounds (alephNatIn_mem n)
    (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n) h.mem k.mem h.inj k.inj⟩

/-- The same bound works for all finite subsets. -/
theorem fin (h : Sized V n X) : Sized V n (b3FinSubsetsIn V X) :=
  ⟨b3FinSubsetsIn_mem h.mem, hasInjectionIn_nsvFinSubsetsIn h.mem (alephNatIn_mem n)
    (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n) h.inj⟩

/-- Bound via an internal relation with disjoint nonempty fibres. -/
theorem code (h : Sized V n X) (hy : Y ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R) (he : ∀ y ∈ Y, ∃ x ∈ X, R y x)
    (hu : ∀ a ∈ Y, ∀ b ∈ Y, ∀ x ∈ X, R a x → R b x → a = b) : Sized V n Y := by
  obtain ⟨f, hf, hfn, hv⟩ := exists_selector_of_definable hy h.mem hd he
  refine h.of_inj hy ⟨f, hf, hfn, fun a ha b hb x hx ha' hb' ↦ hu a ha b hb x hx ?_ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hfn) ha' ▸ hv a ha
  exact apply_eq_of_mem (isFunction_of_isFunc hfn) hb' ▸ hv b hb

/-- Union of two bounded sets. -/
theorem union (h : Sized V n X) (k : Sized V n Y) : Sized V n (X ∪ Y) := by
  obtain ⟨f, hf, hf', hfi⟩ := h.inj
  obtain ⟨g, hg, hg', hgi⟩ := k.inj
  let A := alephNatIn V n
  have ha := alephNatIn_mem (M := V) n
  have hx := h.mem
  have hy := k.mem
  have h₀ : zfNat 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h₁ : zfNat 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let R (z p : ZFSet.{u}) := ∃ i ∈ A, (p = ZFSet.pair (zfNat 0) i ∧ z ∈ X ∧
    ZFSet.pair z i ∈ f) ∨ (p = ZFSet.pair (zfNat 1) i ∧ z ∈ Y ∧ ZFSet.pair z i ∈ g)
  refine ((initial V n).prod (initial V n)).code (union_mem hx hy) (R := R)
    (by unfold R A; zfdef) ?_ ?_
  · intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn n (zfNat_mem_omega 0),
        apply_mem_codomain hf' hz⟩, _, apply_mem_codomain hf' hz, .inl ⟨rfl, hz,
        pair_apply_mem (isFunction_of_isFunc hf') ((dom_eq_of_isFunc hf').symm ▸ hz)⟩⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn n (zfNat_mem_omega 1),
      apply_mem_codomain hg' hz⟩, _, apply_mem_codomain hg' hz, .inr ⟨rfl, hz,
      pair_apply_mem (isFunction_of_isFunc hg') ((dom_eq_of_isFunc hg').symm ▸ hz)⟩⟩
  rintro a _ b _ p _ ⟨i, hi, h | h⟩ ⟨j, hj, h' | h'⟩
  all_goals
    obtain ⟨he, ha', hfa⟩ := h
    obtain ⟨he', hb', hfb⟩ := h'
    obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
  · exact hfi _ ha' _ hb' _ hi hfa hfb
  · exact (Nat.zero_ne_one (zfNat_injective he)).elim
  · exact (Nat.zero_ne_one (zfNat_injective he.symm)).elim
  exact hgi _ ha' _ hb' _ hi hfa hfb

end Sized

end TopologyByExample.Forcing.TightIteration
