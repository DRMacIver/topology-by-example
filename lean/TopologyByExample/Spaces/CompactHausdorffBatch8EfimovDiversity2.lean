/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
import Mathlib.Tactic.TypeStar

/-!
# Efimov compacta diversity under diamond: stalk duplicates, Parovičenko, and sums

This file constructs fourteen `Type 0` Efimov-type compact Hausdorff spaces under Jensen's diamond
principle (`OrdinalCombinatorics.Diamond`), together with two general ZFC / `CH` topological
operators:

1. **Stalk duplication (`TopologyByExample.StalkDuplicate`)** (ZFC): attaches a compact Hausdorff
   stalk `Y` at a basepoint `p₀` to every point of a subset `S ⊆ X`, preserving compactness,
   Hausdorffness, connectedness, zero-dimensionality, countable tightness, complete normality
   (`T₅*`), and absence of nontrivial convergent sequences while destroying `ccc` when `S` is
   uncountable and controlling weight via `#S`. Instantiated on `ConnectedFedorchuk.Space h` and
   the perfect kernel of `Fedorchuk.Space h`, this produces `FedorchukStalkDupFull.Space h`,
   `FedorchukStalkDupPart.Space h`, and `FedorchukZdStalkDupPart.Space h`.
2. **Nowhere-constant Parovičenko compactification (`TopologyByExample.ParovicenkoEfimov`)** (`CH`):
   for any nonempty compact Hausdorff zero-dimensional space `Y : Type` of weight at most `𝔠`
   without `G_δ`-points (`NoGDeltaPoints Y`), constructs by `ω₁`-recursion a faithful Boolean
   representation `R : Clopens Y → Set ℕ` (modulo finite sets) that splits every infinite subset
   of `ℕ`. The resulting compactification `ℕ ⊕ Y` is compact, Hausdorff, zero-dimensional,
   separable, `ccc`, of weight `≤ 𝔠`, and preserves countable tightness, absence of nontrivial
   convergent sequences, and absence of copies of `βℕ`. Instantiated on
   `FedorchukZdStalkDupPart.Space h`, this gives `FedorchukParovicenkoZd.Space h` and its pointed
   Fedorchuk cone `FedorchukParovicenkoCone.Space h`.
3. **Transfinite `ω₁`-resolution Efimov sum (`TopologyByExample.EfimovNonTightOrd`)** (`◇`):
   glues `ω₁` copies of the perfect kernel of `Fedorchuk.Space h` using the splitting
   compactification at every limit ordinal and takes the one-point compactification. This yields
   a compact Hausdorff zero-dimensional Efimov space of weight `≤ 𝔠` failing countable tightness,
   `ccc`, and `T₅*`, with no `G_δ`-points, together with six product, Alexandroff-duplicate, and
   pointed-cone variants (`EfimovNonTightOrdProdZd`, `EfimovNonTightOrdProdConn`,
   `EfimovNonTightOrdCone`, `EfimovNonTightOrdADProdZd`, `EfimovNonTightOrdADProdConn`,
   `EfimovNonTightOrdADCone`).
4. **Separable non-tight Efimov compacta** (`◇`): applies `ParovicenkoEfimov` to
   `EfimovNonTightOrd.Space h` to produce `EfimovNonTightSepZd.Space h` and its pointed Fedorchuk
   cone `EfimovNonTightSepCone.Space h`, proving `¬ContainsBetaNat` on the cone by diagonalizing
   a sequence of clopen sets in `βℕ \ ℕ` away from the apex and every countable fiber.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal TopologyByExample OnePoint

namespace TopologyByExample

universe u v

/-! ## Part 0: Shared helpers (`NoGDeltaPoints`, `FedorchukKernel`, `PointedCone` tightness) -/

/-- A topological space has no `G_δ`-points if every countable intersection of open neighbourhoods
of any point contains a second distinct point. -/
def NoGDeltaPoints (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ (y : Y) (U : ℕ → Set Y), (∀ n, IsOpen (U n) ∧ y ∈ U n) → ∃ z : Y, z ≠ y ∧ z ∈ ⋂ n, U n

/-- A compact Hausdorff space with no isolated points and no nontrivial convergent sequence has no
`G_δ`-points. -/
theorem noGDeltaPoints_of_compact_t2_perfect_not_conv {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] (hperf : ∀ y : Y, ¬IsOpen ({y} : Set Y))
    (hnc : ¬HasNontrivialConvergentSequence Y) : NoGDeltaPoints Y := by
  classical
  intro y U hU
  by_contra hnone
  push Not at hnone
  have hinterU : (⋂ n, U n) = {y} := by
    apply Subset.antisymm
    · intro z hz
      exact mem_singleton_iff.2 (by_contra fun hne ↦ hnone z hne hz)
    · exact singleton_subset_iff.2 (mem_iInter.2 fun n ↦ (hU n).2)
  have hshrink : ∀ W : Set Y, IsOpen W → y ∈ W →
      ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ closure V ⊆ W := fun W hWo hyW ↦ by
    obtain ⟨K, hKnhd, hKc, hKW⟩ := exists_mem_nhds_isClosed_subset (hWo.mem_nhds hyW)
    obtain ⟨V, hVK, hVo, hyV⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨V, hVo, hyV, (closure_minimal hVK hKc).trans hKW⟩
  let Vrec : ℕ → {V : Set Y // IsOpen V ∧ y ∈ V} :=
    Nat.rec
      (let h := hshrink (U 0) (hU 0).1 (hU 0).2
       ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
      (fun n prev ↦
        let W := prev.val ∩ U (n + 1)
        let h := hshrink W (prev.property.1.inter (hU (n + 1)).1)
          ⟨prev.property.2, (hU (n + 1)).2⟩
        ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩)
  have hVcl_U : ∀ n : ℕ, closure (Vrec n).val ⊆ U n := fun n ↦ by
    cases n with
    | zero => exact (Classical.choose_spec (hshrink (U 0) (hU 0).1 (hU 0).2)).2.2
    | succ n =>
      exact ((Classical.choose_spec (hshrink ((Vrec n).val ∩ U (n + 1))
        ((Vrec n).property.1.inter (hU (n + 1)).1)
        ⟨(Vrec n).property.2, (hU (n + 1)).2⟩)).2.2).trans inter_subset_right
  have hV_step : ∀ n : ℕ, (Vrec (n + 1)).val ⊆ (Vrec n).val := fun n ↦
    subset_closure.trans (((Classical.choose_spec (hshrink ((Vrec n).val ∩ U (n + 1))
      ((Vrec n).property.1.inter (hU (n + 1)).1)
      ⟨(Vrec n).property.2, (hU (n + 1)).2⟩)).2.2).trans inter_subset_left)
  have hV_anti : Antitone (fun n ↦ (Vrec n).val) := antitone_nat_of_succ_le hV_step
  have hbase : ∀ W : Set Y, IsOpen W → y ∈ W → ∃ n : ℕ, (Vrec n).val ⊆ W := by
    intro W hWo hyW
    by_contra hno
    push Not at hno
    have hdir : Directed (· ⊇ ·) (fun n : ℕ ↦ closure (Vrec n).val \ W) := fun n₁ n₂ ↦
      ⟨max n₁ n₂,
        fun z hz ↦ ⟨closure_mono (hV_anti (le_max_left _ _)) hz.1, hz.2⟩,
        fun z hz ↦ ⟨closure_mono (hV_anti (le_max_right _ _)) hz.1, hz.2⟩⟩
    have hne : ∀ n : ℕ, (closure (Vrec n).val \ W).Nonempty := fun n ↦ by
      obtain ⟨z, hzV, hzW⟩ := not_subset.1 (hno n)
      exact ⟨z, subset_closure hzV, hzW⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun n ↦ closure (Vrec n).val \ W) hdir hne
      (fun n ↦ (isClosed_closure.sdiff hWo).isCompact) (fun n ↦ isClosed_closure.sdiff hWo)
    have hzU : z ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ hVcl_U n (mem_iInter.1 hz n).1
    rw [hinterU] at hzU
    exact (mem_iInter.1 hz 0).2 ((mem_singleton_iff.1 hzU).symm ▸ hyW)
  have hex : ∀ (n : ℕ) (avoid : Finset Y), ∃ z ∈ (Vrec n).val, z ≠ y ∧ z ∉ avoid := by
    intro n avoid
    by_contra hall
    push Not at hall
    have hEq : ({y} : Set Y) = (Vrec n).val \ (avoid.erase y : Set Y) := by
      ext z
      simp only [mem_singleton_iff, Set.mem_sdiff, Finset.mem_coe, Finset.mem_erase, not_and]
      constructor
      · rintro rfl; exact ⟨(Vrec n).property.2, fun h ↦ (h rfl).elim⟩
      · rintro ⟨hzV, hnot⟩
        by_contra hne
        exact hnot hne (hall z hzV hne)
    apply hperf y
    rw [hEq]
    exact (Vrec n).property.1.sdiff (avoid.erase y).finite_toSet.isClosed
  let seqRec : ℕ → Y × Finset Y :=
    Nat.rec
      (let h := hex 0 ∅
       (Classical.choose h, {Classical.choose h}))
      (fun n prev ↦
        let h := hex (n + 1) prev.2
        (Classical.choose h, insert (Classical.choose h) prev.2))
  let f : ℕ → Y := fun n ↦ (seqRec n).1
  have hf_mem : ∀ n : ℕ, ∀ j ≤ n, f j ∈ (seqRec n).2 := fun n ↦ by
    induction n with
    | zero =>
      intro j hj
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hj
      subst hj0
      exact Finset.mem_singleton_self _
    | succ n ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.1 hlt))
  have hf_inV : ∀ n : ℕ, f n ∈ (Vrec n).val := fun n ↦ by
    cases n with
    | zero => exact (Classical.choose_spec (hex 0 ∅)).1
    | succ n => exact (Classical.choose_spec (hex (n + 1) (seqRec n).2)).1
  have hf_avoid : ∀ n : ℕ, ∀ j ≤ n, f (n + 1) ≠ f j := fun n j hj hEq ↦ by
    have hnot := (Classical.choose_spec (hex (n + 1) (seqRec n).2)).2.2
    have hmem : f (n + 1) ∈ (seqRec n).2 := hEq ▸ hf_mem n j hj
    exact hnot hmem
  have hf_inj : Injective f := by
    intro i j hEq
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
      exact (hf_avoid n i (Nat.lt_succ_iff.1 hlt) hEq.symm).elim
    · rfl
    · obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
      exact (hf_avoid n j (Nat.lt_succ_iff.1 hgt) hEq).elim
  have hf_tend : Tendsto f atTop (𝓝 y) := by
    rw [tendsto_nhds]
    intro W hWo hyW
    obtain ⟨N, hNV⟩ := hbase W hWo hyW
    exact eventually_atTop.2 ⟨N, fun n hn ↦ hNV (hV_anti hn (hf_inV n))⟩
  exact hnc ⟨⟨f, y, hf_inj, hf_tend⟩⟩

/-- If `X` is `T₁` with no `G_δ`-points and `Y` is `T₁` containing a countable subset with a
closure point outside itself, then `X × Y` is not completely normal. -/
theorem not_completelyNormalSpace_prod_of_noGDeltaPoints {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] [Nonempty X]
    (hX : NoGDeltaPoints X) {D : Set Y} (hDcnt : D.Countable) {y₀ : Y}
    (hy₀cl : y₀ ∈ closure D) (hy₀not : y₀ ∉ D) :
    ¬CompletelyNormalSpace (X × Y) := by
  classical
  intro hCN
  obtain ⟨x0⟩ := ‹Nonempty X›
  have hDne : D.Nonempty := closure_nonempty_iff.1 ⟨y₀, hy₀cl⟩
  have : Countable D := hDcnt.to_subtype
  have : Nonempty D := hDne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat D
  let A : Set (X × Y) := ({x0}ᶜ : Set X) ×ˢ {y₀}
  let B : Set (X × Y) := {x0} ×ˢ D
  have hAB : Disjoint (closure A) B := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ hy₀not (mem_singleton_iff.1 hpA.2 ▸ hpB.2)
  have hBA : Disjoint A (closure B) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ hpA.1 (mem_singleton_iff.1 hpB.1)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hAB hBA)
  have hbox : ∀ n : ℕ, ∃ (O : Set X) (W : Set Y),
      IsOpen O ∧ IsOpen W ∧ x0 ∈ O ∧ (e n).val ∈ W ∧ O ×ˢ W ⊆ V := fun n ↦
    isOpen_prod_iff.1 hVo x0 (e n).val (hBV ⟨rfl, (e n).property⟩)
  choose O W hOo hWo hx0O heW hOWV using hbox
  obtain ⟨x, hxne, hxO⟩ := hX x0 O fun n ↦ ⟨hOo n, hx0O n⟩
  have hxyU : (x, y₀) ∈ U := hAU ⟨hxne, rfl⟩
  obtain ⟨O₀, W₀, _, hW₀o, hxO₀, hy₀W₀, hOWU⟩ := isOpen_prod_iff.1 hUo x y₀ hxyU
  obtain ⟨d, hdW₀, hdD⟩ := mem_closure_iff.1 hy₀cl W₀ hW₀o hy₀W₀
  obtain ⟨n, hn⟩ := he ⟨d, hdD⟩
  have hdn : (e n).val = d := congrArg Subtype.val hn
  have h1 : (x, d) ∈ U := hOWU ⟨hxO₀, hdW₀⟩
  have h2 : (x, d) ∈ V := hOWV n ⟨mem_iInter.1 hxO n, hdn ▸ heW n⟩
  exact disjoint_left.1 hUV h1 h2

/-- A continuous closed surjection preserves countable tightness. -/
private theorem countablyTightSpace_of_isClosedMap_surj {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : CountablyTightSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    CountablyTightSpace Y := ⟨fun A y hy ↦ by
  have hmeet : (f ⁻¹' {y} ∩ closure (f ⁻¹' A)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hyNot : y ∉ f '' closure (f ⁻¹' A) := by
      rintro ⟨x, hxcl, hfx⟩
      have : x ∈ f ⁻¹' {y} ∩ closure (f ⁻¹' A) := ⟨hfx, hxcl⟩
      rw [hemp] at this
      exact this
    have hAsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    exact hyNot (closure_minimal hAsub (hclosed _ isClosed_closure) hy)
  obtain ⟨x, hfx, hxcl⟩ := hmeet
  obtain ⟨C, hCsub, hCcnt, hxC⟩ := hX.out (f ⁻¹' A) x hxcl
  refine ⟨f '' C, (image_mono hCsub).trans (image_preimage_subset f A), hCcnt.image f, ?_⟩
  rw [← mem_singleton_iff.1 hfx]
  exact image_closure_subset_closure_image hf (mem_image_of_mem f hxC)⟩

/-- `PointedCone X Y y₀` is countably tight whenever `X` and `Y` are compact Hausdorff countably
tight spaces (with `X` nonempty). -/
private theorem pointedCone_countablyTightSpace {X : Type u} {Y : Type v} {y₀ : Y}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X] [CompactSpace Y]
    [T2Space Y] [Nonempty X] [CountablyTightSpace X] [CountablyTightSpace Y] :
    CountablyTightSpace (PointedCone X Y y₀) := by
  have : CompactSpace (PointedCone X Y y₀) := PointedCone.compactSpace
  have : T2Space (PointedCone X Y y₀) := PointedCone.t2Space
  have : CountablyTightSpace (X × Y) := CompactHausdorff.product_countablyTight_of_compact_t2
  exact countablyTightSpace_of_isClosedMap_surj PointedCone.continuous_quot
    PointedCone.continuous_quot.isClosedMap PointedCone.quot_surjective

/-- Countable tightness passes backwards along any topological embedding across universes. -/
private theorem countablyTightSpace_of_emb {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [hY : CountablyTightSpace Y] : CountablyTightSpace X := ⟨fun S a ha ↦ by
  have ha' : f a ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
    exact ha
  obtain ⟨C, hCsub, hCc, haC⟩ := hY.out (f '' S) (f a) ha'
  refine ⟨f ⁻¹' C, fun x hx ↦ ?_, hCc.preimage hf.injective, ?_⟩
  · obtain ⟨y, hyS, hyx⟩ := hCsub hx
    exact hf.injective hyx ▸ hyS
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have hEq : f '' (f ⁻¹' C) = C := by
      ext b
      constructor
      · rintro ⟨x, hx, rfl⟩; exact hx
      · intro hb
        obtain ⟨x, _, rfl⟩ := hCsub hb
        exact ⟨x, hb, rfl⟩
    change f a ∈ closure (f '' (f ⁻¹' C))
    rwa [hEq]⟩

/-- Hereditary separability passes backwards along any topological embedding. -/
private theorem hereditarilySeparableSpace_of_emb {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [hY : HereditarilySeparableSpace Y] : HereditarilySeparableSpace X := ⟨fun S ↦ by
  have hemb : IsEmbedding (fun x : S ↦ f x.val) := hf.comp IsEmbedding.subtypeVal
  have hEq : range (fun x : S ↦ f x.val) = f '' S := by
    ext b
    simp only [mem_range, mem_image, Subtype.exists]
    exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩, fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩⟩
  have hhomeo : S ≃ₜ (f '' S : Set Y) :=
    hemb.toHomeomorph.trans (Homeomorph.setCongr hEq)
  have : SeparableSpace (f '' S : Set Y) := hY.out (f '' S)
  exact (Homeomorph.separableSpace_iff hhomeo).2 inferInstance⟩

/-- Complete normality passes backwards along any topological embedding. -/
private theorem completelyNormalSpace_of_emb {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [hY : CompletelyNormalSpace Y] : CompletelyNormalSpace X := by
  have : CompletelyNormalSpace (range f) := inferInstance
  exact (Homeomorph.completelyNormalSpace_iff hf.toHomeomorph).2 this

/-- `ContainsBetaNat` passes forward along any topological embedding. -/
private theorem containsBetaNat_of_emb {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [hX : ContainsBetaNat X] : ContainsBetaNat Y := by
  obtain ⟨g, hg⟩ := hX.out
  exact ⟨⟨f ∘ g, hf.comp hg⟩⟩

/-- Existence of a closed nonempty perfect subset inside any non-scattered space. -/
private theorem exists_closed_nonempty_perfect_of_not_scattered {X : Type u} [TopologicalSpace X]
    (hns : ¬ScatteredSpace X) :
    ∃ K : Set X, IsClosed K ∧ K.Nonempty ∧ ∀ x : K, ¬IsOpen ({x} : Set K) := by
  have hex : ∃ S : Set X, S.Nonempty ∧ ∀ x ∈ S, ∀ U : Set X, IsOpen U → U ∩ S ≠ {x} := by
    by_contra hall
    push Not at hall
    exact hns (scatteredSpace_iff_exists_isolated.2 fun S hSne ↦ by
      obtain ⟨x, hxS, U, hUo, hUS⟩ := hall S hSne
      have hxU : x ∈ U := (hUS ▸ mem_singleton x).1
      exact ⟨x, hxS, U, hUo.mem_nhds hxU, hUS.subset⟩)
  obtain ⟨S, hSne, hSno⟩ := hex
  refine ⟨closure S, isClosed_closure, hSne.mono subset_closure, fun ⟨x, hxcl⟩ hiso ↦ ?_⟩
  rw [isOpen_induced_iff] at hiso
  obtain ⟨U, hUo, hUeq⟩ := hiso
  have hxU : x ∈ U := by
    have : (⟨x, hxcl⟩ : closure S) ∈ Subtype.val ⁻¹' U := by rw [hUeq]; rfl
    exact this
  obtain ⟨s, hsU, hsS⟩ := mem_closure_iff.1 hxcl U hUo hxU
  have hsx : s = x := by
    have hmem : (⟨s, subset_closure hsS⟩ : closure S) ∈ Subtype.val ⁻¹' U := hsU
    rw [hUeq] at hmem
    exact congrArg Subtype.val hmem
  subst hsx
  apply hSno s hsS U hUo
  apply Subset.antisymm
  · rintro z ⟨hzU, hzS⟩
    have hmem : (⟨z, subset_closure hzS⟩ : closure S) ∈ Subtype.val ⁻¹' U := hzU
    rw [hUeq] at hmem
    exact congrArg Subtype.val hmem
  · exact singleton_subset_iff.2 ⟨hsU, hsS⟩

/-! ### Perfect kernel of `Fedorchuk.Space h` -/

namespace FedorchukKernel

open OrdinalCombinatorics

/-- Chosen closed nonempty perfect subset of `Fedorchuk.Space h`. -/
private def carrier (h : Diamond) : Set (Fedorchuk.Space h) :=
  Classical.choose
    (exists_closed_nonempty_perfect_of_not_scattered (Fedorchuk.not_scatteredSpace h))

private theorem carrier_spec (h : Diamond) :
    IsClosed (carrier h) ∧ (carrier h).Nonempty ∧
      ∀ x : carrier h, ¬IsOpen ({x} : Set (carrier h)) :=
  Classical.choose_spec
    (exists_closed_nonempty_perfect_of_not_scattered (Fedorchuk.not_scatteredSpace h))

/-- The closed perfect kernel of `Fedorchuk.Space h` (`Type 0`). -/
private def Space (h : Diamond) : Type := carrier h

/-- Subspace topology on `FedorchukKernel.Space h`. -/
@[instance_reducible]
private def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (carrier h))

/-- `TopologicalSpace` instance on `FedorchukKernel.Space h`. -/
private instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `FedorchukKernel.Space h` is compact. -/
private instance instCompactSpace (h : Diamond) : CompactSpace (Space h) :=
  isCompact_iff_compactSpace.1 (carrier_spec h).1.isCompact

/-- `FedorchukKernel.Space h` is Hausdorff. -/
private instance instT2Space (h : Diamond) : T2Space (Space h) :=
  inferInstanceAs (T2Space (carrier h))

/-- `FedorchukKernel.Space h` is zero-dimensional. -/
private instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing

/-- `FedorchukKernel.Space h` is completely normal. -/
private instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  inferInstanceAs (CompletelyNormalSpace (carrier h))

/-- `FedorchukKernel.Space h` is countably tight. -/
private instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  have := Fedorchuk.countablyTightSpace h
  countablyTightSpace_of_emb (IsEmbedding.subtypeVal (p := (· ∈ carrier h)))

/-- `FedorchukKernel.Space h` has weight at most `𝔠`. -/
private instance instWeightAtMostContinuum (h : Diamond) : WeightAtMostContinuum (Space h) := by
  have hF : HereditarilySeparableSpace (Fedorchuk.Space h) := Fedorchuk.hereditarilySeparableSpace
  have : SeparableSpace (Space h) := hF.out (carrier h)
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

/-- `FedorchukKernel.Space h` is nonempty. -/
private instance instNonempty (h : Diamond) : Nonempty (Space h) := (carrier_spec h).2.1.to_subtype

/-- `FedorchukKernel.Space h` has no isolated points. -/
private theorem noIsolatedPoints (h : Diamond) : ∀ y : Space h, ¬IsOpen ({y} : Set (Space h)) :=
  (carrier_spec h).2.2

/-- `FedorchukKernel.Space h` is infinite. -/
private theorem not_finite (h : Diamond) : ¬Finite (Space h) := fun hfin ↦ by
  have : DiscreteTopology (Space h) := Finite.instDiscreteTopology
  exact noIsolatedPoints h (Classical.arbitrary (Space h)) (isOpen_discrete _)

/-- `FedorchukKernel.Space h` is nontrivial. -/
private instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite h inferInstance

/-- `FedorchukKernel.Space h` has no nontrivial convergent sequence. -/
private theorem not_hasNontrivialConvergentSequence (h : Diamond) :
    ¬HasNontrivialConvergentSequence (Space h) := by
  rintro ⟨f, x, hfinj, htend⟩
  exact Fedorchuk.not_hasNontrivialConvergentSequence (h := h)
    ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hfinj,
      (continuous_subtypeVal.tendsto x).comp htend⟩⟩

/-- `FedorchukKernel.Space h` is not sequentially compact. -/
private theorem not_seqCompactSpace (h : Diamond) : ¬SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence h
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite h))

/-- `FedorchukKernel.Space h` has cardinality strictly above `𝔠`. -/
private theorem not_cardinalityAtMostContinuum (h : Diamond) : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  not_seqCompactSpace h
    (CompactHausdorff.ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
      (Diamond.continuum_hypothesis h) hle)

/-- `FedorchukKernel.Space h` has no `G_δ`-points. -/
private theorem noGDeltaPoints (h : Diamond) : NoGDeltaPoints (Space h) :=
  noGDeltaPoints_of_compact_t2_perfect_not_conv (noIsolatedPoints h)
    (not_hasNontrivialConvergentSequence h)

/-- `FedorchukKernel.Space h` contains no copy of `βℕ`. -/
private theorem not_containsBetaNat (h : Diamond) : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight (instCountablyTightSpace h)

end FedorchukKernel

/-! ## Part 1: ZFC Operator `TopologyByExample.StalkDuplicate` and 3 `◇` Spaces -/

/-- The stalk duplicate of `X` along `S ⊆ X` with stalk `(Y, p₀)`: attaches a copy of `Y` at `p₀`
to every point `s ∈ S`, realized as `X ⊕ (S × {y : Y // y ≠ p₀})`. -/
@[expose] def StalkDuplicate (X : Type u) (S : Set X) (Y : Type v) (p₀ : Y) : Type (max u v) :=
  X ⊕ (S × {y : Y // y ≠ p₀})

namespace StalkDuplicate

variable {X : Type u} {S : Set X} {Y : Type v} {p₀ : Y}

/-- Retraction `StalkDuplicate X S Y p₀ → X` collapsing every stalk to its attachment point. -/
@[expose] def proj : StalkDuplicate X S Y p₀ → X
  | Sum.inl x => x
  | Sum.inr ⟨s, _⟩ => s.val

/-- Embedding of the stalk `Y` at `s : S`, sending `p₀ ↦ Sum.inl s.val` and `y ≠ p₀` to
`Sum.inr (s, ⟨y, _⟩)`. -/
@[expose] def stalkEmb (s : S) (y : Y) : StalkDuplicate X S Y p₀ := by
  classical
  exact if h : y = p₀ then Sum.inl s.val else Sum.inr (s, ⟨y, h⟩)

/-- `proj` is the identity on the base copy `Sum.inl x`. -/
@[simp] theorem proj_inl (x : X) : proj (S := S) (Y := Y) (p₀ := p₀) (Sum.inl x) = x := rfl

/-- `proj` maps a non-base stalk point `Sum.inr (s, y)` to its attachment point `s.val`. -/
@[simp] theorem proj_inr (s : S) (y : {y : Y // y ≠ p₀}) :
    proj (S := S) (Y := Y) (p₀ := p₀) (Sum.inr (s, y)) = s.val := rfl

/-- `stalkEmb s` sends the basepoint `p₀` to `Sum.inl s.val`. -/
@[simp] theorem stalkEmb_base (s : S) :
    stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s p₀ = Sum.inl s.val := by
  classical
  dsimp only [stalkEmb]
  exact dite_eq_left_of_eq_true (eq_true rfl)

/-- `stalkEmb s` sends `y ≠ p₀` to `Sum.inr (s, ⟨y, hy⟩)`. -/
theorem stalkEmb_of_ne (s : S) {y : Y} (hy : y ≠ p₀) :
    stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s y = Sum.inr (s, ⟨y, hy⟩) := by
  classical
  dsimp only [stalkEmb]
  exact dite_eq_right_of_eq_false (eq_false hy)

/-- `proj` sends every point on stalk `s` to `s.val`. -/
@[simp] theorem proj_stalkEmb (s : S) (y : Y) :
    proj (X := X) (S := S) (Y := Y) (p₀ := p₀) (stalkEmb (p₀ := p₀) s y) = s.val := by
  classical
  by_cases h : y = p₀
  · rw [h, stalkEmb_base, proj_inl]
  · rw [stalkEmb_of_ne s h, proj_inr]

/-- `stalkEmb s` is injective for every `s : S`. -/
theorem stalkEmb_injective (s : S) :
    Injective (stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s) := by
  classical
  intro y₁ y₂ hEq
  by_cases h1 : y₁ = p₀ <;> by_cases h2 : y₂ = p₀
  · exact h1.trans h2.symm
  · rw [h1, stalkEmb_base, stalkEmb_of_ne s h2] at hEq
    exact (Sum.inl_ne_inr hEq).elim
  · rw [stalkEmb_of_ne s h1, h2, stalkEmb_base] at hEq
    exact (Sum.inr_ne_inl hEq).elim
  · rw [stalkEmb_of_ne s h1, stalkEmb_of_ne s h2] at hEq
    exact congrArg Subtype.val (Prod.mk.inj (Sum.inr.inj hEq)).2

/-- Distinct stalks `s₁ ≠ s₂` have disjoint images under `stalkEmb`. -/
theorem stalkEmb_ne_of_ne {s₁ s₂ : S} (hs : s₁ ≠ s₂) (y₁ y₂ : Y) :
    stalkEmb (p₀ := p₀) s₁ y₁ ≠ stalkEmb (p₀ := p₀) s₂ y₂ := fun hEq ↦
  hs (Subtype.ext (by simpa only [proj_stalkEmb] using congrArg proj hEq))

/-- Nonempty instance on `StalkDuplicate X S Y p₀` from `Nonempty X`. -/
theorem nonempty [Nonempty X] : Nonempty (StalkDuplicate X S Y p₀) :=
  ⟨Sum.inl (Classical.arbitrary X)⟩

/-- Nontrivial instance on `StalkDuplicate X S Y p₀` from `Nontrivial X`. -/
theorem nontrivial [Nontrivial X] : Nontrivial (StalkDuplicate X S Y p₀) := by
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  exact ⟨⟨Sum.inl x₁, Sum.inl x₂, fun h ↦ hne (Sum.inl.inj h)⟩⟩

section Topology

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Topology on `StalkDuplicate X S Y p₀`: a set `W` is open iff every stalk preimage is open in
`Y` and every base point `Sum.inl x ∈ W` has an open neighbourhood `U ⊆ X` whose non-`x` fibres
all lie in `W`. -/
instance instTopologicalSpace : TopologicalSpace (StalkDuplicate X S Y p₀) where
  IsOpen W :=
    (∀ s : S, IsOpen (stalkEmb s ⁻¹' W)) ∧
    (∀ x : X, Sum.inl x ∈ W → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ z ∈ U, z ≠ x → proj ⁻¹' {z} ⊆ W)
  isOpen_univ :=
    ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    refine ⟨fun s ↦ (h₁.1 s).inter (h₂.1 s), fun x ⟨hx₁, hx₂⟩ ↦ ?_⟩
    obtain ⟨U₁, hU₁o, hxU₁, hU₁sub⟩ := h₁.2 x hx₁
    obtain ⟨U₂, hU₂o, hxU₂, hU₂sub⟩ := h₂.2 x hx₂
    exact ⟨U₁ ∩ U₂, hU₁o.inter hU₂o, ⟨hxU₁, hxU₂⟩,
      fun z ⟨hz₁, hz₂⟩ hzx w hw ↦ ⟨hU₁sub z hz₁ hzx hw, hU₂sub z hz₂ hzx hw⟩⟩
  isOpen_sUnion 𝒲 h𝒲 := by
    refine ⟨fun s ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h𝒲 W hW).1 s
    · rcases mem_sUnion.1 hx with ⟨W, hW𝒲, hxW⟩
      obtain ⟨U, hUo, hxU, hUsub⟩ := (h𝒲 W hW𝒲).2 x hxW
      exact ⟨U, hUo, hxU, fun z hzU hzx w hw ↦ mem_sUnion_of_mem (hUsub z hzU hzx hw) hW𝒲⟩

/-- Characterization of open sets in `StalkDuplicate X S Y p₀`. -/
theorem isOpen_iff (W : Set (StalkDuplicate X S Y p₀)) :
    IsOpen W ↔
      (∀ s : S, IsOpen (stalkEmb s ⁻¹' W)) ∧
      (∀ x : X, Sum.inl x ∈ W → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
        ∀ z ∈ U, z ≠ x → proj ⁻¹' {z} ⊆ W) := Iff.rfl

/-- `proj : StalkDuplicate X S Y p₀ → X` is continuous. -/
theorem continuous_proj : Continuous (proj (X := X) (S := S) (Y := Y) (p₀ := p₀)) := by
  rw [continuous_def]
  intro U hUo
  refine (isOpen_iff _).2 ⟨fun s ↦ ?_, fun x hx ↦ ⟨U, hUo, hx, fun z hz _ w hw ↦ by
    change proj w ∈ U
    rw [mem_singleton_iff.1 hw]
    exact hz⟩⟩
  by_cases hsU : s.val ∈ U
  · have hEq : stalkEmb (p₀ := p₀) s ⁻¹' (proj (p₀ := p₀) ⁻¹' U) = Set.univ := by
      ext y; simp only [mem_preimage, proj_stalkEmb, hsU, mem_univ]
    rw [hEq]; exact isOpen_univ
  · have hEq : stalkEmb (p₀ := p₀) s ⁻¹' (proj (p₀ := p₀) ⁻¹' U) = ∅ := by
      ext y; simp only [mem_preimage, proj_stalkEmb, hsU, mem_empty_iff_false]
    rw [hEq]; exact isOpen_empty

/-- `stalkEmb s : Y → StalkDuplicate X S Y p₀` is continuous. -/
theorem continuous_stalkEmb (s : S) :
    Continuous (stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s) :=
  continuous_def.2 fun _ hW ↦ hW.1 s

/-- An open subset of `Y` missing `p₀` maps to an open subset of `StalkDuplicate X S Y p₀` under
`stalkEmb s`. -/
theorem isOpen_stalkEmb_image (s : S) {V : Set Y} (hVo : IsOpen V) (hp₀ : p₀ ∉ V) :
    IsOpen (stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s '' V) := by
  refine (isOpen_iff _).2 ⟨fun s' ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hEq : s' = s
    · subst hEq
      simpa only [(stalkEmb_injective (p₀ := p₀) s').preimage_image] using hVo
    · have hemp : stalkEmb (p₀ := p₀) s' ⁻¹' (stalkEmb (p₀ := p₀) s '' V) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro y' _ h
        exact stalkEmb_ne_of_ne hEq y y' h.symm
      rw [hemp]
      exact isOpen_empty
  · rcases hx with ⟨y, hyV, hEq⟩
    by_cases hyp : y = p₀
    · exact (hp₀ (hyp ▸ hyV)).elim
    · rw [stalkEmb_of_ne s hyp] at hEq
      exact (Sum.inr_ne_inl hEq).elim

/-- Basic neighbourhood around `Sum.inl s.val` combining `U ⊆ X` off `s.val` with `V ⊆ Y` on
stalk `s`. -/
@[expose] def baseNhd (U : Set X) (s : S) (V : Set Y) : Set (StalkDuplicate X S Y p₀) :=
  {z | (proj z ∈ U ∧ proj z ≠ s.val) ∨ ∃ y ∈ V, z = stalkEmb s y}

/-- `baseNhd U s V` is open when `X` is `T₁`, `U` is open containing `s.val`, and `V` is open. -/
theorem isOpen_baseNhd [T1Space X] {U : Set X} (hUo : IsOpen U) (s : S) (hsU : s.val ∈ U)
    {V : Set Y} (hVo : IsOpen V) :
    IsOpen (baseNhd (p₀ := p₀) U s V) := by
  refine (isOpen_iff _).2 ⟨fun s' ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hss : s' = s
    · subst hss
      have hEq : stalkEmb (p₀ := p₀) s' ⁻¹' baseNhd (p₀ := p₀) U s' V = V := by
        ext y
        simp only [mem_preimage, baseNhd, mem_ofPred_eq, proj_stalkEmb, ne_eq, not_true_eq_false,
          and_false, false_or]
        exact ⟨fun ⟨y', hy', h⟩ ↦ (stalkEmb_injective (p₀ := p₀) s' h).symm ▸ hy',
          fun hy ↦ ⟨y, hy, rfl⟩⟩
      rw [hEq]
      exact hVo
    · have hne : s'.val ≠ s.val := fun h ↦ hss (Subtype.ext h)
      by_cases hs'U : s'.val ∈ U
      · have hEq : stalkEmb (p₀ := p₀) s' ⁻¹' baseNhd (p₀ := p₀) U s V = Set.univ := by
          ext y
          simp only [baseNhd, ne_eq, preimage_ofPred_eq, proj_stalkEmb, hs'U, hne,
              not_false_eq_true, and_self, true_or, ofPred_true, mem_univ]
        rw [hEq]; exact isOpen_univ
      · have hEq : stalkEmb (p₀ := p₀) s' ⁻¹' baseNhd (p₀ := p₀) U s V = ∅ := by
          ext y
          simp only [mem_preimage, baseNhd, mem_ofPred_eq, proj_stalkEmb, hs'U, false_and, false_or,
            mem_empty_iff_false, iff_false, not_exists, not_and]
          intro y' _ h
          exact stalkEmb_ne_of_ne hss y y' h
        rw [hEq]; exact isOpen_empty
  · by_cases hxs : x = s.val
    · subst hxs
      refine ⟨U, hUo, hsU, fun z hzU hzs w hw ↦ ?_⟩
      left
      rw [mem_singleton_iff.1 hw]
      exact ⟨hzU, hzs⟩
    · have hxU : x ∈ U := by
        rcases hx with ⟨hxU, _⟩ | ⟨y, _, hEq⟩
        · exact hxU
        · exact (hxs (by simpa only [proj_inl, proj_stalkEmb] using congrArg proj hEq)).elim
      refine ⟨U \ {s.val}, hUo.sdiff isClosed_singleton, ⟨hxU, hxs⟩, fun z ⟨hzU, hzs⟩ _ w hw ↦ ?_⟩
      left
      rw [mem_singleton_iff.1 hw]
      exact ⟨hzU, hzs⟩

/-- `stalkEmb s : Y → StalkDuplicate X S Y p₀` is a closed embedding when `X` is `T₁`. -/
theorem isClosedEmbedding_stalkEmb [T1Space X] (s : S) :
    IsClosedEmbedding (stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s) := by
  refine ⟨⟨⟨?_⟩, stalkEmb_injective s⟩, ?_⟩
  · refine le_antisymm (continuous_stalkEmb s).le_induced ?_
    intro V hVo
    refine ⟨baseNhd Set.univ s V, isOpen_baseNhd isOpen_univ s trivial hVo, ?_⟩
    ext y
    simp only [mem_preimage, baseNhd, mem_ofPred_eq, proj_stalkEmb, ne_eq, not_true_eq_false,
      and_false, false_or]
    exact ⟨fun ⟨y', hy', h⟩ ↦ (stalkEmb_injective s h).symm ▸ hy', fun hy ↦ ⟨y, hy, rfl⟩⟩
  · have hEq : range (stalkEmb (X := X) (S := S) (Y := Y) (p₀ := p₀) s) = proj ⁻¹' {s.val} := by
      ext z
      constructor
      · rintro ⟨y, rfl⟩; simp only [mem_preimage, proj_stalkEmb, mem_singleton_iff]
      · intro hz
        cases z with
        | inl x =>
          have hxs : x = s.val := hz
          exact ⟨p₀, by rw [stalkEmb_base, hxs]⟩
        | inr p =>
          rcases p with ⟨s', y⟩
          have hps : s' = s := Subtype.ext hz
          subst hps
          exact ⟨y.val, stalkEmb_of_ne s' y.property⟩
    rw [hEq]
    exact isClosed_singleton.preimage continuous_proj

/-- `StalkDuplicate X S Y p₀` is Hausdorff when `X` and `Y` are Hausdorff. -/
theorem t2Space [T2Space X] [T2Space Y] : T2Space (StalkDuplicate X S Y p₀) where
  t2 z₁ z₂ hne := by
    by_cases hp : proj z₁ = proj z₂
    · have hs_ex : ∃ (s : S) (y₁ y₂ : Y), z₁ = stalkEmb s y₁ ∧ z₂ = stalkEmb s y₂ := by
        cases z₁ with
        | inl x₁ =>
          cases z₂ with
          | inl x₂ => exact (hne (congrArg Sum.inl hp)).elim
          | inr q =>
            have hx : x₁ = q.1.val := hp
            exact ⟨q.1, p₀, q.2.val, by rw [stalkEmb_base, hx],
              (stalkEmb_of_ne q.1 q.2.property).symm⟩
        | inr p =>
          cases z₂ with
          | inl x₂ =>
            have hx : p.1.val = x₂ := hp
            exact ⟨p.1, p.2.val, p₀, (stalkEmb_of_ne p.1 p.2.property).symm,
              by rw [stalkEmb_base, hx]⟩
          | inr q =>
            rcases p with ⟨s₁, y₁⟩
            rcases q with ⟨s₂, y₂⟩
            have hss : s₁ = s₂ := Subtype.ext hp
            subst hss
            exact ⟨s₁, y₁.val, y₂.val, (stalkEmb_of_ne s₁ y₁.property).symm,
              (stalkEmb_of_ne s₁ y₂.property).symm⟩
      rcases hs_ex with ⟨s, y₁, y₂, rfl, rfl⟩
      have hyne : y₁ ≠ y₂ := fun h ↦ hne (congrArg (stalkEmb s) h)
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hy₁V₁, hy₂V₂, hdisj⟩ := t2_separation hyne
      by_cases hp₁ : p₀ ∈ V₁
      · have hp₂ : p₀ ∉ V₂ := fun hp₂ ↦ disjoint_left.1 hdisj hp₁ hp₂
        refine ⟨baseNhd Set.univ s V₁, stalkEmb s '' V₂,
          isOpen_baseNhd isOpen_univ s trivial hV₁o, isOpen_stalkEmb_image s hV₂o hp₂,
          Or.inr ⟨y₁, hy₁V₁, rfl⟩, ⟨y₂, hy₂V₂, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ (⟨_, hne'⟩ | ⟨a, haV₁, rfl⟩) ⟨b, hbV₂, hEq⟩
        · rw [← hEq, proj_stalkEmb] at hne'; exact hne' rfl
        · exact disjoint_left.1 hdisj haV₁ ((stalkEmb_injective s hEq) ▸ hbV₂)
      · refine ⟨stalkEmb s '' V₁, baseNhd Set.univ s V₂,
          isOpen_stalkEmb_image s hV₁o hp₁, isOpen_baseNhd isOpen_univ s trivial hV₂o,
          ⟨y₁, hy₁V₁, rfl⟩, Or.inr ⟨y₂, hy₂V₂, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨a, haV₁, rfl⟩ (⟨_, hne'⟩ | ⟨b, hbV₂, hEq⟩)
        · rw [proj_stalkEmb] at hne'; exact hne' rfl
        · exact disjoint_left.1 hdisj haV₁ ((stalkEmb_injective s hEq.symm) ▸ hbV₂)
    · obtain ⟨U₁, U₂, hU₁o, hU₂o, hz₁, hz₂, hdisj⟩ := t2_separation hp
      exact ⟨proj ⁻¹' U₁, proj ⁻¹' U₂, hU₁o.preimage continuous_proj, hU₂o.preimage continuous_proj,
        hz₁, hz₂, hdisj.preimage proj⟩

/-- `StalkDuplicate X S Y p₀` is compact when `X` and `Y` are compact. -/
theorem compactSpace [CompactSpace X] [CompactSpace Y] :
    CompactSpace (StalkDuplicate X S Y p₀) := by
  classical
  refine isCompact_univ_iff.1 (isCompact_iff_finite_subcover.2 fun {ι} W hWo hcov ↦ ?_)
  have hpick : ∀ x : X, ∃ (i : ι) (U : Set X),
      Sum.inl x ∈ W i ∧ IsOpen U ∧ x ∈ U ∧ ∀ z ∈ U, z ≠ x → proj ⁻¹' {z} ⊆ W i := fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (Sum.inl x)))
    obtain ⟨U, hUo, hxU, hUsub⟩ := (hWo i).2 x hi
    exact ⟨i, U, hi, hUo, hxU, hUsub⟩
  choose ix U hixW hUo hxU hUsub using hpick
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩
  have hstalk : ∀ x : X, ∃ F : Finset ι,
      proj ⁻¹' {x} ⊆ ⋃ i ∈ F, W i := fun x ↦ by
    by_cases hxS : x ∈ S
    · have hK : IsCompact (range (stalkEmb (p₀ := p₀) ⟨x, hxS⟩)) :=
        isCompact_range (continuous_stalkEmb ⟨x, hxS⟩)
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover W hWo fun z _ ↦ hcov (mem_univ z)
      refine ⟨F, fun z hz ↦ hF ?_⟩
      cases z with
      | inl x' =>
        have hEq : x' = x := hz
        exact ⟨p₀, by rw [stalkEmb_base, hEq]⟩
      | inr q =>
        rcases q with ⟨s', y⟩
        have hq : s' = ⟨x, hxS⟩ := Subtype.ext hz
        subst hq
        exact ⟨y.val, stalkEmb_of_ne ⟨x, hxS⟩ y.property⟩
    · refine ⟨{ix x}, fun z hz ↦ ?_⟩
      cases z with
      | inl x' =>
        have hEq : x' = x := hz
        subst hEq
        exact mem_iUnion₂.2 ⟨ix x', Finset.mem_singleton_self _, hixW x'⟩
      | inr q => exact (hxS (hz ▸ q.1.property)).elim
  choose Fx hFx using hstalk
  refine ⟨t.image ix ∪ t.biUnion Fx, fun z _ ↦ ?_⟩
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (ht (mem_univ (proj z)))
  by_cases hEq : proj z = x
  · obtain ⟨i, hiFx, hzi⟩ := mem_iUnion₂.1 (hFx x hEq)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨x, hxt, hiFx⟩), hzi⟩
  · exact mem_iUnion₂.2 ⟨ix x, Finset.mem_union_left _ (Finset.mem_image_of_mem ix hxt),
      hUsub x (proj z) hzx hEq rfl⟩

/-- `StalkDuplicate X S Y p₀` is preconnected when `X` and `Y` are preconnected. -/
theorem preconnectedSpace [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (StalkDuplicate X S Y p₀) := by
  refine ⟨(isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).2 fun U V hUc hVc
      huniv hdisj ↦ ?_⟩
  have hclopU : IsClopen U := by
    refine ⟨hUc, ?_⟩
    have hEq : U = Vᶜ := Subset.antisymm (fun z hzU hzV ↦ disjoint_left.1 hdisj hzU hzV)
      fun z hzV ↦ (huniv (mem_univ z)).resolve_right hzV
    rw [hEq]
    exact hVc.isOpen_compl
  have hclopV : IsClopen V := by
    refine ⟨hVc, ?_⟩
    have hEq : V = Uᶜ := Subset.antisymm (fun z hzV hzU ↦ disjoint_left.1 hdisj hzU hzV)
      fun z hzU ↦ (huniv (mem_univ z)).resolve_left hzU
    rw [hEq]
    exact hUc.isOpen_compl
  have hsat : ∀ z : StalkDuplicate X S Y p₀, z ∈ U ↔ Sum.inl (proj z) ∈ U := fun z ↦ by
    cases z with
    | inl x => rfl
    | inr p =>
      have hclop : IsClopen (stalkEmb p.1 ⁻¹' U) := hclopU.preimage (continuous_stalkEmb p.1)
      rcases isClopen_iff.1 hclop with hemp | hall
      · constructor
        · intro hpU
          have : p.2.val ∈ stalkEmb p.1 ⁻¹' U := by
            change stalkEmb p.1 p.2.val ∈ U
            rwa [stalkEmb_of_ne p.1 p.2.property]
          rw [hemp] at this
          exact this.elim
        · intro hxU
          have : p₀ ∈ stalkEmb p.1 ⁻¹' U := by
            change stalkEmb p.1 p₀ ∈ U
            rwa [stalkEmb_base]
          rw [hemp] at this
          exact this.elim
      · constructor <;> intro _
        · have hmem : p₀ ∈ stalkEmb p.1 ⁻¹' U := by rw [hall]; trivial
          change stalkEmb p.1 p₀ ∈ U at hmem
          rwa [stalkEmb_base] at hmem
        · have hmem : p.2.val ∈ stalkEmb p.1 ⁻¹' U := by rw [hall]; trivial
          change stalkEmb p.1 p.2.val ∈ U at hmem
          rwa [stalkEmb_of_ne p.1 p.2.property] at hmem
  have hopenX : IsOpen (Sum.inl ⁻¹' U : Set X) := by
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨O, hOo, hxO, hOsub⟩ := hclopU.isOpen.2 x hx
    refine ⟨O, fun z hz ↦ ?_, hOo, hxO⟩
    by_cases hzx : z = x
    · exact hzx ▸ hx
    · exact hOsub z hz hzx rfl
  have hopenXc : IsOpen ((Sum.inl ⁻¹' U : Set X)ᶜ) := by
    have hEq : ((Sum.inl ⁻¹' U : Set X)ᶜ) = Sum.inl ⁻¹' V := by
      ext x
      simp only [mem_compl_iff]
      exact ⟨fun hxU ↦ (huniv (mem_univ (Sum.inl x))).resolve_left hxU,
        fun hxV hxU ↦ disjoint_left.1 hdisj hxU hxV⟩
    rw [hEq, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨O, hOo, hxO, hOsub⟩ := hclopV.isOpen.2 x hx
    refine ⟨O, fun z hz ↦ ?_, hOo, hxO⟩
    by_cases hzx : z = x
    · exact hzx ▸ hx
    · exact hOsub z hz hzx rfl
  have hclopX : IsClopen (Sum.inl ⁻¹' U : Set X) := ⟨isOpen_compl_iff.1 hopenXc, hopenX⟩
  rcases isClopen_iff.1 hclopX with hemp | hall
  · right
    intro z _
    refine (huniv (mem_univ z)).resolve_left fun hzU ↦ ?_
    have : proj z ∈ (Sum.inl ⁻¹' U : Set X) := (hsat z).1 hzU
    rw [hemp] at this
    exact this
  · left
    intro z _
    have : proj z ∈ (Sum.inl ⁻¹' U : Set X) := by rw [hall]; trivial
    exact (hsat z).2 this

/-- `StalkDuplicate X S Y p₀` is zero-dimensional when `X` and `Y` are zero-dimensional `T₁`. -/
theorem zeroDimensionalSpace [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T1Space X] [T1Space Y] : ZeroDimensionalSpace (StalkDuplicate X S Y p₀) := by
  classical
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := {W : Set (StalkDuplicate X S Y p₀) | IsClopen W}) (fun _ h ↦ h) ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro z W hzW hWo
  cases z with
  | inr p =>
    have hVo : IsOpen (stalkEmb p.1 ⁻¹' W \ {p₀}) :=
      (hWo.1 p.1).sdiff isClosed_singleton
    have hpV : p.2.val ∈ stalkEmb p.1 ⁻¹' W \ {p₀} :=
      ⟨by simpa only [mem_preimage, stalkEmb_of_ne p.1 p.2.property] using hzW, p.2.property⟩
    obtain ⟨C, hCclop, hpC, hCV⟩ := exists_isClopen_mem_of_isOpen hVo hpV
    have hp₀C : p₀ ∉ C := fun hp₀ ↦ (hCV hp₀).2 rfl
    have hopen : IsOpen (stalkEmb (p₀ := p₀) p.1 '' C) :=
      isOpen_stalkEmb_image p.1 hCclop.isOpen hp₀C
    have hclosed : IsClosed (stalkEmb (p₀ := p₀) p.1 '' C) := by
      rw [← isOpen_compl_iff]
      have hEq : (stalkEmb (p₀ := p₀) p.1 '' C)ᶜ = baseNhd (p₀ := p₀) Set.univ p.1 Cᶜ := by
        ext q
        simp only [mem_compl_iff, mem_image, baseNhd, mem_ofPred_eq, mem_univ, true_and,
          not_exists, not_and]
        constructor
        · intro hq
          by_cases hqp : proj q = p.1.val
          · right
            cases q with
            | inl x =>
              have hx : x = p.1.val := hqp
              exact ⟨p₀, hp₀C, by rw [stalkEmb_base, hx]⟩
            | inr r =>
              rcases r with ⟨sr, yr⟩
              have hr : sr = p.1 := Subtype.ext hqp
              subst hr
              exact ⟨yr.val, fun hrC ↦ hq yr.val hrC (stalkEmb_of_ne p.1 yr.property),
                (stalkEmb_of_ne p.1 yr.property).symm⟩
          · exact Or.inl hqp
        · rintro (hne | ⟨y, hyC, rfl⟩) y' hy' hEq
          · rw [← hEq, proj_stalkEmb] at hne; exact hne rfl
          · exact hyC ((stalkEmb_injective p.1 hEq) ▸ hy')
      rw [hEq]
      exact isOpen_baseNhd isOpen_univ p.1 trivial hCclop.isClosed.isOpen_compl
    refine ⟨stalkEmb p.1 '' C, ⟨hclosed, hopen⟩,
      ⟨p.2.val, hpC, stalkEmb_of_ne p.1 p.2.property⟩, ?_⟩
    rintro _ ⟨y, hyC, rfl⟩
    exact (hCV hyC).1
  | inl x =>
    obtain ⟨U, hUo, hxU, hUsub⟩ := hWo.2 x hzW
    obtain ⟨K, hKclop, hxK, hKU⟩ := exists_isClopen_mem_of_isOpen hUo hxU
    by_cases hxS : x ∈ S
    · let s : S := ⟨x, hxS⟩
      have hp₀W : p₀ ∈ stalkEmb s ⁻¹' W := by
        simpa only [mem_preimage, stalkEmb_base] using hzW
      obtain ⟨C, hCclop, hp₀C, hCW⟩ := exists_isClopen_mem_of_isOpen (hWo.1 s) hp₀W
      have hopen : IsOpen (baseNhd (p₀ := p₀) K s C) :=
        isOpen_baseNhd hKclop.isOpen s hxK hCclop.isOpen
      have hclosed : IsClosed (baseNhd (p₀ := p₀) K s C) := by
        rw [← isOpen_compl_iff]
        have hEq : (baseNhd (p₀ := p₀) K s C)ᶜ =
            (proj (p₀ := p₀) ⁻¹' Kᶜ) ∪ (stalkEmb (p₀ := p₀) s '' Cᶜ) := by
          ext q
          simp only [mem_compl_iff, baseNhd, mem_ofPred_eq, mem_union, mem_preimage, mem_image]
          constructor
          · intro hq
            push Not at hq
            by_cases hqs : proj q = x
            · right
              cases q with
              | inl x' =>
                have hEq' : x' = x := hqs
                exact ⟨p₀, fun hp₀ ↦ hq.2 p₀ hp₀ (by rw [stalkEmb_base, hEq']),
                  by rw [stalkEmb_base, hEq']⟩
              | inr r =>
                rcases r with ⟨sr, yr⟩
                have hr : sr = s := Subtype.ext hqs
                subst hr
                exact ⟨yr.val, fun hrC ↦ hq.2 yr.val hrC (stalkEmb_of_ne s yr.property).symm,
                  stalkEmb_of_ne s yr.property⟩
            · left
              intro hqK
              exact hqs (hq.1 hqK)
          · rintro (hqKc | ⟨y, hyCc, rfl⟩) (⟨hqK, hne⟩ | ⟨y', hy'C, hEq⟩)
            · exact hqKc hqK
            · rw [hEq, proj_stalkEmb] at hqKc; exact hqKc hxK
            · rw [proj_stalkEmb] at hne; exact hne rfl
            · exact hyCc ((stalkEmb_injective s hEq) ▸ hy'C)
        rw [hEq]
        exact (hKclop.isClosed.isOpen_compl.preimage continuous_proj).union
          (isOpen_stalkEmb_image s hCclop.isClosed.isOpen_compl (not_not.2 hp₀C))
      refine ⟨baseNhd K s C, ⟨hclosed, hopen⟩, Or.inr ⟨p₀, hp₀C, (stalkEmb_base s).symm⟩, ?_⟩
      rintro q (⟨hqK, hne⟩ | ⟨y, hyC, rfl⟩)
      · exact hUsub (proj q) (hKU hqK) hne rfl
      · exact hCW hyC
    · refine ⟨proj ⁻¹' K, hKclop.preimage continuous_proj, hxK, fun q hqK ↦ ?_⟩
      by_cases hqx : proj q = x
      · cases q with
        | inl x' =>
          have hEq : x' = x := hqx
          exact hEq ▸ hzW
        | inr r => exact (hxS (hqx ▸ r.1.property)).elim
      · exact hUsub (proj q) (hKU hqK) hqx rfl

/-- `StalkDuplicate X S Y p₀` is countably tight when `X` and `Y` are countably tight `T₁`. -/
theorem countablyTightSpace [CountablyTightSpace X] [CountablyTightSpace Y]
    [T1Space X] [T1Space Y] : CountablyTightSpace (StalkDuplicate X S Y p₀) where
  out A z hz := by
    classical
    cases z with
    | inr p =>
      have hopen : IsOpen (stalkEmb p.1 '' ({p₀}ᶜ : Set Y)) :=
        isOpen_stalkEmb_image p.1 isClosed_singleton.isOpen_compl (not_not.2 rfl)
      have hpcl : p.2.val ∈ closure (stalkEmb p.1 ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hpV
        have hVo' : IsOpen (stalkEmb p.1 '' (V \ {p₀})) :=
          isOpen_stalkEmb_image p.1 (hVo.sdiff isClosed_singleton) (fun h ↦ h.2 rfl)
        obtain ⟨q, ⟨y, ⟨hyV, hyne⟩, rfl⟩, hqA⟩ := mem_closure_iff.1 hz _ hVo'
          ⟨p.2.val, ⟨hpV, p.2.property⟩, stalkEmb_of_ne p.1 p.2.property⟩
        exact ⟨y, hyV, hqA⟩
      obtain ⟨D, hDsub, hDcnt, hpD⟩ := CountablyTightSpace.out (stalkEmb p.1 ⁻¹' A) p.2.val hpcl
      refine ⟨stalkEmb p.1 '' D, (image_mono hDsub).trans (image_preimage_subset _ _),
        hDcnt.image _, ?_⟩
      rw [← stalkEmb_of_ne p.1 p.2.property]
      exact image_closure_subset_closure_image (continuous_stalkEmb p.1) (mem_image_of_mem _ hpD)
    | inl x =>
      have hsplit : A = (A ∩ proj ⁻¹' {x}) ∪ (A \ proj ⁻¹' {x}) := by
        ext q; by_cases h : proj q = x <;> simp
      rw [hsplit, closure_union] at hz
      rcases hz with hz1 | hz2
      · by_cases hxS : x ∈ S
        · let s : S := ⟨x, hxS⟩
          have hp₀cl : p₀ ∈ closure (stalkEmb s ⁻¹' A) := by
            rw [mem_closure_iff]
            intro V hVo hp₀V
            obtain ⟨q, hqB, hqA, hqx⟩ := mem_closure_iff.1 hz1 (baseNhd Set.univ s V)
              (isOpen_baseNhd isOpen_univ s trivial hVo) (Or.inr ⟨p₀, hp₀V, (stalkEmb_base s).symm⟩)
            rcases hqB with ⟨_, hne⟩ | ⟨y, hyV, rfl⟩
            · exact (hne hqx).elim
            · exact ⟨y, hyV, hqA⟩
          obtain ⟨D, hDsub, hDcnt, hp₀D⟩ := CountablyTightSpace.out (stalkEmb s ⁻¹' A) p₀ hp₀cl
          refine ⟨stalkEmb s '' D, (image_mono hDsub).trans (image_preimage_subset _ _),
            hDcnt.image _, ?_⟩
          rw [← stalkEmb_base s]
          exact image_closure_subset_closure_image (continuous_stalkEmb s) (mem_image_of_mem _ hp₀D)
        · have hsub : A ∩ proj ⁻¹' {x} ⊆ {Sum.inl x} := by
            rintro q ⟨_, hqx⟩
            cases q with
            | inl x' => exact congrArg Sum.inl hqx
            | inr r => exact (hxS (hqx ▸ r.1.property)).elim
          have hmem : Sum.inl x ∈ A := by
            have hne : (A ∩ proj ⁻¹' {x}).Nonempty := closure_nonempty_iff.1 ⟨Sum.inl x, hz1⟩
            obtain ⟨q, hq⟩ := hne
            exact (mem_singleton_iff.1 (hsub hq)) ▸ hq.1
          exact ⟨{Sum.inl x}, singleton_subset_iff.2 hmem, countable_singleton _,
            subset_closure rfl⟩
      · have hxcl : x ∈ closure (proj '' (A \ proj ⁻¹' {x})) :=
          image_closure_subset_closure_image continuous_proj (mem_image_of_mem proj hz2)
        obtain ⟨E, hEsub, hEcnt, hxE⟩ :=
          CountablyTightSpace.out (proj '' (A \ proj ⁻¹' {x})) x hxcl
        have hpick : ∀ e : E, ∃ q ∈ A \ proj ⁻¹' {x}, proj q = e.val := fun e ↦ hEsub e.property
        choose qf hqfA hqfproj using hpick
        have : Countable E := hEcnt.to_subtype
        refine ⟨range qf, by rintro _ ⟨e, rfl⟩; exact (hqfA e).1, countable_range qf, ?_⟩
        refine mem_closure_iff.2 fun W hWo hxW ↦ ?_
        obtain ⟨U, hUo, hxU, hUsub⟩ := hWo.2 x hxW
        obtain ⟨e, heU, heE⟩ := mem_closure_iff.1 hxE U hUo hxU
        have hne : e ≠ x := fun hEq ↦
        (hqfA ⟨e, heE⟩).2 ((hqfproj ⟨e, heE⟩).trans hEq)
        exact ⟨qf ⟨e, heE⟩, hUsub e heU hne (hqfproj ⟨e, heE⟩), mem_range_self _⟩

/-- `StalkDuplicate X S Y p₀` has no nontrivial convergent sequence if neither `X` nor `Y` does. -/
theorem not_hasNontrivialConvergentSequence [T1Space X]
    (hX : ¬HasNontrivialConvergentSequence X) (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (StalkDuplicate X S Y p₀) := by
  have : SequentiallyDiscreteSpace X :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hX
  rintro ⟨f, z, hfinj, hftend⟩
  have hproj_tend : Tendsto (proj ∘ f) atTop (𝓝 (proj z)) :=
    (continuous_proj.tendsto z).comp hftend
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (proj ∘ f) (proj z) hproj_tend)
  by_cases hzS : proj z ∈ S
  · let s : S := ⟨proj z, hzS⟩
    have hmem : ∀ k : ℕ, ∃ y : Y, stalkEmb s y = f (N + k) := fun k ↦ by
      have hpk : proj (f (N + k)) = s.val := hN (N + k) (Nat.le_add_right N k)
      cases hf : f (N + k) with
      | inl x =>
        rw [hf, proj_inl] at hpk
        exact ⟨p₀, by rw [stalkEmb_base, ← hpk]⟩
      | inr r =>
        rcases r with ⟨sr, yr⟩
        rw [hf, proj_inr] at hpk
        have hrs : sr = s := Subtype.ext hpk
        subst hrs
        exact ⟨yr.val, stalkEmb_of_ne s yr.property⟩
    choose g hg using hmem
    have hzmem : ∃ y₀ : Y, stalkEmb s y₀ = z := by
      cases hz : z with
      | inl x =>
        have hx : x = s.val := by simp only [hz, ne_eq, proj_inl, s]
        exact ⟨p₀, by rw [stalkEmb_base, ← hx]⟩
      | inr r =>
        rcases r with ⟨sr, yr⟩
        have hrs : sr = s := Subtype.ext (by simp only [hz, ne_eq, proj_inr, s])
        subst hrs
        exact ⟨yr.val, stalkEmb_of_ne s yr.property⟩
    obtain ⟨y₀, hy₀⟩ := hzmem
    have hginj : Injective g := fun i j hij ↦ by
      have hEq : f (N + i) = f (N + j) :=
        (hg i).symm.trans ((congrArg (stalkEmb s) hij).trans (hg j))
      have := hfinj hEq
      omega
    have hgtend : Tendsto g atTop (𝓝 y₀) := by
      rw [(isClosedEmbedding_stalkEmb s).isEmbedding.tendsto_nhds_iff, hy₀]
      have hEq : stalkEmb s ∘ g = fun k ↦ f (N + k) := funext hg
      rw [hEq]
      have hshift : Tendsto (fun k : ℕ ↦ N + k) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N
      exact hftend.comp hshift
    exact hY ⟨⟨g, y₀, hginj, hgtend⟩⟩
  · have hEqN : f N = Sum.inl (proj z) := by
      have h1 : proj (f N) = proj z := hN N le_rfl
      cases hf : f N with
      | inl x => rw [hf, proj_inl] at h1; exact congrArg Sum.inl h1
      | inr r => rw [hf, proj_inr] at h1; exact (hzS (h1 ▸ r.1.property)).elim
    have hEqN1 : f (N + 1) = Sum.inl (proj z) := by
      have h1 : proj (f (N + 1)) = proj z := hN (N + 1) (Nat.le_succ N)
      cases hf : f (N + 1) with
      | inl x => rw [hf, proj_inl] at h1; exact congrArg Sum.inl h1
      | inr r => rw [hf, proj_inr] at h1; exact (hzS (h1 ▸ r.1.property)).elim
    exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (hEqN.trans hEqN1.symm))

/-- `StalkDuplicate X S Y p₀` fails `ccc` when `S` is uncountable and `Y` has a point `y₁ ≠ p₀`. -/
theorem not_ccc [T1Space Y] (hSunc : ¬S.Countable) {y₁ : Y} (hy₁ : y₁ ≠ p₀) :
    ¬∀ ℱ : Set (Set (StalkDuplicate X S Y p₀)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  intro hccc
  let f : S → Set (StalkDuplicate X S Y p₀) := fun s ↦ stalkEmb s '' ({p₀}ᶜ : Set Y)
  have hfOpen : ∀ s : S, IsOpen (f s) := fun s ↦
    isOpen_stalkEmb_image s isClosed_singleton.isOpen_compl (not_not.2 rfl)
  have hfNe : ∀ s : S, (f s).Nonempty := fun s ↦ ⟨stalkEmb s y₁, y₁, hy₁, rfl⟩
  have hdisj : (range f).PairwiseDisjoint id := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hs : s₁ ≠ s₂ := fun h ↦ hne (congrArg f h)
    change Disjoint (f s₁) (f s₂)
    rw [disjoint_left]
    rintro _ ⟨a, _, rfl⟩ ⟨b, _, hEq⟩
    exact stalkEmb_ne_of_ne hs a b hEq.symm
  have hfinj : Injective f := fun s₁ s₂ hEq ↦ by
    by_contra hs
    obtain ⟨z, hz⟩ := hfNe s₁
    have hz₂ : z ∈ f s₂ := hEq ▸ hz
    rcases hz with ⟨a, _, rfl⟩
    rcases hz₂ with ⟨b, _, h⟩
    exact stalkEmb_ne_of_ne hs a b h.symm
  have hcnt := hccc (range f) (by rintro _ ⟨s, rfl⟩; exact ⟨hfOpen s, hfNe s⟩) hdisj
  have : Countable S := countable_univ_iff.1
    ((hcnt.preimage hfinj).mono fun _ _ ↦ mem_range_self _)
  exact hSunc (Set.countable_coe_iff.1 this)

/-- `StalkDuplicate X S Y p₀` has weight at most `𝔠` when `X` and `Y` have weight at most `𝔠` and
`#S ≤ 𝔠` (in `Type 0`). -/
theorem weightAtMostContinuum {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [hX : WeightAtMostContinuum X] [hY : WeightAtMostContinuum Y]
    {S : Set X} {p₀ : Y} (hScard : #S ≤ 𝔠) :
    WeightAtMostContinuum (StalkDuplicate X S Y p₀) := by
  classical
  obtain ⟨BX, hBX, hBXc⟩ := hX.out
  obtain ⟨BY, hBY, hBYc⟩ := hY.out
  let B₁ : Set (Set (StalkDuplicate X S Y p₀)) :=
    range fun p : S × BY ↦ stalkEmb (p₀ := p₀) p.1 '' (p.2.val \ {p₀})
  let B₂ : Set (Set (StalkDuplicate X S Y p₀)) :=
    range fun U : BX ↦ proj (S := S) (Y := Y) (p₀ := p₀) ⁻¹' U.val
  let B₃ : Set (Set (StalkDuplicate X S Y p₀)) :=
    range fun t : BX × S × BY ↦ baseNhd (p₀ := p₀) t.1.val t.2.1 t.2.2.val
  let B₃' : Set (Set (StalkDuplicate X S Y p₀)) :=
    {W ∈ B₃ | IsOpen W}
  refine ⟨⟨B₁ ∪ B₂ ∪ B₃', isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · rintro W ((⟨⟨s, V⟩, rfl⟩ | ⟨U, rfl⟩) | ⟨_, hWo⟩)
    · exact isOpen_stalkEmb_image s
        ((hBY.isOpen V.property).sdiff isClosed_singleton) (fun h ↦ h.2 rfl)
    · exact (hBX.isOpen U.property).preimage continuous_proj
    · exact hWo
  · intro z W hzW hWo
    cases z with
    | inr p =>
      obtain ⟨V, hVBY, hpV, hVW⟩ := hBY.isOpen_iff.1 (hWo.1 p.1) p.2.val
        (by simpa only [mem_preimage, stalkEmb_of_ne p.1 p.2.property] using hzW)
      refine ⟨stalkEmb p.1 '' (V \ {p₀}), Or.inl (Or.inl ⟨(p.1, ⟨V, hVBY⟩), rfl⟩),
        ⟨p.2.val, ⟨hpV, p.2.property⟩, stalkEmb_of_ne p.1 p.2.property⟩, ?_⟩
      rintro _ ⟨y, ⟨hyV, _⟩, rfl⟩
      exact hVW hyV
    | inl x =>
      obtain ⟨U₀, hU₀o, hxU₀, hU₀sub⟩ := hWo.2 x hzW
      obtain ⟨U, hUBX, hxU, hUU₀⟩ := hBX.isOpen_iff.1 hU₀o x hxU₀
      by_cases hxS : x ∈ S
      · let s : S := ⟨x, hxS⟩
        obtain ⟨V, hVBY, hp₀V, hVW⟩ := hBY.isOpen_iff.1 (hWo.1 s) p₀
          (by simpa only [mem_preimage, stalkEmb_base] using hzW)
        have hopenB : IsOpen (baseNhd (p₀ := p₀) U s V) :=
          isOpen_baseNhd (hBX.isOpen hUBX) s hxU (hBY.isOpen hVBY)
        refine ⟨baseNhd U s V, Or.inr ⟨⟨(⟨U, hUBX⟩, s, ⟨V, hVBY⟩), rfl⟩, hopenB⟩,
          Or.inr ⟨p₀, hp₀V, (stalkEmb_base s).symm⟩, ?_⟩
        rintro q (⟨hqU, hne⟩ | ⟨y, hyV, rfl⟩)
        · exact hU₀sub (proj q) (hUU₀ hqU) hne rfl
        · exact hVW hyV
      · refine ⟨proj ⁻¹' U, Or.inl (Or.inr ⟨⟨U, hUBX⟩, rfl⟩), hxU, fun q hqU ↦ ?_⟩
        by_cases hqx : proj q = x
        · cases q with
          | inl x' => exact (show x' = x from hqx) ▸ hzW
          | inr r => exact (hxS (hqx ▸ r.1.property)).elim
        · exact hU₀sub (proj q) (hUU₀ hqU) hqx rfl
  · have hB₁ : #B₁ ≤ 𝔠 := by
      calc #B₁ ≤ #(S × BY) := Cardinal.mk_range_le
        _ = #S * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hScard hBYc
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    have hB₂ : #B₂ ≤ 𝔠 := Cardinal.mk_range_le.trans hBXc
    have hB₃' : #B₃' ≤ 𝔠 := by
      have hB₃ : #B₃ ≤ 𝔠 := by
        calc #B₃ ≤ #(BX × S × BY) := Cardinal.mk_range_le
          _ = #BX * (#S * #BY) := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq]
          _ ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' hBXc (mul_le_mul' hScard hBYc)
          _ = 𝔠 := by
            rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
              Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
      exact (Cardinal.mk_le_mk_of_subset (s := B₃') (t := B₃) fun _ h ↦ h.1).trans hB₃
    calc #(B₁ ∪ B₂ ∪ B₃' : Set _) ≤ #(B₁ ∪ B₂ : Set _) + #B₃' := Cardinal.mk_union_le _ _
      _ ≤ (#B₁ + #B₂) + #B₃' := add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hB₁ hB₂) hB₃'
      _ = 𝔠 := by
        rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
          Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

/-- If `#S > 𝔠` and `Y` has a point `y₁ ≠ p₀`, then `StalkDuplicate X S Y p₀` does not have
weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space Y] {S : Set X} {p₀ y₁ : Y} (hScard : ¬ #S ≤ 𝔠) (hy₁ : y₁ ≠ p₀) :
    ¬WeightAtMostContinuum (StalkDuplicate X S Y p₀) := by
  rintro ⟨ℬ, hℬbasis, hℬcard⟩
  have hpick : ∀ s : S, ∃ W ∈ ℬ,
      stalkEmb (p₀ := p₀) s y₁ ∈ W ∧ W ⊆ stalkEmb (p₀ := p₀) s '' ({p₀}ᶜ : Set Y) := fun s ↦
    hℬbasis.exists_subset_of_mem_open ⟨y₁, hy₁, rfl⟩
      (isOpen_stalkEmb_image s isClosed_singleton.isOpen_compl (not_not.2 rfl))
  choose W hWℬ hyW hWsub using hpick
  have hinj : Injective (fun s : S ↦ (⟨W s, hWℬ s⟩ : ℬ)) := fun s₁ s₂ hEq ↦ by
    by_contra hne
    have hW12 : W s₁ = W s₂ := congrArg Subtype.val hEq
    have hmem : stalkEmb s₁ y₁ ∈ stalkEmb s₂ '' ({p₀}ᶜ : Set Y) := hWsub s₂ (hW12 ▸ hyW s₁)
    rcases hmem with ⟨y₂, _, h⟩
    exact stalkEmb_ne_of_ne hne y₁ y₂ h.symm
  exact hScard ((Cardinal.mk_le_of_injective hinj).trans hℬcard)

/-- `StalkDuplicate X S Y p₀` has cardinality strictly greater than `𝔠` when `X` does. -/
theorem not_cardinalityAtMostContinuum {X Y : Type} {S : Set X} {p₀ : Y}
    (hX : ¬ #X ≤ 𝔠) : ¬ #(StalkDuplicate X S Y p₀) ≤ 𝔠 := fun hle ↦
  hX ((Cardinal.mk_le_of_injective (f := (Sum.inl : X → StalkDuplicate X S Y p₀))
    Sum.inl_injective).trans hle)

/-- `StalkDuplicate X S Y p₀` has no isolated points when neither `X` nor `Y` has isolated points
(and `Y` is `T₁`). -/
theorem noIsolatedPoints
    (hX : ∀ x : X, ¬IsOpen ({x} : Set X)) (hY : ∀ y : Y, ¬IsOpen ({y} : Set Y)) :
    ∀ z : StalkDuplicate X S Y p₀, ¬IsOpen ({z} : Set (StalkDuplicate X S Y p₀)) := by
  intro z hzOpen
  cases z with
  | inl x =>
    obtain ⟨U, hUo, hxU, hUsub⟩ := hzOpen.2 x rfl
    apply hX x
    have hEq : ({x} : Set X) = U := by
      apply Subset.antisymm (singleton_subset_iff.2 hxU)
      intro w hwU
      by_contra hne
      have : Sum.inl w ∈ ({Sum.inl x} : Set (StalkDuplicate X S Y p₀)) := hUsub w hwU hne rfl
      exact hne (Sum.inl.inj (mem_singleton_iff.1 this))
    exact hEq ▸ hUo
  | inr p =>
    have hpre : IsOpen (stalkEmb p.1 ⁻¹' {Sum.inr p}) := hzOpen.1 p.1
    have hEq : stalkEmb p.1 ⁻¹' {Sum.inr p} = {p.2.val} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff]
      rw [← stalkEmb_of_ne p.1 p.2.property]
      exact (stalkEmb_injective p.1).eq_iff
    exact hY p.2.val (hEq ▸ hpre)

/-- Helper for `completelyNormalSpace`: separates `stalkEmb s ⁻¹' A` and `stalkEmb s ⁻¹' B`
with clean basepoint and emptiness conventions. -/
private theorem exists_stalk_sep [CompletelyNormalSpace Y] [T1Space Y]
    {A B : Set (StalkDuplicate X S Y p₀)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B)) (s : S) :
    let A₀ : Set X := Sum.inl ⁻¹' A
    let B₀ : Set X := Sum.inl ⁻¹' B
    let A₁ : Set X := proj '' (A \ range Sum.inl)
    let B₁ : Set X := proj '' (B \ range Sum.inl)
    ∃ (VA VB : Set Y),
      IsOpen VA ∧ IsOpen VB ∧ Disjoint VA VB ∧
      stalkEmb s ⁻¹' A ⊆ VA ∧ stalkEmb s ⁻¹' B ⊆ VB ∧
      (p₀ ∈ VA ↔ s.val ∈ A₀) ∧ (p₀ ∈ VB ↔ s.val ∈ B₀) ∧
      (s.val ∉ B₀ ∧ s.val ∉ B₁ → VB = ∅) ∧ (s.val ∉ A₀ ∧ s.val ∉ A₁ → VA = ∅) := by
  classical
  intro A₀ B₀ A₁ B₁
  have hAemp_of : s.val ∉ A₀ ∧ s.val ∉ A₁ → stalkEmb s ⁻¹' A = ∅ := fun hnoA ↦ by
    ext y
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    intro hyA
    by_cases hyp : y = p₀
    · subst hyp; rw [stalkEmb_base] at hyA; exact hnoA.1 hyA
    · apply hnoA.2
      refine ⟨stalkEmb s y, ⟨hyA, ?_⟩, proj_stalkEmb s y⟩
      rw [stalkEmb_of_ne s hyp]
      rintro ⟨x, hEq⟩
      exact Sum.inl_ne_inr hEq
  have hBemp_of : s.val ∉ B₀ ∧ s.val ∉ B₁ → stalkEmb s ⁻¹' B = ∅ := fun hnoB ↦ by
    ext y
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    intro hyB
    by_cases hyp : y = p₀
    · subst hyp; rw [stalkEmb_base] at hyB; exact hnoB.1 hyB
    · apply hnoB.2
      refine ⟨stalkEmb s y, ⟨hyB, ?_⟩, proj_stalkEmb s y⟩
      rw [stalkEmb_of_ne s hyp]
      rintro ⟨x, hEq⟩
      exact Sum.inl_ne_inr hEq
  by_cases hnoA : s.val ∉ A₀ ∧ s.val ∉ A₁
  · by_cases hnoB : s.val ∉ B₀ ∧ s.val ∉ B₁
    · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, empty_disjoint _, by rw [hAemp_of hnoA],
        by rw [hBemp_of hnoB], by simp [hnoA.1], by simp [hnoB.1], fun _ ↦ rfl, fun _ ↦ rfl⟩
    · let VB : Set Y := if s.val ∈ B₀ then Set.univ else ({p₀}ᶜ : Set Y)
      refine ⟨∅, VB, isOpen_empty, ?_, empty_disjoint _, by rw [hAemp_of hnoA], ?_,
        by simp only [mem_empty_iff_false, hnoA.1], ?_, fun h ↦ (hnoB h).elim, fun _ ↦ rfl⟩
      · dsimp only [VB]; split_ifs
        · exact isOpen_univ
        · exact isClosed_singleton.isOpen_compl
      · intro y hyB
        dsimp only [VB]
        split_ifs with hsB₀
        · trivial
        · intro hyp
          change stalkEmb s y ∈ B at hyB
          rw [hyp, stalkEmb_base] at hyB
          exact hsB₀ hyB
      · dsimp only [VB]; split_ifs with hsB₀ <;> simp [hsB₀]
  · by_cases hnoB : s.val ∉ B₀ ∧ s.val ∉ B₁
    · let VA : Set Y := if s.val ∈ A₀ then Set.univ else ({p₀}ᶜ : Set Y)
      refine ⟨VA, ∅, ?_, isOpen_empty, disjoint_empty _, ?_, by rw [hBemp_of hnoB],
        ?_, by simp only [mem_empty_iff_false, hnoB.1], fun _ ↦ rfl, fun h ↦ (hnoA h).elim⟩
      · dsimp only [VA]; split_ifs
        · exact isOpen_univ
        · exact isClosed_singleton.isOpen_compl
      · intro y hyA
        dsimp only [VA]
        split_ifs with hsA₀
        · trivial
        · intro hyp
          change stalkEmb s y ∈ A at hyA
          rw [hyp, stalkEmb_base] at hyA
          exact hsA₀ hyA
      · dsimp only [VA]; split_ifs with hsA₀ <;> simp [hsA₀]
    · have hs1 : Disjoint (closure (stalkEmb s ⁻¹' A)) (stalkEmb s ⁻¹' B) :=
        (hAB.preimage (stalkEmb s)).mono_left
          ((continuous_stalkEmb (p₀ := p₀) s).closure_preimage_subset A)
      have hs2 : Disjoint (stalkEmb s ⁻¹' A) (closure (stalkEmb s ⁻¹' B)) :=
        (hBA.preimage (stalkEmb s)).mono_right
          ((continuous_stalkEmb (p₀ := p₀) s).closure_preimage_subset B)
      obtain ⟨VA₀, VB₀, hVA₀o, hVB₀o, hAsub, hBsub, hVdisj⟩ :=
        separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hs1 hs2)
      let VA : Set Y := if s.val ∈ A₀ then VA₀ else VA₀ \ {p₀}
      let VB : Set Y := if s.val ∈ B₀ then VB₀ else VB₀ \ {p₀}
      refine ⟨VA, VB, ?_, ?_, ?_, ?_, ?_, ?_, ?_, fun h ↦ (hnoB h).elim,
        fun h ↦ (hnoA h).elim⟩
      · dsimp only [VA]; split_ifs
        · exact hVA₀o
        · exact hVA₀o.sdiff isClosed_singleton
      · dsimp only [VB]; split_ifs
        · exact hVB₀o
        · exact hVB₀o.sdiff isClosed_singleton
      · refine hVdisj.mono ?_ ?_
        · dsimp only [VA]; split_ifs
          · exact Subset.rfl
          · exact sdiff_subset
        · dsimp only [VB]; split_ifs
          · exact Subset.rfl
          · exact sdiff_subset
      · intro y hyA
        dsimp only [VA]
        split_ifs with hsA₀
        · exact hAsub hyA
        · refine ⟨hAsub hyA, fun hyp ↦ ?_⟩
          change stalkEmb s y ∈ A at hyA
          rw [hyp, stalkEmb_base] at hyA
          exact hsA₀ hyA
      · intro y hyB
        dsimp only [VB]
        split_ifs with hsB₀
        · exact hBsub hyB
        · refine ⟨hBsub hyB, fun hyp ↦ ?_⟩
          change stalkEmb s y ∈ B at hyB
          rw [hyp, stalkEmb_base] at hyB
          exact hsB₀ hyB
      · dsimp only [VA]
        split_ifs with hsA₀
        · refine iff_of_true (hAsub ?_) hsA₀
          change stalkEmb s p₀ ∈ A
          rw [stalkEmb_base]
          exact hsA₀
        · simp only [Set.mem_sdiff, mem_singleton_iff, not_true_eq_false, and_false, hsA₀]
      · dsimp only [VB]
        split_ifs with hsB₀
        · refine iff_of_true (hBsub ?_) hsB₀
          change stalkEmb s p₀ ∈ B
          rw [stalkEmb_base]
          exact hsB₀
        · simp only [Set.mem_sdiff, mem_singleton_iff, not_true_eq_false, and_false, hsB₀]

/-- Helper for `completelyNormalSpace`: openness of each assembled separating neighbourhood. -/
private theorem isOpen_sepNhd [T1Space X] {A₀ B₁ : Set X} {Ga : A₀ → Set X} {VA : S → Set Y}
    (hGao : ∀ a, IsOpen (Ga a)) (haGa : ∀ a, a.val ∈ Ga a)
    (hGaB₁ : ∀ a, ∀ z ∈ Ga a, z ≠ a.val → z ∉ B₁)
    (hVAo : ∀ s, IsOpen (VA s)) (hp₀VA : ∀ s, p₀ ∈ VA s ↔ s.val ∈ A₀) :
    let G_A : Set X := ⋃ a : A₀, Ga a
    IsOpen ((((Sum.inl : X → StalkDuplicate X S Y p₀) '' G_A) ∪ {z : StalkDuplicate X S Y p₀ |
      ∃ (s : S) (y : {y : Y // y ≠ p₀}),
        z = Sum.inr (s, y) ∧ ((s.val ∈ G_A ∧ s.val ∉ B₁) ∨ y.val ∈ VA s)}) :
      Set (StalkDuplicate X S Y p₀)) := by
  intro G_A
  have hA₀GA : A₀ ⊆ G_A := fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, haGa ⟨a, ha⟩⟩
  have hGAB₁ : ∀ z ∈ G_A, z ∈ B₁ → z ∈ A₀ := by
    intro z hzGA hzB₁
    obtain ⟨a, hza⟩ := mem_iUnion.1 hzGA
    by_cases hEq : z = a.val
    · exact hEq ▸ a.property
    · exact (hGaB₁ a z hza hEq hzB₁).elim
  refine (isOpen_iff _).2 ⟨fun s ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hs : s.val ∈ G_A ∧ s.val ∉ B₁
    · have hEq : stalkEmb s ⁻¹' (((Sum.inl : X → StalkDuplicate X S Y p₀) '' G_A) ∪
          {z : StalkDuplicate X S Y p₀ | ∃ (s : S) (y : {y : Y // y ≠ p₀}),
            z = Sum.inr (s, y) ∧ ((s.val ∈ G_A ∧ s.val ∉ B₁) ∨ y.val ∈ VA s)}) = Set.univ := by
        ext y
        simp only [mem_preimage, mem_univ, iff_true]
        by_cases hyp : y = p₀
        · rw [hyp, stalkEmb_base]; exact Or.inl ⟨s.val, hs.1, rfl⟩
        · rw [stalkEmb_of_ne s hyp]; exact Or.inr ⟨s, ⟨y, hyp⟩, rfl, Or.inl hs⟩
      rw [hEq]; exact isOpen_univ
    · have hEq : stalkEmb s ⁻¹' (((Sum.inl : X → StalkDuplicate X S Y p₀) '' G_A) ∪
          {z : StalkDuplicate X S Y p₀ | ∃ (s : S) (y : {y : Y // y ≠ p₀}),
            z = Sum.inr (s, y) ∧ ((s.val ∈ G_A ∧ s.val ∉ B₁) ∨ y.val ∈ VA s)}) = VA s := by
        ext y
        by_cases hyp : y = p₀
        · subst hyp
          simp only [mem_preimage, stalkEmb_base, hp₀VA s]
          constructor
          · rintro (⟨x', hx'GA, hEq'⟩ | ⟨_, _, hEq', _⟩)
            · have hx' : x' = s.val := Sum.inl.inj hEq'
              subst hx'
              exact hGAB₁ s.val hx'GA (by_contra fun hnot ↦ hs ⟨hx'GA, hnot⟩)
            · exact (Sum.inl_ne_inr hEq').elim
          · intro hsA₀
            exact Or.inl ⟨s.val, hA₀GA hsA₀, rfl⟩
        · simp only [mem_preimage, stalkEmb_of_ne s hyp]
          constructor
          · rintro (⟨_, _, hEq'⟩ | ⟨s', y', hEq', hcond⟩)
            · exact (Sum.inl_ne_inr hEq').elim
            · have hp := Sum.inr.inj hEq'
              have hs' : s' = s := (Prod.mk.inj hp).1.symm
              have hy' : y'.val = y := congrArg Subtype.val (Prod.mk.inj hp).2.symm
              subst hs'
              rcases hcond with h1 | h2
              · exact (hs h1).elim
              · exact hy' ▸ h2
          · intro hyVA
            exact Or.inr ⟨s, ⟨y, hyp⟩, rfl, Or.inr hyVA⟩
      rw [hEq]; exact hVAo s
  · rcases hx with ⟨x', hx'GA, hEq'⟩ | ⟨_, _, hEq', _⟩
    · have hx' : x' = x := Sum.inl.inj hEq'
      subst hx'
      obtain ⟨a, hxa⟩ := mem_iUnion.1 hx'GA
      by_cases hEq : x' = a.val
      · subst hEq
        refine ⟨Ga a, hGao a, hxa, fun z hzGa hza w hw ↦ ?_⟩
        have hzGA : z ∈ G_A := mem_iUnion.2 ⟨a, hzGa⟩
        have hzB₁ : z ∉ B₁ := hGaB₁ a z hzGa hza
        cases w with
        | inl x'' => exact Or.inl ⟨x'', (show x'' = z from hw) ▸ hzGA, rfl⟩
        | inr r =>
          have hEq'' : r.1.val = z := hw
          exact Or.inr ⟨r.1, r.2, rfl, Or.inl ⟨hEq'' ▸ hzGA, hEq'' ▸ hzB₁⟩⟩
      · refine ⟨Ga a \ {a.val}, (hGao a).sdiff isClosed_singleton, ⟨hxa, hEq⟩,
          fun z ⟨hzGa, hza⟩ _ w hw ↦ ?_⟩
        have hzGA : z ∈ G_A := mem_iUnion.2 ⟨a, hzGa⟩
        have hzB₁ : z ∉ B₁ := hGaB₁ a z hzGa hza
        cases w with
        | inl x'' => exact Or.inl ⟨x'', (show x'' = z from hw) ▸ hzGA, rfl⟩
        | inr r =>
          have hEq'' : r.1.val = z := hw
          exact Or.inr ⟨r.1, r.2, rfl, Or.inl ⟨hEq'' ▸ hzGA, hEq'' ▸ hzB₁⟩⟩
    · exact (Sum.inl_ne_inr hEq').elim

/-- `StalkDuplicate X S Y p₀` is completely normal (`T₅*`) when `X` and `Y` are completely normal
`T₁` spaces. -/
theorem completelyNormalSpace [CompletelyNormalSpace X] [CompletelyNormalSpace Y]
    [T1Space X] [T1Space Y] : CompletelyNormalSpace (StalkDuplicate X S Y p₀) where
  completely_normal {A B} hAB hBA := by
    classical
    rw [← separatedNhds_iff_disjoint]
    let A₀ : Set X := Sum.inl ⁻¹' A
    let B₀ : Set X := Sum.inl ⁻¹' B
    let A₁ : Set X := proj '' (A \ range Sum.inl)
    let B₁ : Set X := proj '' (B \ range Sum.inl)
    have hdisjAB : Disjoint A B := hAB.mono_left subset_closure
    have hsep01 : Disjoint (closure A₀) B₀ := by
      rw [disjoint_left]
      intro b hbcl hbB₀
      have hbclA : (Sum.inl b : StalkDuplicate X S Y p₀) ∈ closure A := by
        refine (@mem_closure_iff (StalkDuplicate X S Y p₀) _ (Sum.inl b) A).2 fun W hWo hbW ↦ ?_
        obtain ⟨U, hUo, hbU, hUsub⟩ := hWo.2 b hbW
        obtain ⟨a, haU, haA₀⟩ := mem_closure_iff.1 hbcl U hUo hbU
        by_cases hab : a = b
        · exact (disjoint_left.1 hdisjAB (hab ▸ haA₀) hbB₀).elim
        · exact ⟨Sum.inl a, hUsub a haU hab rfl, haA₀⟩
      exact disjoint_left.1 hAB hbclA hbB₀
    have hsep02 : Disjoint A₀ (closure B₀) := by
      rw [disjoint_left]
      intro a haA₀ hacl
      have haclB : (Sum.inl a : StalkDuplicate X S Y p₀) ∈ closure B := by
        refine (@mem_closure_iff (StalkDuplicate X S Y p₀) _ (Sum.inl a) B).2 fun W hWo haW ↦ ?_
        obtain ⟨U, hUo, haU, hUsub⟩ := hWo.2 a haW
        obtain ⟨b, hbU, hbB₀⟩ := mem_closure_iff.1 hacl U hUo haU
        by_cases hba : b = a
        · exact (disjoint_left.1 hdisjAB haA₀ (hba ▸ hbB₀)).elim
        · exact ⟨Sum.inl b, hUsub b hbU hba rfl, hbB₀⟩
      exact disjoint_left.1 hBA haA₀ haclB
    obtain ⟨U_A, U_B, hUAo, hUBo, hA₀UA, hB₀UB, hUAUB⟩ :=
      separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hsep01 hsep02)
    have hGa_ex : ∀ a : A₀, ∃ G : Set X,
        IsOpen G ∧ a.val ∈ G ∧ G ⊆ U_A ∧ ∀ z ∈ G, z ≠ a.val → z ∉ B₁ := fun a ↦ by
      have haNot : Sum.inl a.val ∈ (closure B)ᶜ := fun hcl ↦ disjoint_left.1 hBA a.property hcl
      have hBc : IsOpen ((closure B)ᶜ : Set (StalkDuplicate X S Y p₀)) :=
        isClosed_closure.isOpen_compl
      obtain ⟨G₀, hG₀o, haG₀, hG₀sub⟩ := hBc.2 a.val haNot
      refine ⟨G₀ ∩ U_A, hG₀o.inter hUAo, ⟨haG₀, hA₀UA a.property⟩, inter_subset_right,
        fun z ⟨hzG₀, _⟩ hza ⟨q, ⟨hqB, _⟩, hqz⟩ ↦ hG₀sub z hzG₀ hza hqz (subset_closure hqB)⟩
    choose Ga hGao haGa hGaUA hGaB₁ using hGa_ex
    let G_A : Set X := ⋃ a : A₀, Ga a
    have hA₀GA : A₀ ⊆ G_A := fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, haGa ⟨a, ha⟩⟩
    have hHb_ex : ∀ b : B₀, ∃ H : Set X,
        IsOpen H ∧ b.val ∈ H ∧ H ⊆ U_B ∧ ∀ z ∈ H, z ≠ b.val → z ∉ A₁ := fun b ↦ by
      have hbNot : Sum.inl b.val ∈ (closure A)ᶜ := fun hcl ↦ disjoint_left.1 hAB hcl b.property
      have hAc : IsOpen ((closure A)ᶜ : Set (StalkDuplicate X S Y p₀)) :=
        isClosed_closure.isOpen_compl
      obtain ⟨H₀, hH₀o, hbH₀, hH₀sub⟩ := hAc.2 b.val hbNot
      refine ⟨H₀ ∩ U_B, hH₀o.inter hUBo, ⟨hbH₀, hB₀UB b.property⟩, inter_subset_right,
        fun z ⟨hzH₀, _⟩ hzb ⟨q, ⟨hqA, _⟩, hqz⟩ ↦ hH₀sub z hzH₀ hzb hqz (subset_closure hqA)⟩
    choose Hb hHbo hbHb hHbUB hHbA₁ using hHb_ex
    let G_B : Set X := ⋃ b : B₀, Hb b
    have hB₀GB : B₀ ⊆ G_B := fun b hb ↦ mem_iUnion.2 ⟨⟨b, hb⟩, hbHb ⟨b, hb⟩⟩
    have hGAGB : Disjoint G_A G_B := hUAUB.mono (iUnion_subset hGaUA) (iUnion_subset hHbUB)
    choose VA VB hVAo hVBo hVdisj hAsubV hBsubV hp₀VA hp₀VB hVBemp hVAemp using
      exists_stalk_sep hAB hBA
    let W_A : Set (StalkDuplicate X S Y p₀) :=
      (Sum.inl '' G_A) ∪ {z | ∃ (s : S) (y : {y : Y // y ≠ p₀}),
        z = Sum.inr (s, y) ∧ ((s.val ∈ G_A ∧ s.val ∉ B₁) ∨ y.val ∈ VA s)}
    let W_B : Set (StalkDuplicate X S Y p₀) :=
      (Sum.inl '' G_B) ∪ {z | ∃ (s : S) (y : {y : Y // y ≠ p₀}),
        z = Sum.inr (s, y) ∧ ((s.val ∈ G_B ∧ s.val ∉ A₁) ∨ y.val ∈ VB s)}
    refine ⟨W_A, W_B, isOpen_sepNhd hGao haGa hGaB₁ hVAo hp₀VA,
      isOpen_sepNhd hHbo hbHb hHbA₁ hVBo hp₀VB, ?_, ?_, ?_⟩
    · intro z hzA
      cases z with
      | inl x => exact Or.inl ⟨x, hA₀GA hzA, rfl⟩
      | inr p =>
        refine Or.inr ⟨p.1, p.2, rfl, Or.inr (hAsubV p.1 ?_)⟩
        change stalkEmb p.1 p.2.val ∈ A
        rwa [stalkEmb_of_ne p.1 p.2.property]
    · intro z hzB
      cases z with
      | inl x => exact Or.inl ⟨x, hB₀GB hzB, rfl⟩
      | inr p =>
        refine Or.inr ⟨p.1, p.2, rfl, Or.inr (hBsubV p.1 ?_)⟩
        change stalkEmb p.1 p.2.val ∈ B
        rwa [stalkEmb_of_ne p.1 p.2.property]
    · rw [disjoint_left]
      intro z hzWA hzWB
      cases z with
      | inl x =>
        rcases hzWA with ⟨x₁, hx₁, h1⟩ | ⟨_, _, h1, _⟩
        · rcases hzWB with ⟨x₂, hx₂, h2⟩ | ⟨_, _, h2, _⟩
          · exact disjoint_left.1 hGAGB (Sum.inl.inj h1 ▸ hx₁) (Sum.inl.inj h2 ▸ hx₂)
          · exact Sum.inl_ne_inr h2
        · exact Sum.inl_ne_inr h1
      | inr p =>
        rcases hzWA with ⟨_, _, h1⟩ | ⟨s₁, y₁, h1, hAcond⟩
        · exact Sum.inl_ne_inr h1
        · rcases hzWB with ⟨_, _, h2⟩ | ⟨s₂, y₂, h2, hBcond⟩
          · exact Sum.inl_ne_inr h2
          · have hp1 := Sum.inr.inj h1
            have hp2 := Sum.inr.inj h2
            have hs1 : s₁ = p.1 := (Prod.mk.inj hp1).1.symm
            have hy1 : y₁ = p.2 := (Prod.mk.inj hp1).2.symm
            have hs2 : s₂ = p.1 := (Prod.mk.inj hp2).1.symm
            have hy2 : y₂ = p.2 := (Prod.mk.inj hp2).2.symm
            subst hs1; subst hy1; subst hs2; subst hy2
            rcases hAcond with ⟨hsGA, hsB₁⟩ | hpVA
            · rcases hBcond with ⟨hsGB, _⟩ | hpVB
              · exact disjoint_left.1 hGAGB hsGA hsGB
              · have hsB₀ : p.1.val ∉ B₀ := fun hB₀ ↦ disjoint_left.1 hGAGB hsGA (hB₀GB hB₀)
                rw [hVBemp p.1 ⟨hsB₀, hsB₁⟩] at hpVB
                exact hpVB
            · rcases hBcond with ⟨hsGB, hsA₁⟩ | hpVB
              · have hsA₀ : p.1.val ∉ A₀ := fun hA₀ ↦ disjoint_left.1 hGAGB (hA₀GA hA₀) hsGB
                rw [hVAemp p.1 ⟨hsA₀, hsA₁⟩] at hpVA
                exact hpVA
              · exact disjoint_left.1 (hVdisj p.1) hpVA hpVB

end Topology

end StalkDuplicate

/-! ### Part 1 Instantiations under `◇` (Bucket 04b #2, #4, and ZD helper) -/

section StalkDupSpaces

open OrdinalCombinatorics

/-- Existence of a second distinct point of `ConnectedFedorchuk.Space h`. -/
private theorem exists_ne_fedBasePt_local (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

/-- Fixed basepoint of `FedorchukKernel.Space h`. -/
private def fedKernelBasePt (h : Diamond) : FedorchukKernel.Space h :=
  Classical.arbitrary (FedorchukKernel.Space h)

/-- Existence of a second distinct point of `FedorchukKernel.Space h`. -/
private theorem exists_ne_fedKernelBasePt (h : Diamond) :
    ∃ y₁ : FedorchukKernel.Space h, y₁ ≠ fedKernelBasePt h := by
  have := FedorchukKernel.instNontrivial h
  exact exists_ne (fedKernelBasePt h)

/-! #### Space 1.1: `FedorchukStalkDupFull` (Bucket 04b #2) -/

namespace FedorchukStalkDupFull

/-- Full stalk duplicate of `ConnectedFedorchuk.Space h` along `Set.univ` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  StalkDuplicate (ConnectedFedorchuk.Space h) Set.univ (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `FedorchukStalkDupFull.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (StalkDuplicate _ _ _ _))

/-- `TopologicalSpace` instance on `FedorchukStalkDupFull.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  exact StalkDuplicate.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  have := ConnectedFedorchuk.instNonempty h
  exact StalkDuplicate.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  have := ConnectedFedorchuk.instNontrivial h
  exact StalkDuplicate.nontrivial

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  exact StalkDuplicate.preconnectedSpace

/-- `Space h` is preconnected (instance). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) := preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) := ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompletelyNormalSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.completelyNormalSpace

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.countablyTightSpace

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 :=
  StalkDuplicate.not_cardinalityAtMostContinuum
    (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h))

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  refine StalkDuplicate.not_weightAtMostContinuum ?_ hy₁
  rw [Cardinal.mk_univ]
  exact ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  have := ConnectedFedorchuk.instT2Space h
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  refine StalkDuplicate.not_ccc (fun hcnt ↦ ?_) hy₁
  exact ConnectedFedorchuk.not_countable (h := h) (countable_univ_iff.1 hcnt)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end FedorchukStalkDupFull

/-! #### Space 1.2: `FedorchukStalkDupPart` (Bucket 04b #4: `w≤c, ¬ccc, t≤ω, T₅*, C, ¬Conv, ¬βℕ`) -/

namespace FedorchukStalkDupPart

/-- Chosen continuum-sized uncountable subset of `ConnectedFedorchuk.Space h`. -/
private def chosenS (h : Diamond) : Set (ConnectedFedorchuk.Space h) :=
  Classical.choose
    (EfimovDiversity.exists_continuum_subset
      (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)))

private theorem chosenS_spec (h : Diamond) :
    (chosenS h).Nonempty ∧ ¬(chosenS h).Countable ∧ #(chosenS h) ≤ 𝔠 :=
  Classical.choose_spec
    (EfimovDiversity.exists_continuum_subset
      (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)))

/-- Partial stalk duplicate of `ConnectedFedorchuk.Space h` over a continuum-sized subset
(`Type 0`). -/
def Space (h : Diamond) : Type :=
  StalkDuplicate (ConnectedFedorchuk.Space h) (chosenS h) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `FedorchukStalkDupPart.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (StalkDuplicate _ _ _ _))

/-- `TopologicalSpace` instance on `FedorchukStalkDupPart.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  exact StalkDuplicate.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  have := ConnectedFedorchuk.instNonempty h
  exact StalkDuplicate.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  have := ConnectedFedorchuk.instNontrivial h
  exact StalkDuplicate.nontrivial

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  exact StalkDuplicate.preconnectedSpace

/-- `Space h` is preconnected (instance). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) := preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) := ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompletelyNormalSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.completelyNormalSpace

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.countablyTightSpace

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  exact StalkDuplicate.weightAtMostContinuum (chosenS_spec h).2.2

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 :=
  StalkDuplicate.not_cardinalityAtMostContinuum
    (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h))

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  have := ConnectedFedorchuk.instT2Space h
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact StalkDuplicate.not_ccc (chosenS_spec h).2.1 hy₁

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact StalkDuplicate.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end FedorchukStalkDupPart

/-! #### Space 1.3: `FedorchukZdStalkDupPart` (ZD helper for Part 2 with `NoGDeltaPoints`) -/

namespace FedorchukZdStalkDupPart

/-- Chosen continuum-sized uncountable subset of `FedorchukKernel.Space h`. -/
private def chosenS (h : Diamond) : Set (FedorchukKernel.Space h) :=
  Classical.choose
    (EfimovDiversity.exists_continuum_subset (FedorchukKernel.not_cardinalityAtMostContinuum h))

private theorem chosenS_spec (h : Diamond) :
    (chosenS h).Nonempty ∧ ¬(chosenS h).Countable ∧ #(chosenS h) ≤ 𝔠 :=
  Classical.choose_spec
    (EfimovDiversity.exists_continuum_subset (FedorchukKernel.not_cardinalityAtMostContinuum h))

/-- Partial stalk duplicate of `FedorchukKernel.Space h` over a continuum-sized subset (`Type 0`).
-/
def Space (h : Diamond) : Type :=
  StalkDuplicate (FedorchukKernel.Space h) (chosenS h) (FedorchukKernel.Space h)
    (fedKernelBasePt h)

/-- Topology on `FedorchukZdStalkDupPart.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (StalkDuplicate _ _ _ _))

/-- `TopologicalSpace` instance on `FedorchukZdStalkDupPart.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  exact StalkDuplicate.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  exact StalkDuplicate.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  exact StalkDuplicate.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  exact StalkDuplicate.nontrivial

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) := by
  exact StalkDuplicate.zeroDimensionalSpace

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) := by
  exact StalkDuplicate.completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  exact StalkDuplicate.countablyTightSpace

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  exact StalkDuplicate.weightAtMostContinuum (chosenS_spec h).2.2

/-- `Space h` has weight at most `𝔠` (instance). -/
instance instWeightAtMostContinuum (h : Diamond) : WeightAtMostContinuum (Space h) :=
  weightAtMostContinuum

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 :=
  StalkDuplicate.not_cardinalityAtMostContinuum (FedorchukKernel.not_cardinalityAtMostContinuum h)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedKernelBasePt h
  exact StalkDuplicate.not_ccc (chosenS_spec h).2.1 hy₁

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  exact StalkDuplicate.not_hasNontrivialConvergentSequence
    (FedorchukKernel.not_hasNontrivialConvergentSequence h)
    (FedorchukKernel.not_hasNontrivialConvergentSequence h)

/-- `Space h` has no `G_δ`-points. -/
theorem noGDeltaPoints {h : Diamond} : NoGDeltaPoints (Space h) := by
  refine noGDeltaPoints_of_compact_t2_perfect_not_conv ?_ not_hasNontrivialConvergentSequence
  exact StalkDuplicate.noIsolatedPoints (FedorchukKernel.noIsolatedPoints h)
    (FedorchukKernel.noIsolatedPoints h)

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end FedorchukZdStalkDupPart

end StalkDupSpaces

/-! ## Part 2: Nowhere-Constant Parovičenko Compactification `ParovicenkoEfimov` under `CH` -/

section ParovicenkoConstruction

open OrdinalCombinatorics

/-- Local alias for the first uncountable ordinal from `OrdinalCombinatorics`. -/
private abbrev StageOrd : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `StageOrd` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successor order on `StageOrd` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

private theorem cardinal_stageOrd : #StageOrd = ℵ₁ := by
  simpa only [StageOrd, OrdinalCombinatorics.OmegaOne, Nat.cast_zero, zero_add] using
    RudinDowker.cardinal_index 0

private theorem countable_Iio_stageOrd (α : StageOrd) : (Iio α).Countable :=
  Set.to_countable (Iio α)

/-- Two subsets of `ℕ` are equal modulo finite sets. -/
private def AlmostEq (S T : Set ℕ) : Prop := S ⊆* T ∧ T ⊆* S

private theorem almostEq_refl (S : Set ℕ) : AlmostEq S S := ⟨AlmostSubset.rfl, AlmostSubset.rfl⟩

private theorem almostEq_symm {S T : Set ℕ} (h : AlmostEq S T) : AlmostEq T S := ⟨h.2, h.1⟩

private theorem almostEq_trans {S T U : Set ℕ} (h1 : AlmostEq S T) (h2 : AlmostEq T U) :
    AlmostEq S U := ⟨h1.1.trans h2.1, h2.2.trans h1.2⟩

private theorem almostEq_compl {S T : Set ℕ} (h : AlmostEq S T) : AlmostEq Sᶜ Tᶜ := by
  constructor
  · exact h.2.subset fun n ⟨hnS, hnT⟩ ↦ ⟨not_not.1 hnT, hnS⟩
  · exact h.1.subset fun n ⟨hnT, hnS⟩ ↦ ⟨not_not.1 hnS, hnT⟩

private theorem almostEq_inter {S₁ T₁ S₂ T₂ : Set ℕ} (h1 : AlmostEq S₁ T₁) (h2 : AlmostEq S₂ T₂) :
    AlmostEq (S₁ ∩ S₂) (T₁ ∩ T₂) := by
  constructor
  · exact (h1.1.union h2.1).subset fun n ⟨⟨hn1, hn2⟩, hnot⟩ ↦ by
      by_cases ht1 : n ∈ T₁
      · exact Or.inr ⟨hn2, fun ht2 ↦ hnot ⟨ht1, ht2⟩⟩
      · exact Or.inl ⟨hn1, ht1⟩
  · exact (h1.2.union h2.2).subset fun n ⟨⟨hn1, hn2⟩, hnot⟩ ↦ by
      by_cases hs1 : n ∈ S₁
      · exact Or.inr ⟨hn2, fun hs2 ↦ hnot ⟨hs1, hs2⟩⟩
      · exact Or.inl ⟨hn1, hs1⟩

private theorem almostEq_union {S₁ T₁ S₂ T₂ : Set ℕ} (h1 : AlmostEq S₁ T₁) (h2 : AlmostEq S₂ T₂) :
    AlmostEq (S₁ ∪ S₂) (T₁ ∪ T₂) := by
  constructor
  · exact (h1.1.union h2.1).subset fun n ⟨hn, hnot⟩ ↦ by
      rcases hn with h | h
      · exact Or.inl ⟨h, fun ht ↦ hnot (Or.inl ht)⟩
      · exact Or.inr ⟨h, fun ht ↦ hnot (Or.inr ht)⟩
  · exact (h1.2.union h2.2).subset fun n ⟨hn, hnot⟩ ↦ by
      rcases hn with h | h
      · exact Or.inl ⟨h, fun hs ↦ hnot (Or.inl hs)⟩
      · exact Or.inr ⟨h, fun hs ↦ hnot (Or.inr hs)⟩

private theorem almostEq_sdiff {S₁ T₁ S₂ T₂ : Set ℕ} (h1 : AlmostEq S₁ T₁) (h2 : AlmostEq S₂ T₂) :
    AlmostEq (S₁ \ S₂) (T₁ \ T₂) :=
  almostEq_inter h1 (almostEq_compl h2)

/-- Interleaving Du Bois-Reymond separation with prescribed infinite witness intersections on both
sides. -/
private theorem exists_almost_separator_with_witnesses (U V E G : ℕ → Set ℕ)
    (hUV : ∀ n m, (U n ∩ V m).Finite)
    (hEV : ∀ n k, (E n \ ⋃ m ≤ k, V m).Infinite)
    (hGU : ∀ n k, (G n \ ⋃ m ≤ k, U m).Infinite) :
    ∃ S : Set ℕ,
      (∀ n, U n ⊆* S) ∧ (∀ m, (V m ∩ S).Finite) ∧
      (∀ i, (E i ∩ S).Infinite) ∧ (∀ i, (G i \ S).Infinite) := by
  classical
  let S₀ : Set ℕ := ⋃ n, U n \ ⋃ m ≤ n, V m
  have hexP : ∀ (k : ℕ) (avoid : Finset ℕ),
      ∃ p ∈ E (Nat.unpair k).1, p ∉ (⋃ m ≤ k, V m) ∧ p ∉ avoid := fun k avoid ↦ by
    obtain ⟨p, ⟨hpE, hpV⟩, hpAv⟩ := ((hEV (Nat.unpair k).1 k).sdiff avoid.finite_toSet).nonempty
    exact ⟨p, hpE, hpV, hpAv⟩
  have hexQ : ∀ (k : ℕ) (avoid : Finset ℕ),
      ∃ q ∈ G (Nat.unpair k).1, q ∉ (⋃ m ≤ k, U m) ∧ q ∉ avoid := fun k avoid ↦ by
    obtain ⟨q, ⟨hqG, hqU⟩, hqAv⟩ := ((hGU (Nat.unpair k).1 k).sdiff avoid.finite_toSet).nonempty
    exact ⟨q, hqG, hqU, hqAv⟩
  -- Recursively choose `(p k, q k, used k)` with all chosen elements pairwise distinct.
  let step : ℕ → (ℕ × ℕ × Finset ℕ) :=
    Nat.rec
      (let p0 := Classical.choose (hexP 0 ∅)
       let q0 := Classical.choose (hexQ 0 {p0})
       (p0, q0, {p0, q0}))
      (fun k prev ↦
        let pk := Classical.choose (hexP (k + 1) prev.2.2)
        let qk := Classical.choose (hexQ (k + 1) (insert pk prev.2.2))
        (pk, qk, insert qk (insert pk prev.2.2)))
  let p : ℕ → ℕ := fun k ↦ (step k).1
  let q : ℕ → ℕ := fun k ↦ (step k).2.1
  let used : ℕ → Finset ℕ := fun k ↦ (step k).2.2
  have hused_mem : ∀ k j, j ≤ k → p j ∈ used k ∧ q j ∈ used k := fun k ↦ by
    induction k with
    | zero =>
      intro j hj
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hj
      subst hj0
      exact ⟨by simp [p, used, step], by simp [q, used, step]⟩
    | succ k ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact ⟨by simp [p, used, step], by simp [q, used, step]⟩
      · have ⟨hp, hq⟩ := ih j (Nat.lt_succ_iff.1 hlt)
        exact ⟨Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hp),
          Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hq)⟩
  have hp_spec : ∀ k, p k ∈ E (Nat.unpair k).1 ∧ p k ∉ (⋃ m ≤ k, V m) := fun k ↦ by
    cases k with
    | zero => exact ⟨(Classical.choose_spec (hexP 0 ∅)).1, (Classical.choose_spec (hexP 0 ∅)).2.1⟩
    | succ k =>
      exact ⟨(Classical.choose_spec (hexP (k + 1) (used k))).1,
        (Classical.choose_spec (hexP (k + 1) (used k))).2.1⟩
  have hq_spec : ∀ k, q k ∈ G (Nat.unpair k).1 ∧ q k ∉ (⋃ m ≤ k, U m) := fun k ↦ by
    cases k with
    | zero =>
      exact ⟨(Classical.choose_spec (hexQ 0 {p 0})).1,
        (Classical.choose_spec (hexQ 0 {p 0})).2.1⟩
    | succ k =>
      exact ⟨(Classical.choose_spec (hexQ (k + 1) (insert (p (k + 1)) (used k)))).1,
        (Classical.choose_spec (hexQ (k + 1) (insert (p (k + 1)) (used k)))).2.1⟩
  have hp_avoid : ∀ k j, j ≤ k → p (k + 1) ≠ p j ∧ p (k + 1) ≠ q j := fun k j hj ↦ by
    have hnot := (Classical.choose_spec (hexP (k + 1) (used k))).2.2
    constructor
    · intro h
      have hm : p (k + 1) ∈ used k := h ▸ (hused_mem k j hj).1
      exact hnot hm
    · intro h
      have hm : p (k + 1) ∈ used k := h ▸ (hused_mem k j hj).2
      exact hnot hm
  have hq_avoid : ∀ k j, j ≤ k → q k ≠ p j := fun k j hj ↦ by
    cases k with
    | zero =>
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hj
      subst hj0
      have hnot := (Classical.choose_spec (hexQ 0 {p 0})).2.2
      intro h
      have hm : q 0 ∈ ({p 0} : Finset ℕ) := Finset.mem_singleton.2 h
      exact hnot hm
    | succ k =>
      have hnot := (Classical.choose_spec (hexQ (k + 1) (insert (p (k + 1)) (used k)))).2.2
      rcases eq_or_lt_of_le hj with rfl | hlt
      · intro h
        have hm : q (k + 1) ∈ insert (p (k + 1)) (used k) := h ▸ Finset.mem_insert_self _ _
        exact hnot hm
      · intro h
        have hm : q (k + 1) ∈ insert (p (k + 1)) (used k) :=
          Finset.mem_insert_of_mem (h ▸ (hused_mem k j (Nat.lt_succ_iff.1 hlt)).1)
        exact hnot hm
  have hq_ne_prev : ∀ k j, j ≤ k → q (k + 1) ≠ q j := fun k j hj h ↦ by
    have hnot := (Classical.choose_spec (hexQ (k + 1) (insert (p (k + 1)) (used k)))).2.2
    have hm : q (k + 1) ∈ insert (p (k + 1)) (used k) :=
      Finset.mem_insert_of_mem (h ▸ (hused_mem k j hj).2)
    exact hnot hm
  have hpq_disj : ∀ k j, p k ≠ q j := fun k j ↦ by
    rcases le_or_gt k j with hle | hgt
    · exact (hq_avoid j k hle).symm
    · obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
      exact (hp_avoid k' j (Nat.lt_succ_iff.1 hgt)).2
  have hp_inj : Injective p := fun i j hij ↦ by
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      exact ((hp_avoid k i (Nat.lt_succ_iff.1 hlt)).1 hij.symm).elim
    · rfl
    · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      exact ((hp_avoid k j (Nat.lt_succ_iff.1 hgt)).1 hij).elim
  have hq_inj : Injective q := fun i j hij ↦ by
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      exact (hq_ne_prev k i (Nat.lt_succ_iff.1 hlt) hij.symm).elim
    · rfl
    · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      exact (hq_ne_prev k j (Nat.lt_succ_iff.1 hgt) hij).elim
  let S : Set ℕ := (S₀ ∪ range p) \ range q
  refine ⟨S, ?_, ?_, ?_, ?_⟩
  · intro n
    have h1 : (U n \ S₀).Finite := by
      refine ((finite_Iic n).biUnion fun m _ ↦ hUV n m).subset fun x ⟨hxU, hxS₀⟩ ↦ ?_
      have hxV : x ∈ ⋃ m ≤ n, V m := by
        by_contra hnot
        exact hxS₀ (mem_iUnion.2 ⟨n, hxU, hnot⟩)
      obtain ⟨m, hm, hxVm⟩ := mem_iUnion₂.1 hxV
      exact mem_biUnion hm ⟨hxU, hxVm⟩
    have h2 : (U n ∩ range q).Finite := by
      refine ((finite_Iio n).image q).subset ?_
      rintro x ⟨hxU, ⟨k, rfl⟩⟩
      refine ⟨k, not_le.1 fun hnk ↦ (hq_spec k).2 (mem_iUnion₂.2 ⟨n, hnk, hxU⟩), rfl⟩
    exact (h1.union h2).subset fun x ⟨hxU, hxS⟩ ↦ by
      by_cases hxq : x ∈ range q
      · exact Or.inr ⟨hxU, hxq⟩
      · exact Or.inl ⟨hxU, fun hxS₀ ↦ hxS ⟨Or.inl hxS₀, hxq⟩⟩
  · intro m
    have h1 : (V m ∩ S₀).Finite := by
      refine ((finite_Iio m).biUnion fun n _ ↦ hUV n m).subset fun x ⟨hxV, hxS₀⟩ ↦ ?_
      obtain ⟨n, hxUn, hxnot⟩ := mem_iUnion.1 hxS₀
      have hnm : n < m := not_le.1 fun hmn ↦ hxnot (mem_iUnion₂.2 ⟨m, hmn, hxV⟩)
      exact mem_biUnion hnm ⟨hxUn, hxV⟩
    have h2 : (V m ∩ range p).Finite := by
      refine ((finite_Iio m).image p).subset ?_
      rintro x ⟨hxV, ⟨k, rfl⟩⟩
      refine ⟨k, not_le.1 fun hmk ↦ (hp_spec k).2 (mem_iUnion₂.2 ⟨m, hmk, hxV⟩), rfl⟩
    refine (h1.union h2).subset ?_
    rintro x ⟨hxV, hx1 | hx2, _⟩
    · exact Or.inl ⟨hxV, hx1⟩
    · exact Or.inr ⟨hxV, hx2⟩
  · intro i
    let f : ℕ → ℕ := fun j ↦ p (Nat.pair i j)
    have hfinj : Injective f := fun j₁ j₂ h ↦ (Nat.pair_eq_pair.1 (hp_inj h)).2
    refine (infinite_range_of_injective hfinj).mono ?_
    rintro _ ⟨j, rfl⟩
    refine ⟨?_, Or.inr (mem_range_self _), ?_⟩
    · have := (hp_spec (Nat.pair i j)).1
      rwa [Nat.unpair_pair] at this
    · rintro ⟨k, hk⟩
      exact hpq_disj (Nat.pair i j) k hk.symm
  · intro i
    let f : ℕ → ℕ := fun j ↦ q (Nat.pair i j)
    have hfinj : Injective f := fun j₁ j₂ h ↦ (Nat.pair_eq_pair.1 (hq_inj h)).2
    refine (infinite_range_of_injective hfinj).mono ?_
    rintro _ ⟨j, rfl⟩
    refine ⟨?_, fun hS ↦ hS.2 (mem_range_self _)⟩
    have := (hq_spec (Nat.pair i j)).1
    rwa [Nat.unpair_pair] at this

/-- A faithful Boolean representation (modulo finite sets) of a countable Boolean subalgebra of
`Clopens Y` into `Set ℕ`. -/
private structure GoodRep (Y : Type) [TopologicalSpace Y] where
  subalg : Set (Clopens Y)
  countable : subalg.Countable
  bot_mem : ⊥ ∈ subalg
  top_mem : ⊤ ∈ subalg
  compl_mem : ∀ {a}, a ∈ subalg → aᶜ ∈ subalg
  inf_mem : ∀ {a b}, a ∈ subalg → b ∈ subalg → a ⊓ b ∈ subalg
  rep : Clopens Y → Set ℕ
  rep_bot : (rep ⊥).Finite
  rep_top : (rep ⊤)ᶜ.Finite
  rep_compl : ∀ {a}, a ∈ subalg → AlmostEq (rep aᶜ) (rep a)ᶜ
  rep_inf : ∀ {a b}, a ∈ subalg → b ∈ subalg → AlmostEq (rep (a ⊓ b)) (rep a ∩ rep b)
  faithful : ∀ {a}, a ∈ subalg → a ≠ ⊥ → (rep a).Infinite

namespace GoodRep

variable {Y : Type} [TopologicalSpace Y]

private theorem sup_mem (G : GoodRep Y) {a b : Clopens Y} (ha : a ∈ G.subalg) (hb : b ∈ G.subalg) :
    a ⊔ b ∈ G.subalg := by
  have hEq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by rw [compl_inf, compl_compl, compl_compl]
  rw [hEq]
  exact G.compl_mem (G.inf_mem (G.compl_mem ha) (G.compl_mem hb))

private theorem rep_sup (G : GoodRep Y) {a b : Clopens Y} (ha : a ∈ G.subalg) (hb : b ∈ G.subalg) :
    AlmostEq (G.rep (a ⊔ b)) (G.rep a ∪ G.rep b) := by
  have hEq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by rw [compl_inf, compl_compl, compl_compl]
  rw [hEq]
  have h1 := G.rep_compl (G.inf_mem (G.compl_mem ha) (G.compl_mem hb))
  have h2 := almostEq_compl (G.rep_inf (G.compl_mem ha) (G.compl_mem hb))
  have h3 := almostEq_compl (almostEq_inter (G.rep_compl ha) (G.rep_compl hb))
  have h4 : ((G.rep a)ᶜ ∩ (G.rep b)ᶜ)ᶜ = G.rep a ∪ G.rep b := by
    rw [compl_inter, compl_compl, compl_compl]
  exact almostEq_trans h1 (almostEq_trans h2 (h4 ▸ h3))

private theorem rep_mono (G : GoodRep Y) {a b : Clopens Y} (ha : a ∈ G.subalg) (hb : b ∈ G.subalg)
    (hle : a ≤ b) : G.rep a ⊆* G.rep b := by
  have hinf : a ⊓ b = a := inf_eq_left.2 hle
  have h := G.rep_inf ha hb
  rw [hinf] at h
  exact h.1.trans_subset inter_subset_right

private theorem rep_sdiff (G : GoodRep Y) {a b : Clopens Y} (ha : a ∈ G.subalg)
    (hb : b ∈ G.subalg) : AlmostEq (G.rep (a ⊓ bᶜ)) (G.rep a \ G.rep b) :=
  almostEq_trans (G.rep_inf ha (G.compl_mem hb))
    (almostEq_inter (almostEq_refl _) (G.rep_compl hb))

private theorem rep_finset_sup (G : GoodRep Y) (t : Finset (Clopens Y))
    (ht : ∀ a ∈ t, a ∈ G.subalg) :
    t.sup id ∈ G.subalg ∧ AlmostEq (G.rep (t.sup id)) (⋃ a ∈ t, G.rep a) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    refine ⟨G.bot_mem, ?_, ?_⟩
    · simpa only [Finset.sup_empty, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
        almostSubset_iff, sdiff_empty] using G.rep_bot
    · simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Finset.sup_empty,
        almostSubset_iff, empty_sdiff, finite_empty]
  | insert a s ha ih =>
    have has : a ∈ G.subalg := ht a (Finset.mem_insert_self a s)
    have hss : ∀ b ∈ s, b ∈ G.subalg := fun b hb ↦ ht b (Finset.mem_insert_of_mem hb)
    obtain ⟨hs_mem, hs_eq⟩ := ih hss
    rw [Finset.sup_insert]
    refine ⟨G.sup_mem has hs_mem, ?_⟩
    have hU : (⋃ b ∈ insert a s, G.rep b) = G.rep a ∪ ⋃ b ∈ s, G.rep b := by
      ext n; simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union, mem_iUnion,
          exists_prop]
    rw [hU]
    exact almostEq_trans (G.rep_sup has hs_mem) (almostEq_union (almostEq_refl _) hs_eq)

/-- Extension order on partial representations: `G₂` extends `G₁` if `G₁.subalg ⊆ G₂.subalg` and
`G₂.rep` agrees identically with `G₁.rep` on `G₁.subalg`. -/
private def Extends (G₁ G₂ : GoodRep Y) : Prop :=
  G₁.subalg ⊆ G₂.subalg ∧ ∀ a ∈ G₁.subalg, G₂.rep a = G₁.rep a

private theorem extends_refl (G : GoodRep Y) : G.Extends G := ⟨Subset.rfl, fun _ _ ↦ rfl⟩

private theorem extends_trans {G₁ G₂ G₃ : GoodRep Y} (h1 : G₁.Extends G₂) (h2 : G₂.Extends G₃) :
    G₁.Extends G₃ :=
  ⟨h1.1.trans h2.1, fun a ha ↦ (h2.2 a (h1.1 ha)).trans (h1.2 a ha)⟩

/-- Trivial base representation on `{⊥, ⊤}` when `Y` is nonempty. -/
private def base [Nonempty Y] : GoodRep Y where
  subalg := {⊥, ⊤}
  countable := (countable_singleton ⊤).insert ⊥
  bot_mem := Or.inl rfl
  top_mem := Or.inr rfl
  compl_mem := by
    rintro a (rfl | rfl)
    · exact Or.inr compl_bot
    · exact Or.inl compl_top
  inf_mem := by
    rintro a b (rfl | rfl) (rfl | rfl)
    · exact Or.inl (by simp only [Std.le_refl, inf_of_le_left])
    · exact Or.inl (by simp only [le_top, inf_of_le_left])
    · exact Or.inl (by simp only [le_top, inf_of_le_right])
    · exact Or.inr (by simp only [Std.le_refl, inf_of_le_left, mem_singleton_iff])
  rep a := by
    classical
    exact if a = ⊤ then Set.univ else ∅
  rep_bot := by
    classical
    have hne : (⊥ : Clopens Y) ≠ ⊤ := fun h ↦ by
      have hx : Classical.arbitrary Y ∈ (⊤ : Clopens Y) := trivial
      rw [← h] at hx
      exact hx
    simp only [hne, ↓reduceIte, finite_empty]
  rep_top := by classical simp only [↓reduceIte, compl_univ, finite_empty]
  rep_compl := by
    classical
    have hne : (⊥ : Clopens Y) ≠ ⊤ := fun h ↦ by
      have hx : Classical.arbitrary Y ∈ (⊤ : Clopens Y) := trivial
      rw [← h] at hx
      exact hx
    rintro a (rfl | rfl)
    · simp only [compl_bot, ↓reduceIte, hne, compl_empty, almostEq_refl]
    · simp only [compl_top, hne, ↓reduceIte, compl_univ, almostEq_refl]
  rep_inf := by
    classical
    have hne : (⊥ : Clopens Y) ≠ ⊤ := fun h ↦ by
      have hx : Classical.arbitrary Y ∈ (⊤ : Clopens Y) := trivial
      rw [← h] at hx
      exact hx
    rintro a b (rfl | rfl) (rfl | rfl) <;> simp [hne, almostEq_refl]
  faithful := by
    classical
    rintro a (rfl | rfl) hne
    · exact (hne rfl).elim
    · simp only [↓reduceIte, infinite_univ]

/-- Directed union of a chain of partial representations indexed by `Iio α` (`α : StageOrd`). -/
private def unionBelow [Nonempty Y] {α : StageOrd} (F : ∀ β, β < α → GoodRep Y)
    (hmono : ∀ (γ β : StageOrd) (hγ : γ < α) (hβ : β < α), γ ≤ β → (F γ hγ).Extends (F β hβ)) :
    GoodRep Y := by
  classical
  let 𝒜 : Set (Clopens Y) := {⊥, ⊤} ∪ ⋃ β : Iio α, (F β.val β.property).subalg
  have h𝒜cnt : 𝒜.Countable := by
    have : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
    exact ((countable_singleton ⊤).insert ⊥).union
      (countable_iUnion fun β ↦ (F β.val β.property).countable)
  have hbot : (⊥ : Clopens Y) ∈ 𝒜 := Or.inl (Or.inl rfl)
  have htop : (⊤ : Clopens Y) ∈ 𝒜 := Or.inl (Or.inr rfl)
  have hneBT : (⊥ : Clopens Y) ≠ ⊤ := fun h ↦ by
    have hx : Classical.arbitrary Y ∈ (⊤ : Clopens Y) := trivial
    rw [← h] at hx
    exact hx
  let repU : Clopens Y → Set ℕ := fun a ↦
    if h : ∃ β : Iio α, a ∈ (F β.val β.property).subalg then
      (F h.choose.val h.choose.property).rep a
    else if a = ⊤ then Set.univ else ∅
  have hrep_eq : ∀ (β : Iio α) {a : Clopens Y}, a ∈ (F β.val β.property).subalg →
      repU a = (F β.val β.property).rep a := fun β a ha ↦ by
    have hex : ∃ γ : Iio α, a ∈ (F γ.val γ.property).subalg := ⟨β, ha⟩
    dsimp only [repU]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    let γ := hex.choose
    have hγa : a ∈ (F γ.val γ.property).subalg := hex.choose_spec
    rcases le_total γ.val β.val with hle | hle
    · exact ((hmono γ.val β.val γ.property β.property hle).2 a hγa).symm
    · exact (hmono β.val γ.val β.property γ.property hle).2 a ha
  have hpair : ∀ {a b : Clopens Y}, a ∈ 𝒜 → b ∈ 𝒜 →
      (∃ β : Iio α, a ∈ (F β.val β.property).subalg ∧ b ∈ (F β.val β.property).subalg) ∨
      (a ∈ ({⊥, ⊤} : Set (Clopens Y)) ∧ b ∈ ({⊥, ⊤} : Set (Clopens Y))) := by
    intro a b ha hb
    rcases ha with ha0 | haU
    · rcases hb with hb0 | hbU
      · exact Or.inr ⟨ha0, hb0⟩
      · obtain ⟨β, hβb⟩ := mem_iUnion.1 hbU
        refine Or.inl ⟨β, ?_, hβb⟩
        rcases ha0 with rfl | rfl
        · exact (F β.val β.property).bot_mem
        · exact (F β.val β.property).top_mem
    · obtain ⟨β₁, hβ₁a⟩ := mem_iUnion.1 haU
      rcases hb with hb0 | hbU
      · refine Or.inl ⟨β₁, hβ₁a, ?_⟩
        rcases hb0 with rfl | rfl
        · exact (F β₁.val β₁.property).bot_mem
        · exact (F β₁.val β₁.property).top_mem
      · obtain ⟨β₂, hβ₂b⟩ := mem_iUnion.1 hbU
        rcases le_total β₁.val β₂.val with hle | hle
        · exact Or.inl ⟨β₂, (hmono β₁.val β₂.val β₁.property β₂.property hle).1 hβ₁a, hβ₂b⟩
        · exact Or.inl ⟨β₁, hβ₁a, (hmono β₂.val β₁.val β₂.property β₁.property hle).1 hβ₂b⟩
  exact
    { subalg := 𝒜
      countable := h𝒜cnt
      bot_mem := hbot
      top_mem := htop
      compl_mem := by
        rintro a ((rfl | rfl) | haU)
        · exact Or.inl (Or.inr compl_bot)
        · exact Or.inl (Or.inl compl_top)
        · obtain ⟨β, hβa⟩ := mem_iUnion.1 haU
          exact Or.inr (mem_iUnion.2 ⟨β, (F β.val β.property).compl_mem hβa⟩)
      inf_mem := by
        intro a b ha hb
        rcases hpair ha hb with ⟨β, hβa, hβb⟩ | ⟨ha0, hb0⟩
        · exact Or.inr (mem_iUnion.2 ⟨β, (F β.val β.property).inf_mem hβa hβb⟩)
        · rcases ha0 with rfl | rfl <;> rcases hb0 with rfl | rfl
          · exact Or.inl (Or.inl (by simp only [Std.le_refl, inf_of_le_left]))
          · exact Or.inl (Or.inl (by simp only [le_top, inf_of_le_left]))
          · exact Or.inl (Or.inl (by simp only [le_top, inf_of_le_right]))
          · exact Or.inl (Or.inr (by simp only [Std.le_refl, inf_of_le_left, mem_singleton_iff]))
      rep := repU
      rep_bot := by
        by_cases h : ∃ β : Iio α, (⊥ : Clopens Y) ∈ (F β.val β.property).subalg
        · obtain ⟨β, hβ⟩ := h
          rw [hrep_eq β hβ]
          exact (F β.val β.property).rep_bot
        · dsimp only [repU]
          rw [dite_eq_right_of_eq_false (eq_false h)]
          simp only [hneBT, ↓reduceIte, finite_empty]
      rep_top := by
        by_cases h : ∃ β : Iio α, (⊤ : Clopens Y) ∈ (F β.val β.property).subalg
        · obtain ⟨β, hβ⟩ := h
          rw [hrep_eq β hβ]
          exact (F β.val β.property).rep_top
        · dsimp only [repU]
          rw [dite_eq_right_of_eq_false (eq_false h)]
          simp only [↓reduceIte, compl_univ, finite_empty]
      rep_compl := by
        intro a ha
        by_cases h : ∃ β : Iio α, a ∈ (F β.val β.property).subalg
        · obtain ⟨β, hβa⟩ := h
          rw [hrep_eq β ((F β.val β.property).compl_mem hβa), hrep_eq β hβa]
          exact (F β.val β.property).rep_compl hβa
        · have ha0 : a ∈ ({⊥, ⊤} : Set (Clopens Y)) := by
            rcases ha with ha0 | haU
            · exact ha0
            · exact (h (mem_iUnion.1 haU)).elim
          have hno : ¬∃ β : Iio α, aᶜ ∈ (F β.val β.property).subalg := by
            rintro ⟨β, hβ⟩
            exact h ⟨β, by simpa only [compl_compl] using (F β.val β.property).compl_mem hβ⟩
          dsimp only [repU]
          rw [dite_eq_right_of_eq_false (eq_false h), dite_eq_right_of_eq_false (eq_false hno)]
          rcases ha0 with rfl | rfl <;> simp [hneBT, almostEq_refl]
      rep_inf := by
        intro a b ha hb
        rcases hpair ha hb with ⟨β, hβa, hβb⟩ | ⟨ha0, hb0⟩
        · rw [hrep_eq β ((F β.val β.property).inf_mem hβa hβb), hrep_eq β hβa, hrep_eq β hβb]
          exact (F β.val β.property).rep_inf hβa hβb
        · by_cases hneα : (Iio α).Nonempty
          · obtain ⟨β, hβα⟩ := hneα
            have hβa : a ∈ (F β hβα).subalg := by
              rcases ha0 with rfl | rfl
              · exact (F β hβα).bot_mem
              · exact (F β hβα).top_mem
            have hβb : b ∈ (F β hβα).subalg := by
              rcases hb0 with rfl | rfl
              · exact (F β hβα).bot_mem
              · exact (F β hβα).top_mem
            rw [hrep_eq ⟨β, hβα⟩ ((F β hβα).inf_mem hβa hβb), hrep_eq ⟨β, hβα⟩ hβa,
              hrep_eq ⟨β, hβα⟩ hβb]
            exact (F β hβα).rep_inf hβa hβb
          · have hno : ∀ x : Clopens Y, ¬∃ β : Iio α, x ∈ (F β.val β.property).subalg :=
              fun _ ⟨β, _⟩ ↦ hneα ⟨β.val, β.property⟩
            dsimp only [repU]
            rw [dite_eq_right_of_eq_false (eq_false (hno (a ⊓ b))),
              dite_eq_right_of_eq_false (eq_false (hno a)),
              dite_eq_right_of_eq_false (eq_false (hno b))]
            rcases ha0 with rfl | rfl <;> rcases hb0 with rfl | rfl <;>
              simp [hneBT, almostEq_refl]
      faithful := by
        intro a ha hane
        by_cases h : ∃ β : Iio α, a ∈ (F β.val β.property).subalg
        · obtain ⟨β, hβa⟩ := h
          rw [hrep_eq β hβa]
          exact (F β.val β.property).faithful hβa hane
        · have ha0 : a ∈ ({⊥, ⊤} : Set (Clopens Y)) := by
            rcases ha with ha0 | haU
            · exact ha0
            · exact (h (mem_iUnion.1 haU)).elim
          rcases ha0 with rfl | rfl
          · exact (hane rfl).elim
          · dsimp only [repU]
            rw [dite_eq_right_of_eq_false (eq_false h)]
            simp only [↓reduceIte, infinite_univ] }

private theorem extends_unionBelow [Nonempty Y] {α : StageOrd} (F : ∀ β, β < α → GoodRep Y)
    (hmono : ∀ (γ β : StageOrd) (hγ : γ < α) (hβ : β < α), γ ≤ β → (F γ hγ).Extends (F β hβ))
    (β : StageOrd) (hβα : β < α) :
    (F β hβα).Extends (unionBelow F hmono) := by
  classical
  refine ⟨fun a ha ↦ Or.inr (mem_iUnion.2 ⟨⟨β, hβα⟩, ha⟩), fun a ha ↦ ?_⟩
  change (if h : ∃ γ : Iio α, a ∈ (F γ.val γ.property).subalg then
      (F h.choose.val h.choose.property).rep a
    else if a = ⊤ then Set.univ else ∅) = (F β hβα).rep a
  have hex : ∃ γ : Iio α, a ∈ (F γ.val γ.property).subalg := ⟨⟨β, hβα⟩, ha⟩
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  let γ := hex.choose
  have hγa : a ∈ (F γ.val γ.property).subalg := hex.choose_spec
  rcases le_total γ.val β with hle | hle
  · exact ((hmono γ.val β γ.property hβα hle).2 a hγa).symm
  · exact (hmono β γ.val hβα γ.property hle).2 a ha

/-- Helper for `extendOne`: builds the separating set `S` representing a new clopen `c ∉ G.subalg`
with target sets `P₀, P₁`. -/
private theorem exists_sep_for_clopen (G : GoodRep Y) (c : Clopens Y) (hcnot : c ∉ G.subalg)
    (P₀ P₁ : Set ℕ) (hPdisj : (P₀ ∩ P₁).Finite)
    (hP₁U : ∀ a ∈ G.subalg, a ≤ c → (P₁ ∩ G.rep a).Finite)
    (hP₀V : ∀ b ∈ G.subalg, b ≤ cᶜ → (P₀ ∩ G.rep b).Finite)
    (hEP₁ : ∀ a ∈ G.subalg, a ⊓ c ≠ ⊥ → (G.rep a \ P₁).Infinite)
    (hGP₀ : ∀ b ∈ G.subalg, b ⊓ cᶜ ≠ ⊥ → (G.rep b \ P₀).Infinite) :
    ∃ S : Set ℕ,
      P₀ ⊆* S ∧ (P₁ ∩ S).Finite ∧
      (∀ a ∈ G.subalg, a ≤ c → G.rep a ⊆* S) ∧
      (∀ b ∈ G.subalg, b ≤ cᶜ → (G.rep b ∩ S).Finite) ∧
      (∀ a ∈ G.subalg, a ⊓ c ≠ ⊥ → (G.rep a ∩ S).Infinite) ∧
      (∀ b ∈ G.subalg, b ⊓ cᶜ ≠ ⊥ → (G.rep b \ S).Infinite) := by
  classical
  have hcbot : c ≠ ⊥ := fun h ↦ hcnot (h ▸ G.bot_mem)
  have hctop : c ≠ ⊤ := fun h ↦ hcnot (h ▸ G.top_mem)
  let SU : Set (Clopens Y) := {a ∈ G.subalg | a ≤ c}
  let SV : Set (Clopens Y) := {b ∈ G.subalg | b ≤ cᶜ}
  let SE : Set (Clopens Y) := {a ∈ G.subalg | a ⊓ c ≠ ⊥}
  let SG : Set (Clopens Y) := {b ∈ G.subalg | b ⊓ cᶜ ≠ ⊥}
  have : Countable SU := (G.countable.mono (s₁ := SU) fun _ h ↦ h.1).to_subtype
  have : Countable SV := (G.countable.mono (s₁ := SV) fun _ h ↦ h.1).to_subtype
  have : Countable SE := (G.countable.mono (s₁ := SE) fun _ h ↦ h.1).to_subtype
  have : Countable SG := (G.countable.mono (s₁ := SG) fun _ h ↦ h.1).to_subtype
  have : Nonempty SU := ⟨⟨⊥, G.bot_mem, bot_le⟩⟩
  have : Nonempty SV := ⟨⟨⊥, G.bot_mem, bot_le⟩⟩
  have : Nonempty SE := ⟨⟨⊤, G.top_mem, by simpa only [le_top, inf_of_le_right, ne_eq] using hcbot⟩⟩
  have : Nonempty SG := ⟨⟨⊤, G.top_mem, by simp [compl_eq_bot, hctop]⟩⟩
  obtain ⟨eU, heU⟩ := exists_surjective_nat SU
  obtain ⟨eV, heV⟩ := exists_surjective_nat SV
  obtain ⟨eE, heE⟩ := exists_surjective_nat SE
  obtain ⟨eG, heG⟩ := exists_surjective_nat SG
  let U : ℕ → Set ℕ := fun n ↦ match n with | 0 => P₀ | k + 1 => G.rep (eU k).val
  let V : ℕ → Set ℕ := fun m ↦ match m with | 0 => P₁ | k + 1 => G.rep (eV k).val
  let E : ℕ → Set ℕ := fun n ↦ G.rep (eE n).val
  let Gf : ℕ → Set ℕ := fun n ↦ G.rep (eG n).val
  have hUV : ∀ n m, (U n ∩ V m).Finite := fun n m ↦ by
    cases n with
    | zero =>
      cases m with
      | zero => exact hPdisj
      | succ k => exact hP₀V (eV k).val (eV k).property.1 (eV k).property.2
    | succ j =>
      cases m with
      | zero => rw [inter_comm]; exact hP₁U (eU j).val (eU j).property.1 (eU j).property.2
      | succ k =>
        have hinf : (eU j).val ⊓ (eV k).val = ⊥ :=
          le_bot_iff.1 ((inf_le_inf (eU j).property.2 (eV k).property.2).trans (by simp))
        have hEq := G.rep_inf (eU j).property.1 (eV k).property.1
        rw [hinf] at hEq
        exact (hEq.2.union G.rep_bot).subset fun x hx ↦ by
          by_cases hmem : x ∈ G.rep ⊥
          · exact Or.inr hmem
          · exact Or.inl ⟨hx, hmem⟩
  have hEV : ∀ n k, (E n \ ⋃ m ≤ k, V m).Infinite := fun n k ↦ by
    let t : Finset (Clopens Y) := (Finset.range k).image fun j ↦ (eV j).val
    have ht : ∀ b ∈ t, b ∈ G.subalg := fun b hb ↦ by
      rcases Finset.mem_image.1 hb with ⟨j, _, rfl⟩
      exact (eV j).property.1
    have ht_le : t.sup id ≤ cᶜ := Finset.sup_le fun b hb ↦ by
      rcases Finset.mem_image.1 hb with ⟨j, _, rfl⟩
      exact (eV j).property.2
    obtain ⟨hv_mem, hv_eq⟩ := G.rep_finset_sup t ht
    let v : Clopens Y := t.sup id
    let a' : Clopens Y := (eE n).val ⊓ vᶜ
    have ha'_mem : a' ∈ G.subalg := G.inf_mem (eE n).property.1 (G.compl_mem hv_mem)
    have ha'_ne : a' ⊓ c ≠ ⊥ := by
      have hcv : c ≤ vᶜ := le_compl_iff_le_compl.2 ht_le
      have hEq : a' ⊓ c = (eE n).val ⊓ c := by
        dsimp only [a']
        rw [inf_assoc, inf_eq_right.2 hcv]
      rw [hEq]
      exact (eE n).property.2
    have hinf : (G.rep a' \ P₁).Infinite := hEP₁ a' ha'_mem ha'_ne
    have hsub : (⋃ m ≤ k, V m) ⊆ P₁ ∪ (⋃ b ∈ t, G.rep b) := by
      intro x hx
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.1 hx
      cases m with
      | zero => exact Or.inl hxm
      | succ j =>
        exact Or.inr (mem_biUnion (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩) hxm)
    have h1 : AlmostEq (G.rep a') (E n \ G.rep v) := G.rep_sdiff (eE n).property.1 hv_mem
    have h2 : AlmostEq (E n \ G.rep v) (E n \ ⋃ b ∈ t, G.rep b) :=
      almostEq_sdiff (almostEq_refl _) hv_eq
    have h3 : (G.rep a' \ P₁) ⊆* (E n \ (P₁ ∪ ⋃ b ∈ t, G.rep b)) := by
      have h12 := (almostEq_trans h1 h2).1
      exact h12.subset fun x ⟨⟨hx1, hxP₁⟩, hnot⟩ ↦
        ⟨hx1, fun ⟨hxE, hxU⟩ ↦ hnot ⟨hxE, fun h ↦ h.elim hxP₁ hxU⟩⟩
    exact (h3.infinite hinf).mono (sdiff_subset_sdiff Subset.rfl hsub)
  have hGU : ∀ n k, (Gf n \ ⋃ m ≤ k, U m).Infinite := fun n k ↦ by
    let t : Finset (Clopens Y) := (Finset.range k).image fun j ↦ (eU j).val
    have ht : ∀ a ∈ t, a ∈ G.subalg := fun a ha ↦ by
      rcases Finset.mem_image.1 ha with ⟨j, _, rfl⟩
      exact (eU j).property.1
    have ht_le : t.sup id ≤ c := Finset.sup_le fun a ha ↦ by
      rcases Finset.mem_image.1 ha with ⟨j, _, rfl⟩
      exact (eU j).property.2
    obtain ⟨hu_mem, hu_eq⟩ := G.rep_finset_sup t ht
    let u : Clopens Y := t.sup id
    let b' : Clopens Y := (eG n).val ⊓ uᶜ
    have hb'_mem : b' ∈ G.subalg := G.inf_mem (eG n).property.1 (G.compl_mem hu_mem)
    have hb'_ne : b' ⊓ cᶜ ≠ ⊥ := by
      have hcu : cᶜ ≤ uᶜ := compl_le_compl ht_le
      have hEq : b' ⊓ cᶜ = (eG n).val ⊓ cᶜ := by
        dsimp only [b']
        rw [inf_assoc, inf_eq_right.2 hcu]
      rw [hEq]
      exact (eG n).property.2
    have hinf : (G.rep b' \ P₀).Infinite := hGP₀ b' hb'_mem hb'_ne
    have hsub : (⋃ m ≤ k, U m) ⊆ P₀ ∪ (⋃ a ∈ t, G.rep a) := by
      intro x hx
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.1 hx
      cases m with
      | zero => exact Or.inl hxm
      | succ j =>
        exact Or.inr (mem_biUnion (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩) hxm)
    have h1 : AlmostEq (G.rep b') (Gf n \ G.rep u) := G.rep_sdiff (eG n).property.1 hu_mem
    have h2 : AlmostEq (Gf n \ G.rep u) (Gf n \ ⋃ a ∈ t, G.rep a) :=
      almostEq_sdiff (almostEq_refl _) hu_eq
    have h3 : (G.rep b' \ P₀) ⊆* (Gf n \ (P₀ ∪ ⋃ a ∈ t, G.rep a)) := by
      have h12 := (almostEq_trans h1 h2).1
      exact h12.subset fun x ⟨⟨hx1, hxP₀⟩, hnot⟩ ↦
        ⟨hx1, fun ⟨hxG, hxU⟩ ↦ hnot ⟨hxG, fun h ↦ h.elim hxP₀ hxU⟩⟩
    exact (h3.infinite hinf).mono (sdiff_subset_sdiff Subset.rfl hsub)
  obtain ⟨S, hUS, hVS, hES, hGS⟩ := exists_almost_separator_with_witnesses U V E Gf hUV hEV hGU
  refine ⟨S, hUS 0, hVS 0, ?_, ?_, ?_, ?_⟩
  · intro a ha hac
    obtain ⟨k, hk⟩ := heU ⟨a, ha, hac⟩
    simpa only [U, congrArg Subtype.val hk] using hUS (k + 1)
  · intro b hb hbc
    obtain ⟨k, hk⟩ := heV ⟨b, hb, hbc⟩
    simpa only [V, congrArg Subtype.val hk] using hVS (k + 1)
  · intro a ha hne
    obtain ⟨k, hk⟩ := heE ⟨a, ha, hne⟩
    simpa only [E, congrArg Subtype.val hk] using hES k
  · intro b hb hne
    obtain ⟨k, hk⟩ := heG ⟨b, hb, hne⟩
    simpa only [Gf, congrArg Subtype.val hk] using hGS k

/-- One-step extension of `G : GoodRep Y` by a single clopen `c` (with optional target sets
`P₀, P₁` placed inside `rep c` and `(rep c)ᶜ` respectively when `c ∉ G.subalg`). -/
private theorem exists_extendOne (G : GoodRep Y) (c : Clopens Y)
    (P₀ P₁ : Set ℕ) (hPdisj : (P₀ ∩ P₁).Finite)
    (hP₁U : ∀ a ∈ G.subalg, a ≤ c → (P₁ ∩ G.rep a).Finite)
    (hP₀V : ∀ b ∈ G.subalg, b ≤ cᶜ → (P₀ ∩ G.rep b).Finite)
    (hEP₁ : ∀ a ∈ G.subalg, a ⊓ c ≠ ⊥ → (G.rep a \ P₁).Infinite)
    (hGP₀ : ∀ b ∈ G.subalg, b ⊓ cᶜ ≠ ⊥ → (G.rep b \ P₀).Infinite) :
    ∃ G' : GoodRep Y, G.Extends G' ∧ c ∈ G'.subalg ∧
      (c ∉ G.subalg → P₀ ⊆* G'.rep c ∧ (P₁ ∩ G'.rep c).Finite) := by
  classical
  by_cases hc : c ∈ G.subalg
  · exact ⟨G, G.extends_refl, hc, fun h ↦ (h hc).elim⟩
  · obtain ⟨S, hP₀S, hP₁S, hUS, hVS, hES, hGS⟩ :=
      exists_sep_for_clopen G c hc P₀ P₁ hPdisj hP₁U hP₀V hEP₁ hGP₀
    let 𝒜' : Set (Clopens Y) :=
      {d | ∃ a₁ ∈ G.subalg, ∃ a₂ ∈ G.subalg, d = (a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ)}
    have hsub : G.subalg ⊆ 𝒜' := fun a ha ↦
      ⟨a, ha, a, ha, by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]⟩
    have hc_mem : c ∈ 𝒜' := ⟨⊤, G.top_mem, ⊥, G.bot_mem, by simp⟩
    have hcnt' : 𝒜'.Countable := by
      have : Countable G.subalg := G.countable.to_subtype
      let φ : G.subalg × G.subalg → Clopens Y := fun p ↦ (p.1.val ⊓ c) ⊔ (p.2.val ⊓ cᶜ)
      have hsubφ : 𝒜' ⊆ range φ := fun d ⟨a₁, ha₁, a₂, ha₂, hd⟩ ↦
        ⟨(⟨a₁, ha₁⟩, ⟨a₂, ha₂⟩), hd.symm⟩
      exact (countable_range φ).mono hsubφ
    have hwell_sub : ∀ {a₁ a₂ b₁ b₂ : Clopens Y},
        a₁ ∈ G.subalg → a₂ ∈ G.subalg → b₁ ∈ G.subalg → b₂ ∈ G.subalg →
        (a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ) = (b₁ ⊓ c) ⊔ (b₂ ⊓ cᶜ) →
        ((G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S)) ⊆* ((G.rep b₁ ∩ S) ∪ (G.rep b₂ \ S)) := by
      intro a₁ a₂ b₁ b₂ ha₁ ha₂ hb₁ hb₂ hEq
      have h1 : a₁ ⊓ b₁ᶜ ≤ cᶜ := fun y ⟨hy1, hyb⟩ hyc ↦ by
        have hm : y ∈ ((a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ) : Clopens Y) := Or.inl ⟨hy1, hyc⟩
        rw [hEq] at hm
        rcases hm with ⟨hyb1, _⟩ | ⟨_, hnotc⟩
        · exact hyb hyb1
        · exact hnotc hyc
      have h2 : a₂ ⊓ b₂ᶜ ≤ c := fun y ⟨hy2, hyb⟩ ↦ by
        by_contra hnotc
        have hm : y ∈ ((a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ) : Clopens Y) := Or.inr ⟨hy2, hnotc⟩
        rw [hEq] at hm
        rcases hm with ⟨_, hyc⟩ | ⟨hyb2, _⟩
        · exact hnotc hyc
        · exact hyb hyb2
      have hf1 : ((G.rep a₁ \ G.rep b₁) ∩ S).Finite := by
        have h1' := hVS (a₁ ⊓ b₁ᶜ) (G.inf_mem ha₁ (G.compl_mem hb₁)) h1
        have hsd := (G.rep_sdiff ha₁ hb₁).2
        exact (hsd.union h1').subset fun x ⟨hx, hxS⟩ ↦ by
          by_cases hm : x ∈ G.rep (a₁ ⊓ b₁ᶜ)
          · exact Or.inr ⟨hm, hxS⟩
          · exact Or.inl ⟨hx, hm⟩
      have hf2 : ((G.rep a₂ \ G.rep b₂) \ S).Finite := by
        have h2' := hUS (a₂ ⊓ b₂ᶜ) (G.inf_mem ha₂ (G.compl_mem hb₂)) h2
        have hsd := (G.rep_sdiff ha₂ hb₂).2
        exact (hsd.union h2').subset fun x ⟨hx, hxS⟩ ↦ by
          by_cases hm : x ∈ G.rep (a₂ ⊓ b₂ᶜ)
          · exact Or.inr ⟨hm, hxS⟩
          · exact Or.inl ⟨hx, hm⟩
      exact (hf1.union hf2).subset fun x ⟨hxL, hxR⟩ ↦ by
        rcases hxL with ⟨hxa1, hxS⟩ | ⟨hxa2, hxS⟩
        · exact Or.inl ⟨⟨hxa1, fun hxb1 ↦ hxR (Or.inl ⟨hxb1, hxS⟩)⟩, hxS⟩
        · exact Or.inr ⟨⟨hxa2, fun hxb2 ↦ hxR (Or.inr ⟨hxb2, hxS⟩)⟩, hxS⟩
    have hwell : ∀ {a₁ a₂ b₁ b₂ : Clopens Y},
        a₁ ∈ G.subalg → a₂ ∈ G.subalg → b₁ ∈ G.subalg → b₂ ∈ G.subalg →
        (a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ) = (b₁ ⊓ c) ⊔ (b₂ ⊓ cᶜ) →
        AlmostEq ((G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S)) ((G.rep b₁ ∩ S) ∪ (G.rep b₂ \ S)) :=
      fun ha₁ ha₂ hb₁ hb₂ hEq ↦
        ⟨hwell_sub ha₁ ha₂ hb₁ hb₂ hEq, hwell_sub hb₁ hb₂ ha₁ ha₂ hEq.symm⟩
    let rep' : Clopens Y → Set ℕ := fun d ↦
      if hd : d ∈ G.subalg then G.rep d
      else if h : d ∈ 𝒜' then
        let a₁ := h.choose
        let a₂ := h.choose_spec.2.choose
        (G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S)
      else ∅
    have hrep'_eq : ∀ {a₁ a₂ : Clopens Y}, a₁ ∈ G.subalg → a₂ ∈ G.subalg →
        AlmostEq (rep' ((a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ))) ((G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S)) := by
      intro a₁ a₂ ha₁ ha₂
      let d : Clopens Y := (a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ)
      by_cases hd : d ∈ G.subalg
      · have hEq : (d ⊓ c) ⊔ (d ⊓ cᶜ) = (a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ) := by
          rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
        have h1 : rep' d = G.rep d := by
          dsimp only [rep']; exact dite_eq_left_of_eq_true (eq_true hd)
        have h2 : G.rep d = (G.rep d ∩ S) ∪ (G.rep d \ S) := by
          ext n; by_cases hn : n ∈ S <;> simp
        rw [h1, h2]
        exact hwell hd hd ha₁ ha₂ hEq
      · have hd' : d ∈ 𝒜' := ⟨a₁, ha₁, a₂, ha₂, rfl⟩
        have h1 : rep' d = (G.rep hd'.choose ∩ S) ∪ (G.rep hd'.choose_spec.2.choose \ S) := by
          dsimp only [rep']
          rw [dite_eq_right_of_eq_false (eq_false hd), dite_eq_left_of_eq_true (eq_true hd')]
        rw [h1]
        exact hwell hd'.choose_spec.1 hd'.choose_spec.2.choose_spec.1 ha₁ ha₂
          hd'.choose_spec.2.choose_spec.2.symm
    let G' : GoodRep Y :=
      { subalg := 𝒜'
        countable := hcnt'
        bot_mem := hsub G.bot_mem
        top_mem := hsub G.top_mem
        compl_mem := by
          rintro _ ⟨a₁, ha₁, a₂, ha₂, rfl⟩
          refine ⟨a₁ᶜ, G.compl_mem ha₁, a₂ᶜ, G.compl_mem ha₂, ?_⟩
          ext y
          change ¬((y ∈ a₁ ∧ y ∈ c) ∨ (y ∈ a₂ ∧ y ∉ c)) ↔ (y ∉ a₁ ∧ y ∈ c) ∨ (y ∉ a₂ ∧ y ∉ c)
          by_cases hyc : y ∈ c <;> simp [hyc]
        inf_mem := by
          rintro _ _ ⟨a₁, ha₁, a₂, ha₂, rfl⟩ ⟨b₁, hb₁, b₂, hb₂, rfl⟩
          refine ⟨a₁ ⊓ b₁, G.inf_mem ha₁ hb₁, a₂ ⊓ b₂, G.inf_mem ha₂ hb₂, ?_⟩
          ext y
          change ((y ∈ a₁ ∧ y ∈ c) ∨ (y ∈ a₂ ∧ y ∉ c)) ∧ ((y ∈ b₁ ∧ y ∈ c) ∨ (y ∈ b₂ ∧ y ∉ c)) ↔
            ((y ∈ a₁ ∧ y ∈ b₁) ∧ y ∈ c) ∨ ((y ∈ a₂ ∧ y ∈ b₂) ∧ y ∉ c)
          by_cases hyc : y ∈ c <;> simp [hyc]
        rep := rep'
        rep_bot := by
          have h1 : rep' ⊥ = G.rep ⊥ := by
            dsimp only [rep']; exact dite_eq_left_of_eq_true (eq_true G.bot_mem)
          rw [h1]; exact G.rep_bot
        rep_top := by
          have h1 : rep' ⊤ = G.rep ⊤ := by
            dsimp only [rep']; exact dite_eq_left_of_eq_true (eq_true G.top_mem)
          rw [h1]; exact G.rep_top
        rep_compl := by
          rintro _ ⟨a₁, ha₁, a₂, ha₂, rfl⟩
          have hcomplEq : ((a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ))ᶜ = (a₁ᶜ ⊓ c) ⊔ (a₂ᶜ ⊓ cᶜ) := by
            ext y
            change ¬((y ∈ a₁ ∧ y ∈ c) ∨ (y ∈ a₂ ∧ y ∉ c)) ↔ (y ∉ a₁ ∧ y ∈ c) ∨ (y ∉ a₂ ∧ y ∉ c)
            by_cases hyc : y ∈ c <;> simp [hyc]
          rw [hcomplEq]
          have h1 := hrep'_eq (G.compl_mem ha₁) (G.compl_mem ha₂)
          have h2 := almostEq_union (almostEq_inter (G.rep_compl ha₁) (almostEq_refl S))
            (almostEq_sdiff (G.rep_compl ha₂) (almostEq_refl S))
          have h3 : ((G.rep a₁)ᶜ ∩ S) ∪ ((G.rep a₂)ᶜ \ S) =
              ((G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S))ᶜ := by
            ext n; by_cases hn : n ∈ S <;> simp [hn]
          exact almostEq_trans h1
            (almostEq_trans h2 (h3 ▸ almostEq_compl (almostEq_symm (hrep'_eq ha₁ ha₂))))
        rep_inf := by
          rintro _ _ ⟨a₁, ha₁, a₂, ha₂, rfl⟩ ⟨b₁, hb₁, b₂, hb₂, rfl⟩
          have hinfEq : ((a₁ ⊓ c) ⊔ (a₂ ⊓ cᶜ)) ⊓ ((b₁ ⊓ c) ⊔ (b₂ ⊓ cᶜ)) =
              ((a₁ ⊓ b₁) ⊓ c) ⊔ ((a₂ ⊓ b₂) ⊓ cᶜ) := by
            ext y
            change ((y ∈ a₁ ∧ y ∈ c) ∨ (y ∈ a₂ ∧ y ∉ c)) ∧ ((y ∈ b₁ ∧ y ∈ c) ∨ (y ∈ b₂ ∧ y ∉ c)) ↔
              ((y ∈ a₁ ∧ y ∈ b₁) ∧ y ∈ c) ∨ ((y ∈ a₂ ∧ y ∈ b₂) ∧ y ∉ c)
            by_cases hyc : y ∈ c <;> simp [hyc]
          rw [hinfEq]
          have h1 := hrep'_eq (G.inf_mem ha₁ hb₁) (G.inf_mem ha₂ hb₂)
          have h2 := almostEq_union (almostEq_inter (G.rep_inf ha₁ hb₁) (almostEq_refl S))
            (almostEq_sdiff (G.rep_inf ha₂ hb₂) (almostEq_refl S))
          have h3 : (((G.rep a₁ ∩ G.rep b₁) ∩ S) ∪ ((G.rep a₂ ∩ G.rep b₂) \ S)) =
              ((G.rep a₁ ∩ S) ∪ (G.rep a₂ \ S)) ∩ ((G.rep b₁ ∩ S) ∪ (G.rep b₂ \ S)) := by
            ext n; by_cases hn : n ∈ S <;> simp [hn]
          exact almostEq_trans h1
            (almostEq_trans h2 (h3 ▸ almostEq_inter
              (almostEq_symm (hrep'_eq ha₁ ha₂)) (almostEq_symm (hrep'_eq hb₁ hb₂))))
        faithful := by
          rintro _ ⟨a₁, ha₁, a₂, ha₂, rfl⟩ hne
          have hrep := (hrep'_eq ha₁ ha₂).2
          by_cases h1 : a₁ ⊓ c ≠ ⊥
          · exact hrep.infinite ((hES a₁ ha₁ h1).mono subset_union_left)
          · push Not at h1
            have h2 : a₂ ⊓ cᶜ ≠ ⊥ := fun h2 ↦ hne (by rw [h1, h2, bot_sup_eq])
            exact hrep.infinite ((hGS a₂ ha₂ h2).mono subset_union_right) }
    refine ⟨G', ⟨hsub, fun a ha ↦ by
      change rep' a = G.rep a
      dsimp only [rep']
      exact dite_eq_left_of_eq_true (eq_true ha)⟩, hc_mem, fun _ ↦ ?_⟩
    have hcEq : c = (⊤ ⊓ c) ⊔ (⊥ ⊓ cᶜ) := by simp only [le_top, inf_of_le_right, bot_le,
        inf_of_le_left, sup_of_le_left]
    have hrepC : AlmostEq (G'.rep c) S := by
      have h1 := hrep'_eq G.top_mem G.bot_mem
      rw [← hcEq] at h1
      have h2 : AlmostEq ((G.rep ⊤ ∩ S) ∪ (G.rep ⊥ \ S)) S := by
        constructor
        · exact G.rep_bot.subset fun x ⟨hxL, hxS⟩ ↦ by
            rcases hxL with ⟨_, h⟩ | ⟨hbot, _⟩
            · exact (hxS h).elim
            · exact hbot
        · exact G.rep_top.subset fun x ⟨hxS, hnot⟩ ↦ fun hxtop ↦ hnot (Or.inl ⟨hxtop, hxS⟩)
      exact almostEq_trans h1 h2
    refine ⟨hP₀S.trans hrepC.2, ?_⟩
    exact (hP₁S.union hrepC.1).subset fun x ⟨hxP₁, hxR⟩ ↦ by
      by_cases hxS : x ∈ S
      · exact Or.inl ⟨hxP₁, hxS⟩
      · exact Or.inr ⟨hxR, hxS⟩

/-- Splitting step: given `G : GoodRep Y` (on compact Hausdorff zero-dimensional nonempty `Y` with
`NoGDeltaPoints Y`) and `A : Set ℕ`, extend `G` so that if `A` is infinite, some clopen in the
extended subalgebra splits `A`. -/
private theorem exists_extendSplit [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    (hNoG : NoGDeltaPoints Y) (G : GoodRep Y) (A : Set ℕ) :
    ∃ G' : GoodRep Y, G.Extends G' ∧
      (A.Infinite → ∃ a ∈ G'.subalg, (A ∩ G'.rep a).Infinite ∧ (A \ G'.rep a).Infinite) := by
  classical
  by_cases hAinf : A.Infinite
  · by_cases hsplit : ∃ a ∈ G.subalg, (A ∩ G.rep a).Infinite ∧ (A \ G.rep a).Infinite
    · exact ⟨G, G.extends_refl, fun _ ↦ hsplit⟩
    · let F : Set (Clopens Y) := {a ∈ G.subalg | (A \ G.rep a).Finite}
      have hF_dich : ∀ a ∈ G.subalg, a ∈ F ∨ (A ∩ G.rep a).Finite := fun a ha ↦ by
        by_cases h1 : (A \ G.rep a).Finite
        · exact Or.inl ⟨ha, h1⟩
        · right
          by_contra h2
          exact hsplit ⟨a, ha, h2, h1⟩
      have hF_top : (⊤ : Clopens Y) ∈ F := ⟨G.top_mem, G.rep_top.subset fun _ h ↦ h.2⟩
      have hF_inf : ∀ {a b}, a ∈ F → b ∈ F → a ⊓ b ∈ F := by
        intro a b ⟨ha, haF⟩ ⟨hb, hbF⟩
        refine ⟨G.inf_mem ha hb, ?_⟩
        have h1 : (A \ (G.rep a ∩ G.rep b)).Finite :=
          (haF.union hbF).subset fun n ⟨hnA, hnot⟩ ↦ by
            by_cases hna : n ∈ G.rep a
            · exact Or.inr ⟨hnA, fun hnb ↦ hnot ⟨hna, hnb⟩⟩
            · exact Or.inl ⟨hnA, hna⟩
        exact (h1.union (G.rep_inf ha hb).2).subset fun n ⟨hnA, hnot⟩ ↦ by
          by_cases hm : n ∈ G.rep a ∩ G.rep b
          · exact Or.inr ⟨hm, hnot⟩
          · exact Or.inl ⟨hnA, hm⟩
      have hF_ne_bot : ∀ a ∈ F, a ≠ ⊥ := by
        rintro a ⟨_, haF⟩ rfl
        exact hAinf ((haF.union G.rep_bot).subset fun n hnA ↦ by
          by_cases hm : n ∈ G.rep ⊥
          · exact Or.inr hm
          · exact Or.inl ⟨hnA, hm⟩)
      have : Nonempty F := ⟨⟨⊤, hF_top⟩⟩
      have hK_ne : (⋂ a ∈ F, (a : Set Y)).Nonempty := by
        have hEq : (⋂ a ∈ F, (a : Set Y)) = ⋂ a : F, (a.val : Set Y) := by
          ext y; simp only [mem_iInter, SetLike.mem_coe, iInter_coe_set]
        rw [hEq]
        refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
          (fun a : F ↦ (a.val : Set Y)) ?_ ?_ (fun a ↦ a.val.isClopen.isClosed.isCompact)
          (fun a ↦ a.val.isClopen.isClosed)
        · intro a b
          exact ⟨⟨a.val ⊓ b.val, hF_inf a.property b.property⟩,
            fun y hy ↦ hy.1, fun y hy ↦ hy.2⟩
        · intro a
          by_contra hemp
          rw [not_nonempty_iff_eq_empty] at hemp
          exact hF_ne_bot a.val a.property (SetLike.coe_injective hemp)
      obtain ⟨y₁, hy₁⟩ := hK_ne
      have : Countable F := (G.countable.mono (s₁ := F) fun _ h ↦ h.1).to_subtype
      obtain ⟨eF, heF⟩ := exists_surjective_nat F
      obtain ⟨y₂, hy₂ne, hy₂⟩ := hNoG y₁ (fun n ↦ ((eF n).val : Set Y)) fun n ↦
        ⟨(eF n).val.isClopen.isOpen, mem_iInter₂.1 hy₁ (eF n).val (eF n).property⟩
      have hy₂K : y₂ ∈ ⋂ a ∈ F, (a : Set Y) := mem_iInter₂.2 fun a ha ↦ by
        obtain ⟨n, hn⟩ := heF ⟨a, ha⟩
        have hEq : (eF n).val = a := congrArg Subtype.val hn
        exact hEq ▸ mem_iInter.1 hy₂ n
      obtain ⟨C, hCclop, hy₁C, hy₂C⟩ :=
        exists_isClopen_mem_of_isOpen (isClosed_singleton (x := y₂)).isOpen_compl hy₂ne.symm
      let c : Clopens Y := ⟨C, hCclop⟩
      have hy₁c : y₁ ∈ c := hy₁C
      have hy₂c : y₂ ∉ c := fun h ↦ hy₂C h rfl
      have hcnot : c ∉ G.subalg := by
        intro hc
        rcases hF_dich c hc with hcF | hcfin
        · exact hy₂c (mem_iInter₂.1 hy₂K c hcF)
        · have hccF : cᶜ ∈ F := by
            refine ⟨G.compl_mem hc, ?_⟩
            exact (hcfin.union (G.rep_compl hc).2).subset fun n ⟨hnA, hnot⟩ ↦ by
              by_cases hm : n ∈ G.rep c
              · exact Or.inl ⟨hnA, hm⟩
              · exact Or.inr ⟨hm, hnot⟩
          exact (mem_iInter₂.1 hy₁ cᶜ hccF) hy₁c
      let φ : ℕ → ℕ := Nat.nth (· ∈ A)
      have hφ_inj : Injective φ := (Nat.nth_strictMono hAinf).injective
      have hφ_mem : ∀ k, φ k ∈ A := Nat.nth_mem_of_infinite hAinf
      let P₀ : Set ℕ := range fun k : ℕ ↦ φ (2 * k)
      let P₁ : Set ℕ := range fun k : ℕ ↦ φ (2 * k + 1)
      have hP₀sub : P₀ ⊆ A := by rintro _ ⟨k, rfl⟩; exact hφ_mem _
      have hP₁sub : P₁ ⊆ A := by rintro _ ⟨k, rfl⟩; exact hφ_mem _
      have hP₀inf : P₀.Infinite :=
        infinite_range_of_injective (hφ_inj.comp fun _ _ h ↦ by omega)
      have hP₁inf : P₁.Infinite :=
        infinite_range_of_injective (hφ_inj.comp fun _ _ h ↦ by omega)
      have hPdisj_set : Disjoint P₀ P₁ := by
        rw [disjoint_left]
        rintro _ ⟨i, rfl⟩ ⟨j, hEq⟩
        have := hφ_inj hEq
        omega
      have hPdisj : (P₀ ∩ P₁).Finite := by
        rw [hPdisj_set.inter_eq]; exact finite_empty
      have hP₁U : ∀ a ∈ G.subalg, a ≤ c → (P₁ ∩ G.rep a).Finite := fun a ha hac ↦ by
        rcases hF_dich a ha with haF | hafin
        · exact (hy₂c (hac (mem_iInter₂.1 hy₂K a haF))).elim
        · exact hafin.subset (inter_subset_inter_left _ hP₁sub)
      have hP₀V : ∀ b ∈ G.subalg, b ≤ cᶜ → (P₀ ∩ G.rep b).Finite := fun b hb hbc ↦ by
        rcases hF_dich b hb with hbF | hbfin
        · exact ((hbc (mem_iInter₂.1 hy₁ b hbF)) hy₁c).elim
        · exact hbfin.subset (inter_subset_inter_left _ hP₀sub)
      have hEP₁ : ∀ a ∈ G.subalg, a ⊓ c ≠ ⊥ → (G.rep a \ P₁).Infinite := fun a ha hne ↦ by
        rcases hF_dich a ha with ⟨_, haF⟩ | hafin
        · have hsub : P₀ ⊆* G.rep a \ P₁ := by
            refine haF.subset ?_
            intro n ⟨hnP₀, hnot⟩
            exact ⟨hP₀sub hnP₀, fun hna ↦
              hnot ⟨hna, fun hnP₁ ↦ disjoint_left.1 hPdisj_set hnP₀ hnP₁⟩⟩
          exact hsub.infinite hP₀inf
        · have hane : a ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          have hfin : (G.rep a ∩ P₁).Finite :=
            hafin.subset fun n h ↦ ⟨hP₁sub h.2, h.1⟩
          have hsub : G.rep a \ (G.rep a ∩ P₁) ⊆ G.rep a \ P₁ := fun n ⟨hna, hnot⟩ ↦
            ⟨hna, fun hnP₁ ↦ hnot ⟨hna, hnP₁⟩⟩
          exact ((G.faithful ha hane).sdiff hfin).mono hsub
      have hGP₀ : ∀ b ∈ G.subalg, b ⊓ cᶜ ≠ ⊥ → (G.rep b \ P₀).Infinite := fun b hb hne ↦ by
        rcases hF_dich b hb with ⟨_, hbF⟩ | hbfin
        · have hsub : P₁ ⊆* G.rep b \ P₀ := by
            refine hbF.subset ?_
            intro n ⟨hnP₁, hnot⟩
            exact ⟨hP₁sub hnP₁, fun hnb ↦
              hnot ⟨hnb, fun hnP₀ ↦ disjoint_left.1 hPdisj_set hnP₀ hnP₁⟩⟩
          exact hsub.infinite hP₁inf
        · have hbne : b ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          have hfin : (G.rep b ∩ P₀).Finite :=
            hbfin.subset fun n h ↦ ⟨hP₀sub h.2, h.1⟩
          have hsub : G.rep b \ (G.rep b ∩ P₀) ⊆ G.rep b \ P₀ := fun n ⟨hnb, hnot⟩ ↦
            ⟨hnb, fun hnP₀ ↦ hnot ⟨hnb, hnP₀⟩⟩
          exact ((G.faithful hb hbne).sdiff hfin).mono hsub
      obtain ⟨G', hExt, hcG', htargets⟩ :=
        exists_extendOne G c P₀ P₁ hPdisj hP₁U hP₀V hEP₁ hGP₀
      obtain ⟨hP₀c, hP₁c⟩ := htargets hcnot
      refine ⟨G', hExt, fun _ ↦ ⟨c, hcG', ?_, ?_⟩⟩
      · have hsub : P₀ ⊆* A ∩ G'.rep c :=
          hP₀c.subset fun n ⟨hnP₀, hnot⟩ ↦ ⟨hnP₀, fun hnc ↦ hnot ⟨hP₀sub hnP₀, hnc⟩⟩
        exact hsub.infinite hP₀inf
      · have hsub : P₁ ⊆* A \ G'.rep c :=
          hP₁c.subset fun n ⟨hnP₁, hnot⟩ ↦
            ⟨hnP₁, by_contra fun hnc ↦ hnot ⟨hP₁sub hnP₁, hnc⟩⟩
        exact hsub.infinite hP₁inf
  · exact ⟨G, G.extends_refl, fun h ↦ (hAinf h).elim⟩

end GoodRep

/-- A full faithful Boolean representation `Clopens Y → Set ℕ` (modulo finite sets) that splits
every infinite subset of `ℕ`. -/
structure SplittingRep (Y : Type) [TopologicalSpace Y] where
  /-- Assignment of subsets of `ℕ` to clopen sets of `Y`. -/
  rep : Clopens Y → Set ℕ
  /-- `rep ⊥` is finite. -/
  rep_bot : (rep ⊥).Finite
  /-- `(rep ⊤)ᶜ` is finite. -/
  rep_top : (rep ⊤)ᶜ.Finite
  /-- `rep` preserves complements modulo finite sets. -/
  rep_compl_sub : ∀ c : Clopens Y, rep cᶜ ⊆* (rep c)ᶜ
  /-- `rep` preserves complements modulo finite sets (reverse direction). -/
  rep_compl_sup : ∀ c : Clopens Y, (rep c)ᶜ ⊆* rep cᶜ
  /-- `rep` preserves finite meets modulo finite sets. -/
  rep_inf_sub : ∀ a b : Clopens Y, rep (a ⊓ b) ⊆* rep a ∩ rep b
  /-- `rep` preserves finite meets modulo finite sets (reverse direction). -/
  rep_inf_sup : ∀ a b : Clopens Y, rep a ∩ rep b ⊆* rep (a ⊓ b)
  /-- Every nonempty clopen has infinite image. -/
  faithful : ∀ c : Clopens Y, c ≠ ⊥ → (rep c).Infinite
  /-- Every infinite subset of `ℕ` is split by some clopen. -/
  splits : ∀ A : Set ℕ, A.Infinite → ∃ c : Clopens Y, (A ∩ rep c).Infinite ∧ (A \ rep c).Infinite

/-- Under `CH`, any compact Hausdorff zero-dimensional nonempty `Y : Type` with weight `≤ 𝔠` and
no `G_δ`-points admits a `SplittingRep Y`. -/
theorem exists_splittingRep {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [ZeroDimensionalSpace Y] [Nonempty Y] [hw : WeightAtMostContinuum Y]
    (hNoG : NoGDeltaPoints Y) (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nonempty (SplittingRep Y) := by
  classical
  have hmkClop : #(Clopens Y) ≤ #StageOrd := by
    rw [cardinal_stageOrd, ← hCH]
    exact ClopenPatterns.cardinal_clopens_le Cardinal.aleph0_le_continuum hw.out
  obtain ⟨eC⟩ := (Cardinal.le_def _ _).1 hmkClop
  have : Nonempty (Clopens Y) := ⟨⊤⟩
  let enumClop : StageOrd → Clopens Y := Function.invFun eC
  have henumClop : Surjective enumClop := Function.invFun_surjective eC.injective
  have hmkNat : #(Set ℕ) = #StageOrd := by rw [Cardinal.mk_set_nat, cardinal_stageOrd, hCH]
  obtain ⟨eN⟩ := Cardinal.eq.1 hmkNat
  let enumNat : StageOrd → Set ℕ := eN.symm
  have henumNat : Surjective enumNat := eN.symm.surjective
  -- Transfinite recursion along `StageOrd`, storing `(G α, hmono)`.
  let recStep (α : StageOrd) (prev : ∀ β, β < α → GoodRep Y) : GoodRep Y :=
    if hm : ∀ (γ β : StageOrd) (hγ : γ < α) (hβ : β < α), γ ≤ β →
        (prev γ hγ).Extends (prev β hβ) then
      let G₀ : GoodRep Y := GoodRep.unionBelow prev hm
      let h1 := GoodRep.exists_extendOne G₀ (enumClop α) ∅ ∅ (by simp) (by simp) (by simp)
        (fun a ha hne ↦ by
          have hane : a ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          simpa only [sdiff_empty] using G₀.faithful ha hane)
        (fun b hb hne ↦ by
          have hbne : b ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          simpa only [sdiff_empty] using G₀.faithful hb hbne)
      let G₁ : GoodRep Y := Classical.choose h1
      let h2 := GoodRep.exists_extendSplit hNoG G₁ (enumNat α)
      Classical.choose h2
    else GoodRep.base
  let G : StageOrd → GoodRep Y := wellFounded_lt.fix recStep
  have hG_inv : ∀ α : StageOrd,
      (∀ β < α, (G β).Extends (G α)) ∧
      enumClop α ∈ (G α).subalg ∧
      ((enumNat α).Infinite →
        ∃ a ∈ (G α).subalg, (enumNat α ∩ (G α).rep a).Infinite ∧
          (enumNat α \ (G α).rep a).Infinite) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hm : ∀ (γ β : StageOrd) (_ : γ < α) (_ : β < α), γ ≤ β →
          (G γ).Extends (G β) := fun γ β hγ hβ hle ↦ by
        rcases hle.eq_or_lt with rfl | hlt
        · exact (G γ).extends_refl
        · exact (ih β hβ).1 γ hlt
      have hGeq : G α = recStep α (fun β _ ↦ G β) := WellFounded.fix_eq _ _ α
      dsimp only [recStep] at hGeq
      rw [dite_eq_left_of_eq_true (eq_true hm)] at hGeq
      let G₀ : GoodRep Y := GoodRep.unionBelow (fun β _ ↦ G β) hm
      let h1 := GoodRep.exists_extendOne G₀ (enumClop α) ∅ ∅ (by simp) (by simp) (by simp)
        (fun a ha hne ↦ by
          have hane : a ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          simpa only [sdiff_empty] using G₀.faithful ha hane)
        (fun b hb hne ↦ by
          have hbne : b ≠ ⊥ := fun h ↦ hne (by rw [h, bot_inf_eq])
          simpa only [sdiff_empty] using G₀.faithful hb hbne)
      let G₁ : GoodRep Y := Classical.choose h1
      have hG₁ : G₀.Extends G₁ ∧ enumClop α ∈ G₁.subalg :=
        ⟨(Classical.choose_spec h1).1, (Classical.choose_spec h1).2.1⟩
      let h2 := GoodRep.exists_extendSplit hNoG G₁ (enumNat α)
      have hG₂ : G₁.Extends (Classical.choose h2) ∧
          ((enumNat α).Infinite →
            ∃ a ∈ (Classical.choose h2).subalg,
              (enumNat α ∩ (Classical.choose h2).rep a).Infinite ∧
              (enumNat α \ (Classical.choose h2).rep a).Infinite) :=
        Classical.choose_spec h2
      rw [hGeq]
      refine ⟨fun β hβα ↦ ?_, hG₂.1.1 hG₁.2, hG₂.2⟩
      exact GoodRep.extends_trans (GoodRep.extends_unionBelow (fun β _ ↦ G β) hm β hβα)
        (GoodRep.extends_trans hG₁.1 hG₂.1)
  have hG_mono : ∀ {β α : StageOrd}, β ≤ α → (G β).Extends (G α) := fun hle ↦ by
    rcases hle.eq_or_lt with rfl | hlt
    · exact (G _).extends_refl
    · exact (hG_inv _).1 _ hlt
  have hstage : ∀ c : Clopens Y, ∃ α : StageOrd, c ∈ (G α).subalg := fun c ↦ by
    obtain ⟨α, rfl⟩ := henumClop c
    exact ⟨α, (hG_inv α).2.1⟩
  let rep : Clopens Y → Set ℕ := fun c ↦ (G (hstage c).choose).rep c
  have hrep_at : ∀ {α : StageOrd} {c : Clopens Y}, c ∈ (G α).subalg → rep c = (G α).rep c := by
    intro α c hc
    dsimp only [rep]
    let β := (hstage c).choose
    have hβc : c ∈ (G β).subalg := (hstage c).choose_spec
    rcases le_total β α with hle | hle
    · exact ((hG_mono hle).2 c hβc).symm
    · exact (hG_mono hle).2 c hc
  refine ⟨⟨rep, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · rw [hrep_at (G ⊥).bot_mem]; exact (G ⊥).rep_bot
  · rw [hrep_at (G ⊥).top_mem]; exact (G ⊥).rep_top
  · intro c
    obtain ⟨α, hα⟩ := hstage c
    rw [hrep_at ((G α).compl_mem hα), hrep_at hα]
    exact ((G α).rep_compl hα).1
  · intro c
    obtain ⟨α, hα⟩ := hstage c
    rw [hrep_at ((G α).compl_mem hα), hrep_at hα]
    exact ((G α).rep_compl hα).2
  · intro a b
    obtain ⟨α, hα⟩ := hstage a
    obtain ⟨β, hβ⟩ := hstage b
    let γ := max α β
    have hγa : a ∈ (G γ).subalg := (hG_mono (le_max_left α β)).1 hα
    have hγb : b ∈ (G γ).subalg := (hG_mono (le_max_right α β)).1 hβ
    rw [hrep_at ((G γ).inf_mem hγa hγb), hrep_at hγa, hrep_at hγb]
    exact ((G γ).rep_inf hγa hγb).1
  · intro a b
    obtain ⟨α, hα⟩ := hstage a
    obtain ⟨β, hβ⟩ := hstage b
    let γ := max α β
    have hγa : a ∈ (G γ).subalg := (hG_mono (le_max_left α β)).1 hα
    have hγb : b ∈ (G γ).subalg := (hG_mono (le_max_right α β)).1 hβ
    rw [hrep_at ((G γ).inf_mem hγa hγb), hrep_at hγa, hrep_at hγb]
    exact ((G γ).rep_inf hγa hγb).2
  · intro c hcne
    obtain ⟨α, hα⟩ := hstage c
    rw [hrep_at hα]
    exact (G α).faithful hα hcne
  · intro A hAinf
    obtain ⟨α, rfl⟩ := henumNat A
    obtain ⟨c, hcG, h1, h2⟩ := (hG_inv α).2.2 hAinf
    exact ⟨c, hrep_at hcG ▸ h1, hrep_at hcG ▸ h2⟩

/-- Helper lemma on `SplittingRep`: finite joins preserve `rep` modulo finite sets. -/
theorem SplittingRep.rep_sup_sub {Y : Type} [TopologicalSpace Y] (R : SplittingRep Y)
    (a b : Clopens Y) : R.rep (a ⊔ b) ⊆* R.rep a ∪ R.rep b := by
  have hEq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by rw [compl_inf, compl_compl, compl_compl]
  rw [hEq]
  have h1 : AlmostEq (R.rep (aᶜ ⊓ bᶜ)ᶜ) (R.rep (aᶜ ⊓ bᶜ))ᶜ :=
    ⟨R.rep_compl_sub _, R.rep_compl_sup _⟩
  have h2 : AlmostEq (R.rep (aᶜ ⊓ bᶜ))ᶜ (R.rep aᶜ ∩ R.rep bᶜ)ᶜ :=
    almostEq_compl ⟨R.rep_inf_sub _ _, R.rep_inf_sup _ _⟩
  have h3 : AlmostEq (R.rep aᶜ ∩ R.rep bᶜ)ᶜ ((R.rep a)ᶜ ∩ (R.rep b)ᶜ)ᶜ :=
    almostEq_compl (almostEq_inter ⟨R.rep_compl_sub _, R.rep_compl_sup _⟩
      ⟨R.rep_compl_sub _, R.rep_compl_sup _⟩)
  have h4 : ((R.rep a)ᶜ ∩ (R.rep b)ᶜ)ᶜ = R.rep a ∪ R.rep b := by
    rw [compl_inter, compl_compl, compl_compl]
  exact (almostEq_trans h1 (almostEq_trans h2 (h4 ▸ h3))).1

/-- A `SplittingRep` sends finite suprema into the union of their images up to a finite set. -/
theorem SplittingRep.rep_finset_sup_sub {Y : Type} [TopologicalSpace Y] (R : SplittingRep Y)
    (t : Finset (Clopens Y)) : R.rep (t.sup id) ⊆* ⋃ c ∈ t, R.rep c := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simpa only [Finset.sup_empty, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
      almostSubset_iff, sdiff_empty] using R.rep_bot
  | insert a s ha ih =>
    rw [Finset.sup_insert]
    have hU : (⋃ c ∈ insert a s, R.rep c) = R.rep a ∪ ⋃ c ∈ s, R.rep c := by ext n; simp only [
        Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union, mem_iUnion, exists_prop]
    rw [hU]
    have h1 := R.rep_sup_sub a (s.sup id)
    exact h1.trans (ih.subset fun n ⟨hn1, hn2⟩ ↦ by
      rcases hn1 with h | h
      · exact (hn2 (Or.inl h)).elim
      · exact ⟨h, fun h' ↦ hn2 (Or.inr h')⟩)

/-! ### The compactification `ParovicenkoSpace Y R` and `ParovicenkoEfimov` -/

/-- The Parovičenko-type compactification of `ℕ` with remainder `Y` induced by a `SplittingRep Y`,
realized as `ℕ ⊕ Y`. -/
@[expose] def ParovicenkoSpace (Y : Type) [TopologicalSpace Y] (_ : SplittingRep Y) : Type :=
  ℕ ⊕ Y

namespace ParovicenkoSpace

variable {Y : Type} [TopologicalSpace Y] {R : SplittingRep Y}

/-- Basic clopen neighbourhood `(inl '' (R.rep c \ F)) ∪ (inr '' c)` in `ParovicenkoSpace Y R`. -/
@[expose] def basicClop (R : SplittingRep Y) (c : Clopens Y) (F : Finset ℕ) :
    Set (ParovicenkoSpace Y R) :=
  (Sum.inl '' (R.rep c \ (F : Set ℕ))) ∪ (Sum.inr '' (c : Set Y))

/-- Topology on `ParovicenkoSpace Y R`: isolated points `Sum.inl n` together with the basic
neighbourhoods `basicClop R c F` around remainder points `Sum.inr y`. -/
instance instTopologicalSpace : TopologicalSpace (ParovicenkoSpace Y R) where
  IsOpen W := ∀ y : Y, Sum.inr y ∈ W →
    ∃ (c : Clopens Y) (F : Finset ℕ), y ∈ c ∧ basicClop R c F ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨⊤, ∅, trivial, subset_univ _⟩
  isOpen_inter := fun W₁ W₂ h₁ h₂ y ⟨hy₁, hy₂⟩ ↦ by
    classical
    obtain ⟨c₁, F₁, hyc₁, hsub₁⟩ := h₁ y hy₁
    obtain ⟨c₂, F₂, hyc₂, hsub₂⟩ := h₂ y hy₂
    let E : Finset ℕ := (R.rep_inf_sub c₁ c₂).toFinset
    refine ⟨c₁ ⊓ c₂, F₁ ∪ F₂ ∪ E, ⟨hyc₁, hyc₂⟩, fun z hz ↦ ?_⟩
    rcases hz with ⟨n, ⟨hnR, hnF⟩, rfl⟩ | ⟨y', ⟨hy'₁, hy'₂⟩, rfl⟩
    · have hnE : n ∉ E := fun h ↦ hnF (Finset.mem_union_right _ h)
      have hn12 : n ∈ R.rep c₁ ∩ R.rep c₂ := by
        by_contra hnot
        exact hnE ((Set.Finite.mem_toFinset _).2 ⟨hnR, hnot⟩)
      refine ⟨hsub₁ (Or.inl ⟨n, ⟨hn12.1, fun h ↦ hnF (Finset.mem_union_left _
          (Finset.mem_union_left _ h))⟩, rfl⟩),
        hsub₂ (Or.inl ⟨n, ⟨hn12.2, fun h ↦ hnF (Finset.mem_union_left _
          (Finset.mem_union_right _ h))⟩, rfl⟩)⟩
    · exact ⟨hsub₁ (Or.inr ⟨y', hy'₁, rfl⟩), hsub₂ (Or.inr ⟨y', hy'₂, rfl⟩)⟩
  isOpen_sUnion := fun 𝒲 h𝒲 y hy ↦ by
    rcases mem_sUnion.1 hy with ⟨W, hW𝒲, hyW⟩
    obtain ⟨c, F, hyc, hsub⟩ := h𝒲 W hW𝒲 y hyW
    exact ⟨c, F, hyc, hsub.trans (subset_sUnion_of_mem hW𝒲)⟩

/-- Characterization of open sets in `ParovicenkoSpace Y R`. -/
theorem isOpen_iff (W : Set (ParovicenkoSpace Y R)) :
    IsOpen W ↔ ∀ y : Y, Sum.inr y ∈ W →
      ∃ (c : Clopens Y) (F : Finset ℕ), y ∈ c ∧ basicClop R c F ⊆ W := Iff.rfl

/-- Every basic neighbourhood `basicClop R c F` is clopen in `ParovicenkoSpace Y R`. -/
theorem isClopen_basicClop (c : Clopens Y) (F : Finset ℕ) :
    IsClopen (basicClop R c F) := by
  classical
  refine ⟨isOpen_compl_iff.1 ?_, fun y hy ↦ ?_⟩
  · intro y hy
    have hyc : y ∈ cᶜ := fun hyc ↦ hy (Or.inr ⟨y, hyc, rfl⟩)
    have hEfin : (R.rep cᶜ ∩ R.rep c).Finite :=
      (R.rep_compl_sub c).subset fun n h ↦ ⟨h.1, not_not.2 h.2⟩
    let E : Finset ℕ := hEfin.toFinset
    refine ⟨cᶜ, E, hyc, fun z hz hmem ↦ ?_⟩
    rcases hz with ⟨n, ⟨hnRc, hnE⟩, rfl⟩ | ⟨y', hy'c, rfl⟩
    · rcases hmem with ⟨n', ⟨hn'R, _⟩, hEq⟩ | ⟨_, _, hEq⟩
      · have hEq' : n' = n := Sum.inl.inj hEq
        subst hEq'
        exact hnE ((Set.Finite.mem_toFinset _).2 ⟨hnRc, hn'R⟩)
      · exact Sum.inr_ne_inl hEq
    · rcases hmem with ⟨_, _, hEq⟩ | ⟨y'', hy''c, hEq⟩
      · exact Sum.inl_ne_inr hEq
      · exact hy'c (Sum.inr.inj hEq ▸ hy''c)
  · rcases hy with ⟨_, _, hEq⟩ | ⟨y', hy'c, hEq⟩
    · exact (Sum.inl_ne_inr hEq).elim
    · exact ⟨c, F, Sum.inr.inj hEq ▸ hy'c, Subset.rfl⟩

/-- Every isolated point `{Sum.inl n}` is clopen in `ParovicenkoSpace Y R`. -/
theorem isClopen_singleton_inl (n : ℕ) :
    IsClopen ({Sum.inl n} : Set (ParovicenkoSpace Y R)) := by
  refine ⟨isOpen_compl_iff.1 fun y _ ↦ ⟨⊤, {n}, trivial, fun z hz hEq ↦ ?_⟩,
    fun y hy ↦ (Sum.inr_ne_inl hy).elim⟩
  have hz' : z = Sum.inl n := mem_singleton_iff.1 hEq
  subst hz'
  rcases hz with ⟨m, ⟨_, hmF⟩, hEq'⟩ | ⟨_, _, hEq'⟩
  · exact hmF (Finset.mem_singleton.2 (Sum.inl.inj hEq'))
  · exact Sum.inr_ne_inl hEq'

/-- `ParovicenkoSpace Y R` is nonempty. -/
theorem nonempty : Nonempty (ParovicenkoSpace Y R) := ⟨Sum.inl 0⟩

/-- `ParovicenkoSpace Y R` is nontrivial. -/
theorem nontrivial : Nontrivial (ParovicenkoSpace Y R) :=
  ⟨⟨Sum.inl 0, Sum.inl 1, fun h ↦ Nat.zero_ne_one (Sum.inl.inj h)⟩⟩

/-- `ParovicenkoSpace Y R` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace (ParovicenkoSpace Y R) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := {W : Set (ParovicenkoSpace Y R) | IsClopen W}) (fun _ h ↦ h) ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro z W hzW hWo
  cases z with
  | inl n => exact ⟨{Sum.inl n}, isClopen_singleton_inl n, rfl, singleton_subset_iff.2 hzW⟩
  | inr y =>
    obtain ⟨c, F, hyc, hsub⟩ := hWo y hzW
    exact ⟨basicClop R c F, isClopen_basicClop c F, Or.inr ⟨y, hyc, rfl⟩, hsub⟩

/-- `ParovicenkoSpace Y R` is Hausdorff when `Y` is Hausdorff and zero-dimensional. -/
theorem t2Space [T2Space Y] [ZeroDimensionalSpace Y] : T2Space (ParovicenkoSpace Y R) where
  t2 z₁ z₂ hne := by
    cases z₁ with
    | inl n =>
      exact ⟨{Sum.inl n}, ({Sum.inl n} : Set (ParovicenkoSpace Y R))ᶜ,
        (isClopen_singleton_inl n).isOpen, (isClopen_singleton_inl n).isClosed.isOpen_compl,
        rfl, fun h ↦ hne (mem_singleton_iff.1 h).symm, disjoint_compl_right⟩
    | inr y₁ =>
      cases z₂ with
      | inl n =>
        exact ⟨({Sum.inl n} : Set (ParovicenkoSpace Y R))ᶜ, {Sum.inl n},
          (isClopen_singleton_inl n).isClosed.isOpen_compl, (isClopen_singleton_inl n).isOpen,
          fun h ↦ hne (mem_singleton_iff.1 h), rfl, disjoint_compl_left⟩
      | inr y₂ =>
        have hyne : y₁ ≠ y₂ := fun h ↦ hne (congrArg Sum.inr h)
        obtain ⟨C, hCclop, hy₁C, hy₂C⟩ :=
          exists_isClopen_mem_of_isOpen (isClosed_singleton (x := y₂)).isOpen_compl hyne
        let c : Clopens Y := ⟨C, hCclop⟩
        refine ⟨basicClop R c ∅, (basicClop R c ∅)ᶜ, (isClopen_basicClop c ∅).isOpen,
          (isClopen_basicClop c ∅).isClosed.isOpen_compl, Or.inr ⟨y₁, hy₁C, rfl⟩, ?_,
          disjoint_compl_right⟩
        rintro (⟨_, _, hEq⟩ | ⟨y', hy'C, hEq⟩)
        · exact Sum.inl_ne_inr hEq
        · exact hy₂C (Sum.inr.inj hEq ▸ hy'C) rfl

/-- `ParovicenkoSpace Y R` is compact when `Y` is compact. -/
theorem compactSpace [CompactSpace Y] : CompactSpace (ParovicenkoSpace Y R) := by
  classical
  refine isCompact_univ_iff.1 (isCompact_iff_finite_subcover.2 fun {ι} W hWo hcov ↦ ?_)
  have hpick : ∀ y : Y, ∃ (i : ι) (c : Clopens Y) (F : Finset ℕ),
      y ∈ c ∧ basicClop R c F ⊆ W i := fun y ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (Sum.inr y)))
    obtain ⟨c, F, hyc, hsub⟩ := hWo i y hi
    exact ⟨i, c, F, hyc, hsub⟩
  choose iy cy Fy hycy hsuby using hpick
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun y : Y ↦ (cy y : Set Y))
    (fun y ↦ (cy y).isClopen.isOpen) (fun y _ ↦ mem_iUnion.2 ⟨y, hycy y⟩)
  have hsup : (t.image cy).sup id = ⊤ := by
    ext y
    change y ∈ ((t.image cy).sup id : Clopens Y) ↔ True
    simp only [iff_true]
    obtain ⟨y₀, hy₀t, hyy₀⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    exact (Finset.le_sup (f := id) (Finset.mem_image_of_mem cy hy₀t) : cy y₀ ≤ (t.image cy).sup id)
      hyy₀
  have hrem_fin : (Set.univ \ ⋃ y ∈ t, (R.rep (cy y) \ (Fy y : Set ℕ))).Finite := by
    have h1 : (Set.univ \ ⋃ c ∈ t.image cy, R.rep c).Finite := by
      have hsup_sub := R.rep_finset_sup_sub (t.image cy)
      rw [hsup] at hsup_sub
      exact (R.rep_top.union hsup_sub).subset fun n ⟨_, hnot⟩ ↦ by
        by_cases hm : n ∈ R.rep ⊤
        · exact Or.inr ⟨hm, hnot⟩
        · exact Or.inl hm
    have h2 : (⋃ y ∈ t, (Fy y : Set ℕ)).Finite :=
      t.finite_toSet.biUnion fun y _ ↦ (Fy y).finite_toSet
    refine (h1.union h2).subset fun n ⟨_, hnot⟩ ↦ ?_
    by_cases hF : n ∈ ⋃ y ∈ t, (Fy y : Set ℕ)
    · exact Or.inr hF
    · left
      refine ⟨trivial, fun hmem ↦ ?_⟩
      obtain ⟨c, hc, hnc⟩ := mem_iUnion₂.1 hmem
      rcases Finset.mem_image.1 hc with ⟨y, hyt, rfl⟩
      exact hnot (mem_iUnion₂.2 ⟨y, hyt, hnc, fun hnFy ↦ hF (mem_iUnion₂.2 ⟨y, hyt, hnFy⟩)⟩)
  have hpickN : ∀ n : ℕ, ∃ i : ι, Sum.inl n ∈ W i := fun n ↦
    mem_iUnion.1 (hcov (mem_univ (Sum.inl n)))
  choose inat hinat using hpickN
  refine ⟨t.image iy ∪ hrem_fin.toFinset.image inat, fun z _ ↦ ?_⟩
  cases z with
  | inr y =>
    obtain ⟨y₀, hy₀t, hyy₀⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    exact mem_iUnion₂.2 ⟨iy y₀, Finset.mem_union_left _ (Finset.mem_image_of_mem iy hy₀t),
      hsuby y₀ (Or.inr ⟨y, hyy₀, rfl⟩)⟩
  | inl n =>
    by_cases hcovn : n ∈ ⋃ y ∈ t, (R.rep (cy y) \ (Fy y : Set ℕ))
    · obtain ⟨y₀, hy₀t, hny₀⟩ := mem_iUnion₂.1 hcovn
      exact mem_iUnion₂.2 ⟨iy y₀, Finset.mem_union_left _ (Finset.mem_image_of_mem iy hy₀t),
        hsuby y₀ (Or.inl ⟨n, hny₀, rfl⟩)⟩
    · have hmem : n ∈ hrem_fin.toFinset := (Set.Finite.mem_toFinset _).2 ⟨trivial, hcovn⟩
      exact mem_iUnion₂.2 ⟨inat n, Finset.mem_union_right _ (Finset.mem_image_of_mem inat hmem),
        hinat n⟩

/-- `ParovicenkoSpace Y R` is separable (with dense copy of `ℕ`). -/
theorem separableSpace : SeparableSpace (ParovicenkoSpace Y R) := by
  refine ⟨⟨range Sum.inl, countable_range _, dense_iff_inter_open.2 fun W hWo ⟨z, hzW⟩ ↦ ?_⟩⟩
  cases z with
  | inl n => exact ⟨Sum.inl n, hzW, mem_range_self n⟩
  | inr y =>
    obtain ⟨c, F, hyc, hsub⟩ := hWo y hzW
    have hcne : c ≠ ⊥ := fun h ↦ by rw [h] at hyc; exact hyc
    obtain ⟨n, hnR, hnF⟩ := ((R.faithful c hcne).sdiff F.finite_toSet).nonempty
    exact ⟨Sum.inl n, hsub (Or.inl ⟨n, ⟨hnR, hnF⟩, rfl⟩), mem_range_self n⟩

/-- `ParovicenkoSpace Y R` satisfies the countable chain condition. -/
theorem ccc :
    ∀ ℱ : Set (Set (ParovicenkoSpace Y R)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable :=
  have := separableSpace (R := R)
  countableChainCondition_of_separableSpace

/-- `ParovicenkoSpace Y R` has weight at most `𝔠` when `Y` is compact with weight at most `𝔠`. -/
theorem weightAtMostContinuum [CompactSpace Y] [hw : WeightAtMostContinuum Y] :
    WeightAtMostContinuum (ParovicenkoSpace Y R) := by
  have hclop : #(Clopens Y) ≤ 𝔠 :=
    ClopenPatterns.cardinal_clopens_le Cardinal.aleph0_le_continuum hw.out
  let B₁ : Set (Set (ParovicenkoSpace Y R)) := range fun n : ℕ ↦ {Sum.inl n}
  let B₂ : Set (Set (ParovicenkoSpace Y R)) :=
    range fun p : Clopens Y × Finset ℕ ↦ basicClop R p.1 p.2
  refine ⟨⟨B₁ ∪ B₂, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · rintro W (⟨n, rfl⟩ | ⟨⟨c, F⟩, rfl⟩)
    · exact (isClopen_singleton_inl n).isOpen
    · exact (isClopen_basicClop c F).isOpen
  · intro z W hzW hWo
    cases z with
    | inl n => exact ⟨{Sum.inl n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.2 hzW⟩
    | inr y =>
      obtain ⟨c, F, hyc, hsub⟩ := hWo y hzW
      exact ⟨basicClop R c F, Or.inr ⟨(c, F), rfl⟩, Or.inr ⟨y, hyc, rfl⟩, hsub⟩
  · have hB₁ : #B₁ ≤ 𝔠 := Cardinal.mk_range_le.trans (by simp [Cardinal.aleph0_le_continuum])
    have hB₂ : #B₂ ≤ 𝔠 := by
      have hfin : #(Finset ℕ) ≤ 𝔠 :=
        Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum
      calc #B₂ ≤ #(Clopens Y × Finset ℕ) := Cardinal.mk_range_le
        _ = #(Clopens Y) * #(Finset ℕ) := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hclop hfin
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    exact (Cardinal.mk_union_le B₁ B₂).trans ((add_le_add hB₁ hB₂).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_le_continuum))

/-- The remainder inclusion `Y → ParovicenkoSpace Y R`. -/
@[expose] def inr (R : SplittingRep Y) (y : Y) : ParovicenkoSpace Y R := Sum.inr y

/-- The remainder inclusion `inr R : Y → ParovicenkoSpace Y R` is injective. -/
theorem inr_injective (R : SplittingRep Y) : Injective (inr R) := Sum.inr_injective

/-- The remainder inclusion `inr R : Y → ParovicenkoSpace Y R` is continuous. -/
theorem continuous_inr (R : SplittingRep Y) : Continuous (inr R) := by
  rw [continuous_def]
  intro W hWo
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨c, F, hyc, hsub⟩ := hWo y hy
  exact ⟨(c : Set Y), fun y' hy' ↦ hsub (Or.inr ⟨y', hy', rfl⟩), c.isClopen.isOpen, hyc⟩

/-- The remainder inclusion `inr R : Y → ParovicenkoSpace Y R` is a closed embedding. -/
theorem isClosedEmbedding_inr [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    (R : SplittingRep Y) : IsClosedEmbedding (inr R) :=
  have := t2Space (R := R)
  (continuous_inr R).isClosedEmbedding (inr_injective R)

/-- `ParovicenkoSpace Y R` is countably tight whenever the remainder `Y` is countably tight. -/
theorem countablyTightSpace [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    [hY : CountablyTightSpace Y] : CountablyTightSpace (ParovicenkoSpace Y R) where
  out A z hz := by
    cases z with
    | inl n =>
      have hmem : Sum.inl n ∈ A := by
        obtain ⟨q, hq, hqA⟩ :=
          mem_closure_iff.1 hz {Sum.inl n} (isClopen_singleton_inl n).isOpen rfl
        exact mem_singleton_iff.1 hq ▸ hqA
      exact ⟨{Sum.inl n}, singleton_subset_iff.2 hmem, countable_singleton _, subset_closure rfl⟩
    | inr y =>
      have hsplit : A = (A ∩ range (Sum.inl : ℕ → ParovicenkoSpace Y R)) ∪
          (A ∩ range (inr R)) := by
        apply Subset.antisymm
        · intro q hq
          cases q with
          | inl n => exact Or.inl ⟨hq, n, rfl⟩
          | inr y' => exact Or.inr ⟨hq, y', rfl⟩
        · exact union_subset inter_subset_left inter_subset_left
      rw [hsplit, closure_union] at hz
      rcases hz with hzL | hzR
      · exact ⟨A ∩ range (Sum.inl : ℕ → ParovicenkoSpace Y R), inter_subset_left,
          (countable_range _).mono inter_subset_right, hzL⟩
      · have hycl : y ∈ closure (inr R ⁻¹' A) := by
          rw [mem_closure_iff]
          intro U hUo hyU
          rw [(isClosedEmbedding_inr R).isEmbedding.isInducing.isOpen_iff] at hUo
          obtain ⟨V, hVo, rfl⟩ := hUo
          obtain ⟨q, hqV, hqA, ⟨y', rfl⟩⟩ := mem_closure_iff.1 hzR V hVo hyU
          exact ⟨y', hqV, hqA⟩
        obtain ⟨C, hCsub, hCcnt, hyC⟩ := hY.out (inr R ⁻¹' A) y hycl
        exact ⟨inr R '' C, (image_mono hCsub).trans (image_preimage_subset _ _), hCcnt.image _,
          image_closure_subset_closure_image (continuous_inr R) (mem_image_of_mem _ hyC)⟩

/-- `ParovicenkoSpace Y R` has no nontrivial convergent sequence whenever `Y` has none. -/
theorem not_hasNontrivialConvergentSequence [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (ParovicenkoSpace Y R) := by
  classical
  rintro ⟨f, z, hfinj, hftend⟩
  cases z with
  | inl n =>
    obtain ⟨N, hN⟩ := eventually_atTop.1
      ((tendsto_nhds.1 hftend) {Sum.inl n} (isClopen_singleton_inl n).isOpen rfl)
    have h1 : f N = Sum.inl n := mem_singleton_iff.1 (hN N le_rfl)
    have h2 : f (N + 1) = Sum.inl n := mem_singleton_iff.1 (hN (N + 1) (Nat.le_succ N))
    exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (h1.trans h2.symm))
  | inr y =>
    let I : Set ℕ := {k : ℕ | f k ∈ range (inr R)}
    by_cases hIinf : I.Infinite
    · let φ : ℕ → ℕ := Nat.nth (· ∈ I)
      have hφ_mono : StrictMono φ := Nat.nth_strictMono hIinf
      have hφ_mem : ∀ k, ∃ y' : Y, inr R y' = f (φ k) := Nat.nth_mem_of_infinite hIinf
      choose g hg using hφ_mem
      have hginj : Injective g := fun i j hij ↦
        hφ_mono.injective (hfinj ((hg i).symm.trans (congrArg (inr R) hij |>.trans (hg j))))
      have hgtend : Tendsto g atTop (𝓝 y) := by
        rw [(isClosedEmbedding_inr R).isEmbedding.tendsto_nhds_iff]
        have hEq : (inr R ∘ g) = f ∘ φ := funext hg
        rw [hEq]
        exact hftend.comp hφ_mono.tendsto_atTop
      exact hY ⟨⟨g, y, hginj, hgtend⟩⟩
    · rw [Set.not_infinite] at hIinf
      let A : Set ℕ := (Sum.inl : ℕ → ParovicenkoSpace Y R) ⁻¹' range f
      have hAinf : A.Infinite := by
        intro hAfin
        have hrf : (range f).Finite := by
          have hsub : range f ⊆ ((Sum.inl : ℕ → ParovicenkoSpace Y R) '' A) ∪ (f '' I) := by
            rintro _ ⟨k, rfl⟩
            cases hf : f k with
            | inl n => exact Or.inl ⟨n, ⟨k, hf⟩, rfl⟩
            | inr y' => exact Or.inr ⟨k, ⟨y', hf.symm⟩, hf⟩
          exact ((hAfin.image _).union (hIinf.image _)).subset hsub
        exact (infinite_range_of_injective hfinj) hrf
      obtain ⟨c, h1, h2⟩ := R.splits A hAinf
      let W : Set (ParovicenkoSpace Y R) := basicClop R c ∅
      have hWclop : IsClopen W := isClopen_basicClop c ∅
      by_cases hyW : Sum.inr y ∈ W
      · obtain ⟨N, hN⟩ := eventually_atTop.1 ((tendsto_nhds.1 hftend) W hWclop.isOpen hyW)
        have hsub : A \ R.rep c ⊆ Sum.inl ⁻¹' (f '' Iio N) := by
          rintro n ⟨⟨k, hfk⟩, hnR⟩
          refine ⟨k, ?_, hfk⟩
          by_contra hge
          have hWmem : Sum.inl n ∈ W := hfk ▸ hN k (le_of_not_gt hge)
          rcases hWmem with ⟨m, ⟨hmR, _⟩, hEq⟩ | ⟨_, _, hEq⟩
          · exact hnR (Sum.inl.inj hEq ▸ hmR)
          · exact Sum.inr_ne_inl hEq
        exact h2 (((finite_lt_nat N).image f).preimage Sum.inl_injective.injOn |>.subset hsub)
      · obtain ⟨N, hN⟩ := eventually_atTop.1
          ((tendsto_nhds.1 hftend) Wᶜ hWclop.isClosed.isOpen_compl hyW)
        have hsub : A ∩ R.rep c ⊆ Sum.inl ⁻¹' (f '' Iio N) := by
          rintro n ⟨⟨k, hfk⟩, hnR⟩
          refine ⟨k, ?_, hfk⟩
          by_contra hge
          have hWnot : Sum.inl n ∉ W := hfk ▸ hN k (le_of_not_gt hge)
          exact hWnot (Or.inl ⟨n, ⟨hnR, Finset.notMem_empty n⟩, rfl⟩)
        exact h1 (((finite_lt_nat N).image f).preimage Sum.inl_injective.injOn |>.subset hsub)

/-- For any infinite `A : Set ℕ`, the remainder clopen
`{u : Ultrafilter ℕ | A ∈ u ∧ u ∉ range pure}` is closed and infinite in `Ultrafilter ℕ`. -/
private theorem isClosed_and_infinite_remClopen {A : Set ℕ} (hA : A.Infinite) :
    IsClosed {u : Ultrafilter ℕ | A ∈ u ∧ u ∉ range (pure : ℕ → Ultrafilter ℕ)} ∧
    ({u : Ultrafilter ℕ | A ∈ u ∧ u ∉ range (pure : ℕ → Ultrafilter ℕ)}).Infinite := by
  have hcl : IsClosed {u : Ultrafilter ℕ | A ∈ u ∧ u ∉ range (pure : ℕ → Ultrafilter ℕ)} :=
    (ultrafilter_isClosed_basic A).inter StoneCechRemainder.isOpen_range_pure.isClosed_compl
  refine ⟨hcl, fun hfin ↦ ?_⟩
  let φ : ℕ → ℕ := Nat.nth (· ∈ A)
  have hφ_inj : Injective φ := (Nat.nth_strictMono hA).injective
  have hφ_mem : ∀ k, φ k ∈ A := Nat.nth_mem_of_infinite hA
  let B : ℕ → Set ℕ := fun n ↦ range fun k : ℕ ↦ φ (Nat.pair n k)
  have hBinf : ∀ n, (B n).Infinite := fun n ↦
    infinite_range_of_injective (hφ_inj.comp fun _ _ h ↦ (Nat.pair_eq_pair.1 h).2)
  have hBsub : ∀ n, B n ⊆ A := fun n _ ⟨k, hk⟩ ↦ hk ▸ hφ_mem _
  have hBdisj : Pairwise fun m n ↦ Disjoint (B m) (B n) := fun m n hmn ↦ by
    change Disjoint (B m) (B n)
    rw [disjoint_left]
    rintro _ ⟨k₁, rfl⟩ ⟨k₂, hEq⟩
    exact hmn (Nat.pair_eq_pair.1 (hφ_inj hEq)).1.symm
  have hpick : ∀ n : ℕ, ∃ u : Ultrafilter ℕ,
      B n ∈ u ∧ u ∉ range (pure : ℕ → Ultrafilter ℕ) := fun n ↦ by
    obtain ⟨p, hp⟩ := (StoneCechRemainder.basic_nonempty_iff (B n)).2 (hBinf n)
    exact ⟨p.val, hp, (StoneCechRemainder.not_mem_range_pure_iff_le_cofinite p.val).2 p.property⟩
  choose u huB huRem using hpick
  have hu_inj : Injective u := fun m n hEq ↦ by
    by_contra hmn
    have hemp : (∅ : Set ℕ) ∈ u m := by
      rw [← (hBdisj hmn).inter_eq]
      exact inter_mem (huB m) (hEq ▸ huB n)
    exact Ultrafilter.empty_notMem hemp
  exact (infinite_range_of_injective hu_inj)
    (hfin.subset (by rintro _ ⟨n, rfl⟩; exact ⟨mem_of_superset (huB n) (hBsub n), huRem n⟩))

/-- `ParovicenkoSpace Y R` contains no copy of `βℕ` whenever `Y` contains no copy of `βℕ`. -/
theorem not_containsBetaNat [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    (hY : ¬ContainsBetaNat Y) : ¬ContainsBetaNat (ParovicenkoSpace Y R) := by
  classical
  rintro ⟨e, he⟩
  let D : Set (Ultrafilter ℕ) := e ⁻¹' range Sum.inl
  have hDcnt : D.Countable := (countable_range _).preimage he.injective
  let U : (ℕ → Bool) → Set (Ultrafilter ℕ) := fun g ↦
    {u : Ultrafilter ℕ | range (StoneCechNaturals.branchCode g) ∈ u ∧
      u ∉ range (pure : ℕ → Ultrafilter ℕ)}
  have hUdisj : Pairwise fun g₁ g₂ ↦ Disjoint (U g₁) (U g₂) := fun g₁ g₂ hne ↦ by
    change Disjoint (U g₁) (U g₂)
    rw [disjoint_left]
    intro u hu1 hu2
    have hfin := StoneCechNaturals.finite_range_branchCode_inter hne
    have hle : (u : Filter ℕ) ≤ cofinite :=
      (StoneCechRemainder.not_mem_range_pure_iff_le_cofinite u).1 hu1.2
    exact StoneCechRemainder.infinite_of_mem hle (inter_mem hu1.1 hu2.1) hfin
  have hmiss : ∃ g : ℕ → Bool, Disjoint (U g) D := by
    by_contra hall
    push Not at hall
    have hpick : ∀ g : ℕ → Bool, ∃ u ∈ U g, u ∈ D := fun g ↦
      Set.not_disjoint_iff.1 (hall g)
    choose ug hugU hugD using hpick
    have hinj : Injective (fun g : ℕ → Bool ↦ (⟨ug g, hugD g⟩ : D)) := fun g₁ g₂ hEq ↦ by
      by_contra hne
      have hEq' : ug g₁ = ug g₂ := congrArg Subtype.val hEq
      exact disjoint_left.1 (hUdisj hne) (hugU g₁) (hEq' ▸ hugU g₂)
    have hle : 𝔠 ≤ ℵ₀ := by
      have : Countable D := hDcnt.to_subtype
      calc 𝔠 = #(ℕ → Bool) := by simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool,
          Nat.cast_ofNat, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
          Cardinal.two_power_aleph0]
        _ ≤ #D := Cardinal.mk_le_of_injective hinj
        _ ≤ ℵ₀ := Cardinal.mk_le_aleph0
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨g, hgdisj⟩ := hmiss
  have hAinf : (range (StoneCechNaturals.branchCode g)).Infinite :=
    infinite_range_of_injective (StoneCechNaturals.branchCode_injective g)
  obtain ⟨hUcl, hUinf⟩ := isClosed_and_infinite_remClopen hAinf
  obtain ⟨φ, hφ⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hUinf hUcl
  have hmem : ∀ u : Ultrafilter ℕ, ∃ y : Y, inr R y = e (φ u).val := fun u ↦ by
    cases heu : e (φ u).val with
    | inl n => exact (disjoint_left.1 hgdisj (φ u).property ⟨n, heu.symm⟩).elim
    | inr y => exact ⟨y, rfl⟩
  choose ψ hψ using hmem
  have hcomp : inr R ∘ ψ = e ∘ Subtype.val ∘ φ := funext hψ
  have hemb : IsEmbedding ψ := by
    refine (isClosedEmbedding_inr R).isEmbedding.of_comp_iff.1 ?_
    rw [hcomp]
    exact he.comp (IsEmbedding.subtypeVal.comp hφ.isEmbedding)
  exact hY ⟨⟨ψ, hemb⟩⟩

/-- Under `CH`, if `Y` fails `ccc`, then `ParovicenkoSpace Y R` is not completely normal (via
Jones's lemma on an uncountable discrete subspace of `Y`). -/
theorem not_completelyNormalSpace_of_not_ccc [CompactSpace Y] [T2Space Y] [ZeroDimensionalSpace Y]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (hY : ¬∀ ℱ : Set (Set Y), (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id →
      ℱ.Countable) :
    ¬CompletelyNormalSpace (ParovicenkoSpace Y R) := by
  classical
  intro hCN
  have : SeparableSpace (ParovicenkoSpace Y R) := separableSpace
  have hex : ∃ ℱ : Set (Set Y), (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) ∧
      ℱ.PairwiseDisjoint id ∧ ¬ℱ.Countable := by
    by_contra hall
    push Not at hall
    exact hY hall
  obtain ⟨ℱ, hℱo, hℱd, hℱunc⟩ := hex
  choose y hy using fun s : ℱ ↦ (hℱo s.val s.property).2
  have hy_inj : Injective y := fun s₁ s₂ hEq ↦ by
    by_contra hne
    have hne' : s₁.val ≠ s₂.val := fun h ↦ hne (Subtype.ext h)
    exact disjoint_left.1 (hℱd s₁.property s₂.property hne') (hy s₁) (hEq ▸ hy s₂)
  let S : Set (ParovicenkoSpace Y R) := range fun s : ℱ ↦ inr R (y s)
  have hSdisc : DiscreteTopology S := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, s, rfl⟩
    rw [isOpen_induced_iff]
    obtain ⟨U, hUo, hUeq⟩ := (isClosedEmbedding_inr R).isEmbedding.isInducing.isOpen_iff.1
      (hℱo s.val s.property).1
    refine ⟨U, hUo, ?_⟩
    ext ⟨_, t, rfl⟩
    simp only [mem_singleton_iff]
    constructor
    · intro htU
      have hty : y t ∈ s.val := by rw [← hUeq]; exact htU
      by_contra hne
      have hts : t.val ≠ s.val := fun h ↦
        hne (Subtype.ext (congrArg (inr R) (congrArg y (Subtype.ext h))))
      exact disjoint_left.1 (hℱd t.property s.property hts) (hy t) hty
    · intro hEq
      have hyt : y t = y s := inr_injective R (congrArg Subtype.val hEq)
      have hmem : y t ∈ s.val := hyt ▸ hy s
      change inr R (y t) ∈ U
      rwa [← hUeq] at hmem
  have hle : (2 : Cardinal.{0}) ^ #S ≤ 𝔠 := two_pow_mk_le_continuum_of_completelyNormalSpace
  have hSge : ℵ₁ ≤ #S := by
    have hℱge : ℵ₁ ≤ #ℱ := by
      rw [Cardinal.aleph_one_le_iff]
      by_contra hle'
      exact hℱunc (Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 (le_of_not_gt hle')))
    exact hℱge.trans (Cardinal.mk_le_of_injective (f := fun s : ℱ ↦ (⟨inr R (y s), ⟨s, rfl⟩⟩ : S))
      fun _ _ h ↦ hy_inj (inr_injective R (congrArg Subtype.val h)))
  have h2 : (2 : Cardinal.{0}) ^ ℵ₁ ≤ ℵ₁ := by
    rw [hCH] at hle
    exact (Cardinal.power_le_power_left (by norm_num) hSge).trans hle
  exact (Cardinal.cantor ℵ₁).not_ge h2

/-- Diagonalization proof in ZFC: `PointedCone (ParovicenkoSpace X R) Y y₀` contains no copy of
`βℕ` whenever neither `Y` nor `X × Y` contains a copy of `βℕ`. -/
theorem not_containsBetaNat_pointedCone {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] [CompactSpace Z] [T2Space Z]
    {R : SplittingRep X} {y₀ : Z}
    (hZ : ¬ContainsBetaNat Z) (hXZ : ¬ContainsBetaNat (X × Z)) :
    ¬ContainsBetaNat (PointedCone (ParovicenkoSpace X R) Z y₀) := by
  classical
  have : CompactSpace (ParovicenkoSpace X R) := compactSpace
  have : T2Space (ParovicenkoSpace X R) := t2Space
  have : T2Space (PointedCone (ParovicenkoSpace X R) Z y₀) := PointedCone.t2Space
  rintro ⟨e, he⟩
  let Rem : Set (Ultrafilter ℕ) := (range (pure : ℕ → Ultrafilter ℕ))ᶜ
  let star : Set ℕ → Set (Ultrafilter ℕ) := fun A ↦ {u | A ∈ u ∧ u ∈ Rem}
  -- Step 1: Pick infinite `A₀` whose remainder misses `e ⁻¹' {apex}`.
  have hA₀_ex : ∃ A₀ : Set ℕ, A₀.Infinite ∧ Disjoint (star A₀) (e ⁻¹' {PointedCone.apex}) := by
    let E₀ : Set ℕ := range fun k : ℕ ↦ 2 * k
    let E₁ : Set ℕ := range fun k : ℕ ↦ 2 * k + 1
    have hE₀inf : E₀.Infinite := infinite_range_of_injective fun _ _ h ↦ by omega
    have hE₁inf : E₁.Infinite := infinite_range_of_injective fun _ _ h ↦ by omega
    have hdisj : Disjoint (star E₀) (star E₁) := by
      rw [disjoint_left]
      intro u hu0 hu1
      have hemp : (∅ : Set ℕ) ∈ u := by
        have hEq : E₀ ∩ E₁ = ∅ := by
          ext n; simp only [E₀, E₁, mem_inter_iff, mem_range, mem_empty_iff_false, iff_false]
          rintro ⟨⟨i, rfl⟩, ⟨j, h⟩⟩; omega
        rw [← hEq]; exact inter_mem hu0.1 hu1.1
      exact Ultrafilter.empty_notMem hemp
    by_cases h0 : Disjoint (star E₀) (e ⁻¹' {PointedCone.apex})
    · exact ⟨E₀, hE₀inf, h0⟩
    · refine ⟨E₁, hE₁inf, disjoint_left.2 fun u hu1 huap ↦ ?_⟩
      obtain ⟨v, hv0, hvap⟩ := Set.not_disjoint_iff.1 h0
      have huv : u = v := he.injective (huap.trans hvap.symm)
      exact disjoint_left.1 hdisj hv0 (huv ▸ hu1)
  obtain ⟨A₀, hA₀inf, hA₀disj⟩ := hA₀_ex
  -- Step 2: Each fiber `fib n : Z → PointedCone` is a closed embedding, so `e ⁻¹' range (fib n)`
  -- contains no `star A` for infinite `A`.
  let fib (n : ℕ) : Z → PointedCone (ParovicenkoSpace X R) Z y₀ :=
    fun z ↦ PointedCone.quot (Sum.inl n, z)
  have hfib_emb : ∀ n : ℕ, IsClosedEmbedding (fib n) := fun n ↦
    (PointedCone.continuous_quot.comp (continuous_const.prodMk continuous_id)).isClosedEmbedding
      fun z₁ z₂ h ↦ by
        have h1 : PointedCone.projY (fib n z₁) = PointedCone.projY (fib n z₂) :=
          congrArg PointedCone.projY h
        have hpr : ∀ z : Z, PointedCone.projY (fib n z) = z := fun z ↦ by
          dsimp only [fib, PointedCone.quot]
          split_ifs with hz
          · exact hz.symm
          · rfl
        exact (hpr z₁).symm.trans (h1.trans (hpr z₂))
  have hstep : ∀ (n : ℕ) (A : Set ℕ), A.Infinite →
      ∃ A' : Set ℕ, A'.Infinite ∧ A' ⊆ A ∧ Disjoint (star A') (e ⁻¹' range (fib n)) := by
    intro n A hAinf
    have hnotSub : ¬star A ⊆ e ⁻¹' range (fib n) := by
      intro hsub
      obtain ⟨hAcl, hAstar_inf⟩ := isClosed_and_infinite_remClopen hAinf
      obtain ⟨φ, hφ⟩ :=
        StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hAstar_inf hAcl
      have hmem : ∀ u : Ultrafilter ℕ, ∃ z : Z, fib n z = e (φ u).val := fun u ↦
        hsub (φ u).property
      choose ψ hψ using hmem
      have hcomp : fib n ∘ ψ = e ∘ Subtype.val ∘ φ := funext hψ
      have hemb : IsEmbedding ψ := by
        refine (hfib_emb n).isEmbedding.of_comp_iff.1 ?_
        rw [hcomp]
        exact he.comp (IsEmbedding.subtypeVal.comp hφ.isEmbedding)
      exact hZ ⟨⟨ψ, hemb⟩⟩
    obtain ⟨u, huA, huNot⟩ := not_subset.1 hnotSub
    have hopen : IsOpen (e ⁻¹' range (fib n))ᶜ :=
      ((hfib_emb n).isClosed_range.preimage he.continuous).isOpen_compl
    obtain ⟨_, ⟨C, rfl⟩, huC, hCsub⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hopen.mem_nhds huNot)
    have hAC_mem : A ∩ C ∈ u := inter_mem huA.1 huC
    have hAC_inf : (A ∩ C).Infinite :=
      StoneCechRemainder.infinite_of_mem
        ((StoneCechRemainder.not_mem_range_pure_iff_le_cofinite u).1 huA.2) hAC_mem
    refine ⟨A ∩ C, hAC_inf, inter_subset_left, disjoint_left.2 fun v hv hvf ↦ ?_⟩
    exact hCsub (mem_of_superset hv.1 inter_subset_right) hvf
  -- Step 3: Recursively build decreasing `A : ℕ → Set ℕ` avoiding `apex` and every `fib n`.
  let Aseq : ℕ → {A : Set ℕ // A.Infinite} :=
    Nat.rec ⟨A₀, hA₀inf⟩ fun n prev ↦
      let h := hstep n prev.val prev.property
      ⟨Classical.choose h, (Classical.choose_spec h).1⟩
  have hAseq_step : ∀ n : ℕ, (Aseq (n + 1)).val ⊆ (Aseq n).val ∧
      Disjoint (star (Aseq (n + 1)).val) (e ⁻¹' range (fib n)) := fun n ↦
    ⟨(Classical.choose_spec (hstep n (Aseq n).val (Aseq n).property)).2.1,
     (Classical.choose_spec (hstep n (Aseq n).val (Aseq n).property)).2.2⟩
  have hAseq_anti : Antitone (fun n ↦ (Aseq n).val) :=
    antitone_nat_of_succ_le fun n ↦ (hAseq_step n).1
  have hinter_inf : ∀ n : ℕ, (⋂ k ≤ n, (Aseq k).val).Infinite := fun n ↦
    (Aseq n).property.mono fun m hm ↦ mem_iInter₂.2 fun k hk ↦ hAseq_anti hk hm
  obtain ⟨B, hBinf, hBA⟩ := exists_infinite_forall_almostSubset_of_nat hinter_inf
  obtain ⟨hBcl, hBstar_inf⟩ := isClosed_and_infinite_remClopen hBinf
  obtain ⟨φ, hφ⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hBstar_inf hBcl
  -- Step 4: Every `u ∈ star B` maps into `of '' (range Sum.inr ×ˢ univ) ≅ X × {z // z ≠ y₀}`.
  let j : X × {z : Z // z ≠ y₀} → PointedCone (ParovicenkoSpace X R) Z y₀ :=
    fun p ↦ PointedCone.of (inr R p.1, p.2)
  have hj_emb : IsEmbedding j :=
    PointedCone.isOpenEmbedding_of.isEmbedding.comp
      ((isClosedEmbedding_inr R).isEmbedding.prodMap IsEmbedding.id)
  have hmemJ : ∀ u : Ultrafilter ℕ, ∃ p : X × {z : Z // z ≠ y₀}, j p = e (φ u).val := fun u ↦ by
    have hle : ((φ u).val : Filter ℕ) ≤ cofinite :=
      (StoneCechRemainder.not_mem_range_pure_iff_le_cofinite (φ u).val).1 (φ u).property.2
    have hmemA : ∀ n : ℕ, (φ u).val ∈ star (Aseq n).val := fun n ↦
      ⟨StoneCechRemainder.mem_of_almostSubset hle (φ u).property.1 (hBA n), (φ u).property.2⟩
    cases heu : e (φ u).val with
    | none =>
      exact (disjoint_left.1 hA₀disj (hmemA 0)
        (by change e (φ u).val = PointedCone.apex; exact heu)).elim
    | some q =>
      rcases q with ⟨k, z⟩
      cases k with
      | inl n =>
        exfalso
        refine disjoint_left.1 (hAseq_step n).2 (hmemA (n + 1)) ⟨z.val, ?_⟩
        dsimp only [fib, PointedCone.quot]
        rw [dite_eq_right_of_eq_false (eq_false z.property)]
        exact heu.symm
      | inr x => exact ⟨(x, z), rfl⟩
  choose ψ hψ using hmemJ
  have hcomp : j ∘ ψ = e ∘ Subtype.val ∘ φ := funext hψ
  have hψ_emb : IsEmbedding ψ := by
    refine hj_emb.of_comp_iff.1 ?_
    rw [hcomp]
    exact he.comp (IsEmbedding.subtypeVal.comp hφ.isEmbedding)
  exact hXZ ⟨⟨Prod.map id Subtype.val ∘ ψ,
    (IsEmbedding.id.prodMap IsEmbedding.subtypeVal).comp hψ_emb⟩⟩

end ParovicenkoSpace

/-- Under `CH`, the nowhere-constant Parovičenko compactification `ParovicenkoEfimov Y hNoG hCH`
of a compact Hausdorff zero-dimensional nonempty `Y : Type` with weight `≤ 𝔠` and
`NoGDeltaPoints Y`. -/
def ParovicenkoEfimov (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [ZeroDimensionalSpace Y] [Nonempty Y] [WeightAtMostContinuum Y]
    (hNoG : NoGDeltaPoints Y) (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type :=
  ParovicenkoSpace Y (Classical.choice (exists_splittingRep hNoG hCH))

/-! ### Part 2 Instantiations under `◇` (Bucket 04b #12, #13) -/

section ParovicenkoSpaces

open OrdinalCombinatorics

/-! #### Space 2.1: `FedorchukParovicenkoZd` (Bucket 04b #13) -/

namespace FedorchukParovicenkoZd

/-- Fixed splitting representation for `FedorchukZdStalkDupPart.Space h`. -/
private def chosenRep (h : Diamond) : SplittingRep (FedorchukZdStalkDupPart.Space h) :=
  Classical.choice (exists_splittingRep (FedorchukZdStalkDupPart.noGDeltaPoints (h := h))
    (Diamond.continuum_hypothesis h))

/-- Nowhere-constant Parovičenko compactification of `FedorchukZdStalkDupPart.Space h` (`Type 0`).
-/
def Space (h : Diamond) : Type := ParovicenkoSpace (FedorchukZdStalkDupPart.Space h) (chosenRep h)

/-- Topology on `FedorchukParovicenkoZd.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (ParovicenkoSpace _ _))

/-- `TopologicalSpace` instance on `FedorchukParovicenkoZd.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  exact ParovicenkoSpace.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  exact ParovicenkoSpace.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  exact ParovicenkoSpace.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  exact ParovicenkoSpace.nontrivial

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) := by
  exact ParovicenkoSpace.zeroDimensionalSpace

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) :=
  not_preconnectedSpace_of_nontrivial

/-- `Space h` is separable. -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) := by
  exact ParovicenkoSpace.separableSpace

/-- `Space h` is separable (instance). -/
instance instSeparableSpace (h : Diamond) : SeparableSpace (Space h) := separableSpace

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable :=
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  exact ParovicenkoSpace.weightAtMostContinuum

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  exact ParovicenkoSpace.countablyTightSpace

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  FedorchukZdStalkDupPart.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (f := (Sum.inr : FedorchukZdStalkDupPart.Space h → Space h)) Sum.inr_injective).trans hle)

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) := by
  intro hHS
  have : HereditarilySeparableSpace
      (ParovicenkoSpace (FedorchukZdStalkDupPart.Space h) (chosenRep h)) := hHS
  have hY : HereditarilySeparableSpace (FedorchukZdStalkDupPart.Space h) :=
    hereditarilySeparableSpace_of_emb
      (ParovicenkoSpace.isClosedEmbedding_inr (chosenRep h)).isEmbedding
  exact FedorchukZdStalkDupPart.not_separableSpace (h := h)
    CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  exact ParovicenkoSpace.not_completelyNormalSpace_of_not_ccc
    (Diamond.continuum_hypothesis h) (FedorchukZdStalkDupPart.not_ccc (h := h))

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  exact ParovicenkoSpace.not_hasNontrivialConvergentSequence
    (FedorchukZdStalkDupPart.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end FedorchukParovicenkoZd

/-! #### Space 2.2: `FedorchukParovicenkoCone` (Bucket 04b #12) -/

namespace FedorchukParovicenkoCone

/-- Pointed Fedorchuk cone over `FedorchukParovicenkoZd.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  PointedCone (FedorchukParovicenkoZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `FedorchukParovicenkoCone.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

/-- `TopologicalSpace` instance on `FedorchukParovicenkoCone.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  exact PointedCone.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact PointedCone.nontrivial y₁ hy₁

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.preconnectedSpace

/-- `Space h` is preconnected (instance). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) := preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) := ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` is separable. -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) := by
  have := ConnectedFedorchuk.separableSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.separableSpace

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable :=
  have := separableSpace (h := h)
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := FedorchukParovicenkoZd.weightAtMostContinuum (h := h)
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  exact PointedCone.weightAtMostContinuum

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  exact pointedCone_countablyTightSpace

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact FedorchukParovicenkoZd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (PointedCone.isEmbedding_slice
      (X := FedorchukParovicenkoZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁).injective).trans hle)

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) := by
  intro hHS
  have : HereditarilySeparableSpace
      (PointedCone (FedorchukParovicenkoZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
    hHS
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact FedorchukParovicenkoZd.not_hereditarilySeparableSpace (h := h)
    (hereditarilySeparableSpace_of_emb (PointedCone.isEmbedding_slice
      (X := FedorchukParovicenkoZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  intro hCN
  have : CompletelyNormalSpace
      (PointedCone (FedorchukParovicenkoZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
    hCN
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact FedorchukParovicenkoZd.not_completelyNormalSpace (h := h)
    (completelyNormalSpace_of_emb (PointedCone.isEmbedding_slice
      (X := FedorchukParovicenkoZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁))

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.not_hasNontrivialConvergentSequence
    (FedorchukParovicenkoZd.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end FedorchukParovicenkoCone

end ParovicenkoSpaces

end ParovicenkoConstruction

/-! ## Part 3: `ω₁`-Transfinite Efimov Sum `EfimovNonTightOrd` and 6 Variants under `◇` -/

section TransfiniteEfimovSum

open OrdinalCombinatorics

/-- Local alias for `OrdinalCombinatorics.OmegaOne`. -/
private abbrev OrdStage : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `OrdStage`. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successor order on `OrdStage`. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

private theorem cardinal_ordStage : #OrdStage = ℵ₁ := by
  simpa only [OrdStage, OrdinalCombinatorics.OmegaOne, Nat.cast_zero, zero_add] using
    RudinDowker.cardinal_index 0

private theorem ordStage_not_isMax (α : OrdStage) : ¬IsMax α := fun hmax ↦ by
  have hIic : (Iic α).Countable := by
    rw [show Iic α = Iio α ∪ {α} by ext x; simp [le_iff_lt_or_eq]]
    exact (Set.to_countable (Iio α)).union (countable_singleton α)
  have hcard : #(Iic α) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hIic.to_subtype
  have huniv : Iic α = Set.univ := eq_univ_of_forall fun β ↦ hmax.isTop β
  have hle : ℵ₁ ≤ ℵ₀ := by rw [← cardinal_ordStage, ← Cardinal.mk_univ, ← huniv]; exact hcard
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- Every limit ordinal `lam : OrdStage` admits a strictly increasing cofinal `ℕ`-sequence below
`lam`. -/
private theorem exists_strictMono_cofinal {lam : OrdStage} (hlim : IsSuccLimit lam) :
    ∃ f : ℕ → OrdStage, StrictMono f ∧ (∀ n, f n < lam) ∧ ∀ β < lam, ∃ n, β ≤ f n := by
  classical
  have hbot_lt : (⊥ : OrdStage) < lam := lt_of_le_of_ne bot_le fun hEq ↦
    hlim.not_isMin (hEq ▸ isMin_bot)
  have : Countable (Iio lam) := (Set.to_countable (Iio lam)).to_subtype
  have : Nonempty (Iio lam) := ⟨⟨⊥, hbot_lt⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio lam)
  let f : ℕ → OrdStage :=
    Nat.rec (e 0).val fun n prev ↦ max (Order.succ prev) (e (n + 1)).val
  have hf_lt : ∀ n, f n < lam := fun n ↦ by
    induction n with
    | zero => exact (e 0).property
    | succ n ih => exact max_lt (hlim.succ_lt ih) (e (n + 1)).property
  have hf_step : ∀ n, f n < f (n + 1) := fun n ↦
    lt_of_lt_of_le (Order.lt_succ_of_not_isMax (ordStage_not_isMax (f n))) (le_max_left _ _)
  have hf_cof : ∀ β < lam, ∃ n, β ≤ f n := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := he ⟨β, hβ⟩
    have hEq : (e n).val = β := congrArg Subtype.val hn
    cases n with
    | zero => exact ⟨0, hEq ▸ le_rfl⟩
    | succ k => exact ⟨k + 1, hEq ▸ le_max_right _ _⟩
  exact ⟨f, strictMono_nat_of_lt_succ hf_step, hf_lt, hf_cof⟩

/-- Chosen splitting representation for `FedorchukKernel.Space h`. -/
private def kernelRep (h : Diamond) : SplittingRep (FedorchukKernel.Space h) :=
  Classical.choice (exists_splittingRep (FedorchukKernel.noGDeltaPoints h)
    (Diamond.continuum_hypothesis h))

/-- Chosen strictly increasing cofinal `ℕ`-sequence into a limit ordinal `lam : OrdStage`. -/
private def cofSeq (lam : OrdStage) (hlim : IsSuccLimit lam) : ℕ → OrdStage :=
  Classical.choose (exists_strictMono_cofinal hlim)

private theorem cofSeq_strictMono {lam : OrdStage} (hlim : IsSuccLimit lam) :
    StrictMono (cofSeq lam hlim) :=
  (Classical.choose_spec (exists_strictMono_cofinal hlim)).1

private theorem cofSeq_lt {lam : OrdStage} (hlim : IsSuccLimit lam) (n : ℕ) :
    cofSeq lam hlim n < lam :=
  (Classical.choose_spec (exists_strictMono_cofinal hlim)).2.1 n

private theorem cofSeq_cofinal {lam : OrdStage} (hlim : IsSuccLimit lam) {β : OrdStage}
    (hβ : β < lam) : ∃ n, β ≤ cofSeq lam hlim n :=
  (Classical.choose_spec (exists_strictMono_cofinal hlim)).2.2 β hβ

/-- Partition blocks `M_n` of `Iio lam` induced by `cofSeq lam hlim`. -/
private def limBlock (lam : OrdStage) (hlim : IsSuccLimit lam) : ℕ → Set OrdStage
  | 0 => Iic (cofSeq lam hlim 0)
  | n + 1 => Ioc (cofSeq lam hlim n) (cofSeq lam hlim (n + 1))

private theorem limBlock_lt {lam : OrdStage} (hlim : IsSuccLimit lam) {n : ℕ} {β : OrdStage}
    (hβ : β ∈ limBlock lam hlim n) : β < lam := by
  cases n with
  | zero => exact lt_of_le_of_lt hβ (cofSeq_lt hlim 0)
  | succ k => exact lt_of_le_of_lt hβ.2 (cofSeq_lt hlim (k + 1))

private theorem existsUnique_limBlock {lam : OrdStage} (hlim : IsSuccLimit lam) {β : OrdStage}
    (hβ : β < lam) : ∃! n : ℕ, β ∈ limBlock lam hlim n := by
  classical
  have hex := cofSeq_cofinal hlim hβ
  let n := Nat.find hex
  refine ⟨n, ?_, fun m hm ↦ ?_⟩
  · have hspec : β ≤ cofSeq lam hlim n := Nat.find_spec hex
    by_cases h0 : n = 0
    · rw [h0] at hspec ⊢
      exact hspec
    · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h0
      rw [hk] at hspec ⊢
      exact ⟨not_le.1 (Nat.find_min hex (by omega : k < n)), hspec⟩
  · by_contra hmn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · have hle : β ≤ cofSeq lam hlim m := by
        cases m with
        | zero => exact hm
        | succ j => exact hm.2
      exact Nat.find_min hex hlt hle
    · have hle : β ≤ cofSeq lam hlim n := Nat.find_spec hex
      cases m with
      | zero => omega
      | succ j =>
        have hnj : n ≤ j := Nat.lt_succ_iff.1 hgt
        exact not_lt_of_ge (hle.trans ((cofSeq_strictMono hlim).monotone hnj)) hm.1

/-- The locally compact zero-dimensional `ω₁`-resolution space `OrdEfimovL h`, realized as
`OrdStage × FedorchukKernel.Space h`. -/
private structure OrdEfimovL (h : Diamond) : Type where
  ord : OrdStage
  pt : FedorchukKernel.Space h

namespace OrdEfimovL

/-- Basic limit neighbourhood of `(lam, r)` (`r ∈ c`) using `kernelRep h`. -/
private def limNhd {h : Diamond} (lam : OrdStage) (hlim : IsSuccLimit lam)
    (c : Clopens (FedorchukKernel.Space h)) (G : Finset ℕ) : Set (OrdEfimovL h) :=
  {p | (p.ord = lam ∧ p.pt ∈ c) ∨ ∃ n ∈ (kernelRep h).rep c \ (G : Set ℕ),
    p.ord ∈ limBlock lam hlim n}

/-- Basic non-limit neighbourhood of `(α, r)` (`r ∈ c`). -/
private def nonLimNhd {h : Diamond} (α : OrdStage) (c : Clopens (FedorchukKernel.Space h)) :
    Set (OrdEfimovL h) :=
  {p | p.ord = α ∧ p.pt ∈ c}

/-- Locally compact zero-dimensional topology on `OrdEfimovL h`. -/
private instance instTopologicalSpace (h : Diamond) : TopologicalSpace (OrdEfimovL h) where
  IsOpen W :=
    (∀ (α : OrdStage), ¬IsSuccLimit α → ∀ r : FedorchukKernel.Space h, ⟨α, r⟩ ∈ W →
      ∃ c : Clopens (FedorchukKernel.Space h), r ∈ c ∧ nonLimNhd α c ⊆ W) ∧
    (∀ (lam : OrdStage) (hlim : IsSuccLimit lam) (r : FedorchukKernel.Space h), ⟨lam, r⟩ ∈ W →
      ∃ (c : Clopens (FedorchukKernel.Space h)) (G : Finset ℕ), r ∈ c ∧ limNhd lam hlim c G ⊆ W)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨⊤, trivial, subset_univ _⟩,
    fun _ _ _ _ ↦ ⟨⊤, ∅, trivial, subset_univ _⟩⟩
  isOpen_inter := fun W₁ W₂ h₁ h₂ ↦ by
    classical
    refine ⟨fun α hnot r ⟨hr₁, hr₂⟩ ↦ ?_, fun lam hlim r ⟨hr₁, hr₂⟩ ↦ ?_⟩
    · obtain ⟨c₁, hrc₁, hsub₁⟩ := h₁.1 α hnot r hr₁
      obtain ⟨c₂, hrc₂, hsub₂⟩ := h₂.1 α hnot r hr₂
      exact ⟨c₁ ⊓ c₂, ⟨hrc₁, hrc₂⟩, fun p ⟨hp1, hp2⟩ ↦
        ⟨hsub₁ ⟨hp1, hp2.1⟩, hsub₂ ⟨hp1, hp2.2⟩⟩⟩
    · obtain ⟨c₁, G₁, hrc₁, hsub₁⟩ := h₁.2 lam hlim r hr₁
      obtain ⟨c₂, G₂, hrc₂, hsub₂⟩ := h₂.2 lam hlim r hr₂
      let E : Finset ℕ := ((kernelRep h).rep_inf_sub c₁ c₂).toFinset
      refine ⟨c₁ ⊓ c₂, G₁ ∪ G₂ ∪ E, ⟨hrc₁, hrc₂⟩, fun p hp ↦ ?_⟩
      rcases hp with ⟨hp1, hp2⟩ | ⟨n, ⟨hnR, hnG⟩, hpn⟩
      · exact ⟨hsub₁ (Or.inl ⟨hp1, hp2.1⟩), hsub₂ (Or.inl ⟨hp1, hp2.2⟩)⟩
      · have hnE : n ∉ E := fun hm ↦ hnG (Finset.mem_union_right _ hm)
        have hn12 : n ∈ (kernelRep h).rep c₁ ∩ (kernelRep h).rep c₂ := by
          by_contra hnot
          exact hnE ((Set.Finite.mem_toFinset _).2 ⟨hnR, hnot⟩)
        refine ⟨hsub₁ (Or.inr ⟨n, ⟨hn12.1, fun hm ↦ hnG (Finset.mem_union_left _
            (Finset.mem_union_left _ hm))⟩, hpn⟩),
          hsub₂ (Or.inr ⟨n, ⟨hn12.2, fun hm ↦ hnG (Finset.mem_union_left _
            (Finset.mem_union_right _ hm))⟩, hpn⟩)⟩
  isOpen_sUnion := fun 𝒲 h𝒲 ↦ by
    refine ⟨fun α hnot r hr ↦ ?_, fun lam hlim r hr ↦ ?_⟩
    · rcases mem_sUnion.1 hr with ⟨W, hW𝒲, hrW⟩
      obtain ⟨c, hrc, hsub⟩ := (h𝒲 W hW𝒲).1 α hnot r hrW
      exact ⟨c, hrc, hsub.trans (subset_sUnion_of_mem hW𝒲)⟩
    · rcases mem_sUnion.1 hr with ⟨W, hW𝒲, hrW⟩
      obtain ⟨c, G, hrc, hsub⟩ := (h𝒲 W hW𝒲).2 lam hlim r hrW
      exact ⟨c, G, hrc, hsub.trans (subset_sUnion_of_mem hW𝒲)⟩

/-- Initial segment `{p : OrdEfimovL h | p.ord ≤ α}` is clopen for every `α : OrdStage`. -/
private theorem isClopen_Iic {h : Diamond} (α : OrdStage) :
    IsClopen {p : OrdEfimovL h | p.ord ≤ α} := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · refine ⟨fun β _ r hr ↦ ⟨⊤, trivial, fun p hp hle ↦ hr (hp.1 ▸ hle)⟩,
      fun lam hlim r hr ↦ ?_⟩
    have hαlt : α < lam := not_le.1 hr
    obtain ⟨N, hN⟩ := cofSeq_cofinal hlim hαlt
    refine ⟨⊤, Finset.range (N + 1), trivial, fun p hp hle ↦ ?_⟩
    rcases hp with ⟨hp1, _⟩ | ⟨n, ⟨_, hnG⟩, hpn⟩
    · exact not_le_of_gt hαlt (hp1 ▸ hle)
    · have hgt : N < n := by
        by_contra hle'
        exact hnG (Finset.mem_range.2 (by omega))
      obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
      have hNk : N ≤ k := by omega
      have hlt : α < p.ord :=
        lt_of_le_of_lt (hN.trans ((cofSeq_strictMono hlim).monotone hNk)) hpn.1
      exact not_le_of_gt hlt hle
  · refine ⟨fun β _ r hr ↦
        ⟨⊤, trivial, fun p hp ↦ show p.ord ≤ α from hp.1.symm ▸ hr⟩,
      fun lam hlim r hr ↦ ⟨⊤, ∅, trivial, fun p hp ↦ ?_⟩⟩
    rcases hp with ⟨hp1, _⟩ | ⟨n, _, hpn⟩
    · exact show p.ord ≤ α from hp1.symm ▸ hr
    · exact (limBlock_lt hlim hpn).le.trans hr

private theorem isClopen_limBlock {h : Diamond} {lam : OrdStage} (hlim : IsSuccLimit lam) (n : ℕ) :
    IsClopen {p : OrdEfimovL h | p.ord ∈ limBlock lam hlim n} := by
  cases n with
  | zero => exact isClopen_Iic (cofSeq lam hlim 0)
  | succ k =>
    have hEq : {p : OrdEfimovL h | p.ord ∈ limBlock lam hlim (k + 1)} =
        {p : OrdEfimovL h | p.ord ≤ cofSeq lam hlim (k + 1)} \
        {p : OrdEfimovL h | p.ord ≤ cofSeq lam hlim k} := by
      ext p; simp only [limBlock, mem_Ioc, and_comm, mem_ofPred_eq, Set.mem_sdiff, not_le]
    rw [hEq]
    exact (isClopen_Iic _).diff (isClopen_Iic _)

private theorem isClopen_limNhd {h : Diamond} {lam : OrdStage} (hlim : IsSuccLimit lam)
    (c : Clopens (FedorchukKernel.Space h)) (G : Finset ℕ) :
    IsClopen (limNhd lam hlim c G) := by
  classical
  have hopen : IsOpen (limNhd lam hlim c G) := by
    refine ⟨fun β hnot r hr ↦ ?_, fun lam' hlim' r hr ↦ ?_⟩
    · rcases hr with ⟨hEq, _⟩ | ⟨n, hn, hβn⟩
      · have hEq' : β = lam := hEq
        exact (hnot (hEq' ▸ hlim)).elim
      · exact ⟨⊤, trivial, fun p hp ↦ Or.inr ⟨n, hn, hp.1.symm ▸ hβn⟩⟩
    · rcases hr with ⟨hEq, hrc⟩ | ⟨n, hn, hlam'n⟩
      · subst hEq
        exact ⟨c, G, hrc, Subset.rfl⟩
      · obtain ⟨c', G', hrc', hsub⟩ := (isClopen_limBlock hlim n).isOpen.2 lam' hlim' r hlam'n
        exact ⟨c', G', hrc', fun p hp ↦ Or.inr ⟨n, hn, hsub hp⟩⟩
  refine ⟨isOpen_compl_iff.1 ?_, hopen⟩
  have hEfin : ((kernelRep h).rep cᶜ ∩ (kernelRep h).rep c).Finite :=
    ((kernelRep h).rep_compl_sub c).subset fun n hn ↦ ⟨hn.1, not_not.2 hn.2⟩
  let E : Finset ℕ := hEfin.toFinset
  have hdisj : Disjoint (limNhd lam hlim cᶜ E) (limNhd lam hlim c G) := by
    rw [disjoint_left]
    intro p hp1 hp2
    rcases hp1 with ⟨h1, hc1⟩ | ⟨n₁, ⟨hn₁R, hn₁E⟩, hp1⟩
    · rcases hp2 with ⟨_, hc2⟩ | ⟨n₂, _, hp2⟩
      · exact hc1 hc2
      · exact (ne_of_lt (limBlock_lt hlim hp2)) h1
    · rcases hp2 with ⟨h2, _⟩ | ⟨n₂, ⟨hn₂R, _⟩, hp2⟩
      · exact (ne_of_lt (limBlock_lt hlim hp1)) h2
      · have hEqn : n₁ = n₂ :=
          (existsUnique_limBlock hlim (limBlock_lt hlim hp1)).unique hp1 hp2
        subst hEqn
        exact hn₁E ((Set.Finite.mem_toFinset _).2 ⟨hn₁R, hn₂R⟩)
  have hcompl_eq : (limNhd lam hlim c G)ᶜ =
      {p : OrdEfimovL h | p.ord ≤ lam}ᶜ ∪
      limNhd lam hlim cᶜ E ∪
      ⋃ (n : ℕ) (_ : n ∉ (kernelRep h).rep c \ (G : Set ℕ)),
        {p : OrdEfimovL h | p.ord ∈ limBlock lam hlim n} := by
    apply Subset.antisymm
    · intro p hp
      rcases lt_trichotomy p.ord lam with hlt | hEq | hgt
      · obtain ⟨n, hpn, huniq⟩ := existsUnique_limBlock hlim hlt
        refine Or.inr (mem_iUnion₂.2 ⟨n, fun hn ↦ hp (Or.inr ⟨n, hn, hpn⟩), hpn⟩)
      · exact Or.inl (Or.inr (Or.inl ⟨hEq, fun hpc ↦ hp (Or.inl ⟨hEq, hpc⟩)⟩))
      · exact Or.inl (Or.inl (not_le_of_gt hgt))
    · refine union_subset (union_subset ?_ (disjoint_left.1 hdisj)) ?_
      · intro p hp hmem
        rcases hmem with ⟨hEq, _⟩ | ⟨n, _, hpn⟩
        · exact hp hEq.le
        · exact hp (limBlock_lt hlim hpn).le
      · refine iUnion₂_subset fun n hn p hpn hmem ↦ ?_
        rcases hmem with ⟨hEq, _⟩ | ⟨m, hm, hpm⟩
        · exact (ne_of_lt (limBlock_lt hlim hpn)) hEq
        · have hEqn : n = m := (existsUnique_limBlock hlim (limBlock_lt hlim hpn)).unique hpn hpm
          exact hn (hEqn ▸ hm)
  rw [hcompl_eq]
  have h1 : IsOpen (limNhd lam hlim cᶜ E) := by
    refine ⟨fun β hnot r hr ↦ ?_, fun lam' hlim' r hr ↦ ?_⟩
    · rcases hr with ⟨hEq, _⟩ | ⟨n, hn, hβn⟩
      · have hEq' : β = lam := hEq
        exact (hnot (hEq' ▸ hlim)).elim
      · exact ⟨⊤, trivial, fun p hp ↦ Or.inr ⟨n, hn, hp.1.symm ▸ hβn⟩⟩
    · rcases hr with ⟨hEq, hrc⟩ | ⟨n, hn, hlam'n⟩
      · subst hEq; exact ⟨cᶜ, E, hrc, Subset.rfl⟩
      · obtain ⟨c', G', hrc', hsub⟩ := (isClopen_limBlock hlim n).isOpen.2 lam' hlim' r hlam'n
        exact ⟨c', G', hrc', fun p hp ↦ Or.inr ⟨n, hn, hsub hp⟩⟩
  exact ((isClopen_Iic lam).isClosed.isOpen_compl.union h1).union
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (isClopen_limBlock hlim n).isOpen)

private theorem isClopen_eq_of_not_limit {h : Diamond} {α : OrdStage} (hnot : ¬IsSuccLimit α) :
    IsClopen {p : OrdEfimovL h | p.ord = α} := by
  by_cases hbot : α = ⊥
  · subst hbot
    have hEq : {p : OrdEfimovL h | p.ord = ⊥} = {p : OrdEfimovL h | p.ord ≤ ⊥} := by
      ext p; simp only [mem_ofPred_eq, le_bot_iff]
    rw [hEq]; exact isClopen_Iic ⊥
  · have hnotmin : ¬IsMin α := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
    have hex : ∃ β, CovBy β α := by
      by_contra hall
      push Not at hall
      exact hnot ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
    obtain ⟨β, hβα⟩ := hex
    have hEq : {p : OrdEfimovL h | p.ord = α} =
        {p : OrdEfimovL h | p.ord ≤ α} \ {p : OrdEfimovL h | p.ord ≤ β} := by
      ext p
      simp only [mem_ofPred_eq, Set.mem_sdiff]
      constructor
      · rintro rfl; exact ⟨le_rfl, not_le_of_gt hβα.lt⟩
      · rintro ⟨hle, hnotle⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · rfl
        · exact (hnotle (hβα.le_of_lt hlt)).elim
    rw [hEq]
    exact (isClopen_Iic α).diff (isClopen_Iic β)

private theorem isClopen_nonLimNhd {h : Diamond} {α : OrdStage} (hnot : ¬IsSuccLimit α)
    (c : Clopens (FedorchukKernel.Space h)) : IsClopen (nonLimNhd α c) := by
  have hopen : IsOpen (nonLimNhd α c) :=
    ⟨fun β _ r ⟨hEq, hrc⟩ ↦ ⟨c, hrc, fun p hp ↦ ⟨hp.1.trans hEq, hp.2⟩⟩,
     fun lam hlim r ⟨hEq, _⟩ ↦ (hnot (hEq ▸ hlim)).elim⟩
  refine ⟨isOpen_compl_iff.1 ?_, hopen⟩
  have hEq : (nonLimNhd α c)ᶜ = {p : OrdEfimovL h | p.ord = α}ᶜ ∪ nonLimNhd α cᶜ := by
    ext p
    simp only [mem_compl_iff, nonLimNhd, mem_ofPred_eq, mem_union]
    by_cases hp : p.ord = α <;> simp [hp]; rfl
  rw [hEq]
  refine (isClopen_eq_of_not_limit hnot).isClosed.isOpen_compl.union ?_
  exact ⟨fun β _ r ⟨hEq', hrc⟩ ↦ ⟨cᶜ, hrc, fun p hp ↦ ⟨hp.1.trans hEq', hp.2⟩⟩,
    fun lam hlim r ⟨hEq', _⟩ ↦ (hnot (hEq' ▸ hlim)).elim⟩

private instance instT2Space (h : Diamond) : T2Space (OrdEfimovL h) where
  t2 p₁ p₂ hne := by
    rcases lt_trichotomy p₁.ord p₂.ord with hlt | hEq | hgt
    · exact ⟨{p | p.ord ≤ p₁.ord}, {p | p.ord ≤ p₁.ord}ᶜ, (isClopen_Iic p₁.ord).isOpen,
        (isClopen_Iic p₁.ord).isClosed.isOpen_compl, (le_rfl : p₁.ord ≤ p₁.ord),
        not_le_of_gt hlt, disjoint_compl_right⟩
    · have hrne : p₁.pt ≠ p₂.pt := fun hpt ↦ hne (by cases p₁; cases p₂; simp_all)
      obtain ⟨C, hCclop, hr₁C, hr₂C⟩ :=
        exists_isClopen_mem_of_isOpen (isClosed_singleton (x := p₂.pt)).isOpen_compl hrne
      let c : Clopens (FedorchukKernel.Space h) := ⟨C, hCclop⟩
      by_cases hlim : IsSuccLimit p₁.ord
      · refine ⟨limNhd p₁.ord hlim c ∅, (limNhd p₁.ord hlim c ∅)ᶜ,
          (isClopen_limNhd hlim c ∅).isOpen, (isClopen_limNhd hlim c ∅).isClosed.isOpen_compl,
          Or.inl ⟨rfl, hr₁C⟩, ?_, disjoint_compl_right⟩
        rintro (⟨_, hp₂C⟩ | ⟨n, _, hp₂n⟩)
        · exact hr₂C hp₂C rfl
        · exact (ne_of_lt (limBlock_lt hlim hp₂n)) hEq.symm
      · refine ⟨nonLimNhd p₁.ord c, (nonLimNhd p₁.ord c)ᶜ,
          (isClopen_nonLimNhd hlim c).isOpen, (isClopen_nonLimNhd hlim c).isClosed.isOpen_compl,
          ⟨rfl, hr₁C⟩, fun h ↦ hr₂C h.2 rfl, disjoint_compl_right⟩
    · exact ⟨{p | p.ord ≤ p₂.ord}ᶜ, {p | p.ord ≤ p₂.ord},
        (isClopen_Iic p₂.ord).isClosed.isOpen_compl, (isClopen_Iic p₂.ord).isOpen,
        not_le_of_gt hgt, (le_rfl : p₂.ord ≤ p₂.ord), disjoint_compl_left⟩

private theorem continuous_slice {h : Diamond} (α : OrdStage) :
    Continuous (fun r : FedorchukKernel.Space h ↦ (⟨α, r⟩ : OrdEfimovL h)) := by
  rw [continuous_def]
  intro W hWo
  rw [isOpen_iff_forall_mem_open]
  intro r hr
  by_cases hlim : IsSuccLimit α
  · obtain ⟨c, G, hrc, hsub⟩ := hWo.2 α hlim r hr
    exact ⟨(c : Set _), fun r' hr' ↦ hsub (Or.inl ⟨rfl, hr'⟩), c.isClopen.isOpen, hrc⟩
  · obtain ⟨c, hrc, hsub⟩ := hWo.1 α hlim r hr
    exact ⟨(c : Set _), fun r' hr' ↦ hsub ⟨rfl, hr'⟩, c.isClopen.isOpen, hrc⟩

private theorem isClosedEmbedding_slice {h : Diamond} (α : OrdStage) :
    IsClosedEmbedding (fun r : FedorchukKernel.Space h ↦ (⟨α, r⟩ : OrdEfimovL h)) :=
  (continuous_slice α).isClosedEmbedding fun _ _ hEq ↦ congrArg OrdEfimovL.pt hEq

/-- Every initial segment `{p : OrdEfimovL h | p.ord ≤ α}` is compact (by transfinite induction).
-/
private theorem isCompact_Iic {h : Diamond} (α : OrdStage) :
    IsCompact {p : OrdEfimovL h | p.ord ≤ α} := by
  classical
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    by_cases hlim : IsSuccLimit α
    · refine isCompact_iff_finite_subcover.2 fun {ι} W hWo hcov ↦ ?_
      have hpick : ∀ r : FedorchukKernel.Space h,
          ∃ (i : ι) (c : Clopens (FedorchukKernel.Space h)) (G : Finset ℕ),
            r ∈ c ∧ limNhd α hlim c G ⊆ W i := fun r ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (le_rfl : (⟨α, r⟩ : OrdEfimovL h).ord ≤ α))
        obtain ⟨c, G, hrc, hsub⟩ := (hWo i).2 α hlim r hi
        exact ⟨i, c, G, hrc, hsub⟩
      choose ir cr Gr hrcr hsubr using hpick
      obtain ⟨t, ht⟩ := (isCompact_univ (X := FedorchukKernel.Space h)).elim_finite_subcover
        (fun r : FedorchukKernel.Space h ↦ (cr r : Set (FedorchukKernel.Space h)))
        (fun r ↦ (cr r).isClopen.isOpen) (fun r _ ↦ mem_iUnion.2 ⟨r, hrcr r⟩)
      have hsup : (t.image cr).sup id = ⊤ := by
        ext r
        change r ∈ ((t.image cr).sup id : Clopens (FedorchukKernel.Space h)) ↔ True
        simp only [iff_true]
        obtain ⟨r₀, hr₀t, hrr₀⟩ := mem_iUnion₂.1 (ht (mem_univ r))
        exact (Finset.le_sup (f := id) (Finset.mem_image_of_mem cr hr₀t) :
          cr r₀ ≤ (t.image cr).sup id) hrr₀
      have hrem_fin : (Set.univ \ ⋃ r ∈ t, ((kernelRep h).rep (cr r) \ (Gr r : Set ℕ))).Finite := by
        have h1 : (Set.univ \ ⋃ c ∈ t.image cr, (kernelRep h).rep c).Finite := by
          have hsup_sub := (kernelRep h).rep_finset_sup_sub (t.image cr)
          rw [hsup] at hsup_sub
          exact ((kernelRep h).rep_top.union hsup_sub).subset fun n ⟨_, hnot⟩ ↦ by
            by_cases hm : n ∈ (kernelRep h).rep ⊤
            · exact Or.inr ⟨hm, hnot⟩
            · exact Or.inl hm
        have h2 : (⋃ r ∈ t, (Gr r : Set ℕ)).Finite :=
          t.finite_toSet.biUnion fun r _ ↦ (Gr r).finite_toSet
        refine (h1.union h2).subset fun n ⟨_, hnot⟩ ↦ ?_
        by_cases hG : n ∈ ⋃ r ∈ t, (Gr r : Set ℕ)
        · exact Or.inr hG
        · left
          refine ⟨trivial, fun hmem ↦ ?_⟩
          obtain ⟨c, hc, hnc⟩ := mem_iUnion₂.1 hmem
          rcases Finset.mem_image.1 hc with ⟨r, hrt, rfl⟩
          exact hnot (mem_iUnion₂.2 ⟨r, hrt, hnc, fun hnGr ↦ hG (mem_iUnion₂.2 ⟨r, hrt, hnGr⟩)⟩)
      have hblk_cov : ∀ n : ℕ, ∃ F : Finset ι,
          {p : OrdEfimovL h | p.ord ∈ limBlock α hlim n} ⊆ ⋃ i ∈ F, W i := fun n ↦ by
        have hK : IsCompact {p : OrdEfimovL h | p.ord ∈ limBlock α hlim n} :=
          (ih (cofSeq α hlim n) (cofSeq_lt hlim n)).of_isClosed_subset
            (isClopen_limBlock hlim n).isClosed (fun p hp ↦ by
              cases n with
              | zero => exact hp
              | succ k => exact hp.2)
        exact hK.elim_finite_subcover W hWo fun p hp ↦ hcov (limBlock_lt hlim hp).le
      choose Fblk hFblk using hblk_cov
      refine ⟨t.image ir ∪ hrem_fin.toFinset.biUnion Fblk, fun p hp ↦ ?_⟩
      have hp' : p.ord ≤ α := hp
      rcases eq_or_lt_of_le hp' with hEq | hlt
      · obtain ⟨r₀, hr₀t, hpr₀⟩ := mem_iUnion₂.1 (ht (mem_univ p.pt))
        exact mem_iUnion₂.2 ⟨ir r₀, Finset.mem_union_left _ (Finset.mem_image_of_mem ir hr₀t),
          hsubr r₀ (Or.inl ⟨hEq, hpr₀⟩)⟩
      · obtain ⟨n, hpn, _⟩ := existsUnique_limBlock hlim hlt
        by_cases hcovn : n ∈ ⋃ r ∈ t, ((kernelRep h).rep (cr r) \ (Gr r : Set ℕ))
        · obtain ⟨r₀, hr₀t, hnr₀⟩ := mem_iUnion₂.1 hcovn
          exact mem_iUnion₂.2 ⟨ir r₀, Finset.mem_union_left _ (Finset.mem_image_of_mem ir hr₀t),
            hsubr r₀ (Or.inr ⟨n, hnr₀, hpn⟩)⟩
        · have hnrem : n ∈ hrem_fin.toFinset := (Set.Finite.mem_toFinset _).2 ⟨trivial, hcovn⟩
          obtain ⟨i, hiF, hpi⟩ := mem_iUnion₂.1 (hFblk n hpn)
          exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _
            (Finset.mem_biUnion.2 ⟨n, hnrem, hiF⟩), hpi⟩
    · have hsliceK : IsCompact {p : OrdEfimovL h | p.ord = α} := by
        have hEq : {p : OrdEfimovL h | p.ord = α} =
            range (fun r : FedorchukKernel.Space h ↦ (⟨α, r⟩ : OrdEfimovL h)) := by
          ext p
          exact ⟨fun hp ↦ ⟨p.pt, by cases p; exact congrArg (OrdEfimovL.mk · _) hp.symm⟩,
            fun ⟨r, hr⟩ ↦ hr ▸ rfl⟩
        rw [hEq]
        exact isCompact_range (continuous_slice α)
      by_cases hbot : α = ⊥
      · subst hbot
        have hEq : {p : OrdEfimovL h | p.ord ≤ ⊥} = {p : OrdEfimovL h | p.ord = ⊥} := by
          ext p; simp only [le_bot_iff, mem_ofPred_eq]
        rw [hEq]; exact hsliceK
      · have hnotmin : ¬IsMin α := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
        have hex : ∃ β, CovBy β α := by
          by_contra hall
          push Not at hall
          exact hlim ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
        obtain ⟨β, hβα⟩ := hex
        have hEq : {p : OrdEfimovL h | p.ord ≤ α} =
            {p : OrdEfimovL h | p.ord ≤ β} ∪ {p : OrdEfimovL h | p.ord = α} := by
          ext p
          simp only [mem_ofPred_eq, mem_union]
          constructor
          · intro hle
            rcases eq_or_lt_of_le hle with rfl | hlt
            · exact Or.inr rfl
            · exact Or.inl (hβα.le_of_lt hlt)
          · rintro (hle | rfl)
            · exact hle.trans hβα.lt.le
            · exact le_rfl
        rw [hEq]
        exact (ih β hβα.lt).union hsliceK

private instance instWeaklyLocallyCompactSpace (h : Diamond) :
    WeaklyLocallyCompactSpace (OrdEfimovL h) :=
  ⟨fun p ↦ ⟨{q | q.ord ≤ p.ord}, isCompact_Iic p.ord,
    (isClopen_Iic p.ord).isOpen.mem_nhds (le_rfl : p.ord ≤ p.ord)⟩⟩

private theorem exists_Iic_of_isCompact {h : Diamond} {K : Set (OrdEfimovL h)} (hK : IsCompact K) :
    ∃ α : OrdStage, K ⊆ {p | p.ord ≤ α} := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun α : OrdStage ↦ {p : OrdEfimovL h | p.ord ≤ α})
    (fun α ↦ (isClopen_Iic α).isOpen) (fun p _ ↦ mem_iUnion.2 ⟨p.ord, (le_rfl : p.ord ≤ p.ord)⟩)
  refine ⟨t.sup id, fun p hp ↦ ?_⟩
  obtain ⟨α, hαt, hpα⟩ := mem_iUnion₂.1 (ht hp)
  exact hpα.trans (Finset.le_sup (f := id) hαt)

/-- `OrdEfimovL h` is countably tight (direct proof without induction). -/
private theorem countablyTightSpace (h : Diamond) : CountablyTightSpace (OrdEfimovL h) where
  out A p hp := by
    classical
    by_cases hlim : IsSuccLimit p.ord
    · have hsplit : A ∩ {q | q.ord ≤ p.ord} =
          (A ∩ {q | q.ord = p.ord}) ∪ (A ∩ {q | q.ord < p.ord}) := by
        ext q
        simp only [mem_inter_iff, mem_ofPred_eq, mem_union]
        constructor
        · rintro ⟨hqA, hle⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · exact Or.inl ⟨hqA, hEq⟩
          · exact Or.inr ⟨hqA, hlt⟩
        · rintro (⟨hqA, hEq⟩ | ⟨hqA, hlt⟩)
          · exact ⟨hqA, hEq.le⟩
          · exact ⟨hqA, hlt.le⟩
      have hp' : p ∈ closure (A ∩ {q | q.ord ≤ p.ord}) := by
        rw [mem_closure_iff]
        intro W hWo hpW
        obtain ⟨q, ⟨hqW, hqle⟩, hqA⟩ := mem_closure_iff.1 hp
          (W ∩ {q | q.ord ≤ p.ord}) (hWo.inter (isClopen_Iic p.ord).isOpen)
          ⟨hpW, (le_rfl : p.ord ≤ p.ord)⟩
        exact ⟨q, hqW, hqA, hqle⟩
      rw [hsplit, closure_union] at hp'
      rcases hp' with hpEq | hpLt
      · let f : FedorchukKernel.Space h → OrdEfimovL h := fun r ↦ ⟨p.ord, r⟩
        have hrcl : p.pt ∈ closure (f ⁻¹' A) := by
          rw [mem_closure_iff]
          intro U hUo hrU
          rw [(isClosedEmbedding_slice p.ord).isEmbedding.isInducing.isOpen_iff] at hUo
          obtain ⟨V, hVo, rfl⟩ := hUo
          obtain ⟨q, hqV, hqA, hqord⟩ := mem_closure_iff.1 hpEq V hVo
            (by cases p; exact hrU)
          exact ⟨q.pt, by cases q; cases hqord; exact hqV, by cases q; cases hqord; exact hqA⟩
        obtain ⟨D, hDsub, hDcnt, hrD⟩ :=
          (FedorchukKernel.instCountablyTightSpace h).out (f ⁻¹' A) p.pt hrcl
        refine ⟨f '' D, (image_mono hDsub).trans (image_preimage_subset _ _), hDcnt.image _, ?_⟩
        have hEq : f p.pt = p := by cases p; rfl
        rw [← hEq]
        exact image_closure_subset_closure_image (continuous_slice p.ord) (mem_image_of_mem _ hrD)
      · let good : Set ℕ :=
          {n : ℕ | (A ∩ {q : OrdEfimovL h | q.ord ∈ limBlock p.ord hlim n}).Nonempty}
        choose qf hqf using fun n : good ↦ n.property
        have : Countable good := Set.to_countable good |>.to_subtype
        refine ⟨range qf, by rintro _ ⟨n, rfl⟩; exact (hqf n).1, countable_range qf, ?_⟩
        rw [mem_closure_iff]
        intro W hWo hpW
        obtain ⟨c, G, hpc, hsub⟩ := hWo.2 p.ord hlim p.pt (by cases p; exact hpW)
        obtain ⟨q, hqN, hqA, hqlt⟩ :=
          mem_closure_iff.1 hpLt (limNhd p.ord hlim c G) (isClopen_limNhd hlim c G).isOpen
            (Or.inl ⟨rfl, hpc⟩)
        rcases hqN with ⟨hEq, _⟩ | ⟨n, hn, hqn⟩
        · exact (ne_of_lt hqlt hEq).elim
        · have hng : n ∈ good := ⟨q, hqA, hqn⟩
          exact ⟨qf ⟨n, hng⟩, hsub (Or.inr ⟨n, hn, (hqf ⟨n, hng⟩).2⟩), mem_range_self _⟩
    · let f : FedorchukKernel.Space h → OrdEfimovL h := fun r ↦ ⟨p.ord, r⟩
      have hrcl : p.pt ∈ closure (f ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hrU
        rw [(isClosedEmbedding_slice p.ord).isEmbedding.isInducing.isOpen_iff] at hUo
        obtain ⟨V, hVo, rfl⟩ := hUo
        obtain ⟨q, ⟨hqV, hqord⟩, hqA⟩ := mem_closure_iff.1 hp
          (V ∩ {q | q.ord = p.ord}) (hVo.inter (isClopen_eq_of_not_limit hlim).isOpen)
          ⟨by cases p; exact hrU, rfl⟩
        exact ⟨q.pt, by cases q; cases hqord; exact hqV, by cases q; cases hqord; exact hqA⟩
      obtain ⟨D, hDsub, hDcnt, hrD⟩ :=
        (FedorchukKernel.instCountablyTightSpace h).out (f ⁻¹' A) p.pt hrcl
      refine ⟨f '' D, (image_mono hDsub).trans (image_preimage_subset _ _), hDcnt.image _, ?_⟩
      have hEq : f p.pt = p := by cases p; rfl
      rw [← hEq]
      exact image_closure_subset_closure_image (continuous_slice p.ord) (mem_image_of_mem _ hrD)

/-- `OrdEfimovL h` has no nontrivial convergent sequence (via continuous projection to
`ParovicenkoSpace (FedorchukKernel.Space h) (kernelRep h)` at limit ordinals). -/
private theorem not_hasNontrivialConvergentSequence (h : Diamond) :
    ¬HasNontrivialConvergentSequence (OrdEfimovL h) := by
  classical
  rintro ⟨u, p, huinj, hutend⟩
  by_cases hlim : IsSuccLimit p.ord
  · let Lα : Set (OrdEfimovL h) := {q | q.ord ≤ p.ord}
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1
      ((tendsto_nhds.1 hutend) Lα (isClopen_Iic p.ord).isOpen (le_rfl : p.ord ≤ p.ord))
    let E := ParovicenkoSpace (FedorchukKernel.Space h) (kernelRep h)
    have : T2Space E := ParovicenkoSpace.t2Space
    have hE_nc : ¬HasNontrivialConvergentSequence E :=
      ParovicenkoSpace.not_hasNontrivialConvergentSequence
        (FedorchukKernel.not_hasNontrivialConvergentSequence h)
    have : SequentiallyDiscreteSpace E :=
      CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hE_nc
    let qMap : Lα → E := fun q ↦
      if hlt : q.val.ord < p.ord then
        Sum.inl (existsUnique_limBlock hlim hlt).choose
      else ParovicenkoSpace.inr (kernelRep h) q.val.pt
    have hqMap_lt : ∀ (q : Lα) (n : ℕ), q.val.ord ∈ limBlock p.ord hlim n →
        qMap q = Sum.inl n := fun q n hqn ↦ by
      have hlt : q.val.ord < p.ord := limBlock_lt hlim hqn
      have h1 : qMap q = Sum.inl (existsUnique_limBlock hlim hlt).choose :=
        dite_eq_left_of_eq_true (eq_true hlt)
      rw [h1]
      congr 1
      exact (existsUnique_limBlock hlim hlt).unique
        (existsUnique_limBlock hlim hlt).choose_spec.1 hqn
    have hqMap_eq : ∀ (q : Lα), q.val.ord = p.ord →
        qMap q = ParovicenkoSpace.inr (kernelRep h) q.val.pt := fun q hEq ↦
      dite_eq_right_of_eq_false (eq_false (by rw [hEq]; exact lt_irrefl p.ord))
    have hq_cont : Continuous qMap := by
      rw [continuous_def]
      intro W hWo
      rw [isOpen_induced_iff]
      refine ⟨{x : OrdEfimovL h | x.ord ≤ p.ord ∧ ∃ hx : x ∈ Lα, qMap ⟨x, hx⟩ ∈ W}, ?_, by
        ext ⟨x, hx⟩
        simp only [mem_preimage, mem_ofPred_eq]
        exact ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ ⟨hx, hx, h⟩⟩⟩
      refine ⟨fun β hnot r ⟨hβle, hβmem, hqW⟩ ↦ ?_, fun lam hlam r ⟨hlamle, hlammem, hqW⟩ ↦ ?_⟩
      · have hβle' : β ≤ p.ord := hβle
        have hβlt : β < p.ord := lt_of_le_of_ne hβle' fun hEq ↦ hnot (hEq ▸ hlim)
        obtain ⟨n, hβn, _⟩ := existsUnique_limBlock hlim hβlt
        have hqEq : qMap ⟨⟨β, r⟩, hβmem⟩ = Sum.inl n := hqMap_lt ⟨⟨β, r⟩, hβmem⟩ n hβn
        refine ⟨⊤, trivial, fun x hx ↦ ?_⟩
        have hxle : x ∈ Lα := show x.ord ≤ p.ord from hx.1.symm ▸ hβle'
        refine ⟨hxle, hxle, ?_⟩
        have hxq : qMap ⟨x, hxle⟩ = Sum.inl n := hqMap_lt ⟨x, hxle⟩ n (hx.1.symm ▸ hβn)
        rw [hxq, ← hqEq]; exact hqW
      · have hlamle' : lam ≤ p.ord := hlamle
        rcases eq_or_lt_of_le hlamle' with hlamEq | hlamlt
        · have hqEq : qMap ⟨⟨lam, r⟩, hlammem⟩ = ParovicenkoSpace.inr (kernelRep h) r :=
            hqMap_eq ⟨⟨lam, r⟩, hlammem⟩ hlamEq
          rw [hqEq] at hqW
          obtain ⟨c, G, hrc, hsub⟩ := hWo r hqW
          refine ⟨c, G, hrc, fun x hx ↦ ?_⟩
          rcases hx with ⟨hx1, hx2⟩ | ⟨n, hn, hxn⟩
          · have hxord : x.ord = p.ord := hx1.trans hlamEq
            have hxle : x ∈ Lα := hxord.le
            refine ⟨hxle, hxle, ?_⟩
            rw [hqMap_eq ⟨x, hxle⟩ hxord]
            exact hsub (Or.inr ⟨x.pt, hx2, rfl⟩)
          · have hxn' : x.ord ∈ limBlock p.ord hlim n := by subst hlamEq; exact hxn
            have hxlt : x.ord < p.ord := limBlock_lt hlim hxn'
            have hxle : x ∈ Lα := hxlt.le
            refine ⟨hxle, hxle, ?_⟩
            rw [hqMap_lt ⟨x, hxle⟩ n hxn']
            exact hsub (Or.inl ⟨n, hn, rfl⟩)
        · obtain ⟨n, hlamn, _⟩ := existsUnique_limBlock hlim hlamlt
          have hqEq : qMap ⟨⟨lam, r⟩, hlammem⟩ = Sum.inl n := hqMap_lt ⟨⟨lam, r⟩, hlammem⟩ n hlamn
          obtain ⟨c, G, hrc, hsub⟩ := (isClopen_limBlock hlim n).isOpen.2 lam hlam r hlamn
          refine ⟨c, G, hrc, fun x hx ↦ ?_⟩
          have hxn : x.ord ∈ limBlock p.ord hlim n := hsub hx
          have hxlt : x.ord < p.ord := limBlock_lt hlim hxn
          have hxle : x ∈ Lα := hxlt.le
          refine ⟨hxle, hxle, ?_⟩
          rw [hqMap_lt ⟨x, hxle⟩ n hxn, ← hqEq]; exact hqW
    let v : ℕ → Lα := fun k ↦ ⟨u (N₀ + k), hN₀ (N₀ + k) (Nat.le_add_right N₀ k)⟩
    have hpL : p ∈ Lα := (le_rfl : p.ord ≤ p.ord)
    have hv_tend : Tendsto v atTop (𝓝 ⟨p, hpL⟩) := by
      rw [IsEmbedding.subtypeVal.tendsto_nhds_iff]
      have hshift : Tendsto (fun k : ℕ ↦ N₀ + k) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N₀
      exact hutend.comp hshift
    have hq_tend : Tendsto (qMap ∘ v) atTop (𝓝 (qMap ⟨p, hpL⟩)) :=
      (hq_cont.tendsto ⟨p, hpL⟩).comp hv_tend
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (qMap ∘ v) (qMap ⟨p, hpL⟩) hq_tend)
    have hqp : qMap ⟨p, hpL⟩ = ParovicenkoSpace.inr (kernelRep h) p.pt := hqMap_eq ⟨p, hpL⟩ rfl
    have hEq_p : ∀ k ≥ M, (v k).val = p := fun k hk ↦ by
      have hqk := (hM k hk).trans hqp
      dsimp only [Function.comp_apply] at hqk
      rcases eq_or_lt_of_le (show (v k).val.ord ≤ p.ord from (v k).property) with hord | hlt
      · rw [hqMap_eq (v k) hord] at hqk
        have hpt : (v k).val.pt = p.pt := ParovicenkoSpace.inr_injective (kernelRep h) hqk
        cases hvk : (v k).val; cases p; simp_all
      · obtain ⟨n, hn, _⟩ := existsUnique_limBlock hlim hlt
        rw [hqMap_lt (v k) n hn] at hqk
        exact (Sum.inl_ne_inr hqk).elim
    have h1 : u (N₀ + M) = p := hEq_p M le_rfl
    have h2 : u (N₀ + (M + 1)) = p := hEq_p (M + 1) (Nat.le_succ M)
    have := huinj (h1.trans h2.symm)
    omega
  · obtain ⟨N₀, hN₀⟩ := eventually_atTop.1
      ((tendsto_nhds.1 hutend) {q | q.ord = p.ord} (isClopen_eq_of_not_limit hlim).isOpen rfl)
    let g : ℕ → FedorchukKernel.Space h := fun k ↦ (u (N₀ + k)).pt
    have hginj : Injective g := fun i j hij ↦ by
      have hord_i : (u (N₀ + i)).ord = p.ord := hN₀ (N₀ + i) (Nat.le_add_right N₀ i)
      have hord_j : (u (N₀ + j)).ord = p.ord := hN₀ (N₀ + j) (Nat.le_add_right N₀ j)
      have hEq : u (N₀ + i) = u (N₀ + j) := by
        cases hi : u (N₀ + i); cases hj : u (N₀ + j)
        simp_all [g]
      have := huinj hEq
      omega
    have hgtend : Tendsto g atTop (𝓝 p.pt) := by
      rw [(isClosedEmbedding_slice p.ord).isEmbedding.tendsto_nhds_iff]
      have hEq : (fun r ↦ (⟨p.ord, r⟩ : OrdEfimovL h)) ∘ g = fun k ↦ u (N₀ + k) := by
        funext k
        have hord : (u (N₀ + k)).ord = p.ord := hN₀ (N₀ + k) (Nat.le_add_right N₀ k)
        cases hk : u (N₀ + k); simp_all [g]
      have hpEq : (⟨p.ord, p.pt⟩ : OrdEfimovL h) = p := by cases p; rfl
      rw [hEq, hpEq]
      have hshift : Tendsto (fun k : ℕ ↦ N₀ + k) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N₀
      exact hutend.comp hshift
    exact FedorchukKernel.not_hasNontrivialConvergentSequence h ⟨⟨g, p.pt, hginj, hgtend⟩⟩

private theorem noIsolatedPoints (h : Diamond) :
    ∀ p : OrdEfimovL h, ¬IsOpen ({p} : Set (OrdEfimovL h)) := by
  intro p hpo
  by_cases hlim : IsSuccLimit p.ord
  · obtain ⟨c, G, hpc, hsub⟩ := hpo.2 p.ord hlim p.pt (by cases p; rfl)
    have hcne : c ≠ ⊥ := fun hbot ↦ by rw [hbot] at hpc; exact hpc
    obtain ⟨n, hnR, hnG⟩ := (((kernelRep h).faithful c hcne).sdiff G.finite_toSet).nonempty
    let β : OrdStage := cofSeq p.ord hlim n
    have hβn : β ∈ limBlock p.ord hlim n := by
      cases n with
      | zero => exact (le_rfl : cofSeq p.ord hlim 0 ≤ cofSeq p.ord hlim 0)
      | succ k => exact ⟨cofSeq_strictMono hlim (Nat.lt_succ_self k), le_rfl⟩
    have hmem : (⟨β, p.pt⟩ : OrdEfimovL h) ∈ ({p} : Set (OrdEfimovL h)) :=
      hsub (Or.inr ⟨n, ⟨hnR, hnG⟩, hβn⟩)
    exact (ne_of_lt (cofSeq_lt hlim n)) (congrArg OrdEfimovL.ord (mem_singleton_iff.1 hmem))
  · obtain ⟨c, hpc, hsub⟩ := hpo.1 p.ord hlim p.pt (by cases p; rfl)
    apply FedorchukKernel.noIsolatedPoints h p.pt
    have hEq : ({p.pt} : Set (FedorchukKernel.Space h)) = (c : Set _) := by
      apply Subset.antisymm (singleton_subset_iff.2 hpc)
      intro r hr
      exact congrArg OrdEfimovL.pt
        (mem_singleton_iff.1 (hsub (show (⟨p.ord, r⟩ : OrdEfimovL h) ∈ nonLimNhd p.ord c from
          ⟨rfl, hr⟩)))
    rw [hEq]
    exact c.isClopen.isOpen

end OrdEfimovL

/-! #### Base Space 3.0: `EfimovNonTightOrd` (`OnePoint (OrdEfimovL h)`) -/

namespace EfimovNonTightOrd

/-- One-point compactification of the `ω₁`-resolution Efimov sum `OrdEfimovL h` (`Type 0`). -/
def Space (h : Diamond) : Type := OnePoint (OrdEfimovL h)

/-- Topology on `EfimovNonTightOrd.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (OnePoint (OrdEfimovL h)))

/-- `TopologicalSpace` instance on `EfimovNonTightOrd.Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (OnePoint (OrdEfimovL h)))

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (OnePoint (OrdEfimovL h)))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := ⟨(∞ : OnePoint (OrdEfimovL h))⟩

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  ⟨⟨(∞ : OnePoint (OrdEfimovL h)),
    (OnePoint.some ⟨⊥, fedKernelBasePt h⟩ : OnePoint (OrdEfimovL h)),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- Helper: image of a compact clopen set of `OrdEfimovL h` is clopen in `OnePoint (OrdEfimovL h)`.
-/
private theorem isClopen_coe_of_compact_open {h : Diamond} {S : Set (OrdEfimovL h)}
    (hSo : IsOpen S) (hSK : IsCompact S) :
    IsClopen ((OnePoint.some : OrdEfimovL h → Space h) '' S) :=
  ⟨(hSK.image OnePoint.continuous_coe).isClosed, OnePoint.isOpenEmbedding_coe.isOpenMap S hSo⟩

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := {W : Set (Space h) | IsClopen W}) (fun _ hW ↦ hW) ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hW ↦ hW.isOpen) ?_
  intro z W hzW hWo
  induction z using OnePoint.rec with
  | infty =>
    have hKc : IsCompact ((OnePoint.some ⁻¹' W)ᶜ : Set (OrdEfimovL h)) :=
      ((OnePoint.isOpen_iff_of_mem hzW).1 hWo).2
    obtain ⟨α, hα⟩ := OrdEfimovL.exists_Iic_of_isCompact hKc
    refine ⟨((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ α})ᶜ,
      (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic α).isOpen
        (OrdEfimovL.isCompact_Iic α)).compl,
      by rintro ⟨p, _, hp⟩; exact OnePoint.coe_ne_infty p hp, fun q hq ↦ ?_⟩
    induction q using OnePoint.rec with
    | infty => exact hzW
    | coe p =>
      by_contra hpW
      exact hq ⟨p, hα hpW, rfl⟩
  | coe p =>
    have hpre : IsOpen (OnePoint.some ⁻¹' W : Set (OrdEfimovL h)) :=
      hWo.preimage OnePoint.continuous_coe
    by_cases hlim : IsSuccLimit p.ord
    · obtain ⟨c, G, hpc, hsub⟩ := hpre.2 p.ord hlim p.pt (by cases p; exact hzW)
      have hK : IsCompact (OrdEfimovL.limNhd p.ord hlim c G) :=
        (OrdEfimovL.isCompact_Iic p.ord).of_isClosed_subset
          (OrdEfimovL.isClopen_limNhd hlim c G).isClosed fun q hq ↦ by
            rcases hq with ⟨hEq, _⟩ | ⟨n, _, hqn⟩
            · exact hEq.le
            · exact (limBlock_lt hlim hqn).le
      refine ⟨(OnePoint.some : OrdEfimovL h → Space h) '' OrdEfimovL.limNhd p.ord hlim c G,
        isClopen_coe_of_compact_open (OrdEfimovL.isClopen_limNhd hlim c G).isOpen hK,
        ⟨p, Or.inl ⟨rfl, hpc⟩, rfl⟩, by rintro _ ⟨q, hq, rfl⟩; exact hsub hq⟩
    · obtain ⟨c, hpc, hsub⟩ := hpre.1 p.ord hlim p.pt (by cases p; exact hzW)
      have hK : IsCompact (OrdEfimovL.nonLimNhd p.ord c) :=
        (OrdEfimovL.isCompact_Iic p.ord).of_isClosed_subset
          (OrdEfimovL.isClopen_nonLimNhd hlim c).isClosed fun q hq ↦ hq.1.le
      refine ⟨(OnePoint.some : OrdEfimovL h → Space h) '' OrdEfimovL.nonLimNhd p.ord c,
        isClopen_coe_of_compact_open (OrdEfimovL.isClopen_nonLimNhd hlim c).isOpen hK,
        ⟨p, ⟨rfl, hpc⟩, rfl⟩, by rintro _ ⟨q, hq, rfl⟩; exact hsub hq⟩

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  classical
  have hclop : #(Clopens (FedorchukKernel.Space h)) ≤ 𝔠 :=
    ClopenPatterns.cardinal_clopens_le Cardinal.aleph0_le_continuum
      (FedorchukKernel.instWeightAtMostContinuum h).out
  have hord : #OrdStage ≤ 𝔠 := cardinal_ordStage ▸ Cardinal.aleph_one_le_continuum
  let B₁ : Set (Set (Space h)) :=
    range fun p : {α : OrdStage // ¬IsSuccLimit α} × Clopens (FedorchukKernel.Space h) ↦
      (OnePoint.some : OrdEfimovL h → Space h) '' OrdEfimovL.nonLimNhd p.1.val p.2
  let B₂ : Set (Set (Space h)) :=
    range fun p : {α : OrdStage // IsSuccLimit α} × Clopens (FedorchukKernel.Space h) × Finset ℕ ↦
      (OnePoint.some : OrdEfimovL h → Space h) '' OrdEfimovL.limNhd p.1.val p.1.property p.2.1 p.2.2
  let B₃ : Set (Set (Space h)) :=
    range fun α : OrdStage ↦ ((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ α})ᶜ
  refine ⟨⟨B₁ ∪ B₂ ∪ B₃, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · rintro W ((⟨⟨⟨α, hnot⟩, c⟩, rfl⟩ | ⟨⟨⟨α, hlim⟩, c, G⟩, rfl⟩) | ⟨α, rfl⟩)
    · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (OrdEfimovL.isClopen_nonLimNhd hnot c).isOpen
    · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (OrdEfimovL.isClopen_limNhd hlim c G).isOpen
    · exact (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic α).isOpen
        (OrdEfimovL.isCompact_Iic α)).isClosed.isOpen_compl
  · intro z W hzW hWo
    induction z using OnePoint.rec with
    | infty =>
      have hKc : IsCompact ((OnePoint.some ⁻¹' W)ᶜ : Set (OrdEfimovL h)) :=
        ((OnePoint.isOpen_iff_of_mem hzW).1 hWo).2
      obtain ⟨α, hα⟩ := OrdEfimovL.exists_Iic_of_isCompact hKc
      refine ⟨((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ α})ᶜ,
        Or.inr ⟨α, rfl⟩, by rintro ⟨p, _, hp⟩; exact OnePoint.coe_ne_infty p hp, fun q hq ↦ ?_⟩
      induction q using OnePoint.rec with
      | infty => exact hzW
      | coe p => by_contra hpW; exact hq ⟨p, hα hpW, rfl⟩
    | coe p =>
      have hpre : IsOpen (OnePoint.some ⁻¹' W : Set (OrdEfimovL h)) :=
        hWo.preimage OnePoint.continuous_coe
      by_cases hlim : IsSuccLimit p.ord
      · obtain ⟨c, G, hpc, hsub⟩ := hpre.2 p.ord hlim p.pt (by cases p; exact hzW)
        exact ⟨_, Or.inl (Or.inr ⟨(⟨p.ord, hlim⟩, c, G), rfl⟩), ⟨p, Or.inl ⟨rfl, hpc⟩, rfl⟩,
          by rintro _ ⟨q, hq, rfl⟩; exact hsub hq⟩
      · obtain ⟨c, hpc, hsub⟩ := hpre.1 p.ord hlim p.pt (by cases p; exact hzW)
        exact ⟨_, Or.inl (Or.inl ⟨(⟨p.ord, hlim⟩, c), rfl⟩), ⟨p, ⟨rfl, hpc⟩, rfl⟩,
          by rintro _ ⟨q, hq, rfl⟩; exact hsub hq⟩
  · have hB₁ : #B₁ ≤ 𝔠 := by
      calc #B₁ ≤ #({α : OrdStage // ¬IsSuccLimit α} × Clopens (FedorchukKernel.Space h)) :=
            Cardinal.mk_range_le
        _ = #{α : OrdStage // ¬IsSuccLimit α} * #(Clopens (FedorchukKernel.Space h)) := by
            rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' ((Cardinal.mk_subtype_le _).trans hord) hclop
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    have hB₂ : #B₂ ≤ 𝔠 := by
      have hfin : #(Finset ℕ) ≤ 𝔠 := Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum
      calc #B₂ ≤ #({α : OrdStage // IsSuccLimit α} × Clopens (FedorchukKernel.Space h) ×
              Finset ℕ) := Cardinal.mk_range_le
        _ = #{α : OrdStage // IsSuccLimit α} * (#(Clopens (FedorchukKernel.Space h)) *
              #(Finset ℕ)) := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq,
                  Cardinal.mk_eq_aleph0]
        _ ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' ((Cardinal.mk_subtype_le _).trans hord)
            (mul_le_mul' hclop hfin)
        _ = 𝔠 := by
            rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
              Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    have hB₃ : #B₃ ≤ 𝔠 := Cardinal.mk_range_le.trans hord
    exact (Cardinal.mk_union_le _ _).trans ((add_le_add ((Cardinal.mk_union_le _ _).trans
      ((add_le_add hB₁ hB₂).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)))
      hB₃).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum))

/-- `Space h` has weight at most `𝔠` (instance). -/
instance instWeightAtMostContinuum (h : Diamond) : WeightAtMostContinuum (Space h) :=
  weightAtMostContinuum

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  FedorchukKernel.not_cardinalityAtMostContinuum h
    ((Cardinal.mk_le_of_injective
      (f := fun r : FedorchukKernel.Space h ↦ (OnePoint.some ⟨⊥, r⟩ : Space h))
      fun _ _ hEq ↦ congrArg OrdEfimovL.pt (OnePoint.coe_injective hEq)).trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  intro hccc
  let f : OrdStage → Set (Space h) := fun α ↦
    (OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord = Order.succ α}
  have hnotlim : ∀ α : OrdStage, ¬IsSuccLimit (Order.succ α) := fun α hlim ↦
    hlim.isSuccPrelimit α (Order.covBy_succ_of_not_isMax (ordStage_not_isMax α))
  have hfOpen : ∀ α : OrdStage, IsOpen (f α) := fun α ↦
    OnePoint.isOpenEmbedding_coe.isOpenMap _
      (OrdEfimovL.isClopen_eq_of_not_limit (hnotlim α)).isOpen
  have hfNe : ∀ α : OrdStage, (f α).Nonempty := fun α ↦
    ⟨OnePoint.some ⟨Order.succ α, fedKernelBasePt h⟩, ⟨Order.succ α, fedKernelBasePt h⟩, rfl, rfl⟩
  have hsucc_inj : Injective (Order.succ : OrdStage → OrdStage) := fun α₁ α₂ hEq ↦ by
    rcases lt_trichotomy α₁ α₂ with hlt | rfl | hgt
    · exact (not_le_of_gt (Order.lt_succ_of_not_isMax (ordStage_not_isMax α₂))
        (hEq ▸ Order.succ_le_of_lt hlt)).elim
    · rfl
    · exact (not_le_of_gt (Order.lt_succ_of_not_isMax (ordStage_not_isMax α₁))
        (hEq.symm ▸ Order.succ_le_of_lt hgt)).elim
  have hfinj : Injective f := fun α₁ α₂ hEq ↦ by
    have hmem : (OnePoint.some ⟨Order.succ α₁, fedKernelBasePt h⟩ : Space h) ∈ f α₂ :=
      hEq ▸ ⟨⟨Order.succ α₁, fedKernelBasePt h⟩, rfl, rfl⟩
    rcases hmem with ⟨p, hp, hpEq⟩
    exact hsucc_inj ((congrArg OrdEfimovL.ord (OnePoint.coe_injective hpEq)).symm.trans hp)
  have hdisj : (range f).PairwiseDisjoint id := by
    rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne
    change Disjoint (f α₁) (f α₂)
    rw [disjoint_left]
    rintro _ ⟨p₁, hp₁, rfl⟩ ⟨p₂, hp₂, hpEq⟩
    exact hne (congrArg f (hsucc_inj (hp₁.symm.trans
      ((congrArg OrdEfimovL.ord (OnePoint.coe_injective hpEq)).symm.trans hp₂))))
  have hcnt := hccc (range f) (by rintro _ ⟨α, rfl⟩; exact ⟨hfOpen α, hfNe α⟩) hdisj
  have : Countable OrdStage := countable_univ_iff.1
    ((hcnt.preimage hfinj).mono fun _ _ ↦ mem_range_self _)
  have hle : ℵ₁ ≤ ℵ₀ := cardinal_ordStage ▸ Cardinal.mk_le_aleph0
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight (`∞` is a P-point in `closure (range OnePoint.some)`). -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := by
  intro hct
  let R : Set (Space h) := range (OnePoint.some : OrdEfimovL h → Space h)
  let inf : Space h := (∞ : OnePoint (OrdEfimovL h))
  have hinfCl : inf ∈ closure R := by
    rw [mem_closure_iff]
    intro W hWo hinfW
    have hKc : IsCompact ((OnePoint.some ⁻¹' W)ᶜ : Set (OrdEfimovL h)) :=
      ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2
    obtain ⟨α, hα⟩ := OrdEfimovL.exists_Iic_of_isCompact hKc
    have hmemW : (OnePoint.some ⟨Order.succ α, fedKernelBasePt h⟩ : Space h) ∈ W := by
      by_contra hnotW
      exact not_le_of_gt (Order.lt_succ_of_not_isMax (ordStage_not_isMax α)) (hα hnotW)
    exact ⟨_, hmemW, ⟨_, rfl⟩⟩
  obtain ⟨C, hCR, hCcnt, hinfC⟩ := hct.out R inf hinfCl
  let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) '' (OnePoint.some ⁻¹' C)
  have hDcnt : D.Countable := (hCcnt.preimage OnePoint.coe_injective).image _
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
  have hWo : IsOpen (((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ μ})ᶜ) :=
    (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic μ).isOpen
      (OrdEfimovL.isCompact_Iic μ)).isClosed.isOpen_compl
  obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.1 hinfC _ hWo (by
    rintro ⟨p, _, hp⟩; exact OnePoint.coe_ne_infty p hp)
  obtain ⟨p, rfl⟩ := hCR hqC
  have hpμ : p.ord ≤ μ := (hμ ⟨p, hqC, rfl⟩).le
  exact hqW ⟨p, hpμ, rfl⟩

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  rintro ⟨f, z, hfinj, hftend⟩
  induction z using OnePoint.rec with
  | infty =>
    let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) '' (OnePoint.some ⁻¹' range f)
    have hDcnt : D.Countable := ((countable_range f).preimage OnePoint.coe_injective).image _
    obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
    have hWo : IsOpen (((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ μ})ᶜ) :=
      (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic μ).isOpen
        (OrdEfimovL.isCompact_Iic μ)).isClosed.isOpen_compl
    obtain ⟨N, hN⟩ := eventually_atTop.1
      ((tendsto_nhds.1 hftend) _ hWo (by rintro ⟨p, _, hp⟩; exact OnePoint.coe_ne_infty p hp))
    have hEq : ∀ k ≥ N, f k = (∞ : Space h) := fun k hk ↦ by
      have hfk := hN k hk
      cases hfk' : f k with
      | none => rfl
      | some p =>
        exfalso
        have hpμ : p.ord ≤ μ := (hμ ⟨p, ⟨k, hfk'⟩, rfl⟩).le
        exact hfk ⟨p, hpμ, hfk'.symm⟩
    exact Nat.ne_of_lt (Nat.lt_succ_self N)
      (hfinj ((hEq N le_rfl).trans (hEq (N + 1) (Nat.le_succ N)).symm))
  | coe p =>
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1
      ((tendsto_nhds.1 hftend) (range OnePoint.some) OnePoint.isOpenEmbedding_coe.isOpen_range
        ⟨p, rfl⟩)
    choose g hg using fun k : ℕ ↦ hN₀ (N₀ + k) (Nat.le_add_right N₀ k)
    have hginj : Injective g := fun i j hij ↦ by
      have hEq : f (N₀ + i) = f (N₀ + j) :=
        (hg i).symm.trans ((congrArg OnePoint.some hij).trans (hg j))
      have := hfinj hEq
      omega
    have hgtend : Tendsto g atTop (𝓝 p) := by
      rw [OnePoint.isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff]
      have hEq : OnePoint.some ∘ g = fun k ↦ f (N₀ + k) := funext hg
      rw [hEq]
      have hshift : Tendsto (fun k : ℕ ↦ N₀ + k) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N₀
      exact hftend.comp hshift
    exact OrdEfimovL.not_hasNontrivialConvergentSequence h ⟨⟨g, p, hginj, hgtend⟩⟩

/-- `Space h` has no isolated points. -/
theorem noIsolatedPoints {h : Diamond} : ∀ z : Space h, ¬IsOpen ({z} : Set (Space h)) := by
  intro z hzo
  induction z using OnePoint.rec with
  | infty =>
    have hKc : IsCompact ((OnePoint.some ⁻¹' ({∞} : Set (Space h)))ᶜ : Set (OrdEfimovL h)) :=
      ((OnePoint.isOpen_iff_of_mem (rfl : (∞ : Space h) ∈ ({∞} : Set (Space h)))).1 hzo).2
    have huniv : ((OnePoint.some ⁻¹' ({∞} : Set (Space h)))ᶜ : Set (OrdEfimovL h)) = Set.univ := by
      ext p
      simp only [mem_compl_iff, mem_univ, iff_true]
      exact OnePoint.coe_ne_infty p
    rw [huniv] at hKc
    obtain ⟨α, hα⟩ := OrdEfimovL.exists_Iic_of_isCompact hKc
    exact not_le_of_gt (Order.lt_succ_of_not_isMax (ordStage_not_isMax α))
      (hα (mem_univ ⟨Order.succ α, fedKernelBasePt h⟩))
  | coe p =>
    apply OrdEfimovL.noIsolatedPoints h p
    have hEq : ({p} : Set (OrdEfimovL h)) = OnePoint.some ⁻¹' {OnePoint.some p} := by
      ext q; simp only [mem_singleton_iff, mem_preimage, OnePoint.coe_injective.eq_iff]
    rw [hEq]
    exact hzo.preimage OnePoint.continuous_coe

/-- `Space h` has no `G_δ`-points. -/
theorem noGDeltaPoints {h : Diamond} : NoGDeltaPoints (Space h) :=
  noGDeltaPoints_of_compact_t2_perfect_not_conv noIsolatedPoints not_hasNontrivialConvergentSequence

/-- The capped closed subspace `(OnePoint.some '' {p | p.ord ≤ μ}) ∪ {∞}` of
`EfimovNonTightOrd.Space h`. -/
private def capSet {h : Diamond} (μ : OrdStage) : Set (Space h) :=
  ((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ μ}) ∪ {(∞ : Space h)}

private theorem isClosed_capSet {h : Diamond} (μ : OrdStage) : IsClosed (capSet (h := h) μ) :=
  (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic μ).isOpen
    (OrdEfimovL.isCompact_Iic μ)).isClosed.union isClosed_singleton

private theorem countablyTightSpace_capSet {h : Diamond} (μ : OrdStage) :
    CountablyTightSpace (capSet (h := h) μ) where
  out A z hz := by
    rcases z with ⟨z0, hz0⟩
    induction z0 using OnePoint.rec with
    | infty =>
      have hiso : IsOpen ({(⟨∞, hz0⟩ : capSet (h := h) μ)} : Set (capSet (h := h) μ)) := by
        rw [isOpen_induced_iff]
        refine ⟨((OnePoint.some : OrdEfimovL h → Space h) '' {p | p.ord ≤ μ})ᶜ,
          (isClopen_coe_of_compact_open (OrdEfimovL.isClopen_Iic μ).isOpen
            (OrdEfimovL.isCompact_Iic μ)).isClosed.isOpen_compl, ?_⟩
        ext ⟨q, hq⟩
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
        constructor
        · intro hnot
          rcases hq with hmem | rfl
          · exact (hnot hmem).elim
          · rfl
        · rintro hEq ⟨p, _, hp⟩
          exact OnePoint.coe_ne_infty p (hp.trans (congrArg Subtype.val hEq))
      have hmem : (⟨∞, hz0⟩ : capSet (h := h) μ) ∈ A := by
        obtain ⟨q, hq, hqA⟩ := mem_closure_iff.1 hz _ hiso rfl
        exact mem_singleton_iff.1 hq ▸ hqA
      exact ⟨{⟨∞, hz0⟩}, singleton_subset_iff.2 hmem, countable_singleton _, subset_closure rfl⟩
    | coe p =>
      have hpcl' :
          p ∈ closure ((OnePoint.some : OrdEfimovL h → Space h) ⁻¹' (Subtype.val '' A)) := by
        rw [mem_closure_iff]
        intro U hUo hpU
        have hopen : IsOpen (Subtype.val ⁻¹' ((OnePoint.some : OrdEfimovL h → Space h) '' U) :
            Set (capSet (h := h) μ)) :=
          (OnePoint.isOpenEmbedding_coe.isOpenMap U hUo).preimage
            (continuous_subtypeVal : Continuous (Subtype.val : capSet (h := h) μ → Space h))
        obtain ⟨q, ⟨r, hrU, hrq⟩, hqA⟩ := mem_closure_iff.1 hz _ hopen ⟨p, hpU, rfl⟩
        exact ⟨r, hrU, q, hqA, hrq.symm⟩
      obtain ⟨D, hDsub, hDcnt, hpD⟩ :=
        (OrdEfimovL.countablyTightSpace h).out _ p hpcl'
      let C : Set (capSet (h := h) μ) :=
        {q : capSet (h := h) μ | ∃ r ∈ D, OnePoint.some r = q.val}
      have hCA : C ⊆ A := by
        rintro q ⟨r, hrD, hrq⟩
        obtain ⟨q', hq'A, hq'Eq⟩ := hDsub hrD
        exact (Subtype.ext (hq'Eq.trans hrq)) ▸ hq'A
      have hCcnt : C.Countable := by
        have hsub : Subtype.val '' C ⊆ (OnePoint.some : OrdEfimovL h → Space h) '' D := by
          rintro _ ⟨q, ⟨r, hrD, hrq⟩, rfl⟩
          exact ⟨r, hrD, hrq⟩
        have hcnt' : (Subtype.val '' C).Countable := (hDcnt.image _).mono hsub
        exact (hcnt'.preimage Subtype.val_injective).mono (subset_preimage_image Subtype.val C)
      refine ⟨C, hCA, hCcnt, mem_closure_iff.2 fun V hVo hpV ↦ ?_⟩
      rw [isOpen_induced_iff] at hVo
      obtain ⟨W, hWo, rfl⟩ := hVo
      obtain ⟨r, hrW, hrD⟩ := mem_closure_iff.1 hpD (OnePoint.some ⁻¹' W)
        (hWo.preimage OnePoint.continuous_coe) hpV
      obtain ⟨q, _, hqr⟩ := hDsub hrD
      exact ⟨q, by change q.val ∈ W; rw [hqr]; exact hrW, r, hrD, hqr.symm⟩

/-- For any compact Hausdorff countably tight `Y : Type`, `EfimovNonTightOrd.Space h × Y` contains
no copy of `βℕ`. -/
theorem not_containsBetaNat_prod {h : Diamond} {Y : Type} [TopologicalSpace Y]
    [CountablyTightSpace Y] :
    ¬ContainsBetaNat (Space h × Y) := by
  rintro ⟨e, he⟩
  let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) ''
    (OnePoint.some ⁻¹' range (fun n : ℕ ↦ (e (pure n)).1))
  have hDcnt : D.Countable := ((countable_range _).preimage OnePoint.coe_injective).image _
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
  let K : Set (Space h × Y) := capSet (h := h) μ ×ˢ Set.univ
  have hKcl : IsClosed K := (isClosed_capSet μ).prod isClosed_univ
  have hsub : range e ⊆ K := by
    have hpure : ∀ n : ℕ, e (pure n) ∈ K := fun n ↦ ⟨by
      cases h1 : (e (pure n)).1 with
      | none => exact Or.inr rfl
      | some p =>
        have hpμ : p.ord ≤ μ := (hμ ⟨p, ⟨n, h1⟩, rfl⟩).le
        exact Or.inl ⟨p, hpμ, rfl⟩, trivial⟩
    have hpre : (Set.univ : Set (Ultrafilter ℕ)) ⊆ e ⁻¹' K := by
      rw [← denseRange_pure.closure_eq]
      exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hpure n) (hKcl.preimage he.continuous)
    rintro _ ⟨u, rfl⟩
    exact hpre (mem_univ u)
  have : CompactSpace (capSet (h := h) μ) :=
    isCompact_iff_compactSpace.1 (isClosed_capSet μ).isCompact
  have : CountablyTightSpace (capSet (h := h) μ) := countablyTightSpace_capSet μ
  have : CountablyTightSpace (capSet (h := h) μ × Y) :=
    CompactHausdorff.product_countablyTight_of_compact_t2
  let f : Ultrafilter ℕ → capSet (h := h) μ × Y := fun u ↦ (⟨(e u).1, (hsub ⟨u, rfl⟩).1⟩, (e u).2)
  have hf_emb : IsEmbedding f :=
    (IsEmbedding.subtypeVal.prodMap IsEmbedding.id).of_comp_iff.1 he
  exact CompactHausdorff.containsBetaNat_not_countablyTight (X := capSet (h := h) μ × Y)
    (h := ⟨⟨f, hf_emb⟩⟩) inferInstance

/-- `EfimovNonTightOrd.Space h` itself contains no copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  intro hβ
  have : CountablyTightSpace Unit := ⟨fun A x hx ↦ ⟨A, Subset.rfl, Set.to_countable A, hx⟩⟩
  have hemb : IsEmbedding (fun z : Space h ↦ (z, ())) :=
    ⟨.of_comp (continuous_id.prodMk continuous_const) continuous_fst .id,
      fun _ _ hEq ↦ (Prod.mk.inj hEq).1⟩
  exact not_containsBetaNat_prod (Y := Unit) (containsBetaNat_of_emb hemb)

private def adSubtypeIncl {Y : Type u} {M : Set Y}
    (p : AlexandroffDuplicate M) : AlexandroffDuplicate Y := (p.1.val, p.2)

private theorem isClosedEmbedding_alexandroffDuplicate_subtype {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] {M : Set Y} (hM : IsClosed M) :
    IsClosedEmbedding (adSubtypeIncl (Y := Y) (M := M)) := by
  have : CompactSpace M := isCompact_iff_compactSpace.1 hM.isCompact
  have : CompactSpace (AlexandroffDuplicate M) := inferInstance
  have hcont : Continuous (adSubtypeIncl (Y := Y) (M := M)) := by
    refine continuous_generateFrom_iff.2 ?_
    rintro W ((⟨U, hUo, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩)
    · exact AlexandroffDuplicate.isOpen_fst_preimage (hUo.preimage continuous_subtypeVal)
    · by_cases hyM : y ∈ M
      · convert AlexandroffDuplicate.isOpen_singleton_outer (⟨y, hyM⟩ : M) using 1
        ext ⟨⟨x, hx⟩, b⟩
        exact ⟨fun hEq ↦ Prod.ext (Subtype.ext (Prod.mk.inj hEq).1) (Prod.mk.inj hEq).2,
          fun hEq ↦ Prod.ext (congrArg Subtype.val (Prod.mk.inj hEq).1) (Prod.mk.inj hEq).2⟩
      · convert (isOpen_empty (X := AlexandroffDuplicate M)) using 1
        ext ⟨⟨x, hx⟩, b⟩
        exact ⟨fun hEq ↦ hyM ((Prod.mk.inj hEq).1 ▸ hx), False.elim⟩
    · by_cases hyM : y ∈ M
      · convert AlexandroffDuplicate.isOpen_compl_singleton_outer (⟨y, hyM⟩ : M) using 1
        ext ⟨⟨x, hx⟩, b⟩
        exact not_congr
          ⟨fun hEq ↦ Prod.ext (Subtype.ext (Prod.mk.inj hEq).1) (Prod.mk.inj hEq).2,
           fun hEq ↦ Prod.ext (congrArg Subtype.val (Prod.mk.inj hEq).1) (Prod.mk.inj hEq).2⟩
      · convert (isOpen_univ (X := AlexandroffDuplicate M)) using 1
        ext ⟨⟨x, hx⟩, b⟩
        exact ⟨fun _ ↦ trivial, fun _ hEq ↦ hyM ((Prod.mk.inj hEq).1 ▸ hx)⟩
  exact hcont.isClosedEmbedding fun ⟨⟨x₁, _⟩, b₁⟩ ⟨⟨x₂, _⟩, b₂⟩ hEq ↦
    Prod.ext (Subtype.ext (Prod.mk.inj hEq).1) (Prod.mk.inj hEq).2

/-- For any compact Hausdorff countably tight `Y : Type`,
`AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Y` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_ad_prod {h : Diamond} {Y : Type} [TopologicalSpace Y]
    [CountablyTightSpace Y] :
    ¬ContainsBetaNat (AlexandroffDuplicate (Space h) × Y) := by
  rintro ⟨e, he⟩
  let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) ''
    (OnePoint.some ⁻¹' range (fun n : ℕ ↦ AlexandroffDuplicate.fst (e (pure n)).1))
  have hDcnt : D.Countable := ((countable_range _).preimage OnePoint.coe_injective).image _
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
  let M := capSet (h := h) μ
  have hMcl : IsClosed M := isClosed_capSet μ
  let A_M : Set (AlexandroffDuplicate (Space h)) := AlexandroffDuplicate.fst ⁻¹' M
  have hAMcl : IsClosed A_M := hMcl.preimage AlexandroffDuplicate.continuous_fst
  have hsub : range e ⊆ A_M ×ˢ Set.univ := by
    have hpure : ∀ n : ℕ, e (pure n) ∈ A_M ×ˢ Set.univ := fun n ↦ ⟨by
      change AlexandroffDuplicate.fst (e (pure n)).1 ∈ M
      cases h1 : AlexandroffDuplicate.fst (e (pure n)).1 with
      | none => exact Or.inr rfl
      | some p =>
        have hpμ : p.ord ≤ μ := (hμ ⟨p, ⟨n, h1⟩, rfl⟩).le
        exact Or.inl ⟨p, hpμ, rfl⟩, trivial⟩
    have hpre : (Set.univ : Set (Ultrafilter ℕ)) ⊆ e ⁻¹' (A_M ×ˢ Set.univ) := by
      rw [← denseRange_pure.closure_eq]
      exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hpure n)
        ((hAMcl.prod isClosed_univ).preimage he.continuous)
    rintro _ ⟨u, rfl⟩; exact hpre (mem_univ u)
  have : CompactSpace M := isCompact_iff_compactSpace.1 hMcl.isCompact
  have : T2Space M := inferInstance
  have : CountablyTightSpace M := countablyTightSpace_capSet μ
  have : CompactSpace (AlexandroffDuplicate M) := inferInstance
  have : T2Space (AlexandroffDuplicate M) := inferInstance
  have : CountablyTightSpace (AlexandroffDuplicate M) :=
    EfimovDiversity.countablyTightSpace_alexandroffDuplicate
  have hincl_emb : IsClosedEmbedding (adSubtypeIncl (Y := Space h) (M := M)) :=
    isClosedEmbedding_alexandroffDuplicate_subtype hMcl
  have : CountablyTightSpace (AlexandroffDuplicate M × Y) :=
    CompactHausdorff.product_countablyTight_of_compact_t2
  let f : Ultrafilter ℕ → AlexandroffDuplicate M × Y :=
    fun u ↦ ((⟨(e u).1.1, (hsub ⟨u, rfl⟩).1⟩, (e u).1.2), (e u).2)
  have hf_emb : IsEmbedding f :=
    (hincl_emb.isEmbedding.prodMap IsEmbedding.id).of_comp_iff.1 he
  exact CompactHausdorff.containsBetaNat_not_countablyTight
    (X := AlexandroffDuplicate M × Y) (h := ⟨⟨f, hf_emb⟩⟩) inferInstance

/-- For any compact Hausdorff countably tight `Y : Type` with `y₀ : Y`,
`PointedCone (EfimovNonTightOrd.Space h) Y y₀` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_pointedCone {h : Diamond} {Y : Type} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CountablyTightSpace Y] {y₀ : Y} :
    ¬ContainsBetaNat (PointedCone (Space h) Y y₀) := by
  rintro ⟨e, he⟩
  have : T2Space (PointedCone (Space h) Y y₀) := PointedCone.t2Space
  let coord : PointedCone (Space h) Y y₀ → Space h
    | none => (∞ : Space h)
    | some p => p.1
  let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) ''
    (OnePoint.some ⁻¹' range (fun n : ℕ ↦ coord (e (pure n))))
  have hDcnt : D.Countable := ((countable_range _).preimage OnePoint.coe_injective).image _
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
  let M := capSet (h := h) μ
  have hMcl : IsClosed M := isClosed_capSet μ
  have : Nonempty M := ⟨⟨∞, Or.inr rfl⟩⟩
  have : CompactSpace M := isCompact_iff_compactSpace.1 hMcl.isCompact
  have : T2Space M := inferInstance
  have : CountablyTightSpace M := countablyTightSpace_capSet μ
  have : CompactSpace (PointedCone M Y y₀) := PointedCone.compactSpace
  have : T2Space (PointedCone M Y y₀) := PointedCone.t2Space
  have : CountablyTightSpace (PointedCone M Y y₀) := pointedCone_countablyTightSpace
  let incl : PointedCone M Y y₀ → PointedCone (Space h) Y y₀
    | none => none
    | some p => some (p.1.val, p.2)
  have hincl_cont : Continuous incl := by
    rw [continuous_def]
    intro W hWo
    refine (PointedCone.isOpen_iff _).2 ⟨?_, fun ha ↦ ?_⟩
    · have hEq : PointedCone.of ⁻¹' (incl ⁻¹' W) =
          (Prod.map Subtype.val id) ⁻¹' (PointedCone.of ⁻¹' W) := rfl
      rw [hEq]
      exact hWo.1.preimage (continuous_subtypeVal.prodMap continuous_id)
    · obtain ⟨V, hVo, hy₀V, hVW⟩ := hWo.2 ha
      exact ⟨V, hVo, hy₀V, fun p hp ↦ hVW (p.1.val, p.2) hp⟩
  have hincl_emb : IsClosedEmbedding incl :=
    hincl_cont.isClosedEmbedding fun a b hEq ↦ by
      cases a <;> cases b
      · rfl
      · simp only [ne_eq, reduceCtorEq, incl] at hEq
      · simp only [ne_eq, reduceCtorEq, incl] at hEq
      · have hp := Option.some.inj hEq
        exact congrArg Option.some (Prod.ext (Subtype.ext (Prod.mk.inj hp).1) (Prod.mk.inj hp).2)
  have hsub : range e ⊆ range incl := by
    have hpure : ∀ n : ℕ, e (pure n) ∈ range incl := fun n ↦ by
      cases h1 : e (pure n) with
      | none => exact ⟨none, rfl⟩
      | some p =>
        have hpM : p.1 ∈ M := by
          cases h2 : p.1 with
          | none => exact Or.inr rfl
          | some q =>
            have hqμ : q.ord ≤ μ := (hμ ⟨q, ⟨n, by simp only [ne_eq, h1, h2, coord]; rfl⟩, rfl⟩).le
            exact Or.inl ⟨q, hqμ, rfl⟩
        exact ⟨some (⟨p.1, hpM⟩, p.2), rfl⟩
    have hpre : (Set.univ : Set (Ultrafilter ℕ)) ⊆ e ⁻¹' range incl := by
      rw [← denseRange_pure.closure_eq]
      exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hpure n)
        (hincl_emb.isClosed_range.preimage he.continuous)
    rintro _ ⟨u, rfl⟩; exact hpre (mem_univ u)
  choose ψ hψ using fun u : Ultrafilter ℕ ↦ hsub ⟨u, rfl⟩
  have hψ_emb : IsEmbedding ψ :=
    hincl_emb.isEmbedding.of_comp_iff.1 (by rwa [show incl ∘ ψ = e from funext hψ])
  exact CompactHausdorff.containsBetaNat_not_countablyTight
    (X := PointedCone M Y y₀) (h := ⟨⟨ψ, hψ_emb⟩⟩) inferInstance

/-- For any compact Hausdorff countably tight `Y : Type` with `y₀ : Y`,
`PointedCone (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) Y y₀` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_ad_pointedCone {h : Diamond} {Y : Type} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CountablyTightSpace Y] {y₀ : Y} :
    ¬ContainsBetaNat (PointedCone (AlexandroffDuplicate (Space h)) Y y₀) := by
  rintro ⟨e, he⟩
  have : T2Space (PointedCone (AlexandroffDuplicate (Space h)) Y y₀) := PointedCone.t2Space
  let coord : PointedCone (AlexandroffDuplicate (Space h)) Y y₀ → Space h
    | none => (∞ : Space h)
    | some p => AlexandroffDuplicate.fst p.1
  let D : Set OrdStage := (fun p : OrdEfimovL h ↦ p.ord) ''
    (OnePoint.some ⁻¹' range (fun n : ℕ ↦ coord (e (pure n))))
  have hDcnt : D.Countable := ((countable_range _).preimage OnePoint.coe_injective).image _
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable hDcnt
  let M := capSet (h := h) μ
  have hMcl : IsClosed M := isClosed_capSet μ
  have : Nonempty M := ⟨⟨∞, Or.inr rfl⟩⟩
  have : CompactSpace M := isCompact_iff_compactSpace.1 hMcl.isCompact
  have : T2Space M := inferInstance
  have : CountablyTightSpace M := countablyTightSpace_capSet μ
  have : Nonempty (AlexandroffDuplicate M) := ⟨AlexandroffDuplicate.inner ⟨∞, Or.inr rfl⟩⟩
  have : CompactSpace (AlexandroffDuplicate M) := inferInstance
  have : T2Space (AlexandroffDuplicate M) := inferInstance
  have : CountablyTightSpace (AlexandroffDuplicate M) :=
    EfimovDiversity.countablyTightSpace_alexandroffDuplicate
  have : CompactSpace (PointedCone (AlexandroffDuplicate M) Y y₀) := PointedCone.compactSpace
  have : T2Space (PointedCone (AlexandroffDuplicate M) Y y₀) := PointedCone.t2Space
  have : CountablyTightSpace (PointedCone (AlexandroffDuplicate M) Y y₀) :=
    pointedCone_countablyTightSpace
  let inclAD : AlexandroffDuplicate M → AlexandroffDuplicate (Space h) :=
    adSubtypeIncl (Y := Space h) (M := M)
  have hinclAD_cont : Continuous inclAD :=
    (isClosedEmbedding_alexandroffDuplicate_subtype hMcl).continuous
  let incl : PointedCone (AlexandroffDuplicate M) Y y₀ →
      PointedCone (AlexandroffDuplicate (Space h)) Y y₀
    | none => none
    | some p => some (inclAD p.1, p.2)
  have hincl_cont : Continuous incl := by
    rw [continuous_def]
    intro W hWo
    refine (PointedCone.isOpen_iff _).2 ⟨?_, fun ha ↦ ?_⟩
    · have hEq : PointedCone.of ⁻¹' (incl ⁻¹' W) =
          (Prod.map inclAD id) ⁻¹' (PointedCone.of ⁻¹' W) := rfl
      rw [hEq]
      exact hWo.1.preimage (hinclAD_cont.prodMap continuous_id)
    · obtain ⟨V, hVo, hy₀V, hVW⟩ := hWo.2 ha
      exact ⟨V, hVo, hy₀V, fun p hp ↦ hVW (inclAD p.1, p.2) hp⟩
  have hincl_emb : IsClosedEmbedding incl :=
    hincl_cont.isClosedEmbedding fun a b hEq ↦ by
      cases a <;> cases b
      · rfl
      · simp only [ne_eq, reduceCtorEq, incl] at hEq
      · simp only [ne_eq, reduceCtorEq, incl] at hEq
      · have hp := Option.some.inj hEq
        have h1 := Prod.mk.inj hp
        have h1' : (inclAD _).1 = (inclAD _).1 ∧ (inclAD _).2 = (inclAD _).2 :=
          ⟨congrArg (fun p : AlexandroffDuplicate (Space h) ↦ p.1) h1.1,
           congrArg (fun p : AlexandroffDuplicate (Space h) ↦ p.2) h1.1⟩
        exact congrArg Option.some (Prod.ext (Prod.ext (Subtype.ext h1'.1) h1'.2) h1.2)
  have hsub : range e ⊆ range incl := by
    have hpure : ∀ n : ℕ, e (pure n) ∈ range incl := fun n ↦ by
      cases h1 : e (pure n) with
      | none => exact ⟨none, rfl⟩
      | some p =>
        have hpM : AlexandroffDuplicate.fst p.1 ∈ M := by
          cases h2 : AlexandroffDuplicate.fst p.1 with
          | none => exact Or.inr rfl
          | some q =>
            have hqμ : q.ord ≤ μ := (hμ ⟨q, ⟨n, by simp only [ne_eq, h1, h2, coord]; rfl⟩, rfl⟩).le
            exact Or.inl ⟨q, hqμ, rfl⟩
        exact ⟨some ((⟨p.1.1, hpM⟩, p.1.2), p.2), rfl⟩
    have hpre : (Set.univ : Set (Ultrafilter ℕ)) ⊆ e ⁻¹' range incl := by
      rw [← denseRange_pure.closure_eq]
      exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hpure n)
        (hincl_emb.isClosed_range.preimage he.continuous)
    rintro _ ⟨u, rfl⟩; exact hpre (mem_univ u)
  choose ψ hψ using fun u : Ultrafilter ℕ ↦ hsub ⟨u, rfl⟩
  have hψ_emb : IsEmbedding ψ :=
    hincl_emb.isEmbedding.of_comp_iff.1 (by rwa [show incl ∘ ψ = e from funext hψ])
  exact CompactHausdorff.containsBetaNat_not_countablyTight
    (X := PointedCone (AlexandroffDuplicate M) Y y₀) (h := ⟨⟨ψ, hψ_emb⟩⟩) inferInstance

end EfimovNonTightOrd

/-! ### Shared helpers for Part 3 derived spaces (`¬T₅*`, `¬Conv` on products) -/

/-- If neither `X` nor `Y` has a nontrivial convergent sequence and both are `T₁`, then neither
does `X × Y`. -/
private theorem not_hasNontrivialConvergentSequence_prod {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space X] [T1Space Y]
    (hX : ¬HasNontrivialConvergentSequence X) (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (X × Y) := by
  have : SequentiallyDiscreteSpace X :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hX
  have : SequentiallyDiscreteSpace Y :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hY
  rintro ⟨f, ⟨x, y⟩, hfinj, hftend⟩
  have hx := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.fst ∘ f) x
    ((continuous_fst.tendsto (x, y)).comp hftend)
  have hy := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.snd ∘ f) y
    ((continuous_snd.tendsto (x, y)).comp hftend)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hx.and hy)
  have h1 : f N = (x, y) := Prod.ext (hN N le_rfl).1 (hN N le_rfl).2
  have h2 : f (N + 1) = (x, y) :=
    Prod.ext (hN (N + 1) (Nat.le_succ N)).1 (hN (N + 1) (Nat.le_succ N)).2
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (h1.trans h2.symm))

/-- Every uncountable separable space has a countable subset with a closure point outside it. -/
private theorem exists_countable_nonclosed_of_separable_uncountable {Y : Type*}
    [TopologicalSpace Y] [SeparableSpace Y] (hunc : ¬Countable Y) :
    ∃ (D : Set Y) (y₀ : Y), D.Countable ∧ y₀ ∈ closure D ∧ y₀ ∉ D := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense Y
  have hex : ∃ y₀ : Y, y₀ ∉ D := by
    by_contra hall
    push Not at hall
    have huniv : D = Set.univ := eq_univ_of_forall hall
    exact hunc (countable_univ_iff.1 (huniv ▸ hDcnt))
  obtain ⟨y₀, hy₀⟩ := hex
  exact ⟨D, y₀, hDcnt, hDdense y₀, hy₀⟩

/-- `ConnectedFedorchuk.Space h \ {fedBasePt h}` contains a countable subset with a closure point
outside it. -/
private theorem exists_countable_nonclosed_in_connFed_compl (h : Diamond) :
    ∃ (D : Set {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h})
      (y₀ : {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}),
      D.Countable ∧ y₀ ∈ closure D ∧ y₀ ∉ D := by
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  have := ConnectedFedorchuk.separableSpace (h := h)
  obtain ⟨D₀, hD₀cnt, hD₀dense⟩ := exists_countable_dense (ConnectedFedorchuk.Space h)
  let D : Set {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h} := Subtype.val ⁻¹' D₀
  have hDcnt : D.Countable := hD₀cnt.preimage Subtype.val_injective
  have hDdense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    have hV'o : IsOpen (V \ {fedBasePt h}) := hVo.sdiff isClosed_singleton
    obtain ⟨d, ⟨hdV, hdne⟩, hdD₀⟩ := hD₀dense.inter_open_nonempty _ hV'o ⟨x.val, hxU, x.property⟩
    exact ⟨⟨d, hdne⟩, hdV, hdD₀⟩
  have hunc : ¬Countable {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h} := fun hc ↦ by
    have huniv : (Set.univ : Set (ConnectedFedorchuk.Space h)).Countable := by
      have hEq : (Set.univ : Set (ConnectedFedorchuk.Space h)) =
          {fedBasePt h} ∪ range (Subtype.val : {y // y ≠ fedBasePt h} → _) := by
        ext y; by_cases h : y = fedBasePt h <;> simp [h]
      rw [hEq]
      exact (countable_singleton _).union (countable_range _)
    exact ConnectedFedorchuk.not_countable (h := h) (countable_univ_iff.1 huniv)
  have hex : ∃ y₀, y₀ ∉ D := by
    by_contra hall
    push Not at hall
    exact hunc (countable_univ_iff.1 ((eq_univ_of_forall hall) ▸ hDcnt))
  obtain ⟨y₀, hy₀⟩ := hex
  exact ⟨D, y₀, hDcnt, hDdense y₀, hy₀⟩

/-- `PointedCone (EfimovNonTightOrd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)` is not
completely normal (`¬T₅*`). -/
private theorem not_completelyNormalSpace_ordCone (h : Diamond) :
    ¬CompletelyNormalSpace
      (PointedCone (EfimovNonTightOrd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := by
  intro hCN
  have := ConnectedFedorchuk.instT2Space h
  have : CompletelyNormalSpace
      (EfimovNonTightOrd.Space h × {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}) :=
    completelyNormalSpace_of_emb PointedCone.isOpenEmbedding_of.isEmbedding
  obtain ⟨D, y₀, hDcnt, hy₀cl, hy₀not⟩ := exists_countable_nonclosed_in_connFed_compl h
  exact not_completelyNormalSpace_prod_of_noGDeltaPoints
    EfimovNonTightOrd.noGDeltaPoints hDcnt hy₀cl hy₀not this

/-! #### Space 3.1: `EfimovNonTightOrdProdZd` (Bucket 04c #9) -/

namespace EfimovNonTightOrdProdZd

/-- Product `EfimovNonTightOrd.Space h × Fedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type := EfimovNonTightOrd.Space h × Fedorchuk.Space h

/-- Topology on `EfimovNonTightOrdProdZd.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) :=
  inferInstanceAs (Nonempty (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  inferInstanceAs (Nontrivial (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  inferInstanceAs (ZeroDimensionalSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h))

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) :=
  have := zeroDimensionalSpace (h := h)
  have := t2Space (h := h)
  have := nontrivial (h := h)
  not_preconnectedSpace_of_nontrivial

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := Fedorchuk.weightAtMostContinuum (h := h)
  exact CompactHausdorff.weightAtMostContinuum_prod

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (f := fun z : EfimovNonTightOrd.Space h ↦ (z, Classical.arbitrary (Fedorchuk.Space h)))
      fun _ _ hEq ↦ (Prod.mk.inj hEq).1).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := fun hccc ↦
  EfimovNonTightOrd.not_ccc (h := h)
    (ccc_of_continuous_surjective continuous_fst Prod.fst_surjective hccc)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := fun hct ↦ by
  have : CountablyTightSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h) := hct
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (CompactHausdorff.product_countablyTight_left (X := EfimovNonTightOrd.Space h)
      (Y := Fedorchuk.Space h))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  intro hCN
  have hCN' : CompletelyNormalSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h) := hCN
  have := Fedorchuk.separableSpace h
  obtain ⟨D, y₀, hDcnt, hy₀cl, hy₀not⟩ :=
    exists_countable_nonclosed_of_separable_uncountable (Fedorchuk.not_countable h)
  exact not_completelyNormalSpace_prod_of_noGDeltaPoints
    EfimovNonTightOrd.noGDeltaPoints hDcnt hy₀cl hy₀not hCN'

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  exact not_hasNontrivialConvergentSequence_prod
    (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h))
    (Fedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := Fedorchuk.countablyTightSpace h
  exact EfimovNonTightOrd.not_containsBetaNat_prod

end EfimovNonTightOrdProdZd

/-! #### Space 3.2: `EfimovNonTightOrdProdConn` (Bucket 04c #7) -/

namespace EfimovNonTightOrdProdConn

/-- Product `EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type := EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h

/-- Topology on `EfimovNonTightOrdProdConn.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := ConnectedFedorchuk.instCompactSpace h
  inferInstanceAs (CompactSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h))

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  inferInstanceAs (T2Space (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h))

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) :=
  have := ConnectedFedorchuk.instNonempty h
  inferInstanceAs (Nonempty (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h))

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := ConnectedFedorchuk.instNonempty h
  inferInstanceAs (Nontrivial (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h))

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun hZD ↦ by
  have : ZeroDimensionalSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h) := hZD
  let ι : ConnectedFedorchuk.Space h → EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h :=
    fun y ↦ ((∞ : EfimovNonTightOrd.Space h), y)
  have hemb : IsEmbedding ι :=
    ⟨.of_comp (continuous_const.prodMk continuous_id) continuous_snd .id,
      fun _ _ hEq ↦ (Prod.mk.inj hEq).2⟩
  exact ConnectedFedorchuk.not_zeroDimensionalSpace (h := h)
    (zeroDimensionalSpace_of_isInducing hemb.isInducing)

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) := fun hP ↦ by
  have := ConnectedFedorchuk.instNonempty h
  have : PreconnectedSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h) := hP
  have h1 : PreconnectedSpace (EfimovNonTightOrd.Space h) :=
    ⟨by
      rw [← (Prod.fst_surjective (β := ConnectedFedorchuk.Space h)).range_eq]
      exact isPreconnected_range continuous_fst⟩
  exact not_preconnectedSpace_of_nontrivial h1

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  exact CompactHausdorff.weightAtMostContinuum_prod

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (f := fun z : EfimovNonTightOrd.Space h ↦ (z, fedBasePt h))
      fun _ _ hEq ↦ (Prod.mk.inj hEq).1).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := fun hccc ↦
  have := ConnectedFedorchuk.instNonempty h
  EfimovNonTightOrd.not_ccc (h := h)
    (ccc_of_continuous_surjective continuous_fst Prod.fst_surjective hccc)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := fun hct ↦ by
  have := ConnectedFedorchuk.instNonempty h
  have : CountablyTightSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h) := hct
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (CompactHausdorff.product_countablyTight_left (X := EfimovNonTightOrd.Space h)
      (Y := ConnectedFedorchuk.Space h))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  intro hCN
  have := ConnectedFedorchuk.instT2Space h
  have hCN' : CompletelyNormalSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h) := hCN
  have := ConnectedFedorchuk.separableSpace (h := h)
  obtain ⟨D, y₀, hDcnt, hy₀cl, hy₀not⟩ :=
    exists_countable_nonclosed_of_separable_uncountable (ConnectedFedorchuk.not_countable (h := h))
  exact not_completelyNormalSpace_prod_of_noGDeltaPoints
    EfimovNonTightOrd.noGDeltaPoints hDcnt hy₀cl hy₀not hCN'

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact not_hasNontrivialConvergentSequence_prod
    (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  exact EfimovNonTightOrd.not_containsBetaNat_prod

end EfimovNonTightOrdProdConn

/-! #### Space 3.3: `EfimovNonTightOrdCone` (Bucket 04c #8) -/

namespace EfimovNonTightOrdCone

/-- Pointed Fedorchuk cone over `EfimovNonTightOrd.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  PointedCone (EfimovNonTightOrd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `EfimovNonTightOrdCone.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by exact PointedCone.nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact PointedCone.nontrivial y₁ hy₁

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) :=
  have := preconnectedSpace (h := h)
  ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  have := t2Space (h := h)
  have := nontrivial (h := h)
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  exact PointedCone.weightAtMostContinuum

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (PointedCone.isEmbedding_slice
      (X := EfimovNonTightOrd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁).injective).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  intro hccc
  have := ConnectedFedorchuk.instT2Space h
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  refine EfimovNonTightOrd.not_ccc (h := h) fun ℱ hℱo hℱd ↦ ?_
  let emb : Set (EfimovNonTightOrd.Space h) → Set (Space h) := fun U ↦
    PointedCone.of '' (U ×ˢ (Set.univ : Set {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}))
  have hemb_open : ∀ U ∈ ℱ, IsOpen (emb U) := fun U hU ↦
    PointedCone.isOpen_image_of ((hℱo U hU).1.prod isOpen_univ)
  have hemb_ne : ∀ U ∈ ℱ, (emb U).Nonempty := fun U hU ↦ by
    obtain ⟨x, hxU⟩ := (hℱo U hU).2
    exact ⟨PointedCone.of (x, ⟨y₁, hy₁⟩), (x, ⟨y₁, hy₁⟩), ⟨hxU, trivial⟩, rfl⟩
  have hemb_inj : InjOn emb ℱ := fun U₁ hU₁ U₂ hU₂ hEq ↦ by
    ext x
    constructor
    · intro hx1
      have hm : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ emb U₂ :=
        hEq ▸ ⟨(x, ⟨y₁, hy₁⟩), ⟨hx1, trivial⟩, rfl⟩
      rcases hm with ⟨p, ⟨hpU₂, _⟩, hpEq⟩
      exact (Prod.mk.inj (PointedCone.of_injective hpEq)).1 ▸ hpU₂
    · intro hx2
      have hm : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ emb U₁ :=
        hEq.symm ▸ ⟨(x, ⟨y₁, hy₁⟩), ⟨hx2, trivial⟩, rfl⟩
      rcases hm with ⟨p, ⟨hpU₁, _⟩, hpEq⟩
      exact (Prod.mk.inj (PointedCone.of_injective hpEq)).1 ▸ hpU₁
  have hcnt := hccc (emb '' ℱ) (by rintro _ ⟨U, hU, rfl⟩; exact ⟨hemb_open U hU, hemb_ne U hU⟩) (by
    rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
    change Disjoint (emb U₁) (emb U₂)
    rw [disjoint_left]
    rintro _ ⟨p₁, ⟨hp₁, _⟩, rfl⟩ ⟨p₂, ⟨hp₂, _⟩, hpEq⟩
    have h12 := Prod.mk.inj (PointedCone.of_injective hpEq)
    exact disjoint_left.1 (hℱd hU₁ hU₂ (fun h ↦ hne (congrArg emb h))) hp₁ (h12.1 ▸ hp₂))
  have : Countable (emb '' ℱ) := hcnt.to_subtype
  exact Set.countable_coe_iff.1
    (Function.Injective.countable (f := fun U : ℱ ↦
      (⟨emb U.val, mem_image_of_mem emb U.property⟩ : ↥(emb '' ℱ)))
      fun U₁ U₂ hEq ↦ Subtype.ext (hemb_inj U₁.property U₂.property (congrArg Subtype.val hEq)))

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := by
  intro hct
  have : CountablyTightSpace
      (PointedCone (EfimovNonTightOrd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := hct
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb (PointedCone.isEmbedding_slice
      (X := EfimovNonTightOrd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) :=
  not_completelyNormalSpace_ordCone h

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.not_hasNontrivialConvergentSequence
    (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  exact EfimovNonTightOrd.not_containsBetaNat_pointedCone

end EfimovNonTightOrdCone

/-! #### Space 3.4: `EfimovNonTightOrdADProdZd` (Bucket 04c #3) -/

namespace EfimovNonTightOrdADProdZd

/-- Product `AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h

/-- Topology on `EfimovNonTightOrdADProdZd.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs
    (TopologicalSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs
    (CompactSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h))

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs
    (T2Space (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h))

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) :=
  ⟨(AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h),
    Classical.arbitrary (Fedorchuk.Space h))⟩

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  ⟨⟨(AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h),
      Classical.arbitrary (Fedorchuk.Space h)),
    (AlexandroffDuplicate.outer (∞ : EfimovNonTightOrd.Space h),
      Classical.arbitrary (Fedorchuk.Space h)),
    fun hEq ↦ AlexandroffDuplicate.inner_ne_outer _ _ (Prod.mk.inj hEq).1⟩⟩

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  have := EfimovDiversity.zeroDimensionalSpace_alexandroffDuplicate (Y := EfimovNonTightOrd.Space h)
  inferInstanceAs
    (ZeroDimensionalSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h))

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) :=
  have := zeroDimensionalSpace (h := h)
  have := t2Space (h := h)
  have := nontrivial (h := h)
  not_preconnectedSpace_of_nontrivial

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) := by
  intro hw
  have : Nonempty (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ⟨AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h)⟩
  have h1 : WeightAtMostContinuum (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ((CompactHausdorff.weightAtMostContinuum_prod_iff
      (A := AlexandroffDuplicate (EfimovNonTightOrd.Space h))
      (B := Fedorchuk.Space h)).1 hw).1
  exact EfimovDiversity.not_weightAtMostContinuum_alexandroffDuplicate
    (EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)) h1

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (f := fun z : EfimovNonTightOrd.Space h ↦
        (AlexandroffDuplicate.inner z, Classical.arbitrary (Fedorchuk.Space h)))
      fun _ _ hEq ↦ AlexandroffDuplicate.inner_inj.1 (Prod.mk.inj hEq).1).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := fun hccc ↦
  AlexandroffDuplicate.not_countableChainCondition (EfimovNonTightOrd.not_countable (h := h))
    (ccc_of_continuous_surjective continuous_fst Prod.fst_surjective hccc)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := fun hct ↦ by
  have : CountablyTightSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h) := hct
  have : CountablyTightSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    CompactHausdorff.product_countablyTight_left
      (X := AlexandroffDuplicate (EfimovNonTightOrd.Space h)) (Y := Fedorchuk.Space h)
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb EfimovDiversity.isEmbedding_inner)

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := fun hCN ↦ by
  have : CompletelyNormalSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × Fedorchuk.Space h) := hCN
  have h1 : CompletelyNormalSpace (EfimovNonTightOrd.Space h × Fedorchuk.Space h) :=
    completelyNormalSpace_of_emb (EfimovDiversity.isEmbedding_inner.prodMap IsEmbedding.id)
  exact EfimovNonTightOrdProdZd.not_completelyNormalSpace (h := h) h1

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  exact not_hasNontrivialConvergentSequence_prod
    (EfimovDiversity.not_hasNontrivialConvergentSequence_alexandroffDuplicate
      (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h)))
    (Fedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := Fedorchuk.countablyTightSpace h
  exact EfimovNonTightOrd.not_containsBetaNat_ad_prod

end EfimovNonTightOrdADProdZd

/-! #### Space 3.5: `EfimovNonTightOrdADProdConn` (Bucket 04c #1) -/

namespace EfimovNonTightOrdADProdConn

/-- Product `AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h`
(`Type 0`). -/
def Space (h : Diamond) : Type :=
  AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h

/-- Topology on `EfimovNonTightOrdADProdConn.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs
    (TopologicalSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := ConnectedFedorchuk.instCompactSpace h
  inferInstanceAs
    (CompactSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h))

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  inferInstanceAs
    (T2Space (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h))

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) :=
  ⟨(AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h), fedBasePt h)⟩

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  ⟨⟨(AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h), fedBasePt h),
    (AlexandroffDuplicate.outer (∞ : EfimovNonTightOrd.Space h), fedBasePt h),
    fun hEq ↦ AlexandroffDuplicate.inner_ne_outer _ _ (Prod.mk.inj hEq).1⟩⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun hZD ↦ by
  have : ZeroDimensionalSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h) := hZD
  let ι : ConnectedFedorchuk.Space h →
      AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h :=
    fun y ↦ (AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h), y)
  have hemb : IsEmbedding ι :=
    ⟨.of_comp (continuous_const.prodMk continuous_id) continuous_snd .id,
      fun _ _ hEq ↦ (Prod.mk.inj hEq).2⟩
  exact ConnectedFedorchuk.not_zeroDimensionalSpace (h := h)
    (zeroDimensionalSpace_of_isInducing hemb.isInducing)

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) := fun hP ↦ by
  have := ConnectedFedorchuk.instNonempty h
  have : PreconnectedSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h) := hP
  exact AlexandroffDuplicate.not_preconnectedSpace (Y := EfimovNonTightOrd.Space h)
    ⟨by
      rw [← (Prod.fst_surjective (β := ConnectedFedorchuk.Space h)).range_eq]
      exact isPreconnected_range continuous_fst⟩

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) := by
  intro hw
  have := ConnectedFedorchuk.instNonempty h
  have : Nonempty (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ⟨AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h)⟩
  have h1 : WeightAtMostContinuum (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ((CompactHausdorff.weightAtMostContinuum_prod_iff
      (A := AlexandroffDuplicate (EfimovNonTightOrd.Space h))
      (B := ConnectedFedorchuk.Space h)).1 hw).1
  exact EfimovDiversity.not_weightAtMostContinuum_alexandroffDuplicate
    (EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)) h1

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (f := fun z : EfimovNonTightOrd.Space h ↦ (AlexandroffDuplicate.inner z, fedBasePt h))
      fun _ _ hEq ↦ AlexandroffDuplicate.inner_inj.1 (Prod.mk.inj hEq).1).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := fun hccc ↦
  have := ConnectedFedorchuk.instNonempty h
  AlexandroffDuplicate.not_countableChainCondition (EfimovNonTightOrd.not_countable (h := h))
    (ccc_of_continuous_surjective continuous_fst Prod.fst_surjective hccc)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := fun hct ↦ by
  have := ConnectedFedorchuk.instNonempty h
  have : CountablyTightSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h) := hct
  have : CountablyTightSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    CompactHausdorff.product_countablyTight_left
      (X := AlexandroffDuplicate (EfimovNonTightOrd.Space h)) (Y := ConnectedFedorchuk.Space h)
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb EfimovDiversity.isEmbedding_inner)

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := fun hCN ↦ by
  have : CompletelyNormalSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) × ConnectedFedorchuk.Space h) := hCN
  have h1 : CompletelyNormalSpace (EfimovNonTightOrd.Space h × ConnectedFedorchuk.Space h) :=
    completelyNormalSpace_of_emb (EfimovDiversity.isEmbedding_inner.prodMap IsEmbedding.id)
  exact EfimovNonTightOrdProdConn.not_completelyNormalSpace (h := h) h1

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact not_hasNontrivialConvergentSequence_prod
    (EfimovDiversity.not_hasNontrivialConvergentSequence_alexandroffDuplicate
      (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h)))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  exact EfimovNonTightOrd.not_containsBetaNat_ad_prod

end EfimovNonTightOrdADProdConn

/-! #### Space 3.6: `EfimovNonTightOrdADCone` (Bucket 04c #2) -/

namespace EfimovNonTightOrdADCone

/-- Pointed Fedorchuk cone over `AlexandroffDuplicate (EfimovNonTightOrd.Space h)` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  PointedCone (AlexandroffDuplicate (EfimovNonTightOrd.Space h))
    (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `EfimovNonTightOrdADCone.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have : Nonempty (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ⟨AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h)⟩
  exact PointedCone.compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by exact PointedCone.nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  have : Nonempty (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ⟨AlexandroffDuplicate.inner (∞ : EfimovNonTightOrd.Space h)⟩
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact PointedCone.nontrivial y₁ hy₁

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) :=
  have := preconnectedSpace (h := h)
  ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  have := t2Space (h := h)
  have := nontrivial (h := h)
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) := by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact PointedCone.not_weightAtMostContinuum
    (EfimovDiversity.not_weightAtMostContinuum_alexandroffDuplicate
      (EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h))) y₁ hy₁

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      ((PointedCone.isEmbedding_slice
        (X := AlexandroffDuplicate (EfimovNonTightOrd.Space h))
        (Y := ConnectedFedorchuk.Space h) (y₀ := fedBasePt h) y₁ hy₁).injective.comp
          (fun _ _ hEq ↦ AlexandroffDuplicate.inner_inj.1 hEq))).trans hle)

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  intro hccc
  have := ConnectedFedorchuk.instT2Space h
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  refine AlexandroffDuplicate.not_countableChainCondition (EfimovNonTightOrd.not_countable (h := h))
    fun ℱ hℱo hℱd ↦ ?_
  let emb : Set (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) → Set (Space h) := fun U ↦
    PointedCone.of '' (U ×ˢ (Set.univ : Set {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}))
  have hemb_open : ∀ U ∈ ℱ, IsOpen (emb U) := fun U hU ↦
    PointedCone.isOpen_image_of ((hℱo U hU).1.prod isOpen_univ)
  have hemb_ne : ∀ U ∈ ℱ, (emb U).Nonempty := fun U hU ↦ by
    obtain ⟨x, hxU⟩ := (hℱo U hU).2
    exact ⟨PointedCone.of (x, ⟨y₁, hy₁⟩), (x, ⟨y₁, hy₁⟩), ⟨hxU, trivial⟩, rfl⟩
  have hemb_inj : InjOn emb ℱ := fun U₁ hU₁ U₂ hU₂ hEq ↦ by
    ext x
    constructor
    · intro hx1
      have hm : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ emb U₂ :=
        hEq ▸ ⟨(x, ⟨y₁, hy₁⟩), ⟨hx1, trivial⟩, rfl⟩
      rcases hm with ⟨p, ⟨hpU₂, _⟩, hpEq⟩
      exact (Prod.mk.inj (PointedCone.of_injective hpEq)).1 ▸ hpU₂
    · intro hx2
      have hm : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ emb U₁ :=
        hEq.symm ▸ ⟨(x, ⟨y₁, hy₁⟩), ⟨hx2, trivial⟩, rfl⟩
      rcases hm with ⟨p, ⟨hpU₁, _⟩, hpEq⟩
      exact (Prod.mk.inj (PointedCone.of_injective hpEq)).1 ▸ hpU₁
  have hcnt := hccc (emb '' ℱ) (by rintro _ ⟨U, hU, rfl⟩; exact ⟨hemb_open U hU, hemb_ne U hU⟩) (by
    rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
    change Disjoint (emb U₁) (emb U₂)
    rw [disjoint_left]
    rintro _ ⟨p₁, ⟨hp₁, _⟩, rfl⟩ ⟨p₂, ⟨hp₂, _⟩, hpEq⟩
    have h12 := Prod.mk.inj (PointedCone.of_injective hpEq)
    exact disjoint_left.1 (hℱd hU₁ hU₂ (fun h ↦ hne (congrArg emb h))) hp₁ (h12.1 ▸ hp₂))
  have : Countable (emb '' ℱ) := hcnt.to_subtype
  exact Set.countable_coe_iff.1
    (Function.Injective.countable (f := fun U : ℱ ↦
      (⟨emb U.val, mem_image_of_mem emb U.property⟩ : ↥(emb '' ℱ)))
      fun U₁ U₂ hEq ↦ Subtype.ext (hemb_inj U₁.property U₂.property (congrArg Subtype.val hEq)))

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := by
  intro hct
  have : CountablyTightSpace
      (PointedCone (AlexandroffDuplicate (EfimovNonTightOrd.Space h))
        (ConnectedFedorchuk.Space h) (fedBasePt h)) := hct
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  have h1 : CountablyTightSpace (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    countablyTightSpace_of_emb (PointedCone.isEmbedding_slice
      (X := AlexandroffDuplicate (EfimovNonTightOrd.Space h))
      (Y := ConnectedFedorchuk.Space h) (y₀ := fedBasePt h) y₁ hy₁)
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb EfimovDiversity.isEmbedding_inner)

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  intro hCN
  have := ConnectedFedorchuk.instT2Space h
  have : CompletelyNormalSpace
      (PointedCone (AlexandroffDuplicate (EfimovNonTightOrd.Space h))
        (ConnectedFedorchuk.Space h) (fedBasePt h)) := hCN
  have h1 : CompletelyNormalSpace
      (AlexandroffDuplicate (EfimovNonTightOrd.Space h) ×
        {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}) :=
    completelyNormalSpace_of_emb PointedCone.isOpenEmbedding_of.isEmbedding
  have h2 : CompletelyNormalSpace
      (EfimovNonTightOrd.Space h × {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}) :=
    completelyNormalSpace_of_emb (EfimovDiversity.isEmbedding_inner.prodMap IsEmbedding.id)
  obtain ⟨D, y₀, hDcnt, hy₀cl, hy₀not⟩ := exists_countable_nonclosed_in_connFed_compl h
  exact not_completelyNormalSpace_prod_of_noGDeltaPoints
    EfimovNonTightOrd.noGDeltaPoints hDcnt hy₀cl hy₀not h2

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.not_hasNontrivialConvergentSequence
    (EfimovDiversity.not_hasNontrivialConvergentSequence_alexandroffDuplicate
      (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h)))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  exact EfimovNonTightOrd.not_containsBetaNat_ad_pointedCone

end EfimovNonTightOrdADCone

/-! ## Part 4: Separable Non-Tight Efimov Spaces (Bucket 04c #20–21) -/

/-! #### Space 4.1: `EfimovNonTightSepZd` (Bucket 04c #21) -/

namespace EfimovNonTightSepZd

/-- Fixed splitting representation for `EfimovNonTightOrd.Space h`. -/
private def chosenRep (h : Diamond) : SplittingRep (EfimovNonTightOrd.Space h) :=
  Classical.choice (exists_splittingRep (EfimovNonTightOrd.noGDeltaPoints (h := h))
    (Diamond.continuum_hypothesis h))

/-- Nowhere-constant Parovičenko compactification of `EfimovNonTightOrd.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type := ParovicenkoSpace (EfimovNonTightOrd.Space h) (chosenRep h)

/-- Topology on `EfimovNonTightSepZd.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (ParovicenkoSpace _ _))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  exact ParovicenkoSpace.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  exact ParovicenkoSpace.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  exact ParovicenkoSpace.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  exact ParovicenkoSpace.nontrivial

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) := by
  exact ParovicenkoSpace.zeroDimensionalSpace

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬PreconnectedSpace (Space h) :=
  not_preconnectedSpace_of_nontrivial

/-- `Space h` is separable. -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) := by
  exact ParovicenkoSpace.separableSpace

/-- `Space h` is separable (instance). -/
instance instSeparableSpace (h : Diamond) : SeparableSpace (Space h) := separableSpace

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable :=
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  exact ParovicenkoSpace.weightAtMostContinuum

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  EfimovNonTightOrd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective
      (ParovicenkoSpace.inr_injective (chosenRep h))).trans hle)

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := by
  intro hct
  have : CountablyTightSpace (ParovicenkoSpace (EfimovNonTightOrd.Space h) (chosenRep h)) := hct
  exact EfimovNonTightOrd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb
      (ParovicenkoSpace.isClosedEmbedding_inr (chosenRep h)).isEmbedding)

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) := by
  intro hHS
  have : HereditarilySeparableSpace (ParovicenkoSpace (EfimovNonTightOrd.Space h) (chosenRep h)) :=
    hHS
  have : HereditarilySeparableSpace (EfimovNonTightOrd.Space h) :=
    hereditarilySeparableSpace_of_emb
      (ParovicenkoSpace.isClosedEmbedding_inr (chosenRep h)).isEmbedding
  exact EfimovNonTightOrd.not_separableSpace (h := h)
    CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := fun _ ↦
  not_countablyTightSpace (h := h)
    (CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight
      (Diamond.continuum_hypothesis h))

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  exact ParovicenkoSpace.not_hasNontrivialConvergentSequence
    (EfimovNonTightOrd.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  exact ParovicenkoSpace.not_containsBetaNat
    (EfimovNonTightOrd.not_containsBetaNat (h := h))

end EfimovNonTightSepZd

/-! #### Space 4.2: `EfimovNonTightSepCone` (Bucket 04c #20) -/

namespace EfimovNonTightSepCone

/-- Pointed Fedorchuk cone over `EfimovNonTightSepZd.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  PointedCone (EfimovNonTightSepZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `EfimovNonTightSepCone.Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

/-- `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) := spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by exact PointedCone.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact PointedCone.nontrivial y₁ hy₁

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is preconnected. -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) := by
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.preconnectedSpace

/-- `Space h` is preconnected (instance). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) := preconnectedSpace

/-- `Space h` is connected. -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) := ⟨nonempty⟩

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ZeroDimensionalSpace (Space h) := fun _ ↦
  not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- `Space h` is separable. -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) := by
  have := ConnectedFedorchuk.separableSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.separableSpace

/-- `Space h` is separable (instance). -/
instance instSeparableSpace (h : Diamond) : SeparableSpace (Space h) := separableSpace

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ ℱ : Set (Set (Space h)),
      (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable :=
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  have := EfimovNonTightSepZd.weightAtMostContinuum (h := h)
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  exact PointedCone.weightAtMostContinuum

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightSepZd.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (PointedCone.isEmbedding_slice
      (X := EfimovNonTightSepZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁).injective).trans hle)

/-- `Space h` is not countably tight. -/
theorem not_countablyTightSpace {h : Diamond} : ¬CountablyTightSpace (Space h) := by
  intro hct
  have : CountablyTightSpace
      (PointedCone (EfimovNonTightSepZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := hct
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightSepZd.not_countablyTightSpace (h := h)
    (countablyTightSpace_of_emb (PointedCone.isEmbedding_slice
      (X := EfimovNonTightSepZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁))

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬HereditarilySeparableSpace (Space h) := by
  intro hHS
  have : HereditarilySeparableSpace
      (PointedCone (EfimovNonTightSepZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := hHS
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt_local h
  exact EfimovNonTightSepZd.not_hereditarilySeparableSpace (h := h)
    (hereditarilySeparableSpace_of_emb (PointedCone.isEmbedding_slice
      (X := EfimovNonTightSepZd.Space h) (Y := ConnectedFedorchuk.Space h)
      (y₀ := fedBasePt h) y₁ hy₁))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := fun _ ↦
  not_countablyTightSpace (h := h)
    (CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight
      (Diamond.continuum_hypothesis h))

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  exact PointedCone.not_hasNontrivialConvergentSequence
    (EfimovNonTightSepZd.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ContainsBetaNat (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  change ¬ContainsBetaNat (PointedCone
    (ParovicenkoSpace (EfimovNonTightOrd.Space h) (EfimovNonTightSepZd.chosenRep h))
    (ConnectedFedorchuk.Space h) (fedBasePt h))
  exact ParovicenkoSpace.not_containsBetaNat_pointedCone
    (ConnectedFedorchuk.not_containsBetaNat (h := h))
    (EfimovNonTightOrd.not_containsBetaNat_prod (h := h))

end EfimovNonTightSepCone

end TransfiniteEfimovSum

end TopologyByExample






