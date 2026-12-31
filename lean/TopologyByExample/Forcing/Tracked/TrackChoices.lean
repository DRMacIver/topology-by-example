/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Walk
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice

/-!
# Choosing the separating track points

At each countable ordinal choose one later track point adhering to
the projections for every finite combination of the earlier inner
neighbourhoods. There are only countably many such combinations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {E F H A B b z p t r d c : ZFSet.{u}}

namespace Track

/-- A track point witnessing the finite intersections up to `α`. -/
def Cut (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (k E H α x : ZFSet.{u}) : Prop :=
  ∀ F ∈ finSubsetsIn V (aleph1In V), F ⊆ insert α α →
    ∃ U ∈ realsIn V, Sees V T k E U x ∧ ∀ i ∈ F, U ⊆ apply H i

private theorem finite_meet (S : PointList V R k) (hzu : IsUltra V (· ∈ z))
    (h : Pairs V T R k z E t W H) (s : Set ZFSet.{u}) (hs : s.Finite)
    (hm : ∀ i ∈ s, i ∈ aleph1In V) :
    ∃ U ∈ realsIn V, Around V R z U ∧ ∀ i ∈ s, U ⊆ apply H i := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, omega_reals, around_omega S hzu, fun _ h ↦ h.elim⟩
  | @insert i s _ _ ih =>
    obtain ⟨U, hU, hi, hh⟩ := ih fun a ha ↦ hm a (.inr ha)
    have hi1 := hm i (.inl rfl)
    have hH := h.inner_real i hi1
    have h' := Around.inter S.toFarRel (fun _ h _ h' ↦ hzu.inter h h') hU hH hi
      (h.inner_around i hi1)
    refine ⟨_, inter_reals hU hH, h', fun j hj a ha ↦ ?_⟩
    rcases hj with rfl | hj
    exacts [(ZFSet.mem_inter.mp ha).2, hh j hj (ZFSet.mem_inter.mp ha).1]

private theorem exists_cut (hT : T.Internal V) (S : PointList V R k)
    (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (ht : Walk V T R k z E t)
    (h : Pairs V T R k z E t W H) (hα : α ∈ aleph1In V) :
    ∃ c ∈ aleph1In V, α ∈ c ∧ Cut V T k E H α (apply t c) := by
  have h1 := aleph1In_mem (M := V)
  have hα' := succ_mem_aleph1 hα
  have hαV := trans h1 hα'
  have hH := h.inner
  have htV := ht.mem
  have hr := realsIn_mem (V := V)
  obtain ⟨β, hβ, hh⟩ := exists_countable_bound (finSubsetsIn_mem hαV)
    (isCountableIn_finSubsetsIn hαV (isCountableIn_of_mem_aleph1In hα'))
    (R := fun F γ ↦ ∃ U ∈ realsIn V, (∀ i ∈ F, U ⊆ apply H i) ∧
      ∀ c ∈ aleph1In V, γ ∈ c → Sees V T k E U (apply t c))
    (by zfdef [definable_sees hT S hE]) fun F hF ↦ by
      obtain ⟨-, hFs, hFf⟩ := (mem_finSubsetsIn hαV).mp hF
      obtain ⟨U, hU, hi, hu⟩ := finite_meet S hzu h _ hFf.finite
        fun _ h ↦ isOrdinal_aleph1In.isTransitive _ hα' (hFs h)
      obtain ⟨γ, hγ, hc⟩ := ht.late U hU hi
      exact ⟨γ, hγ, U, hU, hu, hc⟩
  obtain ⟨c, hc, hac, hbc⟩ := exists_mem_aleph1In_above hα hβ
  refine ⟨c, hc, hac, fun F hF hs ↦ ?_⟩
  obtain ⟨hFv, -, hFf⟩ := (mem_finSubsetsIn h1).mp hF
  obtain ⟨γ, hγ, U, hU, hu, ht⟩ := hh F ((mem_finSubsetsIn hαV).mpr ⟨hFv, hs, hFf⟩)
  exact ⟨U, hU, ht c hc ((isOrdinal_aleph1In.mem hc).isTransitive _ hbc hγ), hu⟩

theorem Walk.exists_cuts (ht : Walk V T R k z E t) (hT : T.Internal V)
    (S : PointList V R k) (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V)
    (h : Pairs V T R k z E t W H) :
    ∃ d ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) d ∧ ∀ α ∈ aleph1In V,
      α ∈ apply d α ∧ Cut V T k E H α (apply t (apply d α)) := by
  have h1 := aleph1In_mem (M := V)
  have hF := finSubsetsIn_mem h1
  have hH := h.inner
  have htV := ht.mem
  have hr := realsIn_mem (V := V)
  exact exists_selector_of_definable h1 h1
    (P := fun α c ↦ α ∈ c ∧ Cut V T k E H α (apply t c))
    (by unfold Cut; zfdef [definable_sees hT S hE])
    fun _ hα ↦ exists_cut hT S hzu hE ht h hα

end Track

end TopologyByExample.Forcing.Tracked
