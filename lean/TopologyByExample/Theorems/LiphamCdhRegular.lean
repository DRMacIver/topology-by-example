/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Regularity in countable dense homogeneous spaces

By avoiding finitely many frontiers at each step, we construct a countable dense set
on which the traces of neighbourhood closures suffice for regularity. Failure of
regularity has a countable witness, which can then be moved into this set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CountableDenseHomogeneousSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem choose_points (P : ℕ → Set X) (hp : ∀ n, IsOpen (P n) ∧ (P n).Nonempty)
    (B : X → ℕ → Set X) (hB : ∀ x k, IsOpen (B x k)) :
    ∃ f : ℕ → X, ∀ n, f n ∈ P n ∧ ∀ i < n, ∀ k < n, f n ∉ frontier (B (f i) k) := by
  classical
  have hdense (x : X) (k : ℕ) : Dense (frontier (B x k))ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl, ← frontier_compl]
    exact interior_frontier (hB x k).isClosed_compl
  have step (n : ℕ) (old : ∀ i, i < n → X) :
      ∃ y ∈ P n, ∀ i (hi : i < n), ∀ k < n, y ∉ frontier (B (old i hi) k) := by
    let g (p : Fin n × Fin n) := (frontier (B (old p.1 p.1.isLt) p.2))ᶜ
    have hd : Dense (⋂₀ range g) := by
      refine (finite_range g).dense_sInter ?_ ?_
      · rintro _ ⟨p, rfl⟩
        exact isClosed_frontier.isOpen_compl
      · rintro _ ⟨p, rfl⟩
        exact hdense _ _
    obtain ⟨y, hy, hf⟩ := hd.inter_open_nonempty _ (hp n).1 (hp n).2
    exact ⟨y, hy, fun i hi k hk ↦ mem_sInter.mp hf _ (mem_range_self (⟨i, hi⟩, ⟨k, hk⟩))⟩
  let f : ℕ → X := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  refine ⟨f, fun n ↦ ?_⟩
  have he : f n = (step n (fun i _ ↦ f i)).choose := WellFounded.fix_eq _ _ n
  rw [he]
  exact (step n (fun i _ ↦ f i)).choose_spec

variable [FirstCountableTopology X] [SeparableSpace X] [T2Space X]

private theorem dense_trace [Nonempty X] :
    ∃ E : Set X, E.Countable ∧ Dense E ∧
      ∀ x ∈ E, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, closure V ∩ E ⊆ U := by
  obtain ⟨A, hc, hd⟩ := exists_countable_dense X
  have : Countable A := hc
  have : Nonempty A := hd.nonempty.to_subtype
  choose B hB hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  obtain ⟨e, he⟩ := exists_surjective_nat (A × ℕ)
  let P (n : ℕ) := B (e n).1.val (e n).2
  have hp (n : ℕ) : IsOpen (P n) ∧ (P n).Nonempty :=
    ⟨(hB _ _).2, _, (hB _ _).1⟩
  obtain ⟨f, hf⟩ := choose_points P hp B (fun x n ↦ (hB x n).2)
  refine ⟨range f, countable_range f, dense_iff_inter_open.mpr ?_, ?_⟩
  · intro U ho hu
    obtain ⟨x, hx, hxA⟩ := hd.inter_open_nonempty U ho hu
    obtain ⟨k, -, hk⟩ := (hb x).toHasBasis.mem_iff.mp (ho.mem_nhds hx)
    obtain ⟨n, hn⟩ := he (⟨x, hxA⟩, k)
    have hm := (hf n).1
    unfold P at hm
    rw [hn] at hm
    exact ⟨f n, hk hm, mem_range_self n⟩
  · rintro _ ⟨i, rfl⟩ U hU
    obtain ⟨k, -, hk⟩ := (hb (f i)).toHasBasis.mem_iff.mp hU
    let F := (f '' Iio (max i k + 1)) \ U
    have hfF : F.Finite := ((finite_Iio _).image f).sdiff
    obtain ⟨V, W, hV, hW, hFV, hiW, hdj⟩ := hfF.isCompact.separation_of_notMem
      (x := f i) (fun h ↦ h.2 (mem_of_mem_nhds hU))
    refine ⟨B (f i) k ∩ W, inter_mem ((hB _ _).2.mem_nhds (hB _ _).1) (hW.mem_nhds hiW), ?_⟩
    rintro _ ⟨hc, j, rfl⟩
    by_contra hnot
    by_cases hj : j < max i k + 1
    · exact disjoint_left.mp (hdj.closure_right hV) (hFV ⟨⟨j, hj, rfl⟩, hnot⟩)
        (closure_mono inter_subset_right hc)
    have hlt : max i k < j := Nat.lt_of_succ_le (le_of_not_gt hj)
    exact (hf j).2 i ((le_max_left _ _).trans_lt hlt) k ((le_max_right _ _).trans_lt hlt)
      ⟨closure_mono inter_subset_left hc, fun h ↦ hnot (hk (interior_subset h))⟩

/-- First-countable separable Hausdorff countable dense homogeneous spaces are regular. -/
theorem regular_of_first_countable [CountableDenseHomogeneousSpace X] : RegularSpace X := by
  classical
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  have : Nonempty X := ⟨x⟩
  obtain ⟨E, hc, hd, hr⟩ := dense_trace (X := X)
  obtain ⟨B, hB, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  by_contra hn
  have hbad (n : ℕ) : ¬ closure (B n) ⊆ U := fun h ↦
    hn ⟨_, mem_of_superset ((hB n).2.mem_nhds (hB n).1) subset_closure, isClosed_closure, h⟩
  choose y hy hy' using fun n ↦ Set.not_subset.mp (hbad n)
  let A := insert x (range y ∪ E)
  have hA : A.Countable := ((countable_range y).union hc).insert x
  have hAd : Dense A := hd.mono (subset_union_right.trans (subset_insert _ _))
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out A E hA hAd hc hd
  have hm {z : X} (hz : z ∈ A) : e z ∈ E := he ▸ mem_image_of_mem e hz
  obtain ⟨V, hV, hVE⟩ := hr (e x) (hm (mem_insert _ _)) (e '' U) (e.isOpenMap.image_mem_nhds hU)
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (e.continuous.continuousAt.preimage_mem_nhds hV)
  have hsub : e '' B n ⊆ V := image_subset_iff.mpr hn
  have hny : e (y n) ∈ closure V := by
    apply closure_mono hsub
    rw [← e.image_closure]
    exact mem_image_of_mem _ (hy n)
  exact hy' n (e.injective.mem_set_image.mp
    (hVE ⟨hny, hm (mem_insert_of_mem _ (Or.inl (mem_range_self n)))⟩))

end TopologyByExample.CountableDenseHomogeneousSpace
