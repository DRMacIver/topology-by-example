/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Order.Zorn

/-!
# Network weight of a scattered space

Every network of a scattered space permits the choice of a different
member around each point. Match points to network members, maintaining
the condition that every point of a used member is matched. A point
isolated among the unmatched points allows a further match.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.Cardinals

variable {X : Type*} [TopologicalSpace X] [ScatteredSpace X]

/-- Each point of a scattered space can be assigned a distinct network member
which contains it. -/
theorem IsNetwork.exists_injective_member {N : Set (Set X)} (hn : IsNetwork N) :
    ∃ f : X → N, Function.Injective f ∧ ∀ x, x ∈ (f x).val := by
  let P := {R : Set (N × X) |
    (∀ A x y, (A, x) ∈ R → (A, y) ∈ R → x = y) ∧
    ∀ A x, (A, x) ∈ R → x ∈ A.val ∧ ∀ y ∈ A.val, ∃ B, (B, y) ∈ R}
  have hchain (C : Set (Set (N × X))) (hc : C ⊆ P) (hd : IsChain (· ⊆ ·) C) (_ : C.Nonempty) :
      ∃ R ∈ P, ∀ T ∈ C, T ⊆ R := by
    refine ⟨⋃₀ C, ⟨?_, ?_⟩, fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · intro A x y hx hy
      obtain ⟨R, hr, hx⟩ := mem_sUnion.mp hx
      obtain ⟨S, hs, hy⟩ := mem_sUnion.mp hy
      obtain ⟨T, ht, hrt, hst⟩ := hd.directedOn R hr S hs
      exact (hc ht).1 A x y (hrt hx) (hst hy)
    intro A x hx
    obtain ⟨R, hr, hx⟩ := mem_sUnion.mp hx
    obtain ⟨h, ha⟩ := (hc hr).2 A x hx
    refine ⟨h, fun y hy ↦ ?_⟩
    obtain ⟨B, hb⟩ := ha y hy
    exact ⟨B, subset_sUnion_of_mem hr hb⟩
  have he : ∅ ∈ P := ⟨fun _ _ _ h ↦ h.elim, fun _ _ h ↦ h.elim⟩
  obtain ⟨R, -, ⟨hi, hr⟩, hm⟩ := zorn_subset_nonempty P hchain ∅ he
  have hall : ∀ x : X, ∃ A, (A, x) ∈ R := by
    let S := {x : X | ¬∃ A, (A, x) ∈ R}
    by_contra h
    obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated
      (show S.Nonempty from not_forall.mp h)
    obtain ⟨U, huv, hu, hxu⟩ := mem_nhds_iff.mp hv
    obtain ⟨B, hb, hxb, hbu⟩ := hn x U hu hxu
    let A : N := ⟨B, hb⟩
    have hf (y : X) : (A, y) ∉ R := fun hy ↦ hx ((hr A y hy).2 x hxb)
    have hp : insert (A, x) R ∈ P := by
      constructor
      · rintro C y z (h | hy) (h' | hz)
        · exact congrArg Prod.snd (h.trans h'.symm)
        · cases Prod.mk.inj h with
          | intro h₁ _ => exact (hf z (h₁ ▸ hz)).elim
        · cases Prod.mk.inj h' with
          | intro h₁ _ => exact (hf y (h₁ ▸ hy)).elim
        exact hi C y z hy hz
      rintro C y (h | hy)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
        refine ⟨hxb, fun z hz ↦ ?_⟩
        by_cases h : z ∈ S
        · exact ⟨A, Or.inl (Prod.ext rfl (hs ⟨huv (hbu hz), h⟩))⟩
        obtain ⟨D, hd⟩ := not_not.mp h
        exact ⟨D, Or.inr hd⟩
      refine ⟨(hr C y hy).1, fun z hz ↦ ?_⟩
      obtain ⟨D, hd⟩ := (hr C y hy).2 z hz
      exact ⟨D, Or.inr hd⟩
    exact hf x (hm hp (subset_insert _ _) (mem_insert _ _))
  choose f hf using hall
  exact ⟨f, fun x y h ↦ hi (f y) x y (h ▸ hf x) (hf y), fun x ↦ (hr _ _ (hf x)).1⟩

/-- Network weight is the cardinality, with the usual countable floor. -/
theorem networkWeight_eq_card_of_scattered (X : Type*) [TopologicalSpace X] [ScatteredSpace X] :
    networkWeight X = card X := by
  obtain ⟨_, hn, hc⟩ := exists_network_mk_le_networkWeight X
  obtain ⟨_, hi, -⟩ := hn.exists_injective_member
  exact le_antisymm (networkWeight_le_card X)
    ((card_le_iff (aleph0_le_networkWeight X)).mpr ((mk_le_of_injective hi).trans hc))

/-- Weight of a compact Hausdorff scattered space. -/
theorem weight_eq_card_of_scattered (X : Type*) [TopologicalSpace X] [ScatteredSpace X]
    [CompactSpace X] [T2Space X] : weight X = card X :=
  (Standard.weight_eq_networkWeight_of_compact X).trans (networkWeight_eq_card_of_scattered X)

end TopologyByExample.Cardinals
