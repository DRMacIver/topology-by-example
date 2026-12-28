/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.CptLadderSpace
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.OpenProblems.Resolved.Stationary

/-!
# The one-point compactification of a ladder space

If a ladder of tuples is trivial at stationarily many levels, then the one-point compactification of
its space is a Sokolov space which is not metrizable.

For a trivial level `δ` the map `cut δ` which is the identity on the points of level less than `δ`
and sends all other points to infinity is continuous with countable range. For a closed set `F` in
a finite power the set of all `δ` such that the power of `cut δ` does not map `F` into itself is
not stationary: otherwise, by the pressing-down lemma, there would be points `p δ` in `F` with a
constant value `a` of `cut δ (p δ)` outside `F` for stationarily many `δ`, but the points `p δ`
converge to `a`.

The use of ladder systems on a set of levels with stationary complement for the construction of
Sokolov spaces is due to G. A. Sokolov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CptLadderSpace

open CountableStationary QagtPartQ2

variable {L : Ladder}

/-- The level of a point of the compactification; the point at infinity has level `⊥`. -/
noncomputable def lev' (x : OnePoint (Space L)) : OmegaOne :=
  x.elim ⊥ Space.lev

/-- The map which is the identity on the points of level less than `δ` and sends all other points to
infinity. -/
noncomputable def cut (δ : OmegaOne) (x : OnePoint (Space L)) : OnePoint (Space L) :=
  x.elim ∞ fun y ↦ if Space.lev y < δ then (y : OnePoint (Space L)) else ∞

theorem cut_coe (δ : OmegaOne) (y : Space L) :
    cut δ (y : OnePoint (Space L)) = if Space.lev y < δ then (y : OnePoint (Space L)) else ∞ := rfl

theorem cut_eq_of_ne (δ : OmegaOne) (x : OnePoint (Space L)) (h : cut δ x ≠ ∞) : x = cut δ x := by
  induction x using OnePoint.rec with
  | infty => rfl
  | coe y =>
    rw [cut_coe] at h ⊢
    by_cases hy : Space.lev y < δ
    · exact (ite_eq_left hy).symm
    · exact (h (ite_eq_right hy)).elim

theorem lev'_cut_lt {δ : OmegaOne} (hδ : ⊥ < δ) (x : OnePoint (Space L)) : lev' (cut δ x) < δ := by
  induction x using OnePoint.rec with
  | infty => exact hδ
  | coe y =>
    rw [cut_coe]
    split_ifs with h
    · exact h
    · exact hδ

/-- The points mapped to infinity converge to infinity with increasing `δ`. -/
theorem exists_bound_infty {U : Set (OnePoint (Space L))} (hU : U ∈ 𝓝 ∞) :
    ∃ b, ∀ δ, b ≤ δ → ∀ x, cut δ x = ∞ → x ∈ U := by
  obtain ⟨K, ⟨-, hK⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
  obtain ⟨b, hb⟩ := Space.exists_bound hK
  refine ⟨b, fun δ hδ x hx ↦ hKU ?_⟩
  induction x using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe y =>
    refine Or.inl ⟨y, fun hy ↦ ?_, rfl⟩
    rw [cut_coe, ite_eq_left ((hb y hy).trans_le hδ)] at hx
    exact OnePoint.coe_ne_infty y hx

theorem continuous_cut {δ : OmegaOne} (h : L.q δ = 0) :
    Continuous (cut δ : OnePoint (Space L) → OnePoint (Space L)) := by
  refine (OnePoint.continuous_iff _).2 ⟨?_, continuous_iff_continuousAt.2 fun y ↦ ?_⟩
  · refine fun U hU ↦ ?_
    have h₁ : ∀ᶠ y : Space L in coclosedCompact (Space L), (y : OnePoint (Space L)) ∈ U :=
      OnePoint.tendsto_coe_infty hU
    refine mem_map.2 (h₁.mono fun y hy ↦ ?_)
    change cut δ (y : OnePoint (Space L)) ∈ U
    rw [cut_coe]
    split_ifs
    · exact hy
    · exact mem_of_mem_nhds hU
  · by_cases hy : Space.lev y < δ
    · refine OnePoint.continuous_coe.continuousAt.congr ?_
      filter_upwards [(Space.isOpen_lev_lt δ).mem_nhds hy] with t ht
      rw [cut_coe, ite_eq_left ht]
    · refine continuousAt_const (y := (∞ : OnePoint (Space L))) |>.congr ?_
      filter_upwards [(Space.isClosed_lev_lt h).isOpen_compl.mem_nhds hy] with t ht
      rw [cut_coe, ite_eq_right (show ¬Space.lev t < δ from ht)]

theorem countable_lev'_le (μ : OmegaOne) : {x : OnePoint (Space L) | lev' x ≤ μ}.Countable := by
  have h : ((Iic μ ×ˢ univ : Set Pt)).Countable := (OmegaOne.countable_Iic μ).prod countable_univ
  refine ((h.image (fun y : Space L ↦ (y : OnePoint (Space L)))).insert ∞).mono fun x hx ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact mem_insert _ _
  | coe y => exact mem_insert_of_mem _ ⟨y, ⟨hx, trivial⟩, rfl⟩

/-- A closed set in a finite power is preserved by the map `cut δ` for all `δ` outside a
nonstationary set. -/
theorem not_isStationary_bad {n : ℕ} {F : Set (Fin n → OnePoint (Space L))} (hF : IsClosed F) :
    ¬IsStationary {δ | ∃ p ∈ F, cut δ ∘ p ∉ F} := by
  intro hS
  have hS' : IsStationary {δ | ⊥ < δ ∧ ∃ p ∈ F, cut δ ∘ p ∉ F} := by
    intro C hC
    obtain ⟨δ, hδ, h, hδC⟩ := hS ((isClub_Ioi ⊥).inter cof_ne hC)
    exact ⟨δ, ⟨h, hδ⟩, hδC⟩
  choose! p hpF hp using fun δ (h : ⊥ < δ ∧ ∃ p ∈ F, cut δ ∘ p ∉ F) ↦ h.2
  obtain ⟨a, ha⟩ := exists_constant hS' (fun δ ↦ cut δ ∘ p δ)
    (fun δ ↦ Finset.univ.sup fun i ↦ lev' (cut δ (p δ i)))
    (fun δ hδ ↦ (Finset.sup_lt_iff hδ.1).2 fun i _ ↦ lev'_cut_lt hδ.1 _) (fun μ ↦ by
      refine (Set.countable_univ_pi fun _ : Fin n ↦ countable_lev'_le (L := L) μ).mono ?_
      rintro _ ⟨δ, ⟨-, rfl⟩, rfl⟩ i -
      exact Finset.le_sup (f := fun i ↦ lev' (cut δ (p δ i))) (Finset.mem_univ i))
  set S : Set OmegaOne := {δ ∈ {δ | ⊥ < δ ∧ ∃ p ∈ F, cut δ ∘ p ∉ F} | cut δ ∘ p δ = a}
  have hSF (δ) (hδ : δ ∈ S) : p δ ∈ F ∧ cut δ ∘ p δ ∉ F ∧ cut δ ∘ p δ = a :=
    ⟨hpF δ hδ.1, hp δ hδ.1, hδ.2⟩
  have hne : (atTop ⊓ 𝓟 S).NeBot := by
    refine inf_principal_neBot_iff.2 fun U hU ↦ ?_
    obtain ⟨b, hb⟩ := mem_atTop_sets.1 hU
    obtain ⟨δ, hδ, hbδ⟩ := exists_gt_mem (not_countable_of_isStationary ha) b
    exact ⟨δ, hb δ hbδ.le, hδ⟩
  have hlim : Tendsto p (atTop ⊓ 𝓟 S) (𝓝 a) := by
    refine tendsto_pi_nhds.2 fun i ↦ ?_
    by_cases hi : a i = ∞
    · intro U hU
      rw [hi] at hU
      obtain ⟨b, hb⟩ := exists_bound_infty hU
      refine mem_map.2 (mem_inf_principal.2 ?_)
      filter_upwards [mem_atTop b] with δ hδ hδS
      exact hb δ hδ _ ((congrFun (hSF δ hδS).2.2 i).trans hi)
    · refine tendsto_const_nhds.congr' ?_
      refine mem_inf_principal.2 (Eventually.of_forall fun δ hδ ↦ ?_)
      have h : cut δ (p δ i) = a i := congrFun (hSF δ hδ).2.2 i
      exact h.symm.trans (cut_eq_of_ne δ _ (by rw [h]; exact hi)).symm
  obtain ⟨δ, hδ⟩ := ha.nonempty
  have haF : a ∈ F := hF.mem_of_tendsto hlim
    (mem_inf_principal.2 (Eventually.of_forall fun δ hδ ↦ (hSF δ hδ).1))
  obtain ⟨-, h₁, h₂⟩ := hSF δ hδ
  exact h₁ (h₂ ▸ haF)

/-- The one-point compactification is a Sokolov space. -/
theorem isSokolovSpace (hL : IsStationary {μ | L.q μ = 0}) :
    IsSokolovSpace (OnePoint (Space L)) := by
  refine ⟨inferInstance, fun F hF ↦ ?_⟩
  obtain ⟨δ, hδ, h⟩ : ∃ δ, L.q δ = 0 ∧ ∀ n, ∀ p ∈ F n, cut δ ∘ p ∈ F n := by
    by_contra! hn
    obtain ⟨n, h⟩ := (isStationary_iUnion_iff_of_countable (ι := ℕ)
      (f := fun n ↦ {δ | ∃ p ∈ F n, cut δ ∘ p ∉ F n}) cof_ne).1
        (hL.mono fun δ hδ ↦ mem_iUnion.2 (hn δ hδ))
    exact not_isStationary_bad (hF n) h
  refine ⟨cut δ, continuous_cut hδ, ?_, h⟩
  have hc : Countable (range (cut (L := L) δ)) := by
    refine ((countable_lev'_le (L := L) δ).mono ?_).to_subtype
    rintro _ ⟨x, rfl⟩
    induction x using OnePoint.rec with
    | infty => exact (bot_le : (⊥ : OmegaOne) ≤ δ)
    | coe y =>
      rw [mem_ofPred_eq, cut_coe]
      split_ifs with h
      · exact h.le
      · exact (bot_le : (⊥ : OmegaOne) ≤ δ)
  exact ⟨range singleton, countable_range _, fun U _ x hx ↦
    ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.2 hx⟩⟩

/-- The one-point compactification is not metrizable. -/
theorem not_metrizableSpace : ¬TopologicalSpace.MetrizableSpace (OnePoint (Space L)) := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric (OnePoint (Space L))
  have h₂ : SecondCountableTopology (Space L) :=
    (OnePoint.isOpenEmbedding_coe (X := Space L)).isEmbedding.secondCountableTopology
  obtain ⟨t, ht, htu⟩ := (HereditarilyLindelofSpace.isLindelof
    (univ : Set (Space L))).elim_countable_subcover
      (fun μ : OmegaOne ↦ {x : Space L | Space.lev x < μ}) Space.isOpen_lev_lt fun x _ ↦
        mem_iUnion.2 ⟨Order.succ (Space.lev x), Order.lt_succ (Space.lev x)⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨μ, hμ, hlt⟩ := mem_iUnion₂.1 (htu (mem_univ ((b, 0) : Pt)))
  exact (hb hμ).not_gt hlt

end TopologyByExample.OpenProblems.Resolved.CptLadderSpace
