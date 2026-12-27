/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsBounds
public import TopologyByExample.Spaces.InitialRowsTightness
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Separation.Regular

/-!
# Complete normality and countable dispersion

A prefix of infinite length need not be separable from the prefixes
incompatible with it. On a single branch two comparable points survive
the removal of any countable set when cofinality is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] [NoMaxOrder L] {D : Set (L → Bool)}

theorem not_completely_normal (hd : Dense D) (hl : ℵ₀ < Order.cof L) :
    ¬ CompletelyNormalSpace (Point D) := by
  intro h
  obtain ⟨a, ha⟩ := long_segment hl
  obtain ⟨p, hp⟩ := window_nonempty hd {a} (fun _ ↦ false)
  let A := {q : Point D | q.ht ≤ a ∧ q ∉ closure {p}}
  have hs : Disjoint (closure {p}) A := disjoint_left.mpr fun _ hq hA ↦ hA.2 hq
  have ht : Disjoint {p} (closure A) := by
    refine disjoint_singleton_left.mpr fun hx ↦ ?_
    obtain ⟨q, hq, hm⟩ := mem_closure_iff.mp hx _ (window_open _ _) hp
    exact (hq a (Finset.mem_singleton_self _)).1.not_ge hm.1
  obtain ⟨U, V, ho, hv, hu, hm, he⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal hs ht)
  obtain ⟨F, _, hf⟩ := window_mem (ho.mem_nhds (hu (mem_singleton p)))
  obtain ⟨i, hi, hn⟩ := (aleph0_le_mk_set.mp ha).exists_notMem_finset F
  obtain ⟨q, hq⟩ := window_nonempty hd (insert i (insert a F)) (update p.bit i (!p.bit i))
  have huq : q ∈ U := by
    refine hf fun j hj ↦ ?_
    obtain ⟨hh, hq'⟩ := hq j (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hj))
    exact ⟨hh, hq'.trans (update_of_ne (fun h : j = i ↦ hn (h ▸ hj)) _ _)⟩
  have hal := (hq a (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))).1
  have hs' : q ⤳ truncate a (full q) :=
    specializes_iff.mpr ⟨hal.le, fun j hj ↦
      (full_bit q (lt_trans hj hal)).trans (ite_eq_left hj).symm⟩
  refine disjoint_left.mp he huq (hs'.mem_open hv (hm ⟨le_rfl, fun hx ↦ ?_⟩))
  have h₁ := (specializes_iff.mp (specializes_iff_mem_closure.mpr hx)).2 i hi
  have h₂ := (specializes_iff.mp hs').2 i hi
  have h₃ := (hq i (Finset.mem_insert_self _ _)).2
  have h₄ := (h₁.trans h₂.symm).trans h₃
  simp at h₄

omit [Nonempty L] in
theorem not_dispersion (hd : D.Nonempty) (hl : ℵ₀ < Order.cof L) :
    ¬ HasCountableDispersionSet (Point D) := by
  rintro ⟨S, hs, ht⟩
  obtain ⟨v, hv⟩ := hd
  let y : D := ⟨v, hv⟩
  have hn : ¬ IsCofinal (Point.ht '' S) := fun h ↦ hl.not_ge
    ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr (hs.image _)))
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp hn
  obtain ⟨b, hb⟩ := exists_gt a
  have hm (i : L) (hi : a ≤ i) : truncate i y ∈ Sᶜ :=
    fun h ↦ hi.not_gt (ha _ (mem_image_of_mem _ h))
  have hc : IsPreconnected ({truncate a y, truncate b y} : Set (Point D)) :=
    isPreconnected_singleton.subset_closure (subset_insert _ _)
      (insert_subset (specializes_iff_mem_closure.mp (longer y hb.le)) subset_closure)
  have he := ht _ (insert_subset (hm _ le_rfl) (singleton_subset_iff.mpr (hm _ hb.le))) hc
  exact hb.ne (congrArg Point.ht (he (mem_insert _ _) (mem_insert_of_mem _ (mem_singleton _))))

end TopologyByExample.InitialRows
