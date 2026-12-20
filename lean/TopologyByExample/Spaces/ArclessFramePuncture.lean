/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArclessFrame

/-!
# Connected punctures of a frame with irreducible edges

Choose a coordinate where the missing tuple has value `p`. The star of the vertex with
`q` in that position is intact. Every other surviving one-entry vertex connects to this
star along an intact edge. At every surviving two-entry vertex at least one of the two
incident edges is intact. Thus a continuous Boolean function on the puncture has a
common value at all surviving vertices.

On an intact edge the function is constant by connectedness. On a punctured edge the
endpoint property of an irreducible continuum ensures that a continuous Boolean function
agreeing on all surviving endpoints must have that value throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ArclessFrame

variable {K : Type*} {p q : K}

private def link (p q : K) (i j : Fin 4) (t : K) : Space p q :=
  ⟨edge p q i j t, mem_iUnion₂.mpr ⟨i, j, t, rfl⟩⟩

private theorem link_start (p q : K) (i j : Fin 4) : link p q i j p = vertex p q i :=
  Subtype.ext (by funext k; simp [link, vertex, edge])

private theorem link_turn (p q : K) (i j : Fin 4) : link p q i j q = link p q j i q := by
  refine Subtype.ext (funext fun k ↦ ?_)
  by_cases hi : k = i <;> by_cases hj : k = j <;> simp [link, edge, hi, hj]

private theorem link_injective {i j : Fin 4} (hij : i ≠ j) :
    Function.Injective (link p q i j) := by
  intro s t h
  simpa [link, edge, hij.symm] using congrFun (congrArg Subtype.val h) j

private theorem exists_entry (z : Space p q) : ∃ k, z.val k = p := by
  obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp z.property
  have h : ∀ a b : Fin 4, ∃ k, k ≠ a ∧ k ≠ b := by decide
  obtain ⟨k, hi, hj⟩ := h i j
  exact ⟨k, by simp [← ht, edge, hi, hj]⟩

variable [TopologicalSpace K]

private theorem continuous_link (p q : K) (i j : Fin 4) : Continuous (link p q i j) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro k
  unfold edge
  split_ifs <;> first | exact continuous_const | exact continuous_id

variable [PreconnectedSpace K] {z : Space p q} {f : Space p q → Bool}

private theorem intact (hf : ContinuousOn f ({z}ᶜ : Set (Space p q))) (i j : Fin 4)
    (h : ∀ t, link p q i j t ≠ z) (t : K) : f (link p q i j t) = f (vertex p q i) := by
  rw [← link_start p q i j]
  exact (hf.comp_continuous (continuous_link p q i j) h).isConst_of_preconnectedSpace t p

private theorem vertices (hpq : p ≠ q) (hf : ContinuousOn f ({z}ᶜ : Set (Space p q)))
    {k : Fin 4} (hk : z.val k = p) (i : Fin 4) (hi : vertex p q i ≠ z) :
    f (vertex p q i) = f (vertex p q k) := by
  by_cases hik : i = k
  · rw [hik]
  have ha (t : K) : link p q i k t ≠ z := by
    intro h
    have ht : t = p := by simpa [← h, link, edge, Ne.symm hik] using hk
    exact hi (by rw [← h, ht, link_start])
  have hb (t : K) : link p q k i t ≠ z := by
    intro h
    exact hpq (by simpa [← h, link, edge] using hk.symm)
  rw [← intact hf i k ha q, link_turn, intact hf k i hb q]

private theorem double_vertices (hf : ContinuousOn f ({z}ᶜ : Set (Space p q)))
    (hv : ∀ i, vertex p q i ≠ z → f (vertex p q i) = true)
    (i j : Fin 4) (hij : i ≠ j) (h : link p q i j q ≠ z) :
    f (link p q i j q) = true := by
  by_cases ha : ∀ t, link p q i j t ≠ z
  · rw [intact hf i j ha]
    exact hv i (link_start p q i j ▸ ha p)
  obtain ⟨s, hs⟩ := not_forall.mp ha
  have he : link p q i j s = z := not_not.mp hs
  have hb (t : K) : link p q j i t ≠ z := by
    intro ht
    have hsq : s = q := by
      simpa [link, edge, hij.symm] using congrFun (congrArg Subtype.val (he.trans ht.symm)) j
    exact h (hsq ▸ he)
  rw [link_turn, intact hf j i hb]
  exact hv j (link_start p q j i ▸ hb p)

private theorem on_links (hf : ContinuousOn f ({z}ᶜ : Set (Space p q)))
    (hv : ∀ i, vertex p q i ≠ z → f (vertex p q i) = true)
    (hends : ∀ (x : K) (g : ({x}ᶜ : Set K) → Bool), Continuous g →
      (∀ hx, g ⟨p, hx⟩ = true) → (∀ hx, g ⟨q, hx⟩ = true) → ∀ y, g y = true)
    (i j : Fin 4) (t : K) (ht : link p q i j t ≠ z) : f (link p q i j t) = true := by
  by_cases hij : i = j
  · subst j
    have he : link p q i i t = vertex p q i := by
      refine Subtype.ext (funext fun k ↦ ?_)
      by_cases h : k = i <;> simp [link, vertex, edge, h]
    rw [he] at ht ⊢
    exact hv i ht
  by_cases ha : ∀ s, link p q i j s ≠ z
  · rw [intact hf i j ha]
    exact hv i (link_start p q i j ▸ ha p)
  obtain ⟨x, hx⟩ := not_forall.mp ha
  have he : link p q i j x = z := not_not.mp hx
  have havoid (s : ({x}ᶜ : Set K)) : link p q i j s.val ≠ z :=
    fun h ↦ s.property (link_injective hij (h.trans he.symm))
  have hcont := hf.comp_continuous
    ((continuous_link p q i j).comp continuous_subtypeVal) havoid
  refine hends x _ hcont ?_ ?_ ⟨t, fun h ↦ ht ((congrArg (link p q i j) h).trans he)⟩
  · intro hp
    change f (link p q i j p) = true
    rw [link_start]
    exact hv i (link_start p q i j ▸ havoid ⟨p, hp⟩)
  · intro hq
    exact double_vertices hf hv i j hij (havoid ⟨q, hq⟩)

/-- If a punctured edge has no nonempty relatively clopen subset missing both
endpoints, removing any single point from the frame leaves it preconnected. -/
theorem isPreconnected_puncture (hpq : p ≠ q)
    (hends : ∀ (x : K) (g : ({x}ᶜ : Set K) → Bool), Continuous g →
      (∀ hx, g ⟨p, hx⟩ = true) → (∀ hx, g ⟨q, hx⟩ = true) → ∀ y, g y = true)
    (z : Space p q) : IsPreconnected ({z}ᶜ : Set (Space p q)) := by
  obtain ⟨k, hk⟩ := exists_entry z
  apply isPreconnected_of_forall_constant
  intro g hg
  let b := g (vertex p q k)
  let F : Bool → Bool := fun a ↦ decide (a = b)
  have hF : ContinuousOn (F ∘ g) ({z}ᶜ : Set (Space p q)) :=
    continuous_of_discreteTopology.comp_continuousOn hg
  have hv (i : Fin 4) (hi : vertex p q i ≠ z) : (F ∘ g) (vertex p q i) = true :=
    decide_eq_true (vertices hpq hg hk i hi)
  have hc (y : Space p q) (hy : y ∈ ({z}ᶜ : Set (Space p q))) : g y = b := by
    obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp y.property
    have he : link p q i j t = y := Subtype.ext ht
    apply of_decide_eq_true
    rw [← he]
    exact on_links hF hv hends i j t fun h ↦ hy (he.symm.trans h)
  exact fun x hx y hy ↦ (hc x hx).trans (hc y hy).symm

/-- The frame with irreducible edges remains connected after a single deletion. -/
theorem isConnected_puncture (hpq : p ≠ q)
    (hends : ∀ (x : K) (g : ({x}ᶜ : Set K) → Bool), Continuous g →
      (∀ hx, g ⟨p, hx⟩ = true) → (∀ hx, g ⟨q, hx⟩ = true) → ∀ y, g y = true)
    (z : Space p q) : IsConnected ({z}ᶜ : Set (Space p q)) := by
  let := nontrivial hpq
  obtain ⟨x, hx⟩ := exists_ne z
  exact ⟨⟨x, hx⟩, isPreconnected_puncture hpq hends z⟩

end TopologyByExample.ArclessFrame
