/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Comparison
public import TopologyByExample.Theorems.AlphaRigidity.Pieces

/-!
# Checking the fibre on finitely many closed pieces

Intersect one fibre with a closed piece. At the image of the piece,
testing the quotient by this intersection is sufficient for all
five properties. One may use finitely many different pieces through
the fibre as long as their images cover a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Fibres

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {y : Y} {k : Kind}

/-- Closedness of the piece allows convergence within its image to
be checked on a quotient by the part of the fibre lying in the piece. -/
theorem on_piece (hf : Continuous f) (hc : IsClosedMap f) {D B : Set X} (hd : IsClosed D)
    (hb : IsClosed B) (he : D ∩ f ⁻¹' {y} = B) {x : X} (hx : x ∈ B)
    (h : Selects k (Collapse.mk B x)) (hy : y ∈ f '' D) :
    Selects k (⟨y, hy⟩ : f '' D) := by
  choose g hg hfg using fun z : f '' D ↦ z.property
  let p : f '' D := ⟨y, hy⟩
  let j := Collapse.mk B ∘ g
  have hp : j p = Collapse.mk B x :=
    Collapse.mk_eq_mk_of_mem (he.subset ⟨hg _, hfg p⟩) hx
  have hm : Matches p j := by
    refine ⟨fun a b e ↦ Subtype.ext ?_, fun t ↦ ?_⟩
    · rcases Collapse.mk_eq_mk_iff.mp e with h' | ⟨ha, hb⟩
      · exact (hfg a).symm.trans ((congrArg f h').trans (hfg b))
      have ha' : f (g a) = y := (he.symm.subset ha).2
      have hb' : f (g b) = y := (he.symm.subset hb).2
      exact ((hfg a).symm.trans ha').trans ((hfg b).symm.trans hb').symm
    rw [hp, IsEmbedding.subtypeVal.tendsto_nhds_iff]
    have h' : Subtype.val ∘ t = f ∘ (g ∘ t) := funext fun _ ↦ (hfg _).symm
    rw [h', Motion.tendsto_iff hf hc, comp_assoc, Motion.tendsto_iff
      Collapse.continuous_mk (Collapse.isClosedMap_mk hb), collapse_fibre hx]
    constructor
    · exact fun ht U hu hs ↦ ht U hu (he.symm.subset.trans inter_subset_right |>.trans hs)
    intro ht U hu hs
    have hsub : f ⁻¹' {y} ⊆ U ∪ Dᶜ :=
      fun z hz ↦ or_iff_not_imp_right.mpr fun hn ↦ hs (he.subset ⟨not_not.mp hn, hz⟩)
    exact (ht _ (hu.union hd.isOpen_compl) hsub).mono fun _ hi ↦
      hi.resolve_right (not_not.mpr (hg _))
  exact hm.selects (hp ▸ h)

/-- A finite list of pieces suffices. -/
theorem by_pieces (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    {I : Type*} [Finite I] {D : I → Set X} {a : I → X}
    (hd : ∀ i, IsClosed (D i)) (hy : ∀ i, a i ∈ D i ∩ f ⁻¹' {y})
    (hu : ∀ z, f z ≠ y → ∃ i, z ∈ D i) (hi : Nonempty I)
    (hk : IsClosed (f ⁻¹' {y}))
    (h : ∀ i, Selects k (Collapse.mk (D i ∩ f ⁻¹' {y}) (a i))) : Selects k y := by
  have hm (i) : y ∈ f '' D i := ⟨a i, (hy i).1, (hy i).2⟩
  refine Selects.of_finite_cover (E := fun i ↦ f '' D i) hm ?_ fun i ↦
    on_piece hf hc (hd i) ((hd i).inter hk) rfl (hy i) (h i) _
  suffices (⋃ i, f '' D i) = univ by rw [this]; exact univ_mem
  apply eq_univ_of_forall
  intro b
  obtain ⟨z, rfl⟩ := hs b
  by_cases he : f z = y
  · exact mem_iUnion.mpr ⟨hi.some, he ▸ hm _⟩
  obtain ⟨i, hm⟩ := hu z he
  exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hm⟩

end TopologyByExample.Alpha.Fibres
