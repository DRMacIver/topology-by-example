/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Triangles

/-!
# Removing a triangle without disconnecting the dual graph

A collection of triangles attached to the rest only through a boundary triangle
must contain a boundary triangle of its own that is also exposed in the full
complex. Otherwise its boundary, of size at least three, would have to fit
inside the three edges of the attaching triangle, one of which is already
exposed. Descending through cuts gives a removable triangle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} [DecidableEq V] {A B D : Finset (Finset V)} {p t : Finset V}

/-- A triangle incident with an exposed edge. -/
def OnRim (B : Finset (Finset V)) (t : Finset V) : Prop :=
  ∃ e ⊆ t, Exposed B e

omit [DecidableEq V] in
private theorem split_avoiding (h : ¬DualConnected B) (p : Finset V) :
    ∃ A ⊆ B, A.Nonempty ∧ Saturated A B ∧ p ∉ A := by
  classical
  unfold DualConnected at h
  push Not at h
  obtain ⟨A, hAB, hA, hs, hne⟩ := h
  by_cases hp : p ∈ A
  · refine ⟨B \ A, sdiff_subset, sdiff_nonempty.mpr ?_, hs.compl, ?_⟩
    · exact fun hBA ↦ hne (Subset.antisymm hAB hBA)
    · exact fun hm ↦ (mem_sdiff.mp hm).2 hp
  · exact ⟨A, hAB, hA, hs, hp⟩

private theorem cut_side_subset (hc : DualConnected B)
    (hs : Saturated A (B.erase p)) (ht : t ∈ A) (htB : t ∈ B)
    (hD : D ⊆ B.erase t) (hsep : Saturated D (B.erase t)) (hp : p ∉ D) : D ⊂ A := by
  have htD : t ∉ D := fun h ↦ notMem_erase _ _ (hD h)
  refine Finset.ssubset_iff_subset_ne.mpr ⟨?_, fun he ↦ htD (he.symm ▸ ht)⟩
  by_contra h
  have hne := sdiff_nonempty.mpr h
  have hsub : D \ A ⊆ B := Subset.trans sdiff_subset (Subset.trans hD (erase_subset _ _))
  have heq : D \ A = B := by
    apply hc _ hsub hne
    intro x hx y hy e he hex hey
    obtain ⟨hxD, hxA⟩ := mem_sdiff.mp hx
    have hxB := (mem_erase.mp (hD hxD)).2
    have hx' := mem_erase.mpr ⟨ne_of_mem_of_not_mem hxD hp, hxB⟩
    have hyA : y ∉ A := fun hy' ↦ hxA (hs _ hy' _ hx' _ he hey hex)
    exact mem_sdiff.mpr ⟨hsep _ hxD _ (mem_erase.mpr
      ⟨(ne_of_mem_of_not_mem ht hyA).symm, hy⟩) _ he hex hey, hyA⟩
  exact htD (mem_sdiff.mp (heq.symm ▸ htB)).1

variable [Finite V]

private theorem exposed_in_side (hT : Triangles B) (hthin : Thin B) (hc : DualConnected B)
    (hsize : ∀ D ⊆ B, (∃ e, Exposed D e) → 3 ≤ #(rim D))
    (hp : p ∈ B) (hp' : OnRim B p) (hAB : A ⊆ B) (hA : A.Nonempty)
    (hs : Saturated A (B.erase p)) : ∃ t ∈ A, OnRim B t := by
  by_cases hpA : p ∈ A
  · exact ⟨p, hpA, hp'⟩
  obtain ⟨t, ht, s, hsb, e, he, het, hes, hs'⟩ :=
    hc.cross hAB hA (fun h ↦ hpA (h.symm ▸ hp))
  have hcard := hsize _ hAB ⟨e, hthin.exposed_of_cross hAB he ht het hsb hes hs'⟩
  by_contra! hnone
  have hsub : rim A ⊆ p.powersetCard 2 := by
    intro f hf
    have hfa := mem_rim.mp hf
    obtain ⟨r, hr, hfr⟩ := hfa.exists
    refine mem_powersetCard.mpr ⟨?_, hfa.1⟩
    by_contra hfp
    apply hnone r hr
    refine ⟨f, hfr, exposed_of_unique hfa.1 (hAB hr) hfr ?_⟩
    intro u hu hfu
    have hne : u ≠ p := fun h ↦ hfp (h ▸ hfu)
    exact hfa.unique (hs _ hr _ (mem_erase.mpr ⟨hne, hu⟩) _ hfa.1 hfr hfu) hfu hr hfr
  have heq : rim A = p.powersetCard 2 :=
    eq_of_subset_of_card_le hsub (by rw [card_powersetCard, hT _ hp]; exact hcard)
  obtain ⟨g, hgp, hg⟩ := hp'
  have hga : g ∈ rim A := heq.symm ▸ mem_powersetCard.mpr ⟨hgp, hg.1⟩
  obtain ⟨r, hr, hgr⟩ := (mem_rim.mp hga).exists
  exact hpA ((hg.unique (hAB hr) hgr hp hgp) ▸ hr)

private theorem prune_side (hT : Triangles B) (hthin : Thin B) (hc : DualConnected B)
    (hsize : ∀ D ⊆ B, (∃ e, Exposed D e) → 3 ≤ #(rim D))
    (hp : p ∈ B) (hp' : OnRim B p) (hAB : A ⊆ B) (hA : A.Nonempty)
    (hs : Saturated A (B.erase p)) :
    ∃ t ∈ B, OnRim B t ∧ DualConnected (B.erase t) := by
  induction A using Finset.strongInductionOn generalizing p with
  | _ A ih =>
    obtain ⟨t, ht, ht'⟩ := exposed_in_side hT hthin hc hsize hp hp' hAB hA hs
    by_cases hgood : DualConnected (B.erase t)
    · exact ⟨t, hAB ht, ht', hgood⟩
    obtain ⟨D, hD, hne, hsep, hnp⟩ := split_avoiding hgood p
    exact ih D (cut_side_subset hc hs ht (hAB ht) hD hsep hnp) (hAB ht) ht'
      (Subset.trans hD (erase_subset _ _)) hne hsep

/-- There is a boundary triangle that may be removed while preserving
connectivity across edges. The boundary-size condition is automatic when every
vertex on an exposed edge lies on another exposed edge. -/
theorem exists_removable_of_size (hT : Triangles B) (hthin : Thin B) (hc : DualConnected B)
    (hsize : ∀ D ⊆ B, (∃ e, Exposed D e) → 3 ≤ #(rim D))
    (hb : ∃ e, Exposed B e) :
    ∃ t ∈ B, OnRim B t ∧ DualConnected (B.erase t) := by
  obtain ⟨e, he⟩ := hb
  obtain ⟨p, hp, hep⟩ := he.exists
  exact prune_side hT hthin hc hsize hp ⟨e, hep, he⟩ (Subset.refl B)
    ⟨p, hp⟩ (fun _ _ _ hs _ _ _ _ ↦ (mem_erase.mp hs).2)

end Surface

end TopologyByExample.PL
