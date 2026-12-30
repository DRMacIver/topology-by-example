/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionColour
public import TopologyByExample.Theorems.MonotoneContractionDense
public import TopologyByExample.Theorems.MonotoneContractionLindelof

/-!
# Countably many separating functions on a contracting subspace

Detect first whether any two chosen time slices agree. Points still
indistinguishable have paths with matching equalities. A second family
of functions distinguishes simultaneous triangles on such paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I] [HereditarilyLindelofSpace Y]

private theorem detect_pair [T4Space X] {e f : Y → X} (he : Continuous e) (hf : Continuous f) :
    ∃ F : Set C(X, ℝ), F.Countable ∧ ∀ x, e x ≠ f x → ∃ g ∈ F, g (e x) ≠ g (f x) := by
  let W := {x | e x ≠ f x}
  let V (g : C(X, ℝ)) := {x | g (e x) ≠ g (f x)}
  have ho (g) : IsOpen (V g) :=
    isOpen_ne_fun (g.continuous.comp he) (g.continuous.comp hf)
  have hsub : W ⊆ ⋃ g, V g := by
    intro x hx
    obtain ⟨g, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hx)
    refine mem_iUnion.mpr ⟨g, ?_⟩
    change g (e x) ≠ g (f x)
    rw [h₀ (mem_singleton _), h₁ (mem_singleton _)]
    exact zero_ne_one
  obtain ⟨F, hc, h⟩ := (HereditarilyLindelofSpace.isLindelof W).elim_countable_subcover V ho hsub
  refine ⟨F, hc, fun _ hx ↦ ?_⟩
  obtain ⟨g, hg, hne⟩ := mem_iUnion₂.mp (h hx)
  exact ⟨g, hg, hne⟩

private theorem detect_times [T4Space X] {I : Type*} {T : Set I} (ht : T.Countable)
    {H : I → Y → X} (hc : ∀ t, Continuous (H t)) :
    ∃ F : Set C(X, ℝ), F.Countable ∧
      ∀ x y, (∀ g ∈ F, ∀ s ∈ T, g (H s x) = g (H s y)) →
        ∀ s ∈ T, ∀ t ∈ T, H s x = H t x ↔ H s y = H t y := by
  choose G hG h using fun s t ↦ detect_pair (hc s) (hc t)
  let F := ⋃ s ∈ T, ⋃ t ∈ T, G s t
  have hF : F.Countable := ht.biUnion fun s _ ↦ ht.biUnion fun t _ ↦ hG s t
  refine ⟨F, hF, ?_⟩
  intro x y hxy s hs t ht
  have hsub : G s t ⊆ F := fun _ hg ↦ mem_iUnion₂.mpr
    ⟨s, hs, mem_iUnion₂.mpr ⟨t, ht, hg⟩⟩
  constructor
  · intro hx
    by_contra hn
    obtain ⟨g, hg, hne⟩ := h s t y hn
    exact hne ((hxy g (hsub hg) s hs).symm.trans
      ((congrArg g hx).trans (hxy g (hsub hg) t ht)))
  · intro hy
    by_contra hn
    obtain ⟨g, hg, hne⟩ := h s t x hn
    exact hne ((hxy g (hsub hg) s hs).trans
      ((congrArg g hy).trans (hxy g (hsub hg) t ht).symm))

/-- A separately continuous contraction of an injection into a monotonically
normal space yields countably many separating functions on a hereditarily
Lindelöf ccc domain. -/
theorem separating_of_paths [MonotonicallyNormalSpace X] [ConnectedSpace I] [SeparableSpace I]
    (H : I → Y → X) (hc : ∀ t, Continuous (H t)) (hd : ∀ x, Continuous fun t ↦ H t x)
    {a b : I} (hi : Function.Injective (H a)) {q : X} (h₁ : ∀ x, H b x = q)
    (hy : HasCountableChainCondition Y) :
    ∃ F : Set C(Y, ℝ), F.Countable ∧ ∀ x y, (∀ f ∈ F, f x = f y) → x = y := by
  have := t4 X
  obtain ⟨m⟩ := operator_exists X
  let T := insert a (range (denseSeq I))
  have ht : T.Countable := (countable_range _).insert _
  obtain ⟨D, hD, hmem⟩ := separable_image m H hc hd h₁ hy
  obtain ⟨G, hG, he⟩ := detect_times ht hc
  obtain ⟨L, hL, hsep⟩ := distinguish_triangles m hD
  have := ht.to_subtype
  have := (hG.union hL).to_subtype
  let φ (p : ↥(G ∪ L) × T) : C(Y, ℝ) := p.1.val.comp ⟨H p.2, hc _⟩
  refine ⟨range φ, countable_range _, ?_⟩
  intro x y hxy
  by_contra hne
  have hm (g) (hg : g ∈ G ∪ L) (s) (hs : s ∈ T) : g (H s x) = g (H s y) :=
    hxy _ (mem_range_self (f := φ) (⟨g, hg⟩, ⟨s, hs⟩))
  have ha := hi.ne hne
  obtain ⟨U, hu, ho, V, hv, ho', hdis⟩ := exists_open_nhds_disjoint_closure ha
  have hat : a ∈ T := mem_insert _ _
  obtain ⟨s, hs, t, ht, hx, hy⟩ := simultaneous_triangles m (hd x) (hd y)
    ha ((h₁ x).trans (h₁ y).symm) ho hu ho' hv hat
    (fun n ↦ mem_insert_of_mem _ (mem_range_self n))
    (he x y fun g hg ↦ hm g (Or.inl hg))
  have h (r z) : H r z ∈ closure D := hmem ⟨(r, z), rfl⟩
  obtain ⟨g, hg, hne⟩ := hsep _ (h a x) _ (h s x) _ (h t x)
    _ (h a y) _ (h s y) _ (h t y) U V hx hy hdis
  exact hne.elim (fun h ↦ h (hm g (Or.inr hg) a hat))
    fun h ↦ h.elim (fun h ↦ h (hm g (Or.inr hg) s hs))
      (fun h ↦ h (hm g (Or.inr hg) t ht))

/-- In particular a nullhomotopic continuous injection suffices. -/
theorem separating_of_nullhomotopic [MonotonicallyNormalSpace X] {e : C(Y, X)}
    (hi : Function.Injective e) (hh : e.Nullhomotopic) (hy : HasCountableChainCondition Y) :
    ∃ F : Set C(Y, ℝ), F.Countable ∧ ∀ x y, (∀ f ∈ F, f x = f y) → x = y := by
  obtain ⟨q, ⟨H⟩⟩ := hh
  refine separating_of_paths (fun t x ↦ H (t, x))
    (fun _ ↦ H.continuous.comp (continuous_const.prodMk continuous_id))
    (fun _ ↦ H.continuous.comp (continuous_id.prodMk continuous_const))
    (a := 0) ?_ (q := q) H.map_one_left hy
  simpa using hi

end TopologyByExample.MonotoneContraction
