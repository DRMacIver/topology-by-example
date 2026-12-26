/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TallReading
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Encode

/-!
# Combining reflection requirements at one correctly guessed stage

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

variable {U U' : ZFSet.{u} → Prop} {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {m n w : ZFSet.{u}}

/-- A property which can be imposed on the cut supplied by diamond. -/
def Reflectable (hg : FinalGeneric I G) (U : ZFSet.{u} → Prop) :=
  ∃ F, Eventual hg F ∧ ∀ δ, Reflects hg δ F → U δ

/-- Two reflectable properties may be required together. -/
theorem Reflectable.and (h : Reflectable hg U) (h' : Reflectable hg U') :
    Reflectable hg (fun δ ↦ U δ ∧ U' δ) := by
  obtain ⟨_, hr, hu⟩ := h
  obtain ⟨_, hr', hu'⟩ := h'
  exact ⟨_, hr.and hr', fun _ hd ↦ ⟨hu _ hd.split.1, hu' _ hd.split.2⟩⟩

/-- A consequence of a reflectable property. -/
theorem Reflectable.imp (h : Reflectable hg U) (k : ∀ δ, U δ → U' δ) :
    Reflectable hg U' := by
  obtain ⟨_, hr, hu⟩ := h
  exact ⟨_, hr, fun _ hd ↦ k _ (hu _ hd)⟩

/-- The cut can be required to exceed any given ordinal below the length. -/
theorem reflect_above (hg : FinalGeneric I G) (ha : a ∈ aleph2In M.carrier) :
    Reflectable hg (fun δ ↦ a ∈ δ) := by
  have hm : a ∈ (M.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem (trans aleph2In_mem ha)
  refine ⟨fun _ β ↦ a ∈ β, ⟨by zfdef, fun _ _ ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ ha,
    fun _ _ hs ↦ hs (ZFSet.mem_insert _ _)⟩⟩, fun δ hd ↦ ?_⟩
  obtain ⟨i, hi⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hd.high.1.2.1
  obtain ⟨_, _, _, _, hb, h⟩ := hd.pairs i hi
  exact hd.high.1.1.isTransitive _ hb h

namespace Campaign

variable (c : Campaign hg T)

include c in
/-- One stage meeting all requirements and reading the exact labelled table. -/
theorem choose (hu : Reflectable hg U) (hb : B ∈ (M.extend _ hg).carrier)
    (hs : B ⊆ ZFSet.prod (aleph2In M.carrier) (letters (aleph1In M.carrier) T)) :
    ∃ δ, ∃ hd : δ ∈ aleph2In M.carrier, aleph1In M.carrier ∈ δ ∧ U δ ∧
      ∃ x, ResponseAt hg T B δ x hd := by
  obtain ⟨_, hr, h⟩ := (reflect_above hg aleph1In_mem_aleph2In).and hu
  obtain ⟨δ, hd, x, hx⟩ := c.cut hr hb hs
  exact ⟨_, hd.index, (h δ hd).1, (h δ hd).2, _, hx⟩

include c in
/-- The first uncountable ordinal is unchanged in the iteration. -/
theorem one : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier :=
  c.pic.alephNatIn_eq c.ch hg 1

include c in
/-- The second uncountable ordinal is unchanged in the iteration. -/
theorem two : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier :=
  c.pic.alephNatIn_eq c.ch hg 2

include c in
/-- The tree is in the last model. -/
theorem last : T ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem c.tree

include c in
/-- The tree is small in the last model. -/
theorem small : Sized (M.extend _ hg).carrier 1 T :=
  ⟨c.last, (souslinTree_empty_and_inj c.last c.souslin).2⟩

end Campaign

/-- Reflect a test indexed by a small parameter set X on countable sequences. -/
def Answers (hg : FinalGeneric I G) (X : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (δ : ZFSet.{u}) :=
  ∀ f, AtStage hg δ f → ∀ t ∈ X, (∃ y ∈ sequences hg, Q f t y) →
    ∃ y, AtStage hg δ y ∧ Q f t y

/-- A version with a single ordinal witness. -/
def OrdAnswers (hg : FinalGeneric I G) (X : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (δ : ZFSet.{u}) :=
  ∀ f, AtStage hg δ f → ∀ t ∈ X, (∃ a ∈ aleph2In M.carrier, Q f t a) →
    ∃ a ∈ δ, Q f t a

end TopologyByExample.Forcing.TightIteration
