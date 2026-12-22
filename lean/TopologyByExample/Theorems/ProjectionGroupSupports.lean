/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupMatches
public import TopologyByExample.Theorems.ProjectionGroupOrbits
import all TopologyByExample.Theorems.ProjectionGroupMatches
import TopologyByExample.Theorems.SparseTwin042
public import Mathlib.Data.Set.SymmDiff
import Mathlib.Tactic.TypeStar

/-!
# The group of a sum of two rigid spaces

Read each homeomorphism via the points of the left summand that it sends
across. These sets are precisely the clopens of the left summand matching
clopens of the right. Under commutation they form an ideal of the clopen
algebra, with composition inducing symmetric difference. For rigid summands
this gives the full group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped symmDiff

namespace TopologyByExample.IndependentProjection

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Points of the left summand sent across by a map of the sum. -/
@[expose] def leftSupport (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : Set X :=
  (h ∘ Sum.inl) ⁻¹' range Sum.inr

/-- Clopen subsets of the first space homeomorphic to clopen subsets of the second. -/
@[expose] def matchingClopens (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    Set (Set X) := {U | IsClopen U ∧ ∃ V : Set Y, IsClopen V ∧ Nonempty (U ≃ₜ V)}

/-- Each support is a clopen set. -/
theorem leftSupport_clopen (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : IsClopen (leftSupport h) :=
  isClopen_range_inr.preimage (h.continuous.comp continuous_inl)

private theorem shrink_support (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) {U : Set X}
    (hu : IsClopen U) (hs : U ⊆ leftSupport h) :
    ∃ k : (X ⊕ Y) ≃ₜ (X ⊕ Y), leftSupport k = U := by
  let A := (Sum.inl : X → X ⊕ Y) '' U
  have ha : IsClopen A := ⟨isClosedMap_inl _ hu.isClosed, isOpenMap_inl _ hu.isOpen⟩
  have hr (z) (hz : z ∈ A) : h z ∈ range Sum.inr := by
    obtain ⟨x, hx, rfl⟩ := hz
    exact hs hx
  have hd (z) (hz : z ∈ A) : h z ∉ A := by
    rintro ⟨_, _, e⟩
    obtain ⟨y, ey⟩ := hr z hz
    exact Sum.inl_ne_inr (e.trans ey.symm)
  refine ⟨clopenSwap h A ha hd, ?_⟩
  ext x
  change clopenSwap h A ha hd (Sum.inl x) ∈ range Sum.inr ↔ x ∈ U
  by_cases hx : x ∈ U
  · have hm : Sum.inl x ∈ A := mem_image_of_mem _ hx
    rw [clopenSwap_apply_of_mem _ _ _ _ hm]
    exact iff_of_true (hr _ hm) hx
  have hn : Sum.inl x ∉ A := fun hm ↦ hx (Sum.inl_injective.mem_set_image.mp hm)
  have hn' : h.symm (Sum.inl x) ∉ A := fun hm ↦ by simpa using hr _ hm
  rw [clopenSwap_apply_of_not_mem _ _ _ _ hn hn']
  simp [hx]

/-- Every support matches a clopen on the other side, and all such matches occur. -/
theorem range_leftSupport (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    range (leftSupport (X := X) (Y := Y)) = matchingClopens X Y := by
  ext U
  constructor
  · rintro ⟨h, rfl⟩
    let i : leftSupport h → X ⊕ Y := h ∘ Sum.inl ∘ Subtype.val
    have hi : IsEmbedding i :=
      h.isEmbedding.comp (IsEmbedding.inl.comp IsEmbedding.subtypeVal)
    have hs : range i ⊆ range Sum.inr := by
      rintro _ ⟨x, rfl⟩
      exact x.property
    have hu := leftSupport_clopen h
    have hc : IsClopen (range i) := by
      rw [show i = h ∘ Sum.inl ∘ Subtype.val from rfl, range_comp, range_comp, Subtype.range_val]
      exact ⟨h.isClosedMap _ (isClosedMap_inl _ hu.isClosed),
        h.isOpenMap _ (isOpenMap_inl _ hu.isOpen)⟩
    exact ⟨hu, _, hc.preimage continuous_inr,
      ⟨hi.toHomeomorph.trans (IsEmbedding.inr.homeomorphOfSubsetRange hs).symm⟩⟩
  rintro ⟨hu, V, hv, ⟨e⟩⟩
  obtain ⟨h, he⟩ := swap_matching_clopens hu hv e
  exact shrink_support h hu fun x hx ↦ ⟨_, (he ⟨x, hx⟩).symm⟩

/-- Matching is inherited by clopen subsets. -/
theorem matchingClopens_mono {U V : Set X} (hu : IsClopen U) (hv : V ∈ matchingClopens X Y)
    (hs : U ⊆ V) : U ∈ matchingClopens X Y := by
  rw [← range_leftSupport] at hv ⊢
  obtain ⟨h, rfl⟩ := hv
  exact shrink_support h hu hs

section Abelian

variable [AbelianHomeomorphismGroup (X ⊕ Y)]

/-- In the abelian case composition of homeomorphisms acts on left supports
by symmetric difference. -/
theorem leftSupport_mul (f g : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    leftSupport (f * g) = leftSupport f ∆ leftSupport g := by
  ext x
  rw [mem_symmDiff]
  by_cases hm : ∃ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), x ∈ leftSupport h
  · obtain ⟨h, hh⟩ := hm
    have hr : h (Sum.inl x) ∈ range Sum.inr := hh
    have hn : h (Sum.inl x) ∉ range Sum.inl := by
      rw [← mem_compl_iff, compl_range_inl]
      exact hr
    let z : X ⊕ Y := Sum.inl x
    have pair := orbit_pair_of_abelian isClopen_range_inl h (mem_range_self x) hn
    have ne : z ≠ h z := fun e ↦ hn (e ▸ (show z ∈ range Sum.inl from mem_range_self x))
    have act (k : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
        (k z = z ∧ k (h z) = h z) ∨ (k z = h z ∧ k (h z) = z) := by
      rcases pair k with e | e <;> rcases pair (h.trans k) with d | d
      · exact (ne (k.injective (e.trans d.symm))).elim
      · exact Or.inl ⟨e, d⟩
      · exact Or.inr ⟨e, d⟩
      exact (ne (k.injective (e.trans d.symm))).elim
    have hr' : z ∉ range Sum.inr := by simp [z]
    have hm' : h z ∈ range Sum.inr := hr
    have mem (k : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : x ∈ leftSupport k ↔ k z ∈ range Sum.inr := Iff.rfl
    simp only [mem, Homeomorph.mul_apply]
    rcases act f with ⟨ef, df⟩ | ⟨ef, df⟩ <;> rcases act g with ⟨eg, _⟩ | ⟨eg, _⟩ <;>
      simp [eg, ef, df, hr', hm']
  have hn := not_exists.mp hm
  simp [hn]

/-- For abelian sums matching clopens also form a family closed under finite unions. -/
theorem matchingClopens_union {U V : Set X} (hu : U ∈ matchingClopens X Y)
    (hv : V ∈ matchingClopens X Y) : U ∪ V ∈ matchingClopens X Y := by
  have hw : V \ U ∈ matchingClopens X Y := matchingClopens_mono
    (hv.1.diff hu.1) hv sdiff_subset
  rw [← range_leftSupport] at hu hw ⊢
  obtain ⟨f, hf⟩ := hu
  obtain ⟨g, hg⟩ := hw
  refine ⟨f * g, ?_⟩
  rw [leftSupport_mul, hf, hg]
  ext x
  simp only [mem_symmDiff, mem_sdiff, mem_union]
  tauto

/-- The kernel of the support map is exactly the product of the summand groups. -/
theorem leftSupport_eq_empty_iff (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    leftSupport h = ∅ ↔ ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), h = f.sumCongr g := by
  constructor
  · intro he
    have stays (z) (hz : z ∈ range (Sum.inl : X → X ⊕ Y)) : h z ∈ range Sum.inl := by
      obtain ⟨x, rfl⟩ := hz
      by_contra hn
      have hm : x ∈ leftSupport h := by
        change h (Sum.inl x) ∈ range Sum.inr
        rw [← compl_range_inl]
        exact hn
      simp [he] at hm
    have sq := (fixedCrossings_of_abelian isClopen_range_inl).square isClopen_range_inl h
    exact exists_sumCongr_of_preserves h fun z ↦
      ⟨fun hz ↦ (sq z).mp (stays _ hz), stays z⟩
  rintro ⟨f, g, rfl⟩
  ext x
  change Sum.inl (f x) ∈ range (Sum.inr : Y → X ⊕ Y) ↔ _
  simp

end Abelian

/-- For two rigid summands the left support is faithful. -/
theorem leftSupport_injective [RigidSpace X] [RigidSpace Y] :
    Injective (leftSupport (X := X) (Y := Y)) := by
  have : AbelianHomeomorphismGroup (X ⊕ Y) := abelianHomeomorphismGroup_sum_of_rigid
  intro h k e
  have hempty : leftSupport (h * k) = ∅ := by
    rw [leftSupport_mul, e, symmDiff_self]
    rfl
  obtain ⟨f, g, he⟩ := (leftSupport_eq_empty_iff _).mp hempty
  rw [RigidSpace.out f, RigidSpace.out g] at he
  have hk : h * k = 1 := by
    rw [he]
    ext z
    cases z <;> rfl
  calc
    h = h * (k ^ 2) := by rw [square_eq_one_of_rigid, mul_one]
    _ = k := by rw [pow_two, ← mul_assoc, hk, one_mul]

/-- The full group of a sum of rigid spaces is the ideal of matching clopens
of the first summand under symmetric difference. -/
theorem rigid_sum_supports (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [RigidSpace X] [RigidSpace Y] :
    Injective (leftSupport (X := X) (Y := Y)) ∧
      range (leftSupport (X := X) (Y := Y)) = matchingClopens X Y ∧
      ∀ f g : (X ⊕ Y) ≃ₜ (X ⊕ Y), leftSupport (f * g) = leftSupport f ∆ leftSupport g := by
  have : AbelianHomeomorphismGroup (X ⊕ Y) := abelianHomeomorphismGroup_sum_of_rigid
  exact ⟨leftSupport_injective, range_leftSupport X Y, leftSupport_mul⟩

end TopologyByExample.IndependentProjection
