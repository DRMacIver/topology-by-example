/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Coherent totally disconnected spaces have unique sequential limits

A totally disconnected space is `T₁`: a point and a point in its closure are joined by a path.
Suppose a sequence `u` converges to two distinct points `a` and `b`, and let `R` be its range
without `a` and `b`. For `B ⊆ R` the sets `B ∪ {a}` and `B ∪ {b}` are compact, and saturated
since the space is `T₁`, so by coherence their intersection `B` is compact. The set `R` is
infinite (otherwise the sequence would eventually equal both `a` and `b`), and as a subspace it is
Noetherian, since all its subsets are compact. It therefore contains an infinite set on which
every open set meeting it is cofinite; such a set is connected, which contradicts total
disconnectedness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoherentTotallyDisconnected

variable {X : Type*} [TopologicalSpace X]

/-- Totally disconnected spaces are `T₁`. -/
theorem t1Space_of_totallyDisconnectedSpace [TotallyDisconnectedSpace X] : T1Space X := by
  refine t1Space_iff_specializes_imp_eq.2 fun x y h ↦ ?_
  have hy : y ∈ connectedComponent x :=
    pathComponent_subset_component x (h.joinedIn (mem_univ x) (mem_univ y)).joined
  rw [totallyDisconnectedSpace_iff_connectedComponent_singleton.1 inferInstance x] at hy
  exact hy.symm

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 [T1Space X] (S : Set X) : IsSaturated S := by
  refine isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_
  have : x = y := by simpa [SpecLE] using hxy
  exact this ▸ hx

/-- A subset of the range of a sequence, together with a limit of the sequence, is compact. -/
theorem isCompact_insert_of_subset_range {u : ℕ → X} {a : X} (ha : Tendsto u atTop (𝓝 a))
    {B : Set X} (hB : B ⊆ range u) : IsCompact (insert a B) := by
  classical
  let v : ℕ → X := fun n ↦ if u n ∈ B then u n else a
  have hv : Tendsto v atTop (𝓝 a) := by
    refine (nhds_basis_opens a).tendsto_right_iff.2 fun U ⟨haU, hU⟩ ↦ ?_
    filter_upwards [ha.eventually (hU.mem_nhds haU)] with n hn
    by_cases h : u n ∈ B
    · simpa [v, h] using hn
    · simpa [v, h] using haU
  have heq : insert a B = insert a (range v) := by
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_insert _ _
      · obtain ⟨n, rfl⟩ := hB hx
        exact Or.inr ⟨n, by simp [v, hx]⟩
    · rintro (rfl | ⟨n, rfl⟩)
      · exact mem_insert _ _
      · by_cases h : u n ∈ B
        · simp [v, h]
        · simp [v, h]
  rw [heq]
  exact hv.isCompact_insert_range

/-- Coherent totally disconnected spaces have unique sequential limits. -/
theorem uniqueSequentialLimitsSpace [CoherentSpace X] [TotallyDisconnectedSpace X] :
    UniqueSequentialLimitsSpace X := by
  have := t1Space_of_totallyDisconnectedSpace (X := X)
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hab
  let R : Set X := range u \ {a, b}
  have hcpt : ∀ B ⊆ R, IsCompact B := by
    intro B hB
    have hBr : B ⊆ range u := fun x hx ↦ (hB hx).1
    have h := CoherentSpace.isCompact_inter _ _ (isCompact_insert_of_subset_range ha hBr)
      (isSaturated_of_t1 _) (isCompact_insert_of_subset_range hb hBr) (isSaturated_of_t1 _)
    have heq : insert a B ∩ insert b B = B := by
      ext x
      constructor
      · rintro ⟨rfl | hxa, rfl | hxb⟩
        · exact (hab rfl).elim
        · exact hxb
        · exact hxa
        · exact hxa
      · intro hx
        exact ⟨Or.inr hx, Or.inr hx⟩
    rwa [heq] at h
  have hRinf : R.Infinite := by
    intro hRfin
    have hev : ∀ c d : X, c ≠ d → (c = a ∧ d = b ∨ c = b ∧ d = a) →
        Tendsto u atTop (𝓝 c) → ∀ᶠ n in atTop, u n = c := by
      intro c d hcd hcab hc
      have hcl : IsClosed (R ∪ {d}) := (hRfin.union (finite_singleton d)).isClosed
      have hc' : c ∉ R ∪ {d} := by
        rintro (hcR | hcd')
        · rcases hcab with ⟨rfl, -⟩ | ⟨rfl, -⟩
          · exact hcR.2 (by simp)
          · exact hcR.2 (by simp)
        · exact hcd hcd'
      filter_upwards [hc.eventually (hcl.isOpen_compl.mem_nhds hc')] with n hn
      by_contra hne
      have hnd : u n ≠ d := fun h ↦ hn (Or.inr h)
      refine hn (Or.inl ⟨⟨n, rfl⟩, ?_⟩)
      rintro (h | h) <;> rcases hcab with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hne h
      · exact hnd h
      · exact hnd h
      · exact hne (by simpa using h)
    obtain ⟨n, hna, hnb⟩ := ((hev a b hab (Or.inl ⟨rfl, rfl⟩) ha).and
      (hev b a (Ne.symm hab) (Or.inr ⟨rfl, rfl⟩) hb)).exists
    exact hab (hna.symm.trans hnb)
  have : NoetherianSpace R := noetherianSpace_iff_isCompact.2 fun s ↦ by
    rw [Subtype.isCompact_iff]
    exact hcpt _ (by simp)
  obtain ⟨M, -, hM, hcof⟩ := InfiniteNoetherianSubset.exists_cofinite_subset R hRinf
  have := (isTotallyDisconnected_of_totallyDisconnectedSpace M)
    M subset_rfl (InfiniteNoetherianSubset.isPreconnected_of_cofinite hM hcof)
  exact hM (this.finite)

end TopologyByExample.CoherentTotallyDisconnected
