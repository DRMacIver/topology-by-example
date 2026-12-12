/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenCore
public import TopologyByExample.Theorems.FirstCountableWellFilteredSober
public import TopologyByExample.Theorems.SecondScottSobriety

/-!
# A compact second-countable core-compact non-sober Scott dcpo

This variant of Yuxu Chen's construction in *A non-sober core-compact
meet-continuous dcpo* gives the separation of core compactness and local
compactness for Scott spaces. We use the second-countability theorem of
Zhengmao He and Yujing Zhang for the last step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

private theorem high_point (n : ℕ) (t : ℝ) (ht : t < 1) :
    ∃ x : ChenDcpo, t < x.val.h ∧ ∀ j < n, x.val.A j = ∅ := by
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (max_lt ht zero_lt_one)
  have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa using cap_pos 1 j
  obtain ⟨p, hp, _, hm⟩ := realize n ((le_max_right _ _).trans_lt hq) hq' le_rfl hf
  exact ⟨p, ((le_max_left _ _).trans_lt hq).trans_eq hp.symm, hm⟩

instance : PreirreducibleSpace ChenDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨t, ht, n, hn⟩ := hu x hx
    obtain ⟨u, hu, m, hm⟩ := hv y hy
    obtain ⟨z, hz, he⟩ := high_point (max n m) (max t u)
      (max_lt (ht.trans x.val.high) (hu.trans y.val.high))
    exact ⟨z, trivial, hn ⟨(le_max_left _ _).trans_lt hz,
      fun j hj ↦ by simp [he j (hj.trans_le (le_max_left _ _))]⟩,
      hm ⟨(le_max_right _ _).trans_lt hz,
        fun j hj ↦ by simp [he j (hj.trans_le (le_max_right _ _))]⟩⟩

instance : CompactSpace ChenDcpo where
  isCompact_univ := by
    let p := ground fun _ ↦ Finset.univ
    have he : saturation {p} = univ := by
      apply eq_univ_of_forall
      intro x
      exact mem_saturation_iff.mpr ⟨p, rfl, spec_iff.mpr
        ⟨x.val.low, fun _ ↦ Finset.subset_univ _⟩⟩
    rw [← he]
    exact IsCompact.saturation isCompact_singleton

/-- Any prospective generic point is too low. -/
theorem not_soberSpace : ¬SoberSpace ChenDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set ChenDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨y, hy, _⟩ := high_point 0 _ x.val.high
  have hle : y ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact hy.not_ge hle.1

/-- Approaching height one gives countably many dense open sets with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace ChenDcpo := by
  intro h
  obtain ⟨u, _, hu, ht⟩ := exists_seq_strictMono_tendsto (1 : ℝ)
  let U := fun n ↦ {x : ChenDcpo | u n < x.val.h}
  have ho (n) : IsOpen (U n) := fun _ hx ↦ ⟨_,hx,0,fun _ hy ↦ hy.1⟩
  have hd (n) : Dense (U n) := by
    obtain ⟨x, hx, _⟩ := high_point 0 _ (hu n)
    exact (ho n).dense ⟨x,hx⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨n, hn⟩ := ((tendsto_order.mp ht).1 _ x.val.high).exists
  exact hn.not_ge (show u n < x.val.h from mem_iInter.mp hx n).le

/-- First countability and non-sobriety rule out well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace ChenDcpo := by
  intro h
  have : QuasiSober ChenDcpo :=
    FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered
  exact not_soberSpace {}

/-- Second countability and non-sobriety rule out local compactness. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace ChenDcpo := by
  intro h
  exact not_soberSpace SecondScott.soberSpace

end TopologyByExample.ChenDcpo
