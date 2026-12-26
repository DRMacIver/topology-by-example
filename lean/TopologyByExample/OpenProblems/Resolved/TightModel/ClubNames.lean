/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.StationaryModel
public import TopologyByExample.OpenProblems.Resolved.TightModel.OldClub

/-!
# Master conditions for names of unbounded sets

A name for a subset of ω₁ can be represented by a relation on
conditions and ordinals. Below a condition forcing unboundedness,
a master preserves unboundedness at the height of its submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K p q R i j C S δ : ZFSet.{u}}

namespace ClubNames

variable (Q : ForcingPoset V)

/-- A condition can meet the relation above any smaller ordinal,
even after strengthening. -/
def Hits (R δ p : ZFSet.{u}) : Prop :=
  ∀ i ∈ δ, ∀ t ∈ Q.P, Q.Le t p → ∃ w ∈ Q.P, Q.Le w t ∧
    ∃ j ∈ δ, i ∈ j ∧ ∃ s ∈ Q.P, Q.Le w s ∧ ZFSet.pair s j ∈ R

/-- The test for unboundedness is internal. -/
theorem hits_def (hr : R ∈ V) : Definable2 V (Hits Q R) := by
  have hp := Q.P_mem
  unfold Hits ForcingPoset.Le
  have hl := Q.le_mem
  zfdef

/-- Below some condition in the filter, all extensions have witnesses. -/
theorem hits_in_filter {G : Set ZFSet.{u}} (hg : IsGeneric Q G) (hr : R ∈ V)
    (h : ∀ i ∈ aleph1In V, ∃ j ∈ aleph1In V, i ∈ j ∧ ∃ s ∈ G, ZFSet.pair s j ∈ R) :
    ∃ p ∈ G, Hits Q R (aleph1In V) p := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  let No (p : ZFSet.{u}) := ∃ i ∈ aleph1In V, ¬ ∃ w ∈ Q.P, Q.Le w p ∧
    ∃ j ∈ aleph1In V, i ∈ j ∧ ∃ s ∈ Q.P, Q.Le w s ∧ ZFSet.pair s j ∈ R
  have hd : Definable1 V (fun p ↦ Hits Q R (aleph1In V) p ∨ No p) := by
    unfold No ForcingPoset.Le
    zfdef [hits_def Q hr]
  obtain ⟨p, hpg, h', -⟩ := hg.meets_definable_denseBelow hg.one_mem hd (by
    intro p hp _
    by_cases hy : Hits Q R (aleph1In V) p
    · exact ⟨_, hp, .refl hp, .inl hy⟩
    unfold Hits at hy
    simp only [not_forall] at hy
    obtain ⟨i, hi, t, ht, htp, hn⟩ := hy
    exact ⟨_, ht, htp, .inr ⟨_, hi, hn⟩⟩)
  refine ⟨p, hpg, h'.resolve_right ?_⟩
  rintro ⟨i, hi, hn⟩
  obtain ⟨j, hj, hij, s, hs, hsj⟩ := h i hi
  obtain ⟨w, hw, hwp, hws⟩ := hg.directed hpg hs
  exact hn ⟨w, hg.subset hw, hwp, j, hj, hij, s, hg.subset hs, hws, hsj⟩

/-- A master below a condition forcing unboundedness forces the
submodel height to be a limit point. -/
theorem master_hits (H : Model V θ K) (hP : Q.P ∈ K) (hl : Q.le ∈ K)
    (hr : R ∈ K) (hp : p ∈ K) (h : Hits Q R (aleph1In V) p)
    (hle : Q.Le q p) (hm : IsNGenericIn V Q K q) :
    Hits Q R (Model.height V K) q := by
  intro i hi t _ htq
  obtain ⟨hik, hi'⟩ := ZFSet.mem_inter.mp hi
  have ho := H.aleph1 hp
  have hn : ∃ x, x ∈ K := ⟨_, hp⟩
  let D (w : ZFSet.{u}) := Q.Incompat w p ∨ ∃ j ∈ aleph1In V, i ∈ j ∧
    ∃ s ∈ Q.P, Q.Le w s ∧ ZFSet.pair s j ∈ R
  have hd : BDef K (fun ρ ↦ D (ρ 0)) := by
    unfold D ForcingPoset.Incompat ForcingPoset.Compat ForcingPoset.Le
    bdef hn
  have hden : Q.IsDense (ZFSet.sep D Q.P) := by
    intro r hr
    by_cases hy : Q.Compat r p
    · obtain ⟨v, hv, hvr, hvp⟩ := hy
      obtain ⟨w, hw, hwv, hy⟩ := h i hi' v hv hvp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hy⟩, hwv.trans hvr⟩
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hy⟩, .refl hr⟩
  obtain ⟨w, hw, v, hv, hvt, hvw⟩ :=
    hm.2 _ (sep_mem_model H hP hd) ZFSet.sep_subset hden _ htq
  obtain ⟨hwd, hwk⟩ := ZFSet.mem_inter.mp hw
  have hy := (ZFSet.mem_sep.mp hwd).2.resolve_left fun hno ↦
    hno ⟨_, hv, hvw, (hvt.trans htq).trans hle⟩
  obtain ⟨j, hjk, hj, hij, s, hs, hws, hsj⟩ := pick_bounded H ho
    (R := fun j ↦ i ∈ j ∧ ∃ s ∈ Q.P, Q.Le w s ∧ ZFSet.pair s j ∈ R)
    (by unfold ForcingPoset.Le; bdef hn) hy
  exact ⟨_, hv, hvt, _, ZFSet.mem_inter.mpr ⟨hjk, hj⟩, hij, s, hs, hvw.trans hws, hsj⟩

end ClubNames

end TopologyByExample.Forcing.TreePromises
