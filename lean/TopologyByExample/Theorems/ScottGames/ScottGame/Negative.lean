/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Traces
public import TopologyByExample.Theorems.ScottGames.SequentialScott.Counterexample
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Failure under the continuum hypothesis

The selected upper subspace of the rational-height He dcpo wins the
precise W-space game. Every directed set misses some member of a
decreasing family of dense opens, even though a single sequence in those
opens converges to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ScottGame

open SequentialScott He HeDcpo

variable {X : Set HeDcpo}

/-- The inlined game of SequentialScott is the project game. -/
theorem wSpace (sel : Selected X) : WSpace X := ⟨sel.wins⟩

/-- The inherited order has precisely the subspace topology as Scott topology. -/
theorem isScott (sel : Selected X) : IsScott X univ := by
  have he : specializationPreorder X = (inferInstance : Preorder X) :=
    Preorder.ext fun _ _ ↦ specializes_iff_mem_closure.trans spec_sub
  have h := scottTopologySpace_iff_isScott.mp sel.scott
  rw [he] at h
  exact h

/-- The inherited order is directed complete. -/
theorem dcpo (sel : Selected X) (D : Set X)
    (hn : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) : ∃ x, IsLUB D x := by
  have dir := hd.mono fun _ _ h ↦ spec_sub.mpr h
  obtain ⟨x, hx, _⟩ := sel.dSpace.exists_lub_and_mem_closure D hn dir
  exact ⟨x, fun _ hy ↦ spec_sub.mp (hx.1 _ hy),
    fun _ hy ↦ spec_sub.mp (hx.2 _ fun _ hz ↦ spec_sub.mpr (hy hz))⟩

/-- Directed choice fails, even for dense opens passed by a sequence
that converges to every point simultaneously. -/
@[expose] def FailedChoices (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∃ G : ℕ → Set Y, Antitone G ∧ (∀ i, IsOpen (G i) ∧ Dense (G i)) ∧
    (⋂ i, G i) = ∅ ∧ (∀ D, DirectedOn SpecLE D → ∃ n, Disjoint D (G n)) ∧
    ∃ s : ℕ → Y, (∀ n, s n ∈ G n) ∧ ∀ x, Tendsto s atTop (𝓝 x)

theorem failedChoices (sel : Selected X) : FailedChoices X := by
  let : PreirreducibleSpace X := ⟨sel.irreducible.2⟩
  obtain ⟨f, hh, hf⟩ := sel.universal
  let G (n : ℕ) := {x : X | (n : ℚ) < x.val.ht}
  have ho (n) : IsOpen (G n) := (open_height n).preimage continuous_subtypeVal
  have hm (n) : f (n + 1) ∈ G n := by
    change (n : ℚ) < _
    rw [hh, Nat.cast_add, Nat.cast_one]
    exact lt_add_one _
  refine ⟨G, fun i j h y hy ↦ (show (i : ℚ) ≤ j from Nat.cast_le.mpr h).trans_lt
    (show (j : ℚ) < y.val.ht from hy),
    fun n ↦ ⟨ho n, (ho n).dense ⟨_, hm n⟩⟩, ?_, ?_, fun n ↦ f (n + 1), hm,
    fun x ↦ (hf x).comp (tendsto_add_atTop_nat 1)⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hn⟩ := exists_nat_gt x.val.ht
    exact hn.not_ge (show (n : ℚ) < x.val.ht from mem_iInter.mp hx n).le
  intro D hd
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact ⟨0, Set.disjoint_left.mpr fun _ h ↦ h.elim⟩
  obtain ⟨x, hx, _⟩ := sel.dSpace.exists_lub_and_mem_closure D hn hd
  obtain ⟨n, hn⟩ := exists_nat_gt x.val.ht
  exact ⟨n, Set.disjoint_left.mpr fun y hy h ↦
    hn.not_ge ((show (n : ℚ) < y.val.ht from h).le.trans (ht_mono (spec_sub.mp (hx.1 y hy))))⟩

/-- CH yields a locally compact W-space Scott dcpo which fails sobriety
as well as the Baire and directed choice conclusions. -/
theorem counterexample (ch : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), DSpace Y ∧ ScottTopologySpace Y ∧
      LocallyCompactSpace Y ∧ WSpace Y ∧ IsIrreducible (univ : Set Y) ∧
      ¬SoberSpace Y ∧ ¬BaireSpace Y ∧ FailedChoices Y ∧
      (∀ x : Y, {y | SpecLE x y}.Countable) ∧ ∀ x : Y, ¬IsGδ {y | SpecLE x y} := by
  obtain ⟨X, sel⟩ := selected_exists ch
  exact ⟨X, inferInstance, sel.dSpace, sel.scott, sel.locallyCompact, wSpace sel, sel.irreducible,
    sel.not_sober, sel.not_baire, failedChoices sel, sel.countable_up, sel.not_gdelta⟩

end TopologyByExample.ScottGame
