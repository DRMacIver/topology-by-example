/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Limit
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Scheduling all requests

The requirements on a new promise are countable on each finite stage. List the
requirements for each possible condition and choose a timetable revisiting
every pair of stage and requirement numbers later than that stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q d x u e t n j : ZFSet.{u}}

/-- Requests on a support. The top cut asks for a test containing x itself. -/
def tasks (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :=
  prod A (prod (insert (K M) A) (tests M A))

theorem tasks_mem {A} (ha : A ∈ M) : tasks M A ∈ M :=
  prod_mem ha (prod_mem (insert_mem (km M) ha) (tests_mem ha))

theorem tasks_mono {A B} (ha : A ∈ M) (hb : B ∈ M) (hs : A ⊆ B) :
    tasks M A ⊆ tasks M B := by
  intro t ht
  obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp ht
  obtain ⟨d, hd, e, he, rfl⟩ := mem_prod.mp hy
  exact pair_mem_prod.mpr ⟨hs hx, pair_mem_prod.mpr
    ⟨mem_insert_iff.mpr ((mem_insert_iff.mp hd).imp_right (hs ·)), tests_mono ha hb hs he⟩⟩

theorem tasks_count (hp : p ∈ pool M) : IsCountableIn M (tasks M (labels p)) := by
  have ha := labels_mem (obj hp)
  have hc := small hp
  exact isCountableIn_prod ha (prod_mem (insert_mem (km M) ha) (tests_mem ha)) hc
    (isCountableIn_prod (insert_mem (km M) ha) (tests_mem ha) (isCountableIn_insert (km M) ha hc)
      (tests_count ha hc))

theorem tasks_nonempty (hp : p ∈ pool M) : ∃ t, t ∈ tasks M (labels p) :=
  ⟨_, pair_mem_prod.mpr ⟨zero_mem hp, pair_mem_prod.mpr
    ⟨mem_insert _ _, empty_test (labels_mem (obj hp))⟩⟩⟩

theorem list_tasks :
    ∃ G ∈ M, ∀ p ∈ pool M, IsSurjection omega (tasks M (labels p)) (apply G p) := by
  have ht := tasks_mem (km M)
  have hk := km M
  have hf := definable1_isFiniteIn (M := M)
  obtain ⟨g, hg, _, hs⟩ := exists_selector_of_definable (pool_mem M) (funsIn_mem omega_mem ht)
    (P := fun p f ↦ IsSurjection omega (tasks M (labels p)) f)
    (by unfold IsSurjection tasks tests finSubsetsIn bits labels left; zfdef [hf])
    fun p hp ↦ by
      obtain ⟨t, h⟩ := tasks_nonempty hp
      obtain ⟨f, hm, he⟩ := hasSurjectionIn_of_hasInjectionIn
        (tasks_mem (labels_mem (obj hp))) omega_mem h (tasks_count hp)
      refine ⟨f, (mem_funsIn omega_mem ht).mpr ⟨hm, ?_, he.1.2⟩, he⟩
      intro z hz
      obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (he.1.1 hz)
      exact pair_mem_prod.mpr ⟨hx, tasks_mono (labels_mem (obj hp)) hk (sub hp) hy⟩
  exact ⟨_, hg, hs⟩

/-- Stage revisited at time n. -/
def stage (H n : ZFSet.{u}) := left (left (apply H n))

/-- Number of the request at that stage. -/
def slot (H n : ZFSet.{u}) := right (left (apply H n))

theorem timetable : ∃ H ∈ M, ∀ k ∈ omega, ∀ j ∈ omega,
    ∃ n ∈ omega, k ∈ n ∧ stage H n = k ∧ slot H n = j := by
  have hw := omega_mem (M := M)
  have hp := prod_mem hw hw
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  obtain ⟨H, hH, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hp hw) hw
    (pair_mem_prod.mpr ⟨pair_mem_prod.mpr ⟨omega_zero, omega_zero⟩, omega_zero⟩)
    (isCountableIn_prod hp hw hc isCountableIn_omega)
  refine ⟨H, hH, fun k hk j hj ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  have hfin := ((finite_zfNat.{u} (m + 1)).image (fun a ↦ right (apply H a))).preimage
    (Set.injOn_of_injective zfNat_injective)
  obtain ⟨b, hb⟩ := hfin.exists_notMem
  obtain ⟨n, hn, he⟩ := hs _ (pair_mem_prod.mpr
    ⟨pair_mem_prod.mpr ⟨zfNat_mem_omega m, hj⟩, zfNat_mem_omega b⟩)
  have h := apply_eq_of_mem (isFunction_of_isFunc hf) he
  refine ⟨n, hn, ?_, by simp [stage, h], by simp [slot, h]⟩
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  by_contra hne
  exact hb ⟨_, zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_of_not_gt
    (mt zfNat_mem_iff.mpr hne))), by simp only [h, right_pair]⟩

/-- Test u witnesses the given request on p. -/
def Done (p t u : ZFSet.{u}) : Prop :=
  (left (right t) ⊆ left t →
    Fits (left (right t)) (row p (left t)) (right (right t)) u) ∧
  (¬ left (right t) ⊆ left t → Hits (row p (left t)) u)

theorem done_def : Definable3 M Done := by
  unfold Done Fits Hits EqOn row line mat bits left right
  zfdef

theorem Done.mono (h : Done p t u) (hp : p ∈ pool M) (hu : u ∈ tests M (labels p))
    (ht : t ∈ tasks M (labels p)) (he : Extends q p) : Done q t u := by
  have hx : left t ∈ labels p := by
    obtain ⟨x, hx, y, _, rfl⟩ := mem_prod.mp ht
    exact (left_pair x y).symm ▸ hx
  have eq := (he.2.2.1 _ hx).mono (test_sub (labels_mem (obj hp)) hu)
  exact ⟨fun e ↦ (h.1 e).of_eq eq, fun e ↦ (h.2 e).of_eq eq⟩

end TopologyByExample.Forcing.CoverRows
