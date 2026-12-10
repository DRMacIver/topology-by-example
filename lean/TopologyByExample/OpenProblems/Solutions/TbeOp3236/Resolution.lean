/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.FiberParam
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Dyadic parametrizations from open systems of metric coordinates

A partial lift assigns a continuous parametrization to some coordinates. It depends
only on the corresponding blocks of Cantor bits. Closedness and compactness let us
unite chains of partial lifts. Openness of coordinate saturations supplies lower
semicontinuity at each one-coordinate extension.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem choice_along_chain {E Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [Nonempty Z] {c : Set (Set E)} (hc : IsChain (· ⊆ ·) c) (R : E → Z → Prop)
    (hclosed : ∀ e, IsClosed {z | R e z}) (hex : ∀ S ∈ c, ∃ z, ∀ e ∈ S, R e z) :
    ∃ z, ∀ e ∈ ⋃₀ c, R e z := by
  classical
  rcases c.eq_empty_or_nonempty with rfl | hn
  · exact ⟨Classical.arbitrary Z, by simp⟩
  have := hn.to_subtype
  let U (S : c) := {z | ∀ e ∈ S.val, R e z}
  have hU (S : c) : IsClosed (U S) := by
    simpa only [U, ofPred_forall] using isClosed_biInter fun e (_ : e ∈ S.val) => hclosed e
  have hdir : Directed (· ⊇ ·) U := by
    intro S T
    rcases hc.total S.property T.property with h | h
    · exact ⟨T, fun z hz e he => hz e (h he), Subset.rfl⟩
    · exact ⟨S, Subset.rfl, fun z hz e he => hz e (h he)⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed U hdir
    (fun S => hex S.val S.property) (fun S => (hU S).isCompact) hU
  refine ⟨z, ?_⟩
  rintro e ⟨S, hS, he⟩
  exact (mem_iInter.1 hz ⟨S, hS⟩) e he

private abbrev Bits (I : Type) := I → ℕ → Bool

private abbrev Entry {I : Type} (M : I → Type) [∀ i, MetricSpace (M i)] :=
  Σ i, C(Bits I, M i)

private def support {I : Type} {M : I → Type} [∀ i, MetricSpace (M i)] (S : Set (Entry M)) :=
  Sigma.fst '' S

private def compatible {I X : Type} {M : I → Type} [∀ i, MetricSpace (M i)]
    (q : ∀ i, X → M i) (S : Set (Entry M)) (p : Bits I) (x : X) :=
  ∀ e ∈ S, q e.1 x = e.2 p

private def Good {I X : Type} {M : I → Type} [∀ i, MetricSpace (M i)]
    (q : ∀ i, X → M i) (S : Set (Entry M)) :=
  (∀ e ∈ S, ∀ p t : Bits I, (∀ i ∈ support S, p i = t i) → e.2 p = e.2 t) ∧
  (∀ p, ∃ x, compatible q S p x) ∧ ∀ x, ∃ p, compatible q S p x

private theorem good_sUnion {I X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {M : I → Type} [∀ i, MetricSpace (M i)] (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    {c : Set (Set (Entry M))} (hc : IsChain (· ⊆ ·) c) (hg : ∀ S ∈ c, Good q S) :
    Good q (⋃₀ c) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro e ⟨S, hS, he⟩ p t h
    exact (hg S hS).1 e he p t fun i hi => h i (image_mono (subset_sUnion_of_mem hS) hi)
  · intro p
    exact choice_along_chain hc (fun e x => q e.1 x = e.2 p)
      (fun e => isClosed_eq (hq e.1) continuous_const) (fun S hS => (hg S hS).2.1 p)
  · intro x
    exact choice_along_chain hc (fun e p => q e.1 x = e.2 p)
      (fun e => isClosed_eq continuous_const e.2.continuous) (fun S hS => (hg S hS).2.2 x)

private theorem next_fiber {I X : Type} [TopologicalSpace X] [CompactSpace X]
    {M : I → Type} [∀ i, MetricSpace (M i)] (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y})
    {S : Set (Entry M)} (hS : Good q S) (i : I) :
    let F (p : Bits I) := q i '' {x | compatible q S p x}
    IsClosed {u : Bits I × M i | u.2 ∈ F u.1} ∧
      ∀ O, IsOpen O → IsOpen {p | (F p ∩ O).Nonempty} := by
  classical
  let C : Set (Bits I × X) := {v | compatible q S v.1 v.2}
  have hC : IsClosed C := by
    simpa only [C, compatible, ofPred_forall, comp_apply] using
      isClosed_biInter fun e (_ : e ∈ S) => isClosed_eq
        ((hq e.1).comp continuous_snd) (e.2.continuous.comp continuous_fst)
  constructor
  · have hc := hC.isCompact.image (continuous_fst.prodMk ((hq i).comp continuous_snd))
    convert hc.isClosed using 1
    ext v
    exact ⟨fun ⟨x, hx, he⟩ => ⟨(v.1, x), hx, Prod.ext rfl he⟩,
      fun ⟨w, hw, he⟩ => ⟨w.2, congrArg Prod.fst he ▸ hw, congrArg Prod.snd he⟩⟩
  · intro O hO
    let W := {x | ∃ y ∈ (q i ⁻¹' O), ∀ j ∈ support S, q j x = q j y}
    have hW : IsOpen W := hop _ _ (hO.preimage (hq i))
    have h1 := (hC.inter (hW.isClosed_compl.preimage (continuous_snd (X := Bits I)))).isCompact
    have h2 := (h1.image continuous_fst).isClosed.isOpen_compl
    convert h2 using 1
    ext p
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, hyO⟩ ⟨⟨t, x⟩, ⟨hm, hx⟩, he⟩
      change t = p at he
      subst t
      apply hx
      refine ⟨y, hyO, ?_⟩
      rintro j ⟨e, he, rfl⟩
      exact (hm e he).trans (hy e he).symm
    · intro hp
      obtain ⟨x, hx⟩ := hS.2.1 p
      have hxW : x ∈ W := by
        by_contra hn
        exact hp ⟨(p, x), ⟨hx, hn⟩, rfl⟩
      obtain ⟨y, hy, he⟩ := hxW
      exact ⟨q i y, ⟨y, fun e eh => (he e.1 ⟨e, eh, rfl⟩).symm.trans (hx e eh), rfl⟩, hy⟩

private theorem good_insert {I X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {M : I → Type} [∀ i, MetricSpace (M i)] [∀ i, CompactSpace (M i)]
    (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y})
    {S : Set (Entry M)} (hS : Good q S) (i : I) (hi : i ∉ support S) :
    ∃ u : C(Bits I, M i), Good q (insert ⟨i, u⟩ S) := by
  classical
  have : Nonempty (M i) := Nonempty.map (q i) inferInstance
  let F (p : Bits I) := q i '' {x | compatible q S p x}
  obtain ⟨hc, ho⟩ := next_fiber q hq hop hS i
  obtain ⟨g, hg⟩ := cantor_fiber_parameter F (fun p => by
    obtain ⟨x, hx⟩ := hS.2.1 p
    exact ⟨q i x, x, hx, rfl⟩) hc ho
  let red (p : Bits I) (j : I) := if j ∈ support S then p j else fun _ => false
  have hred : Continuous red := continuous_pi fun j => by
    by_cases hj : j ∈ support S
    · simpa [red, hj] using continuous_apply (A := fun _ : I => ℕ → Bool) j
    · simpa [red, hj] using (continuous_const : Continuous fun _ : Bits I => fun _ : ℕ => false)
  let u : C(Bits I, M i) := ⟨fun p => g (red p, p i), g.continuous.comp
    (hred.prodMk (continuous_apply i))⟩
  have rem (p : Bits I) (e) (he : e ∈ S) : e.2 (red p) = e.2 p :=
    hS.1 e he _ _ (fun j hj => by simp [red, hj])
  have sub : support S ⊆ support (insert ⟨i, u⟩ S) := image_mono (subset_insert _ _)
  refine ⟨u, ?_, ?_, ?_⟩
  · rintro e (rfl | he) p t h
    · have hr : red p = red t := by
        funext j
        by_cases hj : j ∈ support S
        · simp [red, hj, h j (sub hj)]
        · simp [red, hj]
      exact congrArg g (Prod.ext hr (h i ⟨_, Or.inl rfl, rfl⟩))
    · exact hS.1 e he p t fun j hj => h j (sub hj)
  · intro p
    have hm : u p ∈ F (red p) := hg _ ▸ mem_range_self (f := fun c => g (red p, c)) (p i)
    obtain ⟨x, hx, he⟩ := hm
    refine ⟨x, ?_⟩
    rintro e (rfl | hh)
    · exact he
    · exact (hx e hh).trans (rem p e hh)
  · intro x
    obtain ⟨p, hp⟩ := hS.2.2 x
    have hm : q i x ∈ F (red p) := ⟨x, fun e he => (hp e he).trans (rem p e he).symm, rfl⟩
    obtain ⟨c, hc⟩ := hg _ ▸ hm
    let t := Function.update p i c
    have ht (j) (hj : j ∈ support S) : t j = p j := by
      have hji : j ≠ i := fun he => hi (he ▸ hj)
      exact Function.update_of_ne hji _ _
    have hr : red t = red p := by
      funext j
      by_cases hj : j ∈ support S
      · simp [red, hj, ht j hj]
      · simp [red, hj]
    refine ⟨t, ?_⟩
    rintro e (rfl | he)
    · change q i x = g (red t, t i)
      rw [hr, show t i = c from Function.update_self ..]
      exact hc.symm
    · exact (hp e he).trans (hS.1 e he _ _ ht).symm

/-- Suppose compact metric coordinates separate the points of a compact Hausdorff space.
If saturation of an open set under equality of any subfamily of coordinates is open,
the entire space is a continuous image of a Cantor cube (or is empty). -/
theorem dyadic_of_open_coordinates {X I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (M : I → Type) [∀ i, MetricSpace (M i)] [∀ i, CompactSpace (M i)]
    (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y)
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y}) :
    DyadicSpace X := by
  classical
  refine ⟨inferInstance, inferInstance, ?_⟩
  cases isEmpty_or_nonempty X with
  | inl h => exact Or.inl h
  | inr hn =>
    obtain ⟨S, hS, hmax⟩ := zorn_subset {T | Good q T} fun c hc hh =>
      ⟨⋃₀ c, good_sUnion q hq hh hc, fun _ => subset_sUnion_of_mem⟩
    have hs (i : I) : i ∈ support S := by
      by_contra hi
      obtain ⟨u, hu⟩ := good_insert q hq hop hS i hi
      exact hi ⟨⟨i, u⟩, hmax hu (subset_insert _ _) (Or.inl rfl), rfl⟩
    have pick (i : I) : ∃ u : C(Bits I, M i), (⟨i, u⟩ : Entry M) ∈ S := by
      obtain ⟨⟨j, u⟩, hu, rfl⟩ := hs i
      exact ⟨u, hu⟩
    choose u hu using pick
    choose f hf using hS.2.1
    have eqn (p) (i) : q i (f p) = u i p := hf p _ (hu i)
    let emb (x : X) (i : I) := q i x
    have he := (continuous_pi hq).isClosedEmbedding (f := emb) (fun x y h =>
      hsep x y (congrFun h))
    have hfc : Continuous f := he.isEmbedding.continuous_iff.2 (continuous_pi fun i =>
      (u i).continuous.congr (fun p => (eqn p i).symm))
    have hfs : Surjective f := by
      intro x
      obtain ⟨p, hp⟩ := hS.2.2 x
      exact ⟨p, hsep _ _ fun i => (eqn p i).trans (hp _ (hu i)).symm⟩
    exact Or.inr ⟨I × ℕ, fun t => f (Function.curry t),
      hfc.comp (continuous_pi fun i => continuous_pi fun n => continuous_apply (i, n)),
      fun x => by obtain ⟨p, rfl⟩ := hfs x; exact ⟨Function.uncurry p, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
