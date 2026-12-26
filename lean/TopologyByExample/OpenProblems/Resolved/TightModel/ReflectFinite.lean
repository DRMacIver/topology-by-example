/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReflectBlock

/-!
# Reflection of all the projections of a finite list

Remove the largest remaining height, reflect the smaller set, and
restore one new passing row. There is no injectivity requirement on
the projected rows.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

namespace Setting

variable {S} {Q : ZFSet.{u} → Prop} (L₀ : S.Setting θ K α w t z Q)
  {height row : ZFSet.{u} → ZFSet.{u}} {q : Set ZFSet.{u}}

include L₀

/-- Reflection by induction on a strict bound on the heights. -/
theorem below (γ : ZFSet.{u}) (hf : q.Finite)
    (hh : ∀ i ∈ q, height i ∈ aleph1In V) (hg : ∀ i ∈ q, height i ∈ γ)
    (hr : ∀ i ∈ q, row i ∈ D.rows α)
    (he : ∀ i ∈ q, ∀ j ∈ q, height i = height j → row i = row j)
    (hb : ∀ i ∈ q, ∀ X ∈ D.blocks α,
      (∀ x ∈ X, ∃ j ∈ q, height j ∈ height i ∧ row j = x) → S.Back K α t X (row i)) :
    ∃ X ∈ D.blocks α, (∀ x, x ∈ X ↔ ∃ i ∈ q, row i = x) ∧ S.Sends K α w t Q X := by
  classical
  induction γ using ZFSet.inductionOn generalizing q with
  | h γ ih =>
    rcases q.eq_empty_or_nonempty with h | ⟨i, hi⟩
    · subst q
      refine ⟨_, D.empty_block (ZFSet.mem_inter.mp L₀.low).2, ?_, L₀.empty⟩
      simp
    obtain ⟨k, hk, hmax⟩ := hf.toFinset.exists_max_image (fun j ↦ (height j).rank)
      ⟨i, hf.mem_toFinset.mpr hi⟩
    have hk' := hf.mem_toFinset.mp hk
    let r := {j | j ∈ q ∧ height j ∈ height k}
    have hs : r ⊆ q := fun _ h ↦ h.1
    obtain ⟨X, hx, hp, h⟩ := ih _ (hg _ hk') (hf.subset hs)
      (fun _ h ↦ hh _ (hs h)) (fun _ h ↦ h.2) (fun _ h ↦ hr _ (hs h))
      (fun _ h₁ _ h₂ ↦ he _ (hs h₁) _ (hs h₂)) (by
        intro j hj Y hy hu
        refine hb _ (hs hj) _ hy fun x h ↦ ?_
        obtain ⟨l, hl, hle, heq⟩ := hu x h
        exact ⟨l, hs hl, hle, heq⟩)
    have ht := hb k hk' X hx (by
      intro x h
      obtain ⟨j, hj, heq⟩ := (hp x).mp h
      exact ⟨j, hj.1, hj.2, heq⟩)
    refine ⟨_, D.insert_block (ZFSet.mem_inter.mp L₀.low).2 hx (hr k hk'), ?_,
      L₀.add hx (hr k hk') h ht⟩
    intro x
    rw [ZFSet.mem_insert_iff, hp]
    constructor
    · rintro (rfl | ⟨j, hj, h⟩)
      · exact ⟨k, hk', rfl⟩
      exact ⟨j, hs hj, h⟩
    rintro ⟨j, hj, rfl⟩
    rcases (isOrdinal_aleph1In.mem (hh _ hj)).mem_trichotomous
        (isOrdinal_aleph1In.mem (hh _ hk')) with h' | h' | h'
    · exact .inr ⟨j, ⟨hj, h'⟩, rfl⟩
    · exact .inl (he _ hj _ hk' h')
    exact (not_lt.mpr (hmax j (hf.mem_toFinset.mpr hj)) (ZFSet.rank_lt_of_mem h')).elim

/-- A finite list of actual projections reflects into a finite set in the
submodel on an earlier source, all of whose rows pass the open test. -/
theorem reflect (hf : q.Finite) (hh : ∀ i ∈ q, height i ∈ aleph1In V)
    (hr : ∀ i ∈ q, row i ∈ D.rows α)
    (he : ∀ i ∈ q, ∀ j ∈ q, height i = height j → row i = row j)
    (hb : ∀ i ∈ q, ∀ X ∈ D.blocks α,
      (∀ x ∈ X, ∃ j ∈ q, height j ∈ height i ∧ row j = x) → S.Back K α t X (row i))
    (hk : R ∈ K) (hR : Record D α R)
    (hs : ∀ X ∈ D.blocks α, (∀ i ∈ q, row i ∈ X) → ZFSet.pair t X ∈ R) :
    ∃ Y ∈ D.blocks α, Y ∈ K ∧ (∀ x ∈ Y, Q x) ∧ S.EarlierAt K α w R Y := by
  obtain ⟨X, hx, hu, h⟩ := L₀.below (aleph1In V) hf hh hh hr he hb
  exact h _ hk hR (hs _ hx fun i hi ↦ (hu _).mpr ⟨i, hi, rfl⟩)

end Setting

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
