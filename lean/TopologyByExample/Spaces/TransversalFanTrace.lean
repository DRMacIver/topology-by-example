/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanOuter
public import TopologyByExample.Spaces.PsiBounds

/-!
# Counting tests on open traces

Code an open set by its trace on a countable dense sequence.
Whether its closure meets a fixed countable compact set is a
Gδ condition on this code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraceTests

open Set Topology TopologicalSpace PsiPartitions

variable {Y : Type}

/-- Record which elements of a dense sequence are in an open set. -/
def record (d : ℕ → Y) (V : Set Y) (i : ℕ) : Bool := by
  classical
  exact decide (d i ∈ V)

theorem record_true {d : ℕ → Y} {V : Set Y} {i : ℕ} :
    record d V i = true ↔ d i ∈ V := by
  classical
  simp [record]

/-- Codes which have a positive entry at some element of U. -/
def hit (d : ℕ → Y) (U : Set Y) : Set Bits :=
  {b | ∃ i, d i ∈ U ∧ b i = true}

theorem hit_open (d : ℕ → Y) (U : Set Y) : IsOpen (hit d U) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro b ⟨i, hi, hb⟩
  have ho := (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous fun x : Bits ↦ x i from continuous_apply i)
  exact Filter.mem_of_superset (ho.mem_nhds hb) fun _ h ↦ ⟨i, hi, h⟩

variable [TopologicalSpace Y]

theorem record_mem_hit {d : ℕ → Y} (hd : DenseRange d) {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) :
    record d V ∈ hit d U ↔ (U ∩ V).Nonempty := by
  refine ⟨fun ⟨i, hi, h⟩ ↦ ⟨d i, hi, record_true.mp h⟩, fun h ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hi, hv'⟩ :=
    Dense.exists_mem_open (show Dense (range d) from hd) (hu.inter hv) h
  exact ⟨i, hi, record_true.mpr hv'⟩

theorem closure_test [FirstCountableTopology Y] {d : ℕ → Y} (hd : DenseRange d)
    {K : Set Y} (hc : K.Countable) (hk : IsCompact K) :
    ∃ Z : Set Bits, IsGδ Z ∧ ∀ V, IsOpen V →
      (record d V ∈ Z ↔ (K ∩ closure V).Nonempty) := by
  obtain ⟨W, hw, ho, hb⟩ := outer_basis hc hk
  refine ⟨⋂ U ∈ W, hit d U, IsGδ.biInter_of_isOpen hw (fun U _ ↦ hit_open d U),
    fun V hv ↦ ?_⟩
  rw [mem_iInter₂]
  constructor
  · intro hm
    by_contra hn
    have hs : K ⊆ (closure V)ᶜ := fun y hy hv' ↦ hn ⟨y, hy, hv'⟩
    obtain ⟨U, hu, hs'⟩ := hb _ isClosed_closure.isOpen_compl hs
    obtain ⟨y, hy, hyv⟩ := (record_mem_hit hd (ho U hu).1 hv).mp (hm U hu)
    exact hs' hy (subset_closure hyv)
  rintro ⟨y, hy, hyv⟩ U hu
  exact (record_mem_hit hd (ho U hu).1 hv).mpr
    (mem_closure_iff.mp hyv _ (ho _ hu).1 ((ho _ hu).2 hy))

end TopologyByExample.CompactTraceTests
