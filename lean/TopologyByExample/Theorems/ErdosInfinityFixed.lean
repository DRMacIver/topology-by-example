/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Theorems.ErdosCylinders
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points on the dyadic Erdős dispersion space

Nested clopen patches shrink the fibre over infinity to a point but allow
growth of the norm just outside that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter Metric

namespace TopologyByExample.CompleteErdosInfinity

private theorem bounded_away {U : Set CompleteErdosInfinity} (hu : IsOpen U) (hp : point ∈ U) :
    ∃ M : ℝ, ∀ x : CompleteErdosSpace, ofErdos x ∉ U → ‖x.val‖ ≤ M := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hu point hp
  refine ⟨r⁻¹, fun x hx ↦ ?_⟩
  have hd : r ≤ dist (ofErdos x) point := le_of_not_gt fun h ↦ hx (hball h)
  rw [dist_ofErdos_point] at hd
  have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
  have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
  linarith

private theorem patch_connected {W : Set CompleteErdosSpace} (hw : IsClopen W) :
    IsPreconnected (insert point (ofErdos '' W)) := by
  let S := insert point (ofErdos '' W)
  have aux (U V : Set CompleteErdosInfinity) (hu : IsOpen U) (hv : IsOpen V)
      (hp : point ∈ U) (hcov : S ⊆ U ∪ V) (hne : (S ∩ V).Nonempty)
      (hd : ∀ z ∈ S, z ∈ U → z ∉ V) : False := by
    obtain ⟨M, hm⟩ := bounded_away hu hp
    let B := W ∩ ofErdos ⁻¹' V
    have hc : IsClopen B := by
      refine ⟨isOpen_compl_iff.mp ?_, hw.isOpen.inter (hv.preimage continuous_ofErdos)⟩
      have he : Bᶜ = Wᶜ ∪ ofErdos ⁻¹' U := by
        ext x
        by_cases hx : x ∈ W
        · have hs : ofErdos x ∈ S := Or.inr ⟨x, hx, rfl⟩
          have hc := hcov hs
          simp only [B, mem_compl_iff, mem_inter_iff, mem_preimage, mem_union, hx, true_and,
            not_true_eq_false, false_or]
          exact ⟨fun h ↦ hc.resolve_right h, hd _ hs⟩
        simp [B, hx]
      rw [he]
      exact hw.compl.isOpen.union (hu.preimage continuous_ofErdos)
    have hn : B.Nonempty := by
      obtain ⟨z, hz, hzv⟩ := hne
      rcases hz with rfl | ⟨x, hx, rfl⟩
      · exact (hd _ (mem_insert _ _) hp hzv).elim
      exact ⟨x, hx, hzv⟩
    exact CompleteErdosSpace.not_clopen_bounded hc hn M fun x hx ↦
      hm x fun h ↦ hd _ (Or.inr ⟨x, hx.1, rfl⟩) h hx.2
  intro U V hu hv hcov hne hne'
  by_contra h
  rcases hcov (mem_insert _ _) with hp | hp
  · exact aux U V hu hv hp hcov hne' (fun z hz h1 h2 ↦ h ⟨z, hz, h1, h2⟩)
  exact aux V U hv hu hp (by rwa [union_comm]) hne
    (fun z hz h1 h2 ↦ h ⟨z, hz, h2, h1⟩)

variable {Y : Type*} [TopologicalSpace Y] {p : Y}

private theorem constant_on_patch (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y}
    (hf : Continuous f) (hp : f point ≠ p)
    {W : Set CompleteErdosSpace} (hw : IsClopen W)
    (ha : ∀ x ∈ W, f (ofErdos x) ≠ p) {x : CompleteErdosSpace} (hx : x ∈ W) :
    f (ofErdos x) = f point := by
  have h := (patch_connected hw).image f hf.continuousOn
  refine ht _ ?_ h
    (mem_image_of_mem f (Or.inr ⟨x, hx, rfl⟩)) (mem_image_of_mem f (mem_insert _ _))
  rintro _ ⟨z, hz, rfl⟩
  rcases hz with rfl | ⟨y, hy, rfl⟩
  · exact hp
  exact ha y hy

open CompleteErdosSpace

private theorem fibre_patch {A : Set CompleteErdosSpace} (hc : IsClosed A)
    (hne : A.Nonempty) (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) :
    ∃ x ∈ A, ∀ ε : ℝ, 0 < ε → ∃ W : Set CompleteErdosSpace, IsClopen W ∧
      x ∈ W ∧ ∀ y ∈ A ∩ W, dist y x < ε := by
  let D := {V : Set CompleteErdosSpace // IsClopen V ∧ (A ∩ V).Nonempty}
  let r := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have step (n : ℕ) (V : D) : ∃ W : D, W.val ⊆ V.val ∧
      ∀ x ∈ A ∩ W.val, ∀ y ∈ A ∩ W.val, dist x y < r n := by
    obtain ⟨W, hw, hsub, hn, hd⟩ := exists_clopen_small_diam hb V.property.1 V.property.2
      (show 0 < r n by unfold r; positivity)
    exact ⟨⟨W, hw, hn⟩, hsub, hd⟩
  choose next hs hd using step
  let W : ℕ → D := Nat.rec ⟨univ, isClopen_univ, by simpa using hne⟩ next
  have hm : Antitone fun n ↦ (W n).val := antitone_nat_of_succ_le fun n ↦ hs n (W n)
  choose u hu using fun n ↦ (W n).property.2
  have small (ε : ℝ) (he : 0 < ε) : ∃ n, r n < ε :=
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds he)).exists
  have hcu : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε he ↦ ?_
    obtain ⟨n, hn⟩ := small ε he
    refine ⟨n+1, fun i hi j hj ↦ lt_trans ?_ hn⟩
    exact hd n (W n) _ ⟨(hu i).1, hm hi (hu i).2⟩ _ ⟨(hu j).1, hm hj (hu j).2⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  have hxa := hc.mem_of_tendsto hx (Eventually.of_forall fun n ↦ (hu n).1)
  have hxw (n : ℕ) : x ∈ (W n).val :=
    (W n).property.1.isClosed.mem_of_tendsto hx
      ((eventually_ge_atTop n).mono fun i hi ↦ hm hi (hu i).2)
  refine ⟨x, hxa, fun ε he ↦ ?_⟩
  obtain ⟨n, hn⟩ := small ε he
  exact ⟨_, (W (n+1)).property.1, hxw (n+1), fun y hy ↦
    lt_trans (hd n (W n) y hy _ ⟨hxa, hxw (n+1)⟩) hn⟩

/-- A nonconstant map to a T₁ dispersion space must send infinity to the dispersion point. -/
theorem constant_of_moves_point [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y} (hf : Continuous f) (hp : f point ≠ p)
    (z : CompleteErdosInfinity) : f z = f point := by
  let A := (f ∘ ofErdos) ⁻¹' {p}
  have hc : IsClosed A := isClosed_singleton.preimage (hf.comp continuous_ofErdos)
  by_cases hn : A.Nonempty
  · obtain ⟨M, hm⟩ := bounded_away (U := f ⁻¹' {p}ᶜ)
      (isClosed_singleton.isOpen_compl.preimage hf) hp
    have hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M :=
      ⟨M, fun x hx ↦ hm x fun h ↦ h hx⟩
    obtain ⟨x, hx, hpatch⟩ := fibre_patch hc hn hb
    have ho := (isClosed_singleton (x := f point)).isOpen_compl.preimage
      (hf.comp continuous_ofErdos)
    have hne : f (ofErdos x) ≠ f point := fun h ↦ hp (h.symm.trans hx)
    obtain ⟨δ, hd, hball⟩ := Metric.isOpen_iff.mp ho x hne
    obtain ⟨r, hr, hg⟩ := exists_growth x hd
    obtain ⟨W, hw, hxw, hs⟩ := hpatch _ (sub_pos.mpr hr)
    obtain ⟨y, hy, hdist, hyr⟩ := hg W hw hxw
    obtain ⟨V, hv, hyv, hh⟩ := exists_clopen_norm_gt hyr
    exfalso
    apply hball hdist
    refine constant_on_patch ht hf hp (hw.inter hv) (fun z hz h ↦ ?_) ⟨hy, hyv⟩
    have h1 := hs z ⟨h, hz.1⟩
    have h2 := hh z hz.2
    have h3 := norm_sub_norm_le z.val x.val
    rw [← dist_eq_norm] at h3
    change _ ≤ dist z x at h3
    linarith
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · rfl
  exact constant_on_patch ht hf hp isClopen_univ (fun y _ h ↦ hn ⟨y, h⟩) (mem_univ x)

/-- Jointly surjective continuous branches meeting at the dispersion point suffice. -/
theorem fixed_of_branches [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {ι : Type*} (b : ι → CompleteErdosInfinity → Y) (hc : ∀ i, Continuous (b i))
    (hp : ∀ i, b i point = p) (hs : ∀ y, ∃ i x, b i x = y) : FixedPointProperty Y := by
  constructor
  intro f hf
  by_cases he : f p = p
  · exact ⟨p, he⟩
  obtain ⟨i, x, hx⟩ := hs (f p)
  have h := constant_of_moves_point ht (hf.comp (hc i)) (by simpa [Function.comp, hp]) x
  exact ⟨f p, by simpa only [Function.comp_apply, hx, hp] using h⟩

/-- Every continuous self-map of the complete Erdős dispersion space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty CompleteErdosInfinity :=
  fixed_of_branches isTotallyDisconnected_compl_point (fun _ : Unit ↦ id)
    (fun _ ↦ continuous_id) (fun _ ↦ rfl) (fun x ↦ ⟨(), x, rfl⟩)

open CollapsedErdosInfinity

/-- The quotient collapsing a countable closed set containing infinity also has fixed points. -/
theorem collapsed_fixedPointProperty : FixedPointProperty CollapsedErdosInfinity :=
  fixed_of_branches (Collapse.isTotallyDisconnected_compl_collapsed
    collapsedSet_spec.2.2.2.1 collapsedSet_spec.1 isTotallyDisconnected_compl_point)
    (fun _ : Unit ↦ Collapse.mk collapsedSet) (fun _ ↦ Collapse.continuous_mk)
    (fun _ ↦ rfl) fun y ↦ ⟨(), Collapse.surjective_mk y⟩

end TopologyByExample.CompleteErdosInfinity
