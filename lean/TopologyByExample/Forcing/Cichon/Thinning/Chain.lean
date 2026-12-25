/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Size

/-!
# Chains and closure

At a stage of a chain the construction may depend on the entire union of
earlier stages. In particular, a point at the new stage can escape all
members of that union. The same recursion will close small sets under
arbitrary families of witness requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {κ δ : Cardinal.{u}} {Y : Set X}

/-- The union of the stages strictly before `i`. -/
def before (c : κ.ord.ToType → Set X) (i : κ.ord.ToType) : Set X :=
  ⋃ j : Iio i, c j.val

/-- A small subset of the union of a family indexed by a regular cardinal
already lies in a proper initial segment. -/
theorem subset_before {c : κ.ord.ToType → Set X} (hκ : κ.IsRegular) {s : Set X}
    (hs : s ⊆ ⋃ i, c i) (h : #s < κ) : ∃ i, s ⊆ before c i := by
  choose j hj using fun x : s ↦ mem_iUnion.mp (hs x.property)
  obtain ⟨i, hi⟩ := Size.upper hκ h j
  exact ⟨i, fun x hx ↦ mem_iUnion.mpr ⟨⟨j ⟨x, hx⟩, hi ⟨x, hx⟩⟩, hj ⟨x, hx⟩⟩⟩

/-- A point chosen at each stage escaping all earlier sets gives an escape
sequence in the union. -/
theorem escape_of_before {c : κ.ord.ToType → Set X} {E : X → X → Prop} (hκ : κ.IsRegular)
    (h : ∀ i, ∃ x ∈ c i, ∀ y ∈ before c i, E x y) :
    Escape E κ (⋃ i, c i) := by
  choose f hf hprev using h
  refine ⟨f, fun i ↦ mem_iUnion.mpr ⟨i, hf i⟩, ?_⟩
  intro y hy
  obtain ⟨i, hi⟩ := subset_before hκ (singleton_subset_iff.mpr hy)
    (by rw [mk_singleton]; exact one_lt_aleph0.trans_le hκ.aleph0_le)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hi (mem_singleton y))
  exact ⟨i, fun k hk ↦ hprev k y (mem_iUnion.mpr ⟨⟨j.val, j.property.trans_le hk⟩, hj⟩)⟩

/-- Transfinite recursion with a size bound and a requirement `P` relating the
union of previous stages and the new stage. -/
theorem exists_chain (hδ : ℵ₀ ≤ δ) (hle : κ ≤ δ) (P : Set X → Set X → Prop)
    (step : ∀ s ⊆ Y, #s ≤ δ → ∃ t ⊆ Y, #t ≤ δ ∧ s ⊆ t ∧ P s t) :
    ∃ c : κ.ord.ToType → Set X, ∀ i,
      c i ⊆ Y ∧ #(c i) ≤ δ ∧ before c i ⊆ c i ∧ P (before c i) (c i) := by
  choose! F hF using step
  let c : κ.ord.ToType → Set X := wellFounded_lt.fix
    fun i prev ↦ F (⋃ j : Iio i, prev j.val j.property)
  have heq (i : κ.ord.ToType) : c i = F (before c i) :=
    WellFounded.fix_eq ..
  refine ⟨c, fun i ↦ ?_⟩
  apply wellFounded_lt.induction i
  intro j ih
  rw [heq j]
  apply hF
  · exact iUnion_subset fun k ↦ (ih k.val k.property).1
  · exact Size.indexed hδ ((mk_set_le (Iio j)).trans ((mk_ord_toType κ).le.trans hle))
      fun k ↦ (ih k.val k.property).2.1

/-- Close the seed `s` under requirements on subsets of size below `κ`.
A requirement fulfilled inside a set stays fulfilled when more points are added. -/
theorem exists_closed (hκ : κ.IsRegular) (hle : κ ≤ δ) (hp : δ ^< κ ≤ δ)
    {s : Set X} (hs : s ⊆ Y) (hsize : #s ≤ δ) (P : Set X → Set X → Prop)
    (mono : ∀ {a t u}, t ⊆ u → P a t → P a u)
    (step : ∀ a ⊆ Y, #a < κ → ∃ t ⊆ Y, #t ≤ δ ∧ P a t) :
    ∃ Z ⊆ Y, #Z ≤ δ ∧ s ⊆ Z ∧ ∀ a ⊆ Z, #a < κ → P a Z := by
  have hδ := hκ.aleph0_le.trans hle
  let Q (v w : Set X) := s ⊆ w ∧ ∀ a ⊆ v, #a < κ → P a w
  have grow : ∀ v ⊆ Y, #v ≤ δ → ∃ w ⊆ Y, #w ≤ δ ∧ v ⊆ w ∧ Q v w := by
    intro v hv hv'
    let A := {a : Set X | a ⊆ v ∧ #a < κ}
    have hA : #A ≤ δ := Size.smallSubsets hδ hle hp hv'
    choose f hf hsmall hP using fun a : A ↦ step a.val (a.property.1.trans hv) a.property.2
    refine ⟨v ∪ s ∪ ⋃ a, f a, union_subset (union_subset hv hs) (iUnion_subset hf),
      Size.union hδ (Size.union hδ hv' hsize) (Size.indexed hδ hA hsmall),
      fun _ hx ↦ Or.inl (Or.inl hx), fun _ hx ↦ Or.inl (Or.inr hx), ?_⟩
    intro a ha h
    exact mono ((subset_iUnion f ⟨a, ha, h⟩).trans subset_union_right) (hP ⟨a, ha, h⟩)
  obtain ⟨c, hc⟩ := exists_chain hδ hle Q grow
  have hne : Nonempty κ.ord.ToType := Ordinal.nonempty_toType_iff.mpr hκ.ord_pos.ne'
  obtain ⟨i⟩ := hne
  refine ⟨⋃ j, c j, iUnion_subset fun j ↦ (hc j).1,
    Size.indexed hδ ((mk_ord_toType κ).le.trans hle) fun j ↦ (hc j).2.1,
    (hc i).2.2.2.1.trans (subset_iUnion c i), ?_⟩
  intro a ha h
  obtain ⟨j, hj⟩ := subset_before hκ ha h
  exact mono (subset_iUnion c j) ((hc j).2.2.2.2 a hj h)

end TopologyByExample.Forcing.Thinning
