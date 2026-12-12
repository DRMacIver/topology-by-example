/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.DomainProducts

/-!
# Domain-theoretic properties of a closed-point wedge

Irreducible and directed sets lie in one closed arm. Compact saturated sets
have compact saturated traces in both arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

namespace WedgeAt

private theorem in_arm {S A B : Set Z} (hi : IsPreirreducible S)
    (ha : IsClosed A) (hb : IsClosed B) (he : A ∪ B = univ) : S ⊆ A ∨ S ⊆ B := by
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨z, _, hz, hz'⟩ :=
    hi Aᶜ Bᶜ ha.isOpen_compl hb.isOpen_compl ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  exact (show z ∈ A ∪ B by rw [he]; trivial).elim hz hz'

private theorem generic [SoberSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) (hinv : Function.LeftInverse r f)
    {S : Set Z} (hi : IsIrreducible S) (hc : IsClosed S) (hs : S ⊆ range f) :
    ∃ z, IsGenericPoint z S := by
  obtain ⟨x, hx⟩ := QuasiSober.sober (hi.image r hr.continuousOn).closure isClosed_closure
  have he : f '' (r '' S) = S := by
    rw [image_image]
    refine (image_congr (g := id) ?_).trans (image_id S)
    intro z hz
    obtain ⟨y, rfl⟩ := hs hz
    exact congrArg f (hinv y)
  exact ⟨f x, by simpa only [closure_image_closure hf, he, hc.closure_eq] using hx.image hf⟩

private theorem lub [DSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) {D : Set Z}
    (hne : D.Nonempty) (hd : DirectedOn SpecLE D) (he : ∀ z ∈ D, f (r z) = z) :
    ∃ s, IsSpecLUB D s ∧ s ∈ closure D := by
  have hd' : DirectedOn SpecLE (r '' D) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hzx, hzy⟩ := hd x hx y hy
    exact ⟨_, mem_image_of_mem _ hz, hzx.map hr, hzy.map hr⟩
  obtain ⟨x, hx, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hne.image r) hd'
  have hm : f x ∈ closure D := by
    apply closure_mono (s := f '' (r '' D)) _ (image_closure_subset_closure_image hf
      (mem_image_of_mem f hc))
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    rwa [he z hz]
  refine ⟨_, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, hm⟩
  · simpa only [he z hz] using (hx.1 (r z) (mem_image_of_mem r hz)).map hf
  · exact closure_minimal (show D ⊆ closure {u} from fun z hz ↦ hu z hz) isClosed_closure hm

private theorem saturated {f : X → Z} (hf : Continuous f) {K : Set Z}
    (hs : IsSaturated K) : IsSaturated (f ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hy ↦
    isSaturated_iff_forall_specLE.mp hs _ hx _ (hy.map hf)

private theorem trace [WellFilteredSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {F : Set (Set Z)} (hn : F.Nonempty) (hd : DirectedOn (· ⊇ ·) F)
    (hk : ∀ K ∈ F, IsCompact K ∧ IsSaturated K) {U : Set Z}
    (ho : IsOpen U) (hu : ⋂₀ F ⊆ U) : ∃ K ∈ F, f ⁻¹' K ⊆ f ⁻¹' U := by
  have hd' : DirectedOn (· ⊇ ·) (preimage f '' F) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
    exact ⟨_, mem_image_of_mem _ hc, preimage_mono hca, preimage_mono hcb⟩
  have hk' : ∀ K ∈ preimage f '' F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨hf.isCompact_preimage (hk K hK).1, saturated hf.continuous (hk K hK).2⟩
  obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
    (hn.image _) hd' hk' _ (ho.preimage hf.continuous)
    (fun _ hx ↦ hu fun _ hK ↦ hx _ (mem_image_of_mem _ hK))
  exact ⟨K, hK, hsub⟩

private theorem compact_trace [CoherentSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {K L : Set Z} (hk : IsCompact K) (hs : IsSaturated K) (hl : IsCompact L)
    (ht : IsSaturated L) : IsCompact ((K ∩ L) ∩ range f) := by
  rw [← image_preimage_eq_inter_range, preimage_inter]
  exact (CoherentSpace.isCompact_inter _ _ (hf.isCompact_preimage hk)
    (saturated hf.continuous hs) (hf.isCompact_preimage hl)
    (saturated hf.continuous ht)).image hf.continuous

variable {x : X} {y : Y} (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))

include hx hy in
/-- Sobriety of a wedge at closed points. -/
theorem soberSpace_iff : SoberSpace (WedgeAt X Y x y) ↔ SoberSpace X ∧ SoberSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨soberSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      soberSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine { toT0Space := (t0Space_iff hx hy).mpr ⟨hX.toT0Space, hY.toT0Space⟩, sober := ?_ }
  intro F hi hc
  rcases in_arm hi.2 hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · exact generic hL.continuous continuous_retractLeft retractLeft_inl hi hc h
  · exact generic hR.continuous continuous_retractRight retractRight_inr hi hc h

include hx hy in
/-- Directed completeness with convergence on a wedge at closed points. -/
theorem dSpace_iff : DSpace (WedgeAt X Y x y) ↔ DSpace X ∧ DSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    obtain ⟨hl, hr⟩ := (t0Space_iff hx hy).mp h.t0
    exact ⟨⟨hl, fun _ hn hd ↦ lub continuous_retractLeft hL.continuous hn hd
      fun _ _ ↦ retractLeft_inl _⟩, ⟨hr, fun _ hn hd ↦
      lub continuous_retractRight hR.continuous hn hd fun _ _ ↦ retractRight_inr _⟩⟩
  rintro ⟨hX, hY⟩
  refine ⟨(t0Space_iff hx hy).mpr ⟨hX.t0, hY.t0⟩, fun D hn hd ↦ ?_⟩
  have hi : IsPreirreducible D := by
    rintro U V hu hv ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    obtain ⟨z, hz, haz, hbz⟩ := hd a ha b hb
    exact ⟨z, hz, specLE_iff_forall_isOpen.mp haz _ hu ha',
      specLE_iff_forall_isOpen.mp hbz _ hv hb'⟩
  rcases in_arm hi hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · refine lub hL.continuous continuous_retractLeft hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractLeft_inl]
  · refine lub hR.continuous continuous_retractRight hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractRight_inr]

include hx hy in
/-- Well-filteredness of a wedge at closed points. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (WedgeAt X Y x y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨wellFilteredSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      wellFilteredSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine ⟨fun F hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨A, ha, ha'⟩ := trace hL hn hd hk ho hu
  obtain ⟨B, hb, hb'⟩ := trace hR hn hd hk ho hu
  obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
  refine ⟨C, hc, fun z hz ↦ ?_⟩
  have h : z ∈ range inl ∪ range inr := by rw [range_inl_union_range_inr]; trivial
  rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact ha' (hca hz)
  · exact hb' (hcb hz)

include hx hy in
/-- The intersection of compact saturated sets is compact on each of the two closed arms. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] : CoherentSpace (WedgeAt X Y x y) where
  isCompact_inter K L hk hs hl ht := by
    have hL := isClosedEmbedding_inl (x₀ := x) hy
    have hR := isClosedEmbedding_inr (y₀ := y) hx
    have h := (compact_trace hL hk hs hl ht).union (compact_trace hR hk hs hl ht)
    rwa [← inter_union_distrib_left, range_inl_union_range_inr, inter_univ] at h

end WedgeAt

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is sober exactly when both summands are. -/
theorem soberSpace_iff : SoberSpace (ClosedPointWedge X Y) ↔ SoberSpace X ∧ SoberSpace Y :=
  (Homeomorph.soberSpace_iff equivWedgeAt).trans
    (WedgeAt.soberSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is a d-space exactly when both summands are. -/
theorem dSpace_iff : DSpace (ClosedPointWedge X Y) ↔ DSpace X ∧ DSpace Y :=
  (Homeomorph.dSpace_iff equivWedgeAt).trans
    (WedgeAt.dSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is well-filtered exactly when both summands are. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (ClosedPointWedge X Y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y :=
  (Homeomorph.wellFilteredSpace_iff equivWedgeAt).trans
    (WedgeAt.wellFilteredSpace_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge of coherent spaces is coherent. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] :
    CoherentSpace (ClosedPointWedge X Y) :=
  (Homeomorph.coherentSpace_iff equivWedgeAt).mpr
    (WedgeAt.coherentSpace (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

end ClosedPointWedge

end TopologyByExample
