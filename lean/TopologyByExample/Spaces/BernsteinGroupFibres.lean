/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupCoincidence

/-!
# A dichotomy for countable families of functions

On a closed subset of a second countable space, either countably
many fibres cover the entire set or all functions vary everywhere
on a nonempty closed subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

variable {I X Y : Type} [TopologicalSpace X]

/-- A subset is covered by countably many fibres from the family.
For countable families it suffices to bound the set of fibre values. -/
def Covered (f : I → X → Y) (R : Set X) : Prop :=
  ∃ A : Set Y, A.Countable ∧ ∀ x ∈ R, ∃ i, f i x ∈ A

/-- Delete all basic open patches with countable covers. The remaining
part admits no locally constant restriction of a member of the family. -/
theorem varying_core [SecondCountableTopology X] (f : I → X → Y) {R : Set X}
    (hr : IsClosed R) (hu : ¬Covered f R) :
    ∃ K ⊆ R, IsClosed K ∧ K.Nonempty ∧
      ∀ (i : I) (p : K), ¬∀ᶠ z in 𝓝 p, f i z.val = f i p.val := by
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis X
  let S := {U ∈ B | Covered f (R ∩ U)}
  have hs : S.Countable := hb.mono (fun _ hx ↦ hx.1)
  have : Countable S := hs.to_subtype
  choose A ha hf using fun U : S ↦ U.property.2
  let D := ⋃ U : S, A U
  have hd : D.Countable := countable_iUnion ha
  have hv (x : X) (hx : x ∈ R) (hx' : x ∈ ⋃₀ S) : ∃ i, f i x ∈ D := by
    obtain ⟨U, hU, hm⟩ := mem_sUnion.mp hx'
    obtain ⟨i, hi⟩ := hf ⟨U, hU⟩ x ⟨hx, hm⟩
    exact ⟨i, mem_iUnion.mpr ⟨⟨U, hU⟩, hi⟩⟩
  let K := R \ ⋃₀ S
  have hk : IsClosed K := hr.sdiff (isOpen_sUnion fun U hu ↦ ht.isOpen hu.1)
  have hn : K.Nonempty := by
    by_contra hn
    apply hu
    refine ⟨D, hd, fun x hx ↦ hv x hx ?_⟩
    by_contra hp
    exact hn ⟨x, hx, hp⟩
  refine ⟨K, sdiff_subset, hk, hn, fun i p he ↦ ?_⟩
  obtain ⟨W, hw, hw', hp⟩ := mem_nhds_iff.mp
    (show {z : K | f i z.val = f i p.val} ∈ 𝓝 p from he)
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hw'
  obtain ⟨U, hb', hp', hU⟩ := ht.exists_subset_of_mem_open
    (show p.val ∈ O from hp) hO
  apply p.property.2
  refine mem_sUnion.mpr ⟨U, ⟨hb', insert (f i p.val) D, hd.insert _, ?_⟩, hp'⟩
  rintro x ⟨hx, hx'⟩
  by_cases hm : x ∈ ⋃₀ S
  · obtain ⟨j, hj⟩ := hv x hx hm
    exact ⟨j, mem_insert_of_mem _ hj⟩
  · have e : f i x = f i p.val := hw (show (⟨x, hx, hm⟩ : K) ∈ Subtype.val ⁻¹' O from hU hx')
    exact ⟨i, mem_insert_iff.mpr (Or.inl e)⟩

end TopologyByExample.BernsteinGroup
