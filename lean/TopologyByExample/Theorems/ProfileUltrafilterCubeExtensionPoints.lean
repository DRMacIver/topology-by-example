/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterCubeExtension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.ProfileUltrafilterCubeExtensionGroup

/-!
# Homogeneity and local separation in the ultrafilter extension of a Cantor cube

A point of the extension is *separated* if it can be separated by disjoint open sets from
every other point. The constant coordinate vector in the cube is separated, while no added
point is, since an added point cannot be separated from any point of its face. Every
neighbourhood of the constant vector contains a point of some face, so the space is not
homogeneous and has no open orbits. Each added point has a compact Hausdorff neighbourhood
as well, so the space is locally Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCubeExtension

open UniformUltrafilterOmegaOne Space

theorem isClosed_face (p : Label) : IsClosed (face p) := by
  simp only [face, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

theorem base_injective : Function.Injective base := fun _ _ h ↦ base.inj h

theorem isOpen_image_base {V : Set Cube} (hv : IsOpen V) : IsOpen (base '' V) := by
  refine ⟨by rwa [preimage_image_eq _ base_injective], ?_⟩
  rintro p ⟨x, -, he⟩
  cases he

theorem isOpen_patch (p : Label) {V : Set Cube} (hv : IsOpen V) (hk : face p ⊆ V) :
    IsOpen (insert (hub p) (base '' (V \ face p))) := by
  have he : base ⁻¹' insert (hub p) (base '' (V \ face p)) = V \ face p := by
    ext x
    simp
  refine ⟨he.symm ▸ hv.sdiff (isClosed_face p), ?_⟩
  rintro q (heq | ⟨x, -, heq⟩)
  · cases heq
    rw [he, show face p ∪ V \ face p = V by grind]
    exact hv
  · cases heq

theorem exists_finset_of_isOpen {V : Set Cube} (hv : IsOpen V) {x : Cube} (hx : x ∈ V) :
    ∃ F : Finset Coord, ∀ y : Cube, (∀ i ∈ F, y i = x i) → y ∈ V := by
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv x hx
  exact ⟨F, fun y hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ (hw i hi).2⟩

/-- A point separated by disjoint open sets from every other point. -/
def SeparatedPoint {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∀ y, y ≠ x → ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

theorem SeparatedPoint.map {X : Type*} [TopologicalSpace X] (e : X ≃ₜ X) {x : X}
    (h : SeparatedPoint x) : SeparatedPoint (e x) := by
  intro y hy
  obtain ⟨z, rfl⟩ := e.surjective y
  obtain ⟨U, V, hU, hV, hx, hz, hd⟩ := h z fun e' ↦ hy (e' ▸ rfl)
  exact ⟨e '' U, e '' V, e.isOpenMap _ hU, e.isOpenMap _ hV, mem_image_of_mem _ hx,
    mem_image_of_mem _ hz, (disjoint_image_iff e.injective).mpr hd⟩

/-- A point of a face cannot be separated from the added point of that face. -/
theorem meet_of_mem_face {p : Label} {z : Cube} (hz : z ∈ face p) {U V : Set Space}
    (hU : IsOpen U) (hV : IsOpen V) (hp : hub p ∈ U) (hzV : base z ∈ V) :
    (U ∩ V).Nonempty := by
  classical
  have ho : IsOpen ((face p ∪ base ⁻¹' U) ∩ base ⁻¹' V) := (hU.2 p hp).inter hV.1
  obtain ⟨F, hF⟩ := exists_finset_of_isOpen ho (show z ∈ _ from ⟨Or.inl hz, hzV⟩)
  have hu : (Prod.snd '' (↑F : Set Coord))ᶜ ∈ ultra :=
    ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable (F.finite_toSet.image _).countable)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hu
  let j : Coord := (⟨{p}, notMem_ultra_of_countable (countable_singleton p)⟩, q)
  have hj : p ∈ j.1.val := mem_singleton p
  have hjF : j ∉ F := fun h ↦ hq ⟨j, h, rfl⟩
  let y := Function.update z j (!z j)
  have hy : y ∉ face p := by
    intro h
    have e := (h j hj).trans (hz j hj).symm
    simp [y] at e
  have hyF : ∀ i ∈ F, y i = z i := fun i hi ↦
    Function.update_of_ne (show i ≠ j from fun e ↦ hjF (e ▸ hi)) _ _
  obtain ⟨h1, h2⟩ := hF y hyF
  exact ⟨base y, h1.resolve_left hy, h2⟩

/-- Every point of a face is inseparable from the added point of that face. -/
theorem not_separatedPoint_of_mem_face {p : Label} {z : Cube} (hz : z ∈ face p) :
    ¬ SeparatedPoint (base z) := by
  intro h
  obtain ⟨U, V, hU, hV, hz', hp, hd⟩ := h (hub p) (by simp)
  obtain ⟨w, hwV, hwU⟩ := meet_of_mem_face hz hV hU hp hz'
  exact disjoint_left.mp hd hwU hwV

theorem not_separatedPoint_hub (p : Label) : ¬ SeparatedPoint (hub p) := by
  intro h
  have hm : vertex p ∈ face p := fun _ _ ↦ rfl
  obtain ⟨U, V, hU, hV, hp, hz, hd⟩ := h (base (vertex p)) (by simp)
  obtain ⟨w, hwU, hwV⟩ := meet_of_mem_face hm hU hV hp hz
  exact disjoint_left.mp hd hwU hwV

theorem zero_notMem_face (p : Label) : zero ∉ face p := by
  intro h
  have := h (⟨{p}, notMem_ultra_of_countable (countable_singleton p)⟩, p) (mem_singleton p)
  simp [zero, vertex] at this

/-- The constant vector in the cube is separated from every other point. -/
theorem separatedPoint_zero : SeparatedPoint (base zero) := by
  rintro (y | p) hy
  · have hne : y ≠ zero := fun e ↦ hy (e ▸ rfl)
    obtain ⟨u, v, hu, hv, hzu, hyv, hd⟩ := t2_separation hne.symm
    exact ⟨base '' u, base '' v, isOpen_image_base hu, isOpen_image_base hv,
      mem_image_of_mem _ hzu, mem_image_of_mem _ hyv, (disjoint_image_iff base_injective).mpr hd⟩
  · obtain ⟨W, V, hW, hV, hzW, hfV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := zero)) (isClosed_face p).isCompact
      (disjoint_singleton_left.mpr (zero_notMem_face p))
    refine ⟨base '' W, insert (hub p) (base '' (V \ face p)), isOpen_image_base hW,
      isOpen_patch p hV hfV, mem_image_of_mem _ (hzW rfl), mem_insert _ _, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ h
    rcases h with h | ⟨w, hw, hw'⟩
    · cases h
    · exact disjoint_left.mp hd hx (base_injective hw' ▸ hw.1)

/-- Every neighbourhood of the constant vector contains a point of some face. -/
theorem exists_face_point_mem {W : Set Space} (hW : IsOpen W) (h0 : base zero ∈ W) :
    ∃ p z, z ∈ face p ∧ base z ∈ W := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_of_isOpen hW.1 (show zero ∈ base ⁻¹' W from h0)
  have hev : ∀ᶠ p in (ultra : Filter Label), ∀ i ∈ (↑F : Set Coord), p ∉ i.1.val :=
    (eventually_all_finite F.finite_toSet).mpr fun i _ ↦ ultra.compl_mem_iff_notMem.mpr i.1.property
  obtain ⟨p, hp⟩ := hev.exists
  let z : Cube := fun i ↦ if p ∈ i.1.val then vertex p i else false
  refine ⟨p, z, fun i hi ↦ by simp [z, hi], hF z fun i hi ↦ ?_⟩
  simp [z, hp i hi, zero]

theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace Space := by
  rintro ⟨h⟩
  obtain ⟨p, z, hz, e, he⟩ := exists_face_point_mem (h (base zero)) ⟨Homeomorph.refl _, rfl⟩
  have := separatedPoint_zero.map e
  rw [he] at this
  exact not_separatedPoint_of_mem_face hz this

theorem not_homogeneousSpace : ¬ HomogeneousSpace Space := by
  rintro ⟨h⟩
  obtain ⟨q⟩ := label_nonempty
  obtain ⟨e, he⟩ := h (hub q) (base zero)
  have := separatedPoint_zero.map e.symm
  rw [← he, e.symm_apply_apply] at this
  exact not_separatedPoint_hub q this

theorem not_uniquelyHomogeneousSpace : ¬ UniquelyHomogeneousSpace Space :=
  fun ⟨h⟩ ↦ not_homogeneousSpace ⟨fun x y ↦ (h x y).exists⟩

theorem not_bihomogeneousSpace : ¬ BihomogeneousSpace Space :=
  fun ⟨h⟩ ↦ not_homogeneousSpace ⟨fun x y ↦ (h x y).imp fun _ he ↦ he.1⟩

/-- Distinct points of the cube are separated in the extension. -/
theorem sep_base_base {y y' : Cube} (hne : y ≠ y') :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ base y ∈ U ∧ base y' ∈ V ∧ Disjoint U V := by
  obtain ⟨u, v, hu, hv, hyu, hyv, hd⟩ := t2_separation hne
  exact ⟨base '' u, base '' v, isOpen_image_base hu, isOpen_image_base hv,
    mem_image_of_mem _ hyu, mem_image_of_mem _ hyv, (disjoint_image_iff base_injective).mpr hd⟩

/-- A point of the cube off a face is separated from the added point of that face. -/
theorem sep_base_hub {p : Label} {y : Cube} (hy : y ∉ face p) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ base y ∈ U ∧ hub p ∈ V ∧ Disjoint U V := by
  obtain ⟨W, V, hW, hV, hzW, hfV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := y)) (isClosed_face p).isCompact (disjoint_singleton_left.mpr hy)
  refine ⟨base '' W, insert (hub p) (base '' (V \ face p)), isOpen_image_base hW,
    isOpen_patch p hV hfV, mem_image_of_mem _ (hzW rfl), mem_insert _ _, ?_⟩
  rw [disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ h
  rcases h with h | ⟨w, hw, hw'⟩
  · cases h
  · exact disjoint_left.mp hd hx (base_injective hw' ▸ hw.1)

theorem t2Space_of_sep {s : Set Space}
    (h : ∀ a ∈ s, ∀ b ∈ s, a ≠ b →
      ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V) : T2Space s := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := h a a.property b b.property fun e ↦ hab (Subtype.ext e)
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, ha, hb, hd.preimage _⟩

/-- Each point has a Hausdorff neighbourhood: the cube at points of the cube, and at an
added point the quotient of the cube collapsing its face. -/
theorem locallyHausdorffSpace : LocallyHausdorffSpace Space := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | base x =>
    have ho : IsOpen (range base : Set Space) := by
      simpa [image_univ] using isOpen_image_base (isOpen_univ : IsOpen (univ : Set Cube))
    refine ⟨range base, ho.mem_nhds ⟨x, rfl⟩, t2Space_of_sep ?_⟩
    rintro _ ⟨y, rfl⟩ _ ⟨y', rfl⟩ hne
    exact sep_base_base fun e ↦ hne (e ▸ rfl)
  | hub p =>
    refine ⟨insert (hub p) (base '' (univ \ face p)),
      (isOpen_patch p isOpen_univ (subset_univ _)).mem_nhds (mem_insert _ _), t2Space_of_sep ?_⟩
    rintro a ha b hb hne
    rcases ha with rfl | ⟨y, hy, rfl⟩ <;> rcases hb with rfl | ⟨y', hy', rfl⟩
    · exact absurd rfl hne
    · obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := sep_base_hub hy'.2
      exact ⟨V, U, hV, hU, h2, h1, hd.symm⟩
    · exact sep_base_hub hy.2
    · exact sep_base_base fun e ↦ hne (e ▸ rfl)

end TopologyByExample.UltrafilterCubeExtension
