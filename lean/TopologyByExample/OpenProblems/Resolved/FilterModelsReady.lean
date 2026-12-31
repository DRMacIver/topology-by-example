/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsDecide
public import TopologyByExample.OpenProblems.Resolved.FilterModelsDiagonal
public import TopologyByExample.Forcing.FilterMiller.PPoint

/-!
# Decisions far from the stem along a P-point

Given a sequence of pairs of properties of pairs with promises, each pair being dense together, we
decide one after the other while the stem is kept, and take a diagonal lower bound. For
one of the two sides the numbers which are settled far from the stem form a set of the P-point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → ZFSet.{u} → Prop} {p q r : Pre}
  {𝒜 ℬ U : ZFSet.{u}} {o s t : Finset ℕ} {i : ℕ}

/-- The numbers whose property holds, with the promise `𝒜`, above all extensions of a node far
from it. -/
def Far (A : ℕ → Pre → ZFSet.{u} → Prop) (𝒜 : ZFSet.{u}) (q : Pre) (s : Finset ℕ) : Set ℕ :=
  {i | ∃ k, ∀ t ∈ q.S, Ext s t → t ≠ s → (∀ a ∈ t, a ∉ s → k ≤ a) → A i (above t q) 𝒜}

/-- The set of settled numbers is definable. -/
theorem Forced.far (hA : Forced V A) {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Pre}
    {f : (ℕ → ZFSet.{u}) → Finset ℕ} (ha : DefTerm V a) (hP : PTerm V P) (hf : Term V f) :
    STerm V fun ρ ↦ Far A (a ρ) (P ρ) (f ρ) := by
  unfold Far
  pdef [app_nat_pre hA.defn, hP, hf, ha]

/-- The set of settled numbers belongs to the model. -/
theorem Forced.far_real (hA : Forced V A) (hq : Good V q 𝒜) (s : Finset ℕ) :
    Real V (Far A 𝒜 q s) :=
  STerm.real (hA.far (.const hq.rows.mem) (.const hq.real) (.const s))

/-- Membership of a definable set in a set of the model is definable. -/
theorem definable_st_mem {X : (ℕ → ZFSet.{u}) → Set ℕ} (hX : STerm V X) (hU : U ∈ V) :
    DefinablePred V fun ρ ↦ st (X ρ) ∈ U := by
  have h1 : DefinablePred V fun ρ ↦ ∃ Y, Real V Y ∧ (Y ⊆ X ρ ∧ X ρ ⊆ Y) ∧ st Y ∈ U := by
    have h2 : DefinablePred V fun ρ ↦ st (rd ℕ (ρ 0)) ∈ U := by
      have h3 : DefinablePred V fun ρ ↦ ∃ x ∈ U, ∀ z ∈ V, z ∈ x ↔
          z ∈ ZFSet.omega.{u} ∧ de ℕ z ∈ rd ℕ (ρ 0) := by
        have h4 : DefinablePred V fun ρ ↦ de ℕ (ρ 0) ∈ rd ℕ (ρ 2) := by rdef
        zfdef [h4]
      refine h3.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, h, fun z _ ↦ by rw [st, ZFSet.mem_sep]⟩⟩
      rintro ⟨x, hx, h⟩
      convert hx using 1
      ext z
      rw [st, ZFSet.mem_sep]
      exact ⟨fun hz ↦ (h z (trans omega_mem hz.1)).mpr hz, fun hz ↦
        (h z (trans (trans hU hx) hz)).mp hz⟩
    rdef [h2, hX]
  exact h1.of_iff fun ρ hρ ↦ ⟨fun ⟨Y, _, h, hY⟩ ↦ h.1.antisymm h.2 ▸ hY,
    fun h ↦ ⟨_, hX.real_of hρ, ⟨subset_rfl, subset_rfl⟩, h⟩⟩

/-- The numbers with a property far from the stem are in the ultrafilter. -/
def Ready (U : ZFSet.{u}) (A : ℕ → Pre → ZFSet.{u} → Prop) (p : Pre) (𝒜 : ZFSet.{u}) : Prop :=
  ∃ o, Cond p o ∧ st (Far A 𝒜 p o) ∈ U

/-- Being ready is definable. -/
theorem Forced.ready (hA : Forced V A) (hU : U ∈ V) :
    DefinablePred V fun ρ ↦ Ready U A (dp (ρ 0)) (ρ 1) := by
  have h := definable_st_mem (hA.far (.var 2) (.dp (.var 1)) (.ofDef (.var 0))) hU
  unfold Ready
  pdef [h]

/-- Extensions with the same stem of a ready pair are ready. -/
theorem Ready.mono (h : Ready U A p 𝒜) (hA : Forced V A) (hu : IsPPointIn V U) (hpo : Cond p o)
    (hq : Good V q ℬ) (hqo : Cond q o) (hqp : Below' q p) (hs : 𝒜 ⊆ ℬ) : Ready U A q ℬ := by
  obtain ⟨o', ho', h⟩ := h
  obtain rfl := hpo.stem_unique ho'
  exact ⟨o, hqo, st_mono hu h (hA.far_real hq o) fun i ⟨k, hk⟩ ↦
    ⟨k, fun t ht h1 h2 h3 ↦ hA.mono (hk t (hqp.sub ht) h1 h2 h3) (hq.above t) (above_mono hqp t)
      hs⟩⟩

/-- If the part of a condition above a node is ready, then the numbers settled far from the node
are in the ultrafilter. -/
theorem Ready.far (h : Ready U A (above s q) 𝒜) (hA : Forced V A) (hu : IsPPointIn V U)
    (hq : Good V q 𝒜) (hqo : Cond q o) (hs : s ∈ q.S) : st (Far A 𝒜 q s) ∈ U := by
  obtain ⟨o', ho', h⟩ := h
  obtain rfl := (hqo.above hs).stem_unique ho'
  refine st_mono hu h (hA.far_real hq s) fun i ⟨k, hk⟩ ↦ ⟨k, fun t ht h1 h2 h3 ↦ ?_⟩
  refine hA.mono (hk t ⟨ht, h1⟩ h1 h2 h3) (hq.above t)
    ⟨.of_subset fun z hz ↦ ?_, fun x hx ↦ ?_⟩ fun _ h ↦ h
  · exact ⟨⟨hz.1, hz.2.anti h1.1⟩, hz.2⟩
  · exact ⟨⟨hx.1, h1.trans hx.2⟩, hx.2⟩

/-- Every pair with a promise has an extension with the same stem which is ready for one of two
properties which are together dense. -/
theorem exists_ready (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hu : IsPPointIn V U) (hp : Good V p 𝒜) (hpo : Cond p o) :
    ∃ q ℬ, Good V q ℬ ∧ Cond q o ∧ Below' q p ∧ 𝒜 ⊆ ℬ ∧ (Ready U A q ℬ ∨ Ready U B q ℬ) := by
  have h𝒳 : DefinablePred V fun ρ ↦ Good V (dp (ρ 0)) (ρ 1) ∧ Cond (dp (ρ 0)) o :=
    definable_good.and (by pdef)
  have hR : DefinablePred V fun ρ ↦ Below' (dp (ρ 3)) (dp (ρ 1)) ∧ ρ 2 ⊆ ρ 4 ∧
      (A (de ℕ (ρ 0)) (dp (ρ 3)) (ρ 4) ∨ B (de ℕ (ρ 0)) (dp (ρ 3)) (ρ 4)) := by
    gdef [app_nat_pre hA.defn, app_nat_pre hB.defn]
  obtain ⟨P, C, h0, hC0, hP, hstep, hPt, hCt⟩ := exists_states
    (𝒳 := fun p 𝒜 ↦ Good V p 𝒜 ∧ Cond p o) h𝒳 (fun _ _ h ↦ h.1)
    (R := fun i p 𝒜 q ℬ ↦ Below' q p ∧ 𝒜 ⊆ ℬ ∧ (A i q ℬ ∨ B i q ℬ)) hR ⟨hp, hpo⟩
    fun i p 𝒜 ⟨hp, hpo⟩ ↦ by
      obtain ⟨q, ℬ, h1, h2, h3, h4, h5⟩ := exists_pure hA hB hAB i hp hpo
      exact ⟨q, ℬ, ⟨h1, h2⟩, h3, h4, h5⟩
  obtain ⟨q, ℰ, hq, hqo, hqP, hs, hd⟩ := exists_diagonal hPt hCt (fun n ↦ (hP n).1)
    (fun n ↦ (hP n).2) (fun n ↦ (hstep n).1) fun n ↦ (hstep n).2.1
  have hX : Real V {i | A i (P (i + 1)) (C (i + 1))} :=
    STerm.real (app_nat_pre hA.defn (.ofDef (.var 0)) (hPt.at (.succ (.ofDef (.var 0))))
      (defTerm_at hCt (.succ (.ofDef (.var 0)))))
  have key {A : ℕ → Pre → ZFSet.{u} → Prop} (hA : Forced V A) {X : Set ℕ} (hX : st X ∈ U)
      (h : ∀ i ∈ X, A i (P (i + 1)) (C (i + 1))) : Ready U A q ℰ := by
    refine ⟨o, hqo, st_mono hu hX (hA.far_real hq o) fun i hi ↦ ?_⟩
    obtain ⟨k, hk⟩ := hd (i + 1)
    exact ⟨k, fun t ht _ h1 h2 ↦ hA.mono (h i hi) (hq.above t) (hk t ht h1 h2) (hs _)⟩
  refine ⟨q, ℰ, hq, hqo, h0 ▸ hqP, hC0 ▸ hs 0, ?_⟩
  rcases st_dichotomy hu hX with h | h
  · exact .inl (key hA h fun i hi ↦ hi)
  · exact .inr (key hB h fun i hi ↦ (hstep i).2.2.resolve_left hi)

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
