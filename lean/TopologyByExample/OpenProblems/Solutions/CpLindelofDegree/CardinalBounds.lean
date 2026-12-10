/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactTightPiWeight
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Infinite cardinal bounds for covers

An open cover of a product of a space with a compact set is reduced first to finite
subcovers of individual compact fibres. The Lindelöf degree of the space bounds the
number of fibres whose open neighborhoods suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

/-- An infinite cardinal bounding the sizes of the chosen families. -/
abbrev Bound := {κ : Cardinal.{0} // ℵ₀ ≤ κ}
variable (κ : Bound)

/-- The given set has cardinality at most the indicated bound. -/
def Small {α : Type} (S : Set α) : Prop := #S ≤ κ.val

/-- A countable set satisfies every infinite cardinal bound. -/
theorem Small.of_countable {α : Type} {S : Set α} (h : S.Countable) : Small κ S :=
  (le_aleph0_iff_set_countable.mpr h).trans κ.property

/-- Images preserve the cardinal bound. -/
theorem Small.image {α β : Type} {S : Set α} (h : Small κ S) (f : α → β) :
    Small κ (f '' S) := mk_image_le.trans h

/-- A union satisfies the bound when both the index set and each member do. -/
theorem Small.iUnion {ι α : Type} (F : ι → Set α) (H : #ι ≤ κ.val)
    (h : ∀ i, Small κ (F i)) : Small κ (⋃ i, F i) :=
  (mk_iUnion_le F).trans ((mul_le_mul' H (ciSup_le' h)).trans (mul_eq_self κ.prop).le)

/-- A union of two sets satisfying the bound satisfies it too. -/
theorem Small.union {α : Type} {S T : Set α} (hs : Small κ S) (ht : Small κ T) :
    Small κ (S ∪ T) :=
  (mk_union_le S T).trans ((add_le_add hs ht).trans (add_eq_self κ.prop).le)

/-- Images of pairs of elements from bounded families satisfy the same bound. -/
theorem Small.image2 {α β γ : Type} {S : Set α} {T : Set β} (hs : Small κ S) (ht : Small κ T)
    (f : α → β → γ) : Small κ (image2 f S T) := by
  have eq : Set.image2 f S T = ⋃ a : S, f a.val '' T := by ext; simp [mem_image2]
  rw [eq]
  exact Small.iUnion κ _ hs (fun a => Small.image κ ht (f a.val))

/-- Inverse images under an injection preserve the bound. -/
theorem Small.preimage_inj {α β : Type} {S : Set β} (hs : Small κ S) (f : α → β)
    (hf : Function.Injective f) : Small κ (f ⁻¹' S) :=
  (mk_le_of_injective (f := fun x : (f ⁻¹' S) => (⟨f x.val, x.property⟩ : S))
    (fun _ _ e => Subtype.ext (hf (congrArg Subtype.val e)))).trans hs

/-- Select a subcover from an indexed open cover using the Lindelöf degree. -/
theorem index_cover {X J : Type} [TopologicalSpace X] (hd : topLindelofDegree X ≤ κ.val)
    (U : J → Set X) (ho : ∀ j, IsOpen (U j)) (hc : Set.univ ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ⊆ ⋃ j ∈ S, U j := by
  classical
  obtain ⟨V, hv, hs, hcV⟩ :=
    Solutions.TbeOp0521.exists_subcover_le_topLindelofDegree
    (range U) (fun _ ⟨j, hj⟩ => hj ▸ ho j)
    (by simpa only [sUnion_range] using eq_univ_of_univ_subset hc)
  choose r hr using (fun v : V => hv v.property)
  refine ⟨range r, mk_range_le.trans (hs.trans hd), ?_⟩
  intro x _
  have hmem : x ∈ ⋃₀ V := hcV ▸ mem_univ x
  obtain ⟨v, hv, hx⟩ := hmem
  exact mem_iUnion₂.mpr ⟨r ⟨v, hv⟩, mem_range_self _, (hr ⟨v, hv⟩).symm ▸ hx⟩

/-- A compact factor preserves an infinite bound on open subcovers. -/
theorem product_cover {X Y J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hd : topLindelofDegree X ≤ κ.val) (K : Set Y) (hK : IsCompact K)
    (U : J → Set (X × Y)) (ho : ∀ j, IsOpen (U j)) (hc : (univ : Set X) ×ˢ K ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ×ˢ K ⊆ ⋃ j ∈ S, U j := by
  classical
  have select (x : X) : ∃ (F : Finset J) (V : Set X), IsOpen V ∧ x ∈ V ∧
      V ×ˢ K ⊆ ⋃ j ∈ F, U j := by
    have comp : IsCompact ({x} ×ˢ K) := isCompact_singleton.prod hK
    obtain ⟨F, hF⟩ := comp.elim_finite_subcover U ho (fun p hp => hc ⟨trivial, hp.2⟩)
    obtain ⟨V, W, hV, -, hx, hw, hVW⟩ := generalized_tube_lemma isCompact_singleton hK
      (isOpen_iUnion fun j => isOpen_iUnion fun _ => ho j) hF
    exact ⟨F, V, hV, hx rfl, fun p hp => hVW ⟨hp.1, hw hp.2⟩⟩
  choose F V hV hx hcov using select
  obtain ⟨S, hs, hS⟩ := index_cover κ hd V hV (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x : S, (F x.val : Set J), Small.iUnion κ _ hs (fun x =>
    Small.of_countable κ (F x.val).finite_toSet.countable), ?_⟩
  rintro ⟨x, y⟩ ⟨-, hy⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  obtain ⟨j, hj, hxy⟩ := mem_iUnion₂.mp (hcov z (show (x, y) ∈ V z ×ˢ K from ⟨hxz, hy⟩))
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨⟨z, hz⟩, hj⟩, hxy⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
