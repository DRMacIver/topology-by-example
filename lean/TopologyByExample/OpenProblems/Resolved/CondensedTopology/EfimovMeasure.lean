/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
import TopologyByExample.Forcing.Cichon.Preparation.Extension

/-!
# Measurable decisions over an interval quotient

For a compact space mapping onto the interval, extend the Boolean map on
inverse images of Borel sets to all subsets. Any fixed finite pattern of
decisions almost surely determines a point of the corresponding fibre
in the closure of the pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Filter MeasureTheory Function
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.CTEfimov

open MeasureAlgebraStoneSpace

private theorem clopen_le {a b : MeasureAlg} :
    clopen a ⊆ clopen b ↔ MeasureAlg.le a b := by
  refine ⟨fun h ↦ ?_, clopen_mono⟩
  rw [MeasureAlg.le_iff_inf_compl_eq_bot]
  by_contra hn
  obtain ⟨p, hp⟩ := exists_mem_clopen hn
  rw [clopen_inf, clopen_compl] at hp
  exact hp.2 (h hp.1)

private theorem clopen_injective : Injective clopen :=
  fun _ _ h ↦ MeasureAlg.eq_of_le_of_le (clopen_le.mp h.le) (clopen_le.mp h.ge)

private theorem clopen_sup (a b : MeasureAlg) :
    clopen (MeasureAlg.sup a b) = clopen a ∪ clopen b := by
  ext p
  simp [clopen, p.property.2.2.1]

private theorem clopen_top : clopen MeasureAlg.top = Set.univ :=
  eq_univ_of_forall fun p ↦ p.property.2.1

private abbrev algebra : BooleanAlgebra MeasureAlg := by
  letI : Max MeasureAlg := ⟨MeasureAlg.sup⟩
  letI : Min MeasureAlg := ⟨MeasureAlg.inf⟩
  letI : LE MeasureAlg := ⟨MeasureAlg.le⟩
  letI : LT MeasureAlg := ⟨fun a b ↦ clopen a ⊂ clopen b⟩
  letI : Top MeasureAlg := ⟨MeasureAlg.top⟩
  letI : Bot MeasureAlg := ⟨MeasureAlg.bot⟩
  letI : Compl MeasureAlg := ⟨MeasureAlg.compl⟩
  letI : SDiff MeasureAlg := ⟨fun a b ↦ a ⊓ bᶜ⟩
  letI : HImp MeasureAlg := ⟨fun a b ↦ aᶜ ⊔ b⟩
  refine clopen_injective.booleanAlgebra clopen clopen_le Iff.rfl clopen_sup clopen_inf
    clopen_top clopen_bot clopen_compl ?_ ?_
  · intro a b
    exact (clopen_inf a (MeasureAlg.compl b)).trans (by rw [clopen_compl, Set.sdiff_eq])
  · intro a b
    exact (clopen_sup (MeasureAlg.compl a) b).trans (by rw [clopen_compl, himp_eq, union_comm])

private abbrev complete : CompleteBooleanAlgebra MeasureAlg := by
  letI := algebra
  letI : SupSet MeasureAlg := ⟨fun S ↦ (MeasureAlg.exists_lub S).choose⟩
  let l := completeLatticeOfSup MeasureAlg fun S ↦
    ⟨fun _ h ↦ (MeasureAlg.exists_lub S).choose_spec.1 _ h,
      fun _ h ↦ (MeasureAlg.exists_lub S).choose_spec.2 _ fun _ ha ↦ h ha⟩
  exact { algebra, l with }

attribute [local instance] complete

private theorem extend {K : Type} (f : K → ℝ) (hs : Icc 0 1 ⊆ range f) :
    ∃ g : BoundedLatticeHom (Set K) MeasureAlg, ∀ S : MeasSet,
      MeasureAlg.mk S.val S.property ≤ g (f ⁻¹' S.val) := by
  refine Forcing.Preparation.extend_directed (fun S : MeasSet ↦ f ⁻¹' S.val)
    (fun S ↦ MeasureAlg.mk S.val S.property) ⟨⟨Set.univ, .univ⟩, rfl⟩ ?_ ?_
  · rintro ⟨S, hS⟩ h
    change f ⁻¹' S = ∅ at h
    apply Quotient.sound
    change S =ᵐ[μ] (∅ : Set ℝ)
    rw [ae_eq_empty, μ, Measure.restrict_apply hS]
    refine measure_mono_null (t := ∅) ?_ measure_empty
    rintro x ⟨hx, hI⟩
    obtain ⟨y, rfl⟩ := hs hI
    exact (Set.eq_empty_iff_forall_notMem.mp h y) hx
  · intro S T
    exact ⟨⟨S.val ∩ T.val, S.property.inter T.property⟩, le_rfl, le_rfl⟩

open MeasureAlg (rep mk measurableSet_rep mk_rep rep_mk_ae)

private theorem rep_inf (a b : MeasureAlg) :
    rep (a ⊓ b) =ᵐ[μ] (rep a ∩ rep b : Set ℝ) := by
  have h : a ⊓ b = mk (rep a ∩ rep b) ((measurableSet_rep a).inter (measurableSet_rep b)) :=
    congrArg₂ MeasureAlg.inf (mk_rep a).symm (mk_rep b).symm
  rw [h]
  exact rep_mk_ae _ _

private theorem rep_compl (a : MeasureAlg) : rep aᶜ =ᵐ[μ] (rep a)ᶜ := by
  have h : aᶜ = mk (rep a)ᶜ (measurableSet_rep a).compl :=
    congrArg MeasureAlg.compl (mk_rep a).symm
  rw [h]
  exact rep_mk_ae _ _

variable {K ι : Type}

private theorem rep_iInter (g : BoundedLatticeHom (Set K) MeasureAlg)
    (U : ι → Set K) (P : ι → ℝ → Prop) (hp : ∀ i, ∀ᵐ x ∂μ, P i x → x ∈ rep (g (U i)))
    (s : Finset ι) :
    ∀ᵐ x ∂μ, (∀ i ∈ s, P i x) → x ∈ rep (g (⋂ i ∈ s, U i)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [show (⋂ i ∈ (∅ : Finset ι), U i) = Set.univ by simp, show g Set.univ = ⊤ from map_top g]
    filter_upwards [rep_mk_ae Set.univ MeasurableSet.univ] with x hx
    exact fun _ ↦ hx.mpr (mem_univ _)
  | @insert i s _ ih =>
    rw [Finset.set_biInter_insert, show g (U i ∩ ⋂ j ∈ s, U j) =
      g (U i) ⊓ g (⋂ j ∈ s, U j) from map_inf g _ _]
    filter_upwards [ih, hp i, rep_inf (g (U i)) (g (⋂ j ∈ s, U j))] with x ha hb hc
    exact fun h ↦ hc.mpr ⟨hb (h i (Finset.mem_insert_self ..)),
      ha fun j hj ↦ h j (Finset.mem_insert_of_mem hj)⟩

private theorem fibre [TopologicalSpace K] [CompactSpace K] (f : K → ℝ) (hf : Continuous f)
    (g : BoundedLatticeHom (Set K) MeasureAlg)
    (hg : ∀ S : MeasSet, mk S.val S.property ≤ g (f ⁻¹' S.val)) (U : Set K) :
    ∀ᵐ x ∂μ, x ∈ rep (g U) → x ∈ f '' closure U := by
  let A := f '' closure U
  have hA : MeasurableSet A := (isClosed_closure.isCompact.image hf).isClosed.measurableSet
  have hsub : f ⁻¹' Aᶜ ⊆ Uᶜ :=
    fun y hy h ↦ hy (mem_image_of_mem _ (subset_closure h))
  have hle : mk Aᶜ hA.compl ≤ g Uᶜ := (hg ⟨_, hA.compl⟩).trans (OrderHomClass.mono g hsub)
  rw [map_compl'] at hle
  have h : ∀ᵐ x ∂μ, x ∈ rep (mk Aᶜ hA.compl) → x ∈ rep (g U)ᶜ := by
    rw [ae_iff]
    apply measure_mono_null _ (show μ (rep (mk Aᶜ hA.compl) \ rep (g U)ᶜ) = 0 from hle)
    intro x hx
    exact ⟨(not_imp.mp hx).1, (not_imp.mp hx).2⟩
  filter_upwards [h, rep_mk_ae Aᶜ hA.compl, rep_compl (g U)] with x hx he hc
  exact fun hu ↦ by_contra fun hn ↦ hc.mp (hx (he.mpr hn)) hu

/-- Each basic test has a measurable representative of finite Lebesgue measure.
For each fixed finite pattern, almost every point satisfying the tests
has a lift in the closure of the pattern. -/
theorem exists_decisions [TopologicalSpace K] [CompactSpace K] (f : K → ℝ)
    (hf : Continuous f) (hs : Icc 0 1 ⊆ range f) (U : ι → Set K) :
    ∃ E : ι → Set ℝ, (∀ i, MeasurableSet (E i) ∧ volume (E i) ≠ ∞) ∧
      ∀ s t : Finset ι, ∀ᵐ x ∂μ, (∀ i ∈ s, x ∈ E i) → (∀ i ∈ t, x ∉ E i) →
        x ∈ f '' closure ((⋂ i ∈ s, U i) ∩ (⋂ i ∈ t, (U i)ᶜ)) := by
  obtain ⟨g, hg⟩ := extend f hs
  let E (i : ι) := rep (g (U i)) ∩ Icc (0 : ℝ) 1
  refine ⟨E, fun i ↦ ⟨(measurableSet_rep _).inter measurableSet_Icc, ?_⟩, ?_⟩
  · exact ne_top_of_le_ne_top (by simp [Real.volume_Icc])
      (measure_mono (show E i ⊆ Icc 0 1 from inter_subset_right))
  intro s t
  have hp := rep_iInter g U (fun i x ↦ x ∈ E i)
    (fun _ ↦ Eventually.of_forall fun _ h ↦ h.1) s
  have hn := rep_iInter g (fun i ↦ (U i)ᶜ) (fun i x ↦ x ∉ E i) (fun i ↦ by
    rw [map_compl']
    filter_upwards [rep_compl (g (U i)), ae_restrict_mem (μ := volume) measurableSet_Icc]
      with x hx hy
    exact fun h ↦ hx.mpr fun he ↦ h ⟨he, hy⟩) t
  let A := ⋂ i ∈ s, U i
  let B := ⋂ i ∈ t, (U i)ᶜ
  filter_upwards [hp, hn, rep_inf (g A) (g B), fibre f hf g hg (A ∩ B)] with x ha hb hc hd
  intro h k
  apply hd
  rw [show g (A ∩ B) = g A ⊓ g B from map_inf g _ _]
  exact hc.mpr ⟨ha h, hb k⟩

end TopologyByExample.OpenProblems.Resolved.CTEfimov
