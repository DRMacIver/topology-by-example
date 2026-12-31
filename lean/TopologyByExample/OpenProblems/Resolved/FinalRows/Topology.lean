/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Cluster
public import TopologyByExample.OpenProblems.Resolved.FinalRows.EssentialOrder

/-!
# A separable countably compact group topology from simultaneous characters

Each translated regular subsequence has a cluster point in the induced
topology. For separability take one regular sequence whose annihilator
has finite image. Countably many translates of this sequence suffice, by
approximating the early coordinates separately in each of the finitely
many fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Set Filter Topology TopologicalSpace Function

variable {G : Type} [AddCommGroup G] {χ : G →+ (OmegaOne → UnitAddCircle)}

private theorem compact_of_tails [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G]
    (he : IsInducing χ) (hr : Rich χ) (hd : DenseTails χ) : CountablyCompactSpace G := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr ?_)
  intro B _ hB
  let ψ := hB.natEmbedding
  let b : ℕ → G := fun n ↦ ψ n
  have hb : Injective b := Subtype.val_injective.comp ψ.injective
  obtain ⟨φ, a, m, hs⟩ := MixedGroups.regular_subsequence b hb
  obtain ⟨J, -, g, hg, hl⟩ := cluster_extension hr hd hs
  have ht : MapClusterPt g atTop (fun n ↦ b (φ n) - a) := by
    have hc := hl (χ g) (fun i ↦ congrFun (show m • χ g = 0 by
      rw [← map_nsmul, hg, map_zero]) i) (fun _ _ ↦ rfl)
    refine mapClusterPt_iff_frequently.mpr ?_
    intro V hv
    rw [he.nhds_eq_comap, Filter.mem_comap] at hv
    obtain ⟨W, hw, hsub⟩ := hv
    exact (mapClusterPt_iff_frequently.mp hc W hw).mono fun _ h ↦ hsub h
  have hc : MapClusterPt (g + a) atTop (b ∘ φ) := by
    simpa only [comp_def, id_eq, sub_add_cancel] using
      ht.continuousAt_comp (continuousAt_id.add_const a)
  refine ⟨g + a, mem_univ _, accPt_iff_nhds.mpr ?_⟩
  intro U hU
  have hne : ∀ᶠ n in atTop, b (φ n) ≠ g + a := by
    rw [← Nat.cofinite_eq_atTop]
    exact ((finite_singleton _).preimage (hb.comp φ.injective).injOn).compl_mem_cofinite
  obtain ⟨n, hn, h'⟩ := ((mapClusterPt_iff_frequently.mp hc U hU).and_eventually hne).exists
  exact ⟨_, ⟨hn, (ψ (φ n)).property⟩, h'⟩

private theorem approximants (m : ℕ) (hm : (range fun x : G ↦ m • x).Finite)
    (J : Set OmegaOne) (hJ : J.Countable) (χ : G →+ (OmegaOne → UnitAddCircle)) :
    ∃ D : Set G, D.Countable ∧ ∀ x : G, ∀ U ∈ 𝓝 (fun i : J ↦ χ x i),
      ∃ d ∈ D, m • d = m • x ∧ (fun i : J ↦ χ d i) ∈ U := by
  classical
  have := hJ.to_subtype
  let π : G → J → UnitAddCircle := fun x i ↦ χ x i
  have aux (w : G) : ∃ D : Set G, D.Countable ∧ ∀ x : G, m • x = w →
      ∀ U ∈ 𝓝 (π x), ∃ d ∈ D, m • d = w ∧ π d ∈ U := by
    obtain ⟨E, hE, hsub, hcl⟩ := exists_countable_dense_subset (π '' {x | m • x = w})
    choose! d hd he using fun y hy ↦ hsub (show y ∈ E from hy)
    refine ⟨d '' E, hE.image _, ?_⟩
    intro x hx U hu
    obtain ⟨y, hy, hyE⟩ := mem_closure_iff_nhds.mp (hcl ⟨x, hx, rfl⟩) U hu
    exact ⟨d y, mem_image_of_mem _ hyE, hd y hyE, (he y hyE).symm ▸ hy⟩
  choose D hD h using aux
  refine ⟨⋃ w ∈ range (fun x : G ↦ m • x), D w,
    hm.countable.biUnion (fun w _ ↦ hD w), ?_⟩
  intro x U hU
  obtain ⟨d, hd, hd', hu⟩ := h _ x rfl U hU
  exact ⟨d, mem_biUnion (mem_range_self x) hd, hd', hu⟩

private theorem separable_of_tails [TopologicalSpace G] (he : IsInducing χ)
    (hr : Rich χ) (hd : DenseTails χ) : SeparableSpace G := by
  classical
  cases finite_or_infinite G with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨m, s, hs, hm⟩ := exists_regular_finite (G := G)
    obtain ⟨J, hJ, g, hmg, hl⟩ := cluster_extension hr hd hs
    obtain ⟨D, hD, hap⟩ := approximants m hm J hJ χ
    refine ⟨(fun p : ℕ × G ↦ s p.1 + p.2) '' (univ ×ˢ D),
      (countable_univ.prod hD).image _, ?_⟩
    intro x
    refine mem_closure_iff_nhds.mpr ?_
    intro V hv
    rw [he.nhds_eq_comap, Filter.mem_comap] at hv
    obtain ⟨W, hw, hsub⟩ := hv
    let f : (J → UnitAddCircle) → OmegaOne → UnitAddCircle :=
      fun t i ↦ if hi : i ∈ J then t ⟨i, hi⟩ + χ g i else χ x i
    have hf : Continuous f := by
      refine continuous_pi fun i ↦ ?_
      by_cases hi : i ∈ J
      · simp only [f, dite_eq_left hi]
        exact (continuous_apply _).add continuous_const
      · simp only [f, dite_eq_right hi]
        exact continuous_const
    have hfx : f (fun i : J ↦ χ (x - g) i) = χ x := by
      ext i
      by_cases hi : i ∈ J <;> simp [f, hi]
    have hW : f ⁻¹' interior W ∈ 𝓝 (fun i : J ↦ χ (x - g) i) :=
      hf.continuousAt.preimage_mem_nhds (by rw [hfx]; exact interior_mem_nhds.mpr hw)
    obtain ⟨d, hdD, hd, hu⟩ := hap _ _ hW
    let z := f (fun i : J ↦ χ d i) - χ d
    have hz (i) (hi : i ∈ J) : z i = χ g i := by simp [z, f, hi]
    have ht (i) : m • z i = 0 := by
      by_cases hi : i ∈ J
      · rw [hz i hi]
        exact congrFun (show m • χ g = 0 by rw [← map_nsmul, hmg, map_zero]) i
      have hx : m • (x - d) = 0 := by
        rw [smul_sub, hd, smul_sub, hmg, sub_zero, sub_self]
      have heq : z i = χ (x - d) i := by simp [z, f, hi]
      rw [heq]
      exact congrFun (show m • χ (x - d) = 0 by rw [← map_nsmul, hx, map_zero]) i
    have hn : (fun v ↦ v + χ d) ⁻¹' W ∈ 𝓝 z :=
      (continuousAt_id.add_const (χ d)).preimage_mem_nhds (by
        simpa only [z, id_eq, sub_add_cancel] using mem_interior_iff_mem_nhds.mp
          (show f (fun i : J ↦ χ d i) ∈ interior W from hu))
    obtain ⟨n, hn'⟩ := (mapClusterPt_iff_frequently.mp (hl z ht hz) _ hn).exists
    exact ⟨s n + d, hsub (by rw [mem_preimage, map_add]; exact hn'),
      (n, d), ⟨mem_univ _, hdD⟩, rfl⟩

/-- Simultaneous richness and tail density give a separable countably
compact Hausdorff group topology on the given group. -/
theorem topology (χ : G →+ (OmegaOne → UnitAddCircle))
    (hi : Injective χ) (hr : Rich χ) (hd : DenseTails χ) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @TopologicalSpace.SeparableSpace G t ∧ @CountablyCompactSpace G t := by
  let t : TopologicalSpace G := induced χ inferInstance
  have he : IsEmbedding χ := ⟨⟨rfl⟩, hi⟩
  have ht := isTopologicalAddGroup_induced χ
  have ht2 := he.t2Space
  exact ⟨t, ht, ht2, separable_of_tails he.isInducing hr hd,
    compact_of_tails he.isInducing hr hd⟩

end TopologyByExample.OpenProblems.Resolved.FinalRows
