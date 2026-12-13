/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5ApexObstruction
public import Mathlib.Topology.TietzeExtension

/-!
# Avoidance equivalence, class separation, and Tietze maps in the apex case of `TBE-OP-0169`

Continuing the structural analysis of a nontrivial Polish biconnected space `X` without
a dispersion point and with an apex `p : X` (`IsApexPoint X p`, `Y := ({p}ᶜ : Set X)`),
we establish:

1. **Ordered cuts and the countable-avoidance equivalence relation (`ApexCut`, `AvoidsEquiv`):**
   Using a countable basis of `Y`, a single countable master set `M ⊆ Y` simultaneously
   controls every pair `(x, y)` that cannot be separated by an ordered cut avoiding all
   countable prohibitions (`exists_master_avoidance_set_of_isApexPoint`). Moreover,
   `AvoidsEquiv X p` is a closed equivalence relation on `Y` with at least two distinct
   classes (`avoidsEquiv_equivalence`, `isClosed_avoidsEquiv`, `exists_not_avoidsEquiv`).
2. **`ω₁` pairwise disjoint quasicomponent-rigid dispersion sets
   (`exists_omega_one_quasicomponent_rigid_dispersions_of_isApexPoint`):**
   There exist `ω₁` pairwise disjoint countable sets `D α ⊆ Y \ M` such that for every
   countable `C ⊆ Y \ M` containing some `D α`, `Y \ C` is totally disconnected and its
   quasicomponents are precisely the nonempty traces of the `AvoidsEquiv` classes.
3. **Separation by repeated three-cut majorities and automatic total disconnectedness of every class
   (`exists_disjoint_closure_neighborhoods_of_classes_of_isApexPoint`,
   `isTotallyDisconnected_avoidsEquiv_class`):**
   Any two distinct `AvoidsEquiv` classes have disjoint-closure open neighborhoods in `Y`
   with closed countable dispersion boundaries avoiding any prescribed countable set `B`;
   consequently every `AvoidsEquiv` class is closed and totally disconnected in `Y`
   (without any puncture).
4. **Locally finite disjoint closed dispersion sets off any class
   (`exists_locallyFinite_disjoint_closed_dispersions_compl_class`):**
   For every `AvoidsEquiv` class `E ⊆ Y`, there exists a sequence `S n ⊆ Y \ E` of
   pairwise disjoint closed countable dispersion sets of `Y` that is **locally finite**
   in `Y \ E` (every compact subset of `Y \ E` misses all sufficiently late `S n`).
5. **General Tietze unbounded `ℝ`-surjection and dense `ℕ → ℝ` maps
   (`exists_unbounded_and_dense_tietze_maps_of_locallyFinite_dispersions`):**
   On any open `U ⊆ Y` carrying a pairwise disjoint sequence of dispersion sets
   `S n ⊆ X` of `Y` whose traces in `U` are closed and locally finite in `U`:
   - every compact `K ⊆ U` misses all sufficiently late members of the sequence;
   - there exists a continuous map `f : U → ℝ` mapping every nondegenerate connected
     subset of `U` **onto `ℝ`**;
   - there exists a continuous map `F : U → (ℕ → ℝ)` mapping every nondegenerate
     connected subset of `U` **densely into `ℕ → ℝ`**.
   This applies to the whole punctured space `Y` (`exists_global_maps_compl_apex`).
   The sets can avoid a prescribed countable set, so a late member avoids its
   union with a prescribed compact set. The maps also exist on the complement
   of each class (`exists_unbounded_and_dense_maps_compl_class_of_isApexPoint`).
6. **Apex Connected-Accumulation Dichotomy (`apex_connected_accumulation_dichotomy`):**
   Every apex candidate without a dispersion point satisfies either:
   - **Regime I:** every nondegenerate connected subset `M ⊆ Y` has `p ∈ closure M`
     (equivalently, every closed subset of `X` missing `p` is totally disconnected); or
   - **Regime II:** there exists a closed (in `X`) nondegenerate connected Polish
     subspace `K ⊆ Y` missing `p`, inheriting `ω₁` pairwise disjoint closed countable
     dispersion sets, no countable transversal for its countable closed separators,
     infinitely many pairwise disjoint relatively open cells with pairwise disjoint
     closures in `K` each containing a countable dispersion set of `K`, and a zero-puncture
     Urysohn map `g : K → [0, 1]` mapping every nondegenerate connected subset of `K`
     onto `[0, 1]` with closed totally disconnected half-bands and dispersion fibers
     for every `t ∈ (0, 1)`.

This file was written by Gemini (Google's AI model) via Antigravity and Codex (OpenAI's
AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction
open TopologyByExample.Conj5IntersectionDispersion
open TopologyByExample.Conj5ApexObstruction

namespace TopologyByExample.Conj5ApexAvoidance

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An ordered countable-remainder cut of `Y := {p}ᶜ` consists of two disjoint
nonempty open subsets `U, V ⊆ {p}ᶜ` whose remainder `({p}ᶜ) \ (U ∪ V)` is countable. -/
structure ApexCut (X : Type u) [TopologicalSpace X] (p : X) where
  /-- First open side of the cut. -/
  U : Set X
  /-- Second open side of the cut. -/
  V : Set X
  /-- `U` is open in `X`. -/
  isOpen_U : IsOpen U
  /-- `V` is open in `X`. -/
  isOpen_V : IsOpen V
  /-- `U` is nonempty. -/
  nonempty_U : U.Nonempty
  /-- `V` is nonempty. -/
  nonempty_V : V.Nonempty
  /-- The two sides are disjoint. -/
  disjoint_UV : Disjoint U V
  /-- `U` lies in `{p}ᶜ`. -/
  subset_compl_U : U ⊆ {p}ᶜ
  /-- `V` lies in `{p}ᶜ`. -/
  subset_compl_V : V ⊆ {p}ᶜ
  /-- The remainder `({p}ᶜ) \ (U ∪ V)` is countable. -/
  countable_rem : (({p}ᶜ : Set X) \ (U ∪ V)).Countable

/-- The remainder (separator) of an `ApexCut`. -/
def ApexCut.rem {p : X} (c : ApexCut X p) : Set X :=
  ({p}ᶜ : Set X) \ (c.U ∪ c.V)

/-- Swap the two sides of an `ApexCut`. -/
def ApexCut.symm {p : X} (c : ApexCut X p) : ApexCut X p where
  U := c.V
  V := c.U
  isOpen_U := c.isOpen_V
  isOpen_V := c.isOpen_U
  nonempty_U := c.nonempty_V
  nonempty_V := c.nonempty_U
  disjoint_UV := c.disjoint_UV.symm
  subset_compl_U := c.subset_compl_V
  subset_compl_V := c.subset_compl_U
  countable_rem := by rw [union_comm]; exact c.countable_rem

theorem ApexCut.rem_symm {p : X} (c : ApexCut X p) : c.symm.rem = c.rem := by
  simp [ApexCut.rem, ApexCut.symm, union_comm]

theorem ApexCut.rem_subset_compl {p : X} (c : ApexCut X p) : c.rem ⊆ {p}ᶜ :=
  sdiff_subset

theorem ApexCut.union_eq_compl {p : X} (c : ApexCut X p) :
    c.U ∪ c.V = ({p} ∪ c.rem)ᶜ := by
  ext x
  simp only [ApexCut.rem, mem_union, mem_compl_iff, mem_singleton_iff, Set.mem_sdiff]
  constructor
  · rintro (hU | hV) (rfl | ⟨_, hnot⟩)
    · exact c.subset_compl_U hU rfl
    · exact hnot (Or.inl hU)
    · exact c.subset_compl_V hV rfl
    · exact hnot (Or.inr hV)
  · intro h
    have hxp : x ≠ p := fun hp ↦ h (Or.inl hp)
    by_contra hUV
    exact h (Or.inr ⟨hxp, hUV⟩)

theorem ApexCut.isClosed_rem {p : X} (c : ApexCut X p) :
    IsClosed (Subtype.val ⁻¹' c.rem : Set ({p}ᶜ : Set X)) := by
  have hEq : (Subtype.val ⁻¹' c.rem : Set ({p}ᶜ : Set X)) =
      (Subtype.val ⁻¹' (c.U ∪ c.V))ᶜ := by
    ext z
    simp only [ApexCut.rem, mem_preimage, Set.mem_sdiff, mem_compl_iff, mem_union]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨z.property, h⟩⟩
  rw [hEq]
  exact ((c.isOpen_U.union c.isOpen_V).preimage continuous_subtypeVal).isClosed_compl

theorem ApexCut.structure [PolishSpace X] [BiconnectedSpace X]
    {p : X} (hap : IsApexPoint X p) (c : ApexCut X p) :
    IsTotallyDisconnected (({p} ∪ c.rem)ᶜ : Set X) ∧
    IsPreconnected (insert p c.U) ∧ IsPreconnected (insert p c.V) ∧
    p ∈ closure c.U ∧ p ∈ closure c.V ∧
    IsTotallyDisconnected (closure c.U \ {p}) ∧ IsTotallyDisconnected (closure c.V \ {p}) := by
  have hpR : p ∉ c.rem := fun h ↦ c.rem_subset_compl h rfl
  have hRc : c.rem.Countable := c.countable_rem
  let H : Set (({p} ∪ c.rem)ᶜ : Set X) := Subtype.val ⁻¹' c.U
  have hHval : Subtype.val '' H = c.U := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hx; exact ⟨⟨x, c.union_eq_compl ▸ Or.inl hx⟩, hx, rfl⟩
  have hHcval : Subtype.val '' Hᶜ = c.V := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact (c.union_eq_compl.symm ▸ z.property : z.val ∈ c.U ∪ c.V).resolve_left hz
    · intro hx
      exact ⟨⟨x, c.union_eq_compl ▸ Or.inr hx⟩,
        fun hU ↦ Set.disjoint_left.mp c.disjoint_UV hU hx, rfl⟩
  have hHcl : IsClopen H := by
    refine ⟨?_, c.isOpen_U.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff]
    have hEq : Hᶜ = Subtype.val ⁻¹' c.V := by
      ext z
      constructor
      · intro hz; exact (c.union_eq_compl.symm ▸ z.property : z.val ∈ c.U ∪ c.V).resolve_left hz
      · intro hz hU; exact Set.disjoint_left.mp c.disjoint_UV hU hz
    rw [hEq]
    exact c.isOpen_V.preimage continuous_subtypeVal
  have hHne : H.Nonempty := by
    obtain ⟨u, hu⟩ := c.nonempty_U
    exact ⟨⟨u, c.union_eq_compl ▸ Or.inl hu⟩, hu⟩
  have hHcne : Hᶜ.Nonempty := by
    obtain ⟨v, hv⟩ := c.nonempty_V
    exact ⟨⟨v, c.union_eq_compl ▸ Or.inr hv⟩,
      fun hU ↦ Set.disjoint_left.mp c.disjoint_UV hU hv⟩
  have h1 := apex_clopen_structure hap hRc hpR hHcl hHne hHcne
  have h2 := apex_clopen_structure hap hRc hpR hHcl.compl hHcne (by rwa [compl_compl])
  rw [hHval] at h1
  rw [hHcval] at h2
  exact ⟨h1.2.2.1, h1.1, h2.1, h1.2.1, h2.2.1, h1.2.2.2, h2.2.2.2⟩

/-- Two points `x, y ∈ {p}ᶜ` are avoidance-equivalent (`AvoidsEquiv X p x y`) if some
countable subset `M ⊆ {p}ᶜ` meets the remainder of every ordered cut placing `x` in `U`
and `y` in `V`. -/
def AvoidsEquiv (X : Type u) [TopologicalSpace X] (p : X) (x y : ({p}ᶜ : Set X)) : Prop :=
  ∃ M : Set X, M.Countable ∧ M ⊆ {p}ᶜ ∧
    ∀ c : ApexCut X p, Disjoint c.rem M → ¬(x.val ∈ c.U ∧ y.val ∈ c.V)

/-- Helper: given a clopen separation `H` of `({p} ∪ C)ᶜ` (for countable `C ⊆ {p}ᶜ`),
form an `ApexCut` whose remainder is contained in `C` and whose sides contain `H` and `Hᶜ`. -/
private theorem exists_apexCut_of_clopen_compl
    [PolishSpace X] [PreconnectedSpace X] [Nontrivial X]
    {p : X} {C : Set X} (hCc : C.Countable) (hpC : p ∉ C)
    {H : Set (({p} ∪ C)ᶜ : Set X)} (hHcl : IsClopen H) (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    ∃ c : ApexCut X p, c.rem ⊆ C ∧ Subtype.val '' H ⊆ c.U ∧ Subtype.val '' Hᶜ ⊆ c.V := by
  let A : Set X := Subtype.val '' H
  let B : Set X := Subtype.val '' Hᶜ
  have hAB : A ∪ B = ({p} ∪ C)ᶜ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hcl_univ : closure A ∪ closure B = Set.univ := by
    rw [← closure_union, hAB,
      (dense_compl_of_countable ((countable_singleton p).union hCc)).closure_eq]
  have hA_disj : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨a, haH, rfl⟩ haCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hHcl.isOpen
    have haW : a.val ∈ W := by change a ∈ Subtype.val ⁻¹' W; rwa [hWP]
    obtain ⟨z, hzW, ⟨b, hbH, rfl⟩⟩ := mem_closure_iff.mp haCl W hWo haW
    exact hbH (show b ∈ H by change b ∈ Subtype.val ⁻¹' W at hzW; rwa [← hWP])
  have hB_disj : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨b, hbH, rfl⟩ hbCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hHcl.compl.isOpen
    have hbW : b.val ∈ W := by change b ∈ Subtype.val ⁻¹' W; rwa [hWP]
    obtain ⟨z, hzW, ⟨a, haH, rfl⟩⟩ := mem_closure_iff.mp hbCl W hWo hbW
    exact (show a ∈ Hᶜ by change a ∈ Subtype.val ⁻¹' W at hzW; rwa [← hWP]) haH
  let U : Set X := ({p}ᶜ : Set X) \ closure B
  let V : Set X := ({p}ᶜ : Set X) \ closure A
  have hAU : A ⊆ U := fun x hxA ↦ by
    rcases hxA with ⟨a, haH, rfl⟩
    exact ⟨fun h ↦ a.property (Or.inl h), Set.disjoint_left.mp hA_disj ⟨a, haH, rfl⟩⟩
  have hBV : B ⊆ V := fun x hxB ↦ by
    rcases hxB with ⟨b, hbH, rfl⟩
    exact ⟨fun h ↦ b.property (Or.inl h), Set.disjoint_left.mp hB_disj ⟨b, hbH, rfl⟩⟩
  have hrem_sub : (({p}ᶜ : Set X) \ (U ∪ V)) ⊆ C := by
    rintro x ⟨hxp, hnotUV⟩
    have hxB : x ∈ closure B := by
      by_contra h; exact hnotUV (Or.inl ⟨hxp, h⟩)
    have hxA : x ∈ closure A := by
      by_contra h; exact hnotUV (Or.inr ⟨hxp, h⟩)
    by_contra hxC
    have hx : x ∈ ({p} ∪ C)ᶜ := by
      rintro (rfl | h)
      · exact hxp rfl
      · exact hxC h
    rcases (hAB.symm ▸ hx : x ∈ A ∪ B) with hxA' | hxB'
    · exact Set.disjoint_left.mp hA_disj hxA' hxB
    · exact Set.disjoint_left.mp hB_disj hxB' hxA
  obtain ⟨a, haH⟩ := hHne
  obtain ⟨b, hbH⟩ := hHcne
  refine ⟨{
    U := U
    V := V
    isOpen_U := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
    isOpen_V := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
    nonempty_U := ⟨a.val, hAU ⟨a, haH, rfl⟩⟩
    nonempty_V := ⟨b.val, hBV ⟨b, hbH, rfl⟩⟩
    disjoint_UV := disjoint_left.mpr fun z ⟨_, hzB⟩ ⟨_, hzA⟩ ↦
      (hcl_univ ▸ mem_univ z : z ∈ closure A ∪ closure B).elim hzA hzB
    subset_compl_U := sdiff_subset
    subset_compl_V := sdiff_subset
    countable_rem := hCc.mono hrem_sub
  }, hrem_sub, hAU, hBV⟩

/-- **Master Avoidance Set:**
for any countable basis `ℬ` of `{p}ᶜ` and any prescribed countable `M₀ ⊆ {p}ᶜ`, there
exists a single countable set `M ⊆ {p}ᶜ` containing `M₀` such that:
1. every cut avoiding `M` whose sides contain finite unions of basis elements `(L₁, L₂)`
   can be replaced by a cut matching `(L₁, L₂)` and avoiding ANY prescribed countable
   subset `B ⊆ {p}ᶜ`;
2. `AvoidsEquiv X p x y` holds iff no cut avoiding `M` puts `x ∈ U` and `y ∈ V`. -/
theorem exists_master_avoidance_set_of_isApexPoint
    {p : X}
    {ℬ : Set (Set ({p}ᶜ : Set X))} (hℬc : ℬ.Countable) (hℬ : IsTopologicalBasis ℬ)
    {M₀ : Set X} (hM₀c : M₀.Countable) (hM₀sub : M₀ ⊆ {p}ᶜ) :
    ∃ M : Set X, M.Countable ∧ M ⊆ {p}ᶜ ∧ M₀ ⊆ M ∧
      (∀ (L₁ L₂ : Finset ℬ) (c : ApexCut X p),
        Disjoint c.rem M →
        (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U) →
        (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V) →
        ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
          ∃ c' : ApexCut X p, Disjoint c'.rem B ∧
            (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c'.U) ∧
            (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c'.V)) ∧
      (∀ x y : ({p}ᶜ : Set X), AvoidsEquiv X p x y ↔
        ∀ c : ApexCut X p, Disjoint c.rem M → ¬(x.val ∈ c.U ∧ y.val ∈ c.V)) := by
  classical
  have : Countable ℬ := hℬc.to_subtype
  let Matches (L₁ L₂ : Finset ℬ) (c : ApexCut X p) : Prop :=
    (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U) ∧ (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V)
  let HasTrans (P : Finset ℬ × Finset ℬ) : Prop :=
    ∃ T : Set X, T.Countable ∧ T ⊆ {p}ᶜ ∧
      ∀ c : ApexCut X p, Matches P.1 P.2 c → ¬Disjoint c.rem T
  let pickT (P : Finset ℬ × Finset ℬ) : Set X :=
    if h : HasTrans P then Classical.choose h else ∅
  have hpick_cnt : ∀ P, (pickT P).Countable := by
    intro P
    by_cases h : HasTrans P
    · simp only [pickT, h, ↓reduceDIte]; exact (Classical.choose_spec h).1
    · simp only [pickT, h, ↓reduceDIte]; exact countable_empty
  have hpick_sub : ∀ P, pickT P ⊆ {p}ᶜ := by
    intro P
    by_cases h : HasTrans P
    · simp only [pickT, h, ↓reduceDIte]; exact (Classical.choose_spec h).2.1
    · simp only [pickT, h, ↓reduceDIte]; exact empty_subset _
  let M : Set X := M₀ ∪ ⋃ P : Finset ℬ × Finset ℬ, pickT P
  have hMc : M.Countable := hM₀c.union (Set.countable_iUnion hpick_cnt)
  have hMsub : M ⊆ {p}ᶜ := union_subset hM₀sub (Set.iUnion_subset hpick_sub)
  have hfresh : ∀ (L₁ L₂ : Finset ℬ) (c : ApexCut X p),
      Disjoint c.rem M → Matches L₁ L₂ c →
      ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
        ∃ c' : ApexCut X p, Disjoint c'.rem B ∧ Matches L₁ L₂ c' := by
    intro L₁ L₂ c hdisj hmatch B hBc hBsub
    have hnotTrans : ¬HasTrans (L₁, L₂) := by
      intro htr
      have hsub : pickT (L₁, L₂) ⊆ M :=
        (Set.subset_iUnion pickT (L₁, L₂)).trans subset_union_right
      have hdisjP : Disjoint c.rem (pickT (L₁, L₂)) := hdisj.mono_right hsub
      simp only [pickT, htr, ↓reduceDIte] at hdisjP
      exact (Classical.choose_spec htr).2.2 c hmatch hdisjP
    by_contra hnone
    push Not at hnone
    exact hnotTrans ⟨B, hBc, hBsub, fun c' hc' hdisjB ↦ hnone c' hdisjB hc'⟩
  refine ⟨M, hMc, hMsub, subset_union_left,
    fun L₁ L₂ c hd h1 h2 B hBc hBsub ↦ hfresh L₁ L₂ c hd ⟨h1, h2⟩ B hBc hBsub, ?_⟩
  intro x y
  constructor
  · rintro ⟨T, hTc, hTsub, hT⟩ c hcM ⟨hxU, hyV⟩
    obtain ⟨B₁, hB₁ℬ, hxB₁, hB₁U⟩ :=
      hℬ.exists_subset_of_mem_open (show x ∈ Subtype.val ⁻¹' c.U from hxU)
        (c.isOpen_U.preimage continuous_subtypeVal)
    obtain ⟨B₂, hB₂ℬ, hyB₂, hB₂V⟩ :=
      hℬ.exists_subset_of_mem_open (show y ∈ Subtype.val ⁻¹' c.V from hyV)
        (c.isOpen_V.preimage continuous_subtypeVal)
    have h1 : ∀ b ∈ ({⟨B₁, hB₁ℬ⟩} : Finset ℬ), Subtype.val '' b.val ⊆ c.U := by
      intro b hb; rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₁U
    have h2 : ∀ b ∈ ({⟨B₂, hB₂ℬ⟩} : Finset ℬ), Subtype.val '' b.val ⊆ c.V := by
      intro b hb; rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₂V
    obtain ⟨c', hc'T, ⟨h1', h2'⟩⟩ := hfresh {⟨B₁, hB₁ℬ⟩} {⟨B₂, hB₂ℬ⟩} c hcM ⟨h1, h2⟩ T hTc hTsub
    have hxU' : x.val ∈ c'.U := h1' ⟨B₁, hB₁ℬ⟩ (Finset.mem_singleton_self _) ⟨x, hxB₁, rfl⟩
    have hyV' : y.val ∈ c'.V := h2' ⟨B₂, hB₂ℬ⟩ (Finset.mem_singleton_self _) ⟨y, hyB₂, rfl⟩
    exact hT c' hc'T ⟨hxU', hyV'⟩
  · intro hM; exact ⟨M, hMc, hMsub, hM⟩

/-- `AvoidsEquiv X p` is an equivalence relation on `{p}ᶜ`. -/
theorem avoidsEquiv_equivalence [PolishSpace X] {p : X} :
    Equivalence (AvoidsEquiv X p) := by
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  obtain ⟨M, hMc, hMsub, _, hfresh, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ countable_empty (empty_subset _)
  refine ⟨?_, ?_, ?_⟩
  · intro x
    refine ⟨∅, countable_empty, empty_subset _, fun c _ ⟨hU, hV⟩ ↦ ?_⟩
    exact Set.disjoint_left.mp c.disjoint_UV hU hV
  · rintro x y ⟨T, hTc, hTsub, hT⟩
    refine ⟨T, hTc, hTsub, fun c hc ⟨hyU, hxV⟩ ↦ ?_⟩
    exact hT c.symm (by rwa [c.rem_symm]) ⟨hxV, hyU⟩
  · intro x y z hxy hyz
    rw [hiff]
    intro c hcM ⟨hxU, hzV⟩
    obtain ⟨B₁, hB₁ℬ, hxB₁, hB₁U⟩ :=
      hℬ.exists_subset_of_mem_open (show x ∈ Subtype.val ⁻¹' c.U from hxU)
        (c.isOpen_U.preimage continuous_subtypeVal)
    obtain ⟨B₂, hB₂ℬ, hzB₂, hB₂V⟩ :=
      hℬ.exists_subset_of_mem_open (show z ∈ Subtype.val ⁻¹' c.V from hzV)
        (c.isOpen_V.preimage continuous_subtypeVal)
    obtain ⟨c', hc'My, h1', h2'⟩ :=
      hfresh {⟨B₁, hB₁ℬ⟩} {⟨B₂, hB₂ℬ⟩} c hcM
        (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₁U)
        (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₂V)
        (insert y.val M) (hMc.insert y.val) (insert_subset y.property hMsub)
    have hc'M : Disjoint c'.rem M := hc'My.mono_right (subset_insert _ _)
    have hyNotRem : y.val ∉ c'.rem := fun h ↦
      Set.disjoint_left.mp hc'My h (mem_insert _ _)
    have hxU' : x.val ∈ c'.U := h1' ⟨B₁, hB₁ℬ⟩ (Finset.mem_singleton_self _) ⟨x, hxB₁, rfl⟩
    have hzV' : z.val ∈ c'.V := h2' ⟨B₂, hB₂ℬ⟩ (Finset.mem_singleton_self _) ⟨z, hzB₂, rfl⟩
    have hyUV : y.val ∈ c'.U ∪ c'.V := by
      rw [c'.union_eq_compl]
      rintro (h1 | h2)
      · exact y.property h1
      · exact hyNotRem h2
    rcases hyUV with hyU' | hyV'
    · exact (hiff y z).mp hyz c' hc'M ⟨hyU', hzV'⟩
    · exact (hiff x y).mp hxy c' hc'M ⟨hxU', hyV'⟩

/-- `AvoidsEquiv X p` is a closed relation on `({p}ᶜ : Set X) × ({p}ᶜ : Set X)`. -/
theorem isClosed_avoidsEquiv [PolishSpace X] {p : X} :
    IsClosed {z : ({p}ᶜ : Set X) × ({p}ᶜ : Set X) | AvoidsEquiv X p z.1 z.2} := by
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  obtain ⟨M, _, _, _, _, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ countable_empty (empty_subset _)
  rw [← isOpen_compl_iff]
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  have hnot : ¬AvoidsEquiv X p z.1 z.2 := hz
  rw [hiff] at hnot
  push Not at hnot
  obtain ⟨c, hcM, hz1U, hz2V⟩ := hnot
  refine ⟨(Subtype.val ⁻¹' c.U) ×ˢ (Subtype.val ⁻¹' c.V), ?_,
    (c.isOpen_U.preimage continuous_subtypeVal).prod (c.isOpen_V.preimage continuous_subtypeVal),
    ⟨hz1U, hz2V⟩⟩
  rintro ⟨a, b⟩ ⟨haU, hbV⟩ hab
  exact (hiff a b).mp hab c hcM ⟨haU, hbV⟩

/-- In an apex candidate without a dispersion point, `AvoidsEquiv X p` is nontrivial
(there exist at least two distinct equivalence classes). -/
theorem exists_not_avoidsEquiv
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    ∃ x y : ({p}ᶜ : Set X), ¬AvoidsEquiv X p x y := by
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  obtain ⟨M, hMc, hMsub, _, _, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ countable_empty (empty_subset _)
  obtain ⟨S, O₁, O₂, hSsub, hSdisj, _, hSc, _, hO₁o, hO₂o, ⟨u, hu⟩, ⟨v, hv⟩, hOdisj, hOcov⟩ :=
    exists_closed_countable_dispersion_disjoint_of_isApexPoint hnd hap hMc hMsub
  have hO₁sub : O₁ ⊆ {p}ᶜ := fun x hx hxp ↦ (hOcov ▸ Or.inl hx : x ∈ ({p} ∪ S)ᶜ) (Or.inl hxp)
  have hO₂sub : O₂ ⊆ {p}ᶜ := fun x hx hxp ↦ (hOcov ▸ Or.inr hx : x ∈ ({p} ∪ S)ᶜ) (Or.inl hxp)
  have hrem_eq : (({p}ᶜ : Set X) \ (O₁ ∪ O₂)) = S := by
    rw [hOcov]
    ext x
    simp only [Set.mem_sdiff, mem_compl_iff, mem_singleton_iff, mem_union, not_not]
    constructor
    · rintro ⟨hxp, rfl | h⟩
      · exact (hxp rfl).elim
      · exact h
    · intro hS; exact ⟨hSsub hS, Or.inr hS⟩
  let c : ApexCut X p := {
    U := O₁, V := O₂, isOpen_U := hO₁o, isOpen_V := hO₂o,
    nonempty_U := ⟨u, hu⟩, nonempty_V := ⟨v, hv⟩, disjoint_UV := hOdisj,
    subset_compl_U := hO₁sub, subset_compl_V := hO₂sub,
    countable_rem := hrem_eq.symm ▸ hSc
  }
  refine ⟨⟨u, hO₁sub hu⟩, ⟨v, hO₂sub hv⟩, ?_⟩
  rw [hiff]
  push Not
  exact ⟨c, by change Disjoint (({p}ᶜ : Set X) \ (O₁ ∪ O₂)) M; rwa [hrem_eq], hu, hv⟩

/-- **`ω₁` Pairwise Disjoint Quasicomponent-Rigid Countable Dispersion Sets:**
there exists a countable exception set `M ⊆ {p}ᶜ` and `ω₁` pairwise disjoint countable
sets `D α ⊆ {p}ᶜ \ M` such that for every `α < ω₁` and every countable `C ⊆ {p}ᶜ`
with `D α ⊆ C` and `Disjoint C M`:
1. `({p} ∪ C)ᶜ` is totally disconnected;
2. two points of `({p} ∪ C)ᶜ` lie in the same quasicomponent of `({p} ∪ C)ᶜ` iff they
   are `AvoidsEquiv X p`-equivalent. -/
theorem exists_omega_one_quasicomponent_rigid_dispersions_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    ∃ (M : Set X) (D : Set.Iio (Ordinal.omega 1 : Ordinal.{u}) → Set X),
      M.Countable ∧ M ⊆ {p}ᶜ ∧
      (∀ α, (D α).Countable ∧ D α ⊆ {p}ᶜ ∧ Disjoint (D α) M) ∧
      Pairwise (fun α β ↦ Disjoint (D α) (D β)) ∧
      (∀ α (C : Set X), C.Countable → C ⊆ {p}ᶜ → D α ⊆ C → Disjoint C M →
        IsTotallyDisconnected (({p} ∪ C)ᶜ : Set X) ∧
        ∀ x y : (({p} ∪ C)ᶜ : Set X),
          (∀ H : Set (({p} ∪ C)ᶜ : Set X), IsClopen H → (x ∈ H ↔ y ∈ H)) ↔
          AvoidsEquiv X p ⟨x.val, fun h ↦ x.property (Or.inl h)⟩
            ⟨y.val, fun h ↦ y.property (Or.inl h)⟩) := by
  classical
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  have : Countable ℬ := hℬc.to_subtype
  obtain ⟨M, hMc, hMsub, _, hfresh, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ countable_empty (empty_subset _)
  let GoodPair (P : ℬ × ℬ) : Prop :=
    ∃ c : ApexCut X p, Disjoint c.rem M ∧
      Subtype.val '' P.1.val ⊆ c.U ∧ Subtype.val '' P.2.val ⊆ c.V
  let ω₁ : Ordinal.{u} := Ordinal.omega 1
  let I := Set.Iio ω₁
  let GoodD (E : Set X) : Prop :=
    E.Countable ∧ E ⊆ {p}ᶜ ∧ Disjoint E M ∧
    ∀ P : ℬ × ℬ, GoodPair P →
      ∃ c : ApexCut X p, c.rem ⊆ E ∧
        Subtype.val '' P.1.val ⊆ c.U ∧ Subtype.val '' P.2.val ⊆ c.V
  have hbuild : ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
      ∃ E : Set X, GoodD E ∧ Disjoint E B := by
    intro B hBc hBsub
    let pick (P : ℬ × ℬ) : Set X :=
      if h : GoodPair P then
        (Classical.choose (hfresh {P.1} {P.2} (Classical.choose h) (Classical.choose_spec h).1
          (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec h).2.1)
          (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec h).2.2)
          (M ∪ B) (hMc.union hBc) (union_subset hMsub hBsub))).rem
      else ∅
    let E : Set X := ⋃ P : ℬ × ℬ, pick P
    have hEc : E.Countable := Set.countable_iUnion fun P ↦ by
      by_cases h : GoodPair P
      · simp only [pick, h, ↓reduceDIte]; exact ApexCut.countable_rem _
      · simp only [pick, h, ↓reduceDIte]; exact countable_empty
    have hEsub : E ⊆ {p}ᶜ := Set.iUnion_subset fun P ↦ by
      by_cases h : GoodPair P
      · simp only [pick, h, ↓reduceDIte]; exact ApexCut.rem_subset_compl _
      · simp only [pick, h, ↓reduceDIte]; exact empty_subset _
    have hEdisjMB : Disjoint E (M ∪ B) := Set.disjoint_iUnion_left.mpr fun P ↦ by
      by_cases h : GoodPair P
      · simp only [pick, h, ↓reduceDIte]
        exact (Classical.choose_spec (hfresh {P.1} {P.2} (Classical.choose h)
          (Classical.choose_spec h).1
          (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec h).2.1)
          (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec h).2.2)
          (M ∪ B) (hMc.union hBc) (union_subset hMsub hBsub))).1
      · simp only [pick, h, ↓reduceDIte]; exact disjoint_bot_left
    refine ⟨E, ⟨hEc, hEsub, hEdisjMB.mono_right subset_union_left, ?_⟩,
      hEdisjMB.mono_right subset_union_right⟩
    intro P hP
    let hex := hfresh {P.1} {P.2} (Classical.choose hP) (Classical.choose_spec hP).1
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec hP).2.1)
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact (Classical.choose_spec hP).2.2)
      (M ∪ B) (hMc.union hBc) (union_subset hMsub hBsub)
    refine ⟨Classical.choose hex, ?_,
      (Classical.choose_spec hex).2.1 P.1 (Finset.mem_singleton_self _),
      (Classical.choose_spec hex).2.2 P.2 (Finset.mem_singleton_self _)⟩
    have hEq : pick P = (Classical.choose hex).rem := by simp only [pick, hP, ↓reduceDIte]
    exact hEq ▸ Set.subset_iUnion pick P
  have hCountPred : ∀ α : I, Countable {β : I // β < α} := by
    intro α
    have hcnt : (Set.Iio α.val).Countable := Cardinal.countable_Iio_of_lt_omega_one α.property
    have : Countable (Set.Iio α.val) := hcnt.to_subtype
    exact Function.Injective.countable
      (f := fun β : {β : I // β < α} ↦ (⟨β.val.val, β.property⟩ : Set.Iio α.val))
      fun _ _ hEq ↦ Subtype.ext (Subtype.ext (Subtype.mk.inj hEq))
  let recStep : ∀ α : I, (∀ β : I, β < α → {E : Set X // GoodD E}) → {E : Set X // GoodD E} :=
    fun α ih ↦ by
      have : Countable {β : I // β < α} := hCountPred α
      let B : Set X := ⋃ β : {β : I // β < α}, (ih β.val β.property).val
      have hBc : B.Countable := Set.countable_iUnion fun β ↦ (ih β.val β.property).property.1
      have hBsub : B ⊆ {p}ᶜ := Set.iUnion_subset fun β ↦ (ih β.val β.property).property.2.1
      exact ⟨Classical.choose (hbuild B hBc hBsub), (Classical.choose_spec (hbuild B hBc hBsub)).1⟩
  let F : I → {E : Set X // GoodD E} := WellFounded.fix wellFounded_lt recStep
  have hdisj_lt : ∀ {γ δ : I}, γ < δ → Disjoint (F δ).val (F γ).val := by
    intro γ δ hlt
    have hFδ : F δ = recStep δ (fun η _ ↦ F η) := WellFounded.fix_eq wellFounded_lt recStep δ
    rw [hFδ]
    dsimp only [recStep]
    have : Countable {η : I // η < δ} := hCountPred δ
    exact (Classical.choose_spec (hbuild _
      (Set.countable_iUnion fun η : {η : I // η < δ} ↦ (F η.val).property.1)
      (Set.iUnion_subset fun η : {η : I // η < δ} ↦ (F η.val).property.2.1))).2.mono_right
      (Set.subset_iUnion (fun η : {η : I // η < δ} ↦ (F η.val).val) ⟨γ, hlt⟩)
  refine ⟨M, fun α ↦ (F α).val, hMc, hMsub,
    fun α ↦ ⟨(F α).property.1, (F α).property.2.1, (F α).property.2.2.1⟩, ?_, ?_⟩
  · intro α β hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hdisj_lt h).symm
    · exact hdisj_lt h
  · intro α C hCc hCsub hDC hCM
    have hpC : p ∉ C := fun h ↦ hCsub h rfl
    have hqiff : ∀ x y : (({p} ∪ C)ᶜ : Set X),
        (∀ H : Set (({p} ∪ C)ᶜ : Set X), IsClopen H → (x ∈ H ↔ y ∈ H)) ↔
        AvoidsEquiv X p ⟨x.val, fun h ↦ x.property (Or.inl h)⟩
          ⟨y.val, fun h ↦ y.property (Or.inl h)⟩ := by
      intro x y
      constructor
      · intro hcl
        rw [hiff]
        intro c hcM ⟨hxU, hyV⟩
        obtain ⟨B₁, hB₁ℬ, hxB₁, hB₁U⟩ :=
          hℬ.exists_subset_of_mem_open (show (⟨x.val, fun h ↦ x.property (Or.inl h)⟩ :
              ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.U from hxU)
            (c.isOpen_U.preimage continuous_subtypeVal)
        obtain ⟨B₂, hB₂ℬ, hyB₂, hB₂V⟩ :=
          hℬ.exists_subset_of_mem_open (show (⟨y.val, fun h ↦ y.property (Or.inl h)⟩ :
              ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.V from hyV)
            (c.isOpen_V.preimage continuous_subtypeVal)
        have hGP : GoodPair (⟨B₁, hB₁ℬ⟩, ⟨B₂, hB₂ℬ⟩) :=
          ⟨c, hcM, image_subset_iff.mpr hB₁U, image_subset_iff.mpr hB₂V⟩
        obtain ⟨c', hc'D, h1', h2'⟩ := (F α).property.2.2.2 (⟨B₁, hB₁ℬ⟩, ⟨B₂, hB₂ℬ⟩) hGP
        let H : Set (({p} ∪ C)ᶜ : Set X) := Subtype.val ⁻¹' c'.U
        have hHcl : IsClopen H := by
          refine ⟨?_, c'.isOpen_U.preimage continuous_subtypeVal⟩
          rw [← isOpen_compl_iff]
          have hEq : Hᶜ = Subtype.val ⁻¹' c'.V := by
            ext z
            constructor
            · intro hzU
              have hz : z.val ∈ ({p} ∪ c'.rem)ᶜ := by
                rintro (h1 | h2)
                · exact z.property (Or.inl h1)
                · exact z.property (Or.inr (hDC (hc'D h2)))
              exact (c'.union_eq_compl.symm ▸ hz : z.val ∈ c'.U ∪ c'.V).resolve_left hzU
            · intro hzV hzU
              exact Set.disjoint_left.mp c'.disjoint_UV hzU hzV
          rw [hEq]
          exact c'.isOpen_V.preimage continuous_subtypeVal
        have hxH : x ∈ H := h1' ⟨⟨x.val, fun h ↦ x.property (Or.inl h)⟩, hxB₁, rfl⟩
        have hyV' : y.val ∈ c'.V := h2' ⟨⟨y.val, fun h ↦ y.property (Or.inl h)⟩, hyB₂, rfl⟩
        exact Set.disjoint_left.mp c'.disjoint_UV ((hcl H hHcl).mp hxH) hyV'
      · intro heq H hHcl
        constructor <;> intro hmem <;> by_contra hnot
        · obtain ⟨c, hcC, hHU, hHcV⟩ := exists_apexCut_of_clopen_compl hCc hpC hHcl
            ⟨x, hmem⟩ ⟨y, hnot⟩
          exact (hiff _ _).mp heq c (hCM.mono_left hcC)
            ⟨hHU ⟨x, hmem, rfl⟩, hHcV ⟨y, hnot, rfl⟩⟩
        · obtain ⟨c, hcC, hHU, hHcV⟩ := exists_apexCut_of_clopen_compl hCc hpC hHcl
            ⟨y, hmem⟩ ⟨x, hnot⟩
          exact (hiff _ _).mp (avoidsEquiv_equivalence.symm heq) c (hCM.mono_left hcC)
            ⟨hHU ⟨y, hmem, rfl⟩, hHcV ⟨x, hnot, rfl⟩⟩
    obtain ⟨u₀, v₀, huv⟩ := exists_not_avoidsEquiv hnd hap
    have hnot_equiv := huv
    rw [hiff] at hnot_equiv
    push Not at hnot_equiv
    obtain ⟨c₀, hc₀M, hu₀U, hv₀V⟩ := hnot_equiv
    obtain ⟨B₁, hB₁ℬ, hu₀B₁, hB₁U⟩ :=
      hℬ.exists_subset_of_mem_open (show u₀ ∈ Subtype.val ⁻¹' c₀.U from hu₀U)
        (c₀.isOpen_U.preimage continuous_subtypeVal)
    obtain ⟨B₂, hB₂ℬ, hv₀B₂, hB₂V⟩ :=
      hℬ.exists_subset_of_mem_open (show v₀ ∈ Subtype.val ⁻¹' c₀.V from hv₀V)
        (c₀.isOpen_V.preimage continuous_subtypeVal)
    obtain ⟨c₁, hc₁D, h1', h2'⟩ := (F α).property.2.2.2 (⟨B₁, hB₁ℬ⟩, ⟨B₂, hB₂ℬ⟩)
      ⟨c₀, hc₀M, image_subset_iff.mpr hB₁U, image_subset_iff.mpr hB₂V⟩
    obtain ⟨u₁, hu₁U, hu₁C⟩ :=
      (dense_iff_inter_open.mp (dense_compl_of_countable ((countable_singleton p).union hCc)))
        c₁.U c₁.isOpen_U c₁.nonempty_U
    obtain ⟨v₁, hv₁V, hv₁C⟩ :=
      (dense_iff_inter_open.mp (dense_compl_of_countable ((countable_singleton p).union hCc)))
        c₁.V c₁.isOpen_V c₁.nonempty_V
    let H₁ : Set (({p} ∪ C)ᶜ : Set X) := Subtype.val ⁻¹' c₁.U
    have hH₁cl : IsClopen H₁ := by
      refine ⟨?_, c₁.isOpen_U.preimage continuous_subtypeVal⟩
      rw [← isOpen_compl_iff]
      have hEq : H₁ᶜ = Subtype.val ⁻¹' c₁.V := by
        ext z
        constructor
        · intro hzU
          have hz : z.val ∈ ({p} ∪ c₁.rem)ᶜ := by
            rintro (h1 | h2)
            · exact z.property (Or.inl h1)
            · exact z.property (Or.inr (hDC (hc₁D h2)))
          exact (c₁.union_eq_compl.symm ▸ hz : z.val ∈ c₁.U ∪ c₁.V).resolve_left hzU
        · intro hzV hzU
          exact Set.disjoint_left.mp c₁.disjoint_UV hzU hzV
      rw [hEq]
      exact c₁.isOpen_V.preimage continuous_subtypeVal
    have htd := (apex_clopen_structure hap hCc hpC hH₁cl
      ⟨⟨u₁, hu₁C⟩, hu₁U⟩
      ⟨⟨v₁, hv₁C⟩, fun hU ↦ Set.disjoint_left.mp c₁.disjoint_UV hU hv₁V⟩).2.2.1
    exact ⟨htd, hqiff⟩

/-- Majority open set of three `ApexCut`s: points lying in at least two of the `U` sides. -/
private def majorityOpen {p : X} (c₁ c₂ c₃ : ApexCut X p) : Set X :=
  (c₁.U ∩ c₂.U) ∪ (c₂.U ∩ c₃.U) ∪ (c₃.U ∩ c₁.U)

/-- Helper: 3-cut majority open set separating an entire `AvoidsEquiv` class from a
given basic open `G` (or second class), with boundary in `c₁.rem ∪ c₂.rem ∪ c₃.rem`. -/
private theorem majority_open_of_three_cuts
    {p : X} {M : Set X}
    (hiff : ∀ x y : ({p}ᶜ : Set X), AvoidsEquiv X p x y ↔
      ∀ c : ApexCut X p, Disjoint c.rem M → ¬(x.val ∈ c.U ∧ y.val ∈ c.V))
    {x : ({p}ᶜ : Set X)} {c₁ c₂ c₃ : ApexCut X p}
    (hM₁ : Disjoint c₁.rem M) (hM₂ : Disjoint c₂.rem M) (hM₃ : Disjoint c₃.rem M)
    (h12 : Disjoint c₁.rem c₂.rem) (h13 : Disjoint c₁.rem c₃.rem) (h23 : Disjoint c₂.rem c₃.rem)
    (hx₁ : x.val ∈ c₁.U) (hx₂ : x.val ∈ c₂.U) (hx₃ : x.val ∈ c₃.U) :
    IsOpen (majorityOpen c₁ c₂ c₃) ∧ majorityOpen c₁ c₂ c₃ ⊆ {p}ᶜ ∧
    (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p x z → z.val ∈ majorityOpen c₁ c₂ c₃) ∧
    Disjoint (majorityOpen c₁ c₂ c₃) (majorityOpen c₁.symm c₂.symm c₃.symm) ∧
    frontier (majorityOpen c₁ c₂ c₃) \ {p} ⊆ c₁.rem ∪ c₂.rem ∪ c₃.rem := by
  let O : Set X := majorityOpen c₁ c₂ c₃
  change IsOpen O ∧ O ⊆ {p}ᶜ ∧ (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p x z → z.val ∈ O) ∧
    Disjoint O ((c₁.V ∩ c₂.V) ∪ (c₂.V ∩ c₃.V) ∪ (c₃.V ∩ c₁.V)) ∧
    frontier O \ {p} ⊆ c₁.rem ∪ c₂.rem ∪ c₃.rem
  have hOo : IsOpen O :=
    ((c₁.isOpen_U.inter c₂.isOpen_U).union (c₂.isOpen_U.inter c₃.isOpen_U)).union
      (c₃.isOpen_U.inter c₁.isOpen_U)
  have hOsub : O ⊆ {p}ᶜ := fun z hz ↦ by
    rcases hz with (⟨h1, _⟩ | ⟨h2, _⟩) | ⟨h3, _⟩
    · exact c₁.subset_compl_U h1
    · exact c₂.subset_compl_U h2
    · exact c₃.subset_compl_U h3
  have hEsub : ∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p x z → z.val ∈ O := by
    intro z hxz
    have hnotV₁ : z.val ∉ c₁.V := fun h ↦ (hiff x z).mp hxz c₁ hM₁ ⟨hx₁, h⟩
    have hnotV₂ : z.val ∉ c₂.V := fun h ↦ (hiff x z).mp hxz c₂ hM₂ ⟨hx₂, h⟩
    have hnotV₃ : z.val ∉ c₃.V := fun h ↦ (hiff x z).mp hxz c₃ hM₃ ⟨hx₃, h⟩
    have hUorR : ∀ (c : ApexCut X p), z.val ∉ c.V → z.val ∈ c.U ∨ z.val ∈ c.rem := fun c hnotV ↦ by
      by_cases hR : z.val ∈ c.rem
      · exact Or.inr hR
      · left
        have hz : z.val ∈ ({p} ∪ c.rem)ᶜ := by
          rintro (h1 | h2)
          · exact z.property h1
          · exact hR h2
        exact (c.union_eq_compl.symm ▸ hz : z.val ∈ c.U ∪ c.V).resolve_right hnotV
    rcases hUorR c₁ hnotV₁ with hU₁ | hR₁
    · rcases hUorR c₂ hnotV₂ with hU₂ | hR₂
      · exact Or.inl (Or.inl ⟨hU₁, hU₂⟩)
      · rcases hUorR c₃ hnotV₃ with hU₃ | hR₃
        · exact Or.inr ⟨hU₃, hU₁⟩
        · exact (Set.disjoint_left.mp h23 hR₂ hR₃).elim
    · rcases hUorR c₂ hnotV₂ with hU₂ | hR₂
      · rcases hUorR c₃ hnotV₃ with hU₃ | hR₃
        · exact Or.inl (Or.inr ⟨hU₂, hU₃⟩)
        · exact (Set.disjoint_left.mp h13 hR₁ hR₃).elim
      · exact (Set.disjoint_left.mp h12 hR₁ hR₂).elim
  have hdisjOV : Disjoint O ((c₁.V ∩ c₂.V) ∪ (c₂.V ∩ c₃.V) ∪ (c₃.V ∩ c₁.V)) := by
    rw [disjoint_left]
    intro z hzO hzV
    rcases hzO with (⟨h1, h2⟩ | ⟨h2, h3⟩) | ⟨h3, h1⟩
    · rcases hzV with (⟨v1, _⟩ | ⟨v2, _⟩) | ⟨_, v1⟩
      · exact Set.disjoint_left.mp c₁.disjoint_UV h1 v1
      · exact Set.disjoint_left.mp c₂.disjoint_UV h2 v2
      · exact Set.disjoint_left.mp c₁.disjoint_UV h1 v1
    · rcases hzV with (⟨_, v2⟩ | ⟨v2, _⟩) | ⟨v3, _⟩
      · exact Set.disjoint_left.mp c₂.disjoint_UV h2 v2
      · exact Set.disjoint_left.mp c₂.disjoint_UV h2 v2
      · exact Set.disjoint_left.mp c₃.disjoint_UV h3 v3
    · rcases hzV with (⟨v1, _⟩ | ⟨_, v3⟩) | ⟨v3, _⟩
      · exact Set.disjoint_left.mp c₁.disjoint_UV h1 v1
      · exact Set.disjoint_left.mp c₃.disjoint_UV h3 v3
      · exact Set.disjoint_left.mp c₃.disjoint_UV h3 v3
  have hfr : frontier O \ {p} ⊆ c₁.rem ∪ c₂.rem ∪ c₃.rem := by
    rintro z ⟨⟨hzCl, hzInt⟩, hzp⟩
    by_contra hzNotR
    have hnot1 : z ∉ c₁.rem := fun h ↦ hzNotR (Or.inl (Or.inl h))
    have hnot2 : z ∉ c₂.rem := fun h ↦ hzNotR (Or.inl (Or.inr h))
    have hnot3 : z ∉ c₃.rem := fun h ↦ hzNotR (Or.inr h)
    have h1 : z ∈ c₁.U ∪ c₁.V := by
      rw [c₁.union_eq_compl]
      rintro (rfl | h)
      · exact hzp rfl
      · exact hnot1 h
    have h2 : z ∈ c₂.U ∪ c₂.V := by
      rw [c₂.union_eq_compl]
      rintro (rfl | h)
      · exact hzp rfl
      · exact hnot2 h
    have h3 : z ∈ c₃.U ∪ c₃.V := by
      rw [c₃.union_eq_compl]
      rintro (rfl | h)
      · exact hzp rfl
      · exact hnot3 h
    have hzNotO : z ∉ O := fun h ↦ hzInt (hOo.interior_eq.symm ▸ h)
    have hzV : z ∈ (c₁.V ∩ c₂.V) ∪ (c₂.V ∩ c₃.V) ∪ (c₃.V ∩ c₁.V) := by
      rcases h1 with u1 | v1 <;> rcases h2 with u2 | v2 <;> rcases h3 with u3 | v3
      · exact (hzNotO (Or.inl (Or.inl ⟨u1, u2⟩))).elim
      · exact (hzNotO (Or.inl (Or.inl ⟨u1, u2⟩))).elim
      · exact (hzNotO (Or.inr ⟨u3, u1⟩)).elim
      · exact Or.inl (Or.inr ⟨v2, v3⟩)
      · exact (hzNotO (Or.inl (Or.inr ⟨u2, u3⟩))).elim
      · exact Or.inr ⟨v3, v1⟩
      · exact Or.inl (Or.inl ⟨v1, v2⟩)
      · exact Or.inl (Or.inl ⟨v1, v2⟩)
    have hVo : IsOpen ((c₁.V ∩ c₂.V) ∪ (c₂.V ∩ c₃.V) ∪ (c₃.V ∩ c₁.V)) :=
      ((c₁.isOpen_V.inter c₂.isOpen_V).union (c₂.isOpen_V.inter c₃.isOpen_V)).union
        (c₃.isOpen_V.inter c₁.isOpen_V)
    obtain ⟨w, hwV, hwO⟩ := mem_closure_iff.mp hzCl _ hVo hzV
    exact Set.disjoint_left.mp hdisjOV hwO hwV
  exact ⟨hOo, hOsub, hEsub, hdisjOV, hfr⟩

/-- Helper: given a cut generator avoiding any countable `M ∪ T` and separating `x` from `y`,
build a single 3-cut majority open pair `(A, B')` separating `[x]` from `[y]` with
boundaries contained in a countable remainder `R ⊆ {p}ᶜ` avoiding `M ∪ T₀`. -/
private theorem exists_majority_pair_avoiding
    {p : X} {M : Set X}
    (hiff : ∀ x y : ({p}ᶜ : Set X), AvoidsEquiv X p x y ↔
      ∀ c : ApexCut X p, Disjoint c.rem M → ¬(x.val ∈ c.U ∧ y.val ∈ c.V))
    {x y : ({p}ᶜ : Set X)}
    (hpick : ∀ T : Set X, T.Countable → T ⊆ {p}ᶜ →
      ∃ c : ApexCut X p, Disjoint c.rem (M ∪ T) ∧ x.val ∈ c.U ∧ y.val ∈ c.V)
    {T₀ : Set X} (hT₀c : T₀.Countable) (hT₀sub : T₀ ⊆ {p}ᶜ) :
    ∃ A B' R : Set X,
      IsOpen A ∧ IsOpen B' ∧ A ⊆ {p}ᶜ ∧ B' ⊆ {p}ᶜ ∧ Disjoint A B' ∧
      (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p x z → z.val ∈ A) ∧
      (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p y z → z.val ∈ B') ∧
      R.Countable ∧ R ⊆ {p}ᶜ ∧ Disjoint R (M ∪ T₀) ∧
      frontier A \ {p} ⊆ R ∧ frontier B' \ {p} ⊆ R := by
  obtain ⟨c₁, hc₁, hx₁, hy₁⟩ := hpick T₀ hT₀c hT₀sub
  obtain ⟨c₂, hc₂, hx₂, hy₂⟩ := hpick (T₀ ∪ c₁.rem) (hT₀c.union c₁.countable_rem)
    (union_subset hT₀sub c₁.rem_subset_compl)
  obtain ⟨c₃, hc₃, hx₃, hy₃⟩ := hpick (T₀ ∪ c₁.rem ∪ c₂.rem)
    ((hT₀c.union c₁.countable_rem).union c₂.countable_rem)
    (union_subset (union_subset hT₀sub c₁.rem_subset_compl) c₂.rem_subset_compl)
  have h12 : Disjoint c₁.rem c₂.rem :=
    ((hc₂.mono_right subset_union_right).mono_right subset_union_right).symm
  have h13 : Disjoint c₁.rem c₃.rem :=
    (((hc₃.mono_right subset_union_right).mono_right subset_union_left).mono_right
      subset_union_right).symm
  have h23 : Disjoint c₂.rem c₃.rem :=
    ((hc₃.mono_right subset_union_right).mono_right subset_union_right).symm
  have hM₁ : Disjoint c₁.rem M := hc₁.mono_right subset_union_left
  have hM₂ : Disjoint c₂.rem M := hc₂.mono_right subset_union_left
  have hM₃ : Disjoint c₃.rem M := hc₃.mono_right subset_union_left
  have hmajA := majority_open_of_three_cuts hiff hM₁ hM₂ hM₃ h12 h13 h23 hx₁ hx₂ hx₃
  have hmajB := majority_open_of_three_cuts hiff
    (by rwa [c₁.rem_symm]) (by rwa [c₂.rem_symm]) (by rwa [c₃.rem_symm])
    (by rwa [c₁.rem_symm, c₂.rem_symm]) (by rwa [c₁.rem_symm, c₃.rem_symm])
    (by rwa [c₂.rem_symm, c₃.rem_symm]) hy₁ hy₂ hy₃
  refine ⟨majorityOpen c₁ c₂ c₃, majorityOpen c₁.symm c₂.symm c₃.symm,
    c₁.rem ∪ c₂.rem ∪ c₃.rem, hmajA.1, hmajB.1, hmajA.2.1, hmajB.2.1, hmajA.2.2.2.1,
    hmajA.2.2.1, hmajB.2.2.1,
    (c₁.countable_rem.union c₂.countable_rem).union c₃.countable_rem,
    union_subset (union_subset c₁.rem_subset_compl c₂.rem_subset_compl) c₃.rem_subset_compl,
    ?_, hmajA.2.2.2.2,
    by simpa only [c₁.rem_symm, c₂.rem_symm, c₃.rem_symm] using hmajB.2.2.2.2⟩
  rw [disjoint_left]
  rintro z ((h | h) | h) (hzM | hzT₀)
  · exact Set.disjoint_left.mp hc₁ h (Or.inl hzM)
  · exact Set.disjoint_left.mp hc₁ h (Or.inr hzT₀)
  · exact Set.disjoint_left.mp hc₂ h (Or.inl hzM)
  · exact Set.disjoint_left.mp hc₂ h (Or.inr (Or.inl hzT₀))
  · exact Set.disjoint_left.mp hc₃ h (Or.inl hzM)
  · exact Set.disjoint_left.mp hc₃ h (Or.inr (Or.inl (Or.inl hzT₀)))

/-- **3-Cut Majority Separation of Entire `AvoidsEquiv` Classes:**
for any two inequivalent points `x, y ∈ {p}ᶜ` and any countable `B ⊆ {p}ᶜ`, there exist
open neighborhoods `O₁` of `[x]` and `O₂` of `[y]` in `{p}ᶜ` with disjoint closures in
`{p}ᶜ` (`closure O₁ ∩ closure O₂ = {p}`), closed countable dispersion boundaries avoiding
`B`, connected `insert p Oᵢ`, and totally disconnected `closure Oᵢ \ {p}`. -/
theorem exists_disjoint_closure_neighborhoods_of_classes_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X]
    {p : X} (hap : IsApexPoint X p)
    {x y : ({p}ᶜ : Set X)} (hxy : ¬AvoidsEquiv X p x y)
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ O₁ O₂ : Set X,
      IsOpen O₁ ∧ IsOpen O₂ ∧ O₁ ⊆ {p}ᶜ ∧ O₂ ⊆ {p}ᶜ ∧
      (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p x z → z.val ∈ O₁) ∧
      (∀ z : ({p}ᶜ : Set X), AvoidsEquiv X p y z → z.val ∈ O₂) ∧
      closure O₁ ∩ closure O₂ = {p} ∧
      (frontier O₁ \ {p}).Countable ∧ (frontier O₂ \ {p}).Countable ∧
      IsTotallyDisconnected (({p} ∪ (frontier O₁ \ {p}))ᶜ : Set X) ∧
      IsTotallyDisconnected (({p} ∪ (frontier O₂ \ {p}))ᶜ : Set X) ∧
      Disjoint (frontier O₁ \ {p}) B ∧ Disjoint (frontier O₂ \ {p}) B ∧
      IsPreconnected (insert p O₁) ∧ IsPreconnected (insert p O₂) ∧
      IsTotallyDisconnected (closure O₁ \ {p}) ∧ IsTotallyDisconnected (closure O₂ \ {p}) := by
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  obtain ⟨M, hMc, hMsub, hBM, hfresh, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ hBc hBsub
  have hnot := hxy
  rw [hiff] at hnot
  push Not at hnot
  obtain ⟨c₀, hc₀M, hxU₀, hyV₀⟩ := hnot
  obtain ⟨B₁, hB₁ℬ, hxB₁, hB₁U⟩ :=
    hℬ.exists_subset_of_mem_open (show x ∈ Subtype.val ⁻¹' c₀.U from hxU₀)
      (c₀.isOpen_U.preimage continuous_subtypeVal)
  obtain ⟨B₂, hB₂ℬ, hyB₂, hB₂V⟩ :=
    hℬ.exists_subset_of_mem_open (show y ∈ Subtype.val ⁻¹' c₀.V from hyV₀)
      (c₀.isOpen_V.preimage continuous_subtypeVal)
  have hpick : ∀ (T : Set X), T.Countable → T ⊆ {p}ᶜ →
      ∃ c : ApexCut X p, Disjoint c.rem (M ∪ T) ∧ x.val ∈ c.U ∧ y.val ∈ c.V := by
    intro T hTc hTsub
    obtain ⟨c, hcD, h1, h2⟩ := hfresh {⟨B₁, hB₁ℬ⟩} {⟨B₂, hB₂ℬ⟩} c₀ hc₀M
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₁U)
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hB₂V)
      (M ∪ T) (hMc.union hTc) (union_subset hMsub hTsub)
    exact ⟨c, hcD, h1 ⟨B₁, hB₁ℬ⟩ (Finset.mem_singleton_self _) ⟨x, hxB₁, rfl⟩,
      h2 ⟨B₂, hB₂ℬ⟩ (Finset.mem_singleton_self _) ⟨y, hyB₂, rfl⟩⟩
  obtain ⟨A₁, B₁', R₁, hA₁o, hB₁'o, hA₁sub, hB₁'sub, hAB₁disj, hA₁E, hB₁'E, hR₁c, hR₁sub,
    hR₁disj, hfrA₁, hfrB₁⟩ :=
    exists_majority_pair_avoiding hiff hpick countable_empty (empty_subset _)
  obtain ⟨A₂, B₂', R₂, hA₂o, hB₂'o, _, _, hAB₂disj, hA₂E, hB₂'E, hR₂c, _,
    hR₂disj, hfrA₂, hfrB₂⟩ := exists_majority_pair_avoiding hiff hpick hR₁c hR₁sub
  have hR₁R₂ : Disjoint R₁ R₂ := (hR₂disj.mono_right subset_union_right).symm
  let O₁ := A₁ ∩ A₂
  let O₂ := B₁' ∩ B₂'
  have hO₁o : IsOpen O₁ := hA₁o.inter hA₂o
  have hO₂o : IsOpen O₂ := hB₁'o.inter hB₂'o
  have hO₁sub : O₁ ⊆ {p}ᶜ := inter_subset_left.trans hA₁sub
  have hO₂sub : O₂ ⊆ {p}ᶜ := inter_subset_left.trans hB₁'sub
  have hdisj_clY : Disjoint (closure O₁ \ {p}) (closure O₂ \ {p}) := by
    rw [disjoint_left]
    rintro z ⟨hz1, hzp⟩ ⟨hz2, _⟩
    have hclA1 : z ∈ closure A₁ := closure_mono inter_subset_left hz1
    have hclB1 : z ∈ closure B₁' := closure_mono inter_subset_left hz2
    have hclA2 : z ∈ closure A₂ := closure_mono inter_subset_right hz1
    have hclB2 : z ∈ closure B₂' := closure_mono inter_subset_right hz2
    have hzR₁ : z ∈ R₁ := by
      have hnotA1 : z ∉ A₁ := fun h ↦ by
        obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hclB1 A₁ hA₁o h
        exact Set.disjoint_left.mp hAB₁disj hw1 hw2
      exact hfrA₁ ⟨⟨hclA1, hA₁o.interior_eq.symm ▸ hnotA1⟩, hzp⟩
    have hzR₂ : z ∈ R₂ := by
      have hnotA2 : z ∉ A₂ := fun h ↦ by
        obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hclB2 A₂ hA₂o h
        exact Set.disjoint_left.mp hAB₂disj hw1 hw2
      exact hfrA₂ ⟨⟨hclA2, hA₂o.interior_eq.symm ▸ hnotA2⟩, hzp⟩
    exact Set.disjoint_left.mp hR₁R₂ hzR₁ hzR₂
  have hfr₁_sub : frontier O₁ \ {p} ⊆ R₁ ∪ R₂ := by
    rintro z ⟨⟨hzCl, hzInt⟩, hzp⟩
    have hnotO₁ : z ∉ O₁ := fun h ↦ hzInt (hO₁o.interior_eq.symm ▸ h)
    by_cases hzA₁ : z ∈ A₁
    · exact Or.inr (hfrA₂ ⟨⟨closure_mono inter_subset_right hzCl,
        hA₂o.interior_eq.symm ▸ fun h ↦ hnotO₁ ⟨hzA₁, h⟩⟩, hzp⟩)
    · exact Or.inl
        (hfrA₁ ⟨⟨closure_mono inter_subset_left hzCl, hA₁o.interior_eq.symm ▸ hzA₁⟩, hzp⟩)
  have hfr₂_sub : frontier O₂ \ {p} ⊆ R₁ ∪ R₂ := by
    rintro z ⟨⟨hzCl, hzInt⟩, hzp⟩
    have hnotO₂ : z ∉ O₂ := fun h ↦ hzInt (hO₂o.interior_eq.symm ▸ h)
    by_cases hzB₁ : z ∈ B₁'
    · exact Or.inr (hfrB₂ ⟨⟨closure_mono inter_subset_right hzCl,
        hB₂'o.interior_eq.symm ▸ fun h ↦ hnotO₂ ⟨hzB₁, h⟩⟩, hzp⟩)
    · exact Or.inl
        (hfrB₁ ⟨⟨closure_mono inter_subset_left hzCl, hB₁'o.interior_eq.symm ▸ hzB₁⟩, hzp⟩)
  have hRdisjB : Disjoint (R₁ ∪ R₂) B :=
    (Set.disjoint_union_left.mpr ⟨hR₁disj.mono_right subset_union_left,
      hR₂disj.mono_right subset_union_left⟩).mono_right hBM
  let hcut₁ : ApexCut X p := {
    U := O₁, V := ({p}ᶜ : Set X) \ closure O₁,
    isOpen_U := hO₁o, isOpen_V := isClosed_singleton.isOpen_compl.sdiff isClosed_closure,
    nonempty_U := ⟨x.val, hA₁E x (avoidsEquiv_equivalence.refl x),
      hA₂E x (avoidsEquiv_equivalence.refl x)⟩,
    nonempty_V := ⟨y.val, y.property, fun hcl ↦
      Set.disjoint_left.mp hdisj_clY ⟨hcl, y.property⟩
        ⟨subset_closure ⟨hB₁'E y (avoidsEquiv_equivalence.refl y),
          hB₂'E y (avoidsEquiv_equivalence.refl y)⟩, y.property⟩⟩,
    disjoint_UV := disjoint_left.mpr fun _ hz1 hz2 ↦ hz2.2 (subset_closure hz1),
    subset_compl_U := hO₁sub, subset_compl_V := sdiff_subset,
    countable_rem := (hR₁c.union hR₂c).mono (by
      rintro z ⟨hzp, hnot⟩
      exact hfr₁_sub ⟨⟨by by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩),
        by rw [hO₁o.interior_eq]; exact fun h ↦ hnot (Or.inl h)⟩, hzp⟩)
  }
  let hcut₂ : ApexCut X p := {
    U := O₂, V := ({p}ᶜ : Set X) \ closure O₂,
    isOpen_U := hO₂o, isOpen_V := isClosed_singleton.isOpen_compl.sdiff isClosed_closure,
    nonempty_U := ⟨y.val, hB₁'E y (avoidsEquiv_equivalence.refl y),
      hB₂'E y (avoidsEquiv_equivalence.refl y)⟩,
    nonempty_V := ⟨x.val, x.property, fun hcl ↦
      Set.disjoint_left.mp hdisj_clY
        ⟨subset_closure ⟨hA₁E x (avoidsEquiv_equivalence.refl x),
          hA₂E x (avoidsEquiv_equivalence.refl x)⟩, x.property⟩ ⟨hcl, x.property⟩⟩,
    disjoint_UV := disjoint_left.mpr fun _ hz1 hz2 ↦ hz2.2 (subset_closure hz1),
    subset_compl_U := hO₂sub, subset_compl_V := sdiff_subset,
    countable_rem := (hR₁c.union hR₂c).mono (by
      rintro z ⟨hzp, hnot⟩
      exact hfr₂_sub ⟨⟨by by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩),
        by rw [hO₂o.interior_eq]; exact fun h ↦ hnot (Or.inl h)⟩, hzp⟩)
  }
  have hrem₁_eq : hcut₁.rem = frontier O₁ \ {p} := by
    ext z
    simp only [hcut₁, ApexCut.rem, frontier, hO₁o.interior_eq, Set.mem_sdiff, mem_union,
      mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hzp, hnot⟩
      refine ⟨⟨by by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩), fun h ↦ hnot (Or.inl h)⟩, hzp⟩
    · rintro ⟨⟨hzcl, hzO⟩, hzp⟩
      exact ⟨hzp, fun h ↦ h.elim hzO (fun h2 ↦ h2.2 hzcl)⟩
  have hrem₂_eq : hcut₂.rem = frontier O₂ \ {p} := by
    ext z
    simp only [hcut₂, ApexCut.rem, frontier, hO₂o.interior_eq, Set.mem_sdiff, mem_union,
      mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hzp, hnot⟩
      refine ⟨⟨by by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩), fun h ↦ hnot (Or.inl h)⟩, hzp⟩
    · rintro ⟨⟨hzcl, hzO⟩, hzp⟩
      exact ⟨hzp, fun h ↦ h.elim hzO (fun h2 ↦ h2.2 hzcl)⟩
  have hs₁ := hcut₁.structure hap
  have hs₂ := hcut₂.structure hap
  refine ⟨O₁, O₂, hO₁o, hO₂o, hO₁sub, hO₂sub,
    fun z hz ↦ ⟨hA₁E z hz, hA₂E z hz⟩, fun z hz ↦ ⟨hB₁'E z hz, hB₂'E z hz⟩, ?_,
    (hR₁c.union hR₂c).mono hfr₁_sub, (hR₁c.union hR₂c).mono hfr₂_sub,
    hrem₁_eq ▸ hs₁.1, hrem₂_eq ▸ hs₂.1,
    hRdisjB.mono_left hfr₁_sub, hRdisjB.mono_left hfr₂_sub,
    hs₁.2.1, hs₂.2.1, hs₁.2.2.2.2.2.1, hs₂.2.2.2.2.2.1⟩
  ext z
  constructor
  · rintro ⟨hz1, hz2⟩
    by_contra hzp
    exact Set.disjoint_left.mp hdisj_clY ⟨hz1, hzp⟩ ⟨hz2, hzp⟩
  · rintro rfl
    exact ⟨hs₁.2.2.2.1, hs₂.2.2.2.1⟩

/-- Corollary: every `AvoidsEquiv X p`-class is closed in `{p}ᶜ` and **totally
disconnected** (no puncture required). -/
theorem isTotallyDisconnected_avoidsEquiv_class
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) (x : ({p}ᶜ : Set X)) :
    IsClosed {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z} ∧
    IsTotallyDisconnected (Subtype.val '' {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z}) := by
  have hcl : IsClosed {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z} :=
    isClosed_avoidsEquiv.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨u, v, huv⟩ := exists_not_avoidsEquiv hnd hap
  have hex : ∃ y : ({p}ᶜ : Set X), ¬AvoidsEquiv X p x y := by
    by_cases hxu : AvoidsEquiv X p x u
    · exact ⟨v, fun hxv ↦
        huv (avoidsEquiv_equivalence.trans (avoidsEquiv_equivalence.symm hxu) hxv)⟩
    · exact ⟨u, hxu⟩
  obtain ⟨y, hxy⟩ := hex
  obtain ⟨O₁, _, _, _, hO₁sub, _, hE₁, _, _, _, _, _, _, _, _, _, _, htd₁, _⟩ :=
    exists_disjoint_closure_neighborhoods_of_classes_of_isApexPoint hap hxy countable_empty
      (empty_subset _)
  refine ⟨hcl, fun K hKsub hKconn ↦ htd₁ K (hKsub.trans ?_) hKconn⟩
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨subset_closure (hE₁ z hz), z.property⟩

/-- Helper: for a basic open `G` separated from `x` by a cut avoiding master set `M`,
construct an open neighborhood `U` of `[x]` in `{p}ᶜ` disjoint from `G` whose `Y`-frontier
is countable and disjoint from `M ∪ B`. -/
private theorem exists_class_neighborhood_disjoint_basic_open
    {p : X}
    {ℬ : Set (Set ({p}ᶜ : Set X))} (hℬ : IsTopologicalBasis ℬ)
    {M : Set X} (hMc : M.Countable) (hMsub : M ⊆ {p}ᶜ)
    (hfresh : ∀ (L₁ L₂ : Finset ℬ) (c : ApexCut X p),
      Disjoint c.rem M →
      (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U) →
      (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V) →
      ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
        ∃ c' : ApexCut X p, Disjoint c'.rem B ∧
          (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c'.U) ∧
          (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c'.V))
    (hiff : ∀ x y : ({p}ᶜ : Set X), AvoidsEquiv X p x y ↔
      ∀ c : ApexCut X p, Disjoint c.rem M → ¬(x.val ∈ c.U ∧ y.val ∈ c.V))
    {x : ({p}ᶜ : Set X)} {G : ℬ}
    (hsep : ∃ c : ApexCut X p, Disjoint c.rem M ∧ x.val ∈ c.U ∧ Subtype.val '' G.val ⊆ c.V)
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ U : Set X, IsOpen U ∧ U ⊆ {p}ᶜ ∧
      Subtype.val '' {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z} ⊆ U ∧
      Disjoint U (Subtype.val '' G.val) ∧
      (frontier U \ {p}).Countable ∧ Disjoint (frontier U \ {p}) (M ∪ B) := by
  obtain ⟨c₀, hc₀M, hxU₀, hGV₀⟩ := hsep
  obtain ⟨A₀, hA₀ℬ, hxA₀, hAU₀⟩ :=
    hℬ.exists_subset_of_mem_open (show x ∈ Subtype.val ⁻¹' c₀.U from hxU₀)
      (c₀.isOpen_U.preimage continuous_subtypeVal)
  have hpick : ∀ (T : Set X), T.Countable → T ⊆ {p}ᶜ →
      ∃ c : ApexCut X p, Disjoint c.rem (M ∪ B ∪ T) ∧ x.val ∈ c.U ∧
        Subtype.val '' G.val ⊆ c.V := by
    intro T hTc hTsub
    obtain ⟨c, hcD, h1, h2⟩ := hfresh {⟨A₀, hA₀ℬ⟩} {G} c₀ hc₀M
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact image_subset_iff.mpr hAU₀)
      (fun b hb ↦ by rw [Finset.mem_singleton.mp hb]; exact hGV₀)
      (M ∪ B ∪ T) ((hMc.union hBc).union hTc) (union_subset (union_subset hMsub hBsub) hTsub)
    exact ⟨c, hcD, h1 ⟨A₀, hA₀ℬ⟩ (Finset.mem_singleton_self _) ⟨x, hxA₀, rfl⟩,
      h2 G (Finset.mem_singleton_self _)⟩
  obtain ⟨c₁, hc₁, hx₁, hG₁⟩ := hpick ∅ countable_empty (empty_subset _)
  obtain ⟨c₂, hc₂, hx₂, hG₂⟩ := hpick c₁.rem c₁.countable_rem c₁.rem_subset_compl
  obtain ⟨c₃, hc₃, hx₃, hG₃⟩ := hpick (c₁.rem ∪ c₂.rem)
    (c₁.countable_rem.union c₂.countable_rem)
    (union_subset c₁.rem_subset_compl c₂.rem_subset_compl)
  have hmaj := majority_open_of_three_cuts hiff
    (hc₁.mono_right (subset_union_left.trans subset_union_left))
    (hc₂.mono_right (subset_union_left.trans subset_union_left))
    (hc₃.mono_right (subset_union_left.trans subset_union_left))
    (hc₂.mono_right subset_union_right).symm
    ((hc₃.mono_right subset_union_right).mono_right subset_union_left).symm
    ((hc₃.mono_right subset_union_right).mono_right subset_union_right).symm
    hx₁ hx₂ hx₃
  refine ⟨_, hmaj.1, hmaj.2.1, ?_, ?_,
    ((c₁.countable_rem.union c₂.countable_rem).union c₃.countable_rem).mono hmaj.2.2.2.2, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩; exact hmaj.2.2.1 z hz
  · exact hmaj.2.2.2.1.mono_right fun z hzG ↦ Or.inl (Or.inl ⟨hG₁ hzG, hG₂ hzG⟩)
  · refine Disjoint.mono_left hmaj.2.2.2.2 ?_
    rw [disjoint_left]
    rintro z ((h | h) | h) hzMB
    · exact Set.disjoint_left.mp hc₁ h (Or.inl hzMB)
    · exact Set.disjoint_left.mp hc₂ h (Or.inl hzMB)
    · exact Set.disjoint_left.mp hc₃ h (Or.inl hzMB)

/-- **Locally Finite Disjoint Closed Dispersion Sets Off Any `AvoidsEquiv` Class:**
for any `x : ({p}ᶜ : Set X)` with class `E := Subtype.val '' {z | AvoidsEquiv X p x z}`,
there exists a sequence `S : ℕ → Set X` of pairwise disjoint closed countable dispersion
sets of `{p}ᶜ` contained in `{p}ᶜ \ E` that is **locally finite** in `{p}ᶜ \ E`. -/
theorem exists_locallyFinite_disjoint_closed_dispersions_compl_class
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) (x : ({p}ᶜ : Set X)) :
    let E : Set X := Subtype.val '' {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z}
    ∃ S : ℕ → Set X,
      (∀ n, S n ⊆ {p}ᶜ \ E ∧
        IsClosed (Subtype.val ⁻¹' S n : Set ({p}ᶜ : Set X)) ∧
        (S n).Countable ∧
        IsTotallyDisconnected (({p} ∪ S n)ᶜ : Set X)) ∧
      Pairwise (fun m n ↦ Disjoint (S m) (S n)) ∧
      LocallyFinite (fun n ↦ (Subtype.val ⁻¹' S n : Set (({p}ᶜ \ E) : Set X))) := by
  classical
  intro E
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis (({p}ᶜ : Set X))
  have : Countable ℬ := hℬc.to_subtype
  obtain ⟨M, hMc, hMsub, _, hfresh, hiff⟩ :=
    exists_master_avoidance_set_of_isApexPoint hℬc hℬ countable_empty (empty_subset _)
  let Sep (G : ℬ) : Prop :=
    ∃ c : ApexCut X p, Disjoint c.rem M ∧ x.val ∈ c.U ∧ Subtype.val '' G.val ⊆ c.V ∧
      G.val.Nonempty
  have hSep_ne : ∃ G : ℬ, Sep G := by
    obtain ⟨u, v, huv⟩ := exists_not_avoidsEquiv hnd hap
    have hex : ∃ y : ({p}ᶜ : Set X), ¬AvoidsEquiv X p x y := by
      by_cases hxu : AvoidsEquiv X p x u
      · exact ⟨v, fun hxv ↦
          huv (avoidsEquiv_equivalence.trans (avoidsEquiv_equivalence.symm hxu) hxv)⟩
      · exact ⟨u, hxu⟩
    obtain ⟨y, hxy⟩ := hex
    rw [hiff] at hxy
    push Not at hxy
    obtain ⟨c, hcM, hxU, hyV⟩ := hxy
    obtain ⟨G, hGℬ, hyG, hGV⟩ :=
      hℬ.exists_subset_of_mem_open (show y ∈ Subtype.val ⁻¹' c.V from hyV)
        (c.isOpen_V.preimage continuous_subtypeVal)
    exact ⟨⟨G, hGℬ⟩, c, hcM, hxU, image_subset_iff.mpr hGV, ⟨y, hyG⟩⟩
  have : Nonempty {G : ℬ // Sep G} := ⟨⟨Classical.choose hSep_ne, Classical.choose_spec hSep_ne⟩⟩
  obtain ⟨enumG, henum_surj⟩ := exists_surjective_nat {G : ℬ // Sep G}
  let Gseq (r : ℕ) : ℬ := (enumG r).val
  have hGsep : ∀ r, Sep (Gseq r) := fun r ↦ (enumG r).property
  have hstep_single : ∀ (r : ℕ) (B : Set X), B.Countable → B ⊆ {p}ᶜ →
      ∃ U : Set X, IsOpen U ∧ U ⊆ {p}ᶜ ∧ E ⊆ U ∧
        Disjoint U (Subtype.val '' (Gseq r).val) ∧
        (frontier U \ {p}).Countable ∧ Disjoint (frontier U \ {p}) (M ∪ B) := fun r B hBc hBsub ↦
    let ⟨c, hcM, hxU, hGV, _⟩ := hGsep r
    exists_class_neighborhood_disjoint_basic_open hℬ hMc hMsub hfresh hiff ⟨c, hcM, hxU, hGV⟩
      hBc hBsub
  have hstep_n : ∀ (n : ℕ) (B : Set X), B.Countable → B ⊆ {p}ᶜ →
      ∃ S : Set X, S ⊆ {p}ᶜ \ E ∧
        IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧ S.Countable ∧
        IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
        Disjoint S B ∧ ∀ r ≤ n, Disjoint S (Subtype.val '' (Gseq r).val) := by
    intro n B hBc hBsub
    let Uf (r : Fin (n + 1)) : Set X := Classical.choose (hstep_single r.val B hBc hBsub)
    have hUf : ∀ r : Fin (n + 1), IsOpen (Uf r) ∧ Uf r ⊆ {p}ᶜ ∧ E ⊆ Uf r ∧
        Disjoint (Uf r) (Subtype.val '' (Gseq r.val).val) ∧
        (frontier (Uf r) \ {p}).Countable ∧ Disjoint (frontier (Uf r) \ {p}) (M ∪ B) :=
      fun r ↦ Classical.choose_spec (hstep_single r.val B hBc hBsub)
    let O : Set X := ⋂ r : Fin (n + 1), Uf r
    have hOo : IsOpen O := isOpen_iInter_of_finite fun r ↦ (hUf r).1
    have hOsub : O ⊆ {p}ᶜ := (Set.iInter_subset Uf ⟨0, Nat.succ_pos n⟩).trans (hUf _).2.1
    have hEO : E ⊆ O := Set.subset_iInter fun r ↦ (hUf r).2.2.1
    let S : Set X := frontier O \ {p}
    have hSsub_union : S ⊆ ⋃ r : Fin (n + 1), frontier (Uf r) \ {p} := by
      rintro z ⟨⟨hzCl, hzInt⟩, hzp⟩
      have hnotO : z ∉ O := fun h ↦ hzInt (hOo.interior_eq.symm ▸ h)
      obtain ⟨r, hr⟩ := not_forall.mp (by simpa [O] using hnotO)
      exact Set.mem_iUnion.mpr ⟨r, ⟨closure_mono (Set.iInter_subset Uf r) hzCl,
        (hUf r).1.interior_eq.symm ▸ hr⟩, hzp⟩
    have hSc : S.Countable :=
      (Set.countable_iUnion fun r ↦ (hUf r).2.2.2.2.1).mono hSsub_union
    have hSdisjB : Disjoint S B := (Set.disjoint_iUnion_left.mpr fun r ↦
      (hUf r).2.2.2.2.2.mono_right subset_union_right).mono_left hSsub_union
    have hSsub_complE : S ⊆ {p}ᶜ \ E := by
      rintro z ⟨⟨_, hzInt⟩, hzp⟩
      exact ⟨hzp, fun hzE ↦ hzInt (hOo.interior_eq.symm ▸ hEO hzE)⟩
    have hScl : IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) := by
      have hEq : (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) = Subtype.val ⁻¹' frontier O := by
        ext z; simp [S]
      rw [hEq]
      exact isClosed_frontier.preimage continuous_subtypeVal
    have hSdisjG : ∀ r ≤ n, Disjoint S (Subtype.val '' (Gseq r).val) := by
      intro r hr
      let rf : Fin (n + 1) := ⟨r, Nat.lt_succ_of_le hr⟩
      have hdisj_open : Disjoint O (Subtype.val '' (Gseq r).val) :=
        (hUf rf).2.2.2.1.mono_left (Set.iInter_subset Uf rf)
      have hGopen : IsOpen (Subtype.val '' (Gseq r).val) :=
        isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ (hℬ.isOpen (Gseq r).property)
      rw [disjoint_left]
      rintro z ⟨⟨hzCl, _⟩, _⟩ hzG
      obtain ⟨w, hwG, hwO⟩ := mem_closure_iff.mp hzCl _ hGopen hzG
      exact Set.disjoint_left.mp hdisj_open hwO hwG
    obtain ⟨_, _, _, _, g0, hg0⟩ := hGsep 0
    let hcut : ApexCut X p := {
      U := O, V := ({p}ᶜ : Set X) \ closure O,
      isOpen_U := hOo, isOpen_V := isClosed_singleton.isOpen_compl.sdiff isClosed_closure,
      nonempty_U := ⟨x.val, hEO ⟨x, avoidsEquiv_equivalence.refl x, rfl⟩⟩,
      nonempty_V := ⟨g0.val, g0.property, fun hcl ↦ by
        have hG0o : IsOpen (Subtype.val '' (Gseq 0).val) :=
          isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ (hℬ.isOpen (Gseq 0).property)
        obtain ⟨w, hwG, hwO⟩ := mem_closure_iff.mp hcl _ hG0o ⟨g0, hg0, rfl⟩
        exact Set.disjoint_left.mp
          ((hUf ⟨0, Nat.succ_pos n⟩).2.2.2.1.mono_left (Set.iInter_subset Uf ⟨0, Nat.succ_pos n⟩))
          hwO hwG⟩,
      disjoint_UV := disjoint_left.mpr fun _ h1 h2 ↦ h2.2 (subset_closure h1),
      subset_compl_U := hOsub, subset_compl_V := sdiff_subset,
      countable_rem := hSc.mono (by
        rintro z ⟨hzp, hnot⟩
        refine ⟨⟨?_, ?_⟩, hzp⟩
        · by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩)
        · rw [hOo.interior_eq]; exact fun h ↦ hnot (Or.inl h))
    }
    have hrem_eq : hcut.rem = S := by
      ext z
      simp only [hcut, ApexCut.rem, S, frontier, hOo.interior_eq, Set.mem_sdiff, mem_union,
        mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hzp, hnot⟩
        refine ⟨⟨?_, fun h ↦ hnot (Or.inl h)⟩, hzp⟩
        by_contra hcl; exact hnot (Or.inr ⟨hzp, hcl⟩)
      · rintro ⟨⟨hzcl, hzO⟩, hzp⟩
        refine ⟨hzp, fun h ↦ h.elim hzO (fun h2 ↦ h2.2 hzcl)⟩
    have htd : IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) := hrem_eq ▸ (hcut.structure hap).1
    exact ⟨S, hSsub_complE, hScl, hSc, htd, hSdisjB, hSdisjG⟩
  let recStep : ∀ n : ℕ,
      (∀ m < n, {S : Set X // S ⊆ {p}ᶜ \ E ∧
        IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧ S.Countable ∧
        IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
        ∀ r ≤ m, Disjoint S (Subtype.val '' (Gseq r).val)}) →
      {S : Set X // S ⊆ {p}ᶜ \ E ∧
        IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧ S.Countable ∧
        IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧
        ∀ r ≤ n, Disjoint S (Subtype.val '' (Gseq r).val)} := fun n ih ↦ by
    let B : Set X := ⋃ m : Fin n, (ih m.val m.isLt).val
    have hBc : B.Countable := Set.countable_iUnion fun m ↦ (ih m.val m.isLt).property.2.2.1
    have hBsub : B ⊆ {p}ᶜ :=
      Set.iUnion_subset fun m ↦ (ih m.val m.isLt).property.1.trans sdiff_subset
    have hex := hstep_n n B hBc hBsub
    have hsp := Classical.choose_spec hex
    exact ⟨Classical.choose hex, hsp.1, hsp.2.1, hsp.2.2.1, hsp.2.2.2.1, hsp.2.2.2.2.2⟩
  let F := WellFounded.fix wellFounded_lt recStep
  have hdisj_lt : ∀ {m n : ℕ}, m < n → Disjoint (F n).val (F m).val := by
    intro m n hmn
    have hFn : F n = recStep n (fun k _ ↦ F k) := WellFounded.fix_eq wellFounded_lt recStep n
    change Disjoint (F n).val (F m).val
    rw [hFn]
    dsimp only [recStep]
    have hsp := Classical.choose_spec (hstep_n n _
      (Set.countable_iUnion fun k : Fin n ↦ (F k.val).property.2.2.1)
      (Set.iUnion_subset fun k : Fin n ↦ (F k.val).property.1.trans sdiff_subset))
    exact hsp.2.2.2.2.1.mono_right (Set.subset_iUnion (fun k : Fin n ↦ (F k.val).val) ⟨m, hmn⟩)
  refine ⟨fun n ↦ (F n).val,
    fun n ↦ ⟨(F n).property.1, (F n).property.2.1, (F n).property.2.2.1, (F n).property.2.2.2.1⟩,
    ?_, ?_⟩
  · intro m n hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hdisj_lt h).symm
    · exact hdisj_lt h
  · intro y
    have hy_notE : ¬AvoidsEquiv X p x ⟨y.val, y.property.1⟩ := fun heq ↦
      y.property.2 ⟨⟨y.val, y.property.1⟩, heq, rfl⟩
    rw [hiff] at hy_notE
    push Not at hy_notE
    obtain ⟨c, hcM, hxU, hyV⟩ := hy_notE
    obtain ⟨G, hGℬ, hyG, hGV⟩ :=
      hℬ.exists_subset_of_mem_open (show (⟨y.val, y.property.1⟩ : ({p}ᶜ : Set X)) ∈
          Subtype.val ⁻¹' c.V from hyV)
        (c.isOpen_V.preimage continuous_subtypeVal)
    have hGSep : Sep ⟨G, hGℬ⟩ :=
      ⟨c, hcM, hxU, image_subset_iff.mpr hGV, ⟨⟨y.val, y.property.1⟩, hyG⟩⟩
    obtain ⟨r, hr⟩ := henum_surj ⟨⟨G, hGℬ⟩, hGSep⟩
    have hGeq : Gseq r = ⟨G, hGℬ⟩ := congrArg Subtype.val hr
    let W : Set (({p}ᶜ \ E) : Set X) := Subtype.val ⁻¹' (Subtype.val '' G)
    have hWo : IsOpen W :=
      (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal G (hℬ.isOpen hGℬ)).preimage
        continuous_subtypeVal
    have hyW : y ∈ W := ⟨⟨y.val, y.property.1⟩, hyG, rfl⟩
    refine ⟨W, hWo.mem_nhds hyW, (Set.finite_lt_nat r).subset ?_⟩
    intro n hn
    by_contra hge
    have hrn : r ≤ n := Nat.le_of_not_lt hge
    obtain ⟨z, hzS, hzW⟩ := hn
    have hzG : z.val ∈ Subtype.val '' (Gseq r).val := by rw [hGeq]; exact hzW
    exact Set.disjoint_left.mp ((F n).property.2.2.2.2 r hrn) hzS hzG

/-- Helper: a continuous function defined constantly as `φ n` on each piece `S n` of a
locally finite pairwise disjoint closed family in `U` is continuous on `⋃ n, S n`. -/
private theorem continuous_piecewise_of_locallyFinite_closed
    {U : Type*} [TopologicalSpace U] {Z : Type*} [TopologicalSpace Z]
    {S : ℕ → Set U} (hScl : ∀ n, IsClosed (S n))
    (hSdisj : Pairwise (fun m n ↦ Disjoint (S m) (S n)))
    (hSlf : LocallyFinite S) (φ : ℕ → Z) :
    ∃ f : C((⋃ n, S n : Set U), Z), ∀ n (x : (⋃ k, S k : Set U)), x.val ∈ S n → f x = φ n := by
  classical
  let A : Set U := ⋃ n, S n
  let g : A → Z := fun x ↦ φ (Classical.choose (Set.mem_iUnion.mp x.property))
  have hg_eq : ∀ n (x : A), x.val ∈ S n → g x = φ n := by
    intro n x hxn
    have hm : x.val ∈ S (Classical.choose (Set.mem_iUnion.mp x.property)) :=
      Classical.choose_spec (Set.mem_iUnion.mp x.property)
    have heq : Classical.choose (Set.mem_iUnion.mp x.property) = n := by
      by_contra hne
      exact Set.disjoint_left.mp (hSdisj hne) hm hxn
    simp only [g, heq]
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    obtain ⟨m, hxm⟩ := Set.mem_iUnion.mp x.property
    obtain ⟨W, hWnhds, hWfin⟩ := hSlf x.val
    obtain ⟨V, hVW, hVo, hxV⟩ := mem_nhds_iff.mp hWnhds
    let Bad : Set ℕ := {k | (S k ∩ W).Nonempty ∧ k ≠ m}
    have hBad_fin : Bad.Finite := hWfin.subset fun k hk ↦ hk.1
    have hBad_cl : IsClosed (⋃ k ∈ Bad, S k) := hBad_fin.isClosed_biUnion fun k _ ↦ hScl k
    let V' : Set U := V \ (⋃ k ∈ Bad, S k)
    have hV'o : IsOpen V' := hVo.sdiff hBad_cl
    have hxV' : x.val ∈ V' := ⟨hxV, fun hxU ↦ by
      obtain ⟨k, hkBad, hxk⟩ := Set.mem_iUnion₂.mp hxU
      exact Set.disjoint_left.mp (hSdisj hkBad.2) hxk hxm⟩
    have hconst : ∀ y : A, y.val ∈ V' → g y = g x := by
      intro y hyV'
      obtain ⟨k, hyk⟩ := Set.mem_iUnion.mp y.property
      have hkm : k = m := by
        by_contra hne
        exact hyV'.2 (Set.mem_biUnion ⟨⟨y.val, hyk, hVW hyV'.1⟩, hne⟩ hyk)
      rw [hg_eq m x hxm, hg_eq m y (hkm ▸ hyk)]
    have hnhds : Subtype.val ⁻¹' V' ∈ 𝓝 x := (hV'o.preimage continuous_subtypeVal).mem_nhds hxV'
    exact continuousAt_const.congr (Filter.eventually_of_mem hnhds fun y hy ↦ (hconst y hy).symm)
  exact ⟨⟨g, hg_cont⟩, hg_eq⟩

/-- **General Compact-Avoidance and Tietze Unbounded `ℝ` / Dense `ℕ → ℝ` Maps:**
on any open `U ⊆ {p}ᶜ` carrying a pairwise disjoint sequence of dispersion sets
`S n ⊆ X` of `{p}ᶜ` whose traces in `U` are closed and locally finite in `U`:
1. every compact `K ⊆ U` misses `S n` for all sufficiently large `n`;
2. there exists a continuous `f : U → ℝ` mapping every nondegenerate connected `M ⊆ U`
   onto `ℝ`;
3. there exists a continuous `F : U → (ℕ → ℝ)` mapping every nondegenerate connected
   `M ⊆ U` densely into `ℕ → ℝ`. -/
theorem exists_unbounded_and_dense_tietze_maps_of_locallyFinite_dispersions
    [PolishSpace X] {p : X} {U : Set X} (hUo : IsOpen U) (hUsub : U ⊆ {p}ᶜ)
    {S : ℕ → Set X}
    (hScl : ∀ n, IsClosed (Subtype.val ⁻¹' S n : Set U))
    (hStd : ∀ n, IsTotallyDisconnected (({p} ∪ S n)ᶜ : Set X))
    (hSdisj : Pairwise (fun m n ↦ Disjoint (S m) (S n)))
    (hSlf : LocallyFinite (fun n ↦ (Subtype.val ⁻¹' S n : Set U))) :
    (∀ K : Set X, K ⊆ U → IsCompact K → ∃ N : ℕ, ∀ n ≥ N, Disjoint K (S n)) ∧
    (∃ f : U → ℝ, Continuous f ∧
      ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial →
        f '' (Subtype.val ⁻¹' M) = Set.univ) ∧
    (∃ F : U → (ℕ → ℝ), Continuous F ∧
      ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial →
        Dense (F '' (Subtype.val ⁻¹' M))) := by
  have : PolishSpace U := hUo.polishSpace
  let SU : ℕ → Set U := fun n ↦ Subtype.val ⁻¹' S n
  have hSUdisj : Pairwise (fun m n ↦ Disjoint (SU m) (SU n)) := fun m n hne ↦
    (hSdisj hne).preimage Subtype.val
  have hUnion_cl : IsClosed (⋃ n, SU n) := hSlf.isClosed_iUnion hScl
  have hhit : ∀ (M : Set X), M ⊆ U → IsPreconnected M → M.Nontrivial →
      ∀ n : ℕ, ∃ y : U, y.val ∈ M ∧ y ∈ SU n := by
    intro M hMU hMconn hMnt n
    by_contra hnone
    have hMsub : M ⊆ ({p} ∪ S n)ᶜ := by
      intro z hzM hbad
      rcases hbad with rfl | hzS
      · exact hUsub (hMU hzM) rfl
      · exact hnone ⟨⟨z, hMU hzM⟩, hzM, hzS⟩
    obtain ⟨a, ha, b, hb, hab⟩ := hMnt
    exact hab (hStd n M hMsub hMconn ha hb)
  refine ⟨?_, ?_, ?_⟩
  · -- Compact avoidance
    intro K hKU hKcomp
    have hKU_comp : IsCompact (Subtype.val ⁻¹' K : Set U) :=
      IsInducing.subtypeVal.isCompact_preimage' hKcomp (by rw [Subtype.range_coe]; exact hKU)
    have hfin : {n : ℕ | (SU n ∩ (Subtype.val ⁻¹' K : Set U)).Nonempty}.Finite :=
      hSlf.finite_nonempty_inter_compact hKU_comp
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, fun n hn ↦ disjoint_left.mpr fun z hzK hzS ↦ ?_⟩
    have hle : n ≤ N := hN ⟨⟨z, hKU hzK⟩, hzS, hzK⟩
    omega
  · -- Unbounded ℝ-surjection via alternating ±n labels and Tietze
    let φ : ℕ → ℝ := fun n ↦ if n % 2 = 0 then (n : ℝ) else -(n : ℝ)
    obtain ⟨f₀, hf₀⟩ := continuous_piecewise_of_locallyFinite_closed hScl hSUdisj hSlf φ
    obtain ⟨f, hf_res⟩ := ContinuousMap.exists_restrict_eq hUnion_cl f₀
    refine ⟨f, f.continuous, fun M hMU hMconn hMnt ↦ ?_⟩
    have hMsub_conn : IsPreconnected (Subtype.val ⁻¹' M : Set U) := by
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hMU]
    have himg_conn : IsPreconnected (f '' (Subtype.val ⁻¹' M)) :=
      hMsub_conn.image f f.continuous.continuousOn
    have hval_hit : ∀ n : ℕ, φ n ∈ f '' (Subtype.val ⁻¹' M) := by
      intro n
      obtain ⟨y, hyM, hyS⟩ := hhit M hMU hMconn hMnt n
      refine ⟨y, hyM, ?_⟩
      have hres_y : f y = f₀ ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩ :=
        congrArg (fun h : C((⋃ k, SU k : Set U), ℝ) ↦ h ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩) hf_res
      rw [hres_y]
      exact hf₀ n ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩ hyS
    ext r
    simp only [mem_univ, iff_true]
    obtain ⟨k, hk⟩ := exists_nat_gt |r|
    have hlow : φ (2 * k + 1) ≤ r := by
      have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
      simp only [φ, hmod, ↓reduceIte]
      have h1 : -((2 * k + 1 : ℕ) : ℝ) ≤ -(k : ℝ) := by push_cast; linarith
      linarith [neg_abs_le r]
    have hhigh : r ≤ φ (2 * k) := by
      have hmod : (2 * k) % 2 = 0 := by omega
      simp only [φ, hmod, ↓reduceIte]
      have h1 : (k : ℝ) ≤ ((2 * k : ℕ) : ℝ) := by push_cast; linarith
      linarith [le_abs_self r]
    exact himg_conn.Icc_subset (hval_hit (2 * k + 1)) (hval_hit (2 * k)) ⟨hlow, hhigh⟩
  · -- Dense image in ℕ → ℝ via countable dense sequence and Tietze
    obtain ⟨Q, hQc, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → ℝ)
    have hQne : Q.Nonempty := hQdense.nonempty
    have : Nonempty Q := hQne.to_subtype
    have : Countable Q := hQc.to_subtype
    obtain ⟨enumQ, henumQ_surj⟩ := exists_surjective_nat Q
    let ψ : ℕ → (ℕ → ℝ) := fun n ↦ (enumQ n).val
    obtain ⟨F₀, hF₀⟩ := continuous_piecewise_of_locallyFinite_closed hScl hSUdisj hSlf ψ
    obtain ⟨F, hF_res⟩ := ContinuousMap.exists_restrict_eq hUnion_cl F₀
    refine ⟨F, F.continuous, fun M hMU hMconn hMnt ↦ ?_⟩
    have hQsub : Q ⊆ F '' (Subtype.val ⁻¹' M) := by
      intro q hqQ
      obtain ⟨n, hn⟩ := henumQ_surj ⟨q, hqQ⟩
      obtain ⟨y, hyM, hyS⟩ := hhit M hMU hMconn hMnt n
      refine ⟨y, hyM, ?_⟩
      have hres_y : F y = F₀ ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩ :=
        congrArg (fun h : C((⋃ k, SU k : Set U), ℕ → ℝ) ↦ h ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩)
          hF_res
      rw [hres_y, hF₀ n ⟨y, Set.mem_iUnion.mpr ⟨n, hyS⟩⟩ hyS]
      exact congrArg Subtype.val hn
    exact hQdense.mono hQsub

/-- On the entire complement of the apex, one continuous function sends every
nondegenerate connected set onto the line and a second sends each densely into the
countable power of the line. A closed countable dispersion set can avoid the union
of an arbitrary countable set and an arbitrary compact set in this complement. -/
theorem exists_global_maps_compl_apex
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    let Y : Set X := {p}ᶜ
    (∀ B K : Set X, B ⊆ Y → B.Countable → K ⊆ Y → IsCompact K →
      ∃ S : Set X, S ⊆ Y ∧ IsClosed (Subtype.val ⁻¹' S : Set Y) ∧ S.Countable ∧
        IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧ Disjoint S (B ∪ K)) ∧
    (∃ f : Y → ℝ, Continuous f ∧ ∀ M : Set X, M ⊆ Y → IsPreconnected M → M.Nontrivial →
      f '' (Subtype.val ⁻¹' M) = Set.univ) ∧
    (∃ F : Y → (ℕ → ℝ), Continuous F ∧ ∀ M : Set X, M ⊆ Y → IsPreconnected M → M.Nontrivial →
      Dense (F '' (Subtype.val ⁻¹' M))) := by
  intro Y
  constructor
  · intro B K hb hc hK hKc
    obtain ⟨O, _, _, _, _, hs, hd, hB, hl⟩ := exists_locallyFinite_cells_avoiding hnd hap hc hb
    obtain ⟨hk, _⟩ := exists_unbounded_and_dense_tietze_maps_of_locallyFinite_dispersions
      (U := Y) isClosed_singleton.isOpen_compl (Subset.refl Y) (fun n ↦ (hs n).1)
      (fun n ↦ (hs n).2.2) hd hl
    obtain ⟨n, hn⟩ := hk K hK hKc
    exact ⟨frontier (O n) \ {p}, fun _ hx ↦ hx.2, (hs n).1, (hs n).2.1, (hs n).2.2,
      disjoint_union_right.mpr ⟨hB n, (hn n le_rfl).symm⟩⟩
  · obtain ⟨O, _, _, _, _, hs, hd, _, hl⟩ :=
      exists_locallyFinite_cells_avoiding hnd hap countable_empty (empty_subset _)
    exact (exists_unbounded_and_dense_tietze_maps_of_locallyFinite_dispersions
      (U := Y) isClosed_singleton.isOpen_compl (Subset.refl Y) (fun n ↦ (hs n).1)
      (fun n ↦ (hs n).2.2) hd hl).2

/-- Corollary: for every `AvoidsEquiv X p`-class `E`, the open complement `U := {p}ᶜ \ E`
admits compact-avoiding closed countable dispersion sets, a continuous `f : U → ℝ`
mapping every nondegenerate connected subset of `U` onto `ℝ`, and a continuous
`F : U → (ℕ → ℝ)` mapping every nondegenerate connected subset of `U` densely into
`ℕ → ℝ`. -/
theorem exists_unbounded_and_dense_maps_compl_class_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) (x : ({p}ᶜ : Set X)) :
    let E : Set X := Subtype.val '' {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z}
    let U : Set X := {p}ᶜ \ E
    (∀ K : Set X, K ⊆ U → IsCompact K →
      ∃ S : Set X, S ⊆ U ∧ IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧
        S.Countable ∧ IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧ Disjoint K S) ∧
    (∃ f : U → ℝ, Continuous f ∧
      ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial →
        f '' (Subtype.val ⁻¹' M) = Set.univ) ∧
    (∃ F : U → (ℕ → ℝ), Continuous F ∧
      ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial →
        Dense (F '' (Subtype.val ⁻¹' M))) := by
  intro E U
  have hEcl_Y : IsClosed {z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z} :=
    (isTotallyDisconnected_avoidsEquiv_class hnd hap x).1
  have hUo : IsOpen U := by
    have hEq : U = Subtype.val '' ({z : ({p}ᶜ : Set X) | AvoidsEquiv X p x z}ᶜ) := by
      ext y
      constructor
      · rintro ⟨hyp, hyE⟩
        exact ⟨⟨y, hyp⟩, fun h ↦ hyE ⟨⟨y, hyp⟩, h, rfl⟩, rfl⟩
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z.property, fun ⟨w, hw, hEq⟩ ↦ hz ((Subtype.ext hEq) ▸ hw)⟩
    rw [hEq]
    exact isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ hEcl_Y.isOpen_compl
  obtain ⟨S, hSprop, hSdisj, hSlf⟩ :=
    exists_locallyFinite_disjoint_closed_dispersions_compl_class hnd hap x
  have hSclU : ∀ n, IsClosed (Subtype.val ⁻¹' S n : Set U) := fun n ↦ by
    let j : U → ({p}ᶜ : Set X) := fun z ↦ ⟨z.val, z.property.1⟩
    have hj_cont : Continuous j := Continuous.subtype_mk continuous_subtypeVal _
    exact (hSprop n).2.1.preimage hj_cont
  obtain ⟨hcomp, hf, hF⟩ := exists_unbounded_and_dense_tietze_maps_of_locallyFinite_dispersions
    hUo sdiff_subset hSclU (fun n ↦ (hSprop n).2.2.2) hSdisj hSlf
  refine ⟨fun K hKU hKcomp ↦ ?_, hf, hF⟩
  obtain ⟨N, hN⟩ := hcomp K hKU hKcomp
  exact ⟨S N, (hSprop N).1, (hSprop N).2.1, (hSprop N).2.2.1, (hSprop N).2.2.2, hN N le_rfl⟩

/-- **Sharp Apex Connected-Accumulation Dichotomy:**
every apex candidate without a dispersion point satisfies either:
- **Regime I:** every nondegenerate preconnected subset `M ⊆ {p}ᶜ` accumulates at `p`
  (equivalently, every closed subset of `X` missing `p` is totally disconnected); or
- **Regime II:** there exists a closed (in `X`) nondegenerate connected Polish subspace
  `K ⊆ {p}ᶜ` missing `p`, which inherits:
  1. `ω₁` pairwise disjoint closed countable dispersion sets of `K`;
  2. no countable transversal for its countable closed separators (hence no apex point);
  3. infinitely many pairwise disjoint relatively open cells `K ∩ O n` with pairwise
     disjoint closures in `K`, each containing a countable dispersion set of `K`;
  4. a continuous map `g : K → ℝ` into `[0, 1]` mapping every nondegenerate connected
     subset of `K` onto `[0, 1]`, with totally disconnected closed half-bands and
     closed totally disconnected dispersion fibers for every `t ∈ (0, 1)`. -/
theorem apex_connected_accumulation_dichotomy
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    (∀ F : Set X, IsClosed F → p ∉ F → IsTotallyDisconnected F) ∨
    (∃ K : Set X, IsClosed K ∧ K ⊆ {p}ᶜ ∧ IsPreconnected K ∧ K.Nontrivial ∧
      (∃ S : Set.Iio (Ordinal.omega 1 : Ordinal.{u}) → Set X,
        (∀ α, S α ⊆ K ∧ IsClosed (S α) ∧ (S α).Countable ∧
          IsTotallyDisconnected (K \ S α)) ∧
        Pairwise (fun α β ↦ Disjoint (S α) (S β))) ∧
      (∀ T : Set X, T.Countable → T ⊆ K →
        ∃ S : Set K, ClosedSeparator S ∧ S.Countable ∧ Disjoint (Subtype.val '' S) T) ∧
      (∃ O : ℕ → Set X,
        (∀ n, IsOpen (O n) ∧ (K ∩ O n).Nonempty) ∧
        Pairwise (fun m n ↦ Disjoint (closure (K ∩ O m)) (closure (K ∩ O n))) ∧
        (∀ n, ∃ D : Set X, D.Countable ∧ D ⊆ K ∩ O n ∧ IsTotallyDisconnected (K \ D))) ∧
      (∃ g : K → ℝ, Continuous g ∧ (∀ y, g y ∈ Icc (0 : ℝ) 1) ∧
        (∀ M : Set X, M ⊆ K → IsPreconnected M → M.Nontrivial →
          Icc (0 : ℝ) 1 ⊆ g '' (Subtype.val ⁻¹' M)) ∧
        (∀ t ∈ Ioo (0 : ℝ) 1,
          IsTotallyDisconnected (Subtype.val '' {y : K | g y ≤ t}) ∧
          IsTotallyDisconnected (Subtype.val '' {y : K | t ≤ g y}) ∧
          IsClosed (g ⁻¹' {t}) ∧
          IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})) ∧
          IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})ᶜ)))) := by
  by_cases hreg1 : ∀ F : Set X, IsClosed F → p ∉ F → IsTotallyDisconnected F
  · exact Or.inl hreg1
  · right
    push Not at hreg1
    obtain ⟨F, hFcl, hpF, hFnotTd⟩ := hreg1
    rw [IsTotallyDisconnected] at hFnotTd
    push Not at hFnotTd
    obtain ⟨M, hMF, hMconn, hMnt⟩ := hFnotTd
    let K : Set X := closure M
    have hKcl : IsClosed K := isClosed_closure
    have hKF : K ⊆ F := closure_minimal hMF hFcl
    have hKsub : K ⊆ {p}ᶜ := fun x hxK hxp ↦ hpF (hxp ▸ hKF hxK)
    have hKconn : IsPreconnected K := hMconn.closure
    have hKnt : K.Nontrivial := hMnt.mono subset_closure
    have : PolishSpace K := hKcl.polishSpace
    obtain ⟨Sω, hSωprop, hSωdisj⟩ := exists_omega_one_disjoint_closed_cores_compl_apex hnd hap
    obtain ⟨O, hOopen, _, _, hOdisj, hOfr, _⟩ :=
      exists_infinite_disjoint_closed_cells_and_cores_of_isApexPoint hnd hap
    obtain ⟨gY, hgYcont, hgYrange, hgYonto, hgYfib⟩ :=
      exists_urysohn_dispersion_fibers_compl_apex hnd hap
    let j : K → ({p}ᶜ : Set X) := fun z ↦ ⟨z.val, hKsub z.property⟩
    have hj_cont : Continuous j := Continuous.subtype_mk continuous_subtypeVal _
    refine ⟨K, hKcl, hKsub, hKconn, hKnt, ?_, ?_, ?_, ?_⟩
    · -- ω₁ pairwise disjoint closed countable dispersion sets of K
      refine ⟨fun α ↦ K ∩ Sω α, fun α ↦ ⟨inter_subset_left, ?_,
        (hSωprop α).2.2.1.mono inter_subset_right, ?_⟩,
        fun α β hne ↦ (hSωdisj hne).mono inter_subset_right inter_subset_right⟩
      · have hclK : IsClosed (Subtype.val ⁻¹' (K ∩ Sω α) : Set K) := by
          have hEq : (Subtype.val ⁻¹' (K ∩ Sω α) : Set K) = j ⁻¹' (Subtype.val ⁻¹' Sω α) := by
            ext z; simp [j]
          rw [hEq]
          exact (hSωprop α).2.1.preimage hj_cont
        have hEqImg : Subtype.val '' (Subtype.val ⁻¹' (K ∩ Sω α) : Set K) = K ∩ Sω α := by
          rw [Subtype.image_preimage_coe, inter_eq_right.mpr inter_subset_left]
        change IsClosed (K ∩ Sω α)
        rw [← hEqImg]
        exact hKcl.isClosedMap_subtypeVal _ hclK
      · intro C hCsub hCconn
        refine (hSωprop α).2.2.2 C (fun z hzC hbad ↦ ?_) hCconn
        rcases hbad with rfl | hzS
        · exact hKsub (hCsub hzC).1 rfl
        · exact (hCsub hzC).2 ⟨(hCsub hzC).1, hzS⟩
    · -- No countable transversal for countable closed separators of K
      intro T hTc hTK
      exact not_exists_countable_transversal_of_polish_subspace_compl_apex hap hKsub hKconn hKnt
        hTc hTK
    · -- Infinitely many pairwise disjoint relatively open cells with dispersion traces
      have hKcell : ∀ n,
          ∃ D : Set X, D.Countable ∧ D ⊆ K ∩ O n ∧ IsTotallyDisconnected (K \ D) := by
        intro n
        let E : Set X := frontier (O n) \ {p}
        have hEc : E.Countable := (hOfr n).2.1
        have hpE : p ∉ E := fun h ↦ h.2 rfl
        let O₂ : Set X := ({p}ᶜ : Set X) \ closure (O n)
        have hO₂o : IsOpen O₂ := isClosed_singleton.isOpen_compl.sdiff isClosed_closure
        have hOcov : O n ∪ O₂ = ({p} ∪ E)ᶜ := by
          ext z
          simp only [O₂, E, frontier, (hOopen n).1.interior_eq, mem_union, Set.mem_sdiff,
            mem_compl_iff, mem_singleton_iff]
          constructor
          · rintro (hzO | ⟨hzp, hzcl⟩) (rfl | ⟨⟨_, hznotO⟩, _⟩)
            · exact (hOopen n).2.2 hzO rfl
            · exact hznotO hzO
            · exact hzp rfl
            · exact hzcl ‹_›
          · intro hz
            have hzp : z ≠ p := fun h ↦ hz (Or.inl h)
            by_cases hzO : z ∈ O n
            · exact Or.inl hzO
            · exact Or.inr ⟨hzp, fun hzcl ↦ hz (Or.inr ⟨⟨hzcl, hzO⟩, hzp⟩)⟩
        let H : Set (({p} ∪ E)ᶜ : Set X) := Subtype.val ⁻¹' O n
        have hHval : Subtype.val '' H = O n := by
          ext z; constructor
          · rintro ⟨w, hw, rfl⟩; exact hw
          · intro hz; exact ⟨⟨z, hOcov ▸ Or.inl hz⟩, hz, rfl⟩
        have hHcl : IsClopen H := by
          refine ⟨?_, (hOopen n).1.preimage continuous_subtypeVal⟩
          rw [← isOpen_compl_iff]
          have hEq : Hᶜ = Subtype.val ⁻¹' O₂ := by
            ext z; constructor
            · intro hz; exact (hOcov.symm ▸ z.property : z.val ∈ O n ∪ O₂).resolve_left hz
            · intro hz h1; exact hz.2 (subset_closure h1)
          rw [hEq]
          exact hO₂o.preimage continuous_subtypeVal
        obtain ⟨a, ha⟩ := (hOopen n).2.1
        obtain ⟨b, hb⟩ := (hOopen (n + 1)).2.1
        have hHne : H.Nonempty := ⟨⟨a, hOcov ▸ Or.inl ha⟩, ha⟩
        have hHcne : Hᶜ.Nonempty := by
          have hb2 : b ∈ O₂ := ⟨(hOopen (n + 1)).2.2 hb, fun hcl ↦ by
            have hEq := hOdisj n (n + 1) (Nat.ne_of_lt (Nat.lt_succ_self n))
            have : b ∈ ({p} : Set X) := hEq ▸ ⟨hcl, subset_closure hb⟩
            exact (hOopen (n + 1)).2.2 hb this⟩
          exact ⟨⟨b, hOcov ▸ Or.inr hb2⟩, fun h1 ↦ hb2.2 (subset_closure h1)⟩
        simpa only [hHval] using
          exists_countable_dispersion_subset_inter_clopen_of_isApexPoint hap hKsub hKconn hEc hpE
            hHcl hHne hHcne
      refine ⟨O, fun n ↦ ⟨(hOopen n).1, ?_⟩, ?_, hKcell⟩
      · obtain ⟨D, _, hDsub, hKtd⟩ := hKcell n
        by_contra hEmpty
        have hDe : D = ∅ := Set.eq_empty_of_subset_empty
          (hDsub.trans (Set.not_nonempty_iff_eq_empty.mp hEmpty).subset)
        rw [hDe, sdiff_empty] at hKtd
        obtain ⟨a, ha, b, hb, hab⟩ := hKnt
        exact hab (hKtd K Subset.rfl hKconn ha hb)
      · intro m n hne
        rw [disjoint_left]
        intro z hzm hzn
        have hzK : z ∈ K := closure_minimal inter_subset_left hKcl hzm
        have hzmO : z ∈ closure (O m) := closure_mono inter_subset_right hzm
        have hznO : z ∈ closure (O n) := closure_mono inter_subset_right hzn
        have hzp : z ∈ ({p} : Set X) := hOdisj m n hne ▸ ⟨hzmO, hznO⟩
        exact hKsub hzK hzp
    · -- Zero-puncture Urysohn dispersion-fiber map restricted to K
      let g : K → ℝ := gY ∘ j
      refine ⟨g, hgYcont.comp hj_cont, fun y ↦ hgYrange (j y), ?_, ?_⟩
      · intro N hNK hNconn hNnt
        have hEq : g '' (Subtype.val ⁻¹' N) = gY '' (Subtype.val ⁻¹' N) := by
          ext r
          constructor
          · rintro ⟨y, hyN, rfl⟩; exact ⟨j y, hyN, rfl⟩
          · rintro ⟨y, hyN, rfl⟩; exact ⟨⟨y.val, hNK hyN⟩, hyN, rfl⟩
        rw [hEq]
        exact hgYonto N (hNK.trans hKsub) hNconn hNnt
      · intro t ht
        obtain ⟨hle, hge, hcl, hfib, hcompl⟩ := hgYfib t ht
        have hleK : IsTotallyDisconnected (Subtype.val '' {y : K | g y ≤ t}) :=
          fun C hCsub hCconn ↦ hle C (hCsub.trans (by
            rintro _ ⟨y, hy, rfl⟩; exact ⟨j y, hy, rfl⟩)) hCconn
        have hgeK : IsTotallyDisconnected (Subtype.val '' {y : K | t ≤ g y}) :=
          fun C hCsub hCconn ↦ hge C (hCsub.trans (by
            rintro _ ⟨y, hy, rfl⟩; exact ⟨j y, hy, rfl⟩)) hCconn
        have hclK : IsClosed (g ⁻¹' {t}) := hcl.preimage hj_cont
        have hfibK : IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})) :=
          fun C hCsub hCconn ↦ hfib C (hCsub.trans (by
            rintro _ ⟨y, hy, rfl⟩; exact ⟨j y, hy, rfl⟩)) hCconn
        have hcomplK : IsTotallyDisconnected (Subtype.val '' (g ⁻¹' {t})ᶜ) :=
          fun C hCsub hCconn ↦ hcompl C (hCsub.trans (by
            rintro _ ⟨y, hy, rfl⟩; exact ⟨j y, hy, rfl⟩)) hCconn
        exact ⟨hleK, hgeK, hclK, hfibK, hcomplK⟩

end TopologyByExample.Conj5ApexAvoidance
