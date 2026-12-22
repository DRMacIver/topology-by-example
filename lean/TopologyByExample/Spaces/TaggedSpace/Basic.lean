/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Sober

/-!
# Tagging subsets of a space by isolated points

Let `H p`, for `p : P`, be subsets of a space `N`. The *tagged space* `TaggedSpace H` consists of

* the points of `N`, which form an open copy of `N`;
* an isolated point `tag p` for each index `p`;
* for each incidence `i = (p, x)`, where `x ∈ H p`, an isolated point `own i` and a point `join i`
  whose basic neighbourhoods consist of `join i`, `own i`, `tag p` and a neighbourhood of `x`;
* a point `last` whose only neighbourhood is the whole space.

A homeomorphism of the tagged space which fixes `tag p` preserves `H p`, so the isolated points
control the homeomorphisms of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {N P : Type*}

/-- The incidences between points of `N` and members of a family of subsets. -/
@[ext]
structure Incidence (H : P → Set N) where
  /-- The index of the set. -/
  idx : P
  /-- The point of the set. -/
  pt : N
  /-- The point belongs to the set. -/
  mem : pt ∈ H idx

/-- The points of `N` together with tags for the sets `H p`, points joining each tag to the points
of its set, and a last point. -/
inductive TaggedSpace (H : P → Set N)
  /-- A point of the original space. -/
  | node (x : N)
  /-- The isolated point attached to an index. -/
  | tag (p : P)
  /-- The isolated point attached to an incidence. -/
  | own (i : Incidence H)
  /-- The point joining a tag to a member of its set. -/
  | join (i : Incidence H)
  /-- The point whose only neighbourhood is the whole space. -/
  | last

namespace TaggedSpace

variable {H : P → Set N}

/-- The set consisting of a point `join i`, the isolated points above it, and a subset of `N`. -/
def cone (i : Incidence H) (V : Set N) : Set (TaggedSpace H) :=
  {z | match z with
    | node x => x ∈ V
    | tag p => p = i.idx
    | own j => j = i
    | join j => j = i
    | last => False}

section

variable {i j : Incidence H} {V : Set N} {x : N} {p : P}

@[simp] theorem node_mem_cone : (node x : TaggedSpace H) ∈ cone i V ↔ x ∈ V := Iff.rfl
@[simp] theorem tag_mem_cone : (tag p : TaggedSpace H) ∈ cone i V ↔ p = i.idx := Iff.rfl
@[simp] theorem own_mem_cone : (own j : TaggedSpace H) ∈ cone i V ↔ j = i := Iff.rfl
@[simp] theorem join_mem_cone : (join j : TaggedSpace H) ∈ cone i V ↔ j = i := Iff.rfl
@[simp] theorem last_notMem_cone : (last : TaggedSpace H) ∉ cone i V := id

end

theorem node_injective : Function.Injective (node : N → TaggedSpace H) := fun _ _ h ↦ by
  injection h

variable [TopologicalSpace N]

instance : TopologicalSpace (TaggedSpace H) where
  IsOpen U := IsOpen (node ⁻¹' U) ∧ (∀ i, join i ∈ U → node i.pt ∈ U ∧ tag i.idx ∈ U ∧ own i ∈ U) ∧
    (last ∈ U → U = univ)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨trivial, trivial, trivial⟩, fun _ ↦ rfl⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun i h ↦ ?_, fun h ↦ ?_⟩
    · have h1 := hU.2.1 i h.1
      have h2 := hV.2.1 i h.2
      exact ⟨⟨h1.1, h2.1⟩, ⟨h1.2.1, h2.2.1⟩, h1.2.2, h2.2.2⟩
    · rw [hU.2.2 h.1, hV.2.2 h.2, inter_univ]
  isOpen_sUnion S hS := by
    refine ⟨?_, fun i ⟨U, hU, h⟩ ↦ ?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨h1, h2, h3⟩ := (hS U hU).2.1 i h
      exact ⟨⟨U, hU, h1⟩, ⟨U, hU, h2⟩, U, hU, h3⟩
    · exact univ_subset_iff.1 ((hS U hU).2.2 h ▸ subset_sUnion_of_mem hU)

/-- Openness is tested on `N`, at the joining points and at the last point. -/
theorem isOpen_iff {U : Set (TaggedSpace H)} : IsOpen U ↔ IsOpen (node ⁻¹' U) ∧
    (∀ i, join i ∈ U → node i.pt ∈ U ∧ tag i.idx ∈ U ∧ own i ∈ U) ∧ (last ∈ U → U = univ) :=
  Iff.rfl

theorem isOpen_tag (p : P) : IsOpen ({tag p} : Set (TaggedSpace H)) := by
  simp [isOpen_iff, preimage]

theorem isOpen_own (i : Incidence H) : IsOpen ({own i} : Set (TaggedSpace H)) := by
  simp [isOpen_iff, preimage]

theorem isOpen_cone {i : Incidence H} {V : Set N} (hV : IsOpen V) (hi : i.pt ∈ V) :
    IsOpen (cone i V) :=
  isOpen_iff.2 ⟨hV, by rintro _ rfl; exact ⟨hi, rfl, rfl⟩, fun h ↦ h.elim⟩

theorem isOpenEmbedding_node : IsOpenEmbedding (node : N → TaggedSpace H) :=
  .of_continuous_injective_isOpenMap ⟨fun _ hU ↦ hU.1⟩ node_injective fun V hV ↦ by
    refine isOpen_iff.2 ⟨by rwa [preimage_image_eq _ node_injective], ?_, ?_⟩ <;> simp

theorem isOpen_image {V : Set N} (hV : IsOpen V) : IsOpen (node '' V : Set (TaggedSpace H)) :=
  isOpenEmbedding_node.isOpenMap _ hV

theorem mem_nhds_join {i : Incidence H} {U : Set (TaggedSpace H)} :
    U ∈ 𝓝 (join i) ↔ ∃ V, IsOpen V ∧ i.pt ∈ V ∧ cone i V ⊆ U := by
  constructor
  · intro h
    obtain ⟨W, hWU, hW, hi⟩ := mem_nhds_iff.1 h
    refine ⟨node ⁻¹' W, hW.1, (hW.2.1 i hi).1, Subset.trans ?_ hWU⟩
    rintro (x | p | j | j | _) hx
    · exact hx
    · obtain rfl := tag_mem_cone.1 hx
      exact (hW.2.1 i hi).2.1
    · obtain rfl := own_mem_cone.1 hx
      exact (hW.2.1 _ hi).2.2
    · obtain rfl := join_mem_cone.1 hx
      exact hi
    · exact hx.elim
  · rintro ⟨V, hV, hi, h⟩
    exact mem_of_superset ((isOpen_cone hV hi).mem_nhds rfl) h

theorem nhds_last : 𝓝 (last : TaggedSpace H) = ⊤ := by
  refine top_unique fun U hU ↦ ?_
  obtain ⟨W, hWU, hW, h⟩ := mem_nhds_iff.1 hU
  exact univ_subset_iff.1 (hW.2.2 h ▸ hWU) ▸ univ_mem

theorem specializes_last (z : TaggedSpace H) : z ⤳ last := by
  simp [Specializes, nhds_last]

theorem last_mem_closure {s : Set (TaggedSpace H)} (hs : s.Nonempty) : last ∈ closure s :=
  hs.elim fun _ hz ↦ (specializes_last _).mem_closed isClosed_closure (subset_closure hz)

theorem node_specializes_join (i : Incidence H) :
    (node i.pt : TaggedSpace H) ⤳ join i :=
  specializes_iff_forall_open.2 fun _ hU h ↦ (hU.2.1 i h).1

theorem tag_specializes_join (i : Incidence H) : (tag i.idx : TaggedSpace H) ⤳ join i :=
  specializes_iff_forall_open.2 fun _ hU h ↦ (hU.2.1 i h).2.1

theorem own_specializes_join (i : Incidence H) : (own i : TaggedSpace H) ⤳ join i :=
  specializes_iff_forall_open.2 fun _ hU h ↦ (hU.2.1 i h).2.2

/-- The points above a tag. -/
theorem specializes_tag {z : TaggedSpace H} {p : P} : z ⤳ tag p ↔ z = tag p :=
  ⟨fun h ↦ h.mem_open (isOpen_tag p) rfl, fun h ↦ h ▸ specializes_rfl⟩

/-- The points above an own point. -/
theorem specializes_own {z : TaggedSpace H} {i : Incidence H} : z ⤳ own i ↔ z = own i :=
  ⟨fun h ↦ h.mem_open (isOpen_own i) rfl, fun h ↦ h ▸ specializes_rfl⟩

/-- In a T₁ space the points above a point of `N` are trivial. -/
theorem specializes_node [T1Space N] {z : TaggedSpace H} {x : N} : z ⤳ node x ↔ z = node x := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ specializes_rfl⟩
  obtain ⟨y, -, rfl⟩ := h.mem_open (isOpen_image isOpen_univ) (mem_image_of_mem _ (mem_univ x))
  rw [(isOpenEmbedding_node.isInducing.specializes_iff.1 h).eq]

/-- In a T₁ space exactly four points lie above a joining point. -/
theorem specializes_join [T1Space N] {z : TaggedSpace H} {i : Incidence H} :
    z ⤳ join i ↔ z = join i ∨ z = own i ∨ z = tag i.idx ∨ z = node i.pt := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · have hz := h.mem_open (isOpen_cone isOpen_univ (mem_univ i.pt)) (rfl : join i ∈ cone i _)
    rcases z with x | p | j | j | _
    · right; right; right
      by_contra hx
      exact h.mem_open (isOpen_cone (i := i) (V := {x}ᶜ) isOpen_compl_singleton
        fun h ↦ hx (by rw [h])) rfl rfl
    · exact Or.inr (Or.inr (Or.inl (congrArg _ (tag_mem_cone.1 hz))))
    · exact Or.inr (Or.inl (congrArg _ (own_mem_cone.1 hz)))
    · exact Or.inl (congrArg _ (join_mem_cone.1 hz))
    · exact hz.elim
  · rintro (rfl | rfl | rfl | rfl)
    · exact specializes_rfl
    · exact own_specializes_join i
    · exact tag_specializes_join i
    · exact node_specializes_join i

instance t0Space [T1Space N] : T0Space (TaggedSpace H) := by
  refine ⟨fun a b h ↦ ?_⟩
  have h1 := h.specializes
  have h2 := h.specializes'
  rcases b with x | p | i | i | _
  · exact specializes_node.1 h1
  · exact specializes_tag.1 h1
  · exact specializes_own.1 h1
  · rcases specializes_join.1 h1 with rfl | rfl | rfl | rfl
    · rfl
    · exact (specializes_own.1 h2).symm
    · exact (specializes_tag.1 h2).symm
    · exact (specializes_node.1 h2).symm
  · have := h2.mem_open (s := {last}ᶜ) (isOpen_iff.2 ?_)
    · by_contra ha
      exact this ha rfl
    · refine ⟨?_, by simp, by simp⟩
      convert isOpen_univ
      ext
      simp

/-- A homeomorphism of `N` permuting the sets `H p` extends to the tagged space. -/
def extend (σ : P ≃ P) (g : N ≃ₜ N) (h : ∀ p x, g x ∈ H (σ p) ↔ x ∈ H p) :
    TaggedSpace H ≃ₜ TaggedSpace H := by
  let e : Incidence H ≃ Incidence H :=
    { toFun := fun i ↦ ⟨σ i.idx, g i.pt, (h _ _).2 i.mem⟩
      invFun := fun i ↦ ⟨σ.symm i.idx, g.symm i.pt, (h _ _).1 (by simpa using i.mem)⟩
      left_inv := fun i ↦ by simp
      right_inv := fun i ↦ by simp }
  let f (σ : P → P) (g : N → N) (e : Incidence H → Incidence H) : TaggedSpace H → TaggedSpace H
    | node x => node (g x)
    | tag p => tag (σ p)
    | own i => own (e i)
    | join i => join (e i)
    | last => last
  have hf (σ : P ≃ P) (g : N ≃ₜ N) (e : Incidence H ≃ Incidence H)
      (he : ∀ i, (e i).idx = σ i.idx ∧ (e i).pt = g i.pt) (hl : ∀ z, ∃ y, f σ g e y = z) :
      Continuous (f σ g e) := by
    refine ⟨fun U hU ↦ isOpen_iff.2 ⟨hU.1.preimage g.continuous, fun i hi ↦ ?_, fun h ↦ ?_⟩⟩
    · have := hU.2.1 _ hi
      rwa [(he i).1, (he i).2] at this
    · rw [hU.2.2 h, preimage_univ]
  have hs (σ : P ≃ P) (g : N ≃ₜ N) (e : Incidence H ≃ Incidence H) :
      Function.LeftInverse (f σ.symm g.symm e.symm) (f σ g e) := by
    rintro (x | p | i | i | _) <;> simp [f]
  exact
  { toFun := f σ g e
    invFun := f σ.symm g.symm e.symm
    left_inv := hs σ g e
    right_inv := hs σ.symm g.symm e.symm
    continuous_toFun := hf σ g e (fun _ ↦ ⟨rfl, rfl⟩) fun z ↦ ⟨_, hs σ.symm g.symm e.symm z⟩
    continuous_invFun := hf σ.symm g.symm e.symm (fun _ ↦ ⟨rfl, rfl⟩) fun z ↦ ⟨_, hs σ g e z⟩ }

end TaggedSpace

end TopologyByExample
