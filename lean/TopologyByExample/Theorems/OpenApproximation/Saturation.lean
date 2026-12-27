/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Motions

/-!
# Combining local motions on connected sets

Local motions relating nearby points can be composed to relate arbitrary pairs in the
same connected piece. Compactness permits one finite composition for all pairs of a
prescribed compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]

/-- A locally constant proposition on a preconnected set propagates between any two
of its points. -/
theorem propagate {s : Set X} (hs : IsPreconnected s) (P : X → Prop)
    (h : ∀ x ∈ s, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, y ∈ s → (P x ↔ P y))
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) (hp : P x) : P y := by
  let u := interior {z | z ∈ s → P z}
  let v := interior {z | z ∈ s → ¬P z}
  have h' (z) (hz : z ∈ s) : (P z → z ∈ u) ∧ (¬P z → z ∈ v) := by
    obtain ⟨U, hu, hzU, hU⟩ := h z hz
    exact ⟨fun h ↦ mem_interior.mpr ⟨U, fun a ha hs ↦ (hU a ha hs).mp h, hu, hzU⟩,
      fun h ↦ mem_interior.mpr ⟨U, fun a ha hs ↦ mt (hU a ha hs).mpr h, hu, hzU⟩⟩
  by_contra hn
  have hcov : s ⊆ u ∪ v := fun z hz ↦ (Classical.em (P z)).imp (h' z hz).1 (h' z hz).2
  obtain ⟨z, hz, hzu, hzv⟩ := hs u v isOpen_interior isOpen_interior hcov
    ⟨x, hx, (h' x hx).1 hp⟩ ⟨y, hy, (h' y hy).2 hn⟩
  exact (interior_subset hzv) hz ((interior_subset hzu) hz)

namespace Motion

variable {G : Changes X} {B : Set X} (hb : IsCompact B)

/-- The first motion is contained in the composite. -/
theorem left (D E : Motion G B) {x y : X} (hx : x ∈ B) (hy : y ∈ D.value x) :
    y ∈ (D.trans E hb).value x := ⟨y, hy, E.refl _ (D.subset _ hx hy)⟩

/-- The second motion is contained in the composite. -/
theorem right (D E : Motion G B) {x y : X} (hx : x ∈ B) (hy : y ∈ E.value x) :
    y ∈ (D.trans E hb).value x := ⟨x, D.refl x hx, hy⟩

/-- A property of motions preserved by composition and the identity. -/
structure Policy (G : Changes X) (B : Set X) (hb : IsCompact B) where
  /-- The property. -/
  allows : Motion G B → Prop
  /-- The identity may be used. -/
  initial : allows (identity G hb)
  /-- The composition may be used. -/
  comp : ∀ {D E}, allows D → allows E → allows (D.trans E hb)

namespace Policy

variable {hb : IsCompact B} (P : Policy G B hb)

/-- One permitted motion contains every member of a finite collection of permitted
motions. -/
theorem combine {ι : Type*} (F : ι → Motion G B) (hF : ∀ i, P.allows (F i)) (s : Finset ι) :
    ∃ D : Motion G B, P.allows D ∧ ∀ i ∈ s, ∀ x ∈ B, (F i).value x ⊆ D.value x := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨_, P.initial, by simp⟩
  | @insert i s _ ih =>
    obtain ⟨D, hD, hd⟩ := ih
    refine ⟨_, P.comp hD (hF i), ?_⟩
    intro j hj x hx y hy
    rcases Finset.mem_insert.mp hj with rfl | h
    · exact right hb _ _ hx hy
    · exact left hb _ _ hx (hd j h x hx hy)

/-- Local motions cover all ordered pairs from the indicated neighbourhood intersected
with the working set. -/
def Local (S : Set X) : Prop :=
  ∀ x ∈ S, ∃ (U : Set X) (D : Motion G B), IsOpen U ∧ x ∈ U ∧ P.allows D ∧
    ∀ y ∈ U, y ∈ S → ∀ z ∈ U, z ∈ S → z ∈ D.value y

/-- Two points can be related by some permitted motion. -/
def Can (x y : X) : Prop := ∃ D, P.allows D ∧ y ∈ D.value x

/-- Points lie in the same reachability class on connected pieces of a region with
local motions. -/
theorem reach {S : Set X} (hl : P.Local S) {x y : X} {K : Set X}
    (hk : IsPreconnected K) (hs : K ⊆ S) (hx : x ∈ K) (hy : y ∈ K) : P.Can x y := by
  have hr (z) (hz : z ∈ K) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧
      ∀ w ∈ U, w ∈ K → (P.Can x z ↔ P.Can x w) := by
    obtain ⟨U, D, hu, hzu, hd, h⟩ := hl z (hs hz)
    refine ⟨U, hu, hzu, fun w hw hw' ↦ ?_⟩
    constructor
    · rintro ⟨E, he, h'⟩
      exact ⟨_, P.comp he hd, z, h', h _ hzu (hs hz) _ hw (hs hw')⟩
    · rintro ⟨E, he, h'⟩
      exact ⟨_, P.comp he hd, w, h', h _ hw (hs hw') _ hzu (hs hz)⟩
  obtain ⟨_, D, _, hx', hd, h⟩ := hl x (hs hx)
  exact propagate hk (P.Can x) hr hx hy ⟨D, hd, h _ hx' (hs hx) _ hx' (hs hx)⟩

/-- Compactness upgrades pointwise reachability to one permitted motion relating all
pairs. -/
theorem saturate {S K : Set X} (hl : P.Local S) (hK : IsCompact K) (hs : K ⊆ S)
    (hB : K ⊆ B) (hr : ∀ x ∈ K, ∀ y ∈ K, P.Can x y) :
    ∃ D, P.allows D ∧ ∀ x ∈ K, K ⊆ D.value x := by
  have h (p : K ×ˢ K) :
      ∃ (U : Set (X × X)) (D : Motion G B), IsOpen U ∧ p.val ∈ U ∧ P.allows D ∧
        ∀ x ∈ K, ∀ y ∈ K, (x, y) ∈ U → y ∈ D.value x := by
    obtain ⟨Ux, L, hx, hux, hL, hlx⟩ := hl _ (hs p.property.1)
    obtain ⟨Uy, R, hy, huy, hR, hry⟩ := hl _ (hs p.property.2)
    obtain ⟨M, hM, hm⟩ := hr _ p.property.1 _ p.property.2
    exact ⟨Ux ×ˢ Uy, _, hx.prod hy, ⟨hux, huy⟩, P.comp hL (P.comp hM hR), fun x h₁ y h₂ hxy ↦
      ⟨_, hlx _ hxy.1 (hs h₁) _ hux (hs p.property.1), _, hm,
        hry _ huy (hs p.property.2) _ hxy.2 (hs h₂)⟩⟩
  choose U F hU hp hF hf using h
  obtain ⟨s, hs'⟩ := (hK.prod hK).elim_finite_subcover U hU
    fun p h ↦ mem_iUnion.mpr ⟨⟨p, h⟩, hp _⟩
  obtain ⟨D, hD, h'⟩ := P.combine F hF s
  refine ⟨D, hD, fun x hx y hy ↦ ?_⟩
  obtain ⟨i, hi, hxy⟩ := mem_iUnion₂.mp (hs' (show (x, y) ∈ K ×ˢ K from ⟨hx, hy⟩))
  exact h' i hi x (hB hx) (hf i x hx y hy hxy)

end Policy

/-- The policy restricting all motions to a region. -/
def supported (G : Changes X) (S : Set X) : Policy G B hb where
  allows D := D.Within S
  initial := fun _ _ _ h ↦ Or.inl h
  comp h h' := Within.trans h h' hb

end Motion

end TopologyByExample.OpenApproximation
