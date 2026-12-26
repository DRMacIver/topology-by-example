/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Windows

/-!
# Reflection of existential tests on countable sequences

Use an intermediate stage closed under witness bounds. Several requirements
can be imposed at once, including support bounds for a table of incidences.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {δ a A : ZFSet.{u}} {R T : ZFSet.{u} → ZFSet.{u} → Prop} {hG : FinalGeneric S G}

/-- A stage of uncountable cofinality with cofinally many successful tests. -/
structure Reflects (hG : FinalGeneric S G) (δ : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Its index is strictly below the length of the iteration. -/
  index : δ ∈ aleph2In M.carrier
  /-- Countable subsets of the index are bounded even in the last model. -/
  high : HighLimit (M.extend _ hG).carrier δ
  /-- Every bound below this stage is passed by another successful pair. -/
  pairs : ∀ i ∈ δ, ∃ α ∈ δ, i ∈ α ∧ ∃ β ∈ δ, R α β

/-- A reflection stage can be used for any consequence of the stage requirement. -/
theorem Reflects.imp (h : Reflects hG δ R) (ht : ∀ α β, R α β → T α β) :
    Reflects hG δ T := by
  refine ⟨h.index, h.high, fun i hi ↦ ?_⟩
  obtain ⟨α, ha, hi', β, hb, hr⟩ := h.pairs i hi
  exact ⟨_, ha, hi', _, hb, ht α β hr⟩

/-- Reflection applies to each requirement in a conjunction. -/
theorem Reflects.split (h : Reflects hG δ (fun α β ↦ R α β ∧ T α β)) :
    Reflects hG δ R ∧ Reflects hG δ T :=
  ⟨h.imp (fun _ _ ↦ And.left), h.imp (fun _ _ ↦ And.right)⟩

/-- Reflection points can be chosen above any given stage. -/
theorem Eventual.reflect (hr : Eventual hG R) (hc : CHIn M.carrier) (hp : AllPicOn S A)
    (ha : a ∈ aleph2In M.carrier) : ∃ δ, a ∈ δ ∧ Reflects hG δ R := by
  let W := (M.extend _ hG).carrier
  have he : aleph2In W = aleph2In M.carrier := hp.alephNatIn_eq hc hG 2
  have hMW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have haW := hMW (trans aleph2In_mem ha)
  have h0 : Eventual hG (fun _ β ↦ a ∈ β) := by
    refine ⟨by zfdef, fun _ _ ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ ha, ?_⟩⟩
    exact fun _ _ hs ↦ hs (ZFSet.mem_insert _ _)
  have h1 : Eventual hG (fun α β ↦ α ∈ β) := by
    refine ⟨by zfdef, fun α hα ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ hα, ?_⟩⟩
    exact fun _ _ hs ↦ hs (ZFSet.mem_insert _ _)
  have hall := h1.and (h0.and hr)
  have hstep : ∀ α ∈ aleph2In W, ∃ β ∈ aleph2In W, α ∈ β ∧ (a ∈ β ∧ R α β) := by
    rw [he]
    intro α hα
    obtain ⟨β, hb, hs⟩ := hall.later α hα
    exact ⟨β, hb, hs _ hb (fun _ hx ↦ hx)⟩
  obtain ⟨δ, hd, hl, hs⟩ := exists_closed (h0.and hr).definable hstep
  rw [he] at hd
  have hh : Reflects hG δ (fun α β ↦ a ∈ β ∧ R α β) := ⟨hd, hl, hs⟩
  rcases ZFSet.eq_empty_or_nonempty δ with heq | ⟨i, hi⟩
  · exact (hl.1.2.1 heq).elim
  obtain ⟨_, _, _, _, hb, ha', _⟩ := hs i hi
  exact ⟨_, hl.1.1.isTransitive _ hb ha', hh.split.2⟩

/-- At a reflection point, positive existential tests on stage sequences have
witnesses among the sequences of the very same stage. -/
theorem Reflects.witness (h : Reflects hG δ (Supplies hG R)) (hp : CSIterAllProper M S)
    {x : ZFSet.{u}} (hx : AtStage hG δ x) (hy : ∃ y ∈ sequences hG, R x y) :
    ∃ y, AtStage hG δ y ∧ R x y := by
  have hδ := h.high.1.1
  obtain ⟨i, hi, hx'⟩ := at_earlier_stage hG hp
    (h.high.down (subset_genericExtension _ hG.one_mem)) hx
  obtain ⟨α, ha, hia, β, hb, hs⟩ := h.pairs _ hi
  obtain ⟨y, -, hy', hr⟩ := hs x hx.last
    (hx'.mono (isOrdinal_aleph2In.isTransitive _ h.index ha)
      ((hδ.mem ha).isTransitive _ hia)) hy
  exact ⟨y, hy'.mono h.index (hδ.isTransitive _ hb), hr⟩

/-- Reflect any definable family of existential tests on countable ordinal sequences,
arbitrarily high in the iteration. -/
theorem reflect_tests (hG : FinalGeneric S G) (hc : CHIn M.carrier) (hp : AllPicOn S A)
    (ha : a ∈ aleph2In M.carrier) (hr : Definable2 (M.extend _ hG).carrier R) :
    ∃ δ, a ∈ δ ∧ δ ∈ aleph2In M.carrier ∧ HighLimit (M.extend _ hG).carrier δ ∧
      ∀ x, AtStage hG δ x → (∃ y ∈ sequences hG, R x y) → ∃ y, AtStage hG δ y ∧ R x y := by
  obtain ⟨δ, h, hs⟩ := (supplies hG hc hp hr).reflect hc hp ha
  exact ⟨δ, h, hs.index, hs.high, fun _ ↦ hs.witness hp.proper⟩

end TopologyByExample.Forcing.StageReflection
