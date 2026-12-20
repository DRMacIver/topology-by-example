/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Closed retracts of the cone on the modified telophase space

The height and the extended real coordinate determine a point away from the two
spines over infinity. If a retraction moves a limit point of its image from one such
spine to the other, both points have the same image. A connected neighbourhood of
the pair then maps to a single spine, since every neighbourhood from the prescribed
base at infinity misses arbitrarily large integers. This excludes accumulation of
fixed points at the moved point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter
open scoped ENNReal NNReal
namespace TopologyByExample.ModifiedTelophase
open UniformCone

private abbrev C := UniformCone ModifiedTelophase

private def foot : C → ModifiedTelophase
  | none => top false
  | some p => p.1

private theorem foot_cont {p : C} (hp : p ≠ apex) : ContinuousAt foot p := by
  cases p with
  | none => exact (hp rfl).elim
  | some q =>
    exact isOpenEmbedding_of.continuousAt_iff.mp (continuous_fst.continuousAt (x := q))

private theorem trapped {B : Set ModifiedTelophase} {j : Bool}
    (hc : IsPreconnected B) (h : top j ∈ B) (hs : B ⊆ S j) :
    ∀ x ∈ B, x = top j := by
  intro x hx
  rcases eq_top_or_eq_emb x with ⟨i, rfl⟩ | ⟨y, rfl⟩
  · by_cases he : i = j
    · rw [he]
    have : i = !j := by cases i <;> cases j <;> simp_all
    exact (top_not_mem_S j (this ▸ hs hx)).elim
  obtain ⟨k, hk⟩ := exists_nat_gt y
  let n := 2 * k + j.toNat
  have hn : n % 2 = j.toNat := by cases j <;> simp [n, Nat.add_mod]
  have hle : y ≤ (n : ℝ≥0) := hk.le.trans (Nat.cast_le.mpr (by unfold n; omega))
  have hi := (hc.image coord continuous_coord.continuousOn).Icc_subset
    (mem_image_of_mem _ hx) (mem_image_of_mem _ h)
  obtain ⟨z, hz, hze⟩ := hi (show ((n : ℝ≥0) : ℝ≥0∞) ∈ Icc _ _ from
    ⟨ENNReal.coe_le_coe.mpr hle, le_top⟩)
  rcases eq_top_or_eq_emb z with ⟨i, rfl⟩ | ⟨u, rfl⟩
  · simp at hze
  exact ((emb_mem_S_iff u j).mp (hs hz) n hn (ENNReal.coe_injective hze)).elim

private theorem joint {U : Set ModifiedTelophase} (hu : ∀ i, U ∈ 𝓝 (top i)) :
    ∃ V ⊆ U, IsPreconnected V ∧ ∀ i, V ∈ 𝓝 (top i) := by
  obtain ⟨a, ha⟩ := exists_of_mem_nhds_top (hu false)
  obtain ⟨b, hb⟩ := exists_of_mem_nhds_top (hu true)
  let W := coord ⁻¹' Ioi ((max a b : ℝ≥0) : ℝ≥0∞)
  have ho : IsOpen W := isOpen_Ioi.preimage continuous_coord
  have hm (i : Bool) : top i ∈ W := ENNReal.coe_lt_top
  refine ⟨W, ?_, ?_, fun i ↦ ho.mem_nhds (hm i)⟩
  · intro x hx
    rcases eq_top_or_eq_emb x with ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact mem_of_mem_nhds (hu i)
    have h := ENNReal.coe_lt_coe.mp hx
    by_cases hp : ∀ n : ℕ, n % 2 = false.toNat → u ≠ n
    · exact ha u ((le_max_left _ _).trans_lt h) hp
    refine hb u ((le_max_right _ _).trans_lt h) (fun n hn he ↦ hp ?_)
    intro m hm he'
    have := Nat.cast_injective (R := ℝ≥0) (he.symm.trans he')
    simp_all
  · have hpc := ((isPreconnected_Ioi (a := max a b)).image emb continuous_emb.continuousOn)
    refine hpc.subset_closure ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact ENNReal.coe_lt_coe.mpr hx
    intro x hx
    apply closure_mono _ (ho.inter_closure (show x ∈ W ∩ closure (range emb) from
      ⟨hx, dense_range_emb x⟩))
    rintro _ ⟨h, y, rfl⟩
    exact ⟨y, ENNReal.coe_lt_coe.mp h, rfl⟩

private theorem jointCone {t : ConeHeight} {U : Set C}
    (hu : ∀ i, U ∈ 𝓝 (of (top i, t))) :
    ∃ V ⊆ U, IsPreconnected V ∧ ∀ i, V ∈ 𝓝 (of (top i, t)) := by
  have : LocallyPathConnectedSpace ConeHeight :=
    (convex_Ioc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (i : Bool) : of ⁻¹' U ∈ 𝓝 (top i, t) := continuous_of.continuousAt (hu i)
  obtain ⟨P, hp, W, hw, hpw⟩ := mem_nhds_prod_iff.mp (h false)
  obtain ⟨Q, hq, Z, hz, hqz⟩ := mem_nhds_prod_iff.mp (h true)
  obtain ⟨R, hr, hc, hm⟩ := joint (U := P ∪ Q) (by
    rintro (_ | _)
    · exact mem_of_superset hp subset_union_left
    · exact mem_of_superset hq subset_union_right)
  obtain ⟨B, hb, hbc, hsub⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp
      (inferInstance : LocallyConnectedSpace ConeHeight)
      t _ (inter_mem hw hz)
  refine ⟨of '' (R ×ˢ B), image_subset_iff.mpr ?_,
    (hc.prod hbc).image of continuous_of.continuousOn, fun i ↦ ?_⟩
  · rintro ⟨x, s⟩ ⟨hx, hs⟩
    exact (hr hx).elim (fun hx' ↦ hpw ⟨hx', (hsub hs).1⟩) (fun hx' ↦ hqz ⟨hx', (hsub hs).2⟩)
  · rw [← isOpenEmbedding_of.map_nhds_eq]
    exact image_mem_map (mem_nhds_prod_iff.mpr ⟨_, hm i, _, hb, Subset.rfl⟩)

private theorem endpoint {f : C → C} (hf : Continuous f) (he : ∀ x, f (f x) = f x)
    {A : Set C} (hfix : EqOn f id A) {i j : Bool} {t : ConeHeight}
    (hx : of (top i, t) ∈ closure A) (h : f (of (top i, t)) = of (top j, t)) : i = j := by
  by_contra hij
  have hboth (k : Bool) : f (of (top k, t)) = of (top j, t) := by
    have : k = i ∨ k = j := by cases i <;> cases j <;> cases k <;> simp_all
    rcases this with rfl | rfl
    · exact h
    · exact h ▸ he (of (top i, t))
  let D : Set C := of '' (S j ×ˢ univ)
  have ho : IsOpen D := isOpen_image_of ((isOpen_S j).prod isOpen_univ)
  obtain ⟨V, hv, hc, hm⟩ := jointCone (t := t) (U := f ⁻¹' D) (fun k ↦
    (ho.preimage hf).mem_nhds (by rw [mem_preimage, hboth]; exact ⟨_, ⟨top_mem_S j, trivial⟩, rfl⟩))
  have hc' : IsPreconnected ((foot ∘ f) '' V) := hc.image _ (by
    intro x hx
    have hn : f x ≠ apex := by
      obtain ⟨p, _, hp⟩ := hv hx
      exact hp ▸ of_ne_apex p
    exact ((foot_cont hn).comp hf.continuousAt).continuousWithinAt)
  have hh : top j ∈ (foot ∘ f) '' V :=
    ⟨_, mem_of_mem_nhds (hm i), by rw [Function.comp_apply, h]; rfl⟩
  have hs : (foot ∘ f) '' V ⊆ S j := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨p, hp, heq⟩ := hv hx
    rw [Function.comp_apply, ← heq]
    exact hp.1
  have hn : foot ⁻¹' S i ∈ 𝓝 (of (top i, t)) :=
    (foot_cont (of_ne_apex _)).preimage_mem_nhds ((isOpen_S i).mem_nhds (top_mem_S i))
  obtain ⟨x, ⟨hxv, hxi⟩, hxa⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem (hm i) hn)
  have hxj := trapped hc' hh hs _ (mem_image_of_mem _ hxv)
  rw [Function.comp_apply, hfix hxa, id_eq] at hxj
  have hji : j = !i := by cases i <;> cases j <;> simp_all
  exact top_not_mem_S i ((hxj.trans (congrArg top hji)) ▸ (show foot x ∈ S i from hxi))

/-- All retracts of the uniform cone over the modified telophase space are closed. -/
public theorem closedRetracts_cone : ClosedRetracts (UniformCone ModifiedTelophase) := by
  constructor
  intro A f hf ha he
  apply isClosed_of_closure_subset
  intro x hx
  have ht : height (f x) = height x :=
    (isClosed_eq (continuous_height.comp hf) continuous_height).closure_subset_iff.mpr
      (show A ⊆ {x | (height ∘ f) x = height x} from fun _ h ↦ congrArg height (he h)) hx
  suffices f x = x by exact this ▸ ha x
  cases x with
  | none =>
    cases h : f none with
    | none => rfl
    | some p => rw [h] at ht; exact (p.2.property.1.ne' ht).elim
  | some p =>
    obtain ⟨u, t⟩ := p
    change f (of (u, t)) = of (u, t)
    change height (f (of (u, t))) = t.val at ht
    cases h : f (of (u, t)) with
    | none => rw [h] at ht; exact (t.property.1.ne ht).elim
    | some q =>
      obtain ⟨v, s⟩ := q
      rw [h] at ht
      obtain rfl : s = t := Subtype.ext ht
      change of (v, s) = of (u, s)
      change of (u, s) ∈ closure A at hx
      have : (𝓝[A] (of (u, s))).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx
      have h1 := foot_cont (of_ne_apex (u, s))
      have h2 : ContinuousAt foot (f (of (u, s))) := foot_cont (h.symm ▸ of_ne_apex (v, s))
      have heq := tendsto_nhds_unique_of_eventuallyEq
        (continuous_coord.continuousAt.comp (h2.comp hf.continuousAt)).continuousWithinAt.tendsto
        (continuous_coord.continuousAt.comp h1).continuousWithinAt.tendsto
        (show (coord ∘ foot ∘ f) =ᶠ[𝓝[A] (of (u, s))] (coord ∘ foot) from
          eventuallyEq_of_mem self_mem_nhdsWithin (fun x hx ↦ congrArg (coord ∘ foot) (he hx)))
      change coord (foot (f (of (u, s)))) = coord u at heq
      rw [h] at heq
      change coord v = coord u at heq
      rcases eq_top_or_eq_emb u with ⟨i, rfl⟩ | ⟨a, rfl⟩
      · obtain ⟨j, rfl⟩ := exists_eq_top_of_coord_eq_top heq
        rw [endpoint hf (fun x ↦ he (ha x)) he hx h]
      rcases eq_top_or_eq_emb v with ⟨j, rfl⟩ | ⟨b, rfl⟩
      · simp at heq
      rw [ENNReal.coe_injective (show (b : ℝ≥0∞) = a from heq)]

end TopologyByExample.ModifiedTelophase
