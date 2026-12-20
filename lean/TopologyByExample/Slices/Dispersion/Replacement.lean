/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Fixed
public import TopologyByExample.Theorems.ArcConnectedness
import Mathlib.Tactic.TypeStar

/-!
# Replacing points by spaces with full punctured neighbourhoods

The unchanged points have singleton fibres. All sections are embeddings.
Distinct points over a nonisolated site have no disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Pilot

variable {B : Type*}

/-- A space with a prescribed fibre over every point of a base. -/
structure Replacement (F : B → Type*) where
  /-- Site in the original space. -/
  base : B
  /-- Representative of the site. -/
  point : F base

namespace Replacement

variable {F : B → Type*} [TopologicalSpace B] [∀ b, TopologicalSpace (F b)]

/-- An open set is relatively open on each fibre and includes all nearby other fibres. -/
instance : TopologicalSpace (Replacement F) where
  IsOpen U :=
    (∀ b, IsOpen ((mk b) ⁻¹' U)) ∧
      ∀ x ∈ U, ∃ V : Set B, IsOpen V ∧ x.base ∈ V ∧
        ∀ z : Replacement F, z.base ∈ V → z.base ≠ x.base → z ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun b ↦ (hu.1 b).inter (hv.1 b), ?_⟩
    intro x hx
    obtain ⟨s, hs, xs, us⟩ := hu.2 x hx.1
    obtain ⟨t, ht, xt, vt⟩ := hv.2 x hx.2
    exact ⟨s ∩ t, hs.inter ht, ⟨xs, xt⟩, fun z hz ne ↦ ⟨us z hz.1 ne, vt z hz.2 ne⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 b
    · intro x hx
      obtain ⟨s, hs, xs⟩ := mem_sUnion.mp hx
      obtain ⟨t, ht, xt, st⟩ := (hS s hs).2 x xs
      exact ⟨t, ht, xt, fun z hz ne ↦ mem_sUnion.mpr ⟨s, hs, st z hz ne⟩⟩

/-- Extract the full punctured neighbourhood from an open set. -/
theorem collar {U : Set (Replacement F)} (hu : IsOpen U) {x : Replacement F} (hx : x ∈ U) :
    ∃ V : Set B, IsOpen V ∧ x.base ∈ V ∧
      ∀ z : Replacement F, z.base ∈ V → z.base ≠ x.base → z ∈ U :=
  hu.2 _ hx

/-- Insertion of a single fibre is continuous. -/
theorem continuous_mk (b : B) : Continuous (mk (F := F) b) :=
  continuous_def.mpr fun _ h ↦ h.1 b

/-- The projection to the original space is continuous. -/
theorem continuous_base : Continuous (base (F := F)) := by
  rw [continuous_def]
  refine fun U hu ↦ ⟨fun b ↦ ?_, fun _ hx ↦ ⟨U, hu, hx, fun _ h _ ↦ h⟩⟩
  exact hu.preimage (continuous_const (y := b))

/-- An open on one fibre extends by taking the whole complement of the fibre. -/
theorem extend_open [T1Space B] {b : B} {V : Set (F b)} (hv : IsOpen V) :
    IsOpen (mk b '' V ∪ base ⁻¹' {b}ᶜ : Set (Replacement F)) := by
  constructor
  · intro a
    by_cases ha : a = b
    · subst a
      convert hv using 1
      ext z
      simp
    · convert (isOpen_univ : IsOpen (univ : Set (F a))) using 1
      exact Set.eq_univ_of_forall fun z ↦ Or.inr ha
  · intro x _
    by_cases he : x.base = b
    · exact ⟨univ, isOpen_univ, mem_univ _, fun z _ ne ↦ Or.inr (ne ∘ (·.trans he.symm))⟩
    · exact ⟨{b}ᶜ, isOpen_compl_singleton, he, fun _ hz _ ↦ Or.inr hz⟩

/-- The fibre topology is exactly the prescribed one. -/
theorem embedding_mk [T1Space B] (b : B) : IsEmbedding (mk (F := F) b) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩, ?_⟩
  · rw [isOpen_induced_iff]
    constructor
    · intro h
      refine ⟨_, extend_open h, ?_⟩
      ext z
      simp
    · rintro ⟨U, hu, rfl⟩
      exact hu.preimage (continuous_mk b)
  · intro x y h
    cases h
    rfl

omit [TopologicalSpace B] [∀ b, TopologicalSpace (F b)] in
/-- The range of a single fibre inclusion. -/
theorem range_mk (b : B) :
    range (mk (F := F) b) = {x : Replacement F | x.base = b} := by
  ext ⟨a, z⟩
  constructor
  · rintro ⟨y, h⟩
    exact congrArg base h.symm
  · rintro (h : a = b)
    subst a
    exact ⟨z, rfl⟩

/-- An arbitrary choice of representatives. -/
def select (s : ∀ b, F b) (b : B) : Replacement F := ⟨b, s b⟩

/-- Every choice of representatives depends continuously on the base point. -/
theorem continuous_select (s : ∀ b, F b) : Continuous (select s) := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  intro b hb
  obtain ⟨V, hv, h, hV⟩ := collar hu (show select s b ∈ U from hb)
  refine ⟨V, ?_, hv, h⟩
  intro a ha
  by_cases he : a = b
  · exact he.symm ▸ hb
  · exact hV (select s a) ha he

/-- Any section recovers the original space as a subspace. -/
theorem embedding_select (s : ∀ b, F b) : IsEmbedding (select s) :=
  .of_leftInverse (f := base) (fun _ ↦ rfl) continuous_base (continuous_select s)

variable [∀ b, Nonempty (F b)]

/-- The projection is a quotient, since it has a continuous section. -/
theorem quotient_base : IsQuotientMap (base (F := F)) :=
  .of_inverse (continuous_select (fun b ↦ Classical.choice (inferInstance : Nonempty (F b))))
    continuous_base (fun _ ↦ rfl)

/-- The projection is closed even when the inserted spaces are not compact. -/
theorem closed_base : IsClosedMap (base (F := F)) := by
  intro U hu
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro b hb
  have h (x : Replacement F) (hx : x.base = b) : x ∈ Uᶜ := fun e ↦ hb ⟨x, e, hx⟩
  let y : Replacement F := ⟨b, Classical.choice inferInstance⟩
  obtain ⟨V, hv, hy, hV⟩ := collar hu.isOpen_compl (h y rfl)
  refine ⟨V, ?_, hv, hy⟩
  rintro _ ha ⟨x, hx, rfl⟩
  by_cases he : x.base = b
  · exact h x he hx
  · exact hV x ha he hx

/-- No two representatives of a nonisolated point have disjoint neighbourhoods. -/
theorem meet {x y : Replacement F} (h : x.base = y.base) (hn : ¬ IsOpen {x.base})
    {U V : Set (Replacement F)} (hu : IsOpen U) (hv : IsOpen V) (hx : x ∈ U) (hy : y ∈ V) :
    (U ∩ V).Nonempty := by
  obtain ⟨s, hs, xs, us⟩ := collar hu hx
  obtain ⟨t, ht, yt, vt⟩ := collar hv hy
  by_contra hempty
  apply hn
  have he : s ∩ t = {x.base} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨xs, h.symm ▸ yt⟩)
    intro b hb
    by_contra hne
    let z : Replacement F := ⟨b, Classical.choice inferInstance⟩
    exact hempty ⟨z, us z hb.1 hne, vt z hb.2 (fun e ↦ hne (e.trans h.symm))⟩
  exact he ▸ hs.inter ht

/-- The fixed-point property survives simultaneous replacements at nonisolated sites. -/
theorem fixedPoint [T2Space B] (hb : FixedPointProperty B)
    (hi : ∀ b : B, IsOpen {b} → Subsingleton (F b))
    (hf : ∀ b, FixedPointProperty (F b)) : FixedPointProperty (Replacement F) := by
  apply fixedPoint_of_hub quotient_base _ hb
  · intro b
    change FixedPointProperty ↥{x : Replacement F | x.base = b}
    rw [← range_mk]
    exact (TopologyByExample.Homeomorph.fixedPointProperty_iff
      (embedding_mk (F := F) b).toHomeomorph).mp (hf b)
  · intro b
    let a : Replacement F := ⟨b, Classical.choice inferInstance⟩
    refine ⟨a, ?_⟩
    rintro ⟨d, z⟩ (e : d = b) U V hu hv hx ha
    subst d
    by_cases he : IsOpen {b}
    · have eq : mk b z = a := congrArg (mk b) ((hi b he).elim z a.point)
      exact ⟨a, eq ▸ hx, ha⟩
    · exact meet (x := mk b z) (y := a) rfl he hu hv hx ha

end Replacement

end TopologyByExample.Pilot
