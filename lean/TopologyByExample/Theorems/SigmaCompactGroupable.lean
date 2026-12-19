/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers

/-!
# Groupings from compact exhaustions

For each open ω-cover choose fresh finite blocks covering longer initial segments
of the compact exhaustions of the finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

private theorem compact_block (hu : U ∈ omegaCovers X) (i : ℕ)
    (K : Set (Fin i → X)) (hk : IsCompact K) {A : Set (Set X)} (ha : A.Finite) :
    ∃ B ⊆ U \ A, B.Finite ∧ ∀ x ∈ K, ∃ u ∈ B, ∀ j, x j ∈ u := by
  classical
  let W (u : Set X) := (univ : Set (Fin i)).pi fun _ ↦ u
  have ho (u) (hm : u ∈ U \ A) : IsOpen (W u) :=
    isOpen_set_pi finite_univ fun _ _ ↦ hu.1.isOpen u hm.1
  have hc : K ⊆ ⋃ u ∈ U \ A, W u := by
    intro x _
    obtain ⟨u, hm, hs⟩ := hu.2.finite_subset_avoid (Finset.univ.image x) ha
    exact mem_iUnion₂.mpr ⟨u, hm, fun j _ ↦ hs (Finset.mem_image_of_mem x (Finset.mem_univ j))⟩
  obtain ⟨B, hb, hf, hcov⟩ := hk.elim_finite_subcover_image ho hc
  refine ⟨B, hb, hf, fun x hx ↦ ?_⟩
  obtain ⟨u, hm, hxu⟩ := mem_iUnion₂.mp (hcov hx)
  exact ⟨u, hm, fun j ↦ hxu j (mem_univ j)⟩

variable [SigmaCompactSpace X]

private theorem fresh_block (hu : U ∈ omegaCovers X) (n : ℕ) (A : Set (Set X))
    (ha : A.Finite) :
    ∃ B ⊆ U \ A, B.Finite ∧ B.Nonempty ∧ ∀ i ≤ n, ∀ x ∈ compactCovering (Fin i → X) n,
      ∃ u ∈ B, ∀ j, x j ∈ u := by
  choose B hb hf he using fun i ↦
    compact_block hu i _ (isCompact_compactCovering (Fin i → X) n) ha
  obtain ⟨v, hv, -⟩ := hu.2.finite_subset_avoid ∅ ha
  refine ⟨insert v (⋃ i ∈ Iic n, B i),
    insert_subset hv (iUnion₂_subset fun i _ ↦ hb i),
    ((finite_Iic n).biUnion fun i _ ↦ hf i).insert _, insert_nonempty _ _,
    fun i hi x hx ↦ ?_⟩
  obtain ⟨u, hm, hxu⟩ := he i x hx
  exact ⟨u, .inr (mem_iUnion₂.mpr ⟨i, hi, hm⟩), hxu⟩

/-- An increasing sequence of compacta filling each finite power lets us choose
pairwise disjoint finite blocks eventually catching each finite set. -/
theorem OmegaChooseGroupable.of_sigmaCompact : OmegaChooseGroupable X := by
  classical
  intro U hu
  choose! F hs hf hne he using fresh_block hu
  let A : ℕ → Set (Set X) := Nat.rec ∅ fun n a ↦ a ∪ F n a
  let B n := F n (A n)
  have ha (n) : A n.succ = A n ∪ B n := rfl
  have hfin (n) : (A n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact ih.union (hf n _ ih)
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  have hd {i j} (hij : i < j) : Disjoint (B i) (B j) := by
    have hi : B i ⊆ A i.succ := by rw [ha]; exact subset_union_right
    exact Set.disjoint_left.mpr fun _ hui huj ↦
      (hs j _ (hfin j) huj).2 (hmono hij (hi hui))
  refine omegaGroupable_of_blocks hu B (fun n ↦ ⟨hf n _ (hfin n), hne n _ (hfin n),
    fun u hm ↦ (hs n _ (hfin n) hm).1⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd (fun e ↦ (hd e).symm)) fun s ↦ ?_
  let e := s.equivFin
  let x (i : Fin s.card) := (e.symm i).val
  obtain ⟨m, hm⟩ := exists_mem_compactCovering x
  filter_upwards [eventually_ge_atTop m, eventually_ge_atTop s.card] with n hn hi
  obtain ⟨u, hu, hx⟩ := he n _ (hfin n) _ hi x (compactCovering_subset _ hn hm)
  refine ⟨u, hu, fun y hy ↦ ?_⟩
  simpa only [x, Equiv.symm_apply_apply] using hx (e ⟨y, hy⟩)

end TopologyByExample.SelectionPrinciples
