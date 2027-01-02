/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Labels
public import TopologyByExample.Theorems.Transversal.Uncountable.Deletion
public import TopologyByExample.Theorems.Transversal.Uncountable.Fusion
public import TopologyByExample.Theorems.Transversal.Basic
import TopologyByExample.Theorems.AlphaProductsCountable
import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Basic

/-!
# The countable power passes the partial test

A finite tail requirement controls just an initial segment of the
coordinates. The paths in the construction are safe for all heights,
so the simultaneous deletion lemma applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

open FiniteCutoffs (Tests)

namespace Model

variable {I : Type} (M : Model I)

/-- At isolated coordinates the tail conditions force eventual equality.
At apex coordinates they ensure finite fibres over nonapex values. -/
private theorem tests (x : ℕ → M.X) :
    ∃ T : Tests ℕ (ℕ → M.X),
      (∀ i z, T.accept i z = eval i ⁻¹' M.accept z) ∧
      ∀ A, Converges x A ↔ T.Passes A := by
  obtain ⟨L, hL⟩ := M.exists_labels
  obtain ⟨e, he⟩ := Countable.exists_injective_nat M.X
  let V (n : ℕ) (i : ℕ) := {d : M.X | d = x i ∨ x i = M.apex ∧ n < e d}
  let T : Tests ℕ (ℕ → M.X) :=
    ⟨fun y i ↦ L (y i), fun i z ↦ eval i ⁻¹' M.accept z, fun n ↦ {y | ∀ i ≤ n, y i ∈ V n i}⟩
  refine ⟨T, fun _ _ ↦ rfl, fun A ↦ ⟨fun ha ↦ ?_, fun ht ↦ ?_⟩⟩
  · constructor
    · intro n
      have hv (i : ℕ) : V n i ∈ 𝓝 (x i) := by
        by_cases hx : x i = M.apex
        · have hf : (V n i)ᶜ.Finite := ((finite_Iic n).preimage he.injOn).subset fun d hd ↦
            le_of_not_gt fun h ↦ hd (.inr ⟨hx, h⟩)
          exact (isClosed_compl_iff.mp hf.isClosed).mem_nhds (.inl rfl)
        exact mem_of_superset ((M.isolated _ hx).mem_nhds rfl) fun _ h ↦ .inl h
      exact ha _ ((eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
        (continuous_apply i).continuousAt.preimage_mem_nhds (x := x) (hv i))
    intro i z
    have hi := ha.map (continuous_apply i)
    have ho : Converges M.apex (eval i '' A) := by
      by_cases hx : x i = M.apex
      · rw [← hx]
        exact hi
      have hf : (eval i '' A).Finite :=
        (hi _ ((M.isolated _ hx).mem_nhds rfl)).of_sdiff (finite_singleton _)
      exact fun _ _ ↦ hf.sdiff
    obtain ⟨n, hn⟩ := (hL _).mp (M.converges_iff.mp ho) z
    exact ⟨n, fun y hy ↦ hn _ (mem_image_of_mem _ hy)⟩
  apply converges_pi
  intro i U hu
  by_cases hx : x i = M.apex
  · have ho : Converges M.apex (eval i '' A) := by
      apply M.converges_iff.mpr
      apply (hL _).mpr
      intro z
      obtain ⟨n, hn⟩ := ht.2 i z
      refine ⟨n, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact hn y hy
    have hf := ho U (hx ▸ hu)
    have finite (d : M.X) (hd : d ∈ eval i '' A \ U) : {y ∈ A | y i = d}.Finite := by
      refine (ht.1 (max i (e d))).subset fun y hy ↦ ⟨hy.1, fun h ↦ ?_⟩
      rcases h i (le_max_left _ _) with heq | hlt
      · exact hd.2 ((hy.2.symm.trans heq).symm ▸ mem_of_mem_nhds hu)
      exact (le_max_right i (e d)).not_gt (hy.2 ▸ hlt.2 : max i (e d) < e d)
    exact (hf.biUnion finite).subset fun y hy ↦
      mem_iUnion₂.mpr ⟨y i, ⟨mem_image_of_mem _ hy.1, hy.2⟩, hy.1, rfl⟩
  refine (ht.1 i).subset fun y hy ↦ ⟨hy.1, fun h ↦ ?_⟩
  rcases h i le_rfl with h | h
  · exact hy.2 (h.symm ▸ mem_of_mem_nhds hu : y i ∈ U)
  exact hx h.1

/-- Finite deletions suffice also for overlapping or finite rows in
the countable power. -/
theorem thin_power (x : ℕ → M.X) (s : ℕ → Set (ℕ → M.X))
    (hs : ∀ r, Converges x (s r)) (hn : ¬∃ A, Converges x A ∧ Large s A) :
    ∃ t : ℕ → Set (ℕ → M.X), (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, Converges x A → {r | (t r ∩ A).Nonempty}.Finite := by
  obtain ⟨T, he, ht⟩ := M.tests x
  have safe (i) (z) (hz : z ∈ M.safe) (y) : y ∈ T.accept i z := by
    rw [he]
    exact M.accepts_safe hz _
  obtain ⟨t, hu, hv⟩ := thin M.rich.positive T safe (fun r ↦ (ht _).mp (hs r))
    (fun ⟨A, ha, hl⟩ ↦ hn ⟨A, (ht A).mpr ha, hl⟩)
  exact ⟨t, hu, fun A ha ↦ hv A ((ht A).mp ha)⟩

/-- The countable power satisfies the partial dichotomy. -/
theorem partial_nat : PartialTransversalDichotomy (ℕ → M.X) := by
  constructor
  intro x s hs _ hh
  by_contra hn
  obtain ⟨t, ht, he⟩ := M.thin_power x s (fun r ↦ (hs r).2.2) hn
  have hi' (r) : (t r).Infinite :=
    ((hs r).2.1.sdiff (ht r).2).mono fun y (h : y ∈ s r \ (s r \ t r)) ↦
      not_not.mp fun hn ↦ h.2 ⟨h.1, hn⟩
  obtain ⟨A, ha, hm⟩ := hh t (fun r ↦ (ht r).1) hi'
  exact hm (he A ha)

end Model

end TopologyByExample.Alpha.Transversal.UncountableCutoff
