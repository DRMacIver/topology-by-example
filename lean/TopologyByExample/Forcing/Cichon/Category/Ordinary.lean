/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Words
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Instances.Nat

/-!
# Cofinality in the ordinary meagre ideal

Eventually missing the dense open sets specified by a code defines a meagre
subset of Baire space. Every meagre set is contained in one of these, by
refining finitely many dense open sets simultaneously at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory

open Set

/-- The basic open set determined by a word. -/
def cylinder (s : Word) : Set (ℕ → ℕ) := {x | Begins x s}

theorem cylinder_nonempty (s : Word) : (cylinder s).Nonempty := by
  refine ⟨fun i => s.getD i 0, fun i hi => ?_⟩
  dsimp only
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
  rfl

theorem cylinder_mono {s t : Word} (h : s <+: t) : cylinder t ⊆ cylinder s :=
  fun _ hx => Begins.of_prefix hx h

theorem cylinder_eq {s : Word} {x : ℕ → ℕ} (hx : x ∈ cylinder s) :
    cylinder s = PiNat.cylinder x s.length := by
  ext y
  exact ⟨fun hy i hi => (hy i hi).trans (hx i hi).symm,
    fun hy i hi => (hy i hi).trans (hx i hi)⟩

theorem cylinder_open (s : Word) : IsOpen (cylinder s) := by
  obtain ⟨x, hx⟩ := cylinder_nonempty s
  rw [cylinder_eq hx]
  exact PiNat.isOpen_cylinder _ _ _

theorem cylinder_basis {U : Set (ℕ → ℕ)} (hU : IsOpen U) {x : ℕ → ℕ} (hx : x ∈ U) :
    ∃ n, cylinder (initial x n) ⊆ U := by
  obtain ⟨_, ⟨y, n, rfl⟩, hy, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => ℕ)).exists_subset_of_mem_open hx hU
  refine ⟨n, ?_⟩
  rw [cylinder_eq (show x ∈ cylinder (initial x n) from begins_initial _ _), initial_length,
    PiNat.mem_cylinder_iff_eq.mp hy]
  exact hsub

theorem refine_open {U : Set (ℕ → ℕ)} (hU : IsOpen U) (hd : Dense U) (s : Word) :
    ∃ t, s <+: t ∧ cylinder t ⊆ U := by
  obtain ⟨x, hx, hs⟩ := hd.exists_mem_open (cylinder_open s) (cylinder_nonempty s)
  obtain ⟨n, hn⟩ := cylinder_basis hU hx
  let m := max s.length n
  refine ⟨initial x m, Begins.prefix hs (le_max_left _ _), ?_⟩
  have h : (initial x n).length ≤ m := (initial_length _ _).le.trans (le_max_right _ _)
  exact (cylinder_mono ((begins_initial _ _).prefix h)).trans hn

theorem dense_family (f : ℕ → Set (ℕ → ℕ)) (ho : ∀ n, IsOpen (f n)) (hd : ∀ n, Dense (f n)) :
    Code.Dense (fun n s => ∀ j ≤ n, cylinder s ⊆ f j) := by
  intro n s
  induction n with
  | zero =>
    obtain ⟨t, ht, hsub⟩ := refine_open (ho 0) (hd 0) s
    exact ⟨t, ht, fun _ h => (Nat.eq_zero_of_le_zero h).symm ▸ hsub⟩
  | succ n ih =>
    obtain ⟨u, hu, hsub⟩ := ih
    obtain ⟨t, ht, hsub'⟩ := refine_open (ho (n + 1)) (hd (n + 1)) u
    refine ⟨t, hu.trans ht, fun j hj => ?_⟩
    rcases eq_or_lt_of_le hj with rfl | h
    · exact hsub'
    · exact (cylinder_mono ht).trans (hsub j (Nat.le_of_lt_succ h))

theorem code_open (c : Code) (n : ℕ) :
    IsOpen {x | ∃ s, c n s ∧ Begins x s} := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro x ⟨s, hs, hx⟩
  exact ⟨cylinder s, fun _ hy => ⟨s, hs, hy⟩, cylinder_open s, hx⟩

theorem code_dense {c : Code} (h : c.Dense) (n : ℕ) :
    Dense {x | ∃ s, c n s ∧ Begins x s} := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨m, hm⟩ := cylinder_basis hU hx
  obtain ⟨s, hs, hcs⟩ := h n (initial x m)
  obtain ⟨y, hy⟩ := cylinder_nonempty s
  exact ⟨y, hm (cylinder_mono hs hy), s, hcs, hy⟩

theorem Code.Dense.isMeagre {c : Code} (h : c.Dense) : IsMeagre {x | c.Misses x} := by
  have hme (n : ℕ) := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨code_open c n, code_dense h n⟩).2.isMeagre
  refine (isMeagre_iUnion hme).mono ?_
  rintro x ⟨n, hn⟩
  exact mem_iUnion.mpr ⟨n, hn n le_rfl⟩

/-- The word codes are cofinal in the standard meagre ideal of Baire space. -/
theorem isMeagre_iff {s : Set (ℕ → ℕ)} :
    IsMeagre s ↔ ∃ c : Code, c.Dense ∧ ∀ x ∈ s, c.Misses x := by
  refine ⟨fun hs => ?_, fun ⟨_, hd, hc⟩ => hd.isMeagre.mono fun _ hx => hc _ hx⟩
  obtain ⟨S, ho, hd, hc, hsub⟩ := mem_residual_iff.mp hs
  obtain ⟨f, hf⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have h (n : ℕ) : IsOpen (f n) ∧ Dense (f n) := by
    have hm : f n ∈ insert univ S := hf.symm ▸ mem_range_self _
    rcases hm with he | hm
    · rw [he]
      exact ⟨isOpen_univ, dense_univ⟩
    exact ⟨ho _ hm, hd _ hm⟩
  refine ⟨_, dense_family f (fun n => (h n).1) (fun n => (h n).2), ?_⟩
  intro x hx
  by_contra hn
  apply hsub _ hx
  refine mem_sInter.mpr fun t ht => ?_
  obtain ⟨n, rfl⟩ := (show t ∈ range f from hf ▸ mem_insert_of_mem _ ht)
  unfold Code.Misses at hn
  push Not at hn
  obtain ⟨m, hm, t, ht, hx'⟩ := hn n
  exact ht n hm hx'

end TopologyByExample.Forcing.BooleanCategory
