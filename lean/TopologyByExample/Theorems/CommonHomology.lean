/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homology with a common overlap

Over a fixed open set and over each enlargement by a single point,
assume positive homology vanishes. Adding finitely many closed points
then preserves vanishing in degrees at least two by Mayer–Vietoris.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

private theorem common_union {U V : Set E} (hu : IsOpen U) (hv : IsOpen V)
    (n : ℕ) (hU : Subsingleton (SingularHomology ℤ U (n + 2)))
    (hV : Subsingleton (SingularHomology ℤ V (n + 2)))
    (hi : Subsingleton (SingularHomology ℤ (U ∩ V : Set E) (n + 1))) :
    Subsingleton (SingularHomology ℤ (U ∪ V : Set E) (n + 2)) := by
  let i : (U ∪ V : Set E) → E := Subtype.val
  have he : IsEmbedding i := IsEmbedding.subtypeVal
  have hm {S : Set E} (hs : S ⊆ U ∪ V) (k : ℕ) [Subsingleton (SingularHomology ℤ S k)] :
      Subsingleton (SingularHomology ℤ (i ⁻¹' S) k) := by
    have e := he.homeomorphOfSubsetRange (s := S)
      (by rw [show range i = U ∪ V from Subtype.range_val]; exact hs)
    exact (Homeomorph.singularHomologyEquiv ℤ e k).injective.subsingleton
  have hc : i ⁻¹' U ∪ i ⁻¹' V = univ := by
    rw [← preimage_union]
    exact eq_univ_of_forall fun y ↦ y.property
  have h₁ := hm (S := U) subset_union_left (n + 2)
  have h₂ := hm (S := V) subset_union_right (n + 2)
  have h₃ : Subsingleton (SingularHomology ℤ (i ⁻¹' U ∩ i ⁻¹' V : Set ↥(U ∪ V)) (n + 1)) := by
    rw [← preimage_inter]
    exact hm (inter_subset_left.trans subset_union_left) _
  have hz (x : SingularHomology ℤ (U ∪ V : Set E) (n + 2)) : x = 0 := by
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right ℤ (hu.preimage he.continuous)
      (hv.preimage he.continuous) hc (n + 1) x).mp (h₃.elim _ _)
    have h : y = 0 := Prod.ext (h₁.elim _ _) (h₂.elim _ _)
    rw [h, map_zero]
  exact ⟨fun x y ↦ (hz x).trans (hz y).symm⟩

/-- Suppose a space is obtained from an open set by adding finitely many
closed points. If a continuous map has inverse images with trivial positive
homology over that open set and over every enlargement by one point, its
domain has trivial homology above degree one. -/
theorem higher_homology_common {f : E → X} (hf : Continuous f) {O : Set X}
    (hfin : Oᶜ.Finite) (hc : ∀ x ∉ O, IsClosed ({x} : Set X))
    (h : ∀ S : Set X, O ⊆ S → (S \ O).Subsingleton →
      ∀ n : ℕ, Subsingleton (SingularHomology ℤ (f ⁻¹' S) (n + 1))) (n : ℕ) :
    Subsingleton (SingularHomology ℤ E (n + 2)) := by
  have ho (S : Set X) (hs : O ⊆ S) : IsOpen (f ⁻¹' S) := by
    apply IsOpen.preimage hf
    apply isClosed_compl_iff.mp
    have hm : Sᶜ ⊆ Oᶜ := compl_subset_compl.mpr hs
    have hclosed (T : Set X) (ht : T ⊆ Oᶜ) : IsClosed T := by
      simpa using (hfin.subset ht).isClosed_biUnion (f := fun x ↦ ({x} : Set X))
        fun x hx ↦ hc x (ht hx)
    exact hclosed _ hm
  have hb : Subsingleton (SingularHomology ℤ (f ⁻¹' O) (n + 1)) :=
    h O Subset.rfl (by simp) n
  have hv (D : Set X) (hd : D.Finite) :
      Subsingleton (SingularHomology ℤ (f ⁻¹' (O ∪ D)) (n + 2)) := by
    induction D, hd using Set.Finite.induction_on with
    | empty => rw [union_empty]; exact h O Subset.rfl (by simp) (n + 1)
    | @insert x D hx _ ih =>
      have he : O ∪ insert x D = (O ∪ D) ∪ insert x O := by ext; simp
      rw [he, preimage_union]
      refine common_union (ho _ subset_union_left) (ho _ (subset_insert _ _)) _ ih
        (h _ (subset_insert _ _) ?_ _) ?_
      · exact fun _ hy _ hz ↦ (hy.1.resolve_right hy.2).trans (hz.1.resolve_right hz.2).symm
      have hi : (O ∪ D) ∩ insert x O = O := by
        refine subset_antisymm (fun y hy ↦ ?_) (subset_inter subset_union_left (subset_insert _ _))
        rcases hy.2 with hxy | hxy
        · exact hy.1.resolve_right (hxy.symm ▸ hx)
        exact hxy
      rw [← preimage_inter, hi]
      exact hb
  have hu := hv _ hfin
  rw [union_compl_self, preimage_univ] at hu
  exact (Homeomorph.singularHomologyEquiv ℤ (Homeomorph.Set.univ E).symm
    (n + 2)).injective.subsingleton

end TopologyByExample
