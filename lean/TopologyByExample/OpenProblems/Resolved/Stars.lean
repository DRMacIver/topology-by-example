/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Tactic

/-!
# Recognition of simple `m`-ods

A dendrite with finitely many end points, all of whose points except at most one are ordinary, is an
arc or a simple `m`-od (`arc_or_star`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X]

/-- Two arcs from `a` to different end points have only `a` in common if all other points are
ordinary. -/
theorem arcs_inter (hX : DendriteSpace X) {a : X} (ha : ∀ b, b ≠ a → Ordinary b) {w w' : X}
    (hw : IsEndpointInDendroid w) (hw' : IsEndpointInDendroid w') (hwa : w ≠ a) (hwa' : w' ≠ a)
    (hne : w ≠ w') : arcHull a w ∩ arcHull a w' = {a} := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a w hwa.symm
  obtain ⟨p', hp'⟩ := InjectivelyPathConnectedSpace.exists_injective_path a w' hwa'.symm
  have hr := range_eq_arcHull hX.2.2.2.2 p hp
  have hr' := range_eq_arcHull hX.2.2.2.2 p' hp'
  have hpe : IsEmbedding p := (p.continuous.isClosedEmbedding hp).isEmbedding
  have hpe' : IsEmbedding p' := (p'.continuous.isClosedEmbedding hp').isEmbedding
  -- the last point `c` of the second arc in the first one
  have hC : IsClosed (p' ⁻¹' range p) := (isCompact_range p.continuous).isClosed.preimage
    p'.continuous
  obtain ⟨t', ht', hmax⟩ := hC.isCompact.exists_isGreatest ⟨0, 0, by simp⟩
  by_cases h0 : t' = 0
  · rw [← hr, ← hr']
    rintro x ⟨hx, s, rfl⟩
    have h1 : s ≤ t' := hmax hx
    rw [h0] at h1
    rw [le_antisymm h1 zero_le, p'.source, mem_singleton_iff]
  exfalso
  obtain ⟨t, ht⟩ := ht'
  have hc : p t ≠ a := fun h ↦ h0 (hp' (by rw [← ht, h, p'.source]))
  have ht0 : t ≠ 0 := fun h ↦ hc (by rw [h, p.source])
  have ht1 : t ≠ 1 := by
    rintro rfl
    rw [p.target] at ht
    rcases hw p' hpe' t' ht.symm with h | h
    · exact h0 h
    · rw [h, p'.target] at ht
      exact hne ht
  have ht1' : t' ≠ 1 := by
    rintro rfl
    rw [p'.target] at ht
    rcases hw' p hpe t ht with h | h
    · exact ht0 h
    · exact ht1 h
  -- a line in the first arc through `c`
  have htI : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm),
      lt_of_le_of_ne t.property.2 fun h ↦ ht1 (Subtype.ext h)⟩
  obtain ⟨f, hfc, hfi, hf0, hfr⟩ := exists_shrink (g := fun s : ℝ ↦ s) continuous_id
    (fun _ _ h ↦ h) (t : ℝ) (isOpen_Ioo.mem_nhds htI)
  have hfI : ∀ s, f s ∈ Ioo (0 : ℝ) 1 := fun s ↦ (hfr (mem_range_self s)).2
  have h1 : range (fun s ↦ p ⟨f s, (hfI s).1.le, (hfI s).2.le⟩) ∈ 𝓝 (p t) := by
    refine ha _ hc _ (p.continuous.comp (hfc.subtype_mk _)) (fun s s' h ↦ ?_) ?_
    · exact hfi (congrArg Subtype.val (hp h))
    · exact congrArg p (Subtype.ext hf0)
  have h2 : p' ⁻¹' range p ∈ 𝓝 t' := p'.continuous.continuousAt.preimage_mem_nhds
    (by
      rw [← ht]
      refine mem_of_superset h1 ?_
      rintro _ ⟨s, rfl⟩
      exact mem_range_self _)
  have h3 : (𝓝[>] t').NeBot := by
    refine nhdsGT_neBot_of_exists_gt ⟨1, lt_of_le_of_ne (show t' ≤ 1 from t'.property.2) ht1'⟩
  obtain ⟨s, hs1, hs2⟩ := (h3.nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds h2)
    self_mem_nhdsWithin))
  exact absurd (hmax hs1) (not_le.2 hs2)

/-- The simple `m`-od is compact. -/
theorem compactSpace_simpleMod (m : ℕ) : CompactSpace (SimpleModSpace m) := by
  suffices h : IsClosed {x : Fin m → I | ∀ i j : Fin m, x i ≠ 0 → x j ≠ 0 → i = j} from
    isCompact_iff_compactSpace.1 h.isCompact
  have h1 : {x : Fin m → I | ∀ i j : Fin m, x i ≠ 0 → x j ≠ 0 → i = j} =
      ⋂ i, ⋂ j, {x | i = j ∨ x i = 0 ∨ x j = 0} := by
    ext x
    simp only [mem_iInter, mem_ofPred_eq]
    refine forall_congr' fun i ↦ forall_congr' fun j ↦ ?_
    tauto
  rw [h1]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_
  exact isClosed_const.union ((isClosed_eq (continuous_apply i) continuous_const).union
    (isClosed_eq (continuous_apply j) continuous_const))

/-- Finitely many arcs with a common end point and no other common points form a simple `m`-od. -/
theorem nonempty_homeomorph_simpleMod [T2Space X] {m : ℕ} [NeZero m] {a : X} {w : Fin m → X}
    (p : ∀ i, Path a (w i)) (hp : ∀ i, Function.Injective (p i))
    (hd : ∀ i j, i ≠ j → range (p i) ∩ range (p j) ⊆ {a}) (hc : ⋃ i, range (p i) = univ) :
    Nonempty (X ≃ₜ SimpleModSpace m) := by
  classical
  have := compactSpace_simpleMod m
  let Φ : SimpleModSpace m → X := fun x ↦
    if h : ∃ i, x.val i ≠ 0 then p h.choose (x.val h.choose) else a
  have hΦ : ∀ (x : SimpleModSpace m) i, (∀ j, j ≠ i → x.val j = 0) → Φ x = p i (x.val i) := by
    intro x i hx
    by_cases h : ∃ i, x.val i ≠ 0
    · have h1 : h.choose = i := by
        by_contra h2
        exact h.choose_spec (hx _ h2)
      have h2 : ∀ j, j = i → p j (x.val j) = p i (x.val i) := by
        rintro _ rfl
        rfl
      exact (dite_eq_left h).trans (h2 _ h1)
    · simp only [Φ, dite_eq_right h]
      push Not at h
      rw [h i, (p i).source]
  have hex : ∀ x : SimpleModSpace m, ∃ i, ∀ j, j ≠ i → x.val j = 0 := by
    intro x
    by_cases h : ∃ i, x.val i ≠ 0
    · obtain ⟨i, hi⟩ := h
      exact ⟨i, fun j hj ↦ by_contra fun h ↦ hj (x.property j i h hi)⟩
    · push Not at h
      exact ⟨0, fun j _ ↦ h j⟩
  have hcont : Continuous Φ := by
    refine (locallyFinite_of_finite fun i ↦
      {x : SimpleModSpace m | ∀ j, j ≠ i → x.val j = 0}).continuous ?_ (fun i ↦ ?_) fun i ↦ ?_
    · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 (hex x)
    · simp only [ofPred_forall]
      exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply j).comp continuous_subtypeVal) continuous_const
    · refine ContinuousOn.congr (f := fun x : SimpleModSpace m ↦ p i (x.val i)) ?_
        fun x hx ↦ hΦ x i hx
      exact ((p i).continuous.comp
        ((continuous_apply i).comp continuous_subtypeVal)).continuousOn
  have hinj : Function.Injective Φ := by
    intro x y hxy
    obtain ⟨i, hi⟩ := hex x
    obtain ⟨j, hj⟩ := hex y
    rw [hΦ x i hi, hΦ y j hj] at hxy
    refine Subtype.ext (funext fun l ↦ ?_)
    by_cases hij : i = j
    · subst hij
      by_cases hl : l = i
      · rw [hl, hp i hxy]
      · rw [hi l hl, hj l hl]
    · have h1 : p i (x.val i) = a := hd i j hij ⟨mem_range_self _, hxy ▸ mem_range_self _⟩
      have h2 : x.val i = 0 := hp i (h1.trans (p i).source.symm)
      have h3 : y.val j = 0 := hp j ((hxy.symm.trans h1).trans (p j).source.symm)
      have h4 : x.val l = 0 := by
        by_cases hl : l = i
        · rw [hl, h2]
        · exact hi l hl
      have h5 : y.val l = 0 := by
        by_cases hl : l = j
        · rw [hl, h3]
        · exact hj l hl
      rw [h4, h5]
  have hsurj : Function.Surjective Φ := by
    intro x
    obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, range (p i))
    refine ⟨⟨fun j ↦ if j = i then t else 0, fun j l hj hl ↦ ?_⟩, ?_⟩
    · have h1 : j = i := by_contra fun h ↦ hj (ite_eq_right h)
      have h2 : l = i := by_contra fun h ↦ hl (ite_eq_right h)
      rw [h1, h2]
    · rw [hΦ _ i fun j hj ↦ ite_eq_right hj]
      dsimp only
      rw [ite_eq_left rfl]
  exact ⟨(hcont.homeoOfEquivCompactToT2 (f := Equiv.ofBijective Φ ⟨hinj, hsurj⟩)).symm⟩

/-- A dendrite with finitely many end points in which all points except at most one are ordinary is
an arc or a simple `m`-od. -/
public theorem arc_or_star [Nontrivial X] (hX : DendriteSpace X)
    (hF : {w : X | IsEndpointInDendroid w}.Finite) {a : X} (ha : ∀ b, b ≠ a → Ordinary b) :
    Nonempty (X ≃ₜ I) ∨ ∃ m : ℕ, 3 ≤ m ∧ Nonempty (X ≃ₜ SimpleModSpace m) := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let T : Set X := {w | IsEndpointInDendroid w ∧ w ≠ a}
  have : Finite T := (hF.subset (show T ⊆ _ from fun _ h ↦ h.1)).to_subtype
  have harc : ∀ w w' : X, w ≠ w' → arcHull w w' = univ → Nonempty (X ≃ₜ I) := by
    intro w w' hne h
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path w w' hne
    have hs : Function.Surjective p := range_eq_univ.1
      ((range_eq_arcHull hX.2.2.2.2 p hp).trans h)
    exact ⟨(p.continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective p ⟨hp, hs⟩)).symm⟩
  have hcov : ∀ x, x ≠ a → ∃ w ∈ T, x ∈ arcHull a w := by
    intro x hx
    obtain ⟨w, hw, hxw⟩ := TreeMaps.exists_endpoint_beyond hX a x
    refine ⟨w, ⟨hw, ?_⟩, hxw⟩
    rintro rfl
    rw [arcHull_self] at hxw
    exact hx hxw
  obtain ⟨x₀, hx₀⟩ := exists_ne a
  obtain ⟨w₀, hw₀, -⟩ := hcov x₀ hx₀
  have : Nonempty T := ⟨⟨w₀, hw₀⟩⟩
  let m := Nat.card T
  have hm : m ≠ 0 := Nat.card_pos.ne'
  have : NeZero m := ⟨hm⟩
  let w : Fin m ≃ T := (Finite.equivFin T).symm
  have hcov' : ∀ x, ∃ i, x ∈ arcHull a (w i).val := by
    intro x
    by_cases hx : x = a
    · exact ⟨0, hx ▸ left_mem_arcHull _ _⟩
    · obtain ⟨v, hv, h⟩ := hcov x hx
      exact ⟨w.symm ⟨v, hv⟩, by rwa [Equiv.apply_symm_apply]⟩
  have hd : ∀ i j, i ≠ j → arcHull a (w i).val ∩ arcHull a (w j).val = {a} := fun i j hij ↦
    arcs_inter hX ha (w i).property.1 (w j).property.1 (w i).property.2 (w j).property.2
      fun h ↦ hij (w.injective (Subtype.ext h))
  by_cases hm3 : 3 ≤ m
  · refine Or.inr ⟨m, hm3, ?_⟩
    choose p hp using fun i ↦ InjectivelyPathConnectedSpace.exists_injective_path a (w i).val
      (w i).property.2.symm
    have hr := fun i ↦ range_eq_arcHull hX.2.2.2.2 (p i) (hp i)
    refine nonempty_homeomorph_simpleMod p hp (fun i j hij ↦ ?_) (eq_univ_of_forall fun x ↦ ?_)
    · rw [hr, hr, hd i j hij]
    · obtain ⟨i, hi⟩ := hcov' x
      exact mem_iUnion.2 ⟨i, by rwa [hr]⟩
  · left
    by_cases hm1 : m = 1
    · refine harc a (w 0).val (w 0).property.2.symm (eq_univ_of_forall fun x ↦ ?_)
      obtain ⟨i, hi⟩ := hcov' x
      have h1 : i = 0 := Fin.ext (by have := i.isLt; have := (0 : Fin m).isLt; omega)
      rwa [h1] at hi
    · have hm2 : m = 2 := by omega
      let u : Fin m := ⟨0, by omega⟩
      let v : Fin m := ⟨1, by omega⟩
      have huv : u ≠ v := fun h ↦ absurd (congrArg Fin.val h) (by simp [u, v])
      have hu : ∀ i, i = u ∨ i = v := fun i ↦ by
        have := i.isLt
        rcases (by omega : i.val = 0 ∨ i.val = 1) with h | h
        · exact Or.inl (Fin.ext h)
        · exact Or.inr (Fin.ext h)
      have h1 : a ∈ arcHull (w u).val (w v).val := by
        obtain ⟨z, hz, hz1⟩ := isPreconnected_closed_iff.1
          (isPreconnected_arcHull hX.2.2.2.2 (w u).val (w v).val) (arcHull a (w u).val)
          (arcHull a (w v).val) (isCompact_arcHull hX.2.2.2.2 _ _).isClosed
          (isCompact_arcHull hX.2.2.2.2 _ _).isClosed (fun x _ ↦ by
            obtain ⟨i, hi⟩ := hcov' x
            rcases hu i with rfl | rfl
            · exact Or.inl hi
            · exact Or.inr hi)
          ⟨_, left_mem_arcHull _ _, right_mem_arcHull _ _⟩
          ⟨_, right_mem_arcHull _ _, right_mem_arcHull _ _⟩
        rw [hd u v huv, mem_singleton_iff] at hz1
        exact hz1 ▸ hz
      refine harc (w u).val (w v).val (fun h ↦ huv (w.injective (Subtype.ext h)))
        (eq_univ_of_forall fun x ↦ ?_)
      obtain ⟨i, hi⟩ := hcov' x
      rcases hu i with rfl | rfl
      · exact arcHull_subset_arcHull hX.2.2.2.2 h1 (left_mem_arcHull _ _) hi
      · exact arcHull_subset_arcHull hX.2.2.2.2 h1 (right_mem_arcHull _ _) hi

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
