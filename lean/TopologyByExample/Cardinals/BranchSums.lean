/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeRank
public import TopologyByExample.Cardinals.SparseTwin001

/-!
# `TopologyByExample.Cardinals.BranchSums`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.BranchCubeDensity
section _Consolidated_001

/-!
# Density of the cube of labelled branches

Every finite set of branches separates at a proper level, so the proper
levels already meet every nonempty open cylinder. Conversely, a dense set
must hit every label, and each point has finite support in the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.BranchCube

variable {K I : Type} [LinearOrder I]

private theorem exists_injOn_proj [NoMaxOrder I] [Nonempty I] (F : Finset (Branch K I)) :
    ∃ i : I, InjOn (proj (K := K) (i : WithTop I)) F := by
  classical
  have sep (x y : Branch K I) :
      ∃ i : I, proj (i : WithTop I) x = proj (i : WithTop I) y → x = y := by
    by_contra! h
    obtain ⟨i⟩ := ‹Nonempty I›
    have hfst := congrArg Prod.fst (h i).1
    refine (h i).2 (Prod.ext hfst (funext fun j ↦ ?_))
    obtain ⟨k, hj⟩ := exists_gt j
    exact congrFun (congrArg Prod.snd (h k).1) ⟨j, WithTop.coe_lt_coe.mpr hj⟩
  choose f hf using fun p : F × F ↦ sep p.1 p.2
  obtain ⟨i, hi⟩ := (finite_range f).bddAbove
  refine ⟨i, fun x hx y hy h ↦ ?_⟩
  let p : F × F := (⟨x, hx⟩, ⟨y, hy⟩)
  exact hf p (proj_eq_of_le (WithTop.coe_le_coe.mpr (hi (mem_range_self p))) h)

/-- Every finite pattern in the full cube is realized at some proper level. -/
theorem dense_proper_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I] :
    Dense (⋃ i : I, level K (i : WithTop I)) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨i, hi⟩ := exists_injOn_proj F
  let p := proj (K := K) (i : WithTop I)
  let s := {y ∈ (F : Set (Branch K I)) | x y = true}
  let g := fun z ↦ decide (z ∈ p '' s)
  have hfin : s.Finite := F.finite_toSet.subset fun _ h ↦ h.1
  have hg : g ∈ finSupp (Node K (i : WithTop I)) := by
    simpa only [finSupp, g, mem_ofPred_eq, decide_eq_true_eq, ofPred_mem_eq] using hfin.image p
  refine ⟨g ∘ p, hsub fun y hy ↦ ?_, mem_iUnion.mpr ⟨i, g, hg, rfl⟩⟩
  have he : g (p y) = x y := by
    rw [Bool.eq_iff_iff, show g (p y) = decide (p y ∈ p '' s) from rfl, decide_eq_true_eq]
    refine ⟨?_, fun h ↦ ⟨y, ⟨hy, h⟩, rfl⟩⟩
    rintro ⟨z, ⟨hz, hzx⟩, heq⟩
    exact hi hz hy heq ▸ hzx
  rw [Function.comp_apply, he]
  exact (hV y hy).2

/-- The cardinality of the label set bounds the density from below. -/
theorem mk_le_density (K I : Type) [LinearOrder I] : #K ≤ density (carrier K I) := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_dense_mk_le_density (carrier K I)
  let b : K → Branch K I := fun k ↦ (k, fun _ ↦ false)
  let labels : D → Set K := fun d ↦ {k | d.val.val (b k) = true}
  have hfin (d : D) : (labels d).Finite := by
    rcases d with ⟨⟨f, hf⟩, hd⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp hf
    obtain ⟨g, hg, rfl⟩ := ha
    have hinj : Function.Injective (proj a ∘ b) := fun _ _ h ↦ congrArg Prod.fst h
    exact (show {y | g y = true}.Finite from hg).preimage hinj.injOn
  have hcov : ⋃ d : D, labels d = univ := by
    refine iUnion_eq_univ_iff.mpr fun k ↦ ?_
    let U : Set (carrier K I) := {f | f.val (b k) = true}
    have hc : Continuous (fun f : carrier K I ↦ f.val (b k)) :=
      (continuous_apply (b k)).comp continuous_subtypeVal
    have ho : IsOpen U := (isOpen_discrete ({true} : Set Bool)).preimage hc
    let z : Branch K I → Bool := fun y ↦ decide (y = b k)
    have hz : z ∈ finSupp (Branch K I) := by
      simpa only [finSupp, z, mem_ofPred_eq, decide_eq_true_eq, ofPred_eq_eq_singleton]
        using finite_singleton (b k)
    have hn : U.Nonempty := ⟨⟨z, finSupp_subset hz⟩, by simp [U, z]⟩
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty U ho hn
    exact ⟨⟨y, hyD⟩, hy⟩
  have hle (d : D) : #(labels d) ≤ density (carrier K I) :=
    (le_aleph0_iff_set_countable.mpr (hfin d).countable).trans (aleph0_le_density _)
  calc
    #K = #(⋃ d : D, labels d) := by rw [hcov, mk_univ]
    _ ≤ #D * ⨆ d, #(labels d) := mk_iUnion_le _
    _ ≤ density (carrier K I) * density (carrier K I) := mul_le_mul' hD (ciSup_le' hle)
    _ = _ := Cardinal.mul_eq_self (aleph0_le_density _)

/-- A uniform bound on the sizes of the proper levels gives a density bound. -/
private theorem density_le_of_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(level K (i : WithTop I)) ≤ #K) :
    density (carrier K I) ≤ #K := by
  let T := ⋃ i : I, level K (i : WithTop I)
  have hT : T ⊆ carrier K I := iUnion_subset fun i ↦ subset_iUnion (level K) (i : WithTop I)
  rw [density_le_iff hk]
  refine ⟨Subtype.val ⁻¹' T, ?_, (mk_preimage_of_injective _ _ Subtype.val_injective).trans ?_⟩
  · rw [Subtype.dense_iff, image_preimage_eq_of_subset, (dense_proper_levels K I).closure_eq]
    · exact subset_univ _
    · rwa [Subtype.range_coe]
  · calc
      #T ≤ #I * ⨆ i : I, #(level K (i : WithTop I)) := mk_iUnion_le _
      _ ≤ #K * #K := mul_le_mul' hi (ciSup_le' hs)
      _ = #K := Cardinal.mul_eq_self hk

/-- With at most as many proper levels and nodes per proper level as labels,
the density equals the cardinality of the infinite label set. -/
theorem density_eq (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(Node K (i : WithTop I)) ≤ #K) :
    density (carrier K I) = #K :=
  le_antisymm (density_le_of_levels K I hk hi fun i ↦
    (mk_level_le K (i : WithTop I) hk).trans (hs i)) (mk_le_density K I)

end TopologyByExample.Cardinals.BranchCube

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.BranchCubeWitness
section _Consolidated_002

/-!
# A ccc Lindelöf space with density the continuum and character above its cardinality

The labels control density, the branches supply a large discrete subspace,
and the independent-tail construction raises the character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- At every infinite density κ one can have cardinality strictly larger than κ
and character strictly larger still, while preserving ccc and Lindelöfness. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, 2 ^ ((2 : Cardinal.{0}) ^ height κ), ℵ₀,
        2 ^ ((2 : Cardinal.{0}) ^ height κ), 2 ^ height κ] := by
  let I := (height κ).ord.ToType
  have hI : #I = height κ := by rw [mk_toType, card_ord]
  have : NoMaxOrder I := Cardinal.noMaxOrder (aleph0_le_height hκ)
  have : Infinite I := aleph0_le_mk_iff.mp (hI.symm ▸ aleph0_le_height hκ)
  have hk : ℵ₀ ≤ #κ.out := by rwa [mk_out]
  have hi : #I ≤ #κ.out := by rw [hI, mk_out]; exact height_le κ
  have hbig : #κ.out < 2 ^ #I := by rw [mk_out, hI]; exact lt_power_height κ
  let w := discreteWitness κ.out I hk hi hbig
  have hL : lindelofDegree (carrier κ.out I) = ℵ₀ :=
    lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp (lindelof κ.out I))
  refine ⟨IndepTailApex (carrier κ.out I) w, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [classicSixVec_indepTailApex, cellularity_eq, density_eq κ.out I hk hi (mk_node_le hκ),
    hL, card_eq κ.out I hk hi hbig, mk_out, hI]

/-- The rank of the branch construction at density continuum. -/
def apexRank : Rank8 := ⟨0, 1, 0, 1, 3, 0, 3, 2⟩

/-- The branch construction is outside the previous finite-sum list. -/
theorem apexRank_not_mem : apexRank ∉ zfcWitnessRanks := by
  decide +kernel

/-- An unconditional witness of the rank previously called Bucket C. -/
theorem apexRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = apexRank := by
  obtain ⟨X, t, h, h₂, hv⟩ := exists_vec aleph0_le_continuum
  exact ⟨X, t, h, h₂, rank_of_vec (lt_power_height 𝔠) hv⟩

/-- All unconditional ranks from the original lists and the branch construction. -/
def unconditionalRanks : List Rank8 := apexRank :: zfcWitnessRanks

theorem unconditionalRanks_nodup : unconditionalRanks.Nodup :=
  List.nodup_cons.mpr ⟨apexRank_not_mem, zfcWitnessRanks_nodup⟩

theorem unconditionalRanks_length : unconditionalRanks.length = 278 := by
  rw [unconditionalRanks, List.length_cons, zfcWitnessRanks_length]

theorem unconditionalRanks_realised {r : Rank8} (hr : r ∈ unconditionalRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_cons.mp hr with rfl | h
  · exact apexRank_realised
  · exact zfcWitnessRanks_realised h

/-- At least 278 distinct profiles occur in ZFC. -/
theorem realisedRows_ncard_ge : 278 ≤ realisedRows.ncard := by
  rw [← unconditionalRanks_length]
  exact length_le_realisedRows_ncard unconditionalRanks unconditionalRanks_nodup
    (fun _ hr ↦ unconditionalRanks_realised hr)

assert_standard_axioms exists_vec
assert_standard_axioms apexRank_realised
assert_standard_axioms realisedRows_ncard_ge

end TopologyByExample.Cardinals.BranchCube

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.BranchSums
section _Consolidated_003

/-!
# Adjusting cellularity and Lindelöf degree for branch cubes with an apex

At any infinite density ρ the branch construction gives cardinality μ above
ρ, weight and character 2^μ, and countable cellularity and Lindelöf degree.
Disjoint sums with Fort and Katětov spaces allow the cellularity to range
up to ρ and the Lindelöf degree to range up to μ independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace BranchCube

/-- Independently prescribe cellularity up to the density and Lindelöf degree
up to the cardinality in the branch construction. -/
theorem exists_sum_vec {ρ κ ν : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkd : κ ≤ ρ)
    (hn : ℵ₀ ≤ ν) (hnm : ν ≤ 2 ^ height ρ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, ρ, 2 ^ ((2 : Cardinal.{0}) ^ height ρ), ν,
        2 ^ ((2 : Cardinal.{0}) ^ height ρ), 2 ^ height ρ] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (hk.trans hkd)
  have : Infinite (FortCard κ) := FortCard.infinite hk
  have hf : classicSixVec (FortCard κ) = ![κ, κ, κ, ℵ₀, κ, κ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hk, FortCard.density_eq hk,
      FortCard.weight_eq hk, FortCard.lindelofDegree_eq, FortCard.character_eq hk,
      FortCard.card_eq hk]
  have hmin := le_min hn (hk.trans hkd)
  have hpow : ν ≤ 2 ^ min ν ρ := by
    rcases le_total ν ρ with h | h
    · rw [min_eq_left h]
      exact (cantor ν).le
    · rw [min_eq_right h]
      exact hnm.trans (power_le_power_left two_ne_zero (height_le ρ))
  have : Infinite (KatetovDenseSub (min ν ρ) ν) :=
    KatetovDenseSub.infinite hmin (min_le_left _ _) hpow
  have hu := classicSixVec_katetovDenseSub hmin (min_le_left _ _) hpow
  have hm := (lt_power_height ρ).le
  have hw := (cantor ((2 : Cardinal.{0}) ^ height ρ)).le
  refine ⟨(X ⊕ FortCard κ) ⊕ KatetovDenseSub (min ν ρ) ν, inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, hu]
  fin_cases i <;>
    simp [hk, hkd, hn, hnm, hkd.trans hm, (hkd.trans hm).trans hw,
      hnm.trans hw, (min_le_right ν ρ).trans (hm.trans hw)]

private noncomputable def extend (f : ℕ → Cardinal.{0}) (k : ℕ) (μ : Cardinal.{0}) :
    ℕ → Cardinal.{0}
  | 0 => f 0
  | n + 1 => if n < k then f (n + 1) else if n = k then μ else 2 ^ extend f k μ n

private theorem extend_le {f : ℕ → Cardinal.{0}} {k i : ℕ} {μ : Cardinal.{0}} (hi : i ≤ k) :
    extend f k μ i = f i := by
  cases i with
  | zero => rfl
  | succ i => rw [extend, ite_eq_left (by omega)]

private theorem extend_mono {f : ℕ → Cardinal.{0}} {k : ℕ} {μ : Cardinal.{0}}
    (hf : StrictMono f) (hm : f k < μ) : StrictMono (extend f k μ) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rcases lt_trichotomy n k with h | rfl | h
  · rw [extend_le h.le, extend_le (show n + 1 ≤ k from h)]
    exact hf (Nat.lt_succ_self _)
  · rw [extend_le le_rfl, extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
    exact hm
  · rw [extend, ite_eq_right h.not_gt, ite_eq_right h.ne']
    exact cantor _

/-- Extend the chain ending at the density by the size of the branch
construction and then its character. -/
theorem sum_realised {f : ℕ → Cardinal.{0}} {p : ℕ} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (hp : f p = 𝔠) {k i j : ℕ} (hk : p ≤ k) (hi : i ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) =
        denseRankNat8 ![0, p, i, k, k + 2, j, k + 2, k + 1] := by
  let μ : Cardinal.{0} := 2 ^ height (f k)
  have hm : f k < μ := lt_power_height (f k)
  have h₁ : extend f k μ (k + 1) = μ := by
    rw [extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
  have h₂ : extend f k μ (k + 2) = 2 ^ μ := by
    rw [extend, ite_eq_right (by omega), ite_eq_right (by omega), h₁]
  obtain ⟨X, t, hX, ht, hv⟩ := exists_sum_vec
    (h₀.ge.trans (hf.monotone (Nat.zero_le i))) (hf.monotone hi)
    (h₀.ge.trans (hf.monotone (Nat.zero_le j))) ((hf.monotone hj).trans hm.le)
  refine ⟨X, t, hX, ht, ?_⟩
  rw [← denseRank8_comp_strictMono (extend_mono hf hm)]
  congr 1
  funext a
  fin_cases a
  · exact h₀.symm
  · exact hp.symm.trans (extend_le hk).symm
  · exact (congrFun hv 0).trans (extend_le hi).symm
  · exact (congrFun hv 1).trans (extend_le le_rfl).symm
  · exact (congrFun hv 2).trans h₂.symm
  · exact (congrFun hv 3).trans (extend_le hj).symm
  · exact (congrFun hv 4).trans h₂.symm
  · exact (congrFun hv 5).trans h₁.symm

end BranchCube

/-- Cellularity and density both equal to the continuum, with countable Lindelöf degree. -/
def branchFortRank : Rank8 := ⟨0, 1, 1, 1, 3, 0, 3, 2⟩

/-- The Fort sum is unconditional. -/
theorem branchFortRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = branchFortRank := by
  exact BranchCube.sum_realised bethChain_strictMono bethChain_zero bethChain_one
    (k := 1) (i := 1) (j := 0) le_rfl le_rfl (Nat.zero_le _)

/-- Triples of density, cellularity and Lindelöf degree indices in the conditional chain. -/
def branchCodes : List (ℕ × ℕ × ℕ) := [
  (7, 0, 1), (9, 0, 1), (7, 1, 0), (7, 1, 1),
  (9, 1, 0), (9, 1, 1), (9, 1, 7), (9, 1, 8),
  (7, 7, 1), (9, 7, 1), (9, 9, 1), (9, 8, 1),
  (7, 1, 2), (9, 1, 2), (7, 2, 1), (9, 2, 1)
]

/-- Six profiles at density continuum and ten at density ℶ₃. -/
def branchGaps : List Rank8 := branchCodes.map fun ⟨k, i, j⟩ ↦
  denseRankNat8 ![0, 7, i, k, k + 2, j, k + 2, k + 1]

theorem branchGaps_length : branchGaps.length = 16 := by decide

theorem branchGaps_sorted : isStrictlySorted (branchGaps.map Rank8.key) = true := by
  decide +kernel

theorem branchGaps_nodup : branchGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key branchGaps branchGaps_sorted

theorem branchGaps_not_ch {r : Rank8} (hr : r ∈ branchGaps) : r.isChRule = false := by
  have h : branchGaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
  simpa using List.all_eq_true.mp h r hr

/-- Each of the sixteen profiles occurs when the continuum is sufficiently large. -/
theorem branchGaps_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ branchGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have good : ∀ c ∈ branchCodes, 7 ≤ c.1 ∧ c.2.1 ≤ c.1 ∧ c.2.2 ≤ c.1 := by decide
  obtain ⟨⟨k, i, j⟩, hc, rfl⟩ := List.mem_map.mp hr
  obtain ⟨hk, hi, hj⟩ := good _ hc
  exact BranchCube.sum_realised (condChain_strictMono h) condChain_zero condChain_seven hk hi hj

/-- The two consistent hypotheses give opposite answers for each listed profile. -/
theorem strict_independence_branchGaps {r : Rank8} (hr : r ∈ branchGaps) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ branchGaps_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (branchGaps_not_ch hr) X⟩

assert_standard_axioms BranchCube.exists_sum_vec
assert_standard_axioms branchFortRank_realised
assert_standard_axioms strict_independence_branchGaps

end TopologyByExample.Cardinals

end
end _Consolidated_003
