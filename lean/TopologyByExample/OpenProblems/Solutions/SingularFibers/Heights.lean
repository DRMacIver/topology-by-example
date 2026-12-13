/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.UnitInterval

import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Heights avoiding a vertical graph

For a Gδ set with at most one point per vertical fiber, we choose countably many
distinct heights and closed sets of base points where the corresponding heights
avoid the graph. At each base point the available heights are dense in the unit
interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

private noncomputable def pickDistinct {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) (n : ℕ) : α :=
  ((hs n).sdiff (finite_range fun i : Fin n ↦ pickDistinct s hs i)).nonempty.choose
termination_by n
decreasing_by exact i.isLt

private theorem pickDistinct_spec {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) (n : ℕ) :
    pickDistinct s hs n ∈ s n \ range (fun i : Fin n ↦ pickDistinct s hs i) := by
  have heq : pickDistinct s hs n =
      ((hs n).sdiff (finite_range fun i : Fin n ↦ pickDistinct s hs i)).nonempty.choose := by
    conv_lhs => unfold pickDistinct
  rw [heq]
  exact Exists.choose_spec _

private theorem exists_injective_selection {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) : ∃ r : ℕ → α, Function.Injective r ∧ ∀ n, r n ∈ s n := by
  refine ⟨pickDistinct s hs, ?_, fun n ↦ (pickDistinct_spec s hs n).1⟩
  have hne (m n : ℕ) (hmn : m < n) : pickDistinct s hs m ≠ pickDistinct s hs n := by
    intro heq
    exact (pickDistinct_spec s hs n).2 ⟨⟨m, hmn⟩, heq⟩
  intro m n heq
  rcases lt_trichotomy m n with h | h | h
  · exact (hne m n h heq).elim
  · exact h
  · exact (hne n m h heq.symm).elim

private theorem interval_open_infinite {V : Set unitInterval} (hV : IsOpen V) (hne : V.Nonempty) :
    V.Infinite := by
  have : Infinite unitInterval := Icc.infinite (zero_lt_one : (0 : ℝ) < 1)
  intro hfin
  have heq : V = univ := IsClopen.eq_univ ⟨hfin.isClosed, hV⟩ hne
  exact infinite_univ (heq ▸ hfin)

/-- Choose distinct heights with closed sets of base points at which the heights avoid the graph.
At every base point, some available height lies between any two strictly ordered heights. -/
theorem exists_heights {C : Type*} [TopologicalSpace C] {G : Set (C × unitInterval)}
    (hG : IsGδ G) (hone : ∀ c t s, (c, t) ∈ G → (c, s) ∈ G → t = s) :
    ∃ (r : ℕ → unitInterval) (D : ℕ → Set C), Function.Injective r ∧
      (∀ n, IsClosed (D n)) ∧ (∀ n c, c ∈ D n → (c, r n) ∉ G) ∧
      ∀ (c : C) (x y : unitInterval), x < y → ∃ n, c ∈ D n ∧ x < r n ∧ r n < y := by
  classical
  obtain ⟨U, hUo, hU⟩ := hG.eq_iInter_nat
  have hb := isBasis_countableBasis unitInterval
  have hbne : (countableBasis unitInterval).Nonempty := by
    obtain ⟨V, hV, -, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : unitInterval)) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨B, hB⟩ := (countable_countableBasis unitInterval).exists_eq_range hbne
  have hBmem (j : ℕ) : B j ∈ countableBasis unitInterval := hB.symm ▸ mem_range_self j
  obtain ⟨r, hr, hrB⟩ := exists_injective_selection (fun n ↦ B (Nat.unpair n).2) fun n ↦
    interval_open_infinite (hb.isOpen (hBmem _)) (nonempty_of_mem_countableBasis (hBmem _))
  let D (n : ℕ) := (fun c : C ↦ (c, r n)) ⁻¹' (U (Nat.unpair n).1)ᶜ
  refine ⟨r, D, hr, fun n ↦ (hUo _).isClosed_compl.preimage (continuous_id.prodMk continuous_const),
    ?_, ?_⟩
  · intro n c hc hmem
    exact hc (mem_iInter.mp (hU ▸ hmem) _)
  intro c x y hxy
  let T : Set unitInterval := {t | (c, t) ∈ G}
  have hT : T.Subsingleton := fun _ ht _ hs ↦ hone c _ _ ht hs
  have hTdense : Dense Tᶜ := by
    refine dense_iff_inter_open.mpr fun V hV hVne ↦ ?_
    obtain ⟨t, ht, hn⟩ := (interval_open_infinite hV hVne).exists_notMem_finite hT.finite
    exact ⟨t, ht, hn⟩
  let A (i : ℕ) := (fun t : unitInterval ↦ (c, t)) ⁻¹' (U i)ᶜ
  have hAclosed (i : ℕ) : IsClosed (A i) :=
    (hUo i).isClosed_compl.preimage (continuous_const.prodMk continuous_id)
  have hcover : Tᶜ ⊆ ⋃ i, A i := by
    intro t ht
    change (c, t) ∉ G at ht
    rw [hU, mem_iInter] at ht
    exact mem_iUnion.mpr (not_forall.mp ht)
  have hDense : Dense (⋃ i, interior (A i)) :=
    hT.isClosed.isOpen_compl.isGδ.dense_iUnion_interior_of_closed hTdense hAclosed hcover
  obtain ⟨t, ht⟩ := hDense.inter_open_nonempty _ isOpen_Ioo (nonempty_Ioo.mpr hxy)
  obtain ⟨i, hi⟩ := mem_iUnion.mp ht.2
  obtain ⟨V, hV, -, hsub⟩ := hb.exists_subset_of_mem_open
    (show t ∈ Ioo x y ∩ interior (A i) from ⟨ht.1, hi⟩) (isOpen_Ioo.inter isOpen_interior)
  obtain ⟨j, rfl⟩ := mem_range.mp (hB ▸ hV)
  have hpoint : r (Nat.pair i j) ∈ Ioo x y ∩ interior (A i) :=
    hsub (by simpa only [Nat.unpair_pair] using hrB (Nat.pair i j))
  refine ⟨Nat.pair i j, ?_, hpoint.1.1, hpoint.1.2⟩
  simpa only [D, A, Nat.unpair_pair, mem_preimage] using interior_subset hpoint.2

end TopologyByExample.OpenProblems.SingularFibers
