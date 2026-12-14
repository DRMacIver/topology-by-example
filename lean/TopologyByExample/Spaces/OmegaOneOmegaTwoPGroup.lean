/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# A non-radial Hausdorff topological P-group

We construct a Hausdorff abelian topological group `OmegaOneOmegaTwoPGroup` whose underlying
topology is a P-space (hence anticompact, sequentially discrete, and with no nontrivial convergent
sequences) that is not radial.

The underlying group is `(A₁ →₀ ZMod 2) × (A₂ →₀ ZMod 2)` where `|A₁| = ℵ₁` and `|A₂| = ℵ₂`, with
basic open neighborhoods of `x` given by matching `x.fst` on a countable subset `C₁ ⊆ A₁` and
`x.snd` on a subset `C₂ ⊆ A₂` of cardinality at most `ℵ₁`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- Carrier of size `ℵ₁` in `Type 0` for `OmegaOneOmegaTwoPGroup`. -/
abbrev PGroupA1 : Type := (Cardinal.aleph 1).out

/-- Carrier of size `ℵ₂` in `Type 0` for `OmegaOneOmegaTwoPGroup`. -/
abbrev PGroupA2 : Type := (Cardinal.aleph 2).out

/-- The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` Boolean topological P-group. -/
@[ext]
structure OmegaOneOmegaTwoPGroup : Type where
  /-- First coordinate in `PGroupA1 →₀ ZMod 2`. -/
  fst : PGroupA1 →₀ ZMod 2
  /-- Second coordinate in `PGroupA2 →₀ ZMod 2`. -/
  snd : PGroupA2 →₀ ZMod 2

namespace OmegaOneOmegaTwoPGroup

noncomputable instance instAddCommGroup : AddCommGroup OmegaOneOmegaTwoPGroup where
  add x y := ⟨x.fst + y.fst, x.snd + y.snd⟩
  zero := ⟨0, 0⟩
  neg x := ⟨-x.fst, -x.snd⟩
  sub x y := ⟨x.fst - y.fst, x.snd - y.snd⟩
  nsmul n x := ⟨n • x.fst, n • x.snd⟩
  zsmul n x := ⟨n • x.fst, n • x.snd⟩
  add_assoc _ _ _ := OmegaOneOmegaTwoPGroup.ext (add_assoc _ _ _) (add_assoc _ _ _)
  zero_add _ := OmegaOneOmegaTwoPGroup.ext (zero_add _) (zero_add _)
  add_zero _ := OmegaOneOmegaTwoPGroup.ext (add_zero _) (add_zero _)
  add_comm _ _ := OmegaOneOmegaTwoPGroup.ext (add_comm _ _) (add_comm _ _)
  neg_add_cancel _ := OmegaOneOmegaTwoPGroup.ext (neg_add_cancel _) (neg_add_cancel _)
  sub_eq_add_neg _ _ := OmegaOneOmegaTwoPGroup.ext (sub_eq_add_neg _ _) (sub_eq_add_neg _ _)
  nsmul_zero _ := OmegaOneOmegaTwoPGroup.ext (zero_nsmul _) (zero_nsmul _)
  nsmul_succ _ _ := OmegaOneOmegaTwoPGroup.ext (succ_nsmul _ _) (succ_nsmul _ _)
  zsmul_zero' _ := OmegaOneOmegaTwoPGroup.ext (zero_zsmul _) (zero_zsmul _)
  zsmul_succ' n a := OmegaOneOmegaTwoPGroup.ext (SubNegMonoid.zsmul_succ' n a.fst)
    (SubNegMonoid.zsmul_succ' n a.snd)
  zsmul_neg' n a := OmegaOneOmegaTwoPGroup.ext (SubNegMonoid.zsmul_neg' n a.fst)
    (SubNegMonoid.zsmul_neg' n a.snd)

private lemma mk_A1 : Cardinal.mk PGroupA1 = Cardinal.aleph 1 :=
  Cardinal.mk_out (Cardinal.aleph 1)

private lemma mk_A2 : Cardinal.mk PGroupA2 = Cardinal.aleph 2 :=
  Cardinal.mk_out (Cardinal.aleph 2)

/-- Open sets of `OmegaOneOmegaTwoPGroup`. -/
def IsOpenSet (U : Set OmegaOneOmegaTwoPGroup) : Prop :=
  ∀ x ∈ U, ∃ (C₁ : Set PGroupA1) (C₂ : Set PGroupA2),
    C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
    ∀ y : OmegaOneOmegaTwoPGroup,
      (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) → (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂) → y ∈ U

instance instTopologicalSpace : TopologicalSpace OmegaOneOmegaTwoPGroup where
  IsOpen := IsOpenSet
  isOpen_univ _ _ := ⟨∅, ∅, countable_empty, by simp, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hU x hx.1
    obtain ⟨D₁, D₂, hD₁, hD₂, hVx⟩ := hV x hx.2
    refine ⟨C₁ ∪ D₁, C₂ ∪ D₂, hC₁.union hD₁, ?_, fun y h1 h2 ↦
      ⟨hUx y (fun a ha ↦ h1 a (Or.inl ha)) (fun a ha ↦ h2 a (Or.inl ha)),
       hVx y (fun a ha ↦ h1 a (Or.inr ha)) (fun a ha ↦ h2 a (Or.inr ha))⟩⟩
    calc Cardinal.mk ↑(C₂ ∪ D₂) ≤ Cardinal.mk C₂ + Cardinal.mk D₂ := Cardinal.mk_union_le C₂ D₂
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add hC₂ hD₂
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS x hx := by
    rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hS U hUS x hxU
    exact ⟨C₁, C₂, hC₁, hC₂, fun y h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hUx y h1 h2⟩⟩

private lemma isOpen_ball (x : OmegaOneOmegaTwoPGroup) (C₁ : Set PGroupA1) (C₂ : Set PGroupA2)
    (hC₁ : C₁.Countable) (hC₂ : Cardinal.mk C₂ ≤ Cardinal.aleph 1) :
    IsOpen {y : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) ∧ (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂)} := by
  intro y ⟨hy1, hy2⟩
  refine ⟨C₁, C₂, hC₁, hC₂, fun z hz1 hz2 ↦
    ⟨fun a₁ ha₁ ↦ (hz1 a₁ ha₁).trans (hy1 a₁ ha₁),
     fun a₂ ha₂ ↦ (hz2 a₂ ha₂).trans (hy2 a₂ ha₂)⟩⟩

/-- `OmegaOneOmegaTwoPGroup` is an additive topological group. -/
instance instIsTopologicalAddGroup : IsTopologicalAddGroup OmegaOneOmegaTwoPGroup where
  continuous_add := by
    rw [continuous_iff_continuousAt]
    rintro ⟨x, y⟩
    rw [ContinuousAt, tendsto_def]
    intro U hU
    rw [mem_nhds_iff] at hU
    obtain ⟨V, hVU, hVopen, hxyV⟩ := hU
    obtain ⟨C₁, C₂, hC₁, hC₂, hVxy⟩ := hVopen (x + y) hxyV
    let Bx := {x' : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, x'.fst a₁ = x.fst a₁) ∧ (∀ a₂ ∈ C₂, x'.snd a₂ = x.snd a₂)}
    let By := {y' : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, y'.fst a₁ = y.fst a₁) ∧ (∀ a₂ ∈ C₂, y'.snd a₂ = y.snd a₂)}
    have hBx : Bx ∈ 𝓝 x := (isOpen_ball x C₁ C₂ hC₁ hC₂).mem_nhds ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hBy : By ∈ 𝓝 y := (isOpen_ball y C₁ C₂ hC₁ hC₂).mem_nhds ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hprod : Bx ×ˢ By ∈ 𝓝 (x, y) := by
      rw [nhds_prod_eq]
      exact prod_mem_prod hBx hBy
    refine Filter.mem_of_superset hprod ?_
    rintro ⟨x', y'⟩ ⟨⟨hx1, hx2⟩, ⟨hy1, hy2⟩⟩
    exact hVU (hVxy (x' + y')
      (fun a₁ ha₁ ↦ by
        change (x'.fst + y'.fst) a₁ = (x.fst + y.fst) a₁
        simp [hx1 a₁ ha₁, hy1 a₁ ha₁])
      (fun a₂ ha₂ ↦ by
        change (x'.snd + y'.snd) a₂ = (x.snd + y.snd) a₂
        simp [hx2 a₂ ha₂, hy2 a₂ ha₂]))
  continuous_neg := by
    rw [continuous_def]
    intro U hU x hx
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hU (-x) hx
    refine ⟨C₁, C₂, hC₁, hC₂, fun y hy1 hy2 ↦ hUx (-y)
      (fun a₁ ha₁ ↦ by
        change (-y.fst) a₁ = (-x.fst) a₁
        simp [hy1 a₁ ha₁])
      (fun a₂ ha₂ ↦ by
        change (-y.snd) a₂ = (-x.snd) a₂
        simp [hy2 a₂ ha₂])⟩

/-- `OmegaOneOmegaTwoPGroup` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure OmegaOneOmegaTwoPGroup := by
  let g : Group OmegaOneOmegaTwoPGroup := {
    mul := (· + ·)
    one := 0
    inv := (- ·)
    mul_assoc := add_assoc
    one_mul := zero_add
    mul_one := add_zero
    inv_mul_cancel := neg_add_cancel
  }
  have htg : @IsTopologicalGroup OmegaOneOmegaTwoPGroup _ g :=
    @IsTopologicalGroup.mk OmegaOneOmegaTwoPGroup _ g
      ⟨continuous_add (M := OmegaOneOmegaTwoPGroup)⟩
      ⟨continuous_neg (G := OmegaOneOmegaTwoPGroup)⟩
  exact ⟨g, htg⟩

/-- `OmegaOneOmegaTwoPGroup` is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

/-- `OmegaOneOmegaTwoPGroup` is Hausdorff. -/
instance instT2Space : T2Space OmegaOneOmegaTwoPGroup := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h1 : x.fst ≠ y.fst
  · have hex : ∃ a₁ : PGroupA1, x.fst a₁ ≠ y.fst a₁ := by
      by_contra hall; push Not at hall; exact h1 (Finsupp.ext hall)
    obtain ⟨a₁, ha₁⟩ := hex
    refine ⟨{z | z.fst a₁ = x.fst a₁}, {z | z.fst a₁ = y.fst a₁}, ?_, ?_, rfl, rfl, ?_⟩
    · intro z hz; exact ⟨{a₁}, ∅, countable_singleton a₁, by simp,
        fun w hw _ ↦ (hw a₁ rfl).trans hz⟩
    · intro z hz; exact ⟨{a₁}, ∅, countable_singleton a₁, by simp,
        fun w hw _ ↦ (hw a₁ rfl).trans hz⟩
    · rw [Set.disjoint_left]; intro z hzx hzy; exact ha₁ (hzx.symm.trans hzy)
  · push Not at h1
    have h2 : x.snd ≠ y.snd := fun h2 ↦ hxy (OmegaOneOmegaTwoPGroup.ext h1 h2)
    have hex : ∃ a₂ : PGroupA2, x.snd a₂ ≠ y.snd a₂ := by
      by_contra hall; push Not at hall; exact h2 (Finsupp.ext hall)
    obtain ⟨a₂, ha₂⟩ := hex
    have h1le : Cardinal.mk ({a₂} : Set PGroupA2) ≤ Cardinal.aleph 1 := by
      rw [Cardinal.mk_singleton]
      exact (Cardinal.one_le_aleph0).trans (Cardinal.aleph0_le_aleph 1)
    refine ⟨{z | z.snd a₂ = x.snd a₂}, {z | z.snd a₂ = y.snd a₂}, ?_, ?_, rfl, rfl, ?_⟩
    · intro z hz; exact ⟨∅, {a₂}, countable_empty, h1le,
        fun w _ hw ↦ (hw a₂ rfl).trans hz⟩
    · intro z hz; exact ⟨∅, {a₂}, countable_empty, h1le,
        fun w _ hw ↦ (hw a₂ rfl).trans hz⟩
    · rw [Set.disjoint_left]; intro z hzx hzy; exact ha₂ (hzx.symm.trans hzy)

/-- `OmegaOneOmegaTwoPGroup` is a P-space. -/
theorem pSpace : PSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [isGδ_iff_eq_iInter_nat] at hs
  obtain ⟨U, hUopen, rfl⟩ := hs
  intro x hx
  rw [mem_iInter] at hx
  have hpick : ∀ n : ℕ, ∃ (C₁ : Set PGroupA1) (C₂ : Set PGroupA2),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ y : OmegaOneOmegaTwoPGroup,
        (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) → (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂) → y ∈ U n :=
    fun n ↦ hUopen n x (hx n)
  let C₁ : ℕ → Set PGroupA1 := fun n ↦ (hpick n).choose
  let C₂ : ℕ → Set PGroupA2 := fun n ↦ (hpick n).choose_spec.choose
  refine ⟨⋃ n, C₁ n, ⋃ n, C₂ n, countable_iUnion fun n ↦ (hpick n).choose_spec.choose_spec.1,
    ?_, fun y h1 h2 ↦ mem_iInter.mpr fun n ↦
      (hpick n).choose_spec.choose_spec.2.2 y
        (fun a₁ ha₁ ↦ h1 a₁ (mem_iUnion.mpr ⟨n, ha₁⟩))
        (fun a₂ ha₂ ↦ h2 a₂ (mem_iUnion.mpr ⟨n, ha₂⟩))⟩
  have hsup : ⨆ n : ℕ, Cardinal.mk (C₂ n) ≤ Cardinal.aleph 1 :=
    ciSup_le fun n ↦ (hpick n).choose_spec.choose_spec.2.1
  calc Cardinal.mk ↑(⋃ n, C₂ n)
      ≤ Cardinal.mk ℕ * ⨆ n : ℕ, Cardinal.mk (C₂ n) := Cardinal.mk_iUnion_le C₂
    _ ≤ Cardinal.aleph0 * Cardinal.aleph 1 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl hsup
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1)
          (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero

/-- `OmegaOneOmegaTwoPGroup` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace OmegaOneOmegaTwoPGroup := by
  classical
  refine ⟨fun f x hf ↦ ?_⟩
  let U : Set OmegaOneOmegaTwoPGroup := ⋂ n : ℕ, if f n ≠ x then ({f n}ᶜ : Set _) else univ
  have hU_gdelta : IsGδ U := by
    rw [isGδ_iff_eq_iInter_nat]
    refine ⟨fun n ↦ if f n ≠ x then ({f n}ᶜ : Set _) else univ, fun n ↦ ?_, rfl⟩
    dsimp only
    split_ifs
    · exact isClosed_singleton.isOpen_compl
    · exact isOpen_univ
  have hU_open : IsOpen U := pSpace.isOpen_of_isGδ U hU_gdelta
  have hxU : x ∈ U := by
    rw [mem_iInter]
    intro n
    split_ifs with h
    · exact fun heq ↦ h heq.symm
    · trivial
  have hev : ∀ᶠ n in atTop, f n ∈ U := hf.eventually (hU_open.mem_nhds hxU)
  refine hev.mono fun n hn ↦ ?_
  rw [mem_iInter] at hn
  have hn' : f n ∈ if f n ≠ x then ({f n}ᶜ : Set _) else univ := hn n
  by_contra hne
  split_ifs at hn' with h
  · exact hn' rfl
  · exact h hne

/-- `OmegaOneOmegaTwoPGroup` has no nontrivial convergent sequences. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence OmegaOneOmegaTwoPGroup := by
  rintro ⟨f, x, hfinj, hf⟩
  have hev := sequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hf
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have hEq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj hEq)

/-- `OmegaOneOmegaTwoPGroup` is anticompact. -/
theorem anticompactSpace : AnticompactSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hKinf : K.Infinite := hinf
  have : Infinite K := hKinf.to_subtype
  let f : ℕ → OmegaOneOmegaTwoPGroup := fun n ↦ (Infinite.natEmbedding K n).val
  have hfK : ∀ n, f n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
  have hfinj : Function.Injective f := fun a b h ↦
    (Infinite.natEmbedding K).injective (Subtype.ext h)
  let U : ℕ → Set OmegaOneOmegaTwoPGroup := fun n ↦ ⋂ k : ℕ, ({f (n + k)}ᶜ : Set _)
  have hUopen : ∀ n : ℕ, IsOpen (U n) := fun n ↦ by
    apply pSpace.isOpen_of_isGδ
    rw [isGδ_iff_eq_iInter_nat]
    exact ⟨fun k ↦ ({f (n + k)}ᶜ : Set _), fun _ ↦ isClosed_singleton.isOpen_compl, rfl⟩
  have hcov : K ⊆ ⋃ n : ℕ, U n := by
    intro y _
    by_cases hy : ∃ m : ℕ, f m = y
    · obtain ⟨m, rfl⟩ := hy
      refine mem_iUnion.mpr ⟨m + 1, mem_iInter.mpr fun k heq ↦ ?_⟩
      have := hfinj heq
      omega
    · push Not at hy
      exact mem_iUnion.mpr ⟨0, mem_iInter.mpr fun k heq ↦ hy (0 + k) heq.symm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUopen hcov
  let N : ℕ := t.sup id + 1
  have hfNK : f N ∈ K := hfK N
  have hfNcov := ht hfNK
  rcases mem_iUnion₂.mp hfNcov with ⟨n, hnt, hfNn⟩
  have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  have hmem := mem_iInter.mp hfNn (N - n)
  rw [Nat.add_sub_cancel' hnle] at hmem
  exact hmem rfl

/-- `OmegaOneOmegaTwoPGroup` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace OmegaOneOmegaTwoPGroup := by
  intro hRad
  let A : Set OmegaOneOmegaTwoPGroup := {x | x.fst ≠ 0 ∧ x.snd ≠ 0}
  have h0_cl : (0 : OmegaOneOmegaTwoPGroup) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0U
    obtain ⟨C₁, C₂, hC₁, hC₂, hU0⟩ := hU 0 h0U
    have h1 : ∃ a₁ : PGroupA1, a₁ ∉ C₁ := by
      by_contra hall; push Not at hall
      have hle : Cardinal.mk PGroupA1 ≤ Cardinal.aleph0 := by
        have heq : C₁ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact Cardinal.le_aleph0_iff_set_countable.mpr hC₁
      rw [mk_A1] at hle
      exact not_lt_of_ge hle (by simp)
    have h2 : ∃ a₂ : PGroupA2, a₂ ∉ C₂ := by
      by_contra hall; push Not at hall
      have hle : Cardinal.mk PGroupA2 ≤ Cardinal.aleph 1 := by
        have heq : C₂ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact hC₂
      rw [mk_A2] at hle
      exact not_lt_of_ge hle (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num))
    obtain ⟨a₁, ha₁⟩ := h1
    obtain ⟨a₂, ha₂⟩ := h2
    let y : OmegaOneOmegaTwoPGroup :=
      ⟨Finsupp.single a₁ (1 : ZMod 2), Finsupp.single a₂ (1 : ZMod 2)⟩
    refine ⟨y, hU0 y (fun b hb ↦ ?_) (fun b hb ↦ ?_), ?_, ?_⟩
    · have hne : a₁ ≠ b := fun h ↦ ha₁ (h ▸ hb)
      exact Finsupp.single_eq_of_ne hne.symm
    · have hne : a₂ ≠ b := fun h ↦ ha₂ (h ▸ hb)
      exact Finsupp.single_eq_of_ne hne.symm
    · intro hEq
      have := congrArg (fun f : PGroupA1 →₀ ZMod 2 ↦ f a₁) hEq
      simp [y] at this
    · intro hEq
      have := congrArg (fun f : PGroupA2 →₀ ZMod 2 ↦ f a₂) hEq
      simp [y] at this
  obtain ⟨S, hSne, hSlin, _, hSA, hStend⟩ := hRad.out A 0 h0_cl
  have havoid₁ : ∀ a₁ : PGroupA1, ∃ s : S, ∀ t : S, s ≤ t → t.val.fst a₁ = 0 := by
    intro a₁
    let U : Set OmegaOneOmegaTwoPGroup := {x | x.fst a₁ = 0}
    have hUopen : IsOpen U := fun x hx ↦
      ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun y hy _ ↦ (hy a₁ rfl).trans hx⟩
    have h0U : (0 : OmegaOneOmegaTwoPGroup) ∈ U := rfl
    have hev : ∀ᶠ t : S in atTop, t.val ∈ U := hStend.eventually (hUopen.mem_nhds h0U)
    rw [Filter.eventually_atTop] at hev
    exact hev
  let sfun : PGroupA1 → S := fun a₁ ↦ (havoid₁ a₁).choose
  have hsfun_spec : ∀ (a₁ : PGroupA1) (t : S), sfun a₁ ≤ t → t.val.fst a₁ = 0 :=
    fun a₁ ↦ (havoid₁ a₁).choose_spec
  let C₂ : Set PGroupA2 := ⋃ a₁ : PGroupA1, ((sfun a₁).val.snd.support : Set PGroupA2)
  have hA1_ne : Nonempty PGroupA1 := Cardinal.mk_ne_zero_iff.mp (by
    rw [mk_A1]; exact (lt_of_lt_of_le Cardinal.aleph0_pos (Cardinal.aleph0_le_aleph 1)).ne')
  have hC₂_card : Cardinal.mk C₂ ≤ Cardinal.aleph 1 := by
    have hsup : ⨆ a₁ : PGroupA1, Cardinal.mk (((sfun a₁).val.snd.support : Set PGroupA2)) ≤
        Cardinal.aleph0 :=
      ciSup_le fun a₁ ↦ (Cardinal.lt_aleph0_of_finite _).le
    calc Cardinal.mk C₂
        ≤ Cardinal.mk PGroupA1 *
            ⨆ a₁ : PGroupA1, Cardinal.mk (((sfun a₁).val.snd.support : Set PGroupA2)) :=
            Cardinal.mk_iUnion_le _
      _ ≤ Cardinal.aleph 1 * Cardinal.aleph0 := by
            rw [mk_A1]
            exact mul_le_mul' le_rfl hsup
      _ = Cardinal.aleph 1 :=
            Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1)
              (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero
  let V : Set OmegaOneOmegaTwoPGroup := {x | ∀ a₂ ∈ C₂, x.snd a₂ = 0}
  have hVopen : IsOpen V := fun x hx ↦
    ⟨∅, C₂, countable_empty, hC₂_card, fun y _ hy a₂ ha₂ ↦ (hy a₂ ha₂).trans (hx a₂ ha₂)⟩
  have h0V : (0 : OmegaOneOmegaTwoPGroup) ∈ V := fun _ _ ↦ rfl
  have hev : ∀ᶠ t : S in atTop, t.val ∈ V := hStend.eventually (hVopen.mem_nhds h0V)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨u, hu⟩ := hev
  have hu1_ne : u.val.fst ≠ 0 := (hSA u.property).1
  have hex_a₁ : ∃ a₁ : PGroupA1, u.val.fst a₁ ≠ 0 := by
    by_contra hall; push Not at hall; exact hu1_ne (Finsupp.ext hall)
  obtain ⟨a₁, ha₁⟩ := hex_a₁
  have hult : u < sfun a₁ := by
    by_contra h
    exact ha₁ (hsfun_spec a₁ u (not_lt.mp h))
  have htV : (sfun a₁).val ∈ V := hu (sfun a₁) hult.le
  have ht2_zero : (sfun a₁).val.snd = 0 := by
    ext a₂
    by_cases hmem : a₂ ∈ (sfun a₁).val.snd.support
    · exact htV a₂ (mem_iUnion.mpr ⟨a₁, hmem⟩)
    · exact Finsupp.notMem_support_iff.mp hmem
  exact (hSA (sfun a₁).property).2 ht2_zero

end OmegaOneOmegaTwoPGroup

end TopologyByExample
