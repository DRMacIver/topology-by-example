/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Cone

/-!
# Amalgamating converging sets on the two-exception cone

Off the apex, project each converging set to the modified cube. The projected
set converges in the ordinary cube too. Each ordinary neighbourhood misses
only finitely many projected points, which can be excluded by an actual open
neighbourhood in the modified topology. This gives decreasing sets that
refine the neighbourhoods and suffice for diagonal amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PilotCone

open UniformCone Pilot

private theorem project {p : Base × ConeHeight} {s : Set Space}
    (hs : ∀ U ∈ 𝓝 (of p), (s \ U).Finite)
    (V : Set Base) (hv : V ∈ 𝓝 p.1) :
    (Prod.fst '' (of ⁻¹' s) \ V).Finite := by
  have hm := isOpenEmbedding_of.image_mem_nhds.mpr
    (continuous_fst.continuousAt.preimage_mem_nhds hv : Prod.fst ⁻¹' V ∈ 𝓝 p)
  refine (((hs _ hm).preimage of_injective.injOn).image Prod.fst).subset ?_
  rintro _ ⟨⟨q, hq, rfl⟩, hn⟩
  exact ⟨q, ⟨hq, by
    rintro ⟨x, hx, he⟩
    exact hn (of_injective he ▸ (show x.1 ∈ V from hx))⟩, rfl⟩

private theorem cut_product {p : Base × ConeHeight} {s : Set Space}
    (hs : ∀ U ∈ 𝓝 (of p), (s \ U).Finite)
    {V : Set PilotCorner.Cube} {W : Set ConeHeight}
    (hv : V ∈ 𝓝 (PilotCorner.down p.1)) (hw : W ∈ 𝓝 p.2) :
    (s \ of '' ((PilotCorner.down ⁻¹' V) ×ˢ W)).Finite := by
  let E := Prod.fst '' (of ⁻¹' s) \ (PilotCorner.down ⁻¹' V : Set Base)
  have he : E.Finite := PilotCorner.converges_down (project hs) _ hv
  have hp : p.1 ∈ Eᶜ := fun h ↦ h.2 (show PilotCorner.down p.1 ∈ V from mem_of_mem_nhds hv)
  have hm := isOpenEmbedding_of.image_mem_nhds.mpr
    (prod_mem_nhds (he.isClosed.isOpen_compl.mem_nhds hp) hw)
  refine (hs _ hm).subset ?_
  rintro z ⟨hz, hn⟩
  refine ⟨hz, ?_⟩
  rintro ⟨q, hq, rfl⟩
  exact hn ⟨q, ⟨by_contra fun h ↦ hq.1 ⟨mem_image_of_mem _ hz, h⟩, hq.2⟩, rfl⟩

private theorem cuts (x : Space) :
    ∃ B : ℕ → Set Space, Antitone B ∧ (∀ U ∈ 𝓝 x, ∃ n, B n ⊆ U) ∧
      ∀ s : Set Space, (∀ U ∈ 𝓝 x, (s \ U).Finite) → ∀ n, (s \ B n).Finite := by
  cases x with
  | none =>
    obtain ⟨V, hv⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
    refine ⟨fun n ↦ height ⁻¹' V n, fun _ _ h ↦ preimage_mono (hv.antitone h), ?_, ?_⟩
    · intro U hu
      obtain ⟨ε, hε, hs⟩ := exists_strip_subset hu
      obtain ⟨n, hn⟩ := hv.mem_iff.mp (Iio_mem_nhds hε)
      exact ⟨n, (preimage_mono hn).trans hs⟩
    exact fun _ hs n ↦ hs _ (continuous_height.continuousAt.preimage_mem_nhds (hv.mem n))
  | some p =>
    obtain ⟨V, hv⟩ := (𝓝 (PilotCorner.down p.1)).exists_antitone_basis
    obtain ⟨W, hw⟩ := (𝓝 p.2).exists_antitone_basis
    refine ⟨fun n ↦ of '' ((PilotCorner.down ⁻¹' V n) ×ˢ W n),
      fun _ _ h ↦ image_mono (prod_mono (preimage_mono (hv.antitone h)) (hw.antitone h)),
      ?_, fun _ hs n ↦ cut_product (p := p) hs (hv.mem n) (hw.mem n)⟩
    intro U hu
    obtain ⟨A, ha, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨P, Q, hP, hQ, hp, hq, hsub⟩ :=
      isOpen_prod_iff.mp (ho.preimage continuous_of) p.1 p.2 hx
    have hm : PilotCorner.up .double ⁻¹' P ∈ 𝓝 (PilotCorner.down p.1) :=
      PilotCorner.continuous_up.continuousAt.preimage_mem_nhds (hP.mem_nhds hp)
    obtain ⟨n, hn⟩ := hv.mem_iff.mp hm
    obtain ⟨m, hm'⟩ := hw.mem_iff.mp (hQ.mem_nhds hq)
    refine ⟨max n m, (image_subset_iff.mpr ?_).trans ha⟩
    exact fun _ h ↦ hsub ⟨hn (hv.antitone (le_max_left _ _) h.1),
      hm' (hw.antitone (le_max_right _ _) h.2)⟩

/-- Amalgamate the sets using successively finer cuts. -/
theorem alphaOne : AlphaOne Space := by
  intro x s hs
  obtain ⟨B, hb, hr, hc⟩ := cuts x
  let A := ⋃ n, s n ∩ B n
  have ha : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite :=
    (hc _ (hs n).2.2 n).subset fun _ h ↦
      ⟨h.1, fun h' ↦ h.2 (mem_iUnion.mpr ⟨n, h.1, h'⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha,
    ((hs 0).2.1.sdiff (hfin 0)).mono
      (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨N, hn⟩ := hr V hv
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzb⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hb h hzb))), hzn, hzv⟩

end TopologyByExample.PilotCone
