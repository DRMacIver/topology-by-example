/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementProfiles
public import TopologyByExample.Theorems.CompactTests

/-!
# Compact tests over the free ultrafilters

If the free heights are bounded, the free part together with successively
more levels of principal points gives an increasing sequence of compact
Hausdorff sets testing closedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- A compact set consisting of principal points is finite. -/
theorem finite_of_principals {K : Set (Space h)} (hk : IsCompact K)
    (hp : ∀ p ∈ K, p.val ∈ principals) : K.Finite := by
  refine hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p h ↦ ?_)
  exact ⟨{p}, isolated (hp p h), inter_eq_self_of_subset_left (singleton_subset_iff.mpr h)⟩

/-- The free ultrafilters together with all points up to a given height. -/
def stage (h : Ultrafilter ℕ → ℕ) (n : ℕ) : Set (Space h) :=
  free h ∪ {p | h p.val ≤ n}

/-- Bounded height on the free part makes each stage compact. -/
theorem compact_stage (hf : (h '' principalsᶜ).Finite) (n : ℕ) :
    IsCompact (stage h n) := by
  rw [compact_iff]
  constructor
  · have ho : (Space.val '' stage h n)ᶜ ⊆ principals := by
      intro p hp
      exact by_contra fun hn ↦ hp ⟨⟨p⟩, .inl hn, rfl⟩
    exact (isOpen_compl_iff.mp (open_principals ho)).isCompact
  refine (hf.union (finite_Iic n)).subset ?_
  rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
  exact hp.imp (fun hx ↦ mem_image_of_mem _ hx) id

/-- Each set of principal ultrafilters with finite level intersections is small. -/
theorem small_of_principals {S : Set (Ultrafilter ℕ)} (hp : S ⊆ principals)
    (hs : ∀ n, {x ∈ S | h x = n}.Finite) : Small h S := by
  refine ⟨hs, (fun x ↦ {x}), fun x hx ↦
    ⟨open_principals (singleton_subset_iff.mpr (hp hx)), rfl⟩, fun y ↦ ?_⟩
  exact (finite_singleton y).subset fun x hx ↦ (show y = x from hx.2).symm

/-- A set with closed trace on every stage is closed. -/
theorem closed_of_stages (hf : (h '' principalsᶜ).Finite) {A : Set (Space h)}
    (ha : ∀ n, IsClosed (A ∩ stage h n)) : IsClosed A := by
  have hk (n) : IsCompact (A ∩ stage h n) :=
    (compact_stage hf n).of_isClosed_subset (ha n) inter_subset_right
  have hr : IsCompact (A ∩ free h) := by
    have he : A ∩ free h = (A ∩ stage h 0) ∩ free h := Set.ext fun _ ↦
      ⟨fun hx ↦ ⟨⟨hx.1, .inl hx.2⟩, hx.2⟩, fun hx ↦ ⟨hx.1.1, hx.2⟩⟩
    exact (compact_free hf).of_isClosed_subset
      (he ▸ (ha 0).inter (compact_free hf).isClosed) inter_subset_right
  rw [← isOpen_compl_iff]
  apply isOpen_iff.mpr
  intro p hp
  have hx : p.val ∈ (Space.val '' (A ∩ free h))ᶜ := by
    rintro ⟨q, hq, he⟩
    exact hp ((show q = p from Space.ext he) ▸ hq.1)
  obtain ⟨_, ⟨T, rfl⟩, hy, ht⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx
    (hr.image continuous_val).isClosed.isOpen_compl
  let C := {v : Ultrafilter ℕ | T ∈ v}
  let S := Space.val '' (A ∩ (Space.val ⁻¹' C))
  have hs : S ⊆ principals := by
    rintro _ ⟨q, ⟨hq, hh⟩, rfl⟩
    exact by_contra fun hn ↦ ht hh ⟨q, ⟨hq, hn⟩, rfl⟩
  have hm : Small h S := by
    refine small_of_principals hs fun n ↦ ?_
    have hi := (hk n).inter_right ((ultrafilter_isClosed_basic T).preimage continuous_val)
    have hfin := finite_of_principals hi (fun q hq ↦ hs ⟨q, ⟨hq.1.1, hq.2⟩, rfl⟩)
    refine (hfin.image Space.val).subset ?_
    rintro _ ⟨⟨q, ⟨hq, hc⟩, rfl⟩, he⟩
    exact ⟨q, ⟨⟨hq, .inr (le_of_eq he)⟩, hc⟩, rfl⟩
  refine ⟨C, ultrafilter_isOpen_basic T, hy, S, hm, ?_, ?_⟩
  · rintro ⟨q, hq, he⟩
    exact hp ((show q = p from Space.ext he) ▸ hq.1)
  exact fun q hq hh ↦ hq.2 ⟨q, ⟨hh, hq.1⟩, rfl⟩

/-- The compact tests are Hausdorff. -/
theorem kOmega (hf : (h '' principalsᶜ).Finite) : CompactTests.KOmega true (Space h) := by
  constructor
  refine ⟨stage h, fun _ _ hn _ hp ↦ hp.imp id (fun hx ↦ le_trans hx hn),
    compact_stage hf, fun _ _ ↦ inferInstance,
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨h p.val, .inr (le_refl (h p.val))⟩, ?_⟩
  intro A ha
  apply closed_of_stages hf
  intro n
  have he : A ∩ stage h n = Subtype.val '' ((Subtype.val : stage h n → _) ⁻¹' A) := by
    ext q
    exact ⟨fun hq ↦ ⟨⟨q, hq.2⟩, hq.1, rfl⟩, by rintro ⟨q, hq, rfl⟩; exact ⟨hq, q.property⟩⟩
  rw [he]
  exact (compact_stage hf n).isClosed.isClosedMap_subtypeVal _ (ha n)

end TopologyByExample.LevelRefinement.Beta
