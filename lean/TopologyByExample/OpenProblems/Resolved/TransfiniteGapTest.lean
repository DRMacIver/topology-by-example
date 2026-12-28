/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSweep
public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCovers
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic

/-!
# Essentiality of the ternary tests with extra cube coordinates

If the mixed-difference class has no primitive on a compact space mapping
to the base, the two ternary covers remain essential together with all
coordinate tests on an arbitrary finite cube over that space.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Lists
open Filter Topology Set
open scoped unitInterval

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- A two-cochain, extended by zero to other degrees. -/
def embed (h : Two X) : Co X
  | [x, y, z] => h x y z
  | _ => 0

/-- A one-cochain, extended by zero to other degrees. -/
def edgeCo (b : X → X → Bit) : Co X
  | [x, y] => b x y
  | _ => 0

omit [TopologicalSpace X] in
private theorem d_length (a : Co X) (l : List X) (ha : ∀ w, w.length + 1 = l.length → a w = 0) :
    d a l = 0 := by
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    rw [d, ha _ rfl, zero_add]
    exact ih _ fun w hw ↦ ha (x :: w) (by simp [hw])

omit [TopologicalSpace X] in
private theorem embed_len (h : Two X) (l : List X) (hl : l.length ≠ 3) :
    embed h l = 0 := by
  match l with
  | [] | [_] | [_, _] | _ :: _ :: _ :: _ :: _ => rfl
  | [_, _, _] => exact (hl rfl).elim

/-- A closed two-cochain gives a closed cochain on lists. -/
theorem closed_embed {h : Two X} (hh : Closed h) : Away (d (embed h)) univ := by
  intro p _
  obtain ⟨U, hu, he⟩ := (hh p).exists_mem_of_smallSets
  refine ⟨U, hu, fun l hl ↦ ?_⟩
  by_cases hlen : l.length = 4
  · match l with
    | [x, y, z, v] =>
      have ht := he x (hl x (by simp)) y (hl y (by simp)) z (hl z (by simp)) v (hl v (by simp))
      simp only [d, embed]
      grind only
    | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ :: _ => simp at hlen
  exact d_length _ _ fun w hw ↦ embed_len h w (by omega)

/-- A fixed primitive continues to work after extension by zero to all lists. -/
theorem fixed_embed {h : Two X} {K : Set X} {b : X → X → Bit}
    (hb : ∀ p ∈ K, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn h b U) :
    Away (embed h + d (edgeCo b)) K := by
  intro p hp
  obtain ⟨U, hu, he⟩ := (hb p hp).exists_mem_of_smallSets
  refine ⟨U, hu, fun l hl ↦ ?_⟩
  by_cases hn : l.length = 3
  · match l with
    | [x, y, z] =>
      have ht := he x (hl x (by simp)) y (hl y (by simp)) z (hl z (by simp))
      simp only [Pi.add_apply, d, embed, edgeCo]
      grind only
    | [] | [_] | [_, _] | _ :: _ :: _ :: _ :: _ => simp at hn
  rw [Pi.add_apply, embed_len _ _ hn, zero_add]
  refine d_length _ _ fun w hw ↦ ?_
  match w with
  | [] | [_] | _ :: _ :: _ :: _ => rfl
  | [_, _] => exact (hn hw.symm).elim

/-- Local primitives extend to the cochains on lists. -/
theorem exact_embed {h : Two X} {K : Set X} (he : ExactNear h K) :
    ∃ b : Co X, b [] = 0 ∧ Away (embed h + d b) K := by
  obtain ⟨b, hb⟩ := he
  exact ⟨edgeCo b, rfl, fixed_embed hb⟩

/-- Nontriviality before any cylinder factors are added. -/
theorem test_zero {h : Two X} (he : ¬ ExactNear h univ) (u : Fin 0 → X → I) :
    Test u (embed h) := by
  rintro _ _ ⟨b, -, hb⟩
  apply he
  refine ⟨fun x y ↦ b [x, y], fun p hp ↦ ?_⟩
  obtain ⟨U, hu, hU⟩ := hb p hp
  filter_upwards [eventually_smallSets_subset.mpr hu] with V hv x hx y hy z hz
  have ht := hU [x, y, z] (by simp [In, hv hx, hv hy, hv hz])
  simp only [Pi.add_apply, sweep, embed, d] at ht
  grind only

/-- Adjoining a coordinate preserves the test for a map into the compact base. -/
theorem test_cylinder [CompactSpace X] {u : Fin n → X → I} {f : X → Z}
    (hf : Continuous f) (hu : ∀ i, Continuous (u i))
    (he : Test u (embed (pull f obstruction))) :
    Test (longer u) (embed (pull (f ∘ Prod.fst) obstruction)) := by
  have e : embed (pull (f ∘ (Prod.fst : X × I → X)) obstruction) =
      pre Prod.fst (embed (pull f obstruction)) := by
    funext l
    match l with
    | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ => rfl
  rw [e]
  exact he.longer hu rfl (closed_embed (obstruction_closed.pull hf))

/-- Disjoint sets subordinate to the complements of opposite walls. -/
def Sides (u : X → I) (P Q : Set X) : Prop :=
  IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧ (∀ x ∈ P, u x ≠ 1) ∧ (∀ x ∈ Q, u x ≠ 0)

private theorem exists_bit [NormalSpace X] {P Q C : Set X} {u : X → I} (hu : Continuous u)
    (hp : Sides u P Q) (hc : IsClosed C) (hs : C ⊆ P ∪ Q) :
    ∃ q : X → Bit, (∀ p, (u p = 0 → ∀ᶠ x in 𝓝 p, q x = 0) ∧
      (u p = 1 → ∀ᶠ x in 𝓝 p, q x = 1)) ∧ ∀ p ∈ C, ∃ r, ∀ᶠ x in 𝓝 p, q x = r := by
  classical
  let A := (u ⁻¹' {0}) ∪ (C \ Q)
  let B := (u ⁻¹' {1}) ∪ (C \ P)
  have ha : IsClosed A := (isClosed_singleton.preimage hu).union (hc.sdiff hp.2.1)
  have hb : IsClosed B := (isClosed_singleton.preimage hu).union (hc.sdiff hp.1)
  have hd : A ⊆ Bᶜ := by
    rintro x (h | h) (e | e)
    · exact zero_ne_one ((show u x = 0 from h).symm.trans e)
    · exact hp.2.2.2.2 x ((hs e.1).resolve_left e.2) h
    · exact hp.2.2.2.1 x ((hs h.1).resolve_right h.2) e
    · exact h.2 ((hs e.1).resolve_left e.2)
  obtain ⟨V, hv, he, hf⟩ := normal_exists_closure_subset ha hb.isOpen_compl hd
  let q : X → Bit := fun x ↦ if x ∈ V then 0 else 1
  have h₀ : ∀ p ∈ A, ∀ᶠ x in 𝓝 p, q x = 0 := by
    intro p h
    filter_upwards [hv.mem_nhds (he h)] with x hx
    exact ite_eq_left hx
  have h₁ : ∀ p ∈ B, ∀ᶠ x in 𝓝 p, q x = 1 := by
    intro p h
    have ht : p ∈ (closure V)ᶜ := fun e ↦ hf e h
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds ht] with x hx
    exact ite_eq_right (fun e ↦ hx (subset_closure e))
  refine ⟨q, fun p ↦ ⟨fun h ↦ h₀ p (.inl h), fun h ↦ h₁ p (.inl h)⟩, fun p h ↦ ?_⟩
  by_cases e : p ∈ P
  · exact ⟨0, h₀ p (.inr ⟨h, disjoint_left.mp hp.2.2.1 e⟩)⟩
  · exact ⟨1, h₁ p (.inr ⟨h, e⟩)⟩

/-- The two ternary regions and the n disjoint wall refinements cannot cover. -/
theorem Test.misses [NormalSpace X] {f : X → Z} {u : Fin n → X → I} (hf : Continuous f)
    (hu : ∀ i, Continuous (u i)) (he : Test u (embed (pull f obstruction)))
    {R S : Set X} (hr : Region f rows R) (hs : Region f cols S)
    {P Q : Fin n → Set X} (hp : ∀ i, Sides (u i) (P i) (Q i)) :
    ∃ x, x ∉ R ∪ S ∧ ∀ i, x ∉ P i ∪ Q i := by
  by_contra! h
  have hx : (R ∪ S)ᶜ ⊆ ⋃ i, P i ∪ Q i := fun x hx ↦ mem_iUnion.mpr (h x hx)
  obtain ⟨C, hC, hcl, hsub⟩ := exists_subset_iUnion_closure_subset
    (hr.1.union hs.1).isClosed_compl (fun i ↦ (hp i).1.union (hp i).2.1)
    (fun _ _ ↦ toFinite _) hx
  choose q hq hq' using fun i ↦ exists_bit (hu i) (hp i) isClosed_closure (hsub i)
  have hk : (⋃ i, C i)ᶜ ⊆ R ∪ S := by
    intro x hx
    exact by_contra fun e ↦ hx (hC e)
  obtain ⟨b, hb, hd⟩ := exact_embed
    (exactNear_of_regions hf (isOpen_iUnion hcl).isClosed_compl hr hs hk)
  refine he q hq ⟨sweep q b, Adapted.away hq hb, ?_⟩
  rw [d_sweep, ← sweep_add]
  intro p _
  by_cases e : p ∈ ⋃ i, C i
  · obtain ⟨i, hi⟩ := mem_iUnion.mp e
    obtain ⟨r, ht⟩ := hq' i p (subset_closure hi)
    exact away_sweep (show (embed (pull f obstruction) + d b) [] = 0 from zero_add 0) q p i r ht
  · exact hd.sweep q p e

end Lists
end TopologyByExample.OpenProblems.Resolved.Gap
