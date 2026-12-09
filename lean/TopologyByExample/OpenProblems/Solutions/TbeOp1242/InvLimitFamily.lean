/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimit

/-!
# Covering dimension of the supremum of a family of topologies

Let `σ i` (`i : ι`, `ι` nonempty) be topologies on a set `X`, and write `σ_S = ⨅ i ∈ S, σ i`
for the supremum (in the usual sense) of the subfamily indexed by `S`. Suppose that every
`σ_s` with `s` finite and nonempty is metrizable of covering dimension at most `n`, that every
`σ_S` with `S` countable and nonempty is normal, and that the supremum `τ = ⨅ i, σ i` of the
whole family is hereditarily Lindelöf. Then `τ` has covering dimension at most `n`
(`coveringDimLe_iInf_family`; the case `n = 1` is `coveringDimLe_one_iInf_family`).

Proof: each member `U` of a finite `τ`-open cover is, around each of its points, a
neighbourhood for some `σ_s` with `s` finite; hereditary Lindelöfness gives countably many
such `s` whose union `S` (enlarged by a fixed index) makes every member of the cover
`σ_S`-open. Enumerating `S` by an increasing sequence of finite sets and applying
`coveringDimLe_iInf_of_antitone` shows that `σ_S` has covering dimension at most `n`, and a
`σ_S`-open refinement is `τ`-open since `τ` is finer than `σ_S`.

This replaces Charalambous's use of his inverse-limit theorem (Proc. Amer. Math. Soc. 58
(1976), Prop. 1) in *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006)
67–76; the argument is our own, not taken from the source.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v

variable {X : Type u}

/-- A neighbourhood of a point in the supremum of a family of topologies is a neighbourhood
of that point for the supremum of a finite subfamily. -/
theorem exists_finset_mem_interior_of_isOpen_iInf {ι : Type v} (σ : ι → TopologicalSpace X)
    {U : Set X} (hU : IsOpen[⨅ i, σ i] U) {x : X} (hx : x ∈ U) :
    ∃ s : Finset ι, x ∈ @interior X (⨅ i ∈ s, σ i) U := by
  have h : U ∈ @nhds X (⨅ i, σ i) x := @IsOpen.mem_nhds X (⨅ i, σ i) _ _ hU hx
  rw [nhds_iInf, Filter.mem_iInf] at h
  obtain ⟨I, hI, V, hV, rfl⟩ := h
  refine ⟨hI.toFinset, (@mem_interior_iff_mem_nhds X (⨅ i ∈ hI.toFinset, σ i) _ _).2 ?_⟩
  have : Finite I := hI
  rw [nhds_iInf, Filter.iInter_mem]
  intro j
  refine Filter.mem_iInf_of_mem j.val ?_
  rw [nhds_iInf]
  exact Filter.mem_iInf_of_mem (hI.mem_toFinset.2 j.property) (hV j)

/-- **Covering dimension of the supremum of a family of topologies.** If every finite
nonempty subfamily has a metrizable supremum of covering dimension at most `n`, every countable
nonempty subfamily has a normal supremum, and the supremum of the whole family is hereditarily
Lindelöf, then the latter has covering dimension at most `n`. -/
theorem coveringDimLe_iInf_family {n : ℕ} {ι : Type v} [Nonempty ι]
    (σ : ι → TopologicalSpace X)
    (hfin : ∀ s : Finset ι, s.Nonempty → @MetrizableSpace X (⨅ i ∈ s, σ i) ∧
      @OpenProblems.CoveringDimLe n X (⨅ i ∈ s, σ i))
    (hcount : ∀ S : Set ι, S.Countable → S.Nonempty → @NormalSpace X (⨅ i ∈ S, σ i))
    (hL : @HereditarilyLindelofSpace X (⨅ i, σ i)) :
    @OpenProblems.CoveringDimLe n X (⨅ i, σ i) := by
  classical
  intro k U hUo hUcov
  have hloc := fun (i : Fin k) (x : X) (hx : x ∈ U i) ↦
    exists_finset_mem_interior_of_isOpen_iInf σ (hUo i) hx
  choose! s hs using hloc
  -- the local neighbourhoods
  let N : Fin k → X → Set X := fun i x ↦ @interior X (⨅ j ∈ s i x, σ j) (U i)
  have hτs : ∀ s' : Set ι, (⨅ i, σ i) ≤ ⨅ j ∈ s', σ j := fun s' ↦
    le_iInf₂ fun j _ ↦ iInf_le σ j
  have hNo : ∀ i x, IsOpen[⨅ i, σ i] (N i x) := fun i x ↦
    isOpen_of_le (hτs (s i x : Set ι)) (by
      simpa only [Finset.mem_coe] using @isOpen_interior X (⨅ j ∈ s i x, σ j) (U i))
  have hNU : ∀ i x, N i x ⊆ U i := fun i x ↦ @interior_subset X (⨅ j ∈ s i x, σ j) (U i)
  have hlind : ∀ i, ∃ r : Set X, r.Countable ∧ U i ⊆ ⋃ x ∈ r, N i x := by
    intro i
    have hUL := @HereditarilyLindelofSpace.isLindelof X (⨅ i, σ i) hL (U i)
    exact @IsLindelof.elim_countable_subcover X (⨅ i, σ i) (U i) X hUL (N i) (hNo i)
      fun x hx ↦ mem_iUnion.2 ⟨x, hs i x hx⟩
  choose r hrc hrU using hlind
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  let S : Set ι := {i₀} ∪ ⋃ (i : Fin k) (x ∈ r i), (s i x : Set ι)
  have hSc : S.Countable :=
    (countable_singleton i₀).union (countable_iUnion fun i ↦
      (hrc i).biUnion fun x _ ↦ (s i x).finite_toSet.countable)
  have hSne : S.Nonempty := ⟨i₀, Or.inl rfl⟩
  let σS : TopologicalSpace X := ⨅ j ∈ S, σ j
  -- every member of the cover is `σS`-open
  have hUS : ∀ i, IsOpen[σS] (U i) := by
    intro i
    have heq : U i = ⋃ x ∈ r i, N i x :=
      Subset.antisymm (hrU i) (iUnion₂_subset fun x _ ↦ hNU i x)
    rw [heq]
    refine @isOpen_biUnion X X σS (r i) (N i) fun x hx ↦ ?_
    have hle : σS ≤ ⨅ j ∈ s i x, σ j := le_iInf₂ fun j hj ↦
      iInf₂_le j (Or.inr (mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨x, hx, Finset.mem_coe.2 hj⟩⟩))
    exact isOpen_of_le hle (@isOpen_interior X (⨅ j ∈ s i x, σ j) (U i))
  -- enumerate `S` by an increasing sequence of nonempty finite sets
  obtain ⟨e, he⟩ := hSc.exists_eq_range hSne
  let sm : ℕ → Finset ι := fun m ↦ (Finset.range (m + 1)).image e
  have hsm_ne : ∀ m, (sm m).Nonempty := fun m ↦ ⟨e 0, Finset.mem_image.2
    ⟨0, Finset.mem_range.2 (Nat.succ_pos m), rfl⟩⟩
  have hsmS : ∀ m j, j ∈ sm m → j ∈ S := fun m j hj ↦ by
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hj
    rw [he]
    exact mem_range_self a
  let t : ℕ → TopologicalSpace X := fun m ↦ ⨅ j ∈ sm m, σ j
  have hmono : ∀ m, t (m + 1) ≤ t m := fun m ↦ le_iInf₂ fun j hj ↦ iInf₂_le j (by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hj
    exact Finset.mem_image.2 ⟨a, Finset.mem_range.2 (by
      have := Finset.mem_range.1 ha; omega), rfl⟩)
  have heqS : (⨅ m, t m) = σS := by
    refine le_antisymm (le_iInf₂ fun j hj ↦ ?_) (le_iInf fun m ↦ le_iInf₂ fun j hj ↦
      iInf₂_le j (hsmS m j hj))
    rw [he] at hj
    obtain ⟨a, rfl⟩ := hj
    exact (iInf_le t a).trans (iInf₂_le (e a) (Finset.mem_image.2
      ⟨a, Finset.mem_range.2 (Nat.lt_succ_self a), rfl⟩))
  have hnormS : @NormalSpace X (⨅ m, t m) := by
    rw [heqS]
    exact hcount S hSc hSne
  have hdimS : @OpenProblems.CoveringDimLe n X σS := by
    rw [← heqS]
    exact coveringDimLe_iInf_of_antitone t hmono (fun m ↦ (hfin (sm m) (hsm_ne m)).1)
      (fun m ↦ (hfin (sm m) (hsm_ne m)).2) hnormS
  obtain ⟨m, V, hV, hVcov, hord⟩ := hdimS k U hUS hUcov
  exact ⟨m, V, fun j ↦ ⟨isOpen_of_le (hτs S) (hV j).1, (hV j).2⟩, hVcov, hord⟩

/-- **B2.** The case `n = 1` of `coveringDimLe_iInf_family`. -/
theorem coveringDimLe_one_iInf_family {ι : Type v} [Nonempty ι] (σ : ι → TopologicalSpace X)
    (hfin : ∀ s : Finset ι, s.Nonempty → @MetrizableSpace X (⨅ i ∈ s, σ i) ∧
      @OpenProblems.CoveringDimLe 1 X (⨅ i ∈ s, σ i))
    (hcount : ∀ S : Set ι, S.Countable → S.Nonempty → @NormalSpace X (⨅ i ∈ S, σ i))
    (hL : @HereditarilyLindelofSpace X (⨅ i, σ i)) :
    @OpenProblems.CoveringDimLe 1 X (⨅ i, σ i) :=
  coveringDimLe_iInf_family σ hfin hcount hL

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
