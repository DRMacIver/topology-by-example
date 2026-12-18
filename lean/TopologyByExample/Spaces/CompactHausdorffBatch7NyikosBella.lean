/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import Mathlib.Tactic.TypeStar

/-!
# Batch 7 Parcel B (Part 3): Nyikos–Bella `CH` radial scattered separable compactum

Under the continuum hypothesis (`𝔠 = ℵ₁`), this file constructs a modified Franklin–Rajagopalan
compactification `NyikosBellaChRadial.Space hCH` (`OnePoint (ℕ ⊕ OmegaOne)`) resolving all six
frontier triples of Cluster 5 (`#31–#33, #40–#42`) and the scattered radial separable cell
`Sep ∧ Sc ∧ ¬hSep ∧ ¬t≤ω ∧ Rad ∧ ¬T₅*`.

By transfinite recursion on `α : OmegaOne` using a `CH`-enumeration `E : OmegaOne → Set ℕ`, we
simultaneously construct a strictly almost-increasing `ω₁`-cotower `C : OmegaOne → Set ℕ` and
auxiliary almost-disjoint sets `R : OmegaOne → Set ℕ` such that:
* `(C α ∩ R β).Finite` for all `α, β : OmegaOne`;
* every finite union `C α ∪ ⋃ γ ∈ F, R γ` is co-infinite;
* whenever a subset `S ⊆ ℕ` has `(S \ C α).Infinite` for all `α : OmegaOne`, there is an infinite
  subset `R' ⊆ S` almost disjoint from every `C α` (hence converging to `∞` in `OnePoint L`).

With the Franklin–Rajagopalan locally compact topology on `L := ℕ ⊕ OmegaOne`, every point of `L`
is first countable, and at `∞` every subset of `ℕ` accumulating at `∞` contains an `ω`-sequence
converging to `∞` while every subset of `OmegaOne` accumulating at `∞` is cofinal and gives an
`ω₁`-sequence converging to `∞`. Thus `OnePoint L` is radial, scattered, separable,
zero-dimensional, compact Hausdorff, not countably tight, not hereditarily separable, and
(by `ch_compact_t2_separable_completelyNormal_countablyTight`) not completely normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

namespace TopologyByExample

namespace NyikosBellaChRadial

/-! ### Part 1: Recursive `CH` construction of the cotower `C` and witnesses `R` -/

/-- Pick two strictly increasing interleaving sequences `a, b : ℕ → ℕ` such that
`a m, b m ∈ S m` for every `m : ℕ`, given that each `S m` is infinite. -/
private theorem exists_interleaving_seqs (S : ℕ → Set ℕ) (hS : ∀ m, (S m).Infinite) :
    ∃ a b : ℕ → ℕ,
      StrictMono a ∧ StrictMono b ∧ Disjoint (range a) (range b) ∧
      (∀ m, a m ∈ S m) ∧ (∀ m, b m ∈ S m) := by
  classical
  have hgt : ∀ (m k : ℕ), ∃ n ∈ S m, k < n := fun m k ↦
    (hS m).exists_gt k
  let step : ℕ → ℕ × ℕ → ℕ × ℕ := fun m prev ↦
    let a := Classical.choose (hgt (m + 1) prev.2)
    let b := Classical.choose (hgt (m + 1) a)
    (a, b)
  let base : ℕ × ℕ :=
    let a0 := Classical.choose (hgt 0 0)
    let b0 := Classical.choose (hgt 0 a0)
    (a0, b0)
  let p : ℕ → ℕ × ℕ := Nat.rec base step
  have hp_lt : ∀ m, (p m).1 < (p m).2 := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 (Classical.choose (hgt 0 0)))).2
    | succ m =>
      exact (Classical.choose_spec (hgt (m + 1) (Classical.choose (hgt (m + 1) (p m).2)))).2
  have hp_step : ∀ m, (p m).2 < (p (m + 1)).1 := fun m ↦
    (Classical.choose_spec (hgt (m + 1) (p m).2)).2
  have ha_mem : ∀ m, (p m).1 ∈ S m := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 0)).1
    | succ m => exact (Classical.choose_spec (hgt (m + 1) (p m).2)).1
  have hb_mem : ∀ m, (p m).2 ∈ S m := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 (Classical.choose (hgt 0 0)))).1
    | succ m =>
      exact (Classical.choose_spec (hgt (m + 1) (Classical.choose (hgt (m + 1) (p m).2)))).1
  have ha_mono : StrictMono (fun m ↦ (p m).1) :=
    strictMono_nat_of_lt_succ fun m ↦ (hp_lt m).trans (hp_step m)
  have hb_mono : StrictMono (fun m ↦ (p m).2) :=
    strictMono_nat_of_lt_succ fun m ↦ (hp_step m).trans (hp_lt (m + 1))
  have hdisj : Disjoint (range fun m ↦ (p m).1) (range fun m ↦ (p m).2) := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    dsimp only at hj
    rcases lt_trichotomy i j with hij | rfl | hji
    · have h1 : (p i).1 < (p j).1 := ha_mono hij
      have h2 : (p j).1 < (p j).2 := hp_lt j
      omega
    · exact (hp_lt i).ne hj.symm
    · have h1 : (p j).2 < (p (j + 1)).1 := hp_step j
      have h2 : (p (j + 1)).1 ≤ (p i).1 := ha_mono.monotone (Nat.succ_le_of_lt hji)
      omega
  exact ⟨fun m ↦ (p m).1, fun m ↦ (p m).2, ha_mono, hb_mono, hdisj, ha_mem, hb_mem⟩

/-- Given a countable almost-increasing chain `c` and a countable family `r` of sets on `ℕ` such
that every `c n ∩ r k` is finite and every `(⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)` is co-infinite,
there exist a set `C ⊆ ℕ` and an infinite complement witness `D₂ ⊆ Cᶜ` such that `C` almost
contains every `c n` with infinite difference, is almost disjoint from every `r k`, and `D₂` is
almost disjoint from every `r k`. -/
private theorem exists_cotower_step (c r : ℕ → Set ℕ)
    (hcr : ∀ n k, (c n ∩ r k).Finite)
    (hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) :
    ∃ C D₂ : Set ℕ,
      C.Infinite ∧ D₂.Infinite ∧ Disjoint C D₂ ∧
      (∀ n, (c n \ C).Finite) ∧ (∀ n, (C \ c n).Infinite) ∧
      (∀ k, (C ∩ r k).Finite) ∧ (∀ k, (D₂ ∩ r k).Finite) := by
  obtain ⟨a, b, ha_mono, hb_mono, hab_disj, ha_mem, hb_mem⟩ :=
    exists_interleaving_seqs (fun m ↦ ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ) hcoinf
  let D₁ : Set ℕ := range a
  let D₂ : Set ℕ := range b
  let C' : Set ℕ := ⋃ n : ℕ, c n \ ((⋃ k ≤ n, r k) ∪ (b '' {j : ℕ | j < n}))
  let C : Set ℕ := C' ∪ D₁
  have hD₁_inf : D₁.Infinite := infinite_range_of_injective ha_mono.injective
  have hD₂_inf : D₂.Infinite := infinite_range_of_injective hb_mono.injective
  have hD₁_c : ∀ n, (D₁ ∩ c n).Finite := fun n ↦ by
    refine ((Set.finite_lt_nat n).image a).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmc⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact ha_mem m (Or.inl (mem_iUnion₂.2 ⟨n, le_of_not_gt hlt, hmc⟩))
  have hD₁_r : ∀ k, (D₁ ∩ r k).Finite := fun k ↦ by
    refine ((Set.finite_lt_nat k).image a).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact ha_mem m (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  have hD₂_r : ∀ k, (D₂ ∩ r k).Finite := fun k ↦ by
    refine ((Set.finite_lt_nat k).image b).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact hb_mem m (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  have hCD₂_disj : Disjoint C D₂ := by
    rw [disjoint_left]
    rintro x (hxC' | hxD₁) ⟨m, rfl⟩
    · rcases mem_iUnion.1 hxC' with ⟨n, hnc, hnot⟩
      by_cases hnm : n ≤ m
      · exact hb_mem m (Or.inl (mem_iUnion₂.2 ⟨n, hnm, hnc⟩))
      · exact hnot (Or.inr ⟨m, lt_of_not_ge hnm, rfl⟩)
    · exact disjoint_left.1 hab_disj hxD₁ ⟨m, rfl⟩
  have hc_sub : ∀ n, (c n \ C).Finite := fun n ↦ by
    have hsub : c n \ C ⊆ (⋃ k ≤ n, c n ∩ r k) ∪ (b '' {j : ℕ | j < n}) := by
      intro x ⟨hxc, hxC⟩
      by_contra hnot
      apply hxC
      refine Or.inl (mem_iUnion.2 ⟨n, hxc, ?_⟩)
      rintro (hxR | hxb)
      · obtain ⟨k, hkn, hxk⟩ := mem_iUnion₂.1 hxR
        exact hnot (Or.inl (mem_iUnion₂.2 ⟨k, hkn, hxc, hxk⟩))
      · exact hnot (Or.inr hxb)
    exact (((finite_le_nat n).biUnion fun k _ ↦ hcr n k).union
      ((Set.finite_lt_nat n).image b)).subset hsub
  have hC_diff_c : ∀ n, (C \ c n).Infinite := fun n ↦
    (hD₁_inf.sdiff (hD₁_c n)).mono (s := D₁ \ (D₁ ∩ c n)) (t := C \ c n) fun x hx ↦
      ⟨Or.inr hx.1, fun hxc ↦ hx.2 ⟨hx.1, hxc⟩⟩
  have hC_r : ∀ k, (C ∩ r k).Finite := fun k ↦ by
    have hC'_r : (C' ∩ r k).Finite := by
      have hsub : C' ∩ r k ⊆ ⋃ n < k, c n ∩ r k := by
        rintro x ⟨hxC', hxr⟩
        rcases mem_iUnion.1 hxC' with ⟨n, hnc, hnot⟩
        have hnk : n < k := by
          by_contra hge
          exact hnot (Or.inl (mem_iUnion₂.2 ⟨k, le_of_not_gt hge, hxr⟩))
        exact mem_iUnion₂.2 ⟨n, hnk, hnc, hxr⟩
      exact ((Set.finite_lt_nat k).biUnion fun n _ ↦ hcr n k).subset hsub
    have hEq : C ∩ r k = (C' ∩ r k) ∪ (D₁ ∩ r k) := union_inter_distrib_right C' D₁ (r k)
    rw [hEq]
    exact hC'_r.union (hD₁_r k)
  exact ⟨C, D₂, hD₁_inf.mono subset_union_right, hD₂_inf, hCD₂_disj, hc_sub, hC_diff_c, hC_r, hD₂_r⟩

/-- Given a set `E ⊆ ℕ`, a set `C ⊆ ℕ`, and a countable family `r : ℕ → Set ℕ` such that
`E \ (C ∪ ⋃ k ≤ m, r k)` is infinite for every `m`, pick an infinite subset `R ⊆ E \ C` and a
disjoint infinite witness `V ⊆ (C ∪ R)ᶜ`, both almost disjoint from every `r k`. -/
private theorem exists_witness_step (E C : Set ℕ) (r : ℕ → Set ℕ)
    (hinf : ∀ m, (E \ (C ∪ ⋃ k ≤ m, r k)).Infinite) :
    ∃ R V : Set ℕ,
      R ⊆ E ∧ R.Infinite ∧ Disjoint R C ∧ V.Infinite ∧ Disjoint (C ∪ R) V ∧
      (∀ k, (R ∩ r k).Finite) ∧ (∀ k, (V ∩ r k).Finite) := by
  obtain ⟨u, v, hu_mono, hv_mono, huv_disj, hu_mem, hv_mem⟩ :=
    exists_interleaving_seqs (fun m ↦ E \ (C ∪ ⋃ k ≤ m, r k)) hinf
  refine ⟨range u, range v, ?_, infinite_range_of_injective hu_mono.injective, ?_,
    infinite_range_of_injective hv_mono.injective, ?_, ?_, ?_⟩
  · rintro _ ⟨m, rfl⟩; exact (hu_mem m).1
  · rw [disjoint_left]; rintro _ ⟨m, rfl⟩ hC; exact (hu_mem m).2 (Or.inl hC)
  · rw [disjoint_left]
    rintro x (hxC | hxR) ⟨m, rfl⟩
    · exact (hv_mem m).2 (Or.inl hxC)
    · exact disjoint_left.1 huv_disj hxR ⟨m, rfl⟩
  · intro k
    refine ((Set.finite_lt_nat k).image u).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact (hu_mem m).2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  · intro k
    refine ((Set.finite_lt_nat k).image v).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact (hv_mem m).2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))

/-- `CH`-enumeration of `Set ℕ` indexed by `OmegaOne`. -/
private theorem exists_surjective_setNat (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ E : OmegaOne → Set ℕ, Surjective E := by
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have hmk : #(Set ℕ) = #OmegaOne := by
    rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0, hCH, hΩ]
  obtain ⟨e⟩ := Cardinal.eq.1 hmk
  exact ⟨e.symm, e.symm.surjective⟩

/-- Data produced by the `CH` transfinite recursion: an `ω₁`-cotower `C` and almost-disjoint
witness sets `R` handling all subsets of `ℕ`. -/
structure CotowerData where
  /-- The `ω₁`-cotower on `ℕ`. -/
  C : OmegaOne → Set ℕ
  /-- The auxiliary almost-disjoint subsets of `ℕ`. -/
  R : OmegaOne → Set ℕ
  /-- Each `C α` is infinite. -/
  C_infinite : ∀ α, (C α).Infinite
  /-- Each `C α` is co-infinite. -/
  C_coinfinite : ∀ α, (C α)ᶜ.Infinite
  /-- Almost-increasingness: `α < β → (C α \ C β).Finite`. -/
  C_almostSubset : ∀ {α β}, α < β → (C α \ C β).Finite
  /-- Strict growth: `α < β → (C β \ C α).Infinite`. -/
  C_strict : ∀ {α β}, α < β → (C β \ C α).Infinite
  /-- Every `C α` is almost disjoint from every `R β`. -/
  C_inter_R_finite : ∀ α β, (C α ∩ R β).Finite
  /-- Every subset `S ⊆ ℕ` with `(S \ C α).Infinite` for all `α` contains an infinite subset
  almost disjoint from all `C α`. -/
  exists_ad_subset : ∀ S : Set ℕ, (∀ α, (S \ C α).Infinite) →
    ∃ R' ⊆ S, R'.Infinite ∧ ∀ α, (R' ∩ C α).Finite

open scoped Classical in
/-- Single recursive step for the cotower `C α`. -/
private def mkStageC (c r : ℕ → Set ℕ) : Set ℕ :=
  if h : (∀ n k, (c n ∩ r k).Finite) ∧
      (∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) then
    Classical.choose (exists_cotower_step c r h.1 h.2)
  else Set.univ

open scoped Classical in
/-- Single recursive step for the almost-disjoint witness `R α`. -/
private def mkStageR (E C : Set ℕ) (r : ℕ → Set ℕ) : Set ℕ :=
  if h : ∀ m, (E \ (C ∪ ⋃ k ≤ m, r k)).Infinite then
    Classical.choose (exists_witness_step E C r h)
  else ∅

/-- Single recursive stage building `(C α, R α)` from the target set `E` and enumerations
`c, r : ℕ → Set ℕ` of earlier cotower and witness sets. -/
private def mkStageStep (E : Set ℕ) (c r : ℕ → Set ℕ) : Set ℕ × Set ℕ :=
  let C := mkStageC c r
  (C, mkStageR E C r)

private theorem mkStageStep_fst {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hcr : ∀ n k, (c n ∩ r k).Finite)
    (hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) :
    (mkStageStep E c r).1 = Classical.choose (exists_cotower_step c r hcr hcoinf) := by
  dsimp only [mkStageStep, mkStageC]
  split_ifs with h
  · rfl
  · exact False.elim (h ⟨hcr, hcoinf⟩)

private theorem mkStageStep_snd_pos {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hE : ∀ m, (E \ ((mkStageStep E c r).1 ∪ ⋃ k ≤ m, r k)).Infinite) :
    (mkStageStep E c r).2 =
      Classical.choose (exists_witness_step E (mkStageStep E c r).1 r hE) := by
  dsimp only [mkStageStep, mkStageR] at hE ⊢
  split_ifs
  rfl

private theorem mkStageStep_snd_neg {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hE : ¬∀ m, (E \ ((mkStageStep E c r).1 ∪ ⋃ k ≤ m, r k)).Infinite) :
    (mkStageStep E c r).2 = ∅ := by
  dsimp only [mkStageStep, mkStageR] at hE ⊢
  split_ifs
  rfl

/-- Helper packaging the final `exists_ad_subset` witness property from the recursive invariant. -/
private theorem ad_subset_of_stage_inv {E C R : OmegaOne → Set ℕ} (hE : Surjective E)
    (hCR : ∀ α β, (C α ∩ R β).Finite)
    (hstage : ∀ α, (∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite) →
      R α ⊆ E α ∧ (R α).Infinite) :
    ∀ S : Set ℕ, (∀ α, (S \ C α).Infinite) →
      ∃ R' ⊆ S, R'.Infinite ∧ ∀ α, (R' ∩ C α).Finite := by
  intro S hS
  obtain ⟨α, hEα⟩ := hE S
  by_cases hall : ∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite
  · obtain ⟨hRE, hRinf⟩ := hstage α hall
    exact ⟨R α, hEα ▸ hRE, hRinf, fun β ↦ by rw [inter_comm]; exact hCR β α⟩
  · push Not at hall
    obtain ⟨F, hFfin⟩ := hall
    rw [hEα] at hFfin
    have hex : ∃ γ ∈ F, (S ∩ R γ.val).Infinite := by
      by_contra hnone
      push Not at hnone
      have hsub : S \ C α ⊆ (S \ (C α ∪ ⋃ γ ∈ F, R γ.val)) ∪ ⋃ γ ∈ F, (S ∩ R γ.val) := by
        intro x ⟨hxS, hxC⟩
        by_cases hxR : x ∈ ⋃ γ ∈ F, R γ.val
        · obtain ⟨γ, hγF, hxγ⟩ := mem_iUnion₂.1 hxR
          exact Or.inr (mem_iUnion₂.2 ⟨γ, hγF, hxS, hxγ⟩)
        · exact Or.inl ⟨hxS, fun h ↦ h.elim hxC hxR⟩
      exact hS α ((hFfin.union (F.finite_toSet.biUnion fun γ hγ ↦ hnone γ hγ)).subset hsub)
    obtain ⟨γ, _, hγinf⟩ := hex
    refine ⟨S ∩ R γ.val, inter_subset_left, hγinf, fun β ↦ ?_⟩
    exact (hCR β γ.val).subset fun x ⟨⟨_, hxR⟩, hxC⟩ ↦ ⟨hxC, hxR⟩

/-- Under `CH`, a `CotowerData` exists by transfinite recursion on `OmegaOne`. -/
theorem exists_cotowerData (hCH : Cardinal.continuum.{0} = aleph 1) :
    Nonempty CotowerData := by
  classical
  obtain ⟨E, hE⟩ := exists_surjective_setNat hCH
  let mkStage (α : OmegaOne) (f : ∀ β < α, Set ℕ × Set ℕ) : Set ℕ × Set ℕ :=
    have hIio_cnt : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    let enum : ℕ → Option (Iio α) :=
      if hne : Nonempty (Iio α) then
        fun n ↦ some (Classical.choose (exists_surjective_nat (Iio α)) n)
      else fun _ ↦ none
    let c : ℕ → Set ℕ := fun n ↦
      match enum n with | none => ∅ | some β => (f β.val (mem_Iio.1 β.property)).1
    let r : ℕ → Set ℕ := fun n ↦
      match enum n with | none => ∅ | some β => (f β.val (mem_Iio.1 β.property)).2
    mkStageStep (E α) c r
  let pair : OmegaOne → Set ℕ × Set ℕ := wellFounded_lt.fix mkStage
  have hpair_eq : ∀ α, pair α = mkStage α (fun β _ ↦ pair β) := wellFounded_lt.fix_eq mkStage
  let C : OmegaOne → Set ℕ := fun α ↦ (pair α).1
  let R : OmegaOne → Set ℕ := fun α ↦ (pair α).2
  -- Inductive invariant maintained up to stage `α`.
  have hinv : ∀ α : OmegaOne,
      (C α).Infinite ∧
      (∀ β < α, (C β \ C α).Finite ∧ (C α \ C β).Infinite) ∧
      (∀ β < α, (C α ∩ R β).Finite) ∧
      Disjoint (R α) (C α) ∧
      (∀ F : Finset (Iic α), ((C α ∪ ⋃ γ ∈ F, R γ.val)ᶜ).Infinite) ∧
      ((∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite) →
        R α ⊆ E α ∧ (R α).Infinite) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hIio_cnt : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      let enum : ℕ → Option (Iio α) :=
        if hne : Nonempty (Iio α) then
          fun n ↦ some (Classical.choose (exists_surjective_nat (Iio α)) n)
        else fun _ ↦ none
      let c : ℕ → Set ℕ := fun n ↦ match enum n with | none => ∅ | some β => C β.val
      let r : ℕ → Set ℕ := fun n ↦ match enum n with | none => ∅ | some β => R β.val
      have hpair_step : pair α = mkStageStep (E α) c r := hpair_eq α
      have henum_surj : ∀ β : Iio α, ∃ n, enum n = some β := fun β ↦ by
        have hne : Nonempty (Iio α) := ⟨β⟩
        simp only [enum, hne, ↓reduceDIte]
        obtain ⟨n, hn⟩ := Classical.choose_spec (exists_surjective_nat (Iio α)) β
        exact ⟨n, congrArg some hn⟩
      have hCR_prev : ∀ β < α, ∀ γ < α, (C β ∩ R γ).Finite := by
        intro β hβα γ hγα
        rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβα).2.2.1 γ hlt
        · rw [inter_comm, (ih γ hγα).2.2.2.1.inter_eq]; exact finite_empty
        · have hsub : C β ∩ R γ ⊆ C β \ C γ := fun x ⟨hxC, hxR⟩ ↦
            ⟨hxC, fun hxCγ ↦ disjoint_left.1 (ih γ hγα).2.2.2.1 hxR hxCγ⟩
          exact ((ih γ hγα).2.1 β hgt).1.subset hsub
      have hcr : ∀ n k, (c n ∩ r k).Finite := by
        intro n k
        dsimp only [c, r]
        cases h1 : enum n with
        | none => simp only [empty_subset, inf_of_le_left, finite_empty]
        | some β =>
          cases h2 : enum k with
          | none => simp only [empty_subset, inf_of_le_right, finite_empty]
          | some γ => exact hCR_prev β.val (mem_Iio.1 β.property) γ.val (mem_Iio.1 γ.property)
      have hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite := by
        intro m
        by_cases hne : Nonempty (Iio α)
        · let idxOf : ℕ → Iio α := fun n ↦ Classical.choose (exists_surjective_nat (Iio α)) n
          have hcn : ∀ n, c n = C (idxOf n).val := fun n ↦ by
            simp only [c, enum, hne, ↓reduceDIte, idxOf]
          have hrn : ∀ k, r k = R (idxOf k).val := fun k ↦ by
            simp only [r, enum, hne, ↓reduceDIte, idxOf]
          let Sfin : Finset (Iio α) := (Finset.Iic m).image idxOf
          have hSne : Sfin.Nonempty :=
            ⟨idxOf 0, Finset.mem_image_of_mem _ (Finset.mem_Iic.2 (Nat.zero_le m))⟩
          let βmax : Iio α := Sfin.max' hSne
          have hβmax_lt : βmax.val < α := mem_Iio.1 βmax.property
          let F : Finset (Iic βmax.val) :=
            Sfin.attach.image fun γ ↦
              ⟨γ.val.val, mem_Iic.2 (Finset.le_max' Sfin γ.val γ.property)⟩
          have hbase : ((C βmax.val ∪ ⋃ γ ∈ F, R γ.val)ᶜ).Infinite :=
            (ih βmax.val hβmax_lt).2.2.2.2.1 F
          have hdiff_fin : (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \
              (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)).Finite := by
            have hsub : ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \ (C βmax.val ∪ ⋃ γ ∈ F, R γ.val) ⊆
                ⋃ n ≤ m, (c n \ C βmax.val) := by
              intro x ⟨hxU, hxnot⟩
              rcases hxU with hxC | hxR
              · obtain ⟨n, hnm, hxn⟩ := mem_iUnion₂.1 hxC
                exact mem_iUnion₂.2 ⟨n, hnm, hxn, fun h ↦ hxnot (Or.inl h)⟩
              · obtain ⟨k, hkm, hxk⟩ := mem_iUnion₂.1 hxR
                rw [hrn k] at hxk
                exfalso
                apply hxnot
                refine Or.inr (mem_iUnion₂.2 ⟨⟨(idxOf k).val, mem_Iic.2
                  (Finset.le_max' Sfin (idxOf k)
                    (Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hkm)))⟩, ?_, hxk⟩)
                exact Finset.mem_image.2
                  ⟨⟨idxOf k, Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hkm)⟩,
                    Finset.mem_attach _ _, rfl⟩
            refine ((finite_le_nat m).biUnion fun n hn ↦ ?_).subset hsub
            rw [hcn n]
            have hle : (idxOf n).val ≤ βmax.val :=
              Finset.le_max' Sfin (idxOf n) (Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hn))
            rcases eq_or_lt_of_le hle with hEq | hlt
            · rw [hEq, Set.sdiff_self]; exact finite_empty
            · exact ((ih βmax.val hβmax_lt).2.1 (idxOf n).val hlt).1
          have hsub_compl : (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)ᶜ \
              (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \ (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)) ⊆
              ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ := fun x hx hxU ↦ hx.2 ⟨hxU, hx.1⟩
          exact (hbase.sdiff hdiff_fin).mono hsub_compl
        · have hempty : (⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k) = ∅ := by
            ext x
            simp only [c, r, enum, hne, ↓reduceDIte, mem_union, mem_iUnion, mem_empty_iff_false,
              exists_prop, and_false, exists_false, or_self]
          rw [hempty, compl_empty]
          exact infinite_univ
      have hC_eq_step : C α = (mkStageStep (E α) c r).1 := congrArg Prod.fst hpair_step
      have hR_eq_step : R α = (mkStageStep (E α) c r).2 := congrArg Prod.snd hpair_step
      have hC_def : C α = Classical.choose (exists_cotower_step c r hcr hcoinf) :=
        hC_eq_step.trans (mkStageStep_fst hcr hcoinf)
      have hC_spec := Classical.choose_spec (exists_cotower_step c r hcr hcoinf)
      obtain ⟨D₂, hCinf, hD₂inf, hCD₂, hc_sub, hC_diff, hC_r, hD₂_r⟩ := hC_spec
      rw [← hC_def] at hCinf hCD₂ hc_sub hC_diff hC_r
      have hC_prev : ∀ β < α, (C β \ C α).Finite ∧ (C α \ C β).Infinite := fun β hβα ↦ by
        obtain ⟨n, hn⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact ⟨(show c n = C β by simp [c, hn]) ▸ hc_sub n,
          (show c n = C β by simp [c, hn]) ▸ hC_diff n⟩
      have hC_Rprev : ∀ β < α, (C α ∩ R β).Finite := fun β hβα ↦ by
        obtain ⟨k, hk⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact (show r k = R β by simp [r, hk]) ▸ hC_r k
      have hD₂_Rprev : ∀ β < α, (D₂ ∩ R β).Finite := fun β hβα ↦ by
        obtain ⟨k, hk⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact (show r k = R β by simp [r, hk]) ▸ hD₂_r k
      by_cases hE_inf : ∀ m, (E α \ ((mkStageStep (E α) c r).1 ∪ ⋃ k ≤ m, r k)).Infinite
      · have hR_def : R α =
            Classical.choose (exists_witness_step (E α) (mkStageStep (E α) c r).1 r hE_inf) :=
          hR_eq_step.trans (mkStageStep_snd_pos hE_inf)
        obtain ⟨V, hRE, hRinf, hRC, hVinf, hCRV, hR_r, hV_r⟩ :=
          Classical.choose_spec (exists_witness_step (E α) (mkStageStep (E α) c r).1 r hE_inf)
        rw [← hR_def] at hRE hRinf hRC hCRV hR_r
        rw [← hC_eq_step] at hRC hCRV
        refine ⟨hCinf, hC_prev, hC_Rprev, hRC, ?_, fun _ ↦ ⟨hRE, hRinf⟩⟩
        intro F
        have hV_R : (V ∩ ⋃ γ ∈ F, R γ.val).Finite := by
          have hEq : V ∩ ⋃ γ ∈ F, R γ.val = ⋃ γ ∈ F, (V ∩ R γ.val) := inter_iUnion₂ _ _
          rw [hEq]
          refine F.finite_toSet.biUnion fun γ _ ↦ ?_
          rcases eq_or_lt_of_le (mem_Iic.1 γ.property) with hEq' | hlt
          · rw [hEq']
            have hdisj : Disjoint V (R α) := (hCRV.mono_left subset_union_right).symm
            rw [hdisj.inter_eq]; exact finite_empty
          · obtain ⟨k, hk⟩ := henum_surj ⟨γ.val, mem_Iio.2 hlt⟩
            have hrk : r k = R γ.val := by simp only [hk, r]
            exact hrk ▸ hV_r k
        refine (hVinf.sdiff hV_R).mono fun x hx hxU ↦ ?_
        rcases hxU with hxC | hxR
        · exact disjoint_left.1 hCRV (Or.inl hxC) hx.1
        · exact hx.2 ⟨hx.1, hxR⟩
      · have hR_def : R α = ∅ := hR_eq_step.trans (mkStageStep_snd_neg hE_inf)
        refine ⟨hCinf, hC_prev, hC_Rprev, by rw [hR_def]; exact empty_disjoint _, ?_, ?_⟩
        · intro F
          have hD₂_R : (D₂ ∩ ⋃ γ ∈ F, R γ.val).Finite := by
            have hEq : D₂ ∩ ⋃ γ ∈ F, R γ.val = ⋃ γ ∈ F, (D₂ ∩ R γ.val) := inter_iUnion₂ _ _
            rw [hEq]
            refine F.finite_toSet.biUnion fun γ _ ↦ ?_
            rcases eq_or_lt_of_le (mem_Iic.1 γ.property) with hEq' | hlt
            · rw [hEq', hR_def, inter_empty]; exact finite_empty
            · exact hD₂_Rprev γ.val hlt
          refine (hD₂inf.sdiff hD₂_R).mono fun x hx hxU ↦ ?_
          rcases hxU with hxC | hxR
          · exact disjoint_left.1 hCD₂ hxC hx.1
          · exact hx.2 ⟨hx.1, hxR⟩
        · intro hall
          exfalso; apply hE_inf; intro m; rw [← hC_eq_step]
          by_cases hne : Nonempty (Iio α)
          · let idxOf : ℕ → Iio α := fun n ↦ Classical.choose (exists_surjective_nat (Iio α)) n
            let F : Finset (Iio α) := (Finset.Iic m).image idxOf
            have hEq : (⋃ k ≤ m, r k) = ⋃ γ ∈ F, R γ.val := by
              ext x
              simp only [r, enum, hne, ↓reduceDIte, mem_iUnion, exists_prop, F, Finset.mem_image,
                Finset.mem_Iic, idxOf]
              exact ⟨fun ⟨k, hkm, hxk⟩ ↦ ⟨idxOf k, ⟨k, hkm, rfl⟩, hxk⟩,
                by rintro ⟨_, ⟨k, hkm, rfl⟩, hxk⟩; exact ⟨k, hkm, hxk⟩⟩
            rw [hEq]; exact hall F
          · rw [show (⋃ k ≤ m, r k) = ∅ by ext x; simp [r, enum, hne]]; simpa using hall ∅
  -- Package `CotowerData`.
  have hCR_all : ∀ α β, (C α ∩ R β).Finite := fun α β ↦ by
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact (hinv α).2.2.1 β hlt
    · rw [inter_comm, (hinv β).2.2.2.1.inter_eq]; exact finite_empty
    · have hsub : C α ∩ R β ⊆ C α \ C β := fun x ⟨hxC, hxR⟩ ↦
        ⟨hxC, fun hxCβ ↦ disjoint_left.1 (hinv β).2.2.2.1 hxR hxCβ⟩
      exact ((hinv β).2.1 α hgt).1.subset hsub
  exact ⟨⟨C, R, fun α ↦ (hinv α).1, fun α ↦ by simpa using (hinv α).2.2.2.2.1 ∅,
    fun h ↦ ((hinv _).2.1 _ h).1, fun h ↦ ((hinv _).2.1 _ h).2, hCR_all,
    ad_subset_of_stage_inv hE hCR_all fun α ↦ (hinv α).2.2.2.2.2⟩⟩

/-- Chosen `CotowerData` under `CH`. -/
def data (hCH : Cardinal.continuum.{0} = aleph 1) : CotowerData :=
  Classical.choice (exists_cotowerData hCH)

/-! ### Part 2: Locally compact Franklin–Rajagopalan-type space `LocalSpace D` -/

/-- The locally compact underlying space `ℕ ⊕ OmegaOne` built from a `CotowerData`. -/
def LocalSpace (_ : CotowerData) : Type := ℕ ⊕ OmegaOne

namespace LocalSpace

variable {D : CotowerData}

/-- Natural number point. -/
@[match_pattern] def nat (n : ℕ) : LocalSpace D := Sum.inl n

/-- Ordinal index point. -/
@[match_pattern] def idx (α : OmegaOne) : LocalSpace D := Sum.inr α

/-- Recursor for `LocalSpace D` matching `nat n` and `idx α`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : LocalSpace D → Sort*} (nat : ∀ n, C (nat n))
    (idx : ∀ α, C (idx α)) : ∀ x : LocalSpace D, C x
  | Sum.inl n => nat n
  | Sum.inr α => idx α

theorem nat_injective : Injective (nat : ℕ → LocalSpace D) := Sum.inl_injective
theorem idx_injective : Injective (idx : OmegaOne → LocalSpace D) := Sum.inr_injective
@[simp] theorem nat_inj {m n : ℕ} : (nat m : LocalSpace D) = nat n ↔ m = n := nat_injective.eq_iff
@[simp] theorem idx_inj {α β : OmegaOne} : (idx α : LocalSpace D) = idx β ↔ α = β :=
  idx_injective.eq_iff
@[simp] theorem nat_ne_idx (n : ℕ) (α : OmegaOne) : (nat n : LocalSpace D) ≠ idx α := nofun
@[simp] theorem idx_ne_nat (n : ℕ) (α : OmegaOne) : (idx α : LocalSpace D) ≠ nat n := nofun

/-- Lower cotower on `WithBot OmegaOne`. -/
def lowC (D : CotowerData) : WithBot OmegaOne → Set ℕ
  | ⊥ => ∅
  | (γ : OmegaOne) => D.C γ

@[simp] theorem lowC_bot : lowC D ⊥ = ∅ := rfl
@[simp] theorem lowC_coe (γ : OmegaOne) : lowC D γ = D.C γ := rfl

theorem lowC_almostSubset {g g' : WithBot OmegaOne} (h : g ≤ g') :
    (lowC D g \ lowC D g').Finite := by
  induction g with
  | bot => simp only [lowC_bot, empty_sdiff, finite_empty]
  | coe γ =>
    induction g' with
    | bot => exact absurd h (by simp)
    | coe δ =>
      rcases eq_or_lt_of_le (WithBot.coe_le_coe.1 h) with rfl | hlt
      · simp only [lowC_coe, _root_.sdiff_self, bot_eq_empty, finite_empty]
      · exact D.C_almostSubset hlt

theorem C_almostSubset_le {α β : OmegaOne} (h : α ≤ β) : (D.C α \ D.C β).Finite := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
  · exact D.C_almostSubset hlt

/-- Basic open-compact neighbourhood `B(g, α, F)` of `idx α`. -/
def basic (D : CotowerData) (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ) :
    Set (LocalSpace D) :=
  idx '' {β : OmegaOne | g < β ∧ β ≤ α} ∪ nat '' ((D.C α \ lowC D g) \ F)

@[simp] theorem idx_mem_basic {g : WithBot OmegaOne} {α β : OmegaOne} {F : Finset ℕ} :
    idx β ∈ basic D g α F ↔ g < β ∧ β ≤ α := by
  simp only [basic, mem_union, mem_image, mem_ofPred_eq, idx_inj, exists_eq_right, Set.mem_sdiff,
      SetLike.mem_coe, nat_ne_idx, and_false, exists_const, or_false]

@[simp] theorem nat_mem_basic {g : WithBot OmegaOne} {α : OmegaOne} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic D g α F ↔ n ∈ D.C α ∧ n ∉ lowC D g ∧ n ∉ F := by
  simp only [basic, mem_union, mem_image, mem_ofPred_eq, idx_ne_nat, and_false, exists_const,
      Set.mem_sdiff, SetLike.mem_coe, and_assoc, nat_inj, ↓existsAndEq, and_true, false_or]

theorem basic_anti {g : WithBot OmegaOne} {α : OmegaOne} {F F' : Finset ℕ} (h : F ⊆ F') :
    basic D g α F' ⊆ basic D g α F := by
  intro x hx
  cases x with
  | nat n =>
    simp only [nat_mem_basic] at hx ⊢
    exact ⟨hx.1, hx.2.1, fun hn ↦ hx.2.2 (h hn)⟩
  | idx β => simpa only [idx_mem_basic] using hx

theorem exists_basic_subset {g g' : WithBot OmegaOne} {α β : OmegaOne}
    (hg : g ≤ g') (hβα : β ≤ α) (F : Finset ℕ) :
    ∃ F' : Finset ℕ, F ⊆ F' ∧ basic D g' β F' ⊆ basic D g α F := by
  classical
  have hfin : ((D.C β \ D.C α) ∪ (lowC D g \ lowC D g')).Finite :=
    (C_almostSubset_le hβα).union (lowC_almostSubset hg)
  refine ⟨F ∪ hfin.toFinset, Finset.subset_union_left, fun x hx ↦ ?_⟩
  cases x with
  | nat n =>
    simp only [nat_mem_basic, Finset.mem_union, Set.Finite.mem_toFinset, mem_union, Set.mem_sdiff,
      not_or, not_and, not_not] at hx ⊢
    obtain ⟨hβ, hg', hF, h1, h2⟩ := hx
    exact ⟨h1 hβ, fun h ↦ hg' (h2 h), hF⟩
  | idx γ =>
    simp only [idx_mem_basic] at hx ⊢
    exact ⟨hg.trans_lt hx.1, hx.2.trans hβα⟩

/-- Neighbourhood filters for `LocalSpace D`. -/
def nhdsFilter (D : CotowerData) : LocalSpace D → Filter (LocalSpace D)
  | Sum.inl n => pure (nat n)
  | Sum.inr α => ⨅ (p : WithBot OmegaOne × Finset ℕ) (_ : p.1 < α), 𝓟 (basic D p.1 α p.2)

theorem hasBasis_nhdsFilter_idx (α : OmegaOne) :
    (nhdsFilter D (idx α)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic D p.1 α p.2 := by
  classical
  refine hasBasis_biInf_principal' (fun p hp q hq ↦ ?_) ⟨(⊥, ∅), WithBot.bot_lt_coe α⟩
  obtain ⟨F₁, -, h₁⟩ := exists_basic_subset (D := D) (le_max_left p.1 q.1) le_rfl p.2 (α := α)
  obtain ⟨F₂, -, h₂⟩ := exists_basic_subset (D := D) (le_max_right p.1 q.1) le_rfl q.2 (α := α)
  exact ⟨(max p.1 q.1, F₁ ∪ F₂), max_lt hp hq,
    (basic_anti Finset.subset_union_left).trans h₁, (basic_anti Finset.subset_union_right).trans h₂⟩

theorem basic_mem_nhdsFilter {g : WithBot OmegaOne} {α : OmegaOne} {F : Finset ℕ}
    {x : LocalSpace D} (hx : x ∈ basic D g α F) : basic D g α F ∈ nhdsFilter D x := by
  rcases x with n | β
  · exact mem_pure.2 hx
  · change idx β ∈ basic D g α F at hx
    rw [idx_mem_basic] at hx
    obtain ⟨F', -, hF'⟩ := exists_basic_subset (D := D) le_rfl hx.2 F (g := g)
    exact mem_of_superset ((hasBasis_nhdsFilter_idx β).mem_of_mem (i := (g, F')) hx.1) hF'

instance instTopologicalSpace (D : CotowerData) : TopologicalSpace (LocalSpace D) :=
  .mkOfNhds (nhdsFilter D)

theorem nhds_eq_nhdsFilter (x : LocalSpace D) : 𝓝 x = nhdsFilter D x := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun x ↦ ?_) fun x s hs ↦ ?_
  · rcases x with n | α
    · exact le_rfl
    · exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx α).mem_iff.1 hs
        exact hps (idx_mem_basic.2 ⟨hp, le_rfl⟩)
  · rcases x with n | α
    · exact eventually_pure.2 hs
    · obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx α).mem_iff.1 hs
      filter_upwards [(hasBasis_nhdsFilter_idx α).mem_of_mem hp] with y hy
      exact mem_of_superset (basic_mem_nhdsFilter hy) hps

theorem hasBasis_nhds_idx (α : OmegaOne) :
    (𝓝 (idx α : LocalSpace D)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic D p.1 α p.2 := by
  rw [nhds_eq_nhdsFilter]; exact hasBasis_nhdsFilter_idx α

theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (LocalSpace D)) :=
  isOpen_iff_mem_nhds.2 fun x hx ↦ by
    rw [mem_singleton_iff.1 hx, nhds_eq_nhdsFilter]; exact mem_pure.2 rfl

theorem isOpen_image_nat (S : Set ℕ) : IsOpen (nat '' S : Set (LocalSpace D)) := by
  have hEq : (nat '' S : Set (LocalSpace D)) = ⋃ n ∈ S, {nat n} := by
    ext x; simp only [mem_image, eq_comm, mem_iUnion, mem_singleton_iff, exists_prop]
  rw [hEq]
  exact isOpen_biUnion fun n _ ↦ isOpen_singleton_nat n

theorem isOpen_basic (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ) :
    IsOpen (basic D g α F) :=
  isOpen_iff_mem_nhds.2 fun _ hx ↦ by rw [nhds_eq_nhdsFilter]; exact basic_mem_nhdsFilter hx

/-- `LocalSpace D` is Hausdorff. -/
instance instT2Space (D : CotowerData) : T2Space (LocalSpace D) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hnat : ∀ (n : ℕ) (α : OmegaOne), ∃ u v : Set (LocalSpace D), IsOpen u ∧ IsOpen v ∧
      nat n ∈ u ∧ idx α ∈ v ∧ Disjoint u v := fun n α ↦
    ⟨{nat n}, basic D ⊥ α {n}, isOpen_singleton_nat n, isOpen_basic ⊥ α {n}, rfl,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩, by simp⟩
  have hidx : ∀ {α β : OmegaOne}, α < β → ∃ u v : Set (LocalSpace D), IsOpen u ∧ IsOpen v ∧
      idx α ∈ u ∧ idx β ∈ v ∧ Disjoint u v := fun {α β} hlt ↦ by
    refine ⟨basic D ⊥ α ∅, basic D α β ∅, isOpen_basic _ _ _, isOpen_basic _ _ _,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩,
      idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt, le_rfl⟩, disjoint_left.2 ?_⟩
    rintro (n | γ) hx hx'
    · change nat n ∈ basic D ⊥ α ∅ at hx
      change nat n ∈ basic D α β ∅ at hx'
      simp only [nat_mem_basic, lowC_coe] at hx hx'
      exact hx'.2.1 hx.1
    · change idx γ ∈ basic D ⊥ α ∅ at hx
      change idx γ ∈ basic D α β ∅ at hx'
      simp only [idx_mem_basic, WithBot.coe_lt_coe] at hx hx'
      exact (hx'.1.trans_le hx.2).false
  rcases x with m | α <;> rcases y with n | β
  · exact ⟨{nat m}, {nat n}, isOpen_singleton_nat m, isOpen_singleton_nat n, rfl, rfl,
      disjoint_singleton.2 hxy⟩
  · exact hnat m β
  · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hnat n α
    exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩
  · rcases lt_or_gt_of_ne (fun h ↦ hxy (congrArg idx h)) with hlt | hgt
    · exact hidx hlt
    · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hidx hgt
      exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩

/-- `LocalSpace D` is first countable at every point. -/
instance instFirstCountableTopology (D : CotowerData) : FirstCountableTopology (LocalSpace D) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n => rw [nhds_eq_nhdsFilter]; exact Filter.isCountablyGenerated_pure _
  | idx α =>
    have hcnt : ({p : WithBot OmegaOne × Finset ℕ | p.1 < α}).Countable := by
      have hsub : {p : WithBot OmegaOne × Finset ℕ | p.1 < α} ⊆
          (insert (⊥ : WithBot OmegaOne) (((↑) : OmegaOne → WithBot OmegaOne) '' Iio α)) ×ˢ
            (Set.univ : Set (Finset ℕ)) := by
        rintro ⟨g, F⟩ hg
        refine ⟨?_, mem_univ F⟩
        induction g with
        | bot => exact mem_insert _ _
        | coe γ => exact mem_insert_of_mem _ ⟨γ, mem_Iio.2 (WithBot.coe_lt_coe.1 hg), rfl⟩
      exact (((OmegaOne.countable_Iio α).image _).insert _ |>.prod countable_univ).mono hsub
    exact (Filter.HasCountableBasis.mk (hasBasis_nhds_idx (D := D) α) hcnt).isCountablyGenerated

/-- `downSet D α = basic D ⊥ α ∅`. -/
def downSet (D : CotowerData) (α : OmegaOne) : Set (LocalSpace D) := basic D ⊥ α ∅

theorem isOpen_downSet (α : OmegaOne) : IsOpen (downSet D α) := isOpen_basic ⊥ α ∅

/-- Every `downSet D α` is compact, by well-founded induction on `α : OmegaOne`. -/
theorem isCompact_downSet (α : OmegaOne) : IsCompact (downSet D α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hαmem : idx α ∈ ⋃ i, U i := hcov (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hαmem
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx α).mem_iff.1 ((hUo i₀).mem_nhds hi₀)
    have hfin : IsCompact (nat '' ((F : Set ℕ) ∩ D.C α) : Set (LocalSpace D)) :=
      ((F.finite_toSet.inter_of_left _).image nat).isCompact
    have hrest : ∃ L ⊆ downSet D α, IsCompact L ∧ downSet D α ⊆ basic D g α F ∪ L := by
      induction g with
      | bot =>
        refine ⟨nat '' ((F : Set ℕ) ∩ D.C α), ?_, hfin, ?_⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet D α at hx
            have hnC : n ∈ D.C α := (nat_mem_basic.1 hx).1
            by_cases hnF : n ∈ F
            · exact Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩
            · exact Or.inl (nat_mem_basic.2 ⟨hnC, by simp, hnF⟩)
          · change idx β ∈ downSet D α at hx
            exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hx).2⟩)
      | coe γ =>
        have hγα : γ < α := WithBot.coe_lt_coe.1 hgα
        refine ⟨(downSet D γ \ nat '' (D.C α)ᶜ) ∪ nat '' ((F : Set ℕ) ∩ D.C α),
          union_subset ?_ ?_, ((ih γ hγα).diff (isOpen_image_nat _)).union hfin, ?_⟩
        · rintro (n | β) ⟨hxγ, hxnot⟩
          · change nat n ∈ downSet D α
            refine nat_mem_basic.2 ⟨?_, by simp, by simp⟩
            by_contra hnC
            exact hxnot ⟨n, hnC, rfl⟩
          · change idx β ∈ downSet D γ at hxγ
            exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hxγ).2.trans hγα.le⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet D α at hx
            have hnC : n ∈ D.C α := (nat_mem_basic.1 hx).1
            by_cases hnγ : n ∈ D.C γ
            · refine Or.inr (Or.inl ⟨nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩, ?_⟩)
              rintro ⟨m, hm, hEq⟩
              exact hm ((Sum.inl.inj hEq) ▸ hnC)
            · by_cases hnF : n ∈ F
              · exact Or.inr (Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩)
              · exact Or.inl (nat_mem_basic.2 ⟨hnC, hnγ, hnF⟩)
          · change idx β ∈ downSet D α at hx
            have hβα : β ≤ α := (idx_mem_basic.1 hx).2
            by_cases hβγ : β ≤ γ
            · refine Or.inr (Or.inl ⟨idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, hβγ⟩, ?_⟩)
              rintro ⟨_, _, hEq⟩; exact Sum.inl_ne_inr hEq
            · exact Or.inl (idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (lt_of_not_ge hβγ), hβα⟩)
    obtain ⟨L, hLsub, hLk, hLcov⟩ := hrest
    obtain ⟨t, ht⟩ := hLk.elim_finite_subcover U hUo (hLsub.trans hcov)
    classical
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hLcov hx with hxB | hxL
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hsub hxB⟩
    · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (ht hxL)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hxi⟩

/-- `LocalSpace D` is weakly locally compact, hence locally compact (since it is Hausdorff). -/
instance instLocallyCompactSpace (D : CotowerData) : LocallyCompactSpace (LocalSpace D) := by
  have : WeaklyLocallyCompactSpace (LocalSpace D) := ⟨fun x ↦ by
    cases x with
    | nat n =>
      exact ⟨{nat n}, isCompact_singleton, (isOpen_singleton_nat n).mem_nhds rfl⟩
    | idx α =>
      exact ⟨downSet D α, isCompact_downSet α,
        (isOpen_downSet α).mem_nhds (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)⟩⟩
  infer_instance

/-- Every compact subset of `LocalSpace D` has its ordinal indices bounded by some `α` and its
natural numbers contained in `D.C α ∪ F` for some finite `F ⊆ ℕ`. -/
theorem exists_compact_bound {K : Set (LocalSpace D)} (hK : IsCompact K) :
    ∃ (α : OmegaOne) (F : Finset ℕ), K ⊆ downSet D α ∪ nat '' (F : Set ℕ) := by
  classical
  let U : LocalSpace D → Set (LocalSpace D)
    | Sum.inl n => {nat n}
    | Sum.inr α => downSet D α
  have hUo : ∀ x, IsOpen (U x) := by
    intro x; cases x with
    | nat n => exact isOpen_singleton_nat n
    | idx α => exact isOpen_downSet α
  have hcov : K ⊆ ⋃ x, U x := fun x _ ↦ mem_iUnion.2 ⟨x, by
    cases x with
    | nat n => rfl
    | idx α => exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let α : OmegaOne := t.sup fun x ↦ match x with | Sum.inl _ => ⊥ | Sum.inr β => β
  let extra : LocalSpace D → Set ℕ
    | Sum.inl n => {n}
    | Sum.inr β => D.C β \ D.C α
  have hfin_nat : (⋃ x ∈ t, extra x).Finite := by
    refine t.finite_toSet.biUnion fun x hx ↦ ?_
    cases x with
    | nat n => exact finite_singleton n
    | idx β => exact C_almostSubset_le (Finset.le_sup (f := fun x : LocalSpace D ↦
        match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hx)
  refine ⟨α, hfin_nat.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
  cases y with
  | nat n =>
    have hxn : x = nat n := hxy
    subst hxn
    refine Or.inr ⟨n, hfin_nat.mem_toFinset.2 (mem_iUnion₂.2 ⟨nat n, hyt, rfl⟩), rfl⟩
  | idx β =>
    have hβα : β ≤ α := Finset.le_sup (f := fun x : LocalSpace D ↦
      match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hyt
    cases x with
    | nat m =>
      have hmβ : m ∈ D.C β := (nat_mem_basic.1 hxy).1
      by_cases hmα : m ∈ D.C α
      · exact Or.inl (nat_mem_basic.2 ⟨hmα, by simp, by simp⟩)
      · exact Or.inr ⟨m, hfin_nat.mem_toFinset.2
          (mem_iUnion₂.2 ⟨idx β, hyt, hmβ, hmα⟩), rfl⟩
    | idx γ =>
      exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe γ, (idx_mem_basic.1 hxy).2.trans hβα⟩)

/-- `LocalSpace D` is scattered. -/
theorem scatteredSpace (D : CotowerData) : ScatteredSpace (LocalSpace D) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hnat : ∃ n : ℕ, nat n ∈ S
  · obtain ⟨n, hn⟩ := hnat
    exact ⟨nat n, hn, {nat n}, (isOpen_singleton_nat n).mem_nhds rfl, by simp⟩
  · let T : Set OmegaOne := {α : OmegaOne | idx α ∈ S}
    have hidx_ne : T.Nonempty := by
      obtain ⟨x, hx⟩ := hSne
      cases x with
      | nat n => exact False.elim (hnat ⟨n, hx⟩)
      | idx α => exact ⟨α, hx⟩
    let α₀ : OmegaOne := wellFounded_lt.min T hidx_ne
    have hα₀_mem : idx α₀ ∈ S := wellFounded_lt.min_mem T hidx_ne
    refine ⟨idx α₀, hα₀_mem, downSet D α₀, (isOpen_downSet α₀).mem_nhds
      (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α₀, le_rfl⟩), ?_⟩
    intro x ⟨hmem, hS⟩
    cases x with
    | nat n => exact False.elim (hnat ⟨n, hS⟩)
    | idx β =>
      have hle : β ≤ α₀ := (idx_mem_basic.1 hmem).2
      have hnotlt : ¬β < α₀ := fun hlt ↦ wellFounded_lt.not_lt_min T hS hlt
      exact congrArg idx (le_antisymm hle (le_of_not_gt hnotlt))

/-- Every basic neighbourhood of `idx α` contains a natural number. -/
theorem dense_range_nat (D : CotowerData) : Dense (range (nat : ℕ → LocalSpace D)) := by
  refine dense_iff_inter_open.2 fun U hUo ⟨x, hx⟩ ↦ ?_
  cases x with
  | nat n => exact ⟨nat n, hx, n, rfl⟩
  | idx α =>
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx α).mem_iff.1 (hUo.mem_nhds hx)
    have hinf : (D.C α \ lowC D g).Infinite := by
      cases g with
      | bot => simpa only [lowC_bot, sdiff_empty] using D.C_infinite α
      | coe γ => exact D.C_strict (WithBot.coe_lt_coe.1 hgα)
    obtain ⟨n, ⟨hnC, hng⟩, hnF⟩ := (hinf.sdiff F.finite_toSet).nonempty
    exact ⟨nat n, hsub (nat_mem_basic.2 ⟨hnC, hng, hnF⟩), n, rfl⟩

end LocalSpace

/-! ### Part 3: One-point compactification `NyikosBellaChRadial.Space hCH` -/

/-- The Nyikos–Bella `CH` modified Franklin–Rajagopalan compactification. -/
def Space (hCH : Cardinal.continuum.{0} = aleph 1) : Type :=
  OnePoint (LocalSpace (data hCH))

instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    TopologicalSpace (Space hCH) :=
  inferInstanceAs (TopologicalSpace (OnePoint (LocalSpace (data hCH))))

theorem compactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  inferInstanceAs (CompactSpace (OnePoint (LocalSpace (data hCH))))

theorem t2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  inferInstanceAs (T2Space (OnePoint (LocalSpace (data hCH))))

theorem nonempty (hCH : Cardinal.continuum.{0} = aleph 1) : Nonempty (Space hCH) :=
  ⟨(∞ : OnePoint (LocalSpace (data hCH)))⟩

theorem nontrivial (hCH : Cardinal.continuum.{0} = aleph 1) : Nontrivial (Space hCH) :=
  ⟨⟨(∞ : OnePoint (LocalSpace (data hCH))),
    ((LocalSpace.nat 0 : LocalSpace (data hCH)) : OnePoint _),
    OnePoint.infty_ne_coe _⟩⟩

private theorem scatteredSpace_onePoint (D : CotowerData) :
    ScatteredSpace (OnePoint (LocalSpace D)) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  let L := LocalSpace D
  by_cases hsub : (S ∩ range ((↑) : L → OnePoint L)).Nonempty
  · let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
    have hTne : T.Nonempty := by rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
    obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
      scatteredSpace_iff_exists_isolated.1 (LocalSpace.scatteredSpace D) T hTne
    obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
    have hWpre : ((↑) : L → OnePoint L) ⁻¹' (((↑) : L → OnePoint L) '' W) = W :=
      preimage_image_eq W OnePoint.coe_injective
    refine ⟨(x₀ : OnePoint L), hx₀T, ((↑) : L → OnePoint L) '' W,
      ((OnePoint.isOpen_iff_of_notMem
          (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
          (by rw [hWpre]; exact hWo)).mem_nhds
          ⟨x₀, hx₀W, rfl⟩, ?_⟩
    rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
    exact congrArg ((↑) : L → OnePoint L) (hUsub ⟨hWU hxW, hxS⟩)
  · have hSinf : S = {(∞ : OnePoint L)} := by
      ext z
      constructor
      · intro hz
        cases z with
        | infty => rfl
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
      · rintro rfl
        obtain ⟨z, hz⟩ := hSne
        cases z with
        | infty => exact hz
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
    subst hSinf
    exact ⟨(∞ : OnePoint L), rfl, Set.univ, univ_mem, by rw [univ_inter]⟩

theorem scatteredSpace (hCH : Cardinal.continuum.{0} = aleph 1) : ScatteredSpace (Space hCH) :=
  scatteredSpace_onePoint (data hCH)

theorem zeroDimensionalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ZeroDimensionalSpace (Space hCH) := by
  have := compactSpace hCH
  have := t2Space hCH
  have := scatteredSpace hCH
  have : TotallyDisconnectedSpace (Space hCH) := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace (Space hCH) := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem separableSpace (hCH : Cardinal.continuum.{0} = aleph 1) : SeparableSpace (Space hCH) := by
  let D := data hCH
  let L := LocalSpace D
  let N : Set (Space hCH) := range fun n : ℕ ↦ ((LocalSpace.nat n : L) : OnePoint L)
  refine ⟨⟨N, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | some y =>
    have hV : IsOpen (((↑) : L → OnePoint L) ⁻¹' U) := hUo.preimage OnePoint.continuous_coe
    obtain ⟨z, hzV, n, rfl⟩ := (LocalSpace.dense_range_nat D).inter_open_nonempty _ hV ⟨y, hxU⟩
    exact ⟨((LocalSpace.nat n : L) : OnePoint L), hzV, n, rfl⟩
  | none =>
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 (hUo.mem_nhds hxU)
    obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hKk
    obtain ⟨n, hnC, hnF⟩ := ((D.C_coinfinite α).sdiff F.finite_toSet).nonempty
    have hnotK : (LocalSpace.nat n : L) ∉ K := fun h ↦ by
      rcases hKF h with h1 | ⟨m, hmF, hEq⟩
      · exact hnC (LocalSpace.nat_mem_basic.1 h1).1
      · exact hnF ((Sum.inl.inj hEq) ▸ hmF)
    exact ⟨((LocalSpace.nat n : L) : OnePoint L), hKsub (Or.inl ⟨_, hnotK, rfl⟩), n, rfl⟩

/-- `Space hCH` is radial. -/
theorem radialSpace (hCH : Cardinal.continuum.{0} = aleph 1) : RadialSpace (Space hCH) := by
  classical
  let D := data hCH
  let L := LocalSpace D
  refine RadialSpace.of_net fun A x hx ↦ ?_
  cases x with
  | some y =>
    -- Every finite point `↑y` has a countable neighbourhood basis, so an `ω`-sequence suffices.
    have hcg : (𝓝 (y : OnePoint L)).IsCountablyGenerated := by
      have : Filter.map ((↑) : L → OnePoint L) (𝓝 y) = 𝓝 (y : OnePoint L) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq y
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (y : OnePoint L))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hx (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, a, haA,
      hU.tendsto_right_iff.2 fun n _ ↦
        eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint L) ∈ A
    · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ (∞ : OnePoint L),
        fun _ ↦ hinf, tendsto_const_nhds⟩
    let S : Set ℕ := {n : ℕ | ((LocalSpace.nat n : L) : OnePoint L) ∈ A}
    let T : Set OmegaOne := {α : OmegaOne | ((LocalSpace.idx α : L) : OnePoint L) ∈ A}
    by_cases hT_unb : ∀ β : OmegaOne, ∃ α ∈ T, β < α
    · -- Case 1: `T` is cofinal in `OmegaOne`; build a cofinal `ω₁`-net in `T`.
      let g : OmegaOne → OmegaOne := fun β ↦ Classical.choose (hT_unb β)
      have hg_spec : ∀ ξ, g ξ ∈ T ∧ ξ < g ξ := fun ξ ↦ Classical.choose_spec (hT_unb ξ)
      refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance,
        fun ξ ↦ ((LocalSpace.idx (g ξ) : L) : OnePoint L), fun ξ ↦ (hg_spec ξ).1, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hK.2
      filter_upwards [eventually_ge_atTop α] with ξ hξ
      refine Or.inl ⟨LocalSpace.idx (g ξ), fun hmem ↦ ?_, rfl⟩
      rcases hKF hmem with h1 | ⟨_, _, hEq⟩
      · exact (hξ.trans_lt (hg_spec ξ).2).not_ge (LocalSpace.idx_mem_basic.1 h1).2
      · exact Sum.inl_ne_inr hEq
    · -- Case 2: `T` is bounded above by some `β₀`; then `(S \ D.C α).Infinite` for all `α`.
      push Not at hT_unb
      obtain ⟨β₀, hβ₀⟩ := hT_unb
      have hS_inf : ∀ α : OmegaOne, (S \ D.C α).Infinite := by
        intro α hfin
        let γ : OmegaOne := max α β₀
        have hK_fin : (S \ D.C γ).Finite :=
          (hfin.union (LocalSpace.C_almostSubset_le (le_max_left α β₀))).subset fun n ⟨hnS, hnγ⟩ ↦
            if hnα : n ∈ D.C α then Or.inr ⟨hnα, hnγ⟩ else Or.inl ⟨hnS, hnα⟩
        let K : Set L := LocalSpace.downSet D γ ∪ LocalSpace.nat '' (S \ D.C γ)
        have hKk : IsCompact K :=
          (LocalSpace.isCompact_downSet γ).union (hK_fin.image LocalSpace.nat).isCompact
        have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨z, hz, hzA⟩ := mem_closure_iff_nhds.1 hx _ hnhd
        rcases hz with ⟨y, hyK, rfl⟩ | rfl
        · rcases y with n | δ
          · by_cases hnγ : n ∈ D.C γ
            · exact hyK (Or.inl (LocalSpace.nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩))
            · exact hyK (Or.inr ⟨n, ⟨hzA, hnγ⟩, rfl⟩)
          · have hδ : δ ≤ β₀ := hβ₀ δ hzA
            exact hyK (Or.inl (LocalSpace.idx_mem_basic.2
              ⟨WithBot.bot_lt_coe δ, hδ.trans (le_max_right α β₀)⟩))
        · exact hinf hzA
      obtain ⟨R', hR'S, hR'inf, hR'ad⟩ := D.exists_ad_subset S hS_inf
      have hne : ∀ k : ℕ, ∃ n ∈ R', k < n := fun k ↦ hR'inf.exists_gt k
      let seq : ℕ → ℕ := Nat.rec (Classical.choose (hne 0))
        fun _ prev ↦ Classical.choose (hne prev)
      have hseq_mem : ∀ m, seq m ∈ R' := by
        intro m; cases m with
        | zero => exact (Classical.choose_spec (hne 0)).1
        | succ m => exact (Classical.choose_spec (hne (seq m))).1
      have hseq_mono : StrictMono seq :=
        strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hne (seq m))).2
      refine ⟨ℕ, inferInstance, inferInstance, inferInstance,
        fun m ↦ ((LocalSpace.nat (seq m) : L) : OnePoint L),
        fun m ↦ hR'S (hseq_mem m), ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hK.2
      have hbad : ({m : ℕ | seq m ∈ D.C α ∪ (F : Set ℕ)}).Finite := by
        have hfin : (R' ∩ (D.C α ∪ (F : Set ℕ))).Finite := by
          rw [inter_union_distrib_left]
          exact (hR'ad α).union (F.finite_toSet.inter_of_right R')
        exact (hfin.preimage hseq_mono.injective.injOn).subset fun m hm ↦ ⟨hseq_mem m, hm⟩
      obtain ⟨M, hM⟩ := hbad.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with m hm
      refine Or.inl ⟨LocalSpace.nat (seq m), fun hmem ↦ ?_, rfl⟩
      have hnot : seq m ∉ D.C α ∪ (F : Set ℕ) := fun h ↦ by
        have hle : m ≤ M := hM h
        omega
      rcases hKF hmem with h1 | ⟨k, hkF, hEq⟩
      · exact hnot (Or.inl (LocalSpace.nat_mem_basic.1 h1).1)
      · exact hnot (Or.inr ((Sum.inl.inj hEq) ▸ hkF))

theorem not_countablyTightSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CountablyTightSpace (Space hCH) := by
  intro hct
  let D := data hCH
  let L := LocalSpace D
  let infPt : Space hCH := (∞ : OnePoint L)
  let A : Set (Space hCH) := range fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)
  have hinf_cl : infPt ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hKk
    refine ⟨((LocalSpace.idx (Order.succ α) : L) : OnePoint L),
      hKsub (Or.inl ⟨_, fun hmem ↦ ?_, rfl⟩), Order.succ α, rfl⟩
    rcases hKF hmem with h1 | ⟨_, _, hEq⟩
    · exact (Order.lt_succ α).not_ge (LocalSpace.idx_mem_basic.1 h1).2
    · exact Sum.inl_ne_inr hEq
  obtain ⟨C, hCA, hCcnt, hinfC⟩ := hct.out A infPt hinf_cl
  let I : Set OmegaOne := {α : OmegaOne | ((LocalSpace.idx α : L) : OnePoint L) ∈ C}
  have hIcnt : I.Countable := hCcnt.preimage (OnePoint.coe_injective.comp Sum.inr_injective)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let K : Set L := LocalSpace.downSet D β
  have hKk : IsCompact K := LocalSpace.isCompact_downSet β
  have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 infPt :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
  obtain ⟨z, hz, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨α, rfl⟩ := hCA hzC
  rcases hz with ⟨y, hyK, hyEq⟩ | hEq
  · have hy : y = LocalSpace.idx α := OnePoint.coe_injective hyEq
    subst hy
    exact hyK (LocalSpace.idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ hzC⟩)
  · exact OnePoint.coe_ne_infty _ hEq

theorem not_hereditarilySeparableSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬HereditarilySeparableSpace (Space hCH) := by
  intro hhs
  let D := data hCH
  let L := LocalSpace D
  let A : Set (Space hCH) := range fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)
  have : SeparableSpace A := hhs.out A
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
  let I : Set OmegaOne := {α : OmegaOne | ∃ e ∈ E, e.val = ((LocalSpace.idx α : L) : OnePoint L)}
  have hIcnt : I.Countable := by
    have hinj : Injective (fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)) :=
      OnePoint.coe_injective.comp Sum.inr_injective
    have hsub : I ⊆ (fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)) ⁻¹'
        (Subtype.val '' E) := by
      rintro α ⟨e, heE, heEq⟩; exact ⟨e, heE, heEq⟩
    exact ((hEcnt.image Subtype.val).preimage hinj).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let γ : OmegaOne := Order.succ β
  let U : Set (Space hCH) := ((↑) : L → OnePoint L) '' LocalSpace.basic D β γ ∅
  have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = LocalSpace.basic D β γ ∅ :=
    preimage_image_eq _ OnePoint.coe_injective
  have hUo : IsOpen U :=
    (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
      (hUpre ▸ LocalSpace.isOpen_basic β γ ∅)
  have hγ_mem : (⟨((LocalSpace.idx γ : L) : OnePoint L), γ, rfl⟩ : A) ∈ Subtype.val ⁻¹' U :=
    ⟨LocalSpace.idx γ,
      LocalSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ β), le_rfl⟩, rfl⟩
  obtain ⟨e, heU, heE⟩ := hEdense.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨_, hγ_mem⟩
  rcases e.property with ⟨α, hα⟩
  rcases heU with ⟨y, hyB, hyEq⟩
  have hy : y = LocalSpace.idx α := OnePoint.coe_injective (hyEq.trans hα.symm)
  subst hy
  have hβα : β < α := WithBot.coe_lt_coe.1 (LocalSpace.idx_mem_basic.1 hyB).1
  have hαβ : α ≤ β := hβ ⟨e, heE, hα.symm⟩
  exact hβα.not_ge hαβ

theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CompletelyNormalSpace (Space hCH) := by
  intro hcn
  have := compactSpace hCH
  have := t2Space hCH
  have := separableSpace hCH
  exact not_countablyTightSpace hCH
    (CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight hCH)

theorem cardinalityAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(Space hCH) ≤ 𝔠 := by
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have h1 : #(ℕ ⊕ OmegaOne) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
    exact (add_le_add Cardinal.aleph0_lt_continuum.le (hCH ▸ le_rfl)).trans
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add h1 (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    WeightAtMostContinuum (Space hCH) := by
  have := compactSpace hCH
  have := t2Space hCH
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hCH)

end NyikosBellaChRadial

end TopologyByExample
