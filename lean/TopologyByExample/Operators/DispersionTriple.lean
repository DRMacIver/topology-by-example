/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionCover

/-!
# A cycle with a third copy at one junction

The first two copies each meet the others at the sites a and b. Choose
these on opposite sides of an open separation of the puncture. The third
copy meets the others at a different label c. The finite trace criterion
then applies. Rigidity of the model forces preservation of the labels at
the triple point, preventing any permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.DispersionCycle

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- Two copies joined in opposite orders and a third copy at the first junction. -/
structure Triple (a b c : X) (f g t : X → Z) : Prop where
  /-- The first copy. -/
  left : IsClosedEmbedding f
  /-- The second copy. -/
  right : IsClosedEmbedding g
  /-- The attached copy. -/
  tail : IsClosedEmbedding t
  /-- Every point belongs to a copy. -/
  cover : range f ∪ (range g ∪ range t) = univ
  /-- The junctions of the first two copies. -/
  cross : ∀ x y, f x = g y ↔ x = a ∧ y = b ∨ x = b ∧ y = a
  /-- The third copy meets the first at label a. -/
  ft : ∀ x y, f x = t y ↔ x = a ∧ y = c
  /-- The third copy meets the second at label b. -/
  gt : ∀ x y, g x = t y ↔ x = b ∧ y = c

namespace Triple

variable {a b c p : X} {f g t : X → Z} (h : Triple a b c f g t)

include h

private theorem swap : Triple b a c g f t := by
  refine ⟨h.right, h.left, h.tail, (union_left_comm _ _ _).trans h.cover, ?_, h.gt, h.ft⟩
  intro x y
  rw [eq_comm, h.cross, and_comm (a := y = a), and_comm (a := y = b)]

private theorem sites (x : X) (hx : f x ∈ range g ∪ range t) : x = a ∨ x = b := by
  rcases hx with ⟨y, hy⟩ | ⟨y, hy⟩
  · exact ((h.cross x y).mp hy.symm).imp And.left And.left
  · exact Or.inl ((h.ft x y).mp hy.symm).1

private theorem site_tail (x : X) (hx : t x ∈ range f ∪ range g) : x = c := by
  rcases hx with ⟨y, hy⟩ | ⟨y, hy⟩
  · exact ((h.ft y x).mp hy).2
  · exact ((h.gt y x).mp hy).2

variable [T1Space Z] {U V : Set X}

private theorem trace (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) (he : U ∪ V = {p}ᶜ)
    (ha : a ∈ U) (hb : b ∈ V) {S : Set Z} (hs : IsPreconnected S) (hm : f p ∉ S) :
    (S ∩ range f).Finite := by
  refine finite_trace h.left hp h.cover ?_ hs hm
    (subset_of_meets_attachment h.left hp
      (h.right.isClosed_range.union h.tail.isClosed_range) h.cover h.sites hu hv
      (disjoint_iff_inter_eq_empty.mp hd) he ha hb hs hm)
  refine ((finite_singleton (f b)).insert (f a)).subset ?_
  rintro _ ⟨hx, x, rfl⟩
  exact (h.sites x hx).imp (congrArg f) (congrArg f)

variable [T1Space X]

private theorem tail_trace (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hc : c ≠ p) {S : Set Z} (hs : IsPreconnected S) (hm : t p ∉ S) :
    (S ∩ range t).Finite := by
  have hw : range t ∪ (range f ∪ range g) = univ := by
    rw [union_comm, union_assoc, h.cover]
  refine finite_trace h.tail hp hw ?_ hs hm
    (subset_of_meets_attachment_one h.tail hp
      (h.left.isClosed_range.union h.right.isClosed_range) hw h.site_tail hc hs hm)
  refine (finite_singleton (t c)).subset ?_
  rintro _ ⟨hx, x, rfl⟩
  exact congrArg t (h.site_tail x hx)

private def arm (f g t : X → Z) : Option Bool → X → Z
  | none => t
  | some false => f
  | some true => g

private theorem recognised (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) (he : U ∪ V = {p}ᶜ)
    (ha : a ∈ U) (hb : b ∈ V) (hc : c ≠ p) : Cover p (arm f g t) := by
  have ha' : a ≠ p := he.subset (Or.inl ha)
  have hb' : b ≠ p := he.subset (Or.inr hb)
  have hl : f p ∉ range g ∪ range t := fun hz ↦ (h.sites p hz).elim ha'.symm hb'.symm
  have hr : g p ∉ range f ∪ range t := fun hz ↦ (h.swap.sites p hz).elim hb'.symm ha'.symm
  have ht : t p ∉ range f ∪ range g := fun hz ↦ hc (h.site_tail p hz).symm
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro (_ | (_ | _))
    · exact h.tail
    · exact h.left
    · exact h.right
  · intro z
    rcases h.cover.symm.subset (mem_univ z) with hz | hz | hz
    · exact ⟨some false, hz⟩
    · exact ⟨some true, hz⟩
    · exact ⟨none, hz⟩
  · rintro (_ | (_ | _)) (_ | (_ | _)) hz
    · rfl
    · exact (ht (Or.inl hz)).elim
    · exact (ht (Or.inr hz)).elim
    · exact (hl (Or.inr hz)).elim
    · rfl
    · exact (hl (Or.inl hz)).elim
    · exact (hr (Or.inr hz)).elim
    · exact (hr (Or.inl hz)).elim
    · rfl
  · rintro (_ | (_ | _)) S hs hm
    · exact h.tail_trace hp hc hs hm
    · exact h.trace hp hu hv hd he ha hb hs hm
    · exact h.swap.trace hp hv hu hd.symm ((union_comm _ _).trans he) hb ha hs hm

/-- Distinct labels at the triple point destroy all permutations of the copies. -/
theorem rigid [PreconnectedSpace X] [Nontrivial X] [RigidSpace X]
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) (he : U ∪ V = {p}ᶜ)
    (ha : a ∈ U) (hb : b ∈ V) (hc : c ≠ p) (hca : c ≠ a) (hcb : c ≠ b) :
    RigidSpace Z := by
  have hw := h.recognised hp hu hv hd he ha hb hc
  have hft := (h.ft a c).mpr ⟨rfl, rfl⟩
  have hgt := (h.gt b c).mpr ⟨rfl, rfl⟩
  have hab : a ≠ b := fun h ↦ disjoint_left.mp hd (h ▸ ha) hb
  constructor
  intro e
  have perm (i : Option Bool) :
      e ∘ arm f g t i = t ∨ e ∘ arm f g t i = f ∨ e ∘ arm f g t i = g := by
    obtain ⟨(_ | (_ | _)), hi⟩ := hw.permutes hp e i
    · exact Or.inl hi
    · exact Or.inr (Or.inl hi)
    · exact Or.inr (Or.inr hi)
  have hf : e ∘ f = t ∨ e ∘ f = f ∨ e ∘ f = g := perm (some false)
  have hg : e ∘ g = t ∨ e ∘ g = f ∨ e ∘ g = g := perm (some true)
  have ht : e ∘ t = t := by
    rcases perm none with hh | hh | hh
    · exact hh
    · have hx : (e ∘ f) a = f c := (congrArg e hft).trans (congrFun hh c)
      rcases hf with h' | h' | h' <;> rw [h'] at hx
      · exact (hca ((h.ft c a).mp hx.symm).1).elim
      · exact (hca (h.left.injective hx.symm)).elim
      · exact (((h.cross c a).mp hx.symm).elim (hca ∘ And.left) (hcb ∘ And.left)).elim
    · have hx : (e ∘ f) a = g c := (congrArg e hft).trans (congrFun hh c)
      rcases hf with h' | h' | h' <;> rw [h'] at hx
      · exact (hcb ((h.gt c a).mp hx.symm).1).elim
      · exact (((h.cross a c).mp hx).elim (hcb ∘ And.right) (hca ∘ And.right)).elim
      · exact (hca (h.right.injective hx.symm)).elim
  have hfix : e (t c) = t c := congrFun ht c
  have hf' : e ∘ f = f := by
    have hx : (e ∘ f) a = t c := (congrArg e hft).trans hfix
    rcases hf with h' | h' | h' <;> rw [h'] at hx
    · exact (hca (h.tail.injective hx.symm)).elim
    · exact h'
    · exact (hab ((h.gt a c).mp hx).1).elim
  have hg' : e ∘ g = g := by
    have hx : (e ∘ g) b = t c := (congrArg e hgt).trans hfix
    rcases hg with h' | h' | h' <;> rw [h'] at hx
    · exact (hcb (h.tail.injective hx.symm)).elim
    · exact (hab.symm ((h.ft b c).mp hx).1).elim
    · exact h'
  ext z
  rcases h.cover.symm.subset (mem_univ z) with ⟨x, rfl⟩ | ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact congrFun hf' x
  · exact congrFun hg' x
  · exact congrFun ht x

end Triple

end TopologyByExample.DispersionCycle
