/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Baire

/-!
# Uniform separation over the minimal image

Lift a component outside the Baire patch through both points of a fiber.
The two lifts reach separated points over the patch, so they cannot both
meet a clopen neighborhood avoiding such pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} {K : Set Y}

private theorem good_cell (hf : Continuous f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K)
    (ε : ℝ) (he : 0 < ε) (a : f ⁻¹' L) :
    ∃ U : Set (f ⁻¹' L), IsClopen U ∧ a ∈ U ∧
      ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε := by
  let E := f ⁻¹' L
  let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
  let R : Set (E × E) := {w | f w.1.val = f w.2.val} ∩ {w | ε ≤ dist w.1.val w.2.val}
  have hc : Continuous (fun x : E => f x.val) := hf.comp continuous_subtypeVal
  have hr : IsClosed R := (isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have aux (x : E) (hx : x ∈ connectedComponent a) (y : E)
      (hy : y ∈ connectedComponent a) : (x, y) ∉ R := by
    rintro ⟨hxy, hdist⟩
    let H := Subtype.val '' connectedComponent a
    have hsub : f '' H ⊆ L := by
      rintro _ ⟨_, ⟨z, _, rfl⟩, rfl⟩
      exact z.property
    have hi := hk.inj H (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    exact (dist_pos.mp (he.trans_le hdist))
      (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) hxy)
  obtain ⟨U, hu, hau, hU⟩ := clopen_square hr a aux
  exact ⟨U, hu, hau, fun x hx y hy hxy =>
    lt_of_not_ge fun hd => hU x hx y hy ⟨hxy, hd⟩⟩

private theorem lift_in_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) {U : Set (f ⁻¹' L)} (hu : IsClopen U)
    {a : f ⁻¹' L} (ha : a ∈ U) {z : Y} (hz : z ∈ connectedComponentIn L (f a.val)) :
    ∃ x ∈ U, f x.val = z ∧ x.val ∈ connectedComponentIn (f ⁻¹' L) a.val := by
  have hp : f a.val ∈ L := a.property
  have hcc : IsCompact (connectedComponentIn L (f a.val)) := by
    rw [connectedComponentIn_eq_image hp]
    let := isCompact_iff_compactSpace.mp hl.isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hsub := connectedComponentIn_subset L (f a.val)
  have honto : connectedComponentIn L (f a.val) ⊆ f '' univ := by
    intro y _
    obtain ⟨x, _, _, hx, _⟩ := pair h y
    exact ⟨x, mem_univ _, hx⟩
  obtain ⟨H, _, _, hch, hah, he⟩ := TierS.Op0088.lift_through hn hf
    (hk.closed.preimage hf) hk.pre.2 (show connectedComponentIn L (f a.val) ⊆ f '' (f ⁻¹' K)
      from fun y hy => by
        obtain ⟨x, _, hxy⟩ := honto hy
        exact ⟨x, show f x ∈ K from hxy.symm ▸ hs (hsub hy), hxy⟩)
    hcc isPreconnected_connectedComponentIn (hs hp) (mem_connectedComponentIn hp)
  have hH : H ⊆ f ⁻¹' L := image_subset_iff.mp (he.subset.trans hsub)
  obtain ⟨x, hx, ex⟩ := (show z ∈ f '' H from he.symm ▸ hz)
  have hx' := hch.subset_connectedComponentIn hah hH hx
  refine ⟨⟨x, hH hx⟩, ?_, ex, hx'⟩
  rw [connectedComponentIn_eq_image (show a.val ∈ f ⁻¹' L from a.property)] at hx'
  obtain ⟨u, hum, rfl⟩ := hx'
  exact isPreconnected_connectedComponent.subset_isClopen hu
    ⟨a, mem_connectedComponent, ha⟩ hum

private theorem inj_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y) (hf : Continuous f)
    (h : IsExactlyKToOne 2 f) (hk : Reduced f K) {W : Set Y} (hw : IsOpen W)
    (hwk : (K ∩ W).Nonempty) {ε : ℝ} (hg : ∀ z ∈ K ∩ closure W, Gap f ε z)
    {U : Set (f ⁻¹' (K \ W))} (hu : IsClopen U)
    (hU : ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε) :
    InjOn (fun a => f a.val) U := by
  intro a ha b hb he
  change f a.val = f b.val at he
  have hl := hk.closed.sdiff hw
  have hs : K \ W ⊆ K := sdiff_subset
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw, hww⟩ := hwk
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw).2 hww
  obtain ⟨z, hz, hz'⟩ := connectedComponentIn_diff_inter_closure_nonempty hk.conn.2
    hk.closed.isCompact hw hwk (show f a.val ∈ K \ W from a.property)
  have hzk := hs (connectedComponentIn_subset _ _ hz)
  obtain ⟨x, hx, ex, hxa⟩ := lift_in_cell hn hf h hk hl hs hu ha hz
  obtain ⟨y, hy, ey, hyb⟩ := lift_in_cell hn hf h hk hl hs hu hb (he ▸ hz)
  have hxy : x.val = y.val := by
    by_contra hne'
    exact (hU x hx y hy (ex.trans ey.symm)).not_ge (hg z ⟨hzk, hz'⟩ _ _ ex ey hne')
  let H := connectedComponentIn (f ⁻¹' (K \ W)) a.val
  have hsub : f '' H ⊆ K \ W := image_subset_iff.mpr (connectedComponentIn_subset _ _)
  have hc : IsCompact H := by
    unfold H
    rw [connectedComponentIn_eq_image a.property]
    let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hb' : b.val ∈ H := by
    have hh : x.val ∈ connectedComponentIn (f ⁻¹' (K \ W)) b.val := hxy.symm ▸ hyb
    rw [show H = connectedComponentIn (f ⁻¹' (K \ W)) x.val from
      connectedComponentIn_eq hxa]
    rw [← connectedComponentIn_eq hh]
    exact mem_connectedComponentIn b.property
  exact Subtype.ext (hk.inj H hc isPreconnected_connectedComponentIn
    (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    (mem_connectedComponentIn a.property) hb' he)

/-- Distinct members of each fiber over the minimal image have a common
positive lower bound on their distance. -/
theorem separated [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ z ∈ K, Gap f ρ z := by
  obtain ⟨ε, V, W, he, hv, hw, hkw, hs, hg⟩ := patch hf h hk
  have hg' : ∀ z ∈ K ∩ closure W, Gap f ε z :=
    fun z hz => hg z ⟨hz.1, hs hz.2⟩
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw', hww⟩ := hkw
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw').2 hww
  have aux (a : f ⁻¹' K) : ∃ U : Set X, IsOpen U ∧ a.val ∈ U ∧ InjOn f (U ∩ f ⁻¹' K) := by
    by_cases hV : f a.val ∈ V
    · refine ⟨ball a.val (ε / 2) ∩ f ⁻¹' V, isOpen_ball.inter (hv.preimage hf),
        ⟨mem_ball_self (by positivity), hV⟩, ?_⟩
      intro x hx y hy hxy
      by_contra heq
      have hd := hg (f x) ⟨hx.2, hx.1.2⟩ x y rfl hxy.symm heq
      linarith [dist_triangle_right x y a.val, mem_ball.mp hx.1.1, mem_ball.mp hy.1.1]
    have hcl : f a.val ∉ closure W := fun ht => hV (hs ht)
    let b : f ⁻¹' (K \ W) := ⟨a.val, a.property, fun ht => hcl (subset_closure ht)⟩
    obtain ⟨U, hu, hb, hU⟩ := good_cell hf hk (hk.closed.sdiff hw) sdiff_subset hne ε he b
    have hi := inj_cell hn hf h hk hw hkw hg' hu hU
    obtain ⟨O, ho, hO⟩ := isOpen_induced_iff.mp hu.2
    rw [← hO] at hi hb
    refine ⟨O ∩ f ⁻¹' (closure W)ᶜ, ho.inter (isClosed_closure.isOpen_compl.preimage hf),
      ⟨hb, hcl⟩, ?_⟩
    intro x hx y hy hxy
    let u : f ⁻¹' (K \ W) := ⟨x, hx.2, fun ht => hx.1.2 (subset_closure ht)⟩
    let v : f ⁻¹' (K \ W) := ⟨y, hy.2, fun ht => hy.1.2 (subset_closure ht)⟩
    exact congrArg Subtype.val (hi (x₁ := u) (x₂ := v) hx.1.1 hy.1.1 hxy)
  choose U hu ha hi using aux
  have cov : f ⁻¹' K ⊆ ⋃ a, U a := fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, ha _⟩
  obtain ⟨ρ, hr, hρ⟩ := lebesgue_number_lemma_of_metric
    (hk.closed.preimage hf).isCompact hu cov
  refine ⟨ρ, hr, ?_⟩
  intro z hz x y hx hy hne'
  subst z
  obtain ⟨a, hsub⟩ := hρ x hz
  by_contra! hlt
  exact hne' (hi a ⟨hsub (mem_ball_self hr), hz⟩
    ⟨hsub (mem_ball.mpr (by rwa [dist_comm])), show f y ∈ K from hy.symm ▸ hz⟩ hy.symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
