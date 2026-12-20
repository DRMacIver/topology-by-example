/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.SparseTwin007

/-!
# Countable dense sets in powers indexed by the unit interval

Index the coordinates by subsets of the natural-number square. A countable
dense set can be arranged to stay away from one constant function along
every sequence. Another countable dense set has each point in the sequential
closure of the others.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.ContinuumPower

private def Sparse (S : Set (ℕ × ℕ)) : Prop :=
  ∀ᶠ n in atTop, ∀ᶠ m in atTop, (n, m) ∉ S

private theorem unavoidable (u : ℕ → ℕ × ℕ)
    (h : ∀ S, Sparse S → ∀ᶠ k in atTop, u k ∉ S) : False := by
  have hr : Sparse (range u) := by
    refine Eventually.of_forall fun n ↦ ?_
    have hs : Sparse {p | p.1 ≤ n} :=
      (eventually_gt_atTop n).mono fun _ he ↦ Eventually.of_forall fun _ ↦ not_le_of_gt he
    obtain ⟨N, hN⟩ := eventually_atTop.mp (h _ hs)
    obtain ⟨M, hM⟩ := ((finite_lt_nat N).image fun k ↦ (u k).2).bddAbove
    filter_upwards [eventually_gt_atTop M] with m hm
    rintro ⟨k, hk⟩
    rcases lt_or_ge k N with hl | hl
    · exact hm.not_ge (hM ⟨k, hl, congrArg Prod.snd hk⟩)
    · exact hN k hl (show (u k).1 ≤ n by rw [hk])
  obtain ⟨k, hk⟩ := (h _ hr).exists
  exact hk (mem_range_self k)

private theorem avoids (F : Finset unitInterval) (s : unitInterval → Set (ℕ × ℕ)) :
    ∃ p, ∀ i ∈ F, ¬ (Sparse (s i) ∧ p ∈ s i) := by
  have h : ∀ᶠ n in atTop, ∀ i ∈ F, ∀ᶠ m in atTop, ¬ (Sparse (s i) ∧ (n, m) ∈ s i) := by
    refine (eventually_all_finset F).mpr fun i _ ↦ ?_
    by_cases hs : Sparse (s i)
    · exact hs.mono fun _ hn ↦ hn.mono fun _ hm h ↦ hm h.2
    · exact Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ h ↦ hs h.1
  obtain ⟨n, hn⟩ := h.exists
  obtain ⟨m, hm⟩ := ((eventually_all_finset F).mpr hn).exists
  exact ⟨(n, m), hm⟩

variable {X : Type*} [TopologicalSpace X]

private theorem obstruction [T1Space X] (a b : X) (hab : a ≠ b)
    (d : ℕ → unitInterval → X) (hd : DenseRange d) :
    ∃ A : Set (unitInterval → X), A.Countable ∧ Dense A ∧
      ∀ u : ℕ → unitInterval → X, (∀ n, u n ∈ A) → ¬ Tendsto u atTop (𝓝 fun _ ↦ a) := by
  classical
  obtain ⟨s⟩ : Nonempty (unitInterval ≃ Set (ℕ × ℕ)) :=
    Cardinal.eq.mp (by rw [mk_unitInterval, mk_set, mk_prod, mk_nat, lift_id, aleph0_mul_aleph0,
      two_power_aleph0])
  let f (p : ℕ × ℕ) (k : ℕ) (i : unitInterval) :=
    if Sparse (s i) ∧ p ∈ s i then b else d k i
  refine ⟨⋃ p, range (f p), countable_iUnion fun _ ↦ countable_range _, ?_, ?_⟩
  · apply dense_iff_inter_open.mpr
    rintro U hu hne
    obtain ⟨k, hk⟩ := hd.exists_mem_open hu hne
    obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp hu _ hk
    obtain ⟨p, hp⟩ := avoids F s
    refine ⟨f p k, hsub ?_, mem_iUnion.mpr ⟨p, mem_range_self k⟩⟩
    intro i hi
    simpa only [f, ite_eq_right (hp i hi)] using (hv i hi).2
  · intro u hu ht
    choose p k hk using fun n ↦ mem_iUnion.mp (hu n)
    apply unavoidable p
    intro S hs
    obtain ⟨i, rfl⟩ := s.surjective S
    have he := ((continuous_apply i).continuousAt.tendsto.comp ht).eventually
      (isClosed_singleton.isOpen_compl.eventually_mem (show a ∈ ({b} : Set X)ᶜ from hab))
    filter_upwards [he] with n hn hm
    apply hn
    change u n i = b
    rw [← hk n]
    exact ite_eq_left ⟨hs, hm⟩

private theorem approximants (a b : X) (hab : a ≠ b)
    (d : ℕ → unitInterval → X) (hd : DenseRange d) :
    ∃ B : Set (unitInterval → X), B.Countable ∧ Dense B ∧
      ∀ x ∈ B, ∃ u : ℕ → unitInterval → X, (∀ n, u n ∈ B ∧ u n ≠ x) ∧ Tendsto u atTop (𝓝 x) := by
  classical
  have : Infinite unitInterval :=
    aleph0_le_mk_iff.mp (by rw [mk_unitInterval]; exact aleph0_lt_continuum.le)
  let c := Infinite.natEmbedding unitInterval
  let move (n : ℕ) (x : unitInterval → X) :=
    Function.update x (c n) (if x (c n) = a then b else a)
  let f (p : ℕ × List ℕ) := p.2.foldr move (d p.1)
  refine ⟨range f, countable_range _, hd.mono ?_, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨(k, []), rfl⟩
  · rintro _ ⟨⟨k, l⟩, rfl⟩
    let x := f (k, l)
    refine ⟨fun n ↦ move n x, fun n ↦ ⟨⟨(k, n :: l), rfl⟩, ?_⟩, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
    · intro h
      have he : move n x (c n) = x (c n) := congrFun h (c n)
      simp only [move, Function.update_self] at he
      split at he <;> grind
    · have hne : ∀ᶠ n in atTop, i ≠ c n := by
        by_cases hi : i ∈ range c
        · obtain ⟨k, rfl⟩ := hi
          exact (eventually_gt_atTop k).mono fun _ hn ↦ fun h ↦ hn.ne (c.injective h)
        · exact Eventually.of_forall fun n h ↦ hi ⟨n, h.symm⟩
      exact tendsto_const_nhds.congr' (hne.mono fun _ hn ↦ (Function.update_of_ne hn ..).symm)

/-- No continuum power of a separable nontrivial T₁ space is countable dense homogeneous. -/
theorem not_cdh [Nontrivial X] [T1Space X] [SeparableSpace X] :
    ¬ CountableDenseHomogeneousSpace (unitInterval → X) := by
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ ℕ → Bool) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0, mk_unitInterval])
  have : SeparableSpace (unitInterval → X) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (unitInterval → X)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨A, ha, hda, hno⟩ := obstruction a b hab d hd
  obtain ⟨B, hb, hdb, hall⟩ := approximants a b hab d hd
  intro h
  let x : unitInterval → X := fun _ ↦ a
  obtain ⟨g, hg⟩ := h.out (insert x A) B (ha.insert x) (hda.mono (subset_insert _ _)) hb hdb
  obtain ⟨u, hu, ht⟩ := hall (g x) (hg ▸ mem_image_of_mem g (mem_insert x A))
  apply hno (g.symm ∘ u)
  · intro n
    have hmem : u n ∈ g '' insert x A := hg.symm ▸ (hu n).1
    obtain ⟨z, hz, he⟩ := hmem
    rcases hz with rfl | hz
    · exact False.elim ((hu n).2 he.symm)
    · simpa only [Function.comp_apply, ← he, Homeomorph.symm_apply_apply] using hz
  · simpa only [Homeomorph.symm_apply_apply] using g.symm.continuous.continuousAt.tendsto.comp ht

end TopologyByExample.ContinuumPower
