/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Quotient

/-!
# Reconstructing an interval from the quotient

Over a dense quotient, a convex set consists of a possible piece in
the least class, a possible piece in the greatest class, and a whole
interval of classes between them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BetterQuasiOrder

variable {I J : Type*} [LinearOrder I] [LinearOrder J]

/-- A strict inequality of values of a monotone map forces a strict inequality
of the original elements. -/
theorem reflect_lt {p : I → J} (hp : Monotone p) {x y : I} (h : p x < p y) :
    x < y := lt_of_not_ge fun hle ↦ h.not_ge (hp hle)

/-- Reconstruct an admissible convex set by concatenating its end pieces
and an order-connected family of intervening whole classes. -/
theorem SumClosed.join_middle [DenselyOrdered J] {H : Set I → Prop}
    (h : SumClosed H) {p : I → J} (hp : Monotone p)
    (hf : ∀ i : J, ∀ S : Set I, OrdConnected S → (∀ x ∈ S, p x = i) → H S)
    {S : Set I} (hs : OrdConnected S)
    (hm : ∀ D : Set J, OrdConnected D → Nontrivial D →
      (∀ i ∈ D, ∃ x ∈ S, ∃ y ∈ S, p x < i ∧ i < p y) → H (p ⁻¹' D)) : H S := by
  have hclass (T : Set I) (ht : OrdConnected T) (he : ∀ x ∈ T, ∀ y ∈ T, p x = p y) :
      H T := by
    rcases T.eq_empty_or_nonempty with heq | ⟨x, hx⟩
    · exact h.small (heq ▸ subsingleton_empty)
    · exact hf _ _ ht fun y hy ↦ he y hy x hx
  by_cases hlt : ∃ x ∈ S, ∃ y ∈ S, p x < p y
  case neg =>
    push Not at hlt
    exact hclass S hs fun x hx y hy ↦ le_antisymm (hlt _ hy _ hx) (hlt _ hx _ hy)
  obtain ⟨a, ha, b, hb, hab⟩ := hlt
  let L := {x ∈ S | ∀ y ∈ S, p x ≤ p y}
  let R := {x ∈ S | ∀ y ∈ S, p y ≤ p x}
  let D := {i | ∃ x ∈ S, ∃ y ∈ S, p x < i ∧ i < p y}
  have hl : H L := by
    refine hclass L ⟨?_⟩ fun x hx y hy ↦ le_antisymm (hx.2 y hy.1) (hy.2 x hx.1)
    intro x hx y hy z hz
    exact ⟨hs.out hx.1 hy.1 hz, fun t ht ↦ (hp hz.2).trans (hy.2 t ht)⟩
  have hr : H R := by
    refine hclass R ⟨?_⟩ fun x hx y hy ↦ le_antisymm (hy.2 x hx.1) (hx.2 y hy.1)
    intro x hx y hy z hz
    exact ⟨hs.out hx.1 hy.1 hz, fun t ht ↦ (hx.2 t ht).trans (hp hz.1)⟩
  have hc : OrdConnected D := by
    constructor
    rintro _ ⟨x, hx, _, _, hlt, -⟩ _ ⟨_, _, y, hy, -, hgt⟩ _ hz
    exact ⟨x, hx, y, hy, hlt.trans_le hz.1, hz.2.trans_lt hgt⟩
  have hd : Nontrivial D := by
    obtain ⟨i, hai, hib⟩ := exists_between hab
    obtain ⟨j, hij, hjb⟩ := exists_between hib
    exact ⟨⟨⟨i, a, ha, b, hb, hai, hib⟩, ⟨j, a, ha, b, hb, hai.trans hij, hjb⟩,
      fun he ↦ hij.ne (congrArg Subtype.val he)⟩⟩
  have hmid := hm D hc hd fun _ hi ↦ hi
  have hsub : p ⁻¹' D ⊆ S := by
    rintro z ⟨x, hx, y, hy, hxz, hzy⟩
    exact hs.out hx hy ⟨(reflect_lt hp hxz).le, (reflect_lt hp hzy).le⟩
  have heq : S = L ∪ (p ⁻¹' D ∪ R) := by
    refine Subset.antisymm (fun x hx ↦ ?_)
      (union_subset (fun _ h ↦ h.1) (union_subset hsub fun _ h ↦ h.1))
    by_cases he : ∀ y ∈ S, p x ≤ p y
    · exact .inl ⟨hx, he⟩
    by_cases he' : ∀ y ∈ S, p y ≤ p x
    · exact .inr (.inr ⟨hx, he'⟩)
    push Not at he he'
    obtain ⟨y, hy, hyx⟩ := he
    obtain ⟨z, hz, hxz⟩ := he'
    exact .inr (.inl ⟨y, hy, z, hz, hyx, hxz⟩)
  rw [heq]
  refine h.pair ?_ hl (h.pair ?_ hmid hr)
  · rintro x hx y (⟨z, hz, _, _, hzy, -⟩ | hy)
    · exact reflect_lt hp ((hx.2 z hz).trans_lt hzy)
    · exact reflect_lt hp ((hx.2 a ha).trans_lt (hab.trans_le (hy.2 b hb)))
  · rintro x ⟨_, _, z, hz, -, hxz⟩ y hy
    exact reflect_lt hp (hxz.trans_le (hy.2 z hz))

end TopologyByExample.BetterQuasiOrder
