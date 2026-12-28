/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart07

/-!
# The crossing argument after deletions with countable projection

A deletion with countable horizontal projection is harmless to
generic-ray constancy if every internal row retains a dense set of
midpoint coordinates. This allows entire fibres to be removed.
As in the finite case, any change on a generic ray would
give opposite colours on opposite sides of a single row. Select a
surviving midpoint inside that window to obtain a contradiction.

The proof adapts the finite-deletion crossing argument of
`Theorems.CompleteBiconnectedPart07`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

open Conj5ThinSeed

variable {d : StripData} {F : Set Ambient}

/-- Every internal row has a surviving midpoint in each nonempty horizontal window. -/
def Survives (d : StripData) (F : Set Ambient) : Prop :=
  ∀ n : ℕ, n ≠ 0 → ∀ U : Set Horizontal, IsOpen U → U.Nonempty →
    ∃ k, d.coordinate (n, k) ∈ U ∧ d.port (n, k) ∉ F

/-- A midpoint of an internal row is present whenever it is above the boundary. -/
theorem internal_midpoint {n k : ℕ} (hn : n ≠ 0)
    (hu : d.port (n, k) ∈ d.upperDomain) : d.port (n, k) ∈ d.thin :=
  (d.internal_port_mem_thin_diff hn (F := ∅) hu (by simp)).1

/-- The Baire and density statements for generic coordinates depend only
on the image of the deletion set under horizontal projection. -/
theorem projected_density (d : StripData) (hF : (Prod.fst '' F).Countable) :
    Dense (d.genericCoordinates F) ∧ IsGδ (d.genericDomain F) ∧
    d.upperDomain ⊆ closure (d.genericPoints F) ∧ d.thin ⊆ closure (d.genericPoints F) := by
  let S : Set Ambient := (fun c ↦ (c, (0 : ℝ))) '' (Prod.fst '' F)
  have hS : S.Countable := hF.image _
  have he : Prod.fst '' S = Prod.fst '' F := by
    rw [show S = _ from rfl, image_image]
    exact image_id _
  have hG : d.genericCoordinates F = d.genericCoordinates S := by
    rw [StripData.genericCoordinates, StripData.genericCoordinates, he]
  have hD : d.genericDomain F = d.genericDomain S := by
    rw [StripData.genericDomain, StripData.genericDomain, hG]
  rw [StripData.genericPoints, hG, hD]
  exact ⟨d.dense_genericCoordinates hS, d.isGδ_genericDomain hS,
    d.upperDomain_subset_closure_genericPoints hS, d.thin_subset_closure_genericPoints hS⟩

private theorem cover (hF : (Prod.fst '' F).Countable) (f : ↥(d.thin \ F) → Bool) :
    d.upperDomain ⊆ d.colorClosure f false ∪ d.colorClosure f true := by
  rw [StripData.colorClosure, StripData.colorClosure, ← closure_union,
    d.genericColorClass_union f]
  exact (projected_density d hF).2.2.1

private theorem band_contact (hF : (Prod.fst '' F).Countable) {n k : ℕ} {a b : ℝ}
    (hm : d.midpoint (n, k) ∈ Ioo a b) {W : Set Horizontal} (hw : IsOpen W)
    (hk : d.coordinate (n, k) ∈ W) {A B : Set Ambient} (ha : IsClosed A) (hb : IsClosed B)
    (h : OppositeBands (d.genericEmbedding F ⁻¹' A) (d.genericEmbedding F ⁻¹' B)
      (Subtype.val ⁻¹' W) (fun c ↦ d.lower n c.val) a b) :
    d.port (n, k) ∈ A ∩ B := by
  have hd := (projected_density d hF).1
  refine ⟨d.port_mem_of_lower_region hd hw hk ha ?_,
    d.port_mem_of_upper_region hd hw hk hb ?_⟩
  · intro x hx hxW hlt
    exact h.1 ⟨x, hx⟩ hxW _ hm hlt
  · intro x hx hxW hlt
    exact h.2 ⟨x, hx⟩ hxW _ hm ((d.lower_le_upper n x).trans_lt hlt)

private theorem impossible_bands (hF : (Prod.fst '' F).Countable)
    (hs : Survives d F) {n : ℕ}
    (hn : n ≠ 0) {a b : ℝ} {U : Set Horizontal} (hu : IsOpen U)
    (hup : U ×ˢ Ioo a b ⊆ d.upperDomain) {c : d.genericCoordinates F}
    (hc : c.val ∈ U) (ha : a < d.lower n c.val) (hb : d.lower n c.val < b)
    {A B : Set Ambient} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint (d.thin \ F) (A ∩ B))
    {V : Set (d.genericCoordinates F)} (hv : IsOpen V) (hcv : c ∈ V)
    (h : OppositeBands (d.genericEmbedding F ⁻¹' A) (d.genericEmbedding F ⁻¹' B)
      V (fun x ↦ d.lower n x.val) a b) : False := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  let O := (W ∩ U) ∩ ({x | a < d.lower n x} ∩ {x | d.upper n x < b})
  have ho : IsOpen O := (hw.inter hu).inter
    (((d.lower_semicontinuous n).isOpen_preimage a).inter
      ((d.upper_semicontinuous n).isOpen_preimage b))
  have hcb : d.upper n c.val < b := (d.lower_eq_upper_of_generic c.property n) ▸ hb
  obtain ⟨k, ⟨⟨hkw, hku⟩, hka, hkb⟩, hk⟩ := hs n hn O ho ⟨c.val, ⟨hcv, hc⟩, ha, hcb⟩
  have hm : d.midpoint (n, k) ∈ Ioo a b :=
    ⟨lt_trans hka (d.lower_lt_midpoint (n, k)), lt_trans (d.midpoint_lt_upper (n, k)) hkb⟩
  exact disjoint_left.mp hd ⟨internal_midpoint hn (hup ⟨hku, hm⟩), hk⟩
    (band_contact hF hm hw hkw hA hB h)

private theorem no_interface (hF : (Prod.fst '' F).Countable) (hs : Survives d F)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f)
    (hi : (d.genericInterface f).Nonempty) : False := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  have : PolishSpace (d.genericInterface f) :=
    ((isClosed_closure.inter isClosed_closure).isGδ.inter
      (projected_density d hF).2.1).polishSpace
  obtain ⟨n, O, ho, ⟨p, hp, hpo⟩, hloc⟩ := exists_open_localization hi
    d.row (fun n ↦ (d.compact_band n).isClosed) (d.genericInterface_subset_rows f hf)
  have hn : n ≠ 0 := fun he ↦ d.genericDomain_not_mem_boundary hp.2 (he ▸ hloc ⟨hp, hpo⟩)
  obtain ⟨U, T, hu, ht, hpu, hpt', hrect⟩ :=
    isOpen_prod_iff.mp (ho.inter d.isOpen_upperDomain) p.1 p.2 ⟨hpo, hp.2.1⟩
  obtain ⟨α, β, hpt, hh⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ht.mem_nhds hpt')
  have hup : U ×ˢ Ioo α β ⊆ d.upperDomain :=
    fun _ h ↦ (hrect ⟨h.1, hh h.2⟩).2
  let c : d.genericCoordinates F := ⟨p.1, hp.2.2⟩
  let g (x : d.genericCoordinates F) := d.lower n x.val
  let e := d.genericEmbedding F
  let A := d.colorClosure f false
  let B := d.colorClosure f true
  have heq {q : Ambient} (hq : q ∈ U ×ˢ Ioo α β) (hg : q.1 ∈ d.genericCoordinates F)
      (hab : q ∈ A ∩ B) : q.2 = d.lower n q.1 := by
    have hq' := hloc (a := q) ⟨⟨hab, hup hq, hg⟩, (hrect ⟨hq.1, hh hq.2⟩).1⟩
    exact le_antisymm (hq'.2.trans (d.lower_eq_upper_of_generic hg n).ge) hq'.1
  have hpc : p.2 = g c := heq ⟨hpu, hpt⟩ c.property hp.1
  have hgc : ContinuousAt g c :=
    (d.continuousAt_lower_of_eq (d.lower_eq_upper_of_generic c.property n)).comp
      continuous_subtypeVal.continuousAt
  rw [hpc] at hpt
  obtain ⟨a, hα, ha⟩ := exists_between hpt.1
  obtain ⟨b, hb, hβ⟩ := exists_between hpt.2
  have hcover : (Subtype.val ⁻¹' U) ×ˢ Ioo α β ⊆ e ⁻¹' A ∪ e ⁻¹' B :=
    fun x hx ↦ cover hF f (hup ⟨hx.1, hx.2⟩)
  have hgraph : ∀ x ∈ (Subtype.val ⁻¹' U) ×ˢ Ioo α β,
      x ∈ e ⁻¹' A ∩ e ⁻¹' B → x.2 = g x.1 :=
    fun x hx hh ↦ heq (q := e x) ⟨hx.1, hx.2⟩ x.1.property hh
  have hl : (c, g c) ∈ closure (e ⁻¹' A \ e ⁻¹' B) := by
    rw [← hpc]
    exact d.generic_colorClosure_regular f hf false
      (show e (c, p.2) ∈ A from hp.1.1)
  have hr : (c, g c) ∈ closure (e ⁻¹' B \ e ⁻¹' A) := by
    rw [← hpc]
    exact d.generic_colorClosure_regular f hf true
      (show e (c, p.2) ∈ B from hp.1.2)
  have he : Continuous e := (d.isEmbedding_genericEmbedding F).continuous
  obtain ⟨V, hv, hcv, _, hbands⟩ := opposite_bands_of_graph_interface
    (isClosed_closure.preimage he) (isClosed_closure.preimage he)
    (hu.preimage continuous_subtypeVal) (show c ∈ Subtype.val ⁻¹' U from hpu) hgc
    hα ha hb hβ hcover hgraph hl hr
  have hsub : U ×ˢ Ioo a b ⊆ d.upperDomain :=
    fun _ h ↦ hup ⟨h.1, hα.trans h.2.1, h.2.2.trans hβ⟩
  have hd : Disjoint (d.thin \ F) (A ∩ B) := (d.colorClosure_inter_avoids f hf).symm
  rcases hbands with h | h
  · exact impossible_bands hF hs hn hu hsub hpu ha hb isClosed_closure isClosed_closure hd hv hcv h
  · exact impossible_bands hF hs hn hu hsub hpu ha hb isClosed_closure isClosed_closure
      (A := B) (B := A) (by rwa [inter_comm]) hv hcv h

/-- A deletion with countable projection retaining dense sets of internal
midpoints preserves constancy along each generic ray. -/
theorem ray_constant_of_countable_projection (hF : (Prod.fst '' F).Countable)
    (hs : Survives d F) {f : ↥(d.thin \ F) → Bool} (hf : Continuous f) :
    RayConstant d F (d.thin \ F) f := by
  intro x y hx he
  have hmem {z : ↥(d.thin \ F)} (hz : z.val.1 ∈ d.genericCoordinates F) :
      z.val ∈ d.colorClosure f (f z) :=
    subset_closure ⟨z, ⟨d.mem_genericPoints_of_mem_thin z.property.1 hz, rfl⟩, rfl⟩
  have hy : y.val.1 ∈ d.genericCoordinates F := he ▸ hx
  have huv : x.val ∈ d.upperDomain := (d.mem_genericPoints_of_mem_thin x.property.1 hx).2.1
  have hvu : y.val ∈ d.upperDomain := (d.mem_genericPoints_of_mem_thin y.property.1 hy).2.1
  let line := fun t : ℝ ↦ (x.val.1, t)
  have hline : Continuous line := continuous_const.prodMk continuous_id
  by_contra hne
  have hside : d.colorClosure f (f x) ∪ d.colorClosure f (f y) =
      d.colorClosure f false ∪ d.colorClosure f true := by
    cases ex : f x <;> cases ey : f y
    · exact (hne (ex.trans ey.symm)).elim
    · rfl
    · exact union_comm _ _
    · exact (hne (ex.trans ey.symm)).elim
  have hcov : Ioi (d.upper 0 x.val.1) ⊆
      line ⁻¹' d.colorClosure f (f x) ∪ line ⁻¹' d.colorClosure f (f y) := by
    rw [← preimage_union, hside]
    exact fun _ h ↦ cover hF f h
  obtain ⟨u, hu, hxu, hyu⟩ := isPreconnected_closed_iff.mp isPreconnected_Ioi
    _ _ (isClosed_closure.preimage hline) (isClosed_closure.preimage hline) hcov
    ⟨x.val.2, huv, hmem hx⟩ ⟨y.val.2, by rw [he]; exact hvu, by
      change (x.val.1, y.val.2) ∈ d.colorClosure f (f y)
      rw [he]
      exact hmem hy⟩
  apply no_interface hF hs hf
  refine ⟨line u, ?_, hu, hx⟩
  change line u ∈ d.colorClosure f (f x) at hxu
  change line u ∈ d.colorClosure f (f y) at hyu
  cases ex : f x <;> cases ey : f y <;> rw [ex] at hxu <;> rw [ey] at hyu
  · exact (hne (ex.trans ey.symm)).elim
  · exact ⟨hxu, hyu⟩
  · exact ⟨hyu, hxu⟩
  · exact (hne (ex.trans ey.symm)).elim

/-- Countable deletions retaining dense sets of internal midpoint
coordinates preserve constancy along each generic ray. -/
theorem ray_constant (hF : F.Countable) (hs : Survives d F)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f) :
    RayConstant d F (d.thin \ F) f :=
  ray_constant_of_countable_projection (hF.image _) hs hf

/-- If the boundary ports are spared, every remaining colour occurs on
one of those ports. -/
theorem reaches_boundary (hF : F.Countable) (hs : Survives d F)
    (h0 : ∀ k, d.port (0, k) ∉ F) {f : ↥(d.thin \ F) → Bool} (hf : Continuous f)
    (x : ↥(d.thin \ F)) :
    ∃ k : ℕ, f ⟨d.port (0, k), d.boundary_port_mem_thin k, h0 k⟩ = f x := by
  rcases x.property.1 with ⟨k, hk⟩ | hx
  · exact ⟨k, congrArg f (Subtype.ext hk)⟩
  obtain ⟨U, hu, hxU, hcol⟩ := d.exists_monochrome_window hF
    d.genericPoints_subset sdiff_subset hf (ray_constant hF hs hf) x hx.1.2
  obtain ⟨k, hk⟩ := (d.dense_coordinate 0).exists_mem_open hu ⟨_, hxU⟩
  exact ⟨k, hcol _ hk⟩

end TopologyByExample.ConnectedGluing
