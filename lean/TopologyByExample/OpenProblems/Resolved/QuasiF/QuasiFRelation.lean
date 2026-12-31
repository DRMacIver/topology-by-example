/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.QuasiF.QuasiFTransfer

/-!
# A canonical lift for quasi-F-spaces

Choose a point of the desired fibre by intersecting a directed family of
compact sets. Separation by regular zero sets gives uniqueness. Closedness of
the map out of the target space then gives continuity of the lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.QuasiFLift

open SourceVariants

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {g : X → Z} {f : Y → Z}

/-- The relation obtained by passing open neighborhoods through both maps. -/
def Linked (f : Y → Z) (g : X → Z) (x : X) (y : Y) : Prop :=
  f y = g x ∧ ∀ U : Set X, IsOpen U → x ∈ U → y ∈ closure (f ⁻¹' sharp g U)

private theorem link_meets (hf : IsZIrreducible f) [T1Space Z]
    {C : Set Y} (hc : IsClosed C) {x : X}
    (he : ∀ U : Set X, IsOpen U → x ∈ U → g x ∈ f '' (C ∩ closure (f ⁻¹' sharp g U))) :
    ∃ y ∈ C, Linked f g x y := by
  let I := {U : Set X // IsOpen U ∧ x ∈ U}
  let : Nonempty I := ⟨⟨univ, isOpen_univ, mem_univ _⟩⟩
  let K (i : I) := f ⁻¹' {g x} ∩ (C ∩ closure (f ⁻¹' sharp g i.val))
  have hm {i j : I} (hs : i.val ⊆ j.val) : K i ⊆ K j := by
    intro y hy
    exact ⟨hy.1, hy.2.1, closure_mono (preimage_mono (sharp_mono hs)) hy.2.2⟩
  have hd : Directed (· ⊇ ·) K := by
    intro i j
    let k : I := ⟨i.val ∩ j.val, i.prop.1.inter j.prop.1, i.prop.2, j.prop.2⟩
    exact ⟨k, hm inter_subset_left, hm inter_subset_right⟩
  have hn (i : I) : (K i).Nonempty := by
    obtain ⟨y, hy, h⟩ := he i.val i.prop.1 i.prop.2
    exact ⟨y, h, hy⟩
  have hk (i : I) : IsCompact (K i) :=
    (hf.1.2.2.2 _).inter_right (hc.inter isClosed_closure)
  have hcl (i : I) : IsClosed (K i) :=
    (isClosed_singleton.preimage hf.1.1).inter (hc.inter isClosed_closure)
  obtain ⟨y, hy⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd hn hk hcl
  have h := mem_iInter.mp hy ⟨univ, isOpen_univ, mem_univ _⟩
  exact ⟨y, h.2.1, h.1, fun U hu hx ↦ (mem_iInter.mp hy ⟨U, hu, hx⟩).2.2⟩

theorem link_exists (hf : IsZIrreducible f) (hg : IsZIrreducible g) [T1Space Z] (x : X) :
    ∃ y, Linked f g x y := by
  suffices ∃ y ∈ univ, Linked f g x y from this.imp fun _ h ↦ h.2
  refine link_meets hf isClosed_univ fun U hu hx ↦ ?_
  rw [univ_inter]
  refine closure_minimal ?_ (hf.1.2.1 _ isClosed_closure) (mem_closure_sharp hg hu hx)
  intro z hz
  obtain ⟨y, rfl⟩ := hf.2.1 z
  exact ⟨y, subset_closure hz, rfl⟩

private theorem transfer_point (hf : IsZIrreducible f) (hg : IsZIrreducible g)
    {x : X} {y : Y} (h : Linked f g x y)
    {B : Set Y} (hb : B ∈ regularZeroSets Y) (hy : y ∈ interior B) :
    ∃ A ∈ regularZeroSets X, g '' A = f '' B ∧ x ∈ A := by
  obtain ⟨A, ha, he⟩ := hg.2.2.2.surjOn (hf.2.2.2.mapsTo hb)
  refine ⟨A, ha, he, ?_⟩
  rw [← (closed_rz ha).closure_eq]
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨b, hbi, hbu⟩ := mem_closure_iff.mp (h.2 U hu hx) (interior B) isOpen_interior hy
  obtain ⟨a, ha', he'⟩ :=
    he.symm.subset (show f b ∈ f '' B from ⟨b, interior_subset hbi, rfl⟩)
  exact ⟨a, of_sharp (g := g) (he'.symm ▸ (show f b ∈ sharp g U from hbu)), ha'⟩

theorem link_unique [T35Space Y]
    (hq : ∀ V : Set X, IsCozeroSet V → Dense V → IsCStarEmbedded V)
    (hf : IsZIrreducible f) (hg : IsZIrreducible g)
    {x : X} {y y' : Y} (h : Linked f g x y) (h' : Linked f g x y') : y = y' := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hy, hy', hd⟩ := t2_separation hn
  obtain ⟨P, hp, hpy, hpu⟩ := rz_basis hu hy
  obtain ⟨Q, hq', hqy, hqv⟩ := rz_basis hv hy'
  obtain ⟨A, ha, ea, hxa⟩ := transfer_point hf hg h hp hpy
  obtain ⟨B, hb, eb, hxb⟩ := transfer_point hf hg h' hq' hqy
  have dis := transfer hf hg (closed_rz hp) (closed_rz hq') ea eb
    (hd.mono (interior_subset.trans hpu) (interior_subset.trans hqv))
  exact Set.disjoint_left.mp (separate hq ha hb dis) hxa hxb

theorem lift_exists [T35Space Y] [T1Space Z]
    (hq : ∀ V : Set X, IsCozeroSet V → Dense V → IsCStarEmbedded V)
    (hf : IsZIrreducible f) (hg : IsZIrreducible g) :
    ∃ h : X → Y, Continuous h ∧ f ∘ h = g := by
  choose h hh using link_exists hf hg
  refine ⟨h, continuous_iff_isClosed.mpr fun C hc ↦ ?_, funext fun x ↦ (hh x).1⟩
  apply isClosed_of_closure_subset
  intro x hx
  suffices ∃ y ∈ C, Linked f g x y by
    obtain ⟨y, hy, hxy⟩ := this
    change h x ∈ C
    rwa [link_unique hq hf hg (hh x) hxy]
  refine link_meets hf hc fun U hu hx' ↦ ?_
  have hs : U ∩ h ⁻¹' C ⊆ g ⁻¹' (f '' (C ∩ closure (f ⁻¹' sharp g U))) := by
    intro d hd
    exact ⟨h d, ⟨hd.2, (hh d).2 U hu hd.1⟩, (hh d).1⟩
  apply closure_minimal hs ((hf.1.2.1 _ (hc.inter isClosed_closure)).preimage hg.1.1)
  refine mem_closure_iff.mpr fun V hv hv' ↦ ?_
  obtain ⟨d, ⟨hdv, hdu⟩, hdc⟩ := mem_closure_iff.mp hx (V ∩ U) (hv.inter hu) ⟨hv', hx'⟩
  exact ⟨d, hdv, hdu, hdc⟩

end TopologyByExample.OpenProblems.Resolved.QuasiFLift
