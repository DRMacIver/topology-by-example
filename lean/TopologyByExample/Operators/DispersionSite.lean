/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude

/-!
# Preconnected sets crossing a punctured attachment

Suppose a closed copy of a space meets the rest of a space only at two sites.
On deleting the dispersion point, separate the two sites by disjoint open pieces.
For a preconnected set meeting the rest, consider its trace on one piece together
with the corresponding site. This trace is preconnected. Indeed, a separation of
the trace would separate the original set by assigning the rest and the other
piece to the side containing the site. Closedness of the embedding makes this
separation relatively open on the original set.

Total disconnectedness forces each such trace to consist only of its site.
The original set can therefore have at most two points outside the closed rest.
Preconnectedness excludes even those. The same argument applies when there is
only one site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DispersionCycle

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {p : X} {A S : Set Y} {a b : X} {U V : Set X}

private theorem trace_subset_site (hf : IsClosedEmbedding f)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hA : IsClosed A) (hcov : range f ∪ A = univ)
    (hsite : ∀ x ∈ U, f x ∈ A → x = a)
    (hU : IsOpen U) (hV : IsOpen V) (hdisj : U ∩ V = ∅) (hcover : U ∪ V = {p}ᶜ)
    (ha : a ∈ U) (hS : IsPreconnected S) (hmiss : f p ∉ S) (hmeet : (S ∩ A).Nonempty) :
    ∀ x ∈ U, f x ∈ S → x = a := by
  let T := insert a (U ∩ f ⁻¹' S)
  have htu : T ⊆ U := insert_subset ha inter_subset_left
  have htp : T ⊆ ({p}ᶜ : Set X) := hcover ▸ htu.trans subset_union_left
  have hc : IsPreconnected T := by
    intro u v hu hv htv htu' htv'
    wlog hau : a ∈ u generalizing u v
    · have hav := (htv (mem_insert a _)).resolve_left hau
      rw [inter_comm u v]
      exact this v u hv hu (by rwa [union_comm]) htv' htu' hav
    by_contra hsep
    have hout {x : X} (hx : x ∈ T) (hxv : x ∈ v) : x ∉ u :=
      fun hxu ↦ hsep ⟨x, hx, hxu, hxv⟩
    let B := (A ∪ f '' (U ∩ v)ᶜ)ᶜ
    let C := (f '' (V ∪ u)ᶜ)ᶜ
    have hB : IsOpen B :=
      (hA.union (hf.isClosedMap _ (hU.inter hv).isClosed_compl)).isOpen_compl
    have hC : IsOpen C := (hf.isClosedMap _ (hV.union hu).isClosed_compl).isOpen_compl
    have inB {x : X} (hx : x ∈ T) (hxv : x ∈ v) : f x ∈ B := by
      rintro (hxa | ⟨y, hy, hyx⟩)
      · exact hout hx hxv ((hsite x (htu hx) hxa).symm ▸ hau)
      · exact hy (hf.injective hyx ▸ ⟨htu hx, hxv⟩)
    have cov : S ⊆ B ∪ C := by
      intro z hz
      by_cases h : z ∈ f '' (V ∪ u)ᶜ
      · obtain ⟨x, hx, rfl⟩ := h
        have hxp : x ≠ p := fun he ↦ hmiss (he ▸ hz)
        have hxU := (show x ∈ U ∪ V by rw [hcover]; exact hxp).resolve_right
          (fun h ↦ hx (Or.inl h))
        have hxt : x ∈ T := Or.inr ⟨hxU, hz⟩
        exact Or.inl (inB hxt ((htv hxt).resolve_left fun h ↦ hx (Or.inr h)))
      · exact Or.inr h
    have hSB : (S ∩ B).Nonempty := by
      obtain ⟨x, hx, hxv⟩ := htv'
      have hxa : x ≠ a := fun he ↦ hout hx hxv (he.symm ▸ hau)
      exact ⟨f x, (hx.resolve_left hxa).2, inB hx hxv⟩
    obtain ⟨z, hz, hza⟩ := hmeet
    have hzc := (cov hz).resolve_left fun h ↦ h (Or.inl hza)
    obtain ⟨w, hw, hwb, hwc⟩ := hS B C hB hC cov hSB ⟨z, hz, hzc⟩
    have hw' : w ∈ range f ∪ A := hcov.symm ▸ mem_univ w
    obtain ⟨x, rfl⟩ := hw'.resolve_right fun h ↦ hwb (Or.inl h)
    have hx : x ∈ U ∩ v := by_contra fun h ↦ hwb (Or.inr ⟨x, h, rfl⟩)
    refine hwc ⟨x, ?_, rfl⟩
    rintro (hxV | hxu)
    · exact (disjoint_iff_inter_eq_empty.mpr hdisj).le_bot ⟨hx.1, hxV⟩
    · exact hout (Or.inr ⟨hx.1, hw⟩) hx.2 hxu
  exact fun x hxu hxs ↦ hp T htp hc (Or.inr ⟨hxu, hxs⟩) (mem_insert a _)

/-- No finite remainder of a preconnected set can lie outside a closed set it meets. -/
theorem subset_of_finite_remainder [T1Space Y] (hA : IsClosed A)
    (hS : IsPreconnected S) (hmeet : (S ∩ A).Nonempty) (hfin : (S \ A).Finite) : S ⊆ A := by
  intro y hy
  by_contra h
  obtain ⟨x, hx, hxa⟩ := hmeet
  have hcov : S ⊆ Aᶜ ∪ (S \ A)ᶜ := by
    intro z _
    by_cases hz : z ∈ A
    · exact Or.inr fun he ↦ he.2 hz
    · exact Or.inl hz
  obtain ⟨z, hz, hza, hzd⟩ :=
    hS _ _ hA.isOpen_compl hfin.isClosed.isOpen_compl hcov ⟨y, hy, h⟩
      ⟨x, hx, fun he ↦ he.2 hxa⟩
  exact hzd ⟨hz, hza⟩

/-- A preconnected set meeting the rest of a two-site attachment cannot enter
the punctured copy away from its sites if the two sites are separated there. -/
theorem subset_of_meets_attachment [T1Space Y] (hf : IsClosedEmbedding f)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hA : IsClosed A) (hcov : range f ∪ A = univ)
    (hsites : ∀ x, f x ∈ A → x = a ∨ x = b)
    (hU : IsOpen U) (hV : IsOpen V) (hdisj : U ∩ V = ∅) (hcover : U ∪ V = {p}ᶜ)
    (ha : a ∈ U) (hb : b ∈ V) (hS : IsPreconnected S) (hmiss : f p ∉ S)
    (hmeet : (S ∩ A).Nonempty) : S ⊆ A := by
  have hsep := disjoint_left.mp (disjoint_iff_inter_eq_empty.mpr hdisj)
  have hleft : ∀ x ∈ U, f x ∈ A → x = a := by
    intro x hx h
    exact (hsites x h).resolve_right fun he ↦ hsep hx (he.symm ▸ hb)
  have hright : ∀ x ∈ V, f x ∈ A → x = b := by
    intro x hx h
    exact (hsites x h).resolve_left fun he ↦ hsep (he.symm ▸ ha) hx
  refine subset_of_finite_remainder hA hS hmeet (((finite_singleton (f b)).insert (f a)).subset ?_)
  rintro y ⟨hy, hya⟩
  have h : y ∈ range f ∪ A := hcov.symm ▸ mem_univ y
  obtain ⟨x, rfl⟩ := h.resolve_right hya
  have hxp : x ≠ p := fun he ↦ hmiss (he ▸ hy)
  rcases (show x ∈ U ∪ V by rw [hcover]; exact hxp) with hx | hx
  · exact Or.inl (congrArg f (trace_subset_site hf hp hA hcov hleft hU hV hdisj hcover
      ha hS hmiss hmeet x hx hy))
  · exact Or.inr (congrArg f (trace_subset_site hf hp hA hcov hright hV hU
      ((inter_comm V U).trans hdisj) ((union_comm V U).trans hcover) hb hS hmiss hmeet x hx hy))

/-- The one-site version uses the entire punctured copy as a single piece. -/
theorem subset_of_meets_attachment_one [T1Space X] [T1Space Y] (hf : IsClosedEmbedding f)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hA : IsClosed A) (hcov : range f ∪ A = univ)
    (hsite : ∀ x, f x ∈ A → x = a) (ha : a ≠ p)
    (hS : IsPreconnected S) (hmiss : f p ∉ S) (hmeet : (S ∩ A).Nonempty) : S ⊆ A := by
  refine subset_of_finite_remainder hA hS hmeet ((finite_singleton (f a)).subset ?_)
  rintro y ⟨hy, hya⟩
  have h : y ∈ range f ∪ A := hcov.symm ▸ mem_univ y
  obtain ⟨x, rfl⟩ := h.resolve_right hya
  have hxp : x ≠ p := fun he ↦ hmiss (he ▸ hy)
  exact congrArg f (trace_subset_site hf hp hA hcov (fun z _ ↦ hsite z)
    isOpen_compl_singleton isOpen_empty (inter_empty _) (union_empty _) ha hS hmiss hmeet x hxp hy)

end TopologyByExample.DispersionCycle
