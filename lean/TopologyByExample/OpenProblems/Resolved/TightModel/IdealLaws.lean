/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealRestriction

/-!
# Ideal laws for the trace on the smaller model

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

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- Once directedness has been reflected, the remaining ideal axioms
follow from closure under subsets in the larger model. -/
theorem laws (l : Lift V W) (hm : L ∈ V) (hi : IdealAt W ZFSet.omega S J)
    (he : ∀ A, A ∈ L ↔ A ∈ V ∧ A ∈ J)
    (hd : Directed V ZFSet.omega L) : IdealAt V ZFSet.omega S L := by
  refine ⟨fun A ha ↦ ?_, fun A ha hs hf ↦ ?_, fun A ha B hb hs ↦ ?_,
    fun A ha B hb ↦ ?_, hd⟩
  · obtain ⟨hs, hc⟩ := hi.1 _ ((he _).mp ha).2
    exact ⟨hs, l.countable (trans hm ha) hc⟩
  · have hf' := CohenSymmetry.finite_out ((finite_iff V _).mp hf)
    exact (he _).mpr ⟨ha, hi.2.1 _ (l.sub ha) hs
      ((finite_iff W _).mpr (CohenSymmetry.finite_in (l.sub ha) hf'))⟩
  · exact (he _).mpr ⟨hb, hi.2.2.1 _ ((he _).mp ha).2 B (l.sub hb) hs⟩
  obtain ⟨C, hc, hA, hB⟩ := hi.2.2.2.1 _ ((he _).mp ha).2 _ ((he _).mp hb).2
  have hu := union_mem (trans hm ha) (trans hm hb)
  refine ⟨A ∪ B, (he _).mpr ⟨hu, hi.2.2.1 _ hc _ (l.sub hu) ?_⟩,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hA h) fun h ↦ hB h

/-- A countable initial segment suffices to witness failure of
orthogonality for an earlier stationary set. -/
theorem segment (l : Lift V W) (h : Tall W S J) (hj : J ∈ W)
    (hd : D ∈ V) (hs : D ⊆ S) (hst : IsStationaryIn V D) :
    ∃ B ∈ V, IsCountableIn V B ∧ B ⊆ D ∧
      ∃ A ∈ J, A ⊆ B ∧ Set.Infinite {i | i ∈ A} := by
  obtain ⟨A, ha, had, hi⟩ := h.2.2 _ (l.sub hd) hs (l.stat _ hd hst)
  obtain ⟨δ, hδ, hA⟩ := countable_cut (trans hj ha) (h.2.1.1 _ ha).2
    (fun _ h' ↦ h.1.1 (hs (had h')))
  rw [l.one] at hδ
  have hm := trans aleph1In_mem hδ
  have hb := inter_mem hd hm
  exact ⟨_, hb, isCountableIn_of_subset hb hm (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_mem_aleph1In hδ), fun _ h ↦ (ZFSet.mem_inter.mp h).1, _,
    ha, fun _ h ↦ ZFSet.mem_inter.mpr ⟨had h, hA h⟩, hi⟩

/-- An earlier reading for a final name, with all closure tests. -/
structure Ready (hg : FinalGeneric I G) (δ : ZFSet.{u}) (hd : δ ∈ aleph2In M.carrier)
    (E : Data (M.extend _ hg).carrier) (n : Numbers (M.extend _ hg).carrier) (x : ZFSet.{u})
    : Prop extends Restriction (stage hg hd).carrier E n δ x where
  /-- Room for every countable ordinal. -/
  above : aleph1In (stage hg hd).carrier ⊆ δ
  /-- The length of the iteration. -/
  two : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier
  /-- Reflection of all three requests. -/
  closed : n.ClosedAt E hg δ

end IdealCase

end TopologyByExample.Forcing.TightIteration
