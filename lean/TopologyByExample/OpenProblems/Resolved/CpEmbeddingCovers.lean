/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.CpHurewiczControl
import TopologyByExample.OpenProblems.Resolved.CpHurewiczSelection
import Mathlib.Tactic.DeriveCountable

/-!
# Transferring open covers through embeddings of pointwise function spaces

For each finite part of the input space, take a continuous switch that is one there and
vanishes off a finite part of the cover. For a fixed function and two thresholds, the output
space can test which switches preserve a large reading. Select finitely many tests at a time.
Closing the family of functions under those selections gives a countable set on which finite
inverse controls force the original cover to hit every point.

This answers Tkachuk, *A Cp-Theory Problem Book*, vol. 4, problems 4.2.12, 4.5.6 and 4.5.7.
For the related projective Hurewicz property under homeomorphisms see A. V. Osipov,
*The projectively Hurewicz property is t-invariant*, Filomat 37 (2023), Theorem 3.5,
https://doi.org/10.2298/FIL2328613O. The proof here treats ordinary open covers directly.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Solutions.CpHurewicz

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem switch_exists [CompletelyRegularSpace X] (U : Set (Set X))
    (ho : ∀ u ∈ U, IsOpen u) (hc : ∀ x, ∃ u ∈ U, x ∈ u) (T : Finset X) :
    ∃ s : CpSpace X, ∃ L : Set (Set X), L.Finite ∧ L ⊆ U ∧
      (∀ t, s.val t ∈ Icc (0 : ℝ) 1) ∧ (∀ t ∈ T, s.val t = 1) ∧
      ∀ x, 0 < s.val x → x ∈ ⋃₀ L := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    refine ⟨zero X, ∅, finite_empty, empty_subset _, fun t ↦ ⟨le_rfl, zero_le_one⟩,
      fun _ ht ↦ (Finset.notMem_empty _ ht).elim, fun _ ht ↦ (lt_irrefl _ ht).elim⟩
  | @insert x T _ ih =>
    obtain ⟨s, L, hL, sub, hs, ht, hit⟩ := ih
    obtain ⟨u, hu, hx⟩ := hc x
    obtain ⟨f, cf, fx, off⟩ :=
      CompletelyRegularSpace.completely_regular_isOpen x u (ho u hu) hx
    let g : CpSpace X := ⟨fun z ↦ 1 - (f z).val,
      continuous_const.sub (continuous_subtypeVal.comp cf)⟩
    have hg (z : X) : g.val z ∈ Icc (0 : ℝ) 1 :=
      ⟨sub_nonneg.mpr (f z).prop.2, sub_le_self _ (f z).prop.1⟩
    refine ⟨⟨fun z ↦ max (g.val z) (s.val z), g.prop.max s.prop⟩,
      insert u L, hL.insert _, insert_subset hu sub, fun z ↦
        ⟨(hg z).1.trans (le_max_left ..), max_le (hg z).2 (hs z).2⟩, ?_, ?_⟩
    · intro z hz
      change max (g.val z) (s.val z) = 1
      rcases Finset.mem_insert.mp hz with rfl | h
      · have h1 : g.val z = 1 := by simp [g, fx]
        rw [h1, max_eq_left (hs z).2]
      · rw [ht z h, max_eq_right (hg z).2]
    · intro z hz
      by_cases h : z ∈ u
      · exact mem_sUnion.mpr ⟨u, mem_insert _ _, h⟩
      have hf : f z = 1 := off (show z ∈ uᶜ from h)
      have gz : g.val z = 0 := by simp [g, hf]
      change 0 < max (g.val z) (s.val z) at hz
      rw [gz, max_eq_right (hs z).1] at hz
      exact sUnion_mono (subset_insert u L) (hit z hz)

private def cutoff (n : ℕ) (s : CpSpace X) : CpSpace X :=
  ⟨fun z ↦ max 0 (1 - n * |s.val z|),
    continuous_const.max (continuous_const.sub (continuous_const.mul s.prop.abs))⟩

private def oneFun (X : Type) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ ↦ 1, continuous_const⟩

private theorem interpolate (A : Set (CpSpace X)) (h1 : oneFun X ∈ A)
    (hm : ∀ s ∈ A, ∀ v ∈ A, mul s v ∈ A)
    (hcut : ∀ n, ∀ s ∈ A, cutoff n s ∈ A) (x : X) (G : Finset X)
    (h : ∀ g ∈ G, ∃ s ∈ A, s.val x = 0 ∧ s.val g ≠ 0) :
    ∃ f ∈ A, f.val x = 1 ∧ ∀ g ∈ G, f.val g = 0 := by
  classical
  induction G using Finset.induction_on with
  | empty => exact ⟨_, h1, rfl, by simp⟩
  | @insert z G _ ih =>
    obtain ⟨v, hv, hx, hz⟩ := ih fun g hg ↦ h g (Finset.mem_insert_of_mem hg)
    obtain ⟨s, hs, sx, sz⟩ := h z (Finset.mem_insert_self ..)
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / |s.val z|)
    have hn' : 1 < n * |s.val z| := (div_lt_iff₀ (abs_pos.mpr sz)).mp hn
    refine ⟨_, hm _ (hcut n s hs) _ hv, ?_, ?_⟩
    · change max 0 (1 - n * |s.val x|) * v.val x = 1
      simp [hx, sx]
    · intro g hg
      change max 0 (1 - n * |s.val g|) * v.val g = 0
      rcases Finset.mem_insert.mp hg with rfl | hG
      · rw [max_eq_left (sub_nonpos.mpr hn'.le), zero_mul]
      · rw [hz g hG, mul_zero]

/-- A countable language of functions closed under the selected switches. -/
private inductive Test
  | one
  | prod (s t : Test)
  | cut (n : ℕ) (t : Test)
  | pick (t : Test) (a b : ℚ) (n i : ℕ)
  deriving Countable

private abbrev Picks (X : Type) [TopologicalSpace X] :=
  CpSpace X → ℚ → ℚ → ℕ → Finset (Finset X)

private def interpret (w : ℕ → Finset X → CpSpace X) (P : Picks X) : Test → CpSpace X
  | .one => oneFun X
  | .prod s t => mul (interpret w P s) (interpret w P t)
  | .cut n t => cutoff n (interpret w P t)
  | .pick t a b n i => w n (((P (interpret w P t) a b n).toList[i]?).getD ∅)

private def reading (F : CpSpace X → CpSpace Y) (v : CpSpace X) (y : Y) : ℝ :=
  |(F v).val y - (F (zero X)).val y|

private def trial (F : CpSpace X → CpSpace Y) (w : Finset X → CpSpace X)
    (v : CpSpace X) (a b : ℚ) (T : Finset X) : Set Y :=
  {y | reading F v y < b} ∪ {y | (a : ℝ) < reading F (mul (w T) v) y}

private theorem trial_open (F : CpSpace X → CpSpace Y) (w : Finset X → CpSpace X)
    (v : CpSpace X) (a b : ℚ) (T : Finset X) : IsOpen (trial F w v a b T) :=
  (isOpen_lt ((F v).prop.sub (F (zero X)).prop).abs continuous_const).union
    (isOpen_lt continuous_const ((F (mul (w T) v)).prop.sub (F (zero X)).prop).abs)

private theorem trial_cover (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F)
    (w : Finset X → CpSpace X) (hw : ∀ T, ∀ t ∈ T, (w T).val t = 1)
    (v : CpSpace X) (a b : ℚ) (hab : a < b) (y : Y) :
    ∃ T, y ∈ trial F w v a b T := by
  by_cases h : reading F v y < b
  · exact ⟨∅, Or.inl h⟩
  have r : (a : ℝ) < reading F v y := (Rat.cast_lt.mpr hab).trans_le (le_of_not_gt h)
  have c : Continuous (fun f ↦ reading F f y) :=
    (((CpDimensionQuotients.ceval y).comp hF.continuous).sub continuous_const).abs
  obtain ⟨T, d, hd, ht⟩ := tube _ c v _ (sub_pos.mpr r)
  refine ⟨T, Or.inr ?_⟩
  have hh := ht (mul (w T) v) fun t m ↦ by
    change dist ((w T).val t * v.val t) (v.val t) < d
    rw [hw T t m, one_mul, dist_self]
    exact hd
  rw [Real.dist_eq] at hh
  exact (sub_lt_sub_iff_right (reading F v y)).mp <| by
    simpa only [neg_sub] using (neg_lt_of_abs_lt hh)

private theorem transfer (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F)
    (U : ℕ → Set (Set X)) (w : ℕ → Finset X → CpSpace X) (L : ℕ → Finset X → Set (Set X))
    (hL : ∀ n T, (L n T).Finite) (sub : ∀ n T, L n T ⊆ U n)
    (bounds : ∀ n T t, (w n T).val t ∈ Icc (0 : ℝ) 1)
    (hit : ∀ n T x, 0 < (w n T).val x → x ∈ ⋃₀ L n T)
    (picks : ∀ v : CpSpace X, ∀ a b : ℚ, a < b →
      ∃ P : ℕ → Finset (Finset X), ∀ y : Y, ∃ N : ℕ, ∀ n ≥ N,
        ∃ T ∈ P n, y ∈ trial F (w n) v a b T) :
    ∃ ℱ : ℕ → Set (Set X), (∀ n, (ℱ n).Finite ∧ ℱ n ⊆ U n) ∧
      ∀ x, ∃ N : ℕ, ∀ n ≥ N, x ∈ ⋃₀ ℱ n := by
  classical
  choose! P hP using picks
  let ev := interpret w P
  let A := range ev
  have hm : ∀ s ∈ A, ∀ v ∈ A, mul s v ∈ A := by
    rintro _ ⟨s, rfl⟩ _ ⟨v, rfl⟩
    exact ⟨.prod s v, rfl⟩
  have hi := interpolate A ⟨.one, rfl⟩ hm (by
    rintro n _ ⟨s, rfl⟩
    exact ⟨.cut n s, rfl⟩)
  have hpick (t : Test) (a b : ℚ) (n : ℕ) (T : Finset X)
      (h : T ∈ P (ev t) a b n) : w n T ∈ A := by
    obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp (Finset.mem_toList.mpr h)
    refine ⟨.pick t a b n i, ?_⟩
    change w n (((P (ev t) a b n).toList[i]?).getD ∅) = _
    rw [hi]
    rfl
  let _ : Nonempty Test := ⟨.one⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Test × ℚ × ℚ)
  let row (n i : ℕ) := P (ev (e i).1) (e i).2.1 (e i).2.2 n
  let pool (n : ℕ) := (Finset.range (n + 1)).biUnion (row n)
  refine ⟨fun n ↦ ⋃ T ∈ pool n, L n T, fun n ↦ ⟨?_, ?_⟩, fun x ↦ ?_⟩
  · exact (pool n).finite_toSet.biUnion fun T _ ↦ hL n T
  · exact iUnion₂_subset fun T _ ↦ sub n T
  obtain ⟨_, ⟨t, rfl⟩, y, a, b, _, hab, hy, force⟩ := control F hF A x (hi x)
  obtain ⟨i, hi⟩ := he (t, a, b)
  obtain ⟨N, hN⟩ := hP (ev t) a b hab y
  refine ⟨max N i, fun n hn ↦ ?_⟩
  obtain ⟨T, hT, low | high⟩ := hN n (le_trans (le_max_left ..) hn)
  · exact (not_lt_of_ge hy.le low).elim
  have hs := hpick t a b n T hT
  have pos := force _ hs (bounds n T) (hm _ hs _ ⟨t, rfl⟩) high
  have hmem : T ∈ pool n := by
    refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr
      (Nat.lt_succ_of_le (le_trans (le_max_right ..) hn)), ?_⟩
    simpa only [row, hi] using hT
  exact sUnion_mono (subset_iUnion₂_of_subset T hmem Subset.rfl) (hit n T x pos)

/-- The Hurewicz property transfers back through any topological embedding of function spaces. -/
theorem hurewicz [CompletelyRegularSpace X] (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F)
    (h : IsHurewiczSpace Y) : IsHurewiczSpace X := by
  apply hurewicz_iff_eventual.mpr
  intro U ho hc
  choose w L hL sub bounds hw hit using fun n ↦ switch_exists (U n) (ho n) (hc n)
  refine transfer F hF U w L hL sub bounds hit fun v a b hab ↦ ?_
  exact hurewicz_select h (fun n ↦ trial F (w n) v a b)
    (fun n ↦ trial_open F (w n) v a b) (fun n ↦ trial_cover F hF (w n) (hw n) v a b hab)

/-- A single open cover uses the increasing finite parts of a countable subcover. -/
theorem lindelof [CompletelyRegularSpace X] (F : CpSpace X → CpSpace Y) (hF : IsEmbedding F)
    [LindelofSpace Y] : LindelofSpace X := by
  classical
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι V ho hc
  have hopen : ∀ u ∈ range V, IsOpen u := by
    rintro _ ⟨i, rfl⟩
    exact ho i
  have hcov (x : X) : ∃ u ∈ range V, x ∈ u := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    exact ⟨V i, mem_range_self _, hi⟩
  choose w L hL sub bounds hw hit using switch_exists (range V) hopen hcov
  have picks (v : CpSpace X) (a b : ℚ) (hab : a < b) :
      ∃ P : ℕ → Finset (Finset X), ∀ y : Y, ∃ N : ℕ, ∀ n ≥ N,
        ∃ T ∈ P n, y ∈ trial F w v a b T := by
    obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover
      (trial F w v a b) (trial_open F w v a b)
      (fun y _ ↦ mem_iUnion.mpr (trial_cover F hF w hw v a b hab y))
    refine ⟨fun n ↦ (Finset.range (n + 1)).image e, fun y ↦ ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (he (mem_univ y))
    exact ⟨k, fun n hn ↦ ⟨e k, Finset.mem_image_of_mem e
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)), hk⟩⟩
  obtain ⟨ℱ, hℱ, hhit⟩ := transfer F hF (fun _ ↦ range V) (fun _ ↦ w) (fun _ ↦ L)
    (fun _ ↦ hL) (fun _ ↦ sub) (fun _ ↦ bounds) (fun _ ↦ hit) picks
  have hs : ⋃ n, ℱ n ⊆ range V := iUnion_subset fun n ↦ (hℱ n).2
  have hct : (⋃ n, ℱ n).Countable := countable_iUnion fun n ↦ (hℱ n).1.countable
  have : Countable ↥(⋃ n, ℱ n) := hct
  choose idx hidx using fun u : ↥(⋃ n, ℱ n) ↦ (show ∃ i, V i = u.val from hs u.prop)
  refine ⟨range idx, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨n, hn⟩ := hhit x
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hn n le_rfl)
  let v : ↥(⋃ n, ℱ n) := ⟨u, mem_iUnion.mpr ⟨n, hu⟩⟩
  exact mem_iUnion₂.mpr ⟨idx v, mem_range_self _, by rw [hidx v]; exact hx⟩

/-- TBE-OP-1908. Hurewiczness is invariant under t-equivalence. -/
theorem tbeOp1908 : TEquivPreservesHurewicz := by
  rintro X Y _ _ _ _ ⟨F⟩ h
  exact hurewicz F F.isEmbedding h

/-- TBE-OP-1905. A single linear embedding suffices for Lindelöf transfer. -/
theorem tbeOp1905 : LinearEmbedCpPreservesLindelof := by
  rintro X Y _ _ _ _ _ ⟨F, hF, _⟩
  exact lindelof F hF

/-- TBE-OP-2329. Only the embedding from the second space's function space is needed. -/
theorem tbeOp2329 : MutualLinearEmbedCpPreservesLindelof :=
  fun X Y _ _ hX hY h _ e ↦ tbeOp1905 X Y hX hY h e

end

end TopologyByExample.OpenProblems.Solutions.CpHurewicz
