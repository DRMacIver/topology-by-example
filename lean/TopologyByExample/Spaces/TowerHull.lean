/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.AsymptoticHelly
public import TopologyByExample.Theorems.SeamedSheets
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Topology.Algebra.InfiniteSum.Order

/-!
# The convex hull of the Franklin–Rajagopalan space

The clopen sets `{n}`, for `n` a natural number, and `downSet i`, for `i` an index, embed the
Franklin–Rajagopalan space in a power of `{0, 1}`. We take the closed convex hull `towerHull` of the
image in the power of the real line. It is a separable compact convex set, and it is sequentially
compact: after subtracting the mass that a sequence leaves on the natural numbers, its values at
`downSet i` increase with `i` in the limit, and the selection theorem of
`TopologyByExample.Theorems.AsymptoticHelly` applies.

The images of the indices are extreme points of the hull, they form a sequentially compact set, and
their closure has one more point, the origin. Removing them from the neighbourhoods of the origin
gives a separable, sequentially compact, path-connected and locally path-connected space that is not
regular; two copies glued along the indices give one that is not Urysohn.

## Main definitions

* `TopologyByExample.TowerHull.towerHull`: the convex set.
* `TopologyByExample.RefinedTowerHull`: the hull with the indices removed from the neighbourhoods
  of the origin.
* `TopologyByExample.DoubledTowerHull`: two copies of that space, glued along the indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a real topological vector space the closed convex hull of a countable set is separable. -/
theorem separableSpace_closure_convexHull {E : Type*} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] {s : Set E}
    (hs : s.Countable) : SeparableSpace (closure (convexHull ℝ s)) := by
  have : Countable s := hs.to_subtype
  -- The combinations of `n` points of `s` with weights in a countable dense set of weights.
  let f : ∀ n : ℕ, (Fin n → s) → (Fin n → ℝ) → E := fun n z w ↦ ∑ i, w i • (z i : E)
  have hf : ∀ n z, Continuous (f n z) := fun n z ↦ by unfold f; fun_prop
  let S : ∀ n : ℕ, Set (Fin n → ℝ) := fun n ↦ {w | (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1}
  choose W hWc hWs hW using fun n : ℕ ↦ exists_countable_dense_subset (S n)
  let D : Set E := ⋃ n, ⋃ z : Fin n → s, f n z '' W n
  have hDc : D.Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun z ↦ (hWc n).image _
  have hDs : D ⊆ convexHull ℝ s := by
    refine iUnion_subset fun n ↦ iUnion_subset fun z ↦ ?_
    rintro _ ⟨w, hw, rfl⟩
    exact mem_convexHull_of_exists_fintype w (fun i ↦ (z i : E)) (hWs n hw).1 (hWs n hw).2
      (fun i ↦ (z i).property) rfl
  have hsD : convexHull ℝ s ⊆ closure D := by
    intro x hx
    obtain ⟨ι, _, w, z, hw0, hw1, hz, rfl⟩ := mem_convexHull_iff_exists_fintype.1 hx
    let e := Fintype.equivFin ι
    have hx : ∑ i, w i • z i
        = f _ (fun k ↦ ⟨z (e.symm k), hz _⟩) fun k ↦ w (e.symm k) :=
      (e.symm.sum_comp fun i ↦ w i • z i).symm
    have hmem : (fun k ↦ w (e.symm k)) ∈ S (Fintype.card ι) :=
      ⟨fun k ↦ hw0 _, (e.symm.sum_comp w).trans hw1⟩
    rw [hx]
    refine closure_mono ?_ (image_closure_subset_closure_image (hf _ _)
      (mem_image_of_mem _ (hW _ hmem)))
    exact subset_iUnion_of_subset _ (subset_iUnion_of_subset _ subset_rfl)
  refine ⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun x ↦ ?_⟩
  rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 (hDs.trans subset_closure)]
  exact closure_minimal hsD isClosed_closure x.property

namespace TowerHull

open FranklinRajagopalan

/-- The clopen set that defines the coordinate `c`. -/
def clopenAt : FranklinRajagopalan → Set FranklinRajagopalan :=
  FranklinRajagopalan.rec (fun n ↦ {nat n}) fun i ↦ downSet i

open Classical in
/-- The code of a point: the characteristic function of the coordinate sets that contain it. -/
def code (x : FranklinRajagopalan) : FranklinRajagopalan → ℝ :=
  fun c ↦ if x ∈ clopenAt c then 1 else 0

theorem code_nat (x : FranklinRajagopalan) (n : ℕ) [Decidable (x = nat n)] :
    code x (nat n) = if x = nat n then 1 else 0 := by
  unfold code
  congr

theorem code_index (x : FranklinRajagopalan) (i : Index) [Decidable (x ∈ downSet i)] :
    code x (index i) = if x ∈ downSet i then 1 else 0 := by
  unfold code
  congr

theorem isClopen_clopenAt (c : FranklinRajagopalan) : IsClopen (clopenAt c) := by
  cases c with
  | nat n => exact ⟨isClosed_singleton, isOpen_singleton_nat n⟩
  | index i => exact ⟨(isCompact_downSet i).isClosed, isOpen_downSet i⟩

theorem continuous_code : Continuous code := by
  classical
  refine continuous_pi fun c ↦ ?_
  exact continuous_const.if (fun x hx ↦ by simp [(isClopen_clopenAt c).frontier_eq] at hx)
    continuous_const

/-- The linear inequalities satisfied by the codes: the values lie in the unit interval, the values
at natural numbers have sum at most one, and up to finitely many natural numbers the values at the
indices are increasing. -/
def bigHull : Set (FranklinRajagopalan → ℝ) :=
  {f | (∀ c, 0 ≤ f c) ∧ (∀ c, f c ≤ 1) ∧ (∀ G : Finset ℕ, ∑ n ∈ G, f (nat n) ≤ 1) ∧
    ∀ i j : Index, i ≤ j → ∀ F G : Finset ℕ, cotower i \ cotower j ⊆ F →
      (G : Set ℕ) ⊆ cotower j \ cotower i →
      f (index i) + ∑ n ∈ G, f (nat n) ≤ f (index j) + ∑ n ∈ F, f (nat n)}

theorem isClosed_bigHull : IsClosed bigHull := by
  simp only [bigHull, ofPred_and, ofPred_forall]
  refine ((isClosed_iInter fun c ↦ isClosed_le (by fun_prop) (by fun_prop)).inter
    ((isClosed_iInter fun c ↦ isClosed_le (by fun_prop) (by fun_prop)).inter
    ((isClosed_iInter fun G ↦ isClosed_le (by fun_prop) (by fun_prop)).inter ?_)))
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun F ↦ isClosed_iInter fun G ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_le (by fun_prop) (by fun_prop)

theorem convex_bigHull : Convex ℝ bigHull := by
  rintro f ⟨hf0, hf1, hfs, hf⟩ g ⟨hg0, hg1, hgs, hg⟩ a b ha hb hab
  have hsum : ∀ G : Finset ℕ, ∑ n ∈ G, (a • f + b • g) (nat n)
      = a * ∑ n ∈ G, f (nat n) + b * ∑ n ∈ G, g (nat n) := fun G ↦ by
    simp [Finset.sum_add_distrib, Finset.mul_sum]
  have hval : ∀ c, (a • f + b • g) c = a * f c + b * g c := fun c ↦ by simp
  refine ⟨fun c ↦ ?_, fun c ↦ ?_, fun G ↦ ?_, fun i j hij F G hF hG ↦ ?_⟩
  · rw [hval]
    exact add_nonneg (mul_nonneg ha (hf0 c)) (mul_nonneg hb (hg0 c))
  · rw [hval]
    linarith [mul_le_mul_of_nonneg_left (hf1 c) ha, mul_le_mul_of_nonneg_left (hg1 c) hb]
  · rw [hsum]
    linarith [mul_le_mul_of_nonneg_left (hfs G) ha, mul_le_mul_of_nonneg_left (hgs G) hb]
  · rw [hsum, hsum, hval, hval]
    linarith [mul_le_mul_of_nonneg_left (hf i j hij F G hF hG) ha,
      mul_le_mul_of_nonneg_left (hg i j hij F G hF hG) hb]

theorem code_mem_bigHull (x : FranklinRajagopalan) : code x ∈ bigHull := by
  classical
  refine ⟨fun c ↦ ?_, fun c ↦ ?_, fun G ↦ ?_, fun i j hij F G hF hG ↦ ?_⟩
  · unfold code
    split_ifs <;> norm_num
  · unfold code
    split_ifs <;> norm_num
  · cases x with
    | nat m =>
      simp only [code_nat, nat_inj, Finset.sum_ite_eq]
      split_ifs <;> norm_num
    | index m => simp [code_nat]
  · cases x with
    | nat m =>
      simp only [code_nat, code_index, nat_inj, Finset.sum_ite_eq, nat_mem_downSet]
      by_cases h1 : m ∈ cotower i <;> by_cases h2 : m ∈ cotower j
      · have h3 : m ∉ G := fun h ↦ (hG h).2 h1
        simp only [h1, h2, h3, ite_true, ite_false]
        split_ifs <;> norm_num
      · have h3 : m ∉ G := fun h ↦ (hG h).2 h1
        have h4 : m ∈ F := hF ⟨h1, h2⟩
        simp [h1, h2, h3, h4]
      · simp only [h1, h2, ite_true, ite_false]
        split_ifs <;> norm_num
      · have h3 : m ∉ G := fun h ↦ h2 (hG h).1
        simp only [h1, h2, h3, ite_false]
        split_ifs <;> norm_num
    | index m =>
      simp only [code_nat, code_index, index_mem_downSet, index_ne_nat, ite_false,
        Finset.sum_const_zero, add_zero]
      by_cases h1 : m ≤ i
      · simp [h1, h1.trans hij]
      · simp only [h1, ite_false]
        split_ifs <;> norm_num

/-- The closed convex hull of the codes of the points of the Franklin–Rajagopalan space. -/
def towerHull : Set (FranklinRajagopalan → ℝ) :=
  closure (convexHull ℝ (range code))

theorem code_mem (x : FranklinRajagopalan) : code x ∈ towerHull :=
  subset_closure (subset_convexHull ℝ _ (mem_range_self x))

theorem convex_towerHull : Convex ℝ towerHull := (convex_convexHull ℝ _).closure

theorem towerHull_subset : towerHull ⊆ bigHull :=
  closure_minimal (convexHull_min (range_subset_iff.2 code_mem_bigHull) convex_bigHull)
    isClosed_bigHull

theorem isCompact_towerHull : IsCompact towerHull := by
  refine (isCompact_univ_pi fun _ ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
    isClosed_closure fun f hf c _ ↦ ?_
  exact ⟨(towerHull_subset hf).1 c, (towerHull_subset hf).2.1 c⟩

instance : CompactSpace towerHull := isCompact_iff_compactSpace.1 isCompact_towerHull

/-- The mass that a nonnegative function on the natural numbers gives to `cotower i`. -/
def mass (a : ℕ → ℝ) (i : Index) : ℝ := ∑' n, (cotower i).indicator a n

section Mass

variable {a : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n) (hs : ∀ G : Finset ℕ, ∑ n ∈ G, a n ≤ 1)
include ha hs

theorem summable_mass (S : Set ℕ) : Summable (S.indicator a) :=
  (summable_of_sum_le ha hs).indicator S

theorem mass_mem_Icc (i : Index) : mass a i ∈ Icc (0 : ℝ) 1 := by
  refine ⟨tsum_nonneg fun n ↦ indicator_nonneg (fun n _ ↦ ha n) n, ?_⟩
  refine (summable_mass ha hs _).tsum_le_of_sum_le fun G ↦ ?_
  exact (Finset.sum_le_sum fun n _ ↦ indicator_le_self' (fun n _ ↦ ha n) n).trans (hs G)

/-- The masses of two members of the tower compare, up to `ε`, through finite sets. -/
theorem exists_finset_mass {i j : Index} (hij : i ≤ j) {ε : ℝ} (hε : 0 < ε) :
    ∃ F G : Finset ℕ, cotower i \ cotower j ⊆ F ∧ (G : Set ℕ) ⊆ cotower j \ cotower i ∧
      mass a j - mass a i - ε < ∑ n ∈ G, a n - ∑ n ∈ F, a n := by
  classical
  have hfin : (cotower i \ cotower j).Finite := cotower_almostSubset hij
  let F := hfin.toFinset
  have hsum := summable_mass ha hs (cotower j \ cotower i)
  obtain ⟨G₀, hG₀⟩ := (hsum.hasSum.eventually
    (lt_mem_nhds (sub_lt_self _ hε))).exists
  let G := G₀.filter (· ∈ cotower j \ cotower i)
  refine ⟨F, G, by simp [F], fun n hn ↦ by simpa [G] using (Finset.mem_filter.1 hn).2, ?_⟩
  have hG : ∑ n ∈ G₀, (cotower j \ cotower i).indicator a n = ∑ n ∈ G, a n := by
    simp only [G, Finset.sum_filter, indicator_apply]
  have hF : ∑' n, (cotower i \ cotower j).indicator a n = ∑ n ∈ F, a n := by
    rw [tsum_eq_sum (s := F) fun n hn ↦ indicator_of_notMem (by simpa [F] using hn) a]
    exact Finset.sum_congr rfl fun n hn ↦ indicator_of_mem (by simpa [F] using hn) a
  have hmass : mass a j - mass a i = ∑' n, (cotower j \ cotower i).indicator a n
      - ∑' n, (cotower i \ cotower j).indicator a n := by
    unfold mass
    rw [← (summable_mass ha hs _).tsum_sub (summable_mass ha hs _),
      ← (summable_mass ha hs _).tsum_sub (summable_mass ha hs _)]
    refine tsum_congr fun n ↦ ?_
    by_cases h1 : n ∈ cotower i <;> by_cases h2 : n ∈ cotower j <;> simp [h1, h2]
  rw [hG] at hG₀
  rw [hmass, hF]
  linarith

end Mass

/-- The hull is sequentially compact. -/
theorem isSeqCompact_towerHull : IsSeqCompact towerHull := by
  intro u hu
  have hb : ∀ k, u k ∈ bigHull := fun k ↦ towerHull_subset (hu k)
  -- The values at the natural numbers converge along a subsequence.
  obtain ⟨a, -, φ, hφ, hφa⟩ := (isCompact_univ_pi fun _ : ℕ ↦
    isCompact_Icc (a := (0 : ℝ)) (b := 1)).isSeqCompact (x := fun k n ↦ u k (nat n))
      fun k n _ ↦ ⟨(hb k).1 _, (hb k).2.1 _⟩
  have hlim : ∀ n, Tendsto (fun k ↦ u (φ k) (nat n)) atTop (𝓝 (a n)) := tendsto_pi_nhds.1 hφa
  have ha : ∀ n, 0 ≤ a n := fun n ↦ ge_of_tendsto' (hlim n) fun k ↦ (hb _).1 _
  have hsumlim : ∀ G : Finset ℕ, Tendsto (fun k ↦ ∑ n ∈ G, u (φ k) (nat n)) atTop
      (𝓝 (∑ n ∈ G, a n)) := fun G ↦ tendsto_finsetSum _ fun n _ ↦ hlim n
  have hs : ∀ G : Finset ℕ, ∑ n ∈ G, a n ≤ 1 := fun G ↦
    le_of_tendsto' (hsumlim G) fun k ↦ (hb _).2.2.1 G
  -- Without the limiting mass, the values at the indices increase in the limit.
  obtain ⟨ψ, hψ, hconv⟩ := exists_strictMono_forall_exists_tendsto
    (h := fun k i ↦ u (φ k) (index i) - mass a i) (C := 1) (fun k i ↦ by
      have h1 := (hb (φ k)).1 (index i)
      have h2 := (hb (φ k)).2.1 (index i)
      have h3 := mass_mem_Icc ha hs i
      exact abs_le.2 ⟨by linarith [h3.2], by linarith [h3.1]⟩) fun i j hij ε hε ↦ by
    obtain ⟨F, G, hF, hG, hFG⟩ := exists_finset_mass ha hs hij hε
    filter_upwards [((hsumlim G).sub (hsumlim F)).eventually (lt_mem_nhds hFG)] with k hk
    have := (hb (φ k)).2.2.2 i j hij F G hF hG
    linarith
  choose l hl using hconv
  let f : FranklinRajagopalan → ℝ := FranklinRajagopalan.rec a fun i ↦ l i + mass a i
  have hf : Tendsto (fun k ↦ u (φ (ψ k))) atTop (𝓝 f) := by
    refine tendsto_pi_nhds.2 fun c ↦ ?_
    cases c with
    | nat n => exact (hlim n).comp hψ.tendsto_atTop
    | index i =>
      have h := (hl i).add_const (mass a i)
      simp only [sub_add_cancel] at h
      exact h
  exact ⟨f, isClosed_closure.mem_of_tendsto hf (.of_forall fun k ↦ hu _), φ ∘ ψ, hφ.comp hψ, hf⟩

/-! ### The indices and the origin -/

/-- The codes of the indices. -/
def indexCodes : Set (FranklinRajagopalan → ℝ) := range fun i : Index ↦ code (index i)

theorem isSeqCompact_indexCodes : IsSeqCompact indexCodes := by
  intro u hu
  choose w hw using hu
  obtain ⟨i, φ, hφ, h⟩ := exists_tendsto_index w
  exact ⟨code (index i), ⟨i, rfl⟩, φ, hφ,
    ((continuous_code.tendsto _).comp h).congr fun k ↦ hw (φ k)⟩

/-- The codes of large indices converge to the origin. -/
theorem tendsto_code_index : Tendsto (fun i : Index ↦ code (index i)) atTop (𝓝 0) := by
  classical
  refine tendsto_pi_nhds.2 fun c ↦ ?_
  cases c with
  | nat n => exact tendsto_const_nhds.congr fun i ↦ by simp [code_nat]
  | index j =>
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop j] with i hi
    simp [code_index, hi]

theorem zero_mem_closure : (0 : FranklinRajagopalan → ℝ) ∈ closure indexCodes :=
  mem_closure_of_tendsto tendsto_code_index (.of_forall fun i ↦ ⟨i, rfl⟩)

theorem zero_notMem : (0 : FranklinRajagopalan → ℝ) ∉ indexCodes := by
  classical
  rintro ⟨i, hi⟩
  have := congrFun hi (index i)
  simp [code_index] at this

theorem indexCodes_subset : indexCodes ⊆ towerHull := range_subset_iff.2 fun _ ↦ code_mem _

theorem zero_mem : (0 : FranklinRajagopalan → ℝ) ∈ towerHull :=
  closure_minimal indexCodes_subset isClosed_closure zero_mem_closure

/-- The codes of the indices together with the origin are the points with values `0` and `1`
only, zero at the natural numbers and increasing on the indices. -/
theorem insert_eq : insert 0 indexCodes = {f | (∀ c, f c = 0 ∨ f c = 1) ∧ (∀ n, f (nat n) = 0) ∧
    ∀ i j : Index, i ≤ j → f (index i) ≤ f (index j)} := by
  classical
  ext f
  constructor
  · rintro (rfl | ⟨i, rfl⟩)
    · simp
    · refine ⟨fun c ↦ ?_, fun n ↦ by simp [code_nat], fun j k hjk ↦ ?_⟩
      · change code (index i) c = 0 ∨ code (index i) c = 1
        unfold code
        split_ifs <;> simp
      · simp only [code_index, index_mem_downSet]
        by_cases h : i ≤ j
        · simp [h, h.trans hjk]
        · simp only [h, ite_false]
          split_ifs <;> norm_num
  · rintro ⟨h01, hn, hmono⟩
    by_cases hne : {i : Index | f (index i) = 1}.Nonempty
    · right
      refine ⟨wellFounded_lt.min _ hne, ?_⟩
      funext c
      cases c with
      | nat n => simp [code_nat, hn]
      | index j =>
        simp only [code_index, index_mem_downSet]
        by_cases h : wellFounded_lt.min _ hne ≤ j
        · have h1 : f (index (wellFounded_lt.min _ hne)) = 1 := wellFounded_lt.min_mem _ hne
          have h2 := hmono _ _ h
          rw [h1] at h2
          rcases h01 (index j) with h3 | h3
          · rw [h3] at h2
            exact absurd h2 (by norm_num)
          · simp [h, h3]
        · have h3 : f (index j) ≠ 1 := fun h' ↦ h (WellFoundedLT.min_le h')
          simp [h, (h01 (index j)).resolve_right h3]
    · left
      funext c
      cases c with
      | nat n => exact hn n
      | index j => exact (h01 _).resolve_right fun h ↦ hne ⟨j, h⟩

theorem isClosed_insert : IsClosed (insert 0 indexCodes) := by
  rw [insert_eq]
  simp only [ofPred_and, ofPred_forall, ofPred_or]
  refine (isClosed_iInter fun c ↦ (isClosed_eq (by fun_prop) (by fun_prop)).union
    (isClosed_eq (by fun_prop) (by fun_prop))).inter ((isClosed_iInter fun n ↦
      isClosed_eq (by fun_prop) (by fun_prop)).inter ?_)
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_le (by fun_prop) (by fun_prop)

/-- The closure of the set of codes of indices has one more point, the origin. -/
theorem closure_indexCodes : closure indexCodes = insert 0 indexCodes :=
  (closure_minimal (subset_insert _ _) isClosed_insert).antisymm
    (insert_subset zero_mem_closure subset_closure)

/-- Points of the hull with values `0` and `1` only are extreme. -/
theorem insert_subset_extremePoints : insert 0 indexCodes ⊆ towerHull.extremePoints ℝ := by
  intro f hf
  have h01 := (insert_eq ▸ hf : f ∈ {f | _}).1
  refine mem_extremePoints.2 ⟨insert_subset zero_mem indexCodes_subset hf, ?_⟩
  rintro g hg k hk ⟨a, b, ha, hb, hab, rfl⟩
  have hg' := towerHull_subset hg
  have hk' := towerHull_subset hk
  have key : ∀ c, g c = k c := by
    intro c
    have h1 := hg'.1 c
    have h2 := hg'.2.1 c
    have h3 := hk'.1 c
    have h4 := hk'.2.1 c
    have h5 : a * g c + b * k c = 0 ∨ a * g c + b * k c = 1 := by simpa using h01 c
    rcases h5 with h5 | h5
    · have e1 := (add_eq_zero_iff_of_nonneg (mul_nonneg ha.le h1) (mul_nonneg hb.le h3)).1 h5
      rw [(mul_eq_zero.1 e1.1).resolve_left ha.ne', (mul_eq_zero.1 e1.2).resolve_left hb.ne']
    · have e1 : a * (1 - g c) + b * (1 - k c) = 0 := by linarith
      have e2 := (add_eq_zero_iff_of_nonneg (mul_nonneg ha.le (sub_nonneg.2 h2))
        (mul_nonneg hb.le (sub_nonneg.2 h4))).1 e1
      linarith [(mul_eq_zero.1 e2.1).resolve_left ha.ne', (mul_eq_zero.1 e2.2).resolve_left hb.ne']
  have hgk : g = k := funext key
  subst hgk
  have : a • g + b • g = g := by rw [← add_smul, hab, one_smul]
  exact ⟨this.symm, this.symm⟩

/-! ### Cardinality -/

/-- There are at most continuum many increasing real functions on a linear order of size at most
the continuum in which every nonempty set has a least element. -/
theorem mk_monotone_le {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : Cardinal.mk I ≤ Cardinal.continuum) :
    Cardinal.mk {h : I → ℝ // Monotone h} ≤ Cardinal.continuum := by
  classical
  -- Record, for each rational number, the least index at which the function exceeds it.
  let F : {h : I → ℝ // Monotone h} → ℚ → Option I := fun h q ↦
    if hq : {i | (q : ℝ) < h.val i}.Nonempty then some (wellFounded_lt.min _ hq) else none
  have hF : ∀ (h : {h : I → ℝ // Monotone h}) (q : ℚ) (i : I),
      (q : ℝ) < h.val i ↔ ∃ j, F h q = some j ∧ j ≤ i := by
    intro h q i
    constructor
    · intro hi
      have hq : {i | (q : ℝ) < h.val i}.Nonempty := ⟨i, hi⟩
      exact ⟨_, dite_eq_left_of_eq_true (eq_true hq), WellFoundedLT.min_le hi⟩
    · rintro ⟨j, hj, hji⟩
      by_cases hq : {i | (q : ℝ) < h.val i}.Nonempty
      · have hj' : wellFounded_lt.min _ hq = j :=
          Option.some_injective _ ((dite_eq_left_of_eq_true (eq_true hq)).symm.trans hj)
        have hm : (q : ℝ) < h.val (wellFounded_lt.min _ hq) := wellFounded_lt.min_mem _ hq
        exact (hj' ▸ hm).trans_le (h.property hji)
      · exact absurd ((dite_eq_right_of_eq_false (eq_false hq)).symm.trans hj) (by simp)
  have hinj : Function.Injective F := by
    intro h k hhk
    refine Subtype.ext (funext fun i ↦ ?_)
    refine le_antisymm (le_of_forall_rat_lt_imp_le fun q hq ↦ ?_)
      (le_of_forall_rat_lt_imp_le fun q hq ↦ ?_)
    · exact ((hF k q i).2 (hhk ▸ (hF h q i).1 hq)).le
    · exact ((hF h q i).2 (hhk ▸ (hF k q i).1 hq)).le
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  have hO : Cardinal.mk (Option I) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_option]
    exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hI
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  calc Cardinal.mk (ℚ → Option I) = Cardinal.mk (Option I) ^ Cardinal.mk ℚ := by simp
    _ ≤ Cardinal.continuum ^ Cardinal.mk ℚ := Cardinal.power_le_power_right hO
    _ = Cardinal.continuum := by simp

/-- A point of the hull has increasing values at the indices, once the mass of its values at the
natural numbers is subtracted. -/
theorem monotone_sub_mass {f : FranklinRajagopalan → ℝ} (hf : f ∈ bigHull) :
    Monotone fun i ↦ f (index i) - mass (fun n ↦ f (nat n)) i := by
  intro i j hij
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  obtain ⟨F, G, hF, hG, hFG⟩ := exists_finset_mass (fun n ↦ hf.1 (nat n)) hf.2.2.1 hij hε
  have := hf.2.2.2 i j hij F G hF hG
  linarith

theorem mk_index_le : Cardinal.mk Index ≤ Cardinal.continuum := by
  rw [Cardinal.mk_toType]
  exact towerNumber_le_continuum

theorem mk_towerHull : Cardinal.mk towerHull = Cardinal.continuum := by
  classical
  refine le_antisymm ?_ ?_
  · let F : towerHull → (ℕ → ℝ) × {h : Index → ℝ // Monotone h} := fun f ↦
      (fun n ↦ f.val (nat n), ⟨_, monotone_sub_mass (towerHull_subset f.property)⟩)
    have hinj : Function.Injective F := by
      intro f g h
      have h1 : (fun n ↦ f.val (nat n)) = fun n ↦ g.val (nat n) := congrArg Prod.fst h
      have h2 := congrArg (fun x ↦ (x.2 : Index → ℝ)) h
      refine Subtype.ext (funext fun c ↦ ?_)
      cases c with
      | nat n => exact congrFun h1 n
      | index i =>
        have h3 : f.val (index i) - mass (fun n ↦ f.val (nat n)) i
            = g.val (index i) - mass (fun n ↦ g.val (nat n)) i := congrFun h2 i
        rw [h1] at h3
        linarith
    refine (Cardinal.mk_le_of_injective hinj).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    refine Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum ?_ (mk_monotone_le mk_index_le)
    simp [Cardinal.mk_real]
  · rw [← Cardinal.mk_Icc_real (zero_lt_one' ℝ)]
    have hmem : ∀ t : Icc (0 : ℝ) 1, (t : ℝ) • code (nat 0) + (1 - (t : ℝ)) • code (nat 1)
        ∈ towerHull := fun t ↦
      convex_towerHull (code_mem _) (code_mem _) t.property.1 (sub_nonneg.2 t.property.2) (by ring)
    refine Cardinal.mk_le_of_injective (f := fun t ↦ (⟨_, hmem t⟩ : towerHull)) fun t t' h ↦ ?_
    have := congrFun (congrArg Subtype.val h) (nat 0)
    exact Subtype.ext (by simpa [code_nat] using this)

/-! ### The sheets -/

/-- The codes of the indices, as a subset of the hull. -/
abbrev seam : Set towerHull := Subtype.val ⁻¹' indexCodes

/-- Copies of the hull glued along the indices, with the indices removed from the neighbourhoods of
the origin. -/
abbrev Sheets (Λ : Type) : Type := SeamedSheets seam Λ

/-- The origin, as a point of the hull. -/
def origin : towerHull := ⟨0, zero_mem⟩

instance : Nontrivial towerHull :=
  ⟨⟨origin, ⟨code (index (Classical.arbitrary Index)), code_mem _⟩, fun h ↦
    zero_notMem ⟨_, (congrArg Subtype.val h).symm⟩⟩⟩

theorem origin_notMem : origin ∉ seam := zero_notMem

theorem origin_mem_closure : origin ∈ closure seam := by
  rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 indexCodes_subset]
  exact zero_mem_closure

theorem insert_origin : insert origin seam = Subtype.val ⁻¹' insert 0 indexCodes := by
  ext x
  simp [origin, Subtype.ext_iff]

theorem isClosed_insert_origin : IsClosed (insert origin seam) := by
  rw [insert_origin]
  exact isClosed_insert.preimage continuous_subtypeVal

theorem dense_compl_insert : Dense (insert origin seam)ᶜ := by
  rw [insert_origin]
  exact SeamedSheets.dense_compl_of_subset_extremePoints convex_towerHull
    insert_subset_extremePoints

theorem dense_compl : Dense seamᶜ :=
  dense_compl_insert.mono (compl_subset_compl.2 (subset_insert _ _))

theorem subset_extremePoints : indexCodes ⊆ towerHull.extremePoints ℝ :=
  (subset_insert _ _).trans insert_subset_extremePoints

instance : SeqCompactSpace towerHull := isSeqCompact_iff_seqCompactSpace.1 isSeqCompact_towerHull

theorem isSeqCompact_seam : IsSeqCompact seam := by
  intro u hu
  obtain ⟨x, hx, φ, hφ, h⟩ := isSeqCompact_indexCodes (x := fun n ↦ (u n : _ → ℝ)) hu
  exact ⟨⟨x, indexCodes_subset hx⟩, hx, φ, hφ, tendsto_subtype_rng.2 h⟩

instance : SeparableSpace towerHull := by
  have h : towerHull = closure (convexHull ℝ (range fun n ↦ code (nat n))) := by
    refine (closure_mono (convexHull_mono (range_comp_subset_range nat code))).antisymm'
      (closure_minimal (convexHull_min ?_ (convex_convexHull ℝ _).closure) isClosed_closure)
    rintro _ ⟨x, rfl⟩
    refine closure_mono (subset_convexHull ℝ _) ?_
    exact map_mem_closure continuous_code (dense_range_nat x) (by
      rintro _ ⟨n, rfl⟩
      exact ⟨n, rfl⟩)
  rw [h]
  exact separableSpace_closure_convexHull (countable_range _)

section Laws

variable {Λ : Type} [Nonempty Λ]

instance : PathConnectedSpace (Sheets Λ) :=
  SeamedSheets.pathConnectedSpace convex_towerHull subset_extremePoints
    ⟨_, Classical.arbitrary Index, rfl⟩

instance : LocallyPathConnectedSpace (Sheets Λ) :=
  SeamedSheets.locallyPathConnectedSpace convex_towerHull subset_extremePoints

instance [Finite Λ] : SeqCompactSpace (Sheets Λ) := SeamedSheets.seqCompactSpace isSeqCompact_seam

instance [Countable Λ] : SeparableSpace (Sheets Λ) := by
  obtain ⟨D, hD, hDd, hDA⟩ :=
    SeamedSheets.exists_countable_dense_subset_compl isClosed_insert_origin dense_compl_insert
  exact SeamedSheets.separableSpace hD hDd hDA

theorem not_regularSpace : ¬ RegularSpace (Sheets Λ) :=
  SeamedSheets.not_regularSpace dense_compl origin_mem_closure origin_notMem

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set (Sheets Λ)) :=
  have : Nonempty towerHull := ⟨origin⟩
  SeamedSheets.not_isMeagre_univ isClosed_insert_origin.isOpen_compl dense_compl_insert.nonempty
    (disjoint_compl_left_iff_subset.2 (subset_insert _ _))

theorem mk_eq_continuum [Countable Λ] : Cardinal.mk (Sheets Λ) = Cardinal.continuum :=
  SeamedSheets.mk_eq_continuum mk_towerHull

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet (Sheets Λ) := by
  classical
  have hmem : ∀ z : unitInterval × unitInterval,
      ((1 + (z.1 : ℝ)) / 4) • code (nat 0) + (1 - (1 + (z.1 : ℝ)) / 4) •
        (((1 + (z.2 : ℝ)) / 4) • code (nat 1) + (1 - (1 + (z.2 : ℝ)) / 4) • code (nat 2))
        ∈ towerHull := by
    rintro ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩
    have h : ∀ r : ℝ, 0 ≤ r → r ≤ 1 → 0 ≤ (1 + r) / 4 ∧ 0 ≤ 1 - (1 + r) / 4 := fun r h0 h1 ↦
      ⟨by linarith, by linarith⟩
    exact convex_towerHull (code_mem _) (convex_towerHull (code_mem _) (code_mem _)
      (h t ht0 ht1).1 (h t ht0 ht1).2 (by ring)) (h s hs0 hs1).1 (h s hs0 hs1).2 (by ring)
  have h0 : ∀ z : unitInterval × unitInterval, (((1 + (z.1 : ℝ)) / 4) • code (nat 0) +
      (1 - (1 + (z.1 : ℝ)) / 4) • (((1 + (z.2 : ℝ)) / 4) • code (nat 1) +
        (1 - (1 + (z.2 : ℝ)) / 4) • code (nat 2))) (nat 0) = (1 + (z.1 : ℝ)) / 4 := by
    intro z
    simp [code_nat]
  have h1 : ∀ z : unitInterval × unitInterval, (((1 + (z.1 : ℝ)) / 4) • code (nat 0) +
      (1 - (1 + (z.1 : ℝ)) / 4) • (((1 + (z.2 : ℝ)) / 4) • code (nat 1) +
        (1 - (1 + (z.2 : ℝ)) / 4) • code (nat 2))) (nat 1)
      = (1 - (1 + (z.1 : ℝ)) / 4) * ((1 + (z.2 : ℝ)) / 4) := by
    intro z
    simp [code_nat]
  refine SeamedSheets.not_hasCountableDispersionSet (g := fun z ↦ ⟨_, hmem z⟩)
    (Continuous.subtype_mk (by fun_prop) _) (fun z w h ↦ ?_) ?_
  · have h' := congrArg Subtype.val h
    have e0 := (h0 z).symm.trans ((congrFun h' (nat 0)).trans (h0 w))
    have e1 := (h1 z).symm.trans ((congrFun h' (nat 1)).trans (h1 w))
    have hz : (z.1 : ℝ) = w.1 := by linarith
    rw [hz] at e1
    have hpos : (1 - (1 + (w.1 : ℝ)) / 4) ≠ 0 := by
      have := w.1.property.2
      exact ne_of_gt (by linarith)
    have e2 := mul_left_cancel₀ hpos e1
    exact Prod.ext (Subtype.ext hz) (Subtype.ext (by linarith))
  · rintro z ⟨i, hi⟩
    have := (congrFun hi (nat 0)).trans (h0 z)
    have h2 : code (index i) (nat 0) = 0 := by simp [code_nat]
    linarith [z.1.property.1, h2.symm.trans this]

/-- The origin of a sheet lies in the closure of the midpoints of pairs of large indices, but not
in the closure of countably many of them. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace (Sheets Λ) := by
  classical
  intro hct
  obtain ⟨l⟩ := ‹Nonempty Λ›
  let mid : Index → Index → towerHull := fun i j ↦
    ⟨(2⁻¹ : ℝ) • code (index i) + (2⁻¹ : ℝ) • code (index j),
      convex_towerHull (code_mem _) (code_mem _) (by norm_num) (by norm_num) (by norm_num)⟩
  have hmid : ∀ i j, i < j → mid i j ∉ seam := by
    rintro i j hij ⟨k, hk⟩
    have h := congrFun hk (index i)
    simp only [code_index, index_mem_downSet, mid, Pi.add_apply, Pi.smul_apply, le_refl, ite_true,
      hij.not_ge, ite_false, smul_eq_mul] at h
    split_ifs at h <;> norm_num at h
  let B : Set (Sheets Λ) := {q | ∃ i j, i < j ∧ q = SeamedSheets.ofBase seam l (mid i j)}
  have hp : SeamedSheets.ofBase seam l origin ∈ closure B := by
    choose s hs using fun i : Index ↦ exists_gt i
    have hs' : Tendsto s atTop atTop := tendsto_atTop_mono (fun i ↦ (hs i).le) tendsto_id
    have hlim : Tendsto (fun i ↦ mid i (s i)) atTop (𝓝 origin) := by
      refine tendsto_subtype_rng.2 ?_
      have h := (tendsto_code_index.const_smul (2⁻¹ : ℝ)).add
        ((tendsto_code_index.comp hs').const_smul (2⁻¹ : ℝ))
      simpa [origin] using h
    refine mem_closure_of_tendsto (f := fun i ↦ SeamedSheets.ofBase seam l (mid i (s i)))
      (SeamedSheets.tendsto_nhds hlim (Or.inr (.of_forall fun i ↦ ?_)))
      (.of_forall fun i ↦ ⟨i, s i, hs i, rfl⟩)
    exact (SeamedSheets.label_ofBase_of_notMem l (hmid i _ (hs i))).trans
      (SeamedSheets.label_ofBase_of_notMem l origin_notMem).symm
  obtain ⟨C, hCB, hC, hpC⟩ := hct.out B _ hp
  have hj : ∀ q : C, ∃ i j, i < j ∧ q.val = SeamedSheets.ofBase seam l (mid i j) := fun q ↦
    hCB q.property
  choose i j hij hq using hj
  have : Countable C := hC.to_subtype
  obtain ⟨β, hβ⟩ := exists_forall_lt_of_countable_towerLength (countable_range j)
  have hclosed : IsClosed {q : Sheets Λ | q.base.val (index β) = 1} := by
    have h : Continuous fun q : Sheets Λ ↦ q.base.val (index β) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp SeamedSheets.continuous_base)
    exact isClosed_eq h continuous_const
  have h1 : (SeamedSheets.ofBase seam l origin).base.val (index β) = 1 := by
    refine closure_minimal (fun q hqC ↦ ?_) hclosed hpC
    have h2 : j ⟨q, hqC⟩ < β := hβ _ (mem_range_self _)
    have h3 : i ⟨q, hqC⟩ < β := (hij _).trans h2
    have h4 := hq ⟨q, hqC⟩
    change q = _ at h4
    rw [h4]
    simp only [mem_ofPred_eq, SeamedSheets.base_ofBase, mid, Pi.add_apply, Pi.smul_apply,
      code_index, index_mem_downSet, h2.le, h3.le, ite_true, smul_eq_mul]
    norm_num
  exact zero_ne_one h1

end Laws

end TowerHull

open TowerHull

/-- The closed convex hull of the Franklin–Rajagopalan space, with the indices removed from the
neighbourhoods of the origin. -/
abbrev RefinedTowerHull : Type := Sheets Unit

/-- Two copies of `RefinedTowerHull`, glued along the indices. -/
abbrev DoubledTowerHull : Type := Sheets Bool

namespace RefinedTowerHull

theorem functionallyHausdorffSpace_towerHull : FunctionallyHausdorffSpace towerHull := by
  refine functionallyHausdorffSpace_iff_real.2 fun x y hxy ↦ ?_
  obtain ⟨c, hc⟩ := Function.ne_iff.1 (Subtype.coe_injective.ne hxy)
  exact ⟨⟨fun f ↦ f.val c, (continuous_apply c).comp continuous_subtypeVal⟩, hc⟩

instance : FunctionallyHausdorffSpace RefinedTowerHull :=
  have := functionallyHausdorffSpace_towerHull
  SeamedSheets.functionallyHausdorffSpace

theorem not_semiregularSpace : ¬ SemiregularSpace RefinedTowerHull :=
  SeamedSheets.not_semiregularSpace dense_compl origin_mem_closure origin_notMem

end RefinedTowerHull

namespace DoubledTowerHull

open FranklinRajagopalan

instance : SemiregularSpace DoubledTowerHull := SeamedSheets.semiregularSpace dense_compl

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace DoubledTowerHull := by
  classical
  refine SeamedSheets.not_stronglyConnectedSpace (f := fun g : towerHull ↦ g.val (nat 0))
    ((continuous_apply _).comp continuous_subtypeVal) (x := origin)
    (y := ⟨code (nat 0), code_mem _⟩) ?_
  simp [origin, code_nat]

theorem not_t25Space : ¬ T25Space DoubledTowerHull :=
  SeamedSheets.not_t25Space dense_compl origin_mem_closure origin_notMem

end DoubledTowerHull

end TopologyByExample
