/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PropertyDCohenSelection
public import TopologyByExample.Theorems.SeparationMore

/-!
# Selecting closed discrete subsets of a countable closed set

Use nested local bases adapted to an enumeration of the set. At q r the
selected terms after r lie either outside the first neighbourhood or
among finitely many early terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Filter Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X] {q : ℕ → X} {F : Set X}

/-- A system of local bases along a countable set, with closures missing
F and with prescribed finite exclusions. -/
structure Bases (q : ℕ → X) (F : Set X) where
  /-- The `k`th neighbourhood of the point `q r` is `U r k`. -/
  U : ℕ → ℕ → Set X
  mem (r k : ℕ) : q r ∈ U r k
  isOpen (r k : ℕ) : IsOpen (U r k)
  anti (r : ℕ) : Antitone (U r)
  refine (r : ℕ) (V : Set X) : V ∈ 𝓝 (q r) → ∃ k, U r k ⊆ V
  avoid (r : ℕ) : Disjoint (closure (U r 0)) F
  exclude (r k n : ℕ) : n ≤ k → q n ∈ U r k → q n = q r

/-- Remove finitely many earlier points at each stage of a nested open basis. -/
theorem bases_exist [FirstCountableTopology X] [RegularSpace X] [T1Space X]
    (hf : IsClosed F) (hd : Disjoint (range q) F) : Nonempty (Bases q F) := by
  choose V hv hb using fun r ↦ (nhds_basis_opens (q r)).exists_antitone_subbasis
  choose W hw hw' using fun r ↦ (hasBasis_opens_closure (q r)).mem_iff.mp
    (hf.isOpen_compl.mem_nhds (Set.disjoint_left.mp hd (mem_range_self r)))
  let E (r k : ℕ) := q '' Iic k \ {q r}
  let U (r k : ℕ) := (V r k ∩ W r) \ E r k
  refine ⟨⟨U, fun r k ↦ ⟨⟨(hv r k).1, (hw r).1⟩, fun h ↦ h.2 rfl⟩, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact fun r k ↦ ((hv r k).2.inter (hw r).2).sdiff
      ((((finite_Iic k).image q).sdiff).isClosed)
  · intro r k l h x hx
    exact ⟨⟨(hb r).antitone h hx.1.1, hx.1.2⟩,
      fun h' ↦ hx.2 ⟨image_mono (Iic_subset_Iic.mpr h) h'.1, h'.2⟩⟩
  · intro r S hs
    obtain ⟨k, _, hk⟩ := (hb r).toHasBasis.mem_iff.mp hs
    exact ⟨k, fun _ h ↦ hk h.1.1⟩
  · intro r
    exact Set.disjoint_left.mpr fun _ hx ↦
      hw' r (closure_mono (show U r 0 ⊆ W r from fun _ h ↦ h.1.2) hx)
  intro r k n hn h
  exact by_contra fun hne ↦ h.2 ⟨mem_image_of_mem q hn, hne⟩

namespace Bases

/-- The relation used to select terms from the given enumeration. -/
def outside (A : Bases q F) (r n : ℕ) : Prop := q n ∉ A.U r 0

/-- The selected points form a closed discrete set. -/
theorem discrete (A : Bases q F) (hq : IsClosed (range q)) (a : ℕ → ℕ) :
    IsClosed (q '' selected A.outside a) ∧ IsDiscrete (q '' selected A.outside a) := by
  rw [isClosed_and_discrete_iff]
  intro x
  rw [disjoint_principal_right]
  by_cases h : x ∈ range q
  · obtain ⟨r, rfl⟩ := h
    let k := max r (a r)
    apply mem_nhdsWithin.mpr
    refine ⟨A.U r k, A.isOpen r k, A.mem r k, ?_⟩
    rintro _ ⟨hu, he⟩ ⟨n, hn, rfl⟩
    have hnk : n ≤ k := by
      rcases le_or_gt n r with hle | hgt
      · exact hle.trans (le_max_left _ _)
      exact ((hn r hgt).resolve_left fun h ↦ h (A.anti r (Nat.zero_le k) hu)).trans
        (le_max_right _ _)
    exact he (A.exclude r k n hnk hu)
  exact mem_of_superset (mem_nhdsWithin_of_mem_nhds (hq.isOpen_compl.mem_nhds h))
    (compl_subset_compl.mpr (image_subset_range _ _))

/-- Each sufficiently small neighbourhood at n lies in every earlier
first neighbourhood containing the point. -/
theorem following (A : Bases q F) :
    ∃ b : ℕ → ℕ, ∀ n k, b n ≤ k → ∀ r < n, q n ∈ A.U r 0 → A.U n k ⊆ A.U r 0 := by
  have h (n : ℕ) : ∀ᶠ k in atTop, ∀ r ∈ Iio n, q n ∈ A.U r 0 → A.U n k ⊆ A.U r 0 := by
    apply (eventually_all_finite (finite_Iio n)).mpr
    intro r _
    by_cases hn : q n ∈ A.U r 0
    · obtain ⟨l, hl⟩ := A.refine n _ ((A.isOpen r 0).mem_nhds hn)
      filter_upwards [eventually_ge_atTop l] with k hk _
      exact (A.anti n hk).trans hl
    exact Eventually.of_forall fun _ hx ↦ (hn hx).elim
  choose b hb using fun n ↦ eventually_atTop.mp (h n)
  exact ⟨b, hb⟩

end Bases

end TopologyByExample.Forcing.PropertyDCohen
