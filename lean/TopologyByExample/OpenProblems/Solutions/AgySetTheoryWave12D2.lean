/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 12D2: Closed P-Set Embeddings of Compact Zero-Dimensional F-Spaces into `ℕ*` under CH

This module proves Parovičenko's / Louveau's embedding theorem under the Continuum Hypothesis
(`𝔠 = ℵ₁`): every compact zero-dimensional Hausdorff F-space of weight at most `𝔠` embeds into
`ℕ*` as a closed P-set. This resolves two open problems (120 pts):

1. `TBE-OP-1303` (`EveryCompactZdFspaceWeightCEmbedsAsPset`, B-tier, CH `consistent`):
   Using an `ω₁`-back-and-forth construction under CH (`𝔠 = ℵ₁`), we build a surjective Boolean
   homomorphism `ψ : Set ℕ → Clopens X` vanishing on finite sets whose kernel is a P-ideal
   (using the F-space separation of disjoint cozero `F_σ` sets for the forth steps, infinite-set
   splitting for the back steps, and cofinal kernel-sequence bounding for the P-ideal steps).
   Stone duality then yields a closed embedding `e : X → BetaNatRemainder` whose range is a P-set.
2. `TBE-OP-0275` (`EveryCompactZdFspaceWeightCEmbedsBetaNatRemainder`, A-tier, CH `consistent`):
   Immediate corollary of `TBE-OP-1303`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D2

/-! ### Section 1: Cardinality, `ω₁`, and almost-inclusion helpers -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem omegaOne_countable_bddAbove (f : ℕ → TopologyByExample.OmegaOne) :
    ∃ β : TopologyByExample.OmegaOne, ∀ n, f n < β := by
  by_contra h
  push Not at h
  have hcov : (univ : Set TopologyByExample.OmegaOne) ⊆ ⋃ n : ℕ, Set.Iic (f n) := by
    intro β _
    obtain ⟨n, hn⟩ := h β
    exact Set.mem_iUnion.mpr ⟨n, hn⟩
  have hcnt : (univ : Set TopologyByExample.OmegaOne).Countable := by
    refine (Set.countable_iUnion fun n => ?_).mono hcov
    have hIic : Set.Iic (f n) = insert (f n) (Set.Iio (f n)) := by
      ext x; simp [le_iff_eq_or_lt]
    rw [hIic]
    exact (TopologyByExample.OmegaOne.countable_Iio (f n)).insert (f n)
  have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
    have := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
    simpa using this
  rw [mk_omegaOne] at hle
  exact not_lt_of_ge hle (Cardinal.aleph0_lt_aleph_one)

private theorem mk_finset_le_max (α : Type) : #(Finset α) ≤ max #α ℵ₀ := by
  classical
  have hsurj : Surjective (fun l : List α => l.toFinset) := fun s =>
    ⟨s.toList, by ext x; simp⟩
  calc #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
    _ ≤ max #α ℵ₀ := (Cardinal.mk_list_le_max α).trans_eq (max_comm _ _)

private theorem mk_clopens_le_of_topWeight {X : Type} [TopologicalSpace X] [CompactSpace X]
    {κ : Cardinal.{0}} (hκ0 : ℵ₀ ≤ κ) (hw : topWeight X ≤ κ) :
    #(Clopens X) ≤ κ := by
  classical
  let S : Set Cardinal.{0} := {μ | ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧ #ℬ = μ}
  have hSne : S.Nonempty := ⟨#{U : Set X | IsOpen U}, {U | IsOpen U},
    isTopologicalBasis_opens, rfl⟩
  obtain ⟨ℬ, hℬ, hℬeq⟩ := csInf_mem hSne
  have hℬcard : #ℬ ≤ κ := hℬeq.le.trans hw
  have hex : ∀ C : Clopens X, ∃ F : Finset ℬ, (C : Set X) = ⋃ U ∈ F, (U.val : Set X) := by
    intro C
    have hcomp : IsCompact (C : Set X) := C.isClopen'.isClosed.isCompact
    have hcov : ∀ x ∈ (C : Set X), ∃ U : ℬ, x ∈ U.val ∧ U.val ⊆ (C : Set X) := by
      intro x hx
      obtain ⟨U, hUℬ, hxU, hUC⟩ := hℬ.exists_subset_of_mem_open hx C.isClopen'.isOpen
      exact ⟨⟨U, hUℬ⟩, hxU, hUC⟩
    choose f hf using hcov
    have hopen : ∀ x : (C : Set X), IsOpen (f x.val x.property).val :=
      fun x => hℬ.isOpen (f x.val x.property).property
    have hsub : (C : Set X) ⊆ ⋃ x : (C : Set X), (f x.val x.property).val := fun x hx =>
      mem_iUnion.mpr ⟨⟨x, hx⟩, (hf x hx).1⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
      (fun x : (C : Set X) => (f x.val x.property).val) hopen hsub
    refine ⟨t.image (fun x => f x.val x.property), Subset.antisymm ?_ ?_⟩
    · intro y hy
      have hy' := ht hy
      simp only [mem_iUnion, exists_prop] at hy'
      obtain ⟨x, hxt, hyx⟩ := hy'
      exact mem_iUnion₂.mpr ⟨f x.val x.property, Finset.mem_image_of_mem _ hxt, hyx⟩
    · intro y hy
      simp only [mem_iUnion, exists_prop] at hy
      obtain ⟨U, hUF, hyU⟩ := hy
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hUF
      exact (hf x.val x.property).2 hyU
  choose g hg using hex
  have hinj : Injective g := by
    intro C₁ C₂ h
    ext x
    have := congrArg (fun F : Finset ℬ => x ∈ ⋃ U ∈ F, (U.val : Set X)) h
    simpa [← hg C₁, ← hg C₂] using this
  calc #(Clopens X) ≤ #(Finset ℬ) := Cardinal.mk_le_of_injective hinj
    _ ≤ max #ℬ ℵ₀ := mk_finset_le_max ℬ
    _ ≤ κ := max_le hℬcard hκ0

private def AlmostSub (A B : Set ℕ) : Prop := (A \ B).Finite

private theorem almostSub_trans {A B C : Set ℕ} (h1 : AlmostSub A B) (h2 : AlmostSub B C) :
    AlmostSub A C :=
  (h1.union h2).subset fun n ⟨hnA, hnC⟩ => by
    by_cases hnB : n ∈ B
    · exact Or.inr ⟨hnB, hnC⟩
    · exact Or.inl ⟨hnA, hnB⟩

/-! ### Section 2: F-space separation of countable clopen sequences -/

private theorem countable_union_clopen_is_cozero {X : Type} [TopologicalSpace X]
    (C : ℕ → Clopens X) :
    ∃ f : C(X, ℝ), {x : X | f x ≠ 0} = ⋃ n : ℕ, (C n : Set X) := by
  classical
  let g : ℕ → X → ℝ := fun n x => if x ∈ (C n : Set X) then (1 / 2 : ℝ) ^ n else 0
  have hg_cont : ∀ n : ℕ, Continuous (g n) := fun n => by
    rw [continuous_def]
    intro U _
    have hpre : g n ⁻¹' U =
        ((if (1 / 2 : ℝ) ^ n ∈ U then (C n : Set X) else ∅) ∪
         (if (0 : ℝ) ∈ U then (C n : Set X)ᶜ else ∅)) := by
      ext x; dsimp only [g]; by_cases hx : x ∈ C n
      · simp [hx]
      · simp [hx]
    rw [hpre]
    apply IsOpen.union <;> split_ifs
    · exact (C n).isClopen'.isOpen
    · exact isOpen_empty
    · exact (C n).isClopen'.isClosed.isOpen_compl
    · exact isOpen_empty
  have hg_bound : ∀ n : ℕ, ∀ x : X, ‖g n x‖ ≤ (1 / 2 : ℝ) ^ n := fun n x => by
    dsimp only [g]
    split_ifs
    · rw [Real.norm_of_nonneg (by positivity)]
    · rw [norm_zero]; positivity
  have hsum : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hf_cont : Continuous (fun x : X => ∑' n : ℕ, g n x) :=
    continuous_tsum hg_cont hsum hg_bound
  refine ⟨⟨fun x => ∑' n : ℕ, g n x, hf_cont⟩, ?_⟩
  ext x
  simp only [mem_ofPred_eq, ContinuousMap.coe_mk, mem_iUnion]
  have hsum_x : Summable (fun n : ℕ => g n x) :=
    Summable.of_norm_bounded hsum (fun n => hg_bound n x)
  have hnonneg : ∀ n : ℕ, 0 ≤ g n x := fun n => by
    dsimp only [g]; split_ifs <;> positivity
  constructor
  · intro hne
    by_contra hall
    push Not at hall
    have hzero : (fun n : ℕ => g n x) = fun _ => 0 := funext fun n => by
      dsimp only [g]
      split_ifs with h
      · exact (hall n h).elim
      · rfl
    rw [hzero, tsum_zero] at hne
    exact hne rfl
  · rintro ⟨n, hxn⟩
    have hpos : (0 : ℝ) < g n x := by simp only [g, hxn, ↓reduceIte]; positivity
    have hle : g n x ≤ ∑' k : ℕ, g k x := hsum_x.le_tsum n fun k _ => hnonneg k
    exact (hpos.trans_le hle).ne'

/-- In a compact zero-dimensional Hausdorff F-space, any two countable sequences `A_i ≤ B_j` of
clopen sets are separated by a single clopen set `C` (`∀ i, A_i ≤ C` and `∀ j, C ≤ B_j`). -/
private theorem fspace_clopen_sep {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    (A B : ℕ → Clopens X) (hAB : ∀ i j, A i ≤ B j) :
    ∃ C : Clopens X, (∀ i, A i ≤ C) ∧ (∀ j, C ≤ B j) := by
  classical
  obtain ⟨f, hf⟩ := countable_union_clopen_is_cozero A
  obtain ⟨g, hg⟩ := countable_union_clopen_is_cozero (fun j => (B j)ᶜ)
  have hdisj : Disjoint {x : X | f x ≠ 0} {x : X | g x ≠ 0} := by
    rw [hf, hg, Set.disjoint_left]
    intro x hx1 hx2
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx1
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx2
    exact hj (hAB i j hi)
  have hdisj_cl : Disjoint (closure {x : X | f x ≠ 0}) (closure {x : X | g x ≠ 0}) :=
    FSpace.out f g hdisj
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
  have hcov : ∀ x ∈ closure {x : X | f x ≠ 0},
      ∃ W : Clopens X, x ∈ (W : Set X) ∧ Disjoint (W : Set X) (closure {x : X | g x ≠ 0}) := by
    intro x hx
    have hnot : x ∈ (closure {x : X | g x ≠ 0})ᶜ := Set.disjoint_left.mp hdisj_cl hx
    obtain ⟨W, hWcl, hxW, hWsub⟩ :=
      hbas.exists_subset_of_mem_open hnot isClosed_closure.isOpen_compl
    exact ⟨⟨W, hWcl⟩, hxW, Set.subset_compl_iff_disjoint_right.mp hWsub⟩
  choose W hW using hcov
  have hcomp : IsCompact (closure {x : X | f x ≠ 0}) := isClosed_closure.isCompact
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
    (fun x : closure {x : X | f x ≠ 0} => (W x.val x.property : Set X))
    (fun x => (W x.val x.property).isClopen'.isOpen)
    (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, (hW x hx).1⟩)
  let C : Clopens X := t.sup (fun x => W x.val x.property)
  have hC_eq : (C : Set X) = ⋃ x ∈ t, (W x.val x.property : Set X) := by
    change ((t.sup fun x => W x.val x.property : Clopens X) : Set X) = _
    clear ht
    induction t using Finset.cons_induction with
    | empty => ext y; simp
    | cons a s has ih =>
      rw [Finset.sup_cons]
      ext y
      simp only [Clopens.coe_sup, mem_union, ih, Finset.mem_cons, mem_iUnion, exists_prop]
      constructor
      · rintro (hy | ⟨b, hb, hyb⟩)
        · exact ⟨a, Or.inl rfl, hy⟩
        · exact ⟨b, Or.inr hb, hyb⟩
      · rintro ⟨b, rfl | hb, hyb⟩
        · exact Or.inl hyb
        · exact Or.inr ⟨b, hb, hyb⟩
  refine ⟨C, ?_, ?_⟩
  · intro i x hx
    have hcl : x ∈ closure {y : X | f y ≠ 0} :=
      subset_closure (by rw [hf]; exact mem_iUnion.mpr ⟨i, hx⟩)
    change x ∈ (C : Set X)
    rw [hC_eq]
    have hmem := ht hcl
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨y, hyt, hxy⟩ := hmem
    exact mem_iUnion₂.mpr ⟨y, hyt, hxy⟩
  · intro j x hxC
    by_contra hnot
    have hcl : x ∈ closure {y : X | g y ≠ 0} :=
      subset_closure (by rw [hg]; exact mem_iUnion.mpr ⟨j, hnot⟩)
    change x ∈ (C : Set X) at hxC
    rw [hC_eq] at hxC
    obtain ⟨y, _, hxy⟩ := mem_iUnion₂.mp hxC
    exact Set.disjoint_left.mp (hW y.val y.property).2 hxy hcl

/-! ### Section 3: Countable Boolean homomorphisms mod Fin into `Clopens X` -/

private structure IsHomModFin {B : Type} [BooleanAlgebra B]
    (𝒜 : Set (Set ℕ)) (ψ : 𝒜 → B) : Prop where
  empty_mem : (∅ : Set ℕ) ∈ 𝒜
  compl_mem : ∀ {A}, A ∈ 𝒜 → Aᶜ ∈ 𝒜
  inter_mem : ∀ {A C}, A ∈ 𝒜 → C ∈ 𝒜 → A ∩ C ∈ 𝒜
  map_compl : ∀ A : 𝒜, ψ ⟨A.valᶜ, compl_mem A.property⟩ = (ψ A)ᶜ
  map_inter : ∀ A C : 𝒜, ψ ⟨A.val ∩ C.val, inter_mem A.property C.property⟩ = ψ A ⊓ ψ C
  map_finite : ∀ A : 𝒜, A.val.Finite → ψ A = ⊥

namespace IsHomModFin

variable {B : Type} [BooleanAlgebra B] {𝒜 : Set (Set ℕ)} {ψ : 𝒜 → B}

private theorem univ_mem (h : IsHomModFin 𝒜 ψ) : (univ : Set ℕ) ∈ 𝒜 := by
  rw [← compl_empty]; exact h.compl_mem h.empty_mem

private theorem union_mem (h : IsHomModFin 𝒜 ψ) {A C : Set ℕ} (hA : A ∈ 𝒜) (hC : C ∈ 𝒜) :
    A ∪ C ∈ 𝒜 := by
  have heq : A ∪ C = (Aᶜ ∩ Cᶜ)ᶜ := by rw [compl_inter, compl_compl, compl_compl]
  rw [heq]; exact h.compl_mem (h.inter_mem (h.compl_mem hA) (h.compl_mem hC))

private theorem map_empty (h : IsHomModFin 𝒜 ψ) : ψ ⟨∅, h.empty_mem⟩ = ⊥ :=
  h.map_finite ⟨∅, h.empty_mem⟩ Set.finite_empty

private theorem map_univ (h : IsHomModFin 𝒜 ψ) : ψ ⟨univ, h.univ_mem⟩ = ⊤ := by
  have heq : (⟨univ, h.univ_mem⟩ : 𝒜) = ⟨(⟨∅, h.empty_mem⟩ : 𝒜).valᶜ, h.compl_mem h.empty_mem⟩ := by
    ext; simp
  rw [heq, h.map_compl ⟨∅, h.empty_mem⟩, h.map_empty, compl_bot]

private theorem map_union (h : IsHomModFin 𝒜 ψ) (A C : 𝒜) :
    ψ ⟨A.val ∪ C.val, h.union_mem A.property C.property⟩ = ψ A ⊔ ψ C := by
  let Ac : 𝒜 := ⟨A.valᶜ, h.compl_mem A.property⟩
  let Cc : 𝒜 := ⟨C.valᶜ, h.compl_mem C.property⟩
  let AcCc : 𝒜 := ⟨Ac.val ∩ Cc.val, h.inter_mem Ac.property Cc.property⟩
  have heq : (⟨A.val ∪ C.val, h.union_mem A.property C.property⟩ : 𝒜) =
      ⟨AcCc.valᶜ, h.compl_mem AcCc.property⟩ := by
    ext x; simp [Ac, Cc, AcCc]
  rw [heq, h.map_compl AcCc, h.map_inter Ac Cc, h.map_compl A, h.map_compl C,
    compl_inf, compl_compl, compl_compl]

private theorem map_mono_almostSub (h : IsHomModFin 𝒜 ψ) {A C : 𝒜} (hAC : AlmostSub A.val C.val) :
    ψ A ≤ ψ C := by
  let Cc : 𝒜 := ⟨C.valᶜ, h.compl_mem C.property⟩
  have hbot : ψ ⟨A.val ∩ Cc.val, h.inter_mem A.property Cc.property⟩ = ⊥ :=
    h.map_finite _ hAC
  rw [h.map_inter A Cc, h.map_compl C] at hbot
  rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot

private theorem infinite_of_ne_bot (h : IsHomModFin 𝒜 ψ) {A : 𝒜} (hne : ψ A ≠ ⊥) :
    A.val.Infinite := fun hfin => hne (h.map_finite A hfin)

end IsHomModFin

/-- Universal one-step extension lemma: given `(𝒜, ψ)` mod Fin, any `S : Set ℕ` and `D : B`
compatible with `𝒜` (`A ⊆* S → ψ A ≤ D` and `S ⊆* C → D ≤ ψ C`), `ψ` extends literally to
`𝒜⟨S⟩` with `S ↦ D`. -/
private theorem extend_hom_one {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (S : Set ℕ) (D : B)
    (hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D)
    (hU : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = D ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  let 𝒜' : Set (Set ℕ) := {Y : Set ℕ | ∃ A C : 𝒜, Y = (A.val ∩ S) ∪ (C.val \ S)}
  have hsub : 𝒜 ⊆ 𝒜' := fun A hA => ⟨⟨A, hA⟩, ⟨A, hA⟩, by
    ext n; by_cases h : n ∈ S <;> simp⟩
  have hS : S ∈ 𝒜' := ⟨⟨univ, hψ.univ_mem⟩, ⟨∅, hψ.empty_mem⟩, by ext n; simp⟩
  have h𝒜'cnt : 𝒜'.Countable := by
    have : Countable 𝒜 := h𝒜cnt.to_subtype
    exact (Set.countable_range fun p : 𝒜 × 𝒜 => (p.1.val ∩ S) ∪ (p.2.val \ S)).mono fun Y hY => by
      rcases hY with ⟨A, C, rfl⟩; exact ⟨(A, C), rfl⟩
  have hwell : ∀ A₁ C₁ A₂ C₂ : 𝒜,
      (((A₁.val ∩ S) ∪ (C₁.val \ S)) \ ((A₂.val ∩ S) ∪ (C₂.val \ S))).Finite →
      ((ψ A₁ ⊓ D) ⊔ (ψ C₁ ⊓ Dᶜ)) ≤ ((ψ A₂ ⊓ D) ⊔ (ψ C₂ ⊓ Dᶜ)) := by
    intro A₁ C₁ A₂ C₂ hfin
    have hS1 : AlmostSub S (A₁.val ∩ A₂.valᶜ)ᶜ :=
      hfin.subset fun n ⟨hnS, hnot⟩ => by
        simp only [mem_compl_iff, mem_inter_iff, not_and, not_not] at hnot
        push Not at hnot
        exact ⟨Or.inl ⟨hnot.1, hnS⟩, fun h => by
          rcases h with ⟨h2, _⟩ | ⟨_, hnS'⟩
          · exact hnot.2 h2
          · exact hnS' hnS⟩
    have hD1 : D ≤ (ψ A₁ ⊓ (ψ A₂)ᶜ)ᶜ := by
      let A₂c : 𝒜 := ⟨A₂.valᶜ, hψ.compl_mem A₂.property⟩
      let A₁₂ : 𝒜 := ⟨A₁.val ∩ A₂c.val, hψ.inter_mem A₁.property A₂c.property⟩
      have := hU ⟨A₁₂.valᶜ, hψ.compl_mem A₁₂.property⟩ hS1
      rwa [hψ.map_compl A₁₂, hψ.map_inter A₁ A₂c, hψ.map_compl A₂] at this
    have hle1 : ψ A₁ ⊓ D ≤ ψ A₂ ⊓ D := by
      refine le_inf ?_ inf_le_right
      have hbot : (ψ A₁ ⊓ (ψ A₂)ᶜ) ⊓ D = ⊥ :=
        disjoint_iff.mp (le_compl_iff_disjoint_left.mp hD1)
      have hbot' : (ψ A₁ ⊓ D) ⊓ (ψ A₂)ᶜ = ⊥ := by
        calc (ψ A₁ ⊓ D) ⊓ (ψ A₂)ᶜ = (ψ A₁ ⊓ (ψ A₂)ᶜ) ⊓ D := by ac_rfl
          _ = ⊥ := hbot
      rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot'
    have hS2 : AlmostSub (C₁.val ∩ C₂.valᶜ) S :=
      hfin.subset fun n ⟨⟨hn1, hn2⟩, hnS⟩ =>
        ⟨Or.inr ⟨hn1, hnS⟩, fun h => by
          rcases h with ⟨_, hnS'⟩ | ⟨h2, _⟩
          · exact hnS hnS'
          · exact hn2 h2⟩
    have hD2 : ψ C₁ ⊓ (ψ C₂)ᶜ ≤ D := by
      let C₂c : 𝒜 := ⟨C₂.valᶜ, hψ.compl_mem C₂.property⟩
      have := hL ⟨C₁.val ∩ C₂c.val, hψ.inter_mem C₁.property C₂c.property⟩ hS2
      rwa [hψ.map_inter C₁ C₂c, hψ.map_compl C₂] at this
    have hle2 : ψ C₁ ⊓ Dᶜ ≤ ψ C₂ ⊓ Dᶜ := by
      refine le_inf ?_ inf_le_right
      have hbot : (ψ C₁ ⊓ Dᶜ) ⊓ (ψ C₂)ᶜ = ⊥ := by
        have hdisj : (ψ C₁ ⊓ (ψ C₂)ᶜ) ⊓ Dᶜ = ⊥ := by
          rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff]
        calc (ψ C₁ ⊓ Dᶜ) ⊓ (ψ C₂)ᶜ = (ψ C₁ ⊓ (ψ C₂)ᶜ) ⊓ Dᶜ := by ac_rfl
          _ = ⊥ := hdisj
      rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at hbot
    exact sup_le_sup hle1 hle2
  let ψ' : 𝒜' → B := fun Y =>
    let A := Classical.choose Y.property
    let C := Classical.choose (Classical.choose_spec Y.property)
    (ψ A ⊓ D) ⊔ (ψ C ⊓ Dᶜ)
  have hψ'_eq : ∀ (Y : 𝒜') (A C : 𝒜), Y.val = (A.val ∩ S) ∪ (C.val \ S) →
      ψ' Y = (ψ A ⊓ D) ⊔ (ψ C ⊓ Dᶜ) := by
    intro Y A C hY
    dsimp only [ψ']
    let A₀ := Classical.choose Y.property
    let C₀ := Classical.choose (Classical.choose_spec Y.property)
    have hY₀ : Y.val = (A₀.val ∩ S) ∪ (C₀.val \ S) :=
      Classical.choose_spec (Classical.choose_spec Y.property)
    have heq : (A₀.val ∩ S) ∪ (C₀.val \ S) = (A.val ∩ S) ∪ (C.val \ S) := hY₀.symm.trans hY
    exact le_antisymm
      (hwell A₀ C₀ A C (by rw [heq, Set.sdiff_self]; exact Set.finite_empty))
      (hwell A C A₀ C₀ (by rw [heq, Set.sdiff_self]; exact Set.finite_empty))
  have h𝒜'_empty : (∅ : Set ℕ) ∈ 𝒜' := hsub hψ.empty_mem
  have h𝒜'_compl : ∀ {Y}, Y ∈ 𝒜' → Yᶜ ∈ 𝒜' := by
    rintro Y ⟨A, C, rfl⟩
    refine ⟨⟨A.valᶜ, hψ.compl_mem A.property⟩, ⟨C.valᶜ, hψ.compl_mem C.property⟩, ?_⟩
    ext n; by_cases h : n ∈ S <;> simp [h]
  have h𝒜'_inter : ∀ {Y Z}, Y ∈ 𝒜' → Z ∈ 𝒜' → Y ∩ Z ∈ 𝒜' := by
    rintro Y Z ⟨A₁, C₁, rfl⟩ ⟨A₂, C₂, rfl⟩
    refine ⟨⟨A₁.val ∩ A₂.val, hψ.inter_mem A₁.property A₂.property⟩,
      ⟨C₁.val ∩ C₂.val, hψ.inter_mem C₁.property C₂.property⟩, ?_⟩
    ext n; by_cases h : n ∈ S <;> simp [h]
  have hcompl_id : ∀ u v : B, ((u ⊓ D) ⊔ (v ⊓ Dᶜ))ᶜ = (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) := by
    intro u v
    rw [compl_sup, compl_inf, compl_inf, compl_compl]
    apply le_antisymm
    · calc (uᶜ ⊔ Dᶜ) ⊓ (vᶜ ⊔ D)
          = ((uᶜ ⊔ Dᶜ) ⊓ vᶜ) ⊔ ((uᶜ ⊔ Dᶜ) ⊓ D) := inf_sup_left _ _ _
        _ = ((uᶜ ⊓ vᶜ) ⊔ (Dᶜ ⊓ vᶜ)) ⊔ ((uᶜ ⊓ D) ⊔ (Dᶜ ⊓ D)) := by
            rw [inf_sup_right, inf_sup_right]
        _ = ((uᶜ ⊓ vᶜ) ⊔ (vᶜ ⊓ Dᶜ)) ⊔ (uᶜ ⊓ D) := by simp [inf_comm Dᶜ vᶜ]
        _ ≤ (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) := by
            refine sup_le (sup_le ?_ le_sup_right) le_sup_left
            calc uᶜ ⊓ vᶜ = (uᶜ ⊓ vᶜ) ⊓ (D ⊔ Dᶜ) := by simp
              _ = ((uᶜ ⊓ vᶜ) ⊓ D) ⊔ ((uᶜ ⊓ vᶜ) ⊓ Dᶜ) := inf_sup_left _ _ _
              _ ≤ (uᶜ ⊓ D) ⊔ (vᶜ ⊓ Dᶜ) :=
                sup_le_sup (inf_le_inf_right D inf_le_left) (inf_le_inf_right Dᶜ inf_le_right)
    · refine sup_le ?_ ?_
      · exact le_inf (inf_le_left.trans le_sup_left) (inf_le_right.trans le_sup_right)
      · exact le_inf (inf_le_right.trans le_sup_right) (inf_le_left.trans le_sup_left)
  have hinf_id : ∀ u₁ v₁ u₂ v₂ : B,
      ((u₁ ⊓ D) ⊔ (v₁ ⊓ Dᶜ)) ⊓ ((u₂ ⊓ D) ⊔ (v₂ ⊓ Dᶜ)) =
      ((u₁ ⊓ u₂) ⊓ D) ⊔ ((v₁ ⊓ v₂) ⊓ Dᶜ) := by
    intro u₁ v₁ u₂ v₂
    rw [inf_sup_left, inf_sup_right, inf_sup_right]
    have h1 : (u₁ ⊓ D) ⊓ (u₂ ⊓ D) = (u₁ ⊓ u₂) ⊓ D := by ac_rfl
    have h2 : (v₁ ⊓ Dᶜ) ⊓ (u₂ ⊓ D) = ⊥ := by
      calc (v₁ ⊓ Dᶜ) ⊓ (u₂ ⊓ D) = (v₁ ⊓ u₂) ⊓ (Dᶜ ⊓ D) := by ac_rfl
        _ = ⊥ := by simp
    have h3 : (u₁ ⊓ D) ⊓ (v₂ ⊓ Dᶜ) = ⊥ := by
      calc (u₁ ⊓ D) ⊓ (v₂ ⊓ Dᶜ) = (u₁ ⊓ v₂) ⊓ (D ⊓ Dᶜ) := by ac_rfl
        _ = ⊥ := by simp
    have h4 : (v₁ ⊓ Dᶜ) ⊓ (v₂ ⊓ Dᶜ) = (v₁ ⊓ v₂) ⊓ Dᶜ := by ac_rfl
    rw [h1, h2, h3, h4, sup_bot_eq, bot_sup_eq]
  have hψ'_ok : IsHomModFin 𝒜' ψ' :=
    { empty_mem := h𝒜'_empty
      compl_mem := h𝒜'_compl
      inter_mem := h𝒜'_inter
      map_compl := fun Y => by
        rcases Y.property with ⟨A, C, hY⟩
        have hYc : Y.valᶜ = (A.valᶜ ∩ S) ∪ (C.valᶜ \ S) := by
          rw [hY]; ext n; by_cases h : n ∈ S <;> simp [h]
        rw [hψ'_eq ⟨Y.valᶜ, h𝒜'_compl Y.property⟩ ⟨A.valᶜ, hψ.compl_mem A.property⟩
          ⟨C.valᶜ, hψ.compl_mem C.property⟩ hYc,
          hψ'_eq Y A C hY, hψ.map_compl, hψ.map_compl, hcompl_id]
      map_inter := fun Y Z => by
        rcases Y.property with ⟨A₁, C₁, hY⟩
        rcases Z.property with ⟨A₂, C₂, hZ⟩
        have hYZ : Y.val ∩ Z.val = ((A₁.val ∩ A₂.val) ∩ S) ∪ ((C₁.val ∩ C₂.val) \ S) := by
          rw [hY, hZ]; ext n; by_cases h : n ∈ S <;> simp [h]
        rw [hψ'_eq ⟨Y.val ∩ Z.val, h𝒜'_inter Y.property Z.property⟩
          ⟨A₁.val ∩ A₂.val, hψ.inter_mem A₁.property A₂.property⟩
          ⟨C₁.val ∩ C₂.val, hψ.inter_mem C₁.property C₂.property⟩ hYZ,
          hψ'_eq Y A₁ C₁ hY, hψ'_eq Z A₂ C₂ hZ, hψ.map_inter, hψ.map_inter, hinf_id]
      map_finite := fun Y hfin => by
        rcases Y.property with ⟨A, C, hY⟩
        rw [hψ'_eq Y A C hY]
        have hfin' : (((A.val ∩ S) ∪ (C.val \ S)) \
            (((∅ : Set ℕ) ∩ S) ∪ ((∅ : Set ℕ) \ S))).Finite := by
          rw [← hY]; exact hfin.subset Set.sdiff_subset
        have hle := hwell A C ⟨∅, hψ.empty_mem⟩ ⟨∅, hψ.empty_mem⟩ hfin'
        simp only [hψ.map_empty, bot_inf_eq, bot_sup_eq] at hle
        exact le_bot_iff.mp hle }
  refine ⟨𝒜', ψ', hsub, hS, h𝒜'cnt, hψ'_ok, ?_, ?_⟩
  · rw [hψ'_eq ⟨S, hS⟩ ⟨univ, hψ.univ_mem⟩ ⟨∅, hψ.empty_mem⟩ (by ext n; simp),
      hψ.map_univ, hψ.map_empty]
    simp
  · intro A hA
    rw [hψ'_eq ⟨A, hsub hA⟩ ⟨A, hA⟩ ⟨A, hA⟩ (by ext n; by_cases h : n ∈ S <;> simp),
      ← inf_sup_left, sup_compl_eq_top, inf_top_eq]

/-! ### Section 4: The three extension steps (Forth, Back, P-ideal) -/

/-- Step 1 (Forth): add any `S : Set ℕ` to the domain of `(𝒜, ψ)` using F-space separation. -/
private theorem forth_step {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → Clopens X} (hψ : IsHomModFin 𝒜 ψ)
    (S : Set ℕ) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → Clopens X) (hsub : 𝒜 ⊆ 𝒜'),
      S ∈ 𝒜' ∧ 𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  let L : Set 𝒜 := {A : 𝒜 | AlmostSub A.val S}
  let U : Set 𝒜 := {C : 𝒜 | AlmostSub S C.val}
  have hLne : L.Nonempty := ⟨⟨∅, hψ.empty_mem⟩, by
    change AlmostSub ∅ S; simp [AlmostSub]⟩
  have hUne : U.Nonempty := ⟨⟨univ, hψ.univ_mem⟩, by
    change AlmostSub S univ; simp [AlmostSub]⟩
  have : Nonempty L := hLne.to_subtype
  have : Nonempty U := hUne.to_subtype
  obtain ⟨eL, heL⟩ := exists_surjective_nat L
  obtain ⟨eU, heU⟩ := exists_surjective_nat U
  obtain ⟨D, hDL, hDU⟩ := fspace_clopen_sep (fun i => ψ (eL i).val) (fun j => ψ (eU j).val)
    fun i j => hψ.map_mono_almostSub (almostSub_trans (eL i).property (eU j).property)
  have hL' : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D := fun A hA => by
    obtain ⟨i, hi⟩ := heL ⟨A, hA⟩
    have := hDL i; simpa [hi] using this
  have hU' : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C := fun C hC => by
    obtain ⟨j, hj⟩ := heU ⟨C, hC⟩
    have := hDU j; simpa [hj] using this
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, _, hag⟩ := extend_hom_one h𝒜cnt hψ S D hL' hU'
  exact ⟨𝒜', ψ', hsub, hS, hcnt, hok, hag⟩

/-- Step 2 (Back): hit any `D : Clopens X` in the range by splitting countable infinite sets. -/
private theorem back_step {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (D : B) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (S : Set ℕ) (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = D ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  let P : Set 𝒜 := {A : 𝒜 | ¬ ψ A ≤ D}
  let Q : Set 𝒜 := {C : 𝒜 | ¬ D ≤ ψ C}
  let eP : ℕ → Option P := fun n =>
    if h : P.Nonempty then
      have : Nonempty P := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P)) (Nat.unpair n).1)
    else none
  let eQ : ℕ → Option Q := fun n =>
    if h : Q.Nonempty then
      have : Nonempty Q := h.to_subtype
      some ((Classical.choose (exists_surjective_nat Q)) (Nat.unpair n).1)
    else none
  have hpickQ : ∀ (k m : ℕ), ∃ u : ℕ, m ≤ u ∧
      ∀ C : Q, eQ k = some C → u ∈ C.val.valᶜ := by
    intro k m
    cases h : eQ k with
    | none => exact ⟨m, le_rfl, fun _ hq => by simp at hq⟩
    | some C =>
      have hne : ψ ⟨C.val.valᶜ, hψ.compl_mem C.val.property⟩ ≠ ⊥ := by
        rw [hψ.map_compl]; intro hbot
        exact C.property (by rw [← compl_compl (ψ C.val), hbot, compl_bot]; exact le_top)
      obtain ⟨u, hu, hum⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      exact ⟨u, hum.le, fun C' hC => by cases hC; exact hu⟩
  have hpickP : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ A : P, eP k = some A → v ∈ A.val.val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hp => by simp at hp⟩
    | some A =>
      have hne : ψ A.val ≠ ⊥ := fun hbot => A.property (hbot ▸ bot_le)
      obtain ⟨v, hv, hvm⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      exact ⟨v, hvm.le, fun A' hA => by cases hA; exact hv⟩
  let uv : ℕ → ℕ × ℕ := Nat.rec
    (let u0 := Classical.choose (hpickQ 0 0)
     let v0 := Classical.choose (hpickP 0 (u0 + 1))
     (u0, v0))
    (fun k prev =>
     let uk := Classical.choose (hpickQ (k + 1) (prev.2 + 1))
     let vk := Classical.choose (hpickP (k + 1) (uk + 1))
     (uk, vk))
  have huv_lt : ∀ k : ℕ, (uv k).1 < (uv k).2 := by
    intro k; cases k with
    | zero => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickP 0 _)).1
    | succ k => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickP (k + 1) _)).1
  have huv_step : ∀ k : ℕ, (uv k).2 < (uv (k + 1)).1 := fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ (k + 1) ((uv k).2 + 1))).1
  have huv_mono1 : StrictMono (fun k => (uv k).1) :=
    strictMono_nat_of_lt_succ fun k => (huv_lt k).trans (huv_step k)
  have huv_mono2 : StrictMono (fun k => (uv k).2) :=
    strictMono_nat_of_lt_succ fun k => (huv_step k).trans (huv_lt (k + 1))
  have huv_disj : ∀ j k : ℕ, (uv j).1 ≠ (uv k).2 := by
    intro j k heq
    rcases le_or_gt j k with hjk | hkj
    · have := (huv_mono1.monotone hjk).trans_lt (huv_lt k); omega
    · have := (huv_mono2.monotone (Nat.le_pred_of_lt hkj)).trans_lt
        (by simpa [Nat.sub_add_cancel (Nat.zero_lt_of_lt hkj)] using huv_step (j - 1))
      omega
  have hu_spec : ∀ (k : ℕ) (C : Q), eQ k = some C → (uv k).1 ∈ C.val.valᶜ := by
    intro k C hC; cases k with
    | zero => exact (Classical.choose_spec (hpickQ 0 0)).2 C hC
    | succ k => exact (Classical.choose_spec (hpickQ (k + 1) ((uv k).2 + 1))).2 C hC
  have hv_spec : ∀ (k : ℕ) (A : P), eP k = some A → (uv k).2 ∈ A.val.val := by
    intro k A hA; cases k with
    | zero => exact (Classical.choose_spec (hpickP 0 _)).2 A hA
    | succ k => exact (Classical.choose_spec (hpickP (k + 1) _)).2 A hA
  let S : Set ℕ := {n | ∃ k, (eQ k).isSome ∧ n = (uv k).1}
  have hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ D := by
    intro A hAS
    by_contra hnot
    have hPne : P.Nonempty := ⟨A, hnot⟩
    have : Nonempty P := hPne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P) ⟨A, hnot⟩
    have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).2) :=
      huv_mono2.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (A.val \ S).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨A, hnot⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨hv_spec (Nat.pair m t) ⟨A, hnot⟩ hePt, fun ⟨k, _, heq⟩ =>
        huv_disj k (Nat.pair m t) heq.symm⟩)
    exact hinf hAS
  have hU : ∀ C : 𝒜, AlmostSub S C.val → D ≤ ψ C := by
    intro C hSC
    by_contra hnot
    have hQne : Q.Nonempty := ⟨C, hnot⟩
    have : Nonempty Q := hQne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat Q) ⟨C, hnot⟩
    have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).1) :=
      huv_mono1.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (S \ C.val).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have heQt : eQ (Nat.pair m t) = some ⟨C, hnot⟩ := by
        simp only [eQ, hQne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨⟨Nat.pair m t, by simp [heQt], rfl⟩, hu_spec (Nat.pair m t) ⟨C, hnot⟩ heQt⟩)
    exact hinf hSC
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, hSD, hag⟩ := extend_hom_one h𝒜cnt hψ S D hL hU
  exact ⟨𝒜', ψ', hsub, S, hS, hcnt, hok, hSD, hag⟩

/-- Step 3 (P-ideal): given a sequence `K : ℕ → 𝒜` in `ker ψ`, adjoin `S ∈ ker ψ'` with
`∀ n, K n ⊆* S`. -/
private theorem pideal_step {B : Type} [BooleanAlgebra B]
    {𝒜 : Set (Set ℕ)} (h𝒜cnt : 𝒜.Countable) {ψ : 𝒜 → B} (hψ : IsHomModFin 𝒜 ψ)
    (K : ℕ → 𝒜) (hK : ∀ n, ψ (K n) = ⊥) :
    ∃ (𝒜' : Set (Set ℕ)) (ψ' : 𝒜' → B) (hsub : 𝒜 ⊆ 𝒜') (S : Set ℕ) (hS : S ∈ 𝒜'),
      𝒜'.Countable ∧ IsHomModFin 𝒜' ψ' ∧ ψ' ⟨S, hS⟩ = ⊥ ∧ (∀ n, AlmostSub (K n).val S) ∧
      ∀ (A : Set ℕ) (hA : A ∈ 𝒜), ψ' ⟨A, hsub hA⟩ = ψ ⟨A, hA⟩ := by
  classical
  have : Countable 𝒜 := h𝒜cnt.to_subtype
  have hKunion : ∀ k : ℕ,
      ∃ Ku : 𝒜, Ku.val = (⋃ i ∈ Finset.range (k + 1), (K i).val) ∧ ψ Ku = ⊥ := by
    intro k
    induction k with
    | zero => exact ⟨K 0, by simp, hK 0⟩
    | succ k ih =>
      obtain ⟨Ku, hKu, hKubot⟩ := ih
      refine ⟨⟨Ku.val ∪ (K (k + 1)).val, hψ.union_mem Ku.property (K (k + 1)).property⟩, ?_, ?_⟩
      · dsimp only
        rw [hKu]
        ext n
        simp only [mem_union, mem_iUnion, Finset.mem_range, Nat.lt_succ_iff]
        constructor
        · rintro (⟨i, hi, hn⟩ | hn)
          · exact ⟨i, by omega, hn⟩
          · exact ⟨k + 1, le_rfl, hn⟩
        · rintro ⟨i, hi, hn⟩
          rcases eq_or_lt_of_le hi with rfl | hlt
          · exact Or.inr hn
          · exact Or.inl ⟨i, by omega, hn⟩
      · rw [hψ.map_union, hKubot, hK (k + 1), bot_sup_eq]
  let P : Set 𝒜 := {A : 𝒜 | ψ A ≠ ⊥}
  let eP : ℕ → Option P := fun n =>
    if h : P.Nonempty then
      have : Nonempty P := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P)) (Nat.unpair n).1)
    else none
  have hpick : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ A : P, eP k = some A → v ∈ A.val.val \ ⋃ i ∈ Finset.range (k + 1), (K i).val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hA => by simp at hA⟩
    | some A =>
      obtain ⟨Ku, hKu, hKubot⟩ := hKunion k
      let Kuc : 𝒜 := ⟨Ku.valᶜ, hψ.compl_mem Ku.property⟩
      have hne : ψ ⟨A.val.val ∩ Kuc.val, hψ.inter_mem A.val.property Kuc.property⟩ ≠ ⊥ := by
        rw [hψ.map_inter A.val Kuc, hψ.map_compl Ku, hKubot, compl_bot, inf_top_eq]
        exact A.property
      obtain ⟨v, hv, hvm⟩ := (hψ.infinite_of_ne_bot hne).exists_gt m
      refine ⟨v, hvm.le, fun A' hA => by cases hA; rw [← hKu]; exact hv⟩
  let seq : ℕ → ℕ := Nat.rec
    (Classical.choose (hpick 0 0))
    (fun k prev => Classical.choose (hpick (k + 1) (prev + 1)))
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpick (k + 1) (seq k + 1))).1
  have hspec : ∀ (k : ℕ) (A : P), eP k = some A →
      seq k ∈ A.val.val \ ⋃ i ∈ Finset.range (k + 1), (K i).val := by
    intro k A hA; cases k with
    | zero => exact (Classical.choose_spec (hpick 0 0)).2 A hA
    | succ k => exact (Classical.choose_spec (hpick (k + 1) (seq k + 1))).2 A hA
  let E : Set ℕ := {n | ∃ k, (eP k).isSome ∧ n = seq k}
  let S : Set ℕ := Eᶜ
  have hKS : ∀ n : ℕ, AlmostSub (K n).val S := fun n => by
    have hsub : (K n).val \ S ⊆ (Finset.range n).image seq := by
      rintro m ⟨hmK, hmS⟩
      rw [mem_compl_iff, not_not] at hmS
      rcases hmS with ⟨k, hk, rfl⟩
      rcases Option.isSome_iff_exists.mp hk with ⟨A, hA⟩
      by_contra hnot
      have hnk : n ≤ k := by
        by_contra hlt
        exact hnot (Finset.mem_coe.mpr
          (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
      exact (hspec k A hA).2 (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (by omega), hmK⟩)
    exact ((Finset.range n).image seq).finite_toSet.subset hsub
  have hL : ∀ A : 𝒜, AlmostSub A.val S → ψ A ≤ ⊥ := by
    intro A hAS
    by_contra hnot
    have hne : ψ A ≠ ⊥ := fun hbot => hnot (hbot ▸ le_rfl)
    have hPne : P.Nonempty := ⟨A, hne⟩
    have : Nonempty P := hPne.to_subtype
    obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P) ⟨A, hne⟩
    have hinj : Injective (fun t : ℕ => seq (Nat.pair m t)) :=
      hmono.injective.comp fun t₁ t₂ ht => by
        have := congrArg Nat.unpair ht
        simp only [Nat.unpair_pair, Prod.mk.injEq] at this
        exact this.2
    have hinf : (A.val \ S).Infinite := (Set.infinite_range_of_injective hinj).mono (by
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨A, hne⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨(hspec (Nat.pair m t) ⟨A, hne⟩ hePt).1,
        fun hS => hS ⟨Nat.pair m t, by simp [hePt], rfl⟩⟩)
    exact hinf hAS
  obtain ⟨𝒜', ψ', hsub, hS, hcnt, hok, hSbot, hag⟩ :=
    extend_hom_one h𝒜cnt hψ S ⊥ hL (fun _ _ => bot_le)
  exact ⟨𝒜', ψ', hsub, S, hS, hcnt, hok, hSbot, hKS, hag⟩

/-! ### Section 5: `ω₁`-back-and-forth construction of the P-ideal surjection `ψ` under CH -/

private abbrev HomStage (B : Type) [BooleanAlgebra B] : Type :=
  {p : Set (Set ℕ) × (Set ℕ → B) // p.1.Countable ∧ IsHomModFin p.1 (fun A => p.2 A.val)}

open Classical in
private noncomputable def baseHomStage (B : Type) [BooleanAlgebra B] : HomStage B :=
  ⟨({∅, univ}, fun A => if A = ∅ then ⊥ else ⊤),
    ((Set.finite_singleton (univ : Set ℕ)).insert ∅).countable,
    { empty_mem := Or.inl rfl
      compl_mem := by
        rintro A (rfl | rfl)
        · exact Or.inr compl_empty
        · exact Or.inl compl_univ
      inter_mem := by
        rintro A C (rfl | rfl) (rfl | rfl) <;> simp
      map_compl := fun ⟨A, hA⟩ => by
        dsimp only
        rcases hA with rfl | rfl
        · simp [Set.univ_nonempty.ne_empty]
        · simp [Set.univ_nonempty.ne_empty]
      map_inter := fun ⟨A, hA⟩ ⟨C, hC⟩ => by
        dsimp only
        rcases hA with rfl | rfl <;> rcases hC with rfl | rfl <;> simp [Set.univ_nonempty.ne_empty]
      map_finite := fun ⟨A, hA⟩ hfin => by
        dsimp only
        rcases hA with rfl | rfl
        · simp
        · exact (Set.infinite_univ hfin).elim }⟩

private theorem union_coherent_hom_stage {B : Type} [BooleanAlgebra B]
    (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, HomStage B)
    (hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
      (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
      ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A) :
    ∃ st : HomStage B,
      (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
      (∀ β (hβ : β < α), ∀ A ∈ (prev β hβ).val.1, st.val.2 A = (prev β hβ).val.2 A) := by
  classical
  let base := baseHomStage B
  let 𝒜_prev : Set (Set ℕ) := base.val.1 ∪ ⋃ β : Set.Iio α, (prev β.val β.property).val.1
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have h𝒜_cnt : 𝒜_prev.Countable :=
    base.property.1.union (Set.countable_iUnion fun β => (prev β.val β.property).property.1)
  let ψ_prev : Set ℕ → B := fun A =>
    if h : ∃ β : Set.Iio α, A ∈ (prev β.val β.property).val.1 then
      (prev (Classical.choose h).val (Classical.choose h).property).val.2 A
    else base.val.2 A
  have hψ_agree : ∀ (β : TopologyByExample.OmegaOne) (hβ : β < α) (A : Set ℕ),
      A ∈ (prev β hβ).val.1 → ψ_prev A = (prev β hβ).val.2 A := by
    intro β hβ A hA
    have hex : ∃ γ : Set.Iio α, A ∈ (prev γ.val γ.property).val.1 := ⟨⟨β, hβ⟩, hA⟩
    simp only [ψ_prev, hex, ↓reduceDIte]
    set γ := Classical.choose hex
    have hγ : A ∈ (prev γ.val γ.property).val.1 := Classical.choose_spec hex
    rcases le_total γ.val β with hle | hle
    · exact ((hcoh γ.val γ.property β hβ hle).2 A hγ).symm
    · exact (hcoh β hβ γ.val γ.property hle).2 A hA
  have h𝒜_empty : (∅ : Set ℕ) ∈ 𝒜_prev := Or.inl base.property.2.empty_mem
  have h𝒜_compl : ∀ {A}, A ∈ 𝒜_prev → Aᶜ ∈ 𝒜_prev := by
    rintro A (hA | hA)
    · exact Or.inl (base.property.2.compl_mem hA)
    · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp hA
      exact Or.inr (Set.mem_iUnion.mpr ⟨β, (prev β.val β.property).property.2.compl_mem hβ⟩)
  have h𝒜_inter : ∀ {A C}, A ∈ 𝒜_prev → C ∈ 𝒜_prev → A ∩ C ∈ 𝒜_prev := by
    rintro A C hA hC
    by_cases h1 : ∃ β : Set.Iio α, A ∈ (prev β.val β.property).val.1
    · obtain ⟨β₁, hβ₁⟩ := h1
      by_cases h2 : ∃ β : Set.Iio α, C ∈ (prev β.val β.property).val.1
      · obtain ⟨β₂, hβ₂⟩ := h2
        rcases le_total β₁.val β₂.val with hle | hle
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₂,
            (prev β₂.val β₂.property).property.2.inter_mem
              ((hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁) hβ₂⟩)
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁,
            (prev β₁.val β₁.property).property.2.inter_mem hβ₁
              ((hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂)⟩)
      · rcases hC with hC | hC
        · rcases hC with rfl | rfl
          · exact Or.inl (by simp [base, baseHomStage])
          · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁, by simpa using hβ₁⟩)
        · exact (h2 (Set.mem_iUnion.mp hC)).elim
    · rcases hA with hA | hA
      · rcases hA with rfl | rfl
        · exact Or.inl (by simp [base, baseHomStage])
        · simpa using hC
      · exact (h1 (Set.mem_iUnion.mp hA)).elim
  have hok : IsHomModFin 𝒜_prev (fun A => ψ_prev A.val) :=
    { empty_mem := h𝒜_empty
      compl_mem := h𝒜_compl
      inter_mem := h𝒜_inter
      map_compl := fun A => by
        by_cases hex : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          have hc : A.valᶜ ∈ (prev β.val β.property).val.1 :=
            (prev β.val β.property).property.2.compl_mem hβ
          rw [hψ_agree β.val β.property A.val hβ, hψ_agree β.val β.property A.valᶜ hc]
          exact (prev β.val β.property).property.2.map_compl ⟨A.val, hβ⟩
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          have hexc : ¬ ∃ β : Set.Iio α, A.valᶜ ∈ (prev β.val β.property).val.1 := by
            rintro ⟨β, hβ⟩
            exact hex ⟨β, by simpa using (prev β.val β.property).property.2.compl_mem hβ⟩
          simp only [ψ_prev, hex, hexc, ↓reduceDIte]
          exact base.property.2.map_compl ⟨A.val, hA0⟩
      map_inter := fun A C => by
        by_cases h1 : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β₁, hβ₁⟩ := h1
          by_cases h2 : ∃ β : Set.Iio α, C.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, hβ₂⟩ := h2
            rcases le_total β₁.val β₂.val with hle | hle
            · have hA₂ := (hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁
              have hAC := (prev β₂.val β₂.property).property.2.inter_mem hA₂ hβ₂
              rw [hψ_agree β₂.val β₂.property A.val hA₂, hψ_agree β₂.val β₂.property C.val hβ₂,
                hψ_agree β₂.val β₂.property (A.val ∩ C.val) hAC]
              exact (prev β₂.val β₂.property).property.2.map_inter ⟨A.val, hA₂⟩ ⟨C.val, hβ₂⟩
            · have hC₁ := (hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂
              have hAC := (prev β₁.val β₁.property).property.2.inter_mem hβ₁ hC₁
              rw [hψ_agree β₁.val β₁.property A.val hβ₁, hψ_agree β₁.val β₁.property C.val hC₁,
                hψ_agree β₁.val β₁.property (A.val ∩ C.val) hAC]
              exact (prev β₁.val β₁.property).property.2.map_inter ⟨A.val, hβ₁⟩ ⟨C.val, hC₁⟩
          · have hC0 : C.val ∈ base.val.1 :=
              C.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            rcases hC0 with hC0 | hC0
            · exact (h2 ⟨β₁, hC0 ▸ (prev β₁.val β₁.property).property.2.empty_mem⟩).elim
            · exact (h2 ⟨β₁, hC0 ▸ (prev β₁.val β₁.property).property.2.univ_mem⟩).elim
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => h1 (Set.mem_iUnion.mp h)
          by_cases h2 : ∃ β : Set.Iio α, C.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, _⟩ := h2
            rcases hA0 with hA0 | hA0
            · exact (h1 ⟨β₂, hA0 ▸ (prev β₂.val β₂.property).property.2.empty_mem⟩).elim
            · exact (h1 ⟨β₂, hA0 ▸ (prev β₂.val β₂.property).property.2.univ_mem⟩).elim
          · have hC0 : C.val ∈ base.val.1 :=
              C.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            have h12 : ¬ ∃ β : Set.Iio α, A.val ∩ C.val ∈ (prev β.val β.property).val.1 := by
              rintro ⟨β, _⟩
              rcases hA0 with hA0 | hA0
              · exact h1 ⟨β, hA0 ▸ (prev β.val β.property).property.2.empty_mem⟩
              · exact h1 ⟨β, hA0 ▸ (prev β.val β.property).property.2.univ_mem⟩
            simp only [ψ_prev, h1, h2, h12, ↓reduceDIte]
            exact base.property.2.map_inter ⟨A.val, hA0⟩ ⟨C.val, hC0⟩
      map_finite := fun A hfin => by
        by_cases hex : ∃ β : Set.Iio α, A.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hψ_agree β.val β.property A.val hβ]
          exact (prev β.val β.property).property.2.map_finite ⟨A.val, hβ⟩ hfin
        · have hA0 : A.val ∈ base.val.1 :=
            A.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          simp only [ψ_prev, hex, ↓reduceDIte]
          exact base.property.2.map_finite ⟨A.val, hA0⟩ hfin }
  refine ⟨⟨(𝒜_prev, ψ_prev), h𝒜_cnt, hok⟩, ?_, ?_⟩
  · intro β hβ A hA
    exact Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hA⟩)
  · intro β hβ A hA
    exact hψ_agree β hβ A hA

private theorem advance_hom_stage {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X] [FSpace X]
    (st0 : HomStage (Clopens X)) (S_target : Set ℕ) (D_target : Clopens X)
    (K_target : ℕ → Set ℕ) :
    ∃ st : HomStage (Clopens X),
      st0.val.1 ⊆ st.val.1 ∧
      (∀ A ∈ st0.val.1, st.val.2 A = st0.val.2 A) ∧
      S_target ∈ st.val.1 ∧
      (∃ S ∈ st.val.1, st.val.2 S = D_target) ∧
      ((∀ n, K_target n ∈ st0.val.1 ∧ st0.val.2 (K_target n) = ⊥) →
        ∃ S ∈ st.val.1, st.val.2 S = ⊥ ∧ ∀ n, AlmostSub (K_target n) S) := by
  classical
  obtain ⟨𝒜₁, ψ₁, hsub1, hSt, hcnt1, hok1, hag1⟩ :=
    forth_step st0.property.1 st0.property.2 S_target
  obtain ⟨𝒜₂, ψ₂, hsub2, S_back, hSb, hcnt2, hok2, hSbD, hag2⟩ :=
    back_step hcnt1 hok1 D_target
  by_cases hK : ∀ n, K_target n ∈ st0.val.1 ∧ st0.val.2 (K_target n) = ⊥
  · let K₂ : ℕ → 𝒜₂ := fun n => ⟨K_target n, hsub2 (hsub1 (hK n).1)⟩
    have hK₂ : ∀ n, ψ₂ (K₂ n) = ⊥ := fun n => by
      dsimp only [K₂]
      rw [hag2 _ (hsub1 (hK n).1), hag1 _ (hK n).1]
      exact (hK n).2
    obtain ⟨𝒜₃, ψ₃, hsub3, S_p, hSp, hcnt3, hok3, hSpbot, hKS, hag3⟩ :=
      pideal_step hcnt2 hok2 K₂ hK₂
    let g₃ : Set ℕ → Clopens X := fun A => if h : A ∈ 𝒜₃ then ψ₃ ⟨A, h⟩ else ⊥
    have hg₃ : IsHomModFin 𝒜₃ (fun A => g₃ A.val) := by
      convert hok3 using 1; ext A; simp [g₃, A.property]
    refine ⟨⟨(𝒜₃, g₃), hcnt3, hg₃⟩, hsub1.trans (hsub2.trans hsub3), ?_,
      hsub3 (hsub2 hSt), ⟨S_back, hsub3 hSb, ?_⟩, fun _ => ⟨S_p, hSp, ?_, hKS⟩⟩
    · intro A hA
      have h3 := hsub3 (hsub2 (hsub1 hA))
      simp only [g₃, h3, ↓reduceDIte]
      rw [hag3 _ (hsub2 (hsub1 hA)), hag2 _ (hsub1 hA), hag1 _ hA]
    · simp only [g₃, hsub3 hSb, ↓reduceDIte]
      rw [hag3 _ hSb, hSbD]
    · simp only [g₃, hSp, ↓reduceDIte]; exact hSpbot
  · let g₂ : Set ℕ → Clopens X := fun A => if h : A ∈ 𝒜₂ then ψ₂ ⟨A, h⟩ else ⊥
    have hg₂ : IsHomModFin 𝒜₂ (fun A => g₂ A.val) := by
      convert hok2 using 1; ext A; simp [g₂, A.property]
    refine ⟨⟨(𝒜₂, g₂), hcnt2, hg₂⟩, hsub1.trans hsub2, ?_,
      hsub2 hSt, ⟨S_back, hSb, ?_⟩, fun h => (hK h).elim⟩
    · intro A hA
      have h2 := hsub2 (hsub1 hA)
      simp only [g₂, h2, ↓reduceDIte]
      rw [hag2 _ (hsub1 hA), hag1 _ hA]
    · simp only [g₂, hSb, ↓reduceDIte]; exact hSbD

/-- Under CH (`𝔠 = ℵ₁`), for any compact zero-dimensional Hausdorff F-space `X` with
`#Clopens X ≤ 𝔠`, there exists a surjective Boolean homomorphism `ψ : Set ℕ → Clopens X`
vanishing on finite sets whose kernel is a P-ideal. -/
private theorem exists_pideal_surjection_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (X : Type) [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [FSpace X] (hcard : #(Clopens X) ≤ (𝔠 : Cardinal.{0})) :
    ∃ ψ : Set ℕ → Clopens X,
      (∀ A, ψ Aᶜ = (ψ A)ᶜ) ∧
      (∀ A C, ψ (A ∩ C) = ψ A ⊓ ψ C) ∧
      (∀ A, A.Finite → ψ A = ⊥) ∧
      Surjective ψ ∧
      (∀ K : ℕ → Set ℕ, (∀ n, ψ (K n) = ⊥) → ∃ S : Set ℕ, ψ S = ⊥ ∧ ∀ n, AlmostSub (K n) S) := by
  classical
  have hle_set : #(Set ℕ) ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, hch]
  obtain ⟨embSet⟩ := (Cardinal.le_def (Set ℕ) TopologyByExample.OmegaOne).mp hle_set
  let eSet : TopologyByExample.OmegaOne → Set ℕ := Function.invFun embSet
  have heSet : Surjective eSet := Function.invFun_surjective embSet.injective
  have hle_clop : #(Clopens X) ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]; exact hcard
  obtain ⟨embClop⟩ := (Cardinal.le_def (Clopens X) TopologyByExample.OmegaOne).mp hle_clop
  let eClop : TopologyByExample.OmegaOne → Clopens X := Function.invFun embClop
  have heClop : Surjective eClop := Function.invFun_surjective embClop.injective
  have hcard_seq : #(ℕ → Set ℕ) = #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]
    calc #(ℕ → Set ℕ) = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by
          simp [Cardinal.prod_const, Cardinal.mk_set, Cardinal.two_power_aleph0]
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  have hcard_pair : #(TopologyByExample.OmegaOne × TopologyByExample.OmegaOne) =
      #TopologyByExample.OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne]
    exact Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨eqSeq⟩ := Cardinal.eq.mp hcard_seq
  obtain ⟨eqPair⟩ := Cardinal.eq.mp hcard_pair
  let eSeq : TopologyByExample.OmegaOne → (ℕ → Set ℕ) := fun α => eqSeq.symm (eqPair.symm α).1
  have heSeq_cofinal : ∀ (f : ℕ → Set ℕ) (β : TopologyByExample.OmegaOne),
      ∃ α : TopologyByExample.OmegaOne, β < α ∧ eSeq α = f := by
    intro f β
    by_contra hall
    push Not at hall
    let g : TopologyByExample.OmegaOne → Set.Iic β := fun γ =>
      ⟨eqPair (eqSeq f, γ), by
        by_contra hnot
        have hlt : β < eqPair (eqSeq f, γ) := lt_of_not_ge hnot
        exact hall _ hlt (by simp [eSeq])⟩
    have hginj : Injective g := fun γ₁ γ₂ h => by
      have h1 : eqPair (eqSeq f, γ₁) = eqPair (eqSeq f, γ₂) := congrArg Subtype.val h
      have h2 := eqPair.injective h1
      exact (Prod.mk.inj h2).2
    have hIic_cnt : (Set.Iic β).Countable := by
      have hIic : Set.Iic β = insert β (Set.Iio β) := by ext x; simp [le_iff_eq_or_lt]
      rw [hIic]; exact (TopologyByExample.OmegaOne.countable_Iio β).insert β
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ :=
      (Cardinal.mk_le_of_injective hginj).trans (Cardinal.le_aleph0_iff_set_countable.mpr hIic_cnt)
    rw [mk_omegaOne] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one
  have hstep_ex : ∀ (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, HomStage (Clopens X)),
      (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A) →
      ∃ st : HomStage (Clopens X),
        (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
        (∀ β (hβ : β < α), ∀ A ∈ (prev β hβ).val.1, st.val.2 A = (prev β hβ).val.2 A) ∧
        eSet α ∈ st.val.1 ∧
        (∃ S ∈ st.val.1, st.val.2 S = eClop α) ∧
        ((∀ n, ∃ β : Set.Iio α, eSeq α n ∈ (prev β.val β.property).val.1 ∧
            (prev β.val β.property).val.2 (eSeq α n) = ⊥) →
          ∃ S ∈ st.val.1, st.val.2 S = ⊥ ∧ ∀ n, AlmostSub (eSeq α n) S) := by
    intro α prev hcoh
    obtain ⟨st0, h0sub, h0ag⟩ := union_coherent_hom_stage α prev hcoh
    obtain ⟨st, hsub, hag, hSe, hCl, hPi⟩ := advance_hom_stage st0 (eSet α) (eClop α) (eSeq α)
    refine ⟨st, fun β hβ => (h0sub β hβ).trans hsub,
      fun β hβ A hA => (hag A (h0sub β hβ hA)).trans (h0ag β hβ A hA), hSe, hCl, ?_⟩
    intro hK
    refine hPi fun n => ?_
    obtain ⟨⟨β, hβ⟩, hmem, hbot⟩ := hK n
    exact ⟨h0sub β hβ hmem, (h0ag β hβ _ hmem).trans hbot⟩
  let recStep (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, HomStage (Clopens X)) : HomStage (Clopens X) :=
    if hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ A ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 A = (prev β₁ h₁).val.2 A then
      Classical.choose (hstep_ex α prev hcoh)
    else baseHomStage (Clopens X)
  let stages : TopologyByExample.OmegaOne → HomStage (Clopens X) := WellFoundedLT.fix recStep
  have hchain : ∀ α : TopologyByExample.OmegaOne,
      (∀ β ≤ α, (stages β).val.1 ⊆ (stages α).val.1 ∧
        ∀ A ∈ (stages β).val.1, (stages α).val.2 A = (stages β).val.2 A) ∧
      eSet α ∈ (stages α).val.1 ∧
      (∃ S ∈ (stages α).val.1, (stages α).val.2 S = eClop α) ∧
      ((∀ n, ∃ β < α, eSeq α n ∈ (stages β).val.1 ∧ (stages β).val.2 (eSeq α n) = ⊥) →
        ∃ S ∈ (stages α).val.1, (stages α).val.2 S = ⊥ ∧ ∀ n, AlmostSub (eSeq α n) S) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
          (stages β₁).val.1 ⊆ (stages β₂).val.1 ∧
          ∀ A ∈ (stages β₁).val.1, (stages β₂).val.2 A = (stages β₁).val.2 A :=
        fun β₁ _ β₂ h₂ hle => (ih β₂ h₂).1 β₁ hle
      have hfix : stages α = Classical.choose (hstep_ex α (fun β _ => stages β) hcoh) := by
        change WellFoundedLT.fix recStep α = _
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hcoh).elim
      have hspec := Classical.choose_spec (hstep_ex α (fun β _ => stages β) hcoh)
      rw [← hfix] at hspec
      refine ⟨fun β hle => ?_, hspec.2.2.1, hspec.2.2.2.1, fun hK => hspec.2.2.2.2 fun n => ?_⟩
      · rcases eq_or_lt_of_le hle with rfl | hlt
        · exact ⟨Subset.rfl, fun _ _ => rfl⟩
        · exact ⟨hspec.1 β hlt, hspec.2.1 β hlt⟩
      · obtain ⟨β, hβ, hmem, hbot⟩ := hK n
        exact ⟨⟨β, hβ⟩, hmem, hbot⟩
  have hcover : ∀ A : Set ℕ, ∃ α : TopologyByExample.OmegaOne, A ∈ (stages α).val.1 := fun A => by
    obtain ⟨α, rfl⟩ := heSet A
    exact ⟨α, (hchain α).2.1⟩
  let ψ : Set ℕ → Clopens X := fun A => (stages (Classical.choose (hcover A))).val.2 A
  have hψ_eq : ∀ (α : TopologyByExample.OmegaOne) (A : Set ℕ),
      A ∈ (stages α).val.1 → ψ A = (stages α).val.2 A := by
    intro α A hA
    dsimp only [ψ]
    set γ := Classical.choose (hcover A)
    have hγ : A ∈ (stages γ).val.1 := Classical.choose_spec (hcover A)
    rcases le_total γ α with hle | hle
    · exact ((hchain α).1 γ hle).2 A hγ |>.symm
    · exact ((hchain γ).1 α hle).2 A hA
  refine ⟨ψ, ?_, ?_, ?_, ?_, ?_⟩
  · intro A
    obtain ⟨α, hα⟩ := hcover A
    have hc : Aᶜ ∈ (stages α).val.1 := (stages α).property.2.compl_mem hα
    rw [hψ_eq α A hα, hψ_eq α Aᶜ hc]
    exact (stages α).property.2.map_compl ⟨A, hα⟩
  · intro A C
    obtain ⟨α₁, hα₁⟩ := hcover A
    obtain ⟨α₂, hα₂⟩ := hcover C
    let α := max α₁ α₂
    have hA : A ∈ (stages α).val.1 := ((hchain α).1 α₁ (le_max_left _ _)).1 hα₁
    have hC : C ∈ (stages α).val.1 := ((hchain α).1 α₂ (le_max_right _ _)).1 hα₂
    have hAC : A ∩ C ∈ (stages α).val.1 := (stages α).property.2.inter_mem hA hC
    rw [hψ_eq α A hA, hψ_eq α C hC, hψ_eq α (A ∩ C) hAC]
    exact (stages α).property.2.map_inter ⟨A, hA⟩ ⟨C, hC⟩
  · intro A hfin
    obtain ⟨α, hα⟩ := hcover A
    rw [hψ_eq α A hα]
    exact (stages α).property.2.map_finite ⟨A, hα⟩ hfin
  · intro D
    obtain ⟨α, rfl⟩ := heClop D
    obtain ⟨S, hS, hSD⟩ := (hchain α).2.2.1
    exact ⟨S, (hψ_eq α S hS).trans hSD⟩
  · intro K hK
    have hβ : ∀ n, ∃ β : TopologyByExample.OmegaOne, K n ∈ (stages β).val.1 := fun n => hcover (K n)
    choose β hβ using hβ
    obtain ⟨β₀, hβ₀⟩ := omegaOne_countable_bddAbove β
    obtain ⟨α, hβα, hαseq⟩ := heSeq_cofinal K β₀
    have hKpre : ∀ n, ∃ γ < α, eSeq α n ∈ (stages γ).val.1 ∧
        (stages γ).val.2 (eSeq α n) = ⊥ := fun n => by
      refine ⟨β n, (hβ₀ n).trans hβα, ?_, ?_⟩
      · rw [hαseq]; exact hβ n
      · rw [hαseq, ← hψ_eq (β n) (K n) (hβ n)]; exact hK n
    obtain ⟨S, hS, hSbot, hKS⟩ := (hchain α).2.2.2 hKpre
    refine ⟨S, (hψ_eq α S hS).trans hSbot, fun n => ?_⟩
    simpa [hαseq] using hKS n

/-! ### Section 6: Stone duality to closed P-set embeddings (`TBE-OP-1303` & `TBE-OP-0275`) -/

/-- Under CH (`𝔠 = ℵ₁`), every compact zero-dimensional Hausdorff F-space of weight at most `𝔠`
embeds into `ℕ*` as a closed P-set (`TBE-OP-1303`). -/
theorem everyCompactZdFspaceWeightCEmbedsAsPset_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.EveryCompactZdFspaceWeightCEmbedsAsPset := by
  intro X hTX hcomp ht2 hzd hfsp hw
  let : TopologicalSpace X := hTX
  have : CompactSpace X := hcomp
  have : T2Space X := ht2
  have : ZeroDimensionalSpace X := hzd
  have : FSpace X := hfsp
  have hclop_card : #(Clopens X) ≤ (𝔠 : Cardinal.{0}) :=
    mk_clopens_le_of_topWeight Cardinal.aleph0_le_continuum hw
  obtain ⟨ψ, hψ_compl, hψ_inter, hψ_fin, hψ_surj, hψ_pideal⟩ :=
    exists_pideal_surjection_of_ch hch X hclop_card
  have hψ_empty : ψ ∅ = ⊥ := hψ_fin ∅ Set.finite_empty
  have hψ_univ : ψ univ = ⊤ := by rw [← compl_empty, hψ_compl, hψ_empty, compl_bot]
  have hψ_mono : ∀ {A C : Set ℕ}, A ⊆ C → ψ A ≤ ψ C := fun {A C} hAC => by
    have h := hψ_inter A C
    rw [Set.inter_eq_left.mpr hAC] at h
    exact h ▸ inf_le_right
  have hψ_union : ∀ A C : Set ℕ, ψ (A ∪ C) = ψ A ⊔ ψ C := fun A C => by
    have heq : A ∪ C = (Aᶜ ∩ Cᶜ)ᶜ := by rw [compl_inter, compl_compl, compl_compl]
    rw [heq, hψ_compl, hψ_inter, hψ_compl, hψ_compl, compl_inf, compl_compl, compl_compl]
  let FOf : X → Filter ℕ := fun x =>
    { sets := {A : Set ℕ | x ∈ (ψ A : Set X)}
      univ_sets := by change x ∈ (ψ univ : Set X); rw [hψ_univ]; exact mem_univ x
      sets_of_superset := fun {A C} hA hAC => hψ_mono hAC hA
      inter_sets := fun {A C} hA hC => by
        change x ∈ (ψ (A ∩ C) : Set X); rw [hψ_inter]; exact ⟨hA, hC⟩ }
  have hFOf_ne : ∀ x : X, (FOf x).NeBot := fun x => by
    rw [Filter.neBot_iff]
    intro hbot
    have hmem : (∅ : Set ℕ) ∈ FOf x := hbot.symm ▸ Filter.mem_bot
    change x ∈ (ψ ∅ : Set X) at hmem
    rw [hψ_empty] at hmem
    exact hmem
  let uOf : X → Ultrafilter ℕ := fun x =>
    have : (FOf x).NeBot := hFOf_ne x
    Ultrafilter.of (FOf x)
  have huOf_iff : ∀ (x : X) (A : Set ℕ), A ∈ uOf x ↔ x ∈ (ψ A : Set X) := fun x A => by
    have : (FOf x).NeBot := hFOf_ne x
    have hle : (uOf x : Filter ℕ) ≤ FOf x := Ultrafilter.of_le (FOf x)
    constructor
    · intro hmem
      by_contra hnot
      have hc : Aᶜ ∈ FOf x := by
        change x ∈ (ψ Aᶜ : Set X); rw [hψ_compl]; exact hnot
      exact Ultrafilter.compl_mem_iff_notMem.mp (hle hc) hmem
    · intro hx; exact hle hx
  let e : X → BetaNatRemainder := fun x =>
    ⟨uOf x, fun s hs => by
      have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
      rw [Ultrafilter.mem_coe, huOf_iff x s]
      have hcs : ψ sᶜ = ⊥ := hψ_fin sᶜ hfin
      have hs_top : ψ s = ⊤ := by rw [← compl_compl (ψ s), ← hψ_compl, hcs, compl_bot]
      rw [hs_top]; exact mem_univ x⟩
  have he_mem : ∀ (x : X) (A : Set ℕ), A ∈ (e x).val ↔ x ∈ (ψ A : Set X) := huOf_iff
  have he_cont : Continuous e := by
    have hbas : IsTopologicalBasis
        (Set.range fun A : Set ℕ => {u : BetaNatRemainder | A ∈ u.val}) := by
      convert (ultrafilterBasis_is_basis (α := ℕ)).induced
        ((↑) : BetaNatRemainder → Ultrafilter ℕ) using 1
      ext S
      simp only [Set.mem_range, Set.mem_image, ultrafilterBasis]
      constructor
      · rintro ⟨A, rfl⟩; exact ⟨{u : Ultrafilter ℕ | A ∈ u}, ⟨A, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨A, rfl⟩, rfl⟩; exact ⟨A, rfl⟩
    rw [hbas.continuous_iff]
    rintro _ ⟨A, rfl⟩
    have hpre : e ⁻¹' {u : BetaNatRemainder | A ∈ u.val} = (ψ A : Set X) := by
      ext x; exact he_mem x A
    rw [hpre]
    exact (ψ A).isClopen'.isOpen
  have he_inj : Injective e := by
    intro x y hxy
    by_contra hne
    have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    obtain ⟨U, hUcl, hxU, hUy⟩ := hbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hne)
      isClosed_singleton.isOpen_compl
    obtain ⟨A, hAU⟩ := hψ_surj ⟨U, hUcl⟩
    have hxA : A ∈ (e x).val := by rw [he_mem, hAU]; exact hxU
    rw [hxy, he_mem, hAU] at hxA
    exact hUy hxA rfl
  have he_cl_emb : IsClosedEmbedding e := he_cont.isClosedEmbedding he_inj
  refine ⟨e, he_cl_emb.isEmbedding, he_cl_emb.isClosed_range, ?_⟩
  intro U hU
  have hcov_one : ∀ n : ℕ, ∃ A : Set ℕ,
      range e ⊆ {u : BetaNatRemainder | A ∈ u.val} ∧ {u : BetaNatRemainder | A ∈ u.val} ⊆ U n := by
    intro n
    have hpt : ∀ u ∈ range e,
        ∃ A : Set ℕ, A ∈ u.val ∧ {v : BetaNatRemainder | A ∈ v.val} ⊆ U n := by
      intro u hu
      have huU : u ∈ U n := (hU n).2 hu
      have hopenU : IsOpen (U n) := (hU n).1
      rw [isOpen_induced_iff] at hopenU
      obtain ⟨W, hWo, hWpre⟩ := hopenU
      have huW : u.val ∈ W := by rw [← hWpre] at huU; exact huU
      obtain ⟨B, ⟨A, rfl⟩, huB, hBW⟩ :=
        (ultrafilterBasis_is_basis (α := ℕ)).exists_subset_of_mem_open huW hWo
      refine ⟨A, huB, fun v hv => ?_⟩
      rw [← hWpre]; exact hBW hv
    choose f hf using hpt
    have hcomp_rng : IsCompact (range e) := isCompact_range he_cont
    obtain ⟨t, ht⟩ := hcomp_rng.elim_finite_subcover
      (fun u : range e => {v : BetaNatRemainder | f u.val u.property ∈ v.val})
      (fun u => (ultrafilter_isOpen_basic (f u.val u.property)).preimage continuous_subtypeVal)
      (fun u hu => mem_iUnion.mpr ⟨⟨u, hu⟩, (hf u hu).1⟩)
    let A : Set ℕ := ⋃ u ∈ t, f u.val u.property
    refine ⟨A, ?_, ?_⟩
    · intro u hu
      have hmem := ht hu
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨w, hwt, huw⟩ := hmem
      exact Filter.mem_of_superset huw
        (subset_biUnion_of_mem (u := fun z : range e => f z.val z.property) hwt)
    · intro v hv
      have hbi : (⋃ u ∈ (t : Set (range e)), f u.val u.property) ∈ v.val := hv
      obtain ⟨w, hwt, hvw⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).mp hbi
      exact (hf w.val w.property).2 hvw
  choose A hA using hcov_one
  have hAc_ker : ∀ n : ℕ, ψ (A n)ᶜ = ⊥ := fun n => by
    ext x
    simp only [Clopens.coe_bot, mem_empty_iff_false, iff_false]
    rw [hψ_compl]
    have hxA : A n ∈ (e x).val := (hA n).1 ⟨x, rfl⟩
    exact fun hnot => hnot ((he_mem x (A n)).mp hxA)
  obtain ⟨S, hSbot, hAS⟩ := hψ_pideal (fun n => (A n)ᶜ) hAc_ker
  let W : Set BetaNatRemainder := {u | Sᶜ ∈ u.val}
  have hWo : IsOpen W := (ultrafilter_isOpen_basic Sᶜ).preimage continuous_subtypeVal
  have hW_rng : range e ⊆ W := by
    rintro _ ⟨x, rfl⟩
    change Sᶜ ∈ (e x).val
    rw [he_mem, hψ_compl, hSbot, compl_bot]
    exact mem_univ x
  have hW_sub : W ⊆ ⋂ n, U n := by
    intro u huW
    refine mem_iInter.mpr fun n => (hA n).2 ?_
    have hdiff : (Sᶜ \ A n).Finite := (hAS n).subset fun k ⟨hkS, hkA⟩ => ⟨hkA, hkS⟩
    have hcof : (Sᶜ \ A n)ᶜ ∈ u.val :=
      u.property (by rw [Filter.mem_cofinite, compl_compl]; exact hdiff)
    exact Filter.mem_of_superset (Filter.inter_mem huW hcof) fun k ⟨hk1, hk2⟩ => by
      by_contra hkA; exact hk2 ⟨hk1, hkA⟩
  exact hW_rng.trans (interior_maximal hW_sub hWo)

/-- Under CH (`𝔠 = ℵ₁`), every compact zero-dimensional Hausdorff F-space of weight at most `𝔠`
embeds into `ℕ*` (`TBE-OP-0275`). -/
theorem everyCompactZdFspaceWeightCEmbedsBetaNatRemainder_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.EveryCompactZdFspaceWeightCEmbedsBetaNatRemainder := by
  intro X hTX hcomp ht2 hzd hfsp hw
  obtain ⟨e, he, _, _⟩ :=
    everyCompactZdFspaceWeightCEmbedsAsPset_of_ch hch X hTX hcomp ht2 hzd hfsp hw
  exact ⟨e, he⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D2
