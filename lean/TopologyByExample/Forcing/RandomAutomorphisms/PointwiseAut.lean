/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Rigid
public import TopologyByExample.Forcing.RandomAutomorphisms.Lifts

/-!
# Random sets at almost all points

A sequence of events gives a set of natural numbers for each point. Two sequences are close if and
only if their sets agree modulo finite sets at almost all points. Hence a map `Z` of sequences of
events satisfies the conditions of `NameAut` if, at almost all points `ω`, it describes a map `Φ ω`
which lifts an automorphism of the sets of natural numbers in some model and fixes the sets of the
smaller model `N`. With the theorem on rigidity, `Φ ω` then fixes the sets described by the
sequences of events, for almost all `ω`.

* `sec A ω`: the set at the point `ω`;
* `close_iff_ae`: closeness in terms of points;
* `Describes N Y Z Φ ω`: the map `Z` describes `Φ` at `ω`;
* `NameAut.of_describes`, `ae_fixes`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter Topology

variable {N : Set ZFSet.{u}} {Ω : Type v} [MeasurableSpace Ω] {μ : Measure Ω} {A B : ℕ → Set Ω}
  {Y : ℕ → Set Ω} {Z : (ℕ → Set Ω) → ℕ → Set Ω}

/-- The set of natural numbers which a sequence of events gives at a point. -/
def sec (A : ℕ → Set Ω) (ω : Ω) : Set ℕ := {k | ω ∈ A k}

/-- Two random sets are close if and only if they agree modulo finite sets almost surely. -/
theorem close_iff_ae [IsFiniteMeasure μ] (hA : ∀ k, MeasurableSet (A k))
    (hB : ∀ k, MeasurableSet (B k)) :
    Close μ A B ↔ ∀ᵐ ω ∂μ, sec A ω =ᶠ[atTop] sec B ω := by
  have h1 (m : ℕ) : MeasurableSet (tailDiffer m A B) := by
    have : tailDiffer m A B = ⋃ k, ⋃ _ : m ≤ k, {ω | ¬ (ω ∈ A k ↔ ω ∈ B k)} := by
      ext ω
      simp [tailDiffer]
    rw [this]
    exact .iUnion fun k ↦ .iUnion fun _ ↦ ((hA k).iff (hB k)).compl
  have h2 : ∀ ω, sec A ω =ᶠ[atTop] sec B ω ↔ ω ∉ ⋂ m, tailDiffer m A B := fun ω ↦ by
    rw [eventuallyEqSet_iff, eventually_atTop]
    simp only [Set.mem_iInter, not_forall, tailDiffer, Set.mem_ofPred_eq, not_exists, not_and,
      not_not]
    exact Iff.rfl
  have h3 := (ENNReal.tendsto_toReal (measure_ne_top μ _)).comp (tendsto_measure_iInter_atTop
    (μ := μ) (fun m ↦ (h1 m).nullMeasurableSet) (fun _ _ h ↦ tailDiffer_anti h A B)
    ⟨0, measure_ne_top _ _⟩)
  simp only [h2]
  rw [← measure_eq_zero_iff_ae_notMem]
  constructor
  · intro h
    refine ((measureReal_eq_zero_iff).mp (le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_)
      measureReal_nonneg))
    obtain ⟨m, hm⟩ := h ε hε
    rw [zero_add]
    exact (measureReal_mono (Set.iInter_subset _ m)).trans hm
  · intro h ε hε
    rw [h] at h3
    obtain ⟨m, hm⟩ := (h3.eventually (gt_mem_nhds (show (0 : ENNReal).toReal < ε from hε))).exists
    exact ⟨m, hm.le⟩

variable [TransitiveModel N]

/-- At the point `ω`, the map `Z` describes the map `Φ`, which lifts an automorphism of the sets of
natural numbers modulo finite sets in some model and fixes the sets in `N`. -/
def Describes (N : Set ZFSet.{u}) (Y : ℕ → Set Ω) (Z : (ℕ → Set Ω) → ℕ → Set Ω)
    (Φ : Set ℕ → Set ℕ) (ω : Ω) : Prop :=
  ∃ (W : Set ZFSet.{u}) (_ : TransitiveModel W), N ⊆ W ∧ ModLift (realsIn W) Φ ∧
    (∀ L ∈ realsIn N, Φ L =ᶠ[atTop] L) ∧
    ∀ A ∈ gen N Y, sec A ω ∈ realsIn W ∧ sec (Z A) ω =ᶠ[atTop] Φ (sec A ω)

/-- The empty set and the set of all natural numbers belong to each model. -/
private theorem real_prop (P : Prop) : Real N {_k : ℕ | P} := by
  have h0 : (∅ : Set ℕ) ∈ realsIn N := by simpa using finset_mem_realsIn (N := N) ∅
  by_cases h : P
  · have h1 : {_k : ℕ | P} = ∅ᶜ := by simp [h]
    exact h1 ▸ compl_mem_realsIn h0
  · have h1 : {_k : ℕ | P} = ∅ := by simp [h]
    exact h1 ▸ h0

omit [MeasurableSpace Ω] [TransitiveModel N] in
/-- The conditions hold if the sequence of the generating events is in the larger model. -/
theorem sec_mem_realsIn {W : Set ZFSet.{u}} [TransitiveModel W] (h : N ⊆ W) {ω : Ω}
    (hY : sec Y ω ∈ realsIn W) (hA : A ∈ gen N Y) : sec A ω ∈ realsIn W := by
  obtain ⟨t, ht, rfl⟩ := hA
  have ht' : RealFun W t := h ht
  have x (i : ℕ) : Term W (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ v : Finset ℕ,
      (∀ i : ℕ, i ∈ v ↔ i < (t (de ℕ (ρ 0))).1 ∧ i ∈ sec Y ω) ∧
        Coded.enc v ∈ (t (de ℕ (ρ 0))).2) :=
    ex_coded (.and (all_coded ((Term.finMem (x 0) (.ofDef (.var 1))).iff
      (.and (Term.lt (x 0) (Term.app ht' (x 2)).fst) (Term.mem (x 0) (.const hY)))))
      (Term.finMem (Term.enc (α := Finset ℕ) (.ofDef (.var 0))) (Term.app ht' (x 1)).snd))
  refine STerm.real (.setOf (h1.of_iff fun ρ _ ↦ ?_))
  constructor
  · rintro ⟨v, hv, h2⟩
    have h3 : trace Y (t (de ℕ (ρ 0))).1 ω = v := by
      ext i
      rw [mem_trace, hv]
      exact Iff.rfl
    change Coded.enc (trace Y (t (de ℕ (ρ 0))).1 ω) ∈ (t (de ℕ (ρ 0))).2
    rwa [h3]
  · exact fun h2 ↦ ⟨_, fun i ↦ mem_trace, h2⟩

variable [IsFiniteMeasure μ] {E : EventModel N μ} {Φ : Ω → Set ℕ → Set ℕ}

/-- A map of sequences of events which describes automorphisms at almost all points satisfies the
conditions of `NameAut`. -/
theorem NameAut.of_describes (hY : Y ∈ E.seqs) (hmem : ∀ A ∈ gen N Y, Z A ∈ E.seqs)
    (h : ∀ᵐ ω ∂μ, Describes N Y Z (Φ ω) ω) : NameAut E Y Z := by
  have hg : ∀ A ∈ gen N Y, ∀ k, MeasurableSet (A k) := by
    rintro _ ⟨t, ht, rfl⟩
    exact E.meas _ (E.closed _ hY t ht)
  have hZ : ∀ A ∈ gen N Y, ∀ k, MeasurableSet (Z A k) := fun A hA ↦ E.meas _ (hmem A hA)
  have hS {A B : ℕ → Set Ω} (hA : ∀ k, MeasurableSet (A k)) (hB : ∀ k, MeasurableSet (B k)) :
      ∀ k, MeasurableSet (rSymm A B k) := fun k ↦ ((hA k).iff (hB k)).compl
  have hC (L : Set ℕ) : ∀ k, MeasurableSet (rConst (Ω := Ω) L k) := fun k ↦ .const _
  have hfix (L : Set ℕ) (hL : Real N L) : Close μ (Z (rConst L)) (rConst L) := by
    have hL' : rConst L ∈ gen N Y := rConst_mem hL
    refine (close_iff_ae (hZ _ hL') (hC L)).mpr ?_
    filter_upwards [h] with ω ⟨W, _, hNW, hΦ, hf, hd⟩
    exact (hd _ hL').2.trans (hf L hL)
  refine ⟨hY, hmem, fun A hA B hB ↦ ?_, fun A hA B hB ↦ ?_, fun t ↦ ?_, hfix, fun A hA hA0 ↦ ?_⟩
  · refine (close_iff_ae (hZ _ (rSymm_mem hA hB)) (hS (hZ A hA) (hZ B hB))).mpr ?_
    filter_upwards [h] with ω ⟨W, _, hNW, hΦ, hf, hd⟩
    have he (A B : ℕ → Set Ω) : sec (rSymm A B) ω = symmDiff (sec A ω) (sec B ω) := by
      ext k
      simp only [sec, rSymm, Set.mem_ofPred_eq, Set.mem_symmDiff]
      tauto
    have h1 := (hd _ (rSymm_mem hA hB)).2
    rw [he] at h1 ⊢
    refine h1.trans ((hΦ.symmDiff (hd A hA).1 (hd B hB).1).trans ?_)
    filter_upwards [eventuallyEqSet_iff.mp (hd A hA).2, eventuallyEqSet_iff.mp (hd B hB).2]
      with k h2 h3
    rw [Set.mem_symmDiff, Set.mem_symmDiff, h2, h3]
  · refine (close_iff_ae (hZ _ (rInter_mem hA hB))
      fun k ↦ (hZ A hA k).inter (hZ B hB k)).mpr ?_
    filter_upwards [h] with ω ⟨W, _, hNW, hΦ, hf, hd⟩
    have h1 := (hd _ (rInter_mem hA hB)).2
    refine h1.trans ((hΦ.inter _ (hd A hA).1 _ (hd B hB).1).trans ?_)
    exact ((hd A hA).2.symm).inter ((hd B hB).2.symm)
  · have ht : (fun _ ↦ combo Y t) ∈ gen N Y := gen_of_evTerm (EvTerm.combo (.const t))
    refine (close_iff_ae (hZ _ ht) (hg _ ht)).mpr ?_
    filter_upwards [h] with ω ⟨W, _, hNW, hΦ, hf, hd⟩
    refine (hd _ ht).2.trans (hf _ ?_)
    exact real_prop _
  · have h0 : Real N (∅ : Set ℕ) := by simpa using real_prop (N := N) False
    refine (close_iff_ae (hZ A hA) (hC ∅)).mpr ?_
    filter_upwards [h, (close_iff_ae (hg A hA) (hC ∅)).mp hA0] with ω ⟨W, _, hNW, hΦ, hf, hd⟩ h1
    exact (hd A hA).2.trans ((hΦ.empty_iff _ (hd A hA).1).mp h1)

/-- **Rigidity at almost all points.** A map which is described by `Z` at almost all points fixes
the sets given by the sequences of events, if the liftings of `Z` are covered by countably many and
bad sequences can be chosen in the model. -/
theorem ae_fixes [IsProbabilityMeasure μ] (hY : Y ∈ E.seqs) (hmem : ∀ A ∈ gen N Y, Z A ∈ E.seqs)
    (h : ∀ᵐ ω ∂μ, Describes N Y Z (Φ ω) ω)
    (hlift : ∀ (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (q : ℕ), RealFun N J → RealFun N l →
      (∀ i j k, k ∈ J i → k ∈ J j → i = j) → 0 < q →
      Covered E J (fun b ↦ Z (lev Y J l b)) q ∧ Selects E J (fun b ↦ Z (lev Y J l b)) q)
    (hA : A ∈ gen N Y) : ∀ᵐ ω ∂μ, Φ ω (sec A ω) =ᶠ[atTop] sec A ω := by
  have h1 := (NameAut.of_describes hY hmem h).close_self hlift hA
  have hAm : ∀ k, MeasurableSet (A k) := by
    obtain ⟨t, ht, rfl⟩ := hA
    exact E.meas _ (E.closed _ hY t ht)
  filter_upwards [h, (close_iff_ae (E.meas _ (hmem A hA)) hAm).mp h1]
    with ω ⟨W, _, hNW, hΦ, hf, hd⟩ h2
  exact (hd A hA).2.symm.trans h2

end TopologyByExample.RandomAutomorphisms
