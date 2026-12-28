/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapBlocks
public import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic

/-!
# Essential systems of closed pairs from the signed obstruction

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y J : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed pair with disjoint entries. -/
def Good (A : Bool → Set Y) : Prop :=
  IsClosed (A false) ∧ IsClosed (A true) ∧ Disjoint (A false) (A true)

/-- Two open sets responding to a pair, each avoiding the opposite entry. -/
def Sides (A : Bool → Set Y) (U V : Set Y) : Prop :=
  IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ Disjoint U (A true) ∧ Disjoint V (A false)

/-- No choice of responses covers the space. -/
def Hard (A : J → Bool → Set Y) : Prop :=
  ¬ ∃ U V : J → Set Y, (∀ i, Sides (A i) (U i) (V i)) ∧ ∀ y, ∃ i, y ∈ U i ∪ V i

/-- The two complementary responses to a repeated pair would already cover. -/
theorem Hard.injective {A : J → Bool → Set Y} (h : Hard A) (ha : ∀ i, Good (A i)) :
    Function.Injective A := by
  classical
  intro i j e
  by_contra hn
  let U (k : J) := if k = i then (A i true)ᶜ else ∅
  let V (k : J) := if k = j then (A j false)ᶜ else ∅
  apply h
  refine ⟨U,V,fun k ↦ ?_,fun y ↦ ?_⟩
  · by_cases hk : k = i
    · subst k
      simpa [Sides,U,V,hn,disjoint_compl_left] using (ha i).2.1.isOpen_compl
    by_cases hj : k = j
    · subst k
      simpa [Sides,U,V,hk,disjoint_compl_left] using (ha j).1.isOpen_compl
    simp [Sides,U,V,hk,hj]
  · by_cases hy : y ∈ A i true
    · refine ⟨j,.inr ?_⟩
      simp only [V,ite_true,mem_compl_iff,← e]
      exact disjoint_right.mp (ha i).2.2 hy
    exact ⟨i,.inl (by simpa [U] using hy)⟩

private theorem exists_bit [NormalSpace Y] {A : Bool → Set Y} {U V C : Set Y}
    (hg : Good A) (hp : Sides A U V) (hc : IsClosed C) (hs : C ⊆ U ∪ V) :
    ∃ q : Y → F, (∀ b p, p ∈ A b → ∀ᶠ x in 𝓝 p, q x = value b) ∧ ∀ p ∈ C, Quiet q p := by
  classical
  let S := A false ∪ (C \ V)
  let T := A true ∪ (C \ U)
  have ha : IsClosed S := hg.1.union (hc.sdiff hp.2.1)
  have hb : IsClosed T := hg.2.1.union (hc.sdiff hp.1)
  have hd : S ⊆ Tᶜ := by
    rintro x (h | h) (e | e)
    · exact disjoint_left.mp hg.2.2 h e
    · exact disjoint_left.mp hp.2.2.2.2 ((hs e.1).resolve_left e.2) h
    · exact disjoint_left.mp hp.2.2.2.1 ((hs h.1).resolve_right h.2) e
    · exact h.2 ((hs e.1).resolve_left e.2)
  obtain ⟨W,hw,he,hf⟩ := normal_exists_closure_subset ha hb.isOpen_compl hd
  let q : Y → F := fun x ↦ if x ∈ W then 0 else 1
  have h₀ : ∀ p ∈ S, ∀ᶠ x in 𝓝 p, q x = 0 := by
    intro p h
    filter_upwards [hw.mem_nhds (he h)] with x hx
    exact ite_eq_left hx
  have h₁ : ∀ p ∈ T, ∀ᶠ x in 𝓝 p, q x = 1 := by
    intro p h
    have ht : p ∈ (closure W)ᶜ := fun e ↦ hf e h
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds ht] with x hx
    exact ite_eq_right (fun e ↦ hx (subset_closure e))
  refine ⟨q, fun b p h ↦ ?_,fun p h ↦ ?_⟩
  · cases b
    · exact h₀ p (.inl h)
    · exact h₁ p (.inl h)
  by_cases e : p ∈ U
  · exact ⟨0,h₀ p (.inr ⟨h,disjoint_left.mp hp.2.2.1 e⟩)⟩
  · exact ⟨1,h₁ p (.inr ⟨h,e⟩)⟩

/-- Shrink the domains to obtain local constancy of at least one bit everywhere. -/
theorem bits_of_cover [NormalSpace Y] [Finite J] {A : J → Bool → Set Y}
    (ha : ∀ i, Good (A i)) (h : ¬ Hard A) :
    ∃ q : J → Y → F, (∀ i b p, p ∈ A i b → ∀ᶠ x in 𝓝 p, q i x = value b) ∧
      ∀ p, ∃ i, Quiet (q i) p := by
  obtain ⟨U,V,hp,he⟩ := not_not.mp h
  have hx : (univ : Set Y) ⊆ ⋃ i, U i ∪ V i := fun x _ ↦ mem_iUnion.mpr (he x)
  obtain ⟨C,hC,_,hsub⟩ := exists_subset_iUnion_closure_subset
    isClosed_univ (fun i ↦ (hp i).1.union (hp i).2.1) (fun _ _ ↦ toFinite _) hx
  choose q hq hq' using fun i ↦ exists_bit (ha i) (hp i) isClosed_closure (hsub i)
  refine ⟨q,hq,fun p ↦ ?_⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hC (mem_univ p))
  exact ⟨i,hq' i p (subset_closure hi)⟩

/-- The three pairs and all coordinate pairs obstruct simultaneous responses. -/
theorem Test.hard [NormalSpace Y] {n : ℕ} {g : X → Z × I} {v : Fin n → X → I}
    (ht : Test g v) {A : Fin 3 ⊕ Fin n → Bool → Set Y} (ha : ∀ i, Good (A i))
    {f : X → Y} (hf : Continuous f)
    (h₁ : ∀ i b x, g x ∈ face i b → f x ∈ A (.inl i) b)
    (h₂ : ∀ i b x, v i x = endAt b → f x ∈ A (.inr i) b) : Hard A := by
  by_contra h
  obtain ⟨q,hq,hz⟩ := bits_of_cover ha h
  obtain ⟨x,he,hu⟩ := ht.misses (q := fun i ↦ q (.inl i) ∘ f) (u := fun i ↦ q (.inr i) ∘ f)
    (fun i b y hy ↦ hf.continuousAt.eventually (hq _ b _ (h₁ i b y hy)))
    (fun i b y hy ↦ hf.continuousAt.eventually (hq _ b _ (h₂ i b y hy)))
  obtain ⟨i,hi⟩ := hz (f x)
  cases i with
  | inl i => exact he i (hi.pre hf)
  | inr i => exact hu i (hi.pre hf)

end TopologyByExample.OpenProblems.Resolved.GapProduct
