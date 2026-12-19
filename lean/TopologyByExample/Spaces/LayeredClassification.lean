/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LayeredTranslations

/-!
# Identifying every homeomorphism with a sequence of translations

The labels on all outgoing edges determine a vertex's layer.
Differences within the layer then determine the entire action from
the images of the identities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.LayeredSquares

variable (G : Type) (n : ℕ) [Group G] [Countable G]

private theorem vertex_action (h : Space G n ≃ₜ Space G n) :
    ∃ f : Nodes G n → Nodes G n,
      (∀ x, h ((graph G n).vertex x) = (graph G n).vertex (f x)) ∧
      ∀ x y, x ≠ y → label G n (f x) (f y) = label G n x y := by
  let P := graph G n
  have hs (x : Nodes G n) : ∃ y, P.vertex y = h (P.vertex x) := P.vertex_image h x
  choose f hf using hs
  refine ⟨f, fun x ↦ (hf x).symm, fun x y hxy ↦ ?_⟩
  obtain ⟨e, hm, hs, ht, -⟩ := P.preserves h ⟨(x, y), hxy⟩
  have hx : f x = e.val.1 := P.vertex_injective ((hf x).trans hs)
  have hy : f y = e.val.2 := P.vertex_injective ((hf y).trans ht)
  rw [hx, hy]
  exact color_injective G n hm

omit [Countable G] in
private theorem recognize (f : Nodes G n → Nodes G n)
    (hf : ∀ x y, x ≠ y → label G n (f x) (f y) = label G n x y) :
    ∃ a : ℕ → G, ∀ x, f x = slide G n a x := by
  have hl (x) : layer G n (f x) = layer G n x := by
    obtain ⟨y, hy⟩ := exists_ne x
    exact congrArg Prod.fst (hf x y hy.symm)
  have reg (i : ℕ) (g : G) : ∃ b, f (.inl (i, g)) = .inl (i, b) := by
    have he := hl (.inl (i, g))
    rcases ht : f (.inl (i, g)) with ⟨j, b⟩ | e
    · rw [ht] at he
      have hi : j = i := Sum.inl.inj he
      exact ⟨b, by rw [hi]⟩
    rw [ht] at he
    exact (Sum.inr_ne_inl he).elim
  choose p hp using reg
  refine ⟨fun i ↦ p i 1, ?_⟩
  rintro (⟨i, g⟩ | e)
  · rw [hp]
    change Sum.inl (i, p i g) = (Sum.inl (i, p i 1 * g) : Nodes G n)
    by_cases he : g = 1
    · simp [he]
    have ht := hf (.inl (i, 1)) (.inl (i, g)) (by simp [Ne.symm he])
    rw [hp, hp] at ht
    have hu : (p i 1)⁻¹ * p i g = g := by
      simpa only [label, difference, ↓reduceIte, inv_one, one_mul] using
        congrArg (fun l ↦ l.2.2) ht
    rw [inv_mul_eq_iff_eq_mul.mp hu]
  have he := hl (.inr e)
  rcases ht : f (.inr e) with ⟨i, g⟩ | b
  · rw [ht] at he
    exact (Sum.inl_ne_inr he).elim
  rw [ht] at he
  exact congrArg Sum.inr (Sum.inr.inj he)

theorem shift_surjective : Surjective (shift G n) := by
  intro h
  let P := graph G n
  obtain ⟨f, hf, hl⟩ := vertex_action G n h
  obtain ⟨a, ha⟩ := recognize G n f hl
  refine ⟨a, Homeomorph.ext fun z ↦ ?_⟩
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  obtain ⟨t, -, hs, hd, hp⟩ := P.preserves h e
  have he : arrows G n (slide G n a) e = t := by
    apply Subtype.ext
    apply Prod.ext
    · exact (ha e.val.1).symm.trans (P.vertex_injective ((hf _).symm.trans hs))
    exact (ha e.val.2).symm.trans (P.vertex_injective ((hf _).symm.trans hd))
  rw [shift_put, he]
  exact (hp x).symm

/-- The homeomorphism group is the full countable power of G. -/
def fullAction : (ℕ → G) ≃* (Space G n ≃ₜ Space G n) where
  toEquiv := Equiv.ofBijective (shift G n) ⟨shift_injective G n, shift_surjective G n⟩
  map_mul' := shift_mul G n

end TopologyByExample.LayeredSquares
