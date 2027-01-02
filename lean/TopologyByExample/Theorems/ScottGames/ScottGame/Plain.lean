/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.ColumnGame

/-!
# Unrestricted countable sets as profiles

All the profiles except the least point are countable. They form a
hereditary family which is not compact in the cube. The Scott space
itself is compact and coherent, but not core-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

/-- In this example all the restrictions coincide. The tail property
only asks for limits known to be countable. -/
def plain : System where
  allow _ E := E.Countable
  restrict _ h he := he.mono h
  one _ _ := countable_singleton _
  small h := h
  tails _ _ _ f E h hc := by
    obtain ⟨e, _, he⟩ := Rows.diag f E h (fun _ _ ↦ True) (fun _ ↦ Eventually.of_forall
      fun _ ↦ trivial)
    let B n := limSet f E ∪ ⋃ k ≥ n, E (e k)
    refine ⟨e, B, fun n ↦ hc.union ((to_countable (Ici n)).biUnion fun k _ ↦ h (e k)),
      ?_, fun n _ ha ↦ Or.inr (mem_iUnion₂.mpr ⟨n, le_rfl, ha⟩),
      fun a ↦ ⟨?_, fun ha _ ↦ Or.inl ha⟩⟩
    · rintro m n hmn a (ha | ha)
      · exact Or.inl ha
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp ha
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hmn.trans hi, hi'⟩)
    intro ha
    by_contra hn
    obtain ⟨n, hne⟩ := eventually_atTop.mp (he a hn)
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (Or.resolve_left (ha n) hn)
    exact hne i hi hi'

instance : Free plain := ⟨fun _ _ ↦ rfl⟩

/-- Every finite set is permitted at height one. -/
def finite (I : Type) (v : I → OmegaOne) (F : Finset I) : X plain :=
  ⟨1, v '' (F : Set I), zero_le_one, le_rfl, fun h ↦ (one_ne_zero h).elim,
    fun _ _ _ ↦ (F.finite_toSet.image _).countable, fun _ h _ ↦ h⟩

theorem not_core : ¬CoreCompactSpace (X plain) := by
  classical
  intro h
  obtain ⟨V, hv, hx, hw⟩ := h.exists_wayBelowOpen _ (open_high plain 0 (by simp)) (apex plain)
    (by simp [apex, high])
  obtain ⟨s, F, _, hp, hs⟩ := basis hv hx (show 0 < (apex plain).ht from zero_lt_one)
  let I := {a : OmegaOne // a ∉ F}
  let A := fun a : I ↦ (miss plain a.val)ᶜ
  have hn (T : Finset I) : (V ∩ ⋂ a ∈ T, A a).Nonempty := by
    refine ⟨finite I Subtype.val T, hs ⟨hp.1, ?_⟩, mem_iInter₂.mpr fun a ha h ↦ ?_⟩
    · rintro a ha ⟨b, _, rfl⟩
      exact b.property ha
    exact h (mem_image_of_mem _ ha)
  obtain ⟨y, hy, hm⟩ := closed_inter hw A (fun a ↦ (open_miss _ _).isClosed_compl) hn
  have hc := y.countable (by simpa [high] using hy)
  apply not_countable_univ ((F.finite_toSet.countable.union hc).mono ?_)
  intro a _
  exact or_iff_not_imp_left.mpr fun ha ↦ not_not.mp (mem_iInter.mp hm ⟨a, ha⟩)

/-- The example used for the non-core-compact rows of the study. -/
theorem plain_example :
    DSpace (X plain) ∧ ScottTopologySpace (X plain) ∧ SoberSpace (X plain) ∧
    CompactSpace (X plain) ∧ CoherentSpace (X plain) ∧ BaireSpace (X plain) ∧
    WSpace (X plain) ∧ ¬FirstCountableTopology (X plain) ∧ ¬TDSpace (X plain) ∧
    ¬CoreCompactSpace (X plain) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, not_first _, not_td _, not_core⟩

end TopologyByExample.ScottGame.Columns
