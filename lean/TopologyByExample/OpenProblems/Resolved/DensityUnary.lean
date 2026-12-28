/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.DensityPatch
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Unary reduction rules on a compact lift

A single open test V gives countably many control sets. For points y
in a dense open part of V, moving m(y) to m(y)m(z)⁻¹m(x) keeps all
lifts inside V whenever z is in the closures of the control sets through x.

An arbitrary union of families closed under these rules is still closed.
This allows a new stage in a chain to introduce just countably many tests.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DensityReduction

variable {M G X : Type} [TopologicalSpace M]

/-- The finite intersections of a closed family supply reductions.
The reducing condition can itself be taken compatible with the target. -/
def UnaryReduction (P : Set M → Set (Set M)) : Prop :=
  (∀ V, (P V).Countable) ∧ (∀ V, ∀ T ∈ P V, IsOpen T) ∧
  ∀ D : Set (Set M), (∀ V ∈ D, IsOpen V) → (∀ V ∈ D, P V ⊆ D) →
  ∀ U : Set M, Valid U →
  ∃ A : Set (Set M), A.Finite ∧ A ⊆ D ∧ (U ∩ ⋂₀ A).Nonempty ∧
    ∀ B : Set (Set M), B.Finite → B ⊆ D →
      ((⋂₀ A) ∩ ⋂₀ B).Nonempty → (U ∩ ⋂₀ B).Nonempty

variable [CompactSpace M] [T2Space M]
variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [TopologicalSpace X]

private theorem cover {f : G → X} (hf : Continuous f)
    {m : M → G} (hm : Continuous m)
    {B W : Set X} (ho : IsOpen W) (hs : closure B ⊆ W) :
    ∃ P : Set (Set M), P.Countable ∧ (∀ T ∈ P, IsOpen T) ∧
      ∀ x, ∃ T ∈ P, x ∈ T ∧ ∀ z ∈ closure T, ∀ y, f (m y) ∈ B →
        f (m y * ((m z)⁻¹ * m x)) ∈ W := by
  let A := (f ∘ m) ⁻¹' closure B
  have hc : IsCompact A := (isClosed_closure.preimage (hf.comp hm)).isCompact
  have h : A ×ˢ ({1} : Set G) ⊆ (fun p : M × G => f (m p.1 * p.2)) ⁻¹' W := by
    rintro ⟨y, e⟩ ⟨hy, he⟩
    change e = 1 at he
    change f (m y * e) ∈ W
    rw [he, mul_one]
    exact hs hy
  obtain ⟨R, V, _, hv, hr, h1, hrv⟩ := generalized_tube_lemma hc isCompact_singleton
    (ho.preimage (hf.comp ((hm.comp continuous_fst).mul continuous_snd))) h
  have hsmall (x : M) : ∃ T : Set M, IsOpen T ∧ x ∈ T ∧
      ∀ z ∈ closure T, ∀ u ∈ T, (m z)⁻¹ * m u ∈ V := by
    have hx : (m x)⁻¹ * m x ∈ V := by rw [inv_mul_cancel]; exact h1 (mem_singleton _)
    have ht := hv.preimage ((hm.comp continuous_fst).inv.mul (hm.comp continuous_snd) :
      Continuous fun p : M × M => (m p.1)⁻¹ * m p.2)
    obtain ⟨S, hS, hxs, hss⟩ := exists_nhds_square (ht.mem_nhds (x := (x, x)) hx)
    obtain ⟨L, hl, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hS.mem_nhds hxs)
    refine ⟨interior L, isOpen_interior, mem_interior_iff_mem_nhds.mpr hl, ?_⟩
    intro z hz u hu
    exact hss (show (z, u) ∈ S ×ˢ S from
      ⟨hs (closure_minimal interior_subset hc hz), hs (interior_subset hu)⟩)
  choose T ht hx hsub using hsmall
  obtain ⟨F, hF⟩ := (isCompact_univ (X := M)).elim_finite_subcover T ht
    (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨T '' (F : Set M), (F.finite_toSet.image _).countable,
    forall_mem_image.mpr (fun i _ => ht i), fun x => ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF (mem_univ x))
  exact ⟨T i, ⟨i, hi, rfl⟩, hxi, fun z hz y hy =>
    hrv (show (y, (m z)⁻¹ * m x) ∈ R ×ˢ V from ⟨hr (subset_closure hy), hsub i z hz x hxi⟩)⟩

private theorem monitor [RegularSpace X] {f : G → X} (hf : Continuous f)
    {m : M → G} (hm : Continuous m) (h : Fine (f ∘ m))
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (V : Set M) :
    ∃ (P : Set (Set M)) (T : Set M), P.Countable ∧ (∀ s ∈ P, IsOpen s) ∧
      IsOpen T ∧ (∀ L : Set M, Valid L → L ⊆ V → (L ∩ T).Nonempty) ∧
      ∀ y ∈ T, ∀ x z : M, (∀ s ∈ P, x ∈ s → z ∈ closure s) →
        ∀ u : M, f (m u) = f (m y * ((m z)⁻¹ * m x)) → u ∈ V := by
  obtain ⟨C, hc, hh, ho, hd⟩ := Fine.countable _ (hf.comp hm) h hc V
  choose W hw hsub hWV using fun i : C => hh i i.property
  choose P hp hpo hcov using fun i : C => cover hf hm (hw i) (hsub i)
  let := hc.to_subtype
  refine ⟨⋃ i, P i, _, countable_iUnion hp, ?_, ho, hd, ?_⟩
  · intro s hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    exact hpo i s hi
  intro y hy x z hcl u he
  obtain ⟨B, hB, hyB⟩ := mem_sUnion.mp hy
  let i : C := ⟨B, hB⟩
  obtain ⟨s, hs, hx, ht⟩ := hcov i x
  apply hWV i
  change f (m u) ∈ W i
  rw [he]
  exact ht z (hcl _ (mem_iUnion.mpr ⟨i, hs⟩) hx) y hyB

omit [CompactSpace M] [T2Space M] in
private theorem finite_meet {T : Set M → Set M}
    (ho : ∀ V, IsOpen (T V))
    (hd : ∀ V, ∀ L : Set M, Valid L → L ⊆ V → (L ∩ T V).Nonempty)
    (B : Set (Set M)) (hb : B.Finite) :
    ∀ L : Set M, Valid L → L ⊆ ⋂₀ B → ∃ y ∈ L, ∀ V ∈ B, y ∈ T V := by
  induction B, hb using Set.Finite.induction_on with
  | empty =>
    intro L hl _
    exact ⟨_, hl.2.choose_spec, by simp⟩
  | @insert V B _ _ ih =>
    intro L hl hs
    rw [sInter_insert] at hs
    obtain ⟨y, hy, h⟩ := ih (L ∩ T V)
      ⟨hl.1.inter (ho V), hd V L hl (hs.trans inter_subset_left)⟩
      (inter_subset_left.trans (hs.trans inter_subset_right))
    refine ⟨y, hy.1, ?_⟩
    rintro W (rfl | hw)
    · exact hy.2
    exact h W hw

/-- The finite reduction property for unions of closed families. -/
theorem unary_rules [RegularSpace X] {f : G → X} (hf : Continuous f)
    {m : M → G} (hm : Continuous m) (h : Fine (f ∘ m))
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∃ P : Set M → Set (Set M), UnaryReduction P := by
  classical
  choose P T hp hpo hto htd hm' using monitor hf hm h hc
  refine ⟨P, hp, hpo, fun D ho hd U hu => ?_⟩
  obtain ⟨W, hW, hw, hsub⟩ := h U hu
  obtain ⟨a, ha⟩ := hW.2
  obtain ⟨x, rfl⟩ := hw ha
  let Z := {z : M | ∀ V ∈ D, x ∈ V → z ∈ closure V}
  let E := {y : M | ∀ z ∈ Z, f (m y * ((m z)⁻¹ * m x)) ∉ W}
  have he : IsClosed E := by
    have e : E = ⋂ z ∈ Z, (fun y => f (m y * ((m z)⁻¹ * m x))) ⁻¹' Wᶜ := by
      ext y
      simp [E]
    rw [e]
    exact isClosed_biInter fun _ _ =>
      hW.1.isClosed_compl.preimage (hf.comp (hm.mul continuous_const))
  have hfin : ∃ A : Set (Set M), A.Finite ∧ A ⊆ D ∧ x ∈ ⋂₀ A ∧
      ∀ y ∈ ⋂₀ A, y ∉ E := by
    by_contra hn
    let F := {V ∈ D | x ∈ V}
    suffices hh : (E ∩ ⋂ V : F, closure V.val).Nonempty by
      obtain ⟨z, hz, hz'⟩ := hh
      have hZ : z ∈ Z := fun V hV hx => mem_iInter.mp hz' ⟨V, hV, hx⟩
      exact hz z hZ (by rwa [← mul_assoc, mul_inv_cancel, one_mul])
    refine he.isCompact.inter_iInter_nonempty _ (fun _ => isClosed_closure) ?_
    intro A
    let B := Subtype.val '' (A : Set F)
    have hB : B ⊆ F := image_subset_iff.mpr (fun i _ => i.property)
    by_contra hs
    refine hn ⟨B, A.finite_toSet.image _, fun _ h => (hB h).1,
      mem_sInter.mpr (fun V h => (hB h).2), fun y hy hey => hs ⟨y, hey, ?_⟩⟩
    exact mem_iInter₂.mpr fun V hV =>
      subset_closure (mem_sInter.mp hy _ ⟨V, hV, rfl⟩)
  obtain ⟨A, hA, hAD, hx, hE⟩ := hfin
  refine ⟨A, hA, hAD, ⟨x, hsub ha, hx⟩, fun B hB hBD hne => ?_⟩
  have hAo := hA.isOpen_sInter (fun V hv => ho _ (hAD hv))
  have hBo := hB.isOpen_sInter (fun V hv => ho _ (hBD hv))
  obtain ⟨y, hy, ht⟩ := finite_meet hto htd B hB _ ⟨hAo.inter hBo, hne⟩ inter_subset_right
  obtain ⟨z, hz⟩ := not_forall.mp (hE y hy.1)
  obtain ⟨hz, hzw⟩ := not_imp.mp hz
  obtain ⟨u, heq⟩ := hw (not_not.mp hzw)
  have hu : u ∈ U := hsub (by rw [mem_preimage, heq]; exact not_not.mp hzw)
  refine ⟨u, hu, mem_sInter.mpr fun V hV => ?_⟩
  exact hm' V y (ht V hV) x z (fun s hs => hz s (hd V (hBD hV) hs)) u heq

end TopologyByExample.OpenProblems.Resolved.DensityReduction

end
