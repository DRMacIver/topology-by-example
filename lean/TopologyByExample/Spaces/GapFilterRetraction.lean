/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaGapSeparation
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Dense proper retracts in the countable-deletion spaces of filter members

Adding zero to each filter member gives a continuous retraction onto a coordinate
open set. The coordinate open sets are dense, and the full set of integers is the
only point in all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.GapFilter

open CountableDeletion

variable {F : Filter ℕ}

private theorem point_eq {x y : Point F} (h : x.support = y.support) : x = y := by
  cases x
  cases y
  cases h
  rfl

private def add (x : Point F) : Point F :=
  ⟨insert 0 x.support, mem_of_superset x.mem (subset_insert _ _)⟩

private theorem continuous_add : Continuous (add : Point F → Point F) := by
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨t, ht, hs⟩ := hU (add x) hx
  refine ⟨t.erase 0, fun i hi ↦ ?_, fun y hy ↦ hs _ fun i hi ↦ ?_⟩
  · exact (ht (Finset.mem_erase.mp hi).2).resolve_left (Finset.mem_erase.mp hi).1
  · by_cases h : i = 0
    · exact Or.inl h
    exact Or.inr (hy (Finset.mem_erase.mpr ⟨h, hi⟩))

private theorem countable_preimage {C : Set (Point F)} (hc : C.Countable) :
    (add ⁻¹' C).Countable := by
  classical
  let g (x : Point F) := (add x, decide (0 ∈ x.support))
  have hi : Function.Injective g := by
    intro x y h
    have he : insert 0 x.support = insert 0 y.support := congrArg Point.support (Prod.mk.inj h).1
    have hz : 0 ∈ x.support ↔ 0 ∈ y.support := by
      simpa using (show decide (0 ∈ x.support) = decide (0 ∈ y.support) from (Prod.mk.inj h).2)
    apply point_eq
    ext i
    by_cases h : i = 0
    · exact h.symm ▸ hz
    simpa [h] using (Set.ext_iff.mp he i)
  have hprod : (C ×ˢ (univ : Set Bool)).Countable := hc.prod (to_countable _)
  apply (hprod.preimage hi).mono
  exact fun _ hx ↦ ⟨hx, trivial⟩

private theorem open_test (i : ℕ) : IsOpen {x : Space F | i ∈ (out x).support} := by
  have h : IsOpen {x : Point F | i ∈ x.support} :=
    fun _ hx ↦ ⟨{i}, by simpa using hx, fun _ hy ↦ hy (Finset.mem_singleton_self _)⟩
  exact h.preimage continuousOut

/-- Adjoining zero retracts the space onto a proper dense open set. -/
theorem not_closedRetracts (hf : CofiniteBasis F) (hg : Gaps F) :
    ¬ ClosedRetracts (Space F) := by
  intro h
  let r : Space F → Space F := fun x ↦ mk (add (out x))
  have hr : Continuous r := by
    refine continuous_def.mpr fun U hU ↦ isOpenIff.mpr fun x hx ↦ ?_
    obtain ⟨V, ho, hv, C, hc, hs⟩ := isOpenIff.mp hU _ hx
    exact ⟨_, ho.preimage continuous_add, hv, _, countable_preimage hc,
      fun y hy hn ↦ hs (r y) hy hn⟩
  let A := {x : Space F | 0 ∈ (out x).support}
  have ha := h.out A r hr (fun _ ↦ Or.inl rfl)
    (fun x hx ↦ point_eq (insert_eq_of_mem (show 0 ∈ (out x).support from hx)))
  have := preirreducible hg
  have hd : Dense A := (open_test 0).dense ⟨mk ⟨univ, univ_mem⟩, trivial⟩
  let x : Space F := mk ⟨{0}ᶜ, hf.2 (finite_singleton _).compl_mem_cofinite⟩
  exact (ha.closure_eq ▸ hd x : x ∈ A) rfl

/-- Requiring every integer and excluding the full support gives countably many
dense open sets with empty intersection. -/
theorem not_baire (hf : CofiniteBasis F) (hg : Gaps F) : ¬ BaireSpace (Space F) := by
  intro h
  have := preirreducible hg
  let p : Space F := mk ⟨univ, univ_mem⟩
  let U (n : ℕ) := {x : Space F | n ∈ (out x).support} ∩ {p}ᶜ
  have ho (n) : IsOpen (U n) := (open_test n).inter isOpen_compl_singleton
  have hd (n) : Dense (U n) := by
    let x : Space F := mk ⟨{n+1}ᶜ, hf.2 (finite_singleton _).compl_mem_cofinite⟩
    refine (ho n).dense ⟨x, Nat.ne_of_lt (Nat.lt_succ_self _), fun hx ↦ ?_⟩
    have he : x = p := hx
    have hn : n+1 ∈ (out x).support := he.symm ▸ (show n+1 ∈ (out p).support from trivial)
    exact hn rfl
  have : Nonempty (Space F) := ⟨p⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat ho hd).nonempty
  exact (mem_iInter.mp hx 0).2 (show x = p from
    point_eq (eq_univ_of_forall fun n ↦ (mem_iInter.mp hx n).1))

namespace OneChoice

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- Countable deletions in the topology make every singleton closed. -/
theorem t1Space : T1Space (Example hCH) :=
  ⟨fun x ↦ isClosedOfCountable (countable_singleton x)⟩

/-- The single-choice example is uncountable. -/
theorem not_countable_example : ¬ Countable (Example hCH) :=
  not_countable_iff.mpr (uncountable (exists_filter hCH).choose_spec.2.1)

end OneChoice

end TopologyByExample.GapFilter
