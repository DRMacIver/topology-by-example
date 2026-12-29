/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Pruning
public import TopologyByExample.Theorems.FixedPointCubical.Reach
public import TopologyByExample.Theorems.FixedPointCubical.Degree

/-!
# A face with just one remaining edge

If the clear edges connect the vertices, a cocycle supported on the
remaining edges is zero. Restrict the face sums to these edges and
count their incidences with faces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

namespace Steps

variable {α : Type*} {s : Steps α} {q : Marks α} {C D : Set (Seg s q)} {x y z : α}

open Squares

theorem Spans.kernel (h : Spans C) (hs : s.Simple q) (v : Seg s q → Bit)
    (hv : ∀ e ∈ C, v e = 0) (hd : s.d₁ q v = 0) : v = 0 := by
  obtain ⟨p, rfl⟩ := simple_iff.mp hs (LinearMap.mem_ker.mpr hd)
  have hp : Respects C (s.extend q p) := by
    intro e he
    rw [extend_here, extend_here]
    exact bit_eq_of_add (hv e he)
  ext e
  have he := h (s.start q e) (s.stop q e) _ hp
  rw [extend_here, extend_here] at he
  change p (s.start q e) + p (s.stop q e) = 0
  rw [he, bit_double]

theorem Spans.leaf [Finite α] (h : Spans C) (hg : s.Genuine q) (hs : s.Simple q)
    (hp : s.Paired q) (hn : C ≠ univ) :
    ∃ f : Chosen q, ∃ e : Seg s q, e ∉ C ∧ s.onEdge e.val f.val ∧
      ∀ d : Seg s q, s.onEdge d.val f.val → d ≠ e → d ∈ C := by
  let R := {f : Chosen q | ∃ e : Seg s q, e ∉ C ∧ s.onEdge e.val f.val}
  have hr : R.Nonempty := by
    obtain ⟨e, he⟩ := nonempty_compl.mpr hn
    obtain ⟨f, hf⟩ := edge_iff.mp e.property
    exact ⟨f, e, he, hf⟩
  have ht : Nat.card (↥Cᶜ) < Nat.card R := by
    apply (hp.two hg).columns_lt hr
    · intro e he f hf
      obtain ⟨a, b, hne, hab⟩ := hp e
      have ha : f ≠ a := fun h' ↦ hf ⟨e, he, (hab _).mpr (.inl h')⟩
      have hb : f ≠ b := fun h' ↦ hf ⟨e, he, (hab _).mpr (.inr h')⟩
      rw [hg.column_two hne hab, Pi.add_apply, single_other ha, single_other hb, add_zero]
    · exact fun v hv ↦ h.kernel hs v (fun e he ↦ hv _ (not_not.mpr he))
  let I (e : ↥Cᶜ) (f : R) := s.onEdge e.val.val f.val.val
  have pair (e : ↥Cᶜ) : ∃ a b, ∀ f, I e f ↔ f = a ∨ f = b := by
    obtain ⟨a, b, -, hab⟩ := hp e.val
    have ha : a ∈ R := ⟨_, e.property, (hab _).mpr (.inl rfl)⟩
    have hb : b ∈ R := ⟨_, e.property, (hab _).mpr (.inr rfl)⟩
    exact ⟨⟨a, ha⟩, ⟨b, hb⟩, fun f ↦
      (hab f.val).trans (or_congr ⟨fun he ↦ Subtype.ext he,
        fun he ↦ congrArg Subtype.val he⟩ ⟨fun he ↦ Subtype.ext he,
        fun he ↦ congrArg Subtype.val he⟩)⟩
  have hit (f : R) : ∃ e, I e f := by
    obtain ⟨e, he, hf⟩ := f.property
    exact ⟨⟨e, he⟩, hf⟩
  obtain ⟨f, e, he, hu⟩ := peel_pairs I pair hit ht
  refine ⟨f.val, e.val, e.property, he, fun d hd hne ↦ ?_⟩
  by_contra hn'
  exact hne (congrArg Subtype.val (hu ⟨d, hn'⟩ hd))

end Steps

end TopologyByExample.FixedPointIndex.Cubical
