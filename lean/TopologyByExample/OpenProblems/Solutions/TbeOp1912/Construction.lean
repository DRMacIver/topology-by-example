/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.Sequences

/-!
# Two sequential group topologies whose join is not sequential

Let `Mat` be the group of row-finite matrices `ℕ → ℕ → ZMod 2` (all but finitely many rows
vanish), the direct sum of countably many Cantor groups `2^ℕ`. We put two Hausdorff group
topologies on `Mat`:

* `t₁`, the box topology, with the open subgroups `{f | ∀ i, ∀ j < m i, f i j = 0}`
  (`m : ℕ → ℕ`) as a base at `0`;
* `t₂`, the topology in which each summand is discrete, with the open subgroups
  `{f | ∀ i < n, f i = 0}` (`n : ℕ`) as a base at `0`.

The topology `t₂` is first countable, hence sequential. The topology `t₁` is sequential: if `F`
is sequentially closed and `x ∉ F`, a recursion on the rows, using sequential compactness of
`ℕ → ℕ → ZMod 2`, produces `m` with `x + N(m)` disjoint from `F`. A sequence converging in both
topologies is eventually constant, so `{0}ᶜ` is sequentially closed in `t₁ ⊓ t₂` (the coarsest
topology finer than both), while `{0}` is not open there. Hence `t₁ ⊓ t₂` is not sequential.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-- The row-finite matrices with entries in `ZMod 2`: all but finitely many rows vanish. -/
def rowFinite : AddSubgroup (ℕ → ℕ → ZMod 2) where
  carrier := {f | ∃ n, ∀ i, n ≤ i → f i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨max a b, fun i hi ↦ ?_⟩
    simp [ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi)]
  neg_mem' := by
    rintro f ⟨a, ha⟩
    exact ⟨a, fun i hi ↦ by simp [ha i hi]⟩

/-- The group of row-finite `ZMod 2`-matrices. -/
abbrev Mat : Type := rowFinite

/-- Two row-finite matrices agree on all rows from some index on. -/
theorem exists_rows_eq (f x : Mat) : ∃ n, ∀ i, n ≤ i → f.val i = x.val i := by
  obtain ⟨a, ha⟩ := f.property
  obtain ⟨b, hb⟩ := x.property
  exact ⟨max a b, fun i hi ↦ by rw [ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi)]⟩

/-! ### The box topology `t₁` -/

/-- The basic subgroup of the box topology: matrices vanishing in row `i` below column `m i`. -/
def boxNbhd (m : ℕ → ℕ) : Set Mat := {f | ∀ i, ∀ j < m i, f.val i j = 0}

/-- The filter basis of the box topology at `0`. -/
@[instance_reducible]
def boxBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range boxNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨fun i ↦ max (m i) (m' i), rfl⟩, fun f hf ↦ ⟨fun i j hj ↦ ?_, fun i j hj ↦ ?_⟩⟩
      · exact hf i j (lt_max_of_lt_left hj)
      · exact hf i j (lt_max_of_lt_right hj))
    (by rintro _ ⟨m, rfl⟩ i j _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i j hj
      simp [hf i j hj, hg i j hj])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i j hj ↦ ?_⟩
      simp [hf i j hj])

/-- The box topology on `Mat`. -/
@[instance_reducible]
def t₁ : TopologicalSpace Mat := boxBasis.topology

/-- The box topology is a group topology. -/
theorem isTopologicalAddGroup_t₁ : @IsTopologicalAddGroup Mat t₁ _ :=
  boxBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in the box topology: agreement with `x` in row `i` below `m i`. -/
theorem nhds_t₁_basis (x : Mat) :
    (@nhds Mat t₁ x).HasBasis (fun _ : ℕ → ℕ ↦ True)
      (fun m ↦ {f : Mat | ∀ i, ∀ j < m i, f.val i j = x.val i j}) := by
  refine (boxBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨m, rfl⟩
    refine ⟨m, trivial, fun f hf ↦ ⟨f - x, fun i j hj ↦ ?_, by simp⟩⟩
    simp [hf i j hj]
  · intro m _
    refine ⟨boxNbhd m, ⟨m, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i j hj
    simp [hg i j hj]

/-- The box topology is Hausdorff. -/
theorem t2Space_t₁ : @T2Space Mat t₁ := by
  let := t₁
  rw [boxBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  refine Subtype.ext (funext fun i ↦ funext fun j ↦ ?_)
  exact hf _ ⟨fun _ ↦ j + 1, rfl⟩ i j (Nat.lt_succ_self j)

/-! ### The topology `t₂` making each summand discrete -/

/-- The basic subgroup of `t₂`: matrices whose first `n` rows vanish. -/
def rowNbhd (n : ℕ) : Set Mat := {f | ∀ i < n, f.val i = 0}

/-- The filter basis of `t₂` at `0`. -/
@[instance_reducible]
def rowBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range rowNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨max m m', rfl⟩, fun f hf ↦ ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩⟩
      · exact hf i (lt_max_of_lt_left hi)
      · exact hf i (lt_max_of_lt_right hi))
    (by rintro _ ⟨m, rfl⟩ i _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i hi
      simp [hf i hi, hg i hi])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i hi ↦ ?_⟩
      simp [hf i hi])

/-- The topology on `Mat` making each summand discrete. -/
@[instance_reducible]
def t₂ : TopologicalSpace Mat := rowBasis.topology

/-- `t₂` is a group topology. -/
theorem isTopologicalAddGroup_t₂ : @IsTopologicalAddGroup Mat t₂ _ :=
  rowBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in `t₂`: agreement with `x` on the first `n` rows. -/
theorem nhds_t₂_basis (x : Mat) :
    (@nhds Mat t₂ x).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ {f : Mat | ∀ i < n, f.val i = x.val i}) := by
  refine (rowBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨n, rfl⟩
    refine ⟨n, trivial, fun f hf ↦ ⟨f - x, fun i hi ↦ ?_, by simp⟩⟩
    simp [hf i hi]
  · intro n _
    refine ⟨rowNbhd n, ⟨n, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i hi
    simp [hg i hi]

/-- `t₂` is Hausdorff. -/
theorem t2Space_t₂ : @T2Space Mat t₂ := by
  let := t₂
  rw [rowBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  exact Subtype.ext (funext fun i ↦ hf _ ⟨i + 1, rfl⟩ i (Nat.lt_succ_self i))

/-- `t₂` is first countable. -/
theorem firstCountableTopology_t₂ : @FirstCountableTopology Mat t₂ :=
  @FirstCountableTopology.mk Mat t₂ fun x ↦ (nhds_t₂_basis x).isCountablyGenerated

/-- `t₂` is sequential. -/
theorem sequentialSpace_t₂ : @SequentialSpace Mat t₂ := by
  let := t₂
  have := firstCountableTopology_t₂
  infer_instance

/-! ### The box topology is sequential -/

/-- The matrices equal to `x` from row `n` on and agreeing with `x` in each row `i < n` below
column `m i`. -/
def boxCyl (x : Mat) (n : ℕ) (m : ℕ → ℕ) : Set Mat :=
  {f | (∀ i, n ≤ i → f.val i = x.val i) ∧ ∀ i < n, ∀ j < m i, f.val i j = x.val i j}

/-- The recursion step: if `F` misses `boxCyl x n m`, some bound `k` in row `n` makes `F` miss
`boxCyl x (n + 1) (update m n k)`. -/
theorem exists_step {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat} {n : ℕ}
    {m : ℕ → ℕ} (h : ∀ f ∈ F, f ∉ boxCyl x n m) :
    ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := by
  by_contra hcon
  push Not at hcon
  choose f hfF hfC using hcon
  let _ : TopologicalSpace (ZMod 2) := ⊥
  have : DiscreteTopology (ZMod 2) := ⟨rfl⟩
  obtain ⟨g, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq fun k ↦ (f k).val
  have hpt : ∀ i j, ∀ᶠ l in atTop, (f (φ l)).val i j = g i j := fun i j ↦ by
    have := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hlim i) j
    rwa [nhds_discrete, tendsto_pure] at this
  have hlimeq : ∀ i j, (∀ᶠ l in atTop, (f (φ l)).val i j = x.val i j) → g i j = x.val i j :=
    fun i j hev ↦ by
      obtain ⟨l, h1, h2⟩ := ((hpt i j).and hev).exists
      rw [← h1, h2]
  have hupper : ∀ k i, n < i → (f k).val i = x.val i := fun k i hi ↦ (hfC k).1 i hi
  have hlower : ∀ k i, i < n → ∀ j < m i, (f k).val i j = x.val i j := fun k i hi j hj ↦
    (hfC k).2 i (Nat.lt_succ_of_lt hi) j (by rwa [update_of_ne hi.ne])
  have hrow : ∀ k j, j < k → (f k).val n j = x.val n j := fun k j hj ↦
    (hfC k).2 n (Nat.lt_succ_self n) j (by rwa [update_self])
  have hgx : ∀ i, n ≤ i → g i = x.val i := by
    intro i hi
    funext j
    apply hlimeq
    rcases hi.lt_or_eq with hi | rfl
    · exact Eventually.of_forall fun l ↦ by rw [hupper _ i hi]
    · filter_upwards [hφ.tendsto_atTop.eventually_gt_atTop j] with l hl
      exact hrow _ j hl
  have hgA : g ∈ rowFinite := by
    obtain ⟨a, ha⟩ := x.property
    exact ⟨max a n, fun i hi ↦ by
      rw [hgx i (le_of_max_le_right hi), ha i (le_of_max_le_left hi)]⟩
  set G : Mat := ⟨g, hgA⟩
  have hGC : G ∈ boxCyl x n m :=
    ⟨hgx, fun i hi j hj ↦ hlimeq i j (Eventually.of_forall fun l ↦ hlower _ i hi j hj)⟩
  have hconv : Tendsto (f ∘ φ) atTop (@nhds Mat t₁ G) := by
    refine (nhds_t₁_basis G).tendsto_right_iff.2 fun m' _ ↦ ?_
    have hfin : ∀ᶠ l in atTop, ∀ i ∈ Finset.range (n + 1), ∀ j ∈ Finset.range (m' i),
        (f (φ l)).val i j = g i j := by
      simp only [eventually_all_finset]
      exact fun i _ j _ ↦ hpt i j
    filter_upwards [hfin] with l hl i j hj
    rcases le_or_gt i n with hi | hi
    · exact hl i (Finset.mem_range.2 (Nat.lt_succ_of_le hi)) j (Finset.mem_range.2 hj)
    · change (f (φ l)).val i j = g i j
      rw [hupper _ i hi, hgx i hi.le]
  exact h G (hF (fun l ↦ hfF (φ l)) hconv) hGC

/-- Iterating a choice of bounds: the `n`-th stage fixes the bounds of rows `< n`. -/
def iterBounds (K : ℕ → (ℕ → ℕ) → ℕ) : ℕ → ℕ → ℕ
  | 0 => fun _ ↦ 0
  | n + 1 => update (iterBounds K n) n (K n (iterBounds K n))

/-- Later stages of `iterBounds` do not change the bound of an earlier row. -/
theorem iterBounds_stable (K : ℕ → (ℕ → ℕ) → ℕ) {i n : ℕ} (h : i < n) :
    iterBounds K n i = iterBounds K (i + 1) i := by
  induction n with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    rcases (Nat.lt_succ_iff.1 h).lt_or_eq with h' | rfl
    · rw [iterBounds, update_of_ne h'.ne, ih h']
    · rfl

/-- In the box topology, a point outside a sequentially closed set has a basic neighbourhood
missing it. -/
theorem exists_nhds_disjoint {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat}
    (hx : x ∉ F) : ∃ m : ℕ → ℕ, ∀ f ∈ F, ¬ ∀ i, ∀ j < m i, f.val i j = x.val i j := by
  have key : ∀ (n : ℕ) (m : ℕ → ℕ), (∀ f ∈ F, f ∉ boxCyl x n m) →
      ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := fun _ _ h ↦ exists_step hF h
  choose! K hK using key
  have hinv : ∀ n, ∀ f ∈ F, f ∉ boxCyl x n (iterBounds K n) := by
    intro n
    induction n with
    | zero =>
      intro f hf hfC
      have : f = x := Subtype.ext (funext fun i ↦ hfC.1 i (Nat.zero_le i))
      exact hx (this ▸ hf)
    | succ n ih => exact hK n _ ih
  refine ⟨fun i ↦ iterBounds K (i + 1) i, fun f hf hagr ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_rows_eq f x
  refine hinv N f hf ⟨hN, fun i hi j hj ↦ hagr i j ?_⟩
  rwa [iterBounds_stable K hi] at hj

/-- The box topology is sequential. -/
theorem sequentialSpace_t₁ : @SequentialSpace Mat t₁ := by
  let := t₁
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨m, hm⟩ := exists_nhds_disjoint hF hx
  exact (nhds_t₁_basis x).mem_iff.2 ⟨m, trivial, fun f hf hfF ↦ hm f hfF hf⟩

/-! ### The join is not sequential -/

/-- A sequence converging to `x` in both topologies is eventually equal to `x`. -/
theorem eventually_eq_of_tendsto {s : ℕ → Mat} {x : Mat}
    (h₁ : Tendsto s atTop (@nhds Mat t₁ x)) (h₂ : Tendsto s atTop (@nhds Mat t₂ x)) :
    ∀ᶠ k in atTop, s k = x := by
  have hC : ∃ n, ∀ᶠ k in atTop, ∀ i, n ≤ i → (s k).val i = x.val i := by
    by_contra hne
    push Not at hne
    have hex : ∀ K, ∃ k, K ≤ k ∧ ∃ i, K ≤ i ∧ ∃ j, (s k).val i j ≠ x.val i j := by
      intro K
      obtain ⟨k, hk, i, hi, hne'⟩ := frequently_atTop.1 (hne K) K
      obtain ⟨j, hj⟩ := Function.ne_iff.1 hne'
      exact ⟨k, hk, i, hi, j, hj⟩
    choose kk hkk ρ hρ c hc using hex
    let m : ℕ → ℕ := fun r ↦ (Finset.range (r + 1)).sup fun K ↦ if ρ K = r then c K + 1 else 0
    obtain ⟨K₀, hK₀⟩ := eventually_atTop.1 ((nhds_t₁_basis x).tendsto_right_iff.1 h₁ m trivial)
    refine hc K₀ (hK₀ (kk K₀) (hkk K₀) (ρ K₀) (c K₀) ?_)
    have hle : (if ρ K₀ = ρ K₀ then c K₀ + 1 else 0) ≤ m (ρ K₀) :=
      Finset.le_sup (f := fun K ↦ if ρ K = ρ K₀ then c K + 1 else 0)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hρ K₀)))
    exact lt_of_lt_of_le (by simp) hle
  obtain ⟨n, hn⟩ := hC
  filter_upwards [hn, (nhds_t₂_basis x).tendsto_right_iff.1 h₂ n trivial] with k hk hk'
  refine Subtype.ext (funext fun i ↦ ?_)
  rcases lt_or_ge i n with hi | hi
  · exact hk' i hi
  · exact hk i hi

/-- `{0}` is not open in the join `t₁ ⊓ t₂`. -/
theorem not_isOpen_singleton_zero : ¬ @IsOpen Mat (t₁ ⊓ t₂) {0} := by
  intro hopen
  have hmem := @IsOpen.mem_nhds Mat (t₁ ⊓ t₂) _ _ hopen rfl
  rw [nhds_inf, ((nhds_t₁_basis 0).inf (nhds_t₂_basis 0)).mem_iff] at hmem
  obtain ⟨⟨m, n⟩, -, hsub⟩ := hmem
  have hδ : (fun i j ↦ if i = n ∧ j = m n then (1 : ZMod 2) else 0) ∈ rowFinite :=
    ⟨n + 1, fun i hi ↦ funext fun j ↦ ite_eq_right fun h ↦ by omega⟩
  have h0 := @hsub ⟨_, hδ⟩ ⟨fun i j hj ↦ ?_, fun i hi ↦ ?_⟩
  · have := congrArg (fun f : Mat ↦ f.val n (m n)) h0
    simp at this
  · change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    refine ite_eq_right fun h ↦ ?_
    rw [h.1, h.2] at hj
    exact lt_irrefl _ hj
  · funext j
    change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    exact ite_eq_right fun h ↦ by omega

/-- The join `t₁ ⊓ t₂` of the two sequential group topologies is not sequential. -/
theorem not_sequentialSpace_inf : ¬ @SequentialSpace Mat (t₁ ⊓ t₂) := by
  intro hseq
  refine not_isOpen_singleton_zero ?_
  rw [← @isClosed_compl_iff]
  refine @SequentialSpace.isClosed_of_seq Mat (t₁ ⊓ t₂) hseq _ ?_
  intro s p hs hlim
  rw [nhds_inf, tendsto_inf] at hlim
  obtain ⟨k, hk⟩ := (eventually_eq_of_tendsto hlim.1 hlim.2).exists
  exact hk ▸ hs k

end TopologyByExample.OpenProblems.Solutions.TbeOp1912
