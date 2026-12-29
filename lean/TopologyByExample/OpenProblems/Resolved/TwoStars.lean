/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import all TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# A ccc pseudocompact space failing two-starcompactness

The rows are copies of the Stone space of the Lebesgue measure algebra.
Each has a designated clopen set of small measure. Attach a point to
each of a maximal almost disjoint family of systems of clopen pieces.
Whenever a system meets a row it avoids that row's designated set in
every earlier level. This keeps the star of a finite set out of some
row. The measures tend to zero quickly enough that any sequence
of open sets escaping the finite levels has a subsequence met by
a system. This gives pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Cardinal MeasureTheory Function
open scoped ENNReal NNReal

namespace TopologyByExample.OpenProblems.Resolved.TwoStars

open GeneralAndOrdered MeasureAlgebraStoneSpace

private local instance : CompactSpace Space := compactSpace

private def tile (S : MeasSet) : Set Space := clopen (MeasureAlg.mk S S.property)

private theorem tile_mono {S T : MeasSet} (h : S.val ⊆ T.val) : tile S ⊆ tile T := by
  apply clopen_mono
  rw [MeasureAlg.le_iff_measure_diff_eq_zero, sdiff_eq_empty.mpr h, measure_empty]

private theorem small_tile (F : Set Space) (hc : F.Countable) {ε : ℝ≥0∞} (h : 0 < ε) :
    ∃ S : MeasSet, μ S.val < ε ∧ F ⊆ tile S := by
  classical
  have := hc.to_subtype
  obtain ⟨δ, hδ, hs⟩ := ENNReal.exists_pos_sum_of_countable h.ne' F
  have tiny (p : F) : ∃ S : MeasSet, p.val ∈ tile S ∧ μ S.val ≤ (δ p : ℝ≥0∞) := by
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (NNReal.coe_pos.mpr (hδ p))
      (by norm_num : (1 / 2 : ℝ) < 1)
    obtain ⟨c, d, _, _, _, hlen, hp⟩ := exists_dyadic_interval_mem p.val k
    refine ⟨⟨Icc c d, measurableSet_Icc⟩, hp, ?_⟩
    have hle : μ (Icc c d) ≤ volume (Icc c d) := Measure.restrict_le_self _
    rw [Real.volume_Icc, hlen] at hle
    exact hle.trans (by simpa using ENNReal.ofReal_le_ofReal hk.le)
  choose S hp hS using tiny
  refine ⟨⟨⋃ p, (S p).val, MeasurableSet.iUnion fun p ↦ (S p).property⟩,
    ((measure_iUnion_le _).trans (tsum_le_tsum hS)).trans_lt hs, fun p hpf ↦ ?_⟩
  exact tile_mono (subset_iUnion (fun p ↦ (S p).val) ⟨p, hpf⟩) (hp ⟨p, hpf⟩)

private theorem finite_tiles (p : Space) (n : ℕ) {ε : ℝ≥0∞} (h : 0 < ε) :
    ∃ C : Finset MeasSet, (∀ S ∈ C, μ S.val < ε ∧ p ∈ tile S) ∧
    ∀ x : Fin (n + 1) → Space, ∃ S ∈ C, ∀ k, x k ∈ tile S := by
  classical
  let E := Fin (n + 1) → Space
  choose S hs hx using fun x : E ↦ small_tile (insert p (range x))
    ((countable_range x).insert p) h
  let W (x : E) : Set E := ⋂ i, (fun y : E ↦ y i) ⁻¹' tile (S x)
  have ho (x) : IsOpen (W x) :=
    isOpen_iInter_of_finite fun i ↦ (isClopen_clopen _).isOpen.preimage (continuous_apply i)
  have hc : Set.univ ⊆ ⋃ x, W x :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_iInter.mpr fun i ↦ hx x (Or.inr (mem_range_self i))⟩
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover W ho hc
  refine ⟨F.image S, ?_, fun x ↦ ?_⟩
  · intro T ht
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨hs x, hx x (mem_insert _ _)⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hf (mem_univ x))
  exact ⟨S y, Finset.mem_image_of_mem _ hy, mem_iInter.mp hxy⟩

private abbrev Rows (C : ℕ → Finset MeasSet) :=
  Σ n : ℕ, ↥(C n) × Fin (n + 1)

variable {C : ℕ → Finset MeasSet}

private def hole (i : Rows C) := tile i.2.1.val

private structure System (C : ℕ → Finset MeasSet) where
  piece : Rows C → Set Space
  clop : ∀ i, IsClopen (piece i)
  unbounded : ∀ N : ℕ, ∃ i : Rows C, N ≤ i.1 ∧ (piece i).Nonempty
  sparse : ∀ i j : Rows C, (piece i).Nonempty → (piece j).Nonempty → i.1 = j.1 → i = j
  avoid : ∀ i j : Rows C, i.1 < j.1 → (piece j).Nonempty → Disjoint (piece i) (hole j)

private def Apart (A B : System C) :=
  ∃ N : ℕ, ∀ i : Rows C, N ≤ i.1 → Disjoint (A.piece i) (B.piece i)

private structure Family (C : ℕ → Finset MeasSet) where
  systems : Set (System C)
  sep : systems.Pairwise Apart
  hits : ∀ A : System C, ∃ B ∈ systems, ¬ Apart A B

private theorem maximal_family (C : ℕ → Finset MeasSet) : Nonempty (Family C) := by
  classical
  obtain ⟨F, hf, hm⟩ := zorn_subset {F : Set (System C) | F.Pairwise Apart}
    (fun c hc hch ↦ by
      refine ⟨⋃₀ c, ?_, fun A ha ↦ subset_sUnion_of_mem ha⟩
      rintro A ha B hb hne
      obtain ⟨S, hs, has⟩ := mem_sUnion.mp ha
      obtain ⟨T, ht, hbt⟩ := mem_sUnion.mp hb
      rcases hch.total hs ht with h | h
      · exact (hc ht : T.Pairwise Apart) (h has) hbt hne
      exact (hc hs : S.Pairwise Apart) has (h hbt) hne)
  refine ⟨F, hf, fun A ↦ ?_⟩
  by_contra! h
  have hi : (insert A F).Pairwise Apart := by
    rintro B (rfl | hb) D (rfl | hd) hne
    · contradiction
    · exact h D hd
    · obtain ⟨N, hn⟩ := h B hb
      exact ⟨N, fun i hi ↦ (hn i hi).symm⟩
    exact (hf : F.Pairwise Apart) hb hd hne
  have ha : A ∈ F := hm hi (subset_insert _ _) (mem_insert _ _)
  obtain ⟨N, hn⟩ := h A ha
  obtain ⟨i, hi, x, hx⟩ := A.unbounded N
  exact disjoint_left.mp (hn i hi) hx hx

private inductive Point (F : Family C)
  | row : Rows C → Space → Point F
  | tip : F.systems → Point F

open Point

variable {F : Family C}

private instance (F : Family C) : TopologicalSpace (Point F) where
  IsOpen U := (∀ i, IsOpen (row i ⁻¹' U)) ∧
    ∀ A : F.systems, tip A ∈ U → ∃ N : ℕ, ∀ i : Rows C, N ≤ i.1 → A.val.piece i ⊆ row i ⁻¹' U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun A ha ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 A ha.1
    obtain ⟨n, hn⟩ := hv.2 A ha.2
    exact ⟨max m n, fun i hi _ hx ↦
      ⟨hm i ((le_max_left _ _).trans hi) hx, hn i ((le_max_right _ _).trans hi) hx⟩⟩
  isOpen_sUnion 𝒮 hs := by
    refine ⟨fun i ↦ ?_, fun A ha ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_iUnion fun U ↦ isOpen_iUnion fun hu ↦ (hs U hu).1 i
    obtain ⟨U, hu, hau⟩ := mem_sUnion.mp ha
    obtain ⟨m, hm⟩ := (hs U hu).2 A hau
    exact ⟨m, fun i hi _ hx ↦ mem_sUnion.mpr ⟨U, hu, hm i hi hx⟩⟩

private theorem row_open {U : Set (Point F)} (h : IsOpen U) (i : Rows C) :
    IsOpen (row i ⁻¹' U) := h.1 i

private theorem tip_open {U : Set (Point F)} (h : IsOpen U) (A : F.systems) (ha : tip A ∈ U) :
    ∃ N : ℕ, ∀ i : Rows C, N ≤ i.1 → A.val.piece i ⊆ row i ⁻¹' U := h.2 A ha

private theorem row_cont (i : Rows C) : Continuous (row (F := F) i) :=
  continuous_def.mpr fun _ h ↦ row_open h i

private theorem row_clop {U : Set Space} (hu : IsClopen U) (i : Rows C) :
    IsClopen (row (F := F) i '' U) := by
  have h (j : Rows C) : IsClopen (row j ⁻¹' (row (F := F) i '' U)) := by
    by_cases he : i = j
    · subst j
      rw [show row i ⁻¹' (row (F := F) i '' U) = U from by ext; simp]
      exact hu
    rw [show row j ⁻¹' (row (F := F) i '' U) = ∅ from by ext; simp [he]]
    exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ⟨fun j ↦ (h j).compl.isOpen, fun A _ ↦ ?_⟩,
    ⟨fun j ↦ (h j).isOpen, ?_⟩⟩
  · refine ⟨i.1 + 1, fun j hj _ _ ↦ ?_⟩
    have he : i ≠ j := by rintro rfl; omega
    simp [he]
  simp

private def tail (A : F.systems) (n : ℕ) : Set (Point F) :=
  {z | match z with
    | row i x => n ≤ i.1 ∧ x ∈ A.val.piece i
    | tip B => B = A}

private theorem row_tail {A : F.systems} {n : ℕ} {i : Rows C} {x : Space} :
    row i x ∈ tail A n ↔ n ≤ i.1 ∧ x ∈ A.val.piece i := Iff.rfl

private theorem tip_tail {A B : F.systems} {n : ℕ} : tip B ∈ tail A n ↔ B = A := Iff.rfl

private theorem tail_clop (A : F.systems) (n : ℕ) : IsClopen (tail A n) := by
  have h (i : Rows C) : IsClopen (row i ⁻¹' tail A n) := by
    by_cases hi : n ≤ i.1
    · rw [show row i ⁻¹' tail A n = A.val.piece i from by ext; simp [row_tail, hi]]
      exact A.val.clop i
    rw [show row i ⁻¹' tail A n = ∅ from by ext; simp [row_tail, hi]]
    exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ⟨fun i ↦ (h i).compl.isOpen, fun B hb ↦ ?_⟩,
    ⟨fun i ↦ (h i).isOpen, fun B hb ↦ ?_⟩⟩
  · obtain ⟨m, hm⟩ := F.sep B.property A.property
      (show B.val ≠ A.val from fun he ↦ hb (tip_tail.mpr (Subtype.ext he)))
    exact ⟨m, fun i hi x hx hx' ↦ disjoint_left.mp (hm i hi) hx (row_tail.mp hx').2⟩
  rw [tip_tail] at hb
  subst B
  exact ⟨n, fun i hi x hx ↦ row_tail.mpr ⟨hi, hx⟩⟩

private theorem t35 (F : Family C) : T35Space (Point F) := by
  have : T1Space (Point F) := by
    refine ⟨fun z ↦ isOpen_compl_iff.mp ⟨fun i ↦ ?_, fun A ha ↦ ?_⟩⟩
    · cases z with
      | tip B =>
        rw [show row i ⁻¹' ({tip B} : Set (Point F))ᶜ = Set.univ from by ext; simp]
        exact isOpen_univ
      | row j x =>
        by_cases he : i = j
        · subst j
          rw [show row i ⁻¹' ({row i x} : Set (Point F))ᶜ = {x}ᶜ from by ext; simp]
          exact isClosed_singleton.isOpen_compl
        rw [show row i ⁻¹' ({row j x} : Set (Point F))ᶜ = Set.univ from by ext; simp [he]]
        exact isOpen_univ
    cases z with
    | tip B => exact ⟨0, fun _ _ _ _ ↦ by simp⟩
    | row j x =>
      refine ⟨j.1 + 1, fun i hi _ _ ↦ ?_⟩
      have he : i ≠ j := by rintro rfl; omega
      simp [he]
  have : ZeroDimensionalSpace (Point F) := by
    refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
    rintro (⟨i, x⟩ | A) U hx hu
    · obtain ⟨V, ⟨a, rfl⟩, hv, hsub⟩ := isTopologicalBasis_clopen.isOpen_iff.mp (row_open hu i) x hx
      exact ⟨_, row_clop (isClopen_clopen a) i, mem_image_of_mem _ hv,
        image_subset_iff.mpr hsub⟩
    obtain ⟨n, hn⟩ := tip_open hu A hx
    refine ⟨_, tail_clop A n, tip_tail.mpr rfl, ?_⟩
    rintro (⟨i, x⟩ | B) h
    · exact hn i (row_tail.mp h).1 (row_tail.mp h).2
    rw [tip_tail] at h
    rwa [h]
  constructor

private theorem meets_row {U : Set (Point F)} (hu : IsOpen U) (he : U.Nonempty) :
    ∃ i : Rows C, (row i ⁻¹' U).Nonempty := by
  obtain ⟨⟨i, x⟩ | A, h⟩ := he
  · exact ⟨i, x, h⟩
  obtain ⟨m, hm⟩ := tip_open hu A h
  obtain ⟨i, hi, x, hx⟩ := A.val.unbounded m
  exact ⟨i, x, hm i hi hx⟩

private theorem ccc (F : Family C) : topCellularity (Point F) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, ho, hd, rfl⟩
  refine mk_le_aleph0_iff.mpr (show 𝒰.Countable from ?_)
  let S (i : Rows C) := {U ∈ 𝒰 | (row i ⁻¹' U).Nonempty}
  suffices h : ∀ i, (S i).Countable by
    refine (countable_iUnion h).mono fun U hu ↦ ?_
    obtain ⟨i, hi⟩ := meets_row (ho U hu).1 (ho U hu).2
    exact mem_iUnion.mpr ⟨i, hu, hi⟩
  intro i
  let f (U : Set (Point F)) := row i ⁻¹' U
  have hc : (f '' S i).Countable := by
    apply countableChainCondition
    · rintro _ ⟨U, ⟨hu, he⟩, rfl⟩
      exact ⟨row_open (ho U hu).1 i, he⟩
    rintro _ ⟨U, ⟨hu, _⟩, rfl⟩ _ ⟨V, ⟨hv, _⟩, rfl⟩ hne
    exact (hd hu hv (ne_of_apply_ne f hne)).preimage _
  refine countable_of_injective_of_countable_image (f := f) ?_ hc
  intro U hu V hv he
  obtain ⟨x, hx⟩ := hu.2
  by_contra hn
  exact disjoint_left.mp (hd hu.1 hv.1 hn) (show row i x ∈ U from hx)
    (show x ∈ f V from he ▸ (show x ∈ f U from hx))

private theorem small_subtract (S T : MeasSet) (h : μ T.val < μ S.val) :
    ∃ W : Set Space, IsClopen W ∧ W.Nonempty ∧ W ⊆ tile S ∧ Disjoint W (tile T) := by
  let a := MeasureAlg.mk S S.property
  let b := MeasureAlg.mk T T.property
  have hn : MeasureAlg.inf a (MeasureAlg.compl b) ≠ MeasureAlg.bot := by
    rw [ne_eq, ← MeasureAlg.le_iff_inf_compl_eq_bot,
      MeasureAlg.le_iff_measure_diff_eq_zero S.property T.property]
    intro hz
    have hu : S.val ⊆ T.val ∪ (S.val \ T.val) := by grind
    exact h.not_ge (((measure_mono hu).trans (measure_union_le _ _)).trans (by rw [hz, add_zero]))
  obtain ⟨y, hy⟩ := exists_mem_clopen hn
  rw [clopen_inf, clopen_compl] at hy
  exact ⟨clopen a ∩ (clopen b)ᶜ, (isClopen_clopen a).inter (isClopen_clopen b).compl,
    ⟨y, hy⟩, inter_subset_left, disjoint_left.mpr fun _ hx ht ↦ hx.2 ht⟩

private theorem inside_tile {U : Set Space} (hu : IsOpen U) (he : U.Nonempty) :
    ∃ S : MeasSet, 0 < μ S.val ∧ tile S ⊆ U := by
  obtain ⟨x, hx⟩ := he
  obtain ⟨_, ⟨a, rfl⟩, ha, hs⟩ := isTopologicalBasis_clopen.isOpen_iff.mp hu x hx
  refine ⟨Quotient.out a, pos_iff_ne_zero.mpr ?_, ?_⟩
  · intro hz
    have he := (MeasureAlg.val_eq_zero_iff a).mp (by
      rw [MeasureAlg.val, show μ (MeasureAlg.rep a) = 0 from hz]; simp)
    rw [he, clopen_bot] at ha
    exact ha
  change clopen (MeasureAlg.mk (MeasureAlg.rep a) _) ⊆ U
  rwa [MeasureAlg.mk_rep]

private theorem high_row (f : C(Point F, ℝ)) (hu : ¬BddAbove (range f)) (n N : ℕ) :
    ∃ (i : Rows C) (S : MeasSet), N ≤ i.1 ∧ 0 < μ S.val ∧
      ∀ x ∈ tile S, (n : ℝ) < f (row i x) := by
  have hbound (i : Rows C) : BddAbove (range (f ∘ row i)) :=
    (isCompact_range (f.continuous.comp (row_cont _))).bddAbove
  choose b hb using hbound
  let r : (Σ m : Fin N, ↥(C m) × Fin (m.val + 1)) → Rows C := fun j ↦ ⟨j.1.val, j.2⟩
  obtain ⟨R, hr⟩ := (finite_range (b ∘ r)).bddAbove
  have hne : {z | max R (n : ℝ) < f z}.Nonempty := by
    by_contra hn
    exact hu ⟨max R n, by rintro _ ⟨z, rfl⟩; exact le_of_not_gt fun h ↦ hn ⟨z, h⟩⟩
  obtain ⟨i, x, hx⟩ := meets_row (isOpen_lt continuous_const f.continuous) hne
  obtain ⟨hrx, hnx⟩ := max_lt_iff.mp (show max R (n : ℝ) < f (row i x) from hx)
  have hi : N ≤ i.1 := by
    by_contra! h
    exact hrx.not_ge ((hb i (mem_range_self x)).trans (hr
      (mem_range_self (f := b ∘ r) ⟨⟨i.1, h⟩, i.2⟩)))
  obtain ⟨S, hs, hsub⟩ := inside_tile (isOpen_lt continuous_const
    (f.continuous.comp (row_cont i))) ⟨x, hnx⟩
  exact ⟨i, S, hi, hs, fun _ hy ↦ hsub hy⟩

private noncomputable def budget (n : ℕ) : ℝ≥0∞ := (2⁻¹ : ℝ≥0∞) ^ n

private theorem high_system (hC : ∀ n, ∀ S ∈ C n, μ S.val < budget n)
    (f : C(Point F, ℝ)) (hu : ¬BddAbove (range f)) :
    ∃ A : System C, ∀ r : ℝ, ∃ N : ℕ, ∀ i : Rows C, N ≤ i.1 →
      ∀ x ∈ A.piece i, r < f (row i x) := by
  classical
  choose i S hi hs hlarge using high_row f hu
  have ht := ENNReal.tendsto_sum_nat_add budget (show ∑' m, budget m ≠ ∞ from by
    unfold budget; rw [ENNReal.tsum_geometric_two]; simp)
  have step (n m : ℕ) : ∃ l : ℕ, (i n m).1 < l ∧ ∑' k, budget (k + l) < μ (S n m).val :=
    ((eventually_gt_atTop (i n m).1).and (ht.eventually (gt_mem_nhds (hs n m)))).exists
  choose L hl hsum using step
  let a : ℕ → ℕ := Nat.rec 0 L
  let t (n : ℕ) := i n (a n)
  have hm : StrictMono fun n ↦ (t n).1 :=
    strictMono_nat_of_lt_succ fun n ↦ (hl n (a n)).trans_le (hi (n + 1) (a (n + 1)))
  let B (n : ℕ) := (t n).2.1.val
  have piece (n : ℕ) : ∃ W : Set Space, IsClopen W ∧ W.Nonempty ∧
      (∀ x ∈ W, (n : ℝ) < f (row (t n) x)) ∧ ∀ m, n < m → Disjoint W (hole (t m)) := by
    let D : MeasSet := ⟨⋃ k, (B (n + 1 + k)).val, MeasurableSet.iUnion fun k ↦ (B _).property⟩
    have hD : μ D.val < μ (S n (a n)).val := by
      refine ((measure_iUnion_le _).trans (tsum_le_tsum ?_)).trans_lt (hsum n (a n))
      intro k
      refine (hC _ _ (t (n + 1 + k)).2.1.property).le.trans ?_
      apply pow_le_pow_right_of_le_one' (ENNReal.inv_le_one.mpr ENNReal.one_lt_two.le)
      have hlow : L n (a n) ≤ (t (n + 1)).1 := hi _ _
      have hgap : (t (n + 1)).1 + k ≤ (t (n + 1 + k)).1 := by
        induction k with
        | zero => simp
        | succ k hk =>
          have hlt := hm (Nat.lt_succ_self (n + 1 + k))
          dsimp only at hlt
          exact Nat.succ_le_of_lt (lt_of_le_of_lt hk hlt)
      omega
    obtain ⟨W, hw, he, hsub, hdis⟩ := small_subtract _ D hD
    refine ⟨W, hw, he, fun _ hx ↦ hlarge _ _ _ (hsub hx), fun m hnm ↦ ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
    exact hdis.mono_right (tile_mono (subset_iUnion (fun k ↦ (B (n + 1 + k)).val) k))
  choose W hw he hh hd using piece
  let P (j : Rows C) : Set Space := {x | ∃ n, t n = j ∧ x ∈ W n}
  have ppt (n : ℕ) : P (t n) = W n := by
    ext x
    refine ⟨fun ⟨m, h, hx⟩ ↦ ?_, fun hx ↦ ⟨n, rfl, hx⟩⟩
    rwa [← hm.injective (show (t m).1 = (t n).1 from congrArg Sigma.fst h)]
  have hp (j : Rows C) : IsClopen (P j) := by
    by_cases h : j ∈ range t
    · obtain ⟨n, rfl⟩ := h
      rw [ppt]
      exact hw n
    rw [show P j = ∅ from eq_empty_of_forall_notMem fun _ ⟨n, h', _⟩ ↦ h ⟨n, h'⟩]
    exact isClopen_empty
  have hne (N : ℕ) : ∃ j : Rows C, N ≤ j.1 ∧ (P j).Nonempty :=
    ⟨t N, hm.id_le N, by rw [ppt]; exact he N⟩
  have hsp (j k : Rows C) (hj : (P j).Nonempty) (hk : (P k).Nonempty)
      (heq : j.1 = k.1) : j = k := by
    obtain ⟨_, n, rfl, _⟩ := hj
    obtain ⟨_, m, rfl, _⟩ := hk
    exact congrArg t (hm.injective heq)
  have hav (j k : Rows C) (hjk : j.1 < k.1) (hk : (P k).Nonempty) :
      Disjoint (P j) (hole k) := by
    obtain ⟨_, m, rfl, _⟩ := hk
    exact disjoint_left.mpr fun _ ⟨n, hj, hx⟩ hy ↦ disjoint_left.mp
      (hd n m (hm.lt_iff_lt.mp (by rwa [hj]))) hx hy
  refine ⟨⟨P, hp, hne, hsp, hav⟩, fun r ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt r
  refine ⟨(t n).1, ?_⟩
  rintro _ hj x ⟨m, rfl, hx⟩
  exact (hn.trans_le (Nat.cast_le.mpr (hm.le_iff_le.mp hj))).trans (hh m x hx)

private theorem pseudo (hC : ∀ n, ∀ S ∈ C n, μ S.val < budget n) (F : Family C) :
    PseudocompactSpace (Point F) := by
  have hb (f : C(Point F, ℝ)) : BddAbove (range f) := by
    by_contra h
    obtain ⟨A, ha⟩ := high_system hC f h
    obtain ⟨B, hB, hn⟩ := F.hits A
    let r := f (tip ⟨B, hB⟩) + 1
    obtain ⟨m, hm⟩ := ha r
    obtain ⟨n, ht⟩ := tip_open (isOpen_lt f.continuous (continuous_const (y := r)))
      ⟨B, hB⟩ (lt_add_one _)
    refine hn ⟨max m n, fun i hi ↦ disjoint_left.mpr fun x hx hy ↦ ?_⟩
    exact (hm i ((le_max_left _ _).trans hi) x hx).not_ge
      (show f (row i x) < r from ht i ((le_max_right _ _).trans hi) hy).le
  refine ⟨fun f ↦ ⟨hb f, ?_⟩⟩
  obtain ⟨r, hr⟩ := hb (-f)
  refine ⟨-r, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (show -f x ≤ r from hr (mem_range_self x))

private def level : Point F → ℕ
  | row i _ => i.1
  | tip _ => 0

private def loc (p : Space) : Point F → Space
  | row _ x => x
  | tip _ => p

private def rowsCover (F : Family C) : Set (Set (Point F)) :=
  {U | (∃ i : Rows C, U = range (row i)) ∨ ∃ A : F.systems, U = tail A 0}

private theorem missed_row (p : Space)
    (hc : ∀ n : ℕ, ∀ x : Fin (n + 1) → Space, ∃ S ∈ C n, ∀ k, x k ∈ tile S)
    {D : Set (Point F)} (hd : D.Finite) :
    ∃ i : Rows C, Disjoint (range (row i)) (starSet D (rowsCover F)) := by
  classical
  let := hd.fintype
  obtain ⟨m, hm⟩ := (finite_range (fun u : D ↦ level u.val)).bddAbove
  let n := max m (Fintype.card D) + 1
  have hlev (z : Point F) (hz : z ∈ D) : level z < n :=
    lt_of_le_of_lt (hm (mem_range_self (f := fun u : D ↦ level u.val) ⟨z, hz⟩)) (by unfold n; omega)
  have hcard : Fintype.card D < n + 1 := by unfold n; omega
  obtain ⟨e⟩ : Nonempty (D ↪ Fin (n + 1)) :=
    Function.Embedding.nonempty_of_card_le (by rw [Fintype.card_fin]; exact hcard.le)
  obtain ⟨S, hs, hS⟩ := hc n (Function.extend e (fun u ↦ loc p u.val) (fun _ ↦ p))
  let r (j : Fin (n + 1)) : Rows C := ⟨n, ⟨S, hs⟩, j⟩
  have ht (z : Point F) (hz : z ∈ D) : loc p z ∈ tile S := by
    have h := hS (e ⟨z, hz⟩)
    rwa [e.injective.extend_apply] at h
  have hmiss : ∃ j, ∀ A : F.systems, tip A ∈ D → ¬(A.val.piece (r j)).Nonempty := by
    by_contra! hn
    choose A ha hp using hn
    let f (j : Fin (n + 1)) : D := ⟨tip (A j), ha j⟩
    have hf : Injective f := by
      intro j k he
      have he' : A j = A k := Point.tip.inj (congrArg Subtype.val he)
      have h := hp k
      rw [← he'] at h
      have hh := (A j).val.sparse _ _ (hp j) h rfl
      simpa [r] using hh
    exact hcard.not_ge (by simpa using Fintype.card_le_of_injective f hf)
  obtain ⟨j, hj⟩ := hmiss
  refine ⟨r j, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, rfl⟩ hstar
  obtain ⟨U, ⟨hU, z, hz, hzU⟩, hx⟩ := mem_sUnion.mp hstar
  rcases hU with ⟨i, rfl⟩ | ⟨A, rfl⟩
  · obtain ⟨y, hy⟩ := hx
    cases hy
    obtain ⟨w, rfl⟩ := hzU
    exact (lt_irrefl n) (hlev _ hz)
  have hne : (A.val.piece (r j)).Nonempty := ⟨x, (row_tail.mp hx).2⟩
  cases z with
  | row i y =>
    exact disjoint_left.mp (A.val.avoid i (r j) (hlev _ hz) hne) (row_tail.mp hzU).2 (ht _ hz)
  | tip B =>
    rw [tip_tail] at hzU
    subst B
    exact hj A hz hne

private theorem not_two (F : Family C) (p : Space)
    (hp : ∀ n, ∀ S ∈ C n, p ∈ tile S)
    (hc : ∀ n : ℕ, ∀ x : Fin (n + 1) → Space, ∃ S ∈ C n, ∀ k, x k ∈ tile S) :
    ¬ IsTwoStarCompact (Point F) := by
  have hopen : ∀ U ∈ rowsCover F, IsOpen U := by
    rintro _ (⟨i, rfl⟩ | ⟨A, rfl⟩)
    · simpa using (row_clop (F := F) isClopen_univ i).isOpen
    exact (tail_clop A 0).isOpen
  have hcover : ⋃₀ rowsCover F = Set.univ := by
    apply eq_univ_of_forall
    rintro (⟨i, x⟩ | A)
    · exact mem_sUnion.mpr ⟨_, Or.inl ⟨i, rfl⟩, mem_range_self x⟩
    exact mem_sUnion.mpr ⟨_, Or.inr ⟨A, rfl⟩, tip_tail.mpr rfl⟩
  intro h
  obtain ⟨D, hd, hD⟩ := h _ hopen hcover
  obtain ⟨i, hi⟩ := missed_row p hc hd
  obtain ⟨U, ⟨hU, z, hz, hzU⟩, hx⟩ := mem_sUnion.mp
    (show row i p ∈ starSet (starSet D (rowsCover F)) (rowsCover F) from by rw [hD]; trivial)
  rcases hU with ⟨j, rfl⟩ | ⟨A, rfl⟩
  · obtain ⟨x, hx⟩ := hx
    cases hx
    exact disjoint_left.mp hi hzU hz
  obtain ⟨j, hj, he⟩ := A.val.unbounded (i.1 + 1)
  exact disjoint_left.mp (A.val.avoid i j hj he) (row_tail.mp hx).2 (hp _ _ j.2.1.property)

/-- A ccc pseudocompact Tychonoff space need not be 2-starcompact. -/
public theorem op4103 : BonanzingaMatveevCccPseudocompactNotTwoStarcompact := by
  obtain ⟨p⟩ := MeasureAlgebraStoneSpace.nonempty
  choose C hC hc using fun n ↦ finite_tiles p n
    (ε := budget n) (pos_iff_ne_zero.mpr (pow_ne_zero _ (by simp)))
  obtain ⟨F⟩ := maximal_family C
  exact ⟨Point F, inferInstance, t35 F, ccc F, pseudo (fun n _ hs ↦ (hC n _ hs).1) F,
    not_two F p (fun n _ hs ↦ (hC n _ hs).2) hc⟩

end TopologyByExample.OpenProblems.Resolved.TwoStars
