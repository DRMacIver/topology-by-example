/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Rows

/-!
# A midpoint separator whose two halves do not separate

Suppose a closed copy of the thin seed has its boundary ports in a closed
discrete dispersion set, and the space outside its open bulk is connected.
An entire high row separates, while either of two dense families of
midpoints may be removed without disconnecting the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

open Conj5ThinSeed

variable {d : StripData} {X : Type*} [TopologicalSpace X]

/-- A countable closed discrete dispersion set has two disjoint subsets
whose complements are connected, but whose union disconnects the space. -/
def FailsUnion (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ K A B : Set X, K.Countable ∧ IsClosed K ∧ IsDiscrete K ∧ IsTotallyDisconnected Kᶜ ∧
    A ⊆ K ∧ B ⊆ K ∧ Disjoint A B ∧ IsConnected Aᶜ ∧ IsConnected Bᶜ ∧ ¬ IsPreconnected (A ∪ B)ᶜ

/-- A copy of the seed with connected exterior and discrete attachment set. -/
structure Sheet (d : StripData) (X : Type*) [TopologicalSpace X] where
  /-- The common core. -/
  D : Set X
  /-- Countability of the core. -/
  countable : D.Countable
  /-- The core is closed. -/
  closed : IsClosed D
  /-- The core is discrete. -/
  discrete : IsDiscrete D
  /-- The core is a dispersion set. -/
  dispersion : IsTotallyDisconnected Dᶜ
  /-- The inclusion of the seed. -/
  j : d.Space → X
  /-- The inclusion is a closed embedding. -/
  embedding : IsClosedEmbedding j
  /-- The seed meets the core exactly at its boundary ports. -/
  ports : ∀ x, j x ∈ D ↔ x ∈ range d.boundaryPort
  /-- Off the core this sheet is open. -/
  bulk : IsOpen (range j \ D)
  /-- The exterior of the open part of this sheet is connected. -/
  exterior : IsConnected (range j \ D)ᶜ

namespace Sheet

variable (s : Sheet d X) (r : HighRow d)

private theorem mid_injective : Injective (s.j ∘ r.mid) := by
  intro k l h
  have e : d.coordinate (r.n, k) = d.coordinate (r.n, l) :=
    congrArg d.projection (s.embedding.injective h)
  exact congrArg Prod.snd (d.coordinate_injective e)

private theorem mid_bulk : range (s.j ∘ r.mid) ⊆ range s.j \ s.D := by
  rintro _ ⟨k, rfl⟩
  exact ⟨mem_range_self _, fun h ↦ r.mid_not_boundary k ((s.ports _).mp h)⟩

private theorem open_above : IsOpen (s.j '' r.above) := by
  obtain ⟨U, hu, he⟩ := s.embedding.isInducing.image_eq_isOpen_inter_range r.open_above
  have hsub : s.j '' r.above ⊆ s.Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    obtain ⟨k, rfl⟩ := (s.ports x).mp h
    exact r.boundary_below k ((r.above_iff _).mp hx).1
  rw [← inter_eq_left.mpr hsub, he, inter_assoc]
  exact hu.inter s.bulk

/-- Removing all the midpoints in one high row separates its upper region
from the boundary ports and the rest of the space. -/
theorem disconnects : ¬ IsPreconnected (range (s.j ∘ r.mid))ᶜ := by
  intro hp
  let U := s.j '' r.above
  let V := (s.j '' r.fromRow)ᶜ
  have hV : IsOpen V := (s.embedding.isClosedMap _ r.closed_fromRow).isOpen_compl
  have hc : (range (s.j ∘ r.mid))ᶜ ⊆ U ∪ V := by
    intro x hx
    by_cases h : x ∈ s.j '' r.fromRow
    · obtain ⟨y, hy, rfl⟩ := h
      refine Or.inl ⟨y, (r.above_iff y).mpr ⟨hy, ?_⟩, rfl⟩
      rintro ⟨k, rfl⟩
      exact hx (mem_range_self k)
    · exact Or.inr h
  obtain ⟨x, hx⟩ := r.nonempty_above
  have hu : ((range (s.j ∘ r.mid))ᶜ ∩ U).Nonempty := by
    refine ⟨s.j x, ?_, x, hx, rfl⟩
    rintro ⟨k, he⟩
    exact ((r.above_iff x).mp hx).2 ⟨k, s.embedding.injective he⟩
  have hv : ((range (s.j ∘ r.mid))ᶜ ∩ V).Nonempty := by
    refine ⟨s.j (d.boundaryPort 0), ?_, ?_⟩
    · exact fun h ↦ (s.mid_bulk r h).2 ((s.ports _).mpr (mem_range_self 0))
    · rintro ⟨y, hy, he⟩
      exact r.boundary_below 0 (s.embedding.injective he ▸ hy)
  obtain ⟨_, _, ⟨y, hy, rfl⟩, hn⟩ := hp U V (s.open_above r) hV hc hu hv
  exact hn ⟨y, ((r.above_iff y).mp hy).1, rfl⟩

private theorem seed_to_complement (S : Set ℕ) (x : ↥(d.thin \ r.removed S)) :
    s.j ⟨x.val, x.property.1⟩ ∈ ((s.j ∘ r.mid) '' S)ᶜ := by
  rintro ⟨k, hk, he⟩
  exact x.property.2 ⟨k, hk, congrArg Subtype.val (s.embedding.injective he)⟩

private theorem hits_exterior {S : Set ℕ} (hs : Survives d (r.removed S))
    {f : X → Bool} (hf : ContinuousOn f ((s.j ∘ r.mid) '' S)ᶜ) (x : X)
    (hx : x ∈ ((s.j ∘ r.mid) '' S)ᶜ) :
    ∃ y ∈ (range s.j \ s.D)ᶜ, f y = f x := by
  by_cases h : x ∈ range s.j
  · obtain ⟨z, rfl⟩ := h
    let g : ↥(d.thin \ r.removed S) → X := fun p ↦ s.j ⟨p.val, p.property.1⟩
    have hg : Continuous g := s.embedding.continuous.comp (continuous_subtypeVal.subtype_mk _)
    have hfg : Continuous (f ∘ g) := hf.comp_continuous hg (s.seed_to_complement r S)
    have hz : z.val ∉ r.removed S := by
      rintro ⟨k, hk, he⟩
      exact hx ⟨k, hk, congrArg s.j (Subtype.ext he)⟩
    have h0 (k : ℕ) : d.port (0, k) ∉ r.removed S :=
      fun h ↦ r.internal ((r.mem_removed _ _ _).mp h).1.symm
    obtain ⟨k, hk⟩ := reaches_boundary (r.countable_removed S) hs h0 hfg
      ⟨z.val, z.property, hz⟩
    exact ⟨s.j (d.boundaryPort k), fun hy ↦ hy.2 ((s.ports _).mpr (mem_range_self k)), hk⟩
  · exact ⟨x, fun hy ↦ h hy.1, rfl⟩

/-- Removing part of a row leaves the whole space connected whenever
enough midpoints survive for the crossing argument. -/
theorem connected {S : Set ℕ} (hs : Survives d (r.removed S)) :
    IsConnected ((s.j ∘ r.mid) '' S)ᶜ := by
  have he : (range s.j \ s.D)ᶜ ⊆ ((s.j ∘ r.mid) '' S)ᶜ :=
    compl_subset_compl.mpr ((image_subset_range _ _).trans (s.mid_bulk r))
  refine ⟨s.exterior.nonempty.mono he, isPreconnected_of_forall_constant ?_⟩
  intro f hf x hx y hy
  obtain ⟨a, ha, hax⟩ := s.hits_exterior r hs hf x hx
  obtain ⟨b, hb, hby⟩ := s.hits_exterior r hs hf y hy
  rw [← hax, ← hby]
  exact (s.exterior.isPreconnected.image f (hf.mono he)).subsingleton
    (mem_image_of_mem f ha) (mem_image_of_mem f hb)

include s in
/-- The ideal property fails on the enlarged dispersion set consisting
of the core together with a single row of midpoints. -/
theorem fails_union : FailsUnion X := by
  obtain ⟨r⟩ := HighRow.exists_row d
  obtain ⟨S, hs, ht⟩ := r.halves
  let m := s.j ∘ r.mid
  have hc : IsClosed (range m) := by
    rw [show m = s.j ∘ r.mid from rfl, range_comp]
    exact s.embedding.isClosedMap _ r.closed
  have hd : IsDiscrete (range m) := by
    rw [show m = s.j ∘ r.mid from rfl, range_comp]
    exact r.discrete.image s.embedding.isInducing
  refine ⟨s.D ∪ range m, m '' S, m '' Sᶜ, s.countable.union (countable_range _),
    s.closed.union hc, s.discrete.union hd s.closed hc,
    fun T hT ↦ s.dispersion T (fun _ h ↦ fun hd' ↦ hT h (Or.inl hd')),
    (image_subset_range _ _).trans subset_union_right,
    (image_subset_range _ _).trans subset_union_right,
    ?_, s.connected r hs, s.connected r ht, ?_⟩
  · exact disjoint_image_of_injective (s.mid_injective r) disjoint_compl_right
  · rw [← image_union, union_compl_self, image_univ]
    exact s.disconnects r

end Sheet

end TopologyByExample.ConnectedGluing
