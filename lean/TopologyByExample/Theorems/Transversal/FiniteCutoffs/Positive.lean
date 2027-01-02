/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Space
public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Deletion
public import TopologyByExample.Theorems.Transversal.Basic
import TopologyByExample.Theorems.AlphaProductsCountable
import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Basic

/-!
# The partial dichotomy below the first failing power

A tuple in a power of size less than k omits at least one tag.
Each region of tuples omitting a specified tag therefore has a safe
colour. Combine the finite deletions from these finitely many regions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open Cardinal hiding univ

namespace Model

variable {k : ℕ} (M : Model k) {I : Type} [Finite I]

/-- At isolated coordinates the tail conditions force eventual equality.
At apex coordinates they ensure finite fibres over nonapex values. -/
private theorem tests (x : I → M.X) :
    ∃ T : Tests I (I → M.X),
      (∀ i z, T.accept i z = eval i ⁻¹' M.accept z) ∧
      ∀ A, Converges x A ↔ T.Passes A := by
  obtain ⟨L, hL⟩ := M.exists_labels
  obtain ⟨e, he⟩ := Countable.exists_injective_nat M.X
  let V (n : ℕ) (i : I) := {d : M.X | d = x i ∨ x i = M.apex ∧ n < e d}
  let T : Tests I (I → M.X) :=
    ⟨fun y i ↦ L (y i), fun i z ↦ eval i ⁻¹' M.accept z, fun n ↦ {y | ∀ i, y i ∈ V n i}⟩
  refine ⟨T, fun _ _ ↦ rfl, fun A ↦ ⟨fun ha ↦ ?_, fun ht ↦ ?_⟩⟩
  · constructor
    · intro n
      have hv (i : I) : V n i ∈ 𝓝 (x i) := by
        by_cases hx : x i = M.apex
        · have hf : (V n i)ᶜ.Finite := ((finite_Iic n).preimage he.injOn).subset fun d hd ↦
            le_of_not_gt fun h ↦ hd (.inr ⟨hx, h⟩)
          exact (isClosed_compl_iff.mp hf.isClosed).mem_nhds (.inl rfl)
        exact mem_of_superset ((M.isolated _ hx).mem_nhds rfl) fun _ h ↦ .inl h
      exact ha _ (eventually_all.mpr fun i ↦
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
      refine (ht.1 (e d)).subset fun y hy ↦ ⟨hy.1, fun h ↦ ?_⟩
      rcases h i with heq | hlt
      · exact hd.2 ((hy.2.symm.trans heq).symm ▸ mem_of_mem_nhds hu)
      exact (Nat.lt_irrefl _) (hy.2 ▸ hlt.2 : e d < e d)
    exact (hf.biUnion finite).subset fun y hy ↦
      mem_iUnion₂.mpr ⟨y i, ⟨mem_image_of_mem _ hy.1, hy.2⟩, hy.1, rfl⟩
  refine (ht.1 0).subset fun y hy ↦ ⟨hy.1, fun h ↦ ?_⟩
  rcases h i with h | h
  · exact hy.2 (h.symm ▸ mem_of_mem_nhds hu : y i ∈ U)
  exact hx h.1

omit [Finite I] in
/-- A failed capture below the cutoff gives a cofinite thinning meeting
every converging set in only finitely many rows. No disjointness or
infinitude hypothesis on the rows is needed. -/
theorem thin_power (hi : #I < k) (x : I → M.X) (s : ℕ → Set (I → M.X))
    (hs : ∀ r, Converges x (s r)) (hn : ¬∃ A, Converges x A ∧ Large s A) :
    ∃ t : ℕ → Set (I → M.X), (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, Converges x A → {r | (t r ∩ A).Nonempty}.Finite := by
  have : Finite I := lt_aleph0_iff_finite.mp (hi.trans natCast_lt_aleph0)
  obtain ⟨T, he, ht⟩ := M.tests x
  let W (j : Fin k) := {y : I → M.X | ∀ i, (y i).1 ≠ j}
  have cover (y : I → M.X) : ∃ j, y ∈ W j := by
    by_contra h
    have hsur : Surjective fun i ↦ (y i).1 := by
      intro j
      by_contra hn
      exact h ⟨j, fun i hi ↦ hn ⟨i, hi⟩⟩
    exact hi.not_ge ((mk_fin k).symm.trans_le (mk_le_of_surjective hsur))
  let R (j : Fin k) (r) := s r ∩ W j
  have safe (j : Fin k) : T.Safe M.colour (R j) (.inl j) := by
    intro i z hz r
    rw [he, M.accept_tag hz]
    exact fun _ h ↦ h.2 i
  have bad (j : Fin k) : ¬∃ A, T.Passes A ∧ Large (R j) A := by
    rintro ⟨A, ha, hl⟩
    have hh : {r | (R j r ∩ A).Infinite}.Infinite := hl
    exact hn ⟨A, (ht A).mpr ha, hh.mono fun _ h ↦
      (show (_ ∩ A).Infinite from h).mono (inter_subset_inter inter_subset_left Subset.rfl)⟩
  choose t hu hm using fun j ↦ Tests.thin M.rich (safe j)
    (fun r ↦ ((ht _).mp (hs r)).mono inter_subset_left) (bad j)
  refine ⟨fun r ↦ ⋃ j, t j r, fun r ↦ ⟨iUnion_subset fun j ↦
    (hu j r).1.trans inter_subset_left, ?_⟩, ?_⟩
  · refine (finite_iUnion fun j ↦ (hu j r).2).subset fun y hy ↦ ?_
    obtain ⟨j, hj⟩ := cover y
    exact mem_iUnion.mpr ⟨j, ⟨hy.1, hj⟩, fun h ↦ hy.2 (mem_iUnion.mpr ⟨j, h⟩)⟩
  intro A ha
  refine (finite_iUnion fun j ↦ hm j A ((ht A).mp ha)).subset ?_
  rintro r ⟨y, h, hy⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨j, y, hj, hy⟩

omit [Finite I] in
/-- Every power with fewer coordinates than tags passes the partial test. -/
theorem partial_of_lt (hi : #I < k) : PartialTransversalDichotomy (I → M.X) := by
  constructor
  intro x s hs _ hh
  by_contra hn
  obtain ⟨t, ht, he⟩ := M.thin_power hi x s (fun r ↦ (hs r).2.2) hn
  have hi' (r) : (t r).Infinite :=
    ((hs r).2.1.sdiff (ht r).2).mono fun y (h : y ∈ s r \ (s r \ t r)) ↦
      not_not.mp fun hn ↦ h.2 ⟨h.1, hn⟩
  obtain ⟨A, ha, hm⟩ := hh t (fun r ↦ (ht r).1) hi'
  exact hm (he A ha)

end Model

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
