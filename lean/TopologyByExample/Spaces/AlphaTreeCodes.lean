/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTreeCovers
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaOpenCodes

/-!
# The third α-gap already occurs for an Fσ topology

For a fixed finite number of exceptional branches the corresponding
open-set codes form a compact family. Project off the branch parameters
and take the union over all finite numbers of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace TallIdeal MeasureTheory

namespace TopologyByExample.Alpha.Tree

private def covered (f : ℕ → Point) (m n : ℕ) :
    Set ((ℕ → Bool) × (Fin n → ℕ → Bool)) :=
  {w | w.1 m = false} ∪ ⋂ i, ({w | w.1 i = true} ∪
    ⋃ j, {w | f i ∈ branch (decode (w.2 j))})

private theorem compact_covered (f : ℕ → Point) (m n : ℕ) :
    IsCompact (covered f m n) := by
  apply IsClosed.isCompact
  have h (i : ℕ) : Continuous (fun w : (ℕ → Bool) × (Fin n → ℕ → Bool) ↦ w.1 i) :=
    (continuous_apply i).comp continuous_fst
  refine (isClosed_eq (h m) continuous_const).union (isClosed_iInter fun i ↦
    (isClosed_eq (h i) continuous_const).union (isClosed_iUnion_of_finite fun j ↦ ?_))
  have hj : Continuous (fun w : (ℕ → Bool) × (Fin n → ℕ → Bool) ↦ w.2 j) :=
    (continuous_apply j).comp continuous_snd
  exact (isClosed_branch (f i)).preimage hj

private theorem codes_eq (e : ℕ ≃ Point) (m : ℕ) (hm : e m = (∅ : Finset ℕ)) :
    openCodes e = ⋃ n, Prod.fst '' covered e m n := by
  ext z
  constructor
  · rintro ⟨U, hu, he⟩
    by_cases hx : (∅ : Finset ℕ) ∈ U
    · obtain ⟨n, g, hg⟩ := open_iff_branches.mp hu hx
      refine mem_iUnion.mpr ⟨n, (z, g), Or.inr (mem_iInter.mpr fun i ↦ ?_), rfl⟩
      by_cases hi : e i ∈ U
      · exact .inl (he.symm.subset hi)
      exact .inr (mem_iUnion.mpr (hg _ hi))
    have h : z m = false :=
      Bool.eq_false_iff.mpr fun h ↦ hx (hm ▸ (show e m ∈ U from he.subset h))
    exact mem_iUnion.mpr ⟨0, (z, Fin.elim0), .inl h, rfl⟩
  intro hz
  obtain ⟨n, hz⟩ := mem_iUnion.mp hz
  obtain ⟨⟨z, g⟩, h, rfl⟩ := hz
  refine ⟨e '' decode z, open_iff_branches.mpr fun hx ↦ ?_,
    (e.injective.preimage_image _).symm⟩
  have hm' : z m = true := e.injective.mem_set_image.mp (hm.symm ▸ hx)
  have h' := Or.resolve_left h (fun h ↦ Bool.noConfusion (hm'.symm.trans h))
  refine ⟨n, g, fun d hd ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.surjective d
  rcases mem_iInter.mp h' i with hi | hi
  · exact (hd (mem_image_of_mem e (show i ∈ decode z from hi))).elim
  obtain ⟨j, hj⟩ := mem_iUnion.mp hi
  exact ⟨j, hj⟩

/-- Under every enumeration, even a partial enumeration, the family
of open traces of the tree is Fσ in the Cantor cube. -/
theorem sigmaCompact_openCodes (f : ℕ → Point) : IsSigmaCompact (openCodes f) := by
  have : Infinite Point := inferInstanceAs (Infinite (Finset ℕ))
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Point) := nonempty_equiv_of_countable
  obtain ⟨m, hm⟩ := e.surjective (∅ : Finset ℕ)
  refine sigmaCompact_openCodes_of_subset (f := e) ?_ fun y _ ↦ e.surjective y
  rw [codes_eq e m hm]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦
    (compact_covered _ _ n).image continuous_fst

/-- In particular the topology is analytic. -/
theorem analytic_openCodes (f : ℕ → Point) : AnalyticSet (openCodes f) :=
  analytic_openCodes_of_sigmaCompact (sigmaCompact_openCodes f)

/-- Sharpness of the two-tier theorem within countable bisequential spaces. -/
theorem third_gap :
    Bisequential Point ∧ FrechetUrysohnSpace Point ∧ Ramsey Point ∧
      Space .three Point ∧ ¬ Space .two Point ∧
      ∀ f : ℕ → Point, IsSigmaCompact (openCodes f) :=
  ⟨bisequential, bisequential.frechet, bisequential.ramsey, positive, negative,
    sigmaCompact_openCodes⟩

end TopologyByExample.Alpha.Tree
