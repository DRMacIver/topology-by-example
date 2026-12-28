/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedCutPoints
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.StarCovering

/-!
# Weakly Lindelöf cut-point spaces

A countable selection with dense union is cofinal in a cover obtained
from nested cuts. The gaps between successive cuts rule out both feeble
compactness and star-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CutPointSpace

open StarCover

variable {X : Type*} [TopologicalSpace X] [WeaklyLindelofSpace X]

/-- A weakly Lindelöf cut-point space has a decreasing sequence of closed
sets with empty intersection, each containing the next in its interior. -/
theorem escaping [CutPointSpace X] :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ (interior (F n)).Nonempty) ∧
      (∀ n, F (n + 1) ⊆ interior (F n)) ∧ ⋂ n, F n = ∅ := by
  classical
  obtain ⟨c, hc, ⟨F, hF⟩, hf, hi, he⟩ := ForbiddenTriples.cutPointSpace_chain (X := X)
  have cover (x : X) : ∃ i : c, x ∈ i.valᶜ := by
    by_contra! h
    have hmem : x ∈ ⋂₀ c :=
      mem_sInter.mpr fun G hG ↦ not_not.mp (h ⟨G, hG⟩)
    exact notMem_empty _ (he ▸ hmem)
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (fun i : c ↦ i.valᶜ)
    (fun i ↦ (hf _ i.property).1.isOpen_compl) cover
  have smaller (i : c) : ∃ j ∈ s, j.val ⊂ i.val := by
    obtain ⟨x, hx⟩ := (hf _ i.property).2
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hd x) _ isOpen_interior hx
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hy'
    have hn : ¬i.val ⊆ j.val := fun h ↦ hj' (h (interior_subset hy))
    exact ⟨j, hj, (hc.total j.property i.property).resolve_right hn, hn⟩
  obtain ⟨i₀, h₀, -⟩ := smaller ⟨F, hF⟩
  obtain ⟨f, heq⟩ := hs.exists_eq_range ⟨i₀, h₀⟩
  have next (n : ℕ) (i : c) : ∃ j : c, j.val ⊂ i.val ∧ j.val ⊆ (f n).val := by
    rcases hc.total i.property (f n).property with h | h
    · obtain ⟨j, -, hj⟩ := smaller i
      exact ⟨j, hj, hj.1.trans h⟩
    · obtain ⟨j, -, hj⟩ := smaller (f n)
      exact ⟨j, ⟨hj.1.trans h, fun he ↦ hj.2 (h.trans he)⟩, hj.1⟩
  choose g hg hg' using next
  let u : ℕ → c := Nat.rec i₀ g
  refine ⟨fun n ↦ (u n).val, fun n ↦ hf _ (u n).property,
    fun n ↦ hi _ (u (n + 1)).property _ (u n).property (hg n (u n)), ?_⟩
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := cover x
  obtain ⟨j, hj, hj'⟩ := smaller i
  obtain ⟨n, rfl⟩ := (show j ∈ range f from heq ▸ hj)
  exact hi (hj'.1 (hg' n (u n) (mem_iInter.mp hx (n + 1))))

omit [WeaklyLindelofSpace X] in
/-- In a feebly compact space, the interiors along the escaping chain would
have a common accumulation point. -/
theorem not_feeblyCompact_of_escaping (F : ℕ → Set X)
    (ho : ∀ n, IsClosed (F n) ∧ (interior (F n)).Nonempty)
    (hs : ∀ n, F (n + 1) ⊆ interior (F n)) (he : ⋂ n, F n = ∅) : ¬FeeblyCompactSpace X := by
  intro h
  have hm : Antitone F := antitone_nat_of_succ_le fun n ↦ (hs n).trans interior_subset
  obtain ⟨x, hx⟩ := h (fun n ↦ interior (F n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ (ho n).2)
  refine notMem_empty x (he ▸ mem_iInter.mpr fun n ↦ ?_)
  by_contra hn
  obtain ⟨m, ⟨y, hy, hy'⟩, hnm⟩ :=
    ((hx (F n)ᶜ ((ho n).1.isOpen_compl.mem_nhds hn)).and_eventually (eventually_ge_atTop n)).exists
  exact hy (hm hnm (interior_subset hy'))

omit [WeaklyLindelofSpace X] in
/-- Bands about successive levels form an open cover for which every
finite selection has a star missing a whole far side. -/
theorem not_starCompact_of_escaping (F : ℕ → Set X)
    (ho : ∀ n, IsClosed (F n) ∧ (interior (F n)).Nonempty)
    (hs : ∀ n, F (n + 1) ⊆ interior (F n)) (he : ⋂ n, F n = ∅) : ¬StarCompact X := by
  classical
  intro h
  have hm : Antitone F := antitone_nat_of_succ_le fun n ↦ (hs n).trans interior_subset
  let U : ℕ → Set X
    | 0 => (F 1)ᶜ
    | n + 1 => interior (F n) ∩ (F (n + 2))ᶜ
  have hu : ∀ n, IsOpen (U n)
    | 0 => (ho 1).1.isOpen_compl
    | n + 1 => isOpen_interior.inter (ho (n + 2)).1.isOpen_compl
  have misses (n : ℕ) {x : X} (hx : x ∈ U n) : x ∉ F (n + 1) := by
    cases n with
    | zero => exact hx
    | succ n => exact hx.2
  have cov (x : X) : ∃ n, x ∈ U n := by
    have miss : ∃ n, x ∉ F (n + 1) := by
      by_contra! hx
      exact notMem_empty x (he ▸ mem_iInter.mpr fun n ↦ hm n.le_succ (hx n))
    have hmin := Nat.find_spec miss
    have hprev (m : ℕ) (hm : m < Nat.find miss) := Nat.find_min miss hm
    generalize Nat.find miss = n at hmin hprev
    cases n with
    | zero => exact ⟨0, hmin⟩
    | succ n =>
      exact ⟨n + 1, hs n (not_not.mp (hprev n n.lt_succ_self)), hmin⟩
  obtain ⟨s, hfin, hstar⟩ := FamilyStar.elim h U hu cov
  obtain ⟨m, hm'⟩ := (show s.Finite from hfin).bddAbove
  obtain ⟨x, hx⟩ := (ho (m + 2)).2
  obtain ⟨i, hxi, j, hj, y, hy, hy'⟩ := hstar x
  have hi : m + 2 ≤ i :=
    Nat.le_of_not_lt fun hlt ↦ misses i hxi (hm hlt (interior_subset hx))
  have hj' : j ≤ m := hm' hj
  cases i with
  | zero => omega
  | succ i => exact misses j hy' (hm (show j + 1 ≤ i by omega) (interior_subset hy.1))

/-- A feebly compact weakly Lindelöf space cannot consist of cut points. -/
theorem not_of_feeblyCompact (h : FeeblyCompactSpace X) : ¬CutPointSpace X := by
  intro hcut
  obtain ⟨F, ho, hs, he⟩ := escaping (X := X)
  exact not_feeblyCompact_of_escaping F ho hs he h

/-- A star-compact weakly Lindelöf space cannot consist of cut points. -/
theorem not_of_starCompact (h : StarCompact X) : ¬CutPointSpace X := by
  intro hcut
  obtain ⟨F, ho, hs, he⟩ := escaping (X := X)
  exact not_starCompact_of_escaping F ho hs he h

end TopologyByExample.CutPointSpace
