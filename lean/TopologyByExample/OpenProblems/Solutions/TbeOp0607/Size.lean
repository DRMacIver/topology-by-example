/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Section
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# A Cantor set of ordinary points

Apply the λ′ covering property with the countable dense set of eventually constant
sequences. The uncovered bases which are neither split nor eventually constant form
a dense Gδ subset of Cantor space. A Cantor set in it lifts continuously to the section.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3 PiNat
open scoped Cardinal

private theorem dense_tail (hY : NoEventuallyConst Y) (x : Cantor) :
    Dense {y | TailEq y x} := by
  have hd := dense_image_mk hY (tailClass_meets_cone x) true
  have he : Function.Surjective (base (Y := Y)) := fun y ↦ ⟨mk y true, rfl⟩
  refine (he.denseRange.dense_image continuous_base hd).mono ?_
  rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
  exact hz

private theorem dense_avoid_one (hY : NoEventuallyConst Y) (x : Cantor) :
    Dense ({x}ᶜ : Set Cantor) := by
  have hd : Dense evZero := dense_tail hY (fun _ ↦ false)
  have hd' : Dense evOne := dense_tail hY (fun _ ↦ true)
  by_cases h : x ∈ evZero
  · exact hd'.mono fun y hy he ↦ not_both h (he ▸ hy)
  · exact hd.mono fun y hy he ↦ h (he ▸ hy)

private theorem cantor_avoiding (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ∃ f : Cantor → Cantor, Continuous f ∧ Function.Injective f ∧
      ∀ x, f x ∉ Y ∧ f x ∉ evZero ∧ f x ∉ evOne := by
  let D := evZero ∪ evOne
  have hD : D.Countable := (countable_tailClass _).union (countable_tailClass _)
  have hne : D.Nonempty := ⟨fun _ ↦ false, Or.inl (TailEq.refl (fun _ ↦ false))⟩
  obtain ⟨a, ha⟩ := hD.exists_eq_range hne
  obtain ⟨K, hK, hdis, hc⟩ := hL D hD
  let U := fun n ↦ (K n)ᶜ ∩ {a n}ᶜ
  have ho (n) : IsOpen (U n) := (hK n).isOpen_compl.inter isOpen_compl_singleton
  have hd (n) : Dense (U n) := by
    have hd' : Dense (K n)ᶜ :=
      (dense_tail hY (fun _ ↦ false)).mono fun _ hx hk ↦ disjoint_left.mp (hdis n) hk (Or.inl hx)
    exact hd'.inter_of_isOpen_left (dense_avoid_one hY _) (hK n).isOpen_compl
  let Z := ⋂ n, U n
  have hz : ¬Z.Countable := by
    intro h
    obtain ⟨b, hb⟩ := h.exists_eq_range (dense_iInter_of_isOpen ho hd).nonempty
    have hopen (n) : IsOpen (U n ∩ {b n}ᶜ) := (ho n).inter isOpen_compl_singleton
    have hdense (n) : Dense (U n ∩ {b n}ᶜ) :=
      (hd n).inter_of_isOpen_left (dense_avoid_one hY _) (ho n)
    obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hopen hdense).nonempty
    have hxZ : x ∈ Z := mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1
    obtain ⟨n, rfl⟩ : x ∈ range b := hb ▸ hxZ
    exact (mem_iInter.mp hx n).2 rfl
  have : PolishSpace Cantor := {}
  have : PolishSpace Z := (IsGδ.iInter_of_isOpen ho).polishSpace
  have hn : ¬(univ : Set Z).Countable :=
    fun h ↦ hz (countable_coe_iff.mp (countable_univ_iff.mp h))
  obtain ⟨f, -, hfc, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  refine ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp hfc,
    Subtype.val_injective.comp hfi, fun x ↦ ?_⟩
  have hnot : (f x).val ∉ D := by
    rw [ha]
    rintro ⟨n, h⟩
    exact (mem_iInter.mp (f x).property n).2 h.symm
  refine ⟨fun h ↦ ?_, fun h ↦ hnot (Or.inl h), fun h ↦ hnot (Or.inr h)⟩
  obtain ⟨n, hn⟩ := hc _ h hnot
  exact (mem_iInter.mp (f x).property n).1 hn

private theorem single_fibre {x : Cantor} (hx : x ∉ Y) (hx₀ : x ∉ evZero) (hx₁ : x ∉ evOne)
    {q : Space Y} (h : proj q = value x) : q = mk x true := by
  rcases lexLt_trichotomy (base q) x with he | h' | h'
  · refine ext_of he ?_
    exact fun hy ↦ (hx (he ▸ hy)).elim
  · exact (hx₀ (tails_of_equal h' h).2).elim
  · exact (hx₁ (tails_of_equal h' h.symm).1).elim

/-- A continuous injection into the Hattori line with image in the ordinary part. -/
theorem cantor_ordinary (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ∃ f : Cantor → ℝ, @Continuous _ _ _ (hattoriTop (ordinary Y)) f ∧
      Function.Injective f ∧ range f ⊆ ordinary Y := by
  obtain ⟨g, hgc, hgi, hg⟩ := cantor_avoiding hY hL
  let j (x : Cantor) : Space Y := mk (g x) true
  have hc : Continuous j := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    refine (nhds_basis_N (j x)).tendsto_right_iff.mpr fun n _ ↦ ?_
    have ho := (isOpen_cylinder (E := fun _ ↦ Bool) (g x) n).preimage hgc
    filter_upwards [ho.mem_nhds (show x ∈ g ⁻¹' _ from self_mem_cylinder (g x) n)] with y hy
    exact ⟨hy, fun h ↦ ((hg x).1 h).elim⟩
  have hj (x) : j x ∈ sectionSet Y := by
    refine ⟨⟨side_true _, (hg x).2.2⟩, fun h ↦ ?_⟩
    have he : g x = fun _ ↦ false := congrArg base (show j x = first Y from h)
    exact (hg x).2.1 (he ▸ TailEq.refl (fun _ ↦ false))
  obtain ⟨i, hi, hr, hp⟩ := section_embedding hY
  choose f hf using (show ∀ x, ∃ r, i r = j x from fun x ↦
    (show j x ∈ range i from hr.symm ▸ hj x))
  let := hattoriTop (ordinary Y)
  refine ⟨f, hi.continuous_iff.mpr ((show i ∘ f = j from funext hf).symm ▸ hc), ?_, ?_⟩
  · intro x y he
    apply hgi
    exact congrArg base ((hf x).symm.trans ((congrArg i he).trans (hf y)))
  · rintro _ ⟨x, rfl⟩ q hq
    have hv : proj q = value (g x) := hq.trans ((hp (f x)).symm.trans (congrArg proj (hf x)))
    rw [single_fibre (hg x).1 (hg x).2.1 (hg x).2.2 hv]
    exact (hj x).1

theorem size_ordinary (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    #(ordinary Y) = Cardinal.continuum.{0} := by
  obtain ⟨f, -, hi, hf⟩ := cantor_ordinary hY hL
  refine le_antisymm ((Cardinal.mk_set_le _).trans_eq Cardinal.mk_real) ?_
  have h := Cardinal.mk_le_mk_of_subset hf
  rwa [Cardinal.mk_range_eq _ hi, Cardinal.mk_arrow, Cardinal.mk_bool,
    Cardinal.lift_id, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.two_power_aleph0] at h

theorem not_sorgenfrey (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ¬IsHomeoWith (hattoriTop (ordinary Y)) (inferInstance : TopologicalSpace SorgenfreyLine) := by
  obtain ⟨f, hc, hi, -⟩ := cantor_ordinary hY hL
  let := hattoriTop (ordinary Y)
  rintro ⟨e, he, -⟩
  have h := SorgenfreyLine.countable_of_isCompact (isCompact_range (he.comp hc))
  have hu := h.preimage (e.injective.comp hi)
  obtain ⟨x, hx⟩ := exists_not_mem_of_countable hu
  exact hx ⟨x, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
