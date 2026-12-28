/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Dense realcompact subspaces of boxes are closed under countable interpolation

In a product of subspaces of the line, the closure of an open set depends
on countably many coordinates. This uses the countable chain condition.
Density therefore shows that each continuous real function on the subspace
is determined by countably many coordinates. For a realcompact subspace,
simultaneous interpolation on every countable set of coordinates then
forces membership.

This is the product case of the placement argument used by
F. Casarrubias-Segura, Topology Proceedings 24 (1999), Proposition 2.3.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpReal

variable {X Y : Type} [TopologicalSpace Y] {J : X → Set ℝ}

/-- Membership in an open set forces the whole fibre on countably many chosen coordinates
  to lie in its closure. -/
public theorem support_open {U : Set (∀ x, J x)} (hU : IsOpen U) :
    ∃ D : Set X, D.Countable ∧ ∀ z ∈ U, ∀ w, (∀ x ∈ D, z x = w x) → w ∈ closure U := by
  classical
  let H := ∀ x, J x
  let P := {p : Finset X × Set H // IsOpen p.2 ∧
    ∀ z ∈ p.2, ∀ w : H, (∀ x ∈ p.1, z x = w x) → w ∈ p.2}
  let O (p : P) := p.val.2
  have hb : ∀ V, IsOpen V → ∀ z ∈ V, ∃ p, z ∈ O p ∧ O p ⊆ V := by
    intro V hv z hz
    obtain ⟨F, A, ha, hf⟩ := isOpen_pi_iff.mp hv z hz
    refine ⟨⟨(F, (F : Set X).pi A), isOpen_set_pi F.finite_toSet (fun x hx ↦ (ha x hx).1),
      fun u hu v he x hx ↦ ?_⟩, fun x hx ↦ (ha x hx).2, fun _ h ↦ hf h⟩
    exact (he x hx) ▸ hu x hx
  obtain ⟨s, hs⟩ := NormalDense.closure_code ccc_pi_of_separable
    (fun p ↦ p.property.1) hb hU
  let D := ⋃ n, (s n).elim ∅ fun p ↦ (p.val.1 : Set X)
  have hc : D.Countable := countable_iUnion fun n ↦ by
    cases s n with
    | none => exact countable_empty
    | some p => exact p.val.1.countable_toSet
  refine ⟨D, hc, fun z hz w hw ↦ ?_⟩
  let T (v : H) (x : X) := if x ∈ D then v x else w x
  have ht : Continuous T := by
    refine continuous_pi fun x ↦ ?_
    by_cases h : x ∈ D
    · simp only [T, ite_eq_left h]
      exact continuous_apply x
    · simp only [T, ite_eq_right h]
      exact continuous_const
  let V := ⋃ n, (s n).elim ∅ O
  have hv : MapsTo T V V := by
    intro v h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    refine mem_iUnion.mpr ⟨n, ?_⟩
    cases he : s n with
    | none => rw [he] at hn; exact hn
    | some p =>
      rw [he] at hn
      refine p.property.2 v hn _ fun x hx ↦ ?_
      have hxD : x ∈ D := mem_iUnion.mpr ⟨n, by rw [he]; exact hx⟩
      exact (ite_eq_left hxD).symm
  have he : T z = w := by
    funext x
    by_cases h : x ∈ D
    · exact (ite_eq_left h).trans (hw x h)
    · exact ite_eq_right h
  rw [← hs]
  have hz' : z ∈ closure V := hs.symm ▸ subset_closure hz
  exact (closure_mono (image_subset_iff.mpr hv))
    (image_closure_subset_closure_image ht ⟨z, hz', he⟩)

private theorem support {i : Y → ∀ x, J x} (hi : IsDenseInducing i) (u : C(Y, ℝ)) :
    ∃ D : Set X, D.Countable ∧ ∀ a b, (∀ x ∈ D, i a x = i b x) → u a = u b := by
  have test (r : ℚ) : ∃ D : Set X, D.Countable ∧
      ∀ a b, u a < r → (∀ x ∈ D, i a x = i b x) → u b ≤ r := by
    obtain ⟨U, ho, he⟩ := hi.isInducing.isOpen_iff.mp
      (show IsOpen (u ⁻¹' Iio (r : ℝ)) from isOpen_Iio.preimage u.continuous)
    obtain ⟨D, hc, hD⟩ := support_open ho
    refine ⟨D, hc, fun a b ha hab ↦ ?_⟩
    have hau : i a ∈ U := show a ∈ i ⁻¹' U by rw [he]; exact ha
    have hb : b ∈ closure (i ⁻¹' U) := by
      rw [hi.isInducing.closure_eq_preimage_closure_image]
      exact closure_minimal (hi.dense.subset_closure_image_preimage_of_isOpen ho)
        isClosed_closure (hD _ hau _ hab)
    rw [he] at hb
    exact closure_minimal (preimage_mono Iio_subset_Iic_self)
      (isClosed_Iic.preimage u.continuous) hb
  choose D hc hD using test
  let E := ⋃ r, D r
  have le (a b) (he : ∀ x ∈ E, i a x = i b x) : u b ≤ u a := by
    by_contra! h
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
    exact hr'.not_ge (hD r a b hr fun x hx ↦ he x (mem_iUnion.mpr ⟨r, hx⟩))
  exact ⟨E, countable_iUnion hc, fun a b h ↦ le_antisymm (le b a fun x hx ↦ (h x hx).symm)
    (le a b h)⟩

/-- A point realizing all its countable projections belongs to the dense
realcompact subspace itself. -/
public theorem interpolate [RealcompactSpace Y] {i : Y → ∀ x, J x} (hi : IsDenseInducing i)
    (z : ∀ x, J x) (hz : ∀ D : Set X, D.Countable → ∃ y, ∀ x ∈ D, i y x = z x) :
    ∃ y, i y = z := by
  classical
  choose D hc hD using support hi
  choose y hy using fun u ↦ hz (D u) (hc u)
  let v (u : C(Y, ℝ)) := u (y u)
  have hcl : v ∈ closure (range (realEvaluation (X := Y))) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨F, A, ha, hf⟩ := isOpen_pi_iff.mp ho v hu
    obtain ⟨w, hw⟩ := hz _ (F.countable_toSet.biUnion fun u _ ↦ hc u)
    refine ⟨realEvaluation w, hf fun u h ↦ ?_, mem_range_self w⟩
    have he : u w = u (y u) := hD u w (y u) fun x hx ↦
      (hw x (mem_biUnion h hx)).trans (hy u x hx).symm
    change u w ∈ A u
    rw [he]
    exact (ha u h).2
  rw [RealcompactSpace.isClosedEmbedding_realEvaluation.isClosed_range.closure_eq] at hcl
  obtain ⟨w, hw⟩ := hcl
  refine ⟨w, funext fun x ↦ Subtype.ext ?_⟩
  let u : C(Y, ℝ) := ⟨fun a ↦ (i a x).val,
    continuous_subtypeVal.comp ((continuous_apply x).comp hi.continuous)⟩
  obtain ⟨b, hb⟩ := hz _ ((hc u).insert x)
  have he : u (y u) = u b := hD u _ _ fun t ht ↦
    (hy u t ht).trans (hb t (mem_insert_of_mem _ ht)).symm
  exact (congrFun hw u).trans (he.trans (congrArg Subtype.val (hb x (mem_insert _ _))))

end TopologyByExample.OpenProblems.Resolved.CpReal
