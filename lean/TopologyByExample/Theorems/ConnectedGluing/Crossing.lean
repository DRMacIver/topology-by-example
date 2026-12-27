/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart07

/-!
# The crossing argument after countable deletions

A countable deletion from the thin seed is harmless to generic-ray
constancy if every internal row retains a dense set of midpoint
coordinates. As in the finite case, any change on a generic ray would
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

private theorem band_contact (hF : F.Countable) {n k : ℕ} {a b : ℝ}
    (hm : d.midpoint (n, k) ∈ Ioo a b) {W : Set Horizontal} (hw : IsOpen W)
    (hk : d.coordinate (n, k) ∈ W) {A B : Set Ambient} (ha : IsClosed A) (hb : IsClosed B)
    (h : OppositeBands (d.genericEmbedding F ⁻¹' A) (d.genericEmbedding F ⁻¹' B)
      (Subtype.val ⁻¹' W) (fun c ↦ d.lower n c.val) a b) :
    d.port (n, k) ∈ A ∩ B := by
  have hd := d.dense_genericCoordinates hF
  refine ⟨d.port_mem_of_lower_region hd hw hk ha ?_,
    d.port_mem_of_upper_region hd hw hk hb ?_⟩
  · intro x hx hxW hlt
    exact h.1 ⟨x, hx⟩ hxW _ hm hlt
  · intro x hx hxW hlt
    exact h.2 ⟨x, hx⟩ hxW _ hm ((d.lower_le_upper n x).trans_lt hlt)

private theorem impossible_bands (hF : F.Countable) (hs : Survives d F) {n : ℕ}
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

private theorem no_interface (hF : F.Countable) (hs : Survives d F)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f)
    (hi : (d.genericInterface f).Nonempty) : False := by
  obtain ⟨n, hn, p, hp, U, α, β, hu, hpu, hpt, hup, hloc⟩ :=
    d.exists_interface_rectangle hF f hf hi
  let c : d.genericCoordinates F := ⟨p.1, hp.2.2⟩
  let g (x : d.genericCoordinates F) := d.lower n x.val
  let e := d.genericEmbedding F
  let A := d.colorClosure f false
  let B := d.colorClosure f true
  have heq {q : Ambient} (hq : q ∈ U ×ˢ Ioo α β) (hg : q.1 ∈ d.genericCoordinates F)
      (hab : q ∈ A ∩ B) : q.2 = d.lower n q.1 := by
    have hq' := hloc q hq hg hab
    exact le_antisymm (hq'.2.trans (d.lower_eq_upper_of_generic hg n).ge) hq'.1
  have hpc : p.2 = g c := heq ⟨hpu, hpt⟩ c.property hp.1
  have hgc : ContinuousAt g c :=
    (d.continuousAt_lower_of_eq (d.lower_eq_upper_of_generic c.property n)).comp
      continuous_subtypeVal.continuousAt
  rw [hpc] at hpt
  obtain ⟨a, hα, ha⟩ := exists_between hpt.1
  obtain ⟨b, hb, hβ⟩ := exists_between hpt.2
  have hcover : (Subtype.val ⁻¹' U) ×ˢ Ioo α β ⊆ e ⁻¹' A ∪ e ⁻¹' B :=
    fun x hx ↦ d.upperDomain_subset_colorClosure_union hF f (hup ⟨hx.1, hx.2⟩)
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

/-- Countable deletions retaining dense sets of internal midpoint
coordinates preserve constancy along each generic ray. -/
theorem ray_constant (hF : F.Countable) (hs : Survives d F)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f) :
    RayConstant d F (d.thin \ F) f := by
  intro x y hx he
  by_contra hne
  exact no_interface hF hs hf (d.genericInterface_nonempty_of_ne hF f
    (d.mem_genericPoints_of_mem_thin x.property.1 hx)
    (d.mem_genericPoints_of_mem_thin y.property.1 (he ▸ hx)) he hne)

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
