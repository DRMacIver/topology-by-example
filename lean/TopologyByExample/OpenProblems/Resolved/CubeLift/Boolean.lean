/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeLift.Next

/-!
# Boolean laws for the representatives

As in `BorelLifting`, enumerate the measurable sets by the countable
ordinals and choose representatives by recursion. At any point of the
space the lifted membership pattern on three measurable sets occurs on
a set of positive measure inside each clopen neighbourhood. This gives
all Boolean laws and preservation of clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory MeasurableSpace
open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] [MeasurableSpace X] {μ : Measure X}

private theorem matching (hl : Local μ) {A f : OmegaOne → Set X}
    (hf : ∀ a, Respects μ A f a (f a)) {x : X} {U : Set X} (hu : IsClopen U) (hx : x ∈ U)
    (i j k : OmegaOne) {P : X → Prop} (hp : ∀ᵐ y ∂μ, P y) :
    ∃ y ∈ U, P y ∧ (x ∈ f i ↔ y ∈ A i) ∧ (x ∈ f j ↔ y ∈ A j) ∧
      (x ∈ f k ↔ y ∈ A k) := by
  classical
  let sign (a : OmegaOne) := (a,decide (x ∈ f a))
  let s := ({sign i,sign j,sign k} : Finset (OmegaOne × Bool))
  have hc : x ∈ cell f s := by
    simp only [cell,mem_ofPred,s,Finset.mem_insert,Finset.mem_singleton,forall_eq_or_imp,
      forall_eq,sign,decide_eq_true_eq,and_self,iff_self]
  have hn := cell_pos hl (s := s) (fun p _ ↦ hf p.1) hc U hu hx
  by_contra he
  refine hn (measure_eq_zero_iff_ae_notMem.mpr ?_)
  filter_upwards [hp] with y hy
  intro h
  have heq (a : OmegaOne) (ha : sign a ∈ s) : x ∈ f a ↔ y ∈ A a :=
    (hc _ ha).trans (h.2 _ ha).symm
  exact he ⟨y,h.1,hy,heq i (by simp [s]),heq j (by simp [s]),heq k (by simp [s])⟩

theorem lifting (hl : Local μ) (hcard : #{A : Set X | MeasurableSet A} ≤ #OmegaOne)
    (hcl : ∀ U : Set X, IsClopen U → MeasurableSet U) :
    ∃ θ : Set X → Set X,
      (∀ A, MeasurableSet A → MeasurableSet (θ A) ∧ μ (symmDiff (θ A) A) = 0) ∧
      θ ∅ = ∅ ∧ θ univ = univ ∧
      (∀ A B, MeasurableSet A → MeasurableSet B → μ (symmDiff A B) = 0 → θ A = θ B) ∧
      (∀ A B, MeasurableSet A → MeasurableSet B → θ (A ∩ B) = θ A ∩ θ B) ∧
      (∀ A, MeasurableSet A → θ Aᶜ = (θ A)ᶜ) ∧
      (∀ U, IsClopen U → U ⊆ θ U) := by
  classical
  have : Nonempty {A : Set X // MeasurableSet A} := ⟨∅,.empty⟩
  obtain ⟨g⟩ := hcard
  let e : OmegaOne → {A : Set X // MeasurableSet A} := invFun g
  have he : Surjective e := invFun_surjective g.injective
  choose i hi using he
  obtain ⟨f,hf⟩ := representatives hl (fun a ↦ (e a).val) (fun a ↦ (e a).property)
  let θ (A : Set X) := if h : MeasurableSet A then f (i ⟨A,h⟩) else ∅
  have hθ {A} (h : MeasurableSet A) : θ A = f (i ⟨A,h⟩) := dite_eq_left h
  have key {A B C : Set X} (ha : MeasurableSet A) (hb : MeasurableSet B)
      (hc : MeasurableSet C) {x : X} {U : Set X} (hu : IsClopen U) (hx : x ∈ U)
      {P : X → Prop} (hp : ∀ᵐ y ∂μ, P y) :
      ∃ y ∈ U, P y ∧ (x ∈ θ A ↔ y ∈ A) ∧ (x ∈ θ B ↔ y ∈ B) ∧ (x ∈ θ C ↔ y ∈ C) := by
    have hm := matching hl (fun a ↦ (hf a).2.2) hu hx (i ⟨A,ha⟩) (i ⟨B,hb⟩) (i ⟨C,hc⟩) hp
    simpa only [hθ ha,hθ hb,hθ hc,hi] using hm
  have match3 {A B C : Set X} (ha : MeasurableSet A) (hb : MeasurableSet B)
      (hc : MeasurableSet C) (x : X) :
      ∃ y, (x ∈ θ A ↔ y ∈ A) ∧ (x ∈ θ B ↔ y ∈ B) ∧ (x ∈ θ C ↔ y ∈ C) := by
    obtain ⟨y,_,_,h⟩ :=
      key ha hb hc isClopen_univ (mem_univ x) (Eventually.of_forall fun _ ↦ trivial)
    exact ⟨y,h⟩
  refine ⟨θ,fun A ha ↦ ?_,?_,?_,fun A B ha hb heq ↦ ?_,fun A B ha hb ↦ ?_,
    fun A ha ↦ ?_,fun U hu x hx ↦ ?_⟩
  · rw [hθ ha,measure_symmDiff_eq_zero_iff]
    exact ⟨(hf _).1,by simpa only [hi] using (hf (i ⟨A,ha⟩)).2.1⟩
  · ext x
    obtain ⟨y,h,_⟩ := match3 .empty .empty .empty x
    exact h
  · ext x
    obtain ⟨y,h,_⟩ := match3 .univ .univ .univ x
    exact h
  · ext x
    have hp := eventuallyEqSet_iff.mp (measure_symmDiff_eq_zero_iff.mp heq)
    obtain ⟨y,_,h,h₁,h₂,_⟩ := key ha hb hb isClopen_univ (mem_univ x) hp
    exact h₁.trans (h.trans h₂.symm)
  · ext x
    obtain ⟨y,h₁,h₂,h₃⟩ := match3 (ha.inter hb) ha hb x
    exact h₁.trans (and_congr h₂.symm h₃.symm)
  · ext x
    obtain ⟨y,h₁,h₂,_⟩ := match3 ha.compl ha ha x
    exact h₁.trans (not_congr h₂.symm)
  · have hm := hcl U hu
    obtain ⟨y,hy,_,h,_⟩ := key hm hm hm hu hx (Eventually.of_forall fun _ ↦ trivial)
    exact h.mpr hy

end TopologyByExample.OpenProblems.Resolved.CubeLift
