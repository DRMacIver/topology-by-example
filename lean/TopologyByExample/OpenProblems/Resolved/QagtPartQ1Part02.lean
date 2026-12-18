/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.UnitInterval
import Mathlib.Data.Nat.Nth
import Mathlib.Topology.Algebra.Module.ModuleTopology
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.OpenProblems.Resolved.Helpers.FedorchukDim
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ1

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ1Part02`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4612.lean
section _Consolidated_001

/-!
# TBE-OP-4612: Relative covering dimension `dim(Q, X)` need not equal `min {dim Y : Q ⊆ Y ⊆ X}`

We disprove `QagtPartQ1.GeorgiouMegaritisRelDimEqualsMinIntermediateDim`
(Valuyeva Question 1; D. N. Georgiou & A. C. Megaritis, QAGT 29(1), Remark p. 4): there exist a
regular `T₁` (in fact zero-dimensional Tychonoff) space `X` and a subspace `Q ⊆ X` with
`dim(Q, X) = 0` such that no intermediate subspace `Q ⊆ Y ⊆ X` satisfies `dim(Y) = 0`.

## Counterexample

Let `P := OnePoint OmegaOne × OnePoint ℕ` be the Tychonoff plank with corner `c := (∞, ∞)`, and
let `K := DeletedTychonoffPlank = ↥({c}ᶜ : Set P)` be the deleted Tychonoff plank (non-normal,
Tychonoff, totally separated). On the set `X := K × P`, define a topology `τ` in which:
- every point `(k, p)` with `p ≠ c` has basic neighborhoods `{k} × V` (`V ⊆ P \ {c}` open);
- every point `(k, c)` has basic neighborhoods `U × W` (`U ⊆ K` open, `W ⊆ P` open, `c ∈ W`).

Set `Q := {(k, p) ∈ X | p ≠ c}` and `n := 0`.

1. **`X` is regular and `T₁`:** `P` and `K` have clopen bases, yielding a clopen basis of `X`
   and `T₂` separation.
2. **`dim(Q, X) = 0` (`RelDimLe 0 Q`):** Given any finite open cover `U : Fin m → Set X`, for each
   `k ∈ K` pick `i(k)` with `(k, c) ∈ U (i k)` and a clopen neighborhood `W_k ∋ c` in `P` with
   `{k} × W_k ⊆ U (i k)`. Partition the compact clopen set `P \ W_k` into finitely many pairwise
   disjoint clopen pieces refining `{p | (k, p) ∈ U j}`, combine with `W_k \ {c}` on `i(k)`, and
   assemble across all `k ∈ K` to obtain a pairwise disjoint `m`-element open cover of `Q` refining
   `U|_Q`.
3. **No intermediate `Q ⊆ Y ⊆ X` has `CoveringDimLe 0 ↥Y`:** Every space with `CoveringDimLe 0`
   is normal. Yet for any `Y ⊇ Q`, if `K × {c} ⊆ Y` then `K × {c} ≅ K` is a closed non-normal
   subspace of `Y`, while if `(k₀, c) ∉ Y` then `({k₀} × P) ∩ Y = {k₀} × (P \ {c}) ≅ K` is a
   closed non-normal subspace of `Y`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Topology _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4612

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- The closed Tychonoff plank `[0, ω₁] × [0, ω]`. -/
abbrev Plank : Type := OnePoint OmegaOne × OnePoint ℕ

/-- The corner `(ω₁, ω)` of the Tychonoff plank. -/
abbrev corner : Plank := (OnePoint.infty, OnePoint.infty)

/-- The deleted Tychonoff plank `P \ {corner}`. -/
abbrev KSpace : Type := DeletedTychonoffPlank

instance : TotallySeparatedSpace Plank := by
  have _ : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have _ : TotallySeparatedSpace (WithTop ℕ) := totallySeparatedSpace_of_wellFoundedLT
  have _ : TotallySeparatedSpace (OnePoint OmegaOne) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop OmegaOne).continuous
      (onePointHomeomorphWithTop OmegaOne).injective
  have _ : TotallySeparatedSpace (OnePoint ℕ) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop ℕ).continuous
      (onePointHomeomorphWithTop ℕ).injective
  infer_instance

/-- Every compact Hausdorff totally separated space has a basis of clopen sets. -/
lemma exists_isClopen_subset_of_compact {Z : Type} [TopologicalSpace Z]
    [CompactSpace Z] [TotallySeparatedSpace Z]
    {x : Z} {U : Set Z} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ C : Set Z, IsClopen C ∧ x ∈ C ∧ C ⊆ U := by
  have hsep : ∀ y : ↥(Uᶜ), ∃ A : Set Z, IsClopen A ∧ x ∈ A ∧ y.val ∉ A := by
    intro y
    have hne : x ≠ y.val := fun h ↦ y.property (h ▸ hxU)
    obtain ⟨A, B, hAo, hBo, hxA, hyB, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (mem_univ x) (mem_univ y.val) hne
    have hAcompl : Aᶜ = B := by
      ext z
      constructor
      · intro hzA
        rcases hcov (mem_univ z) with h | h
        · exact absurd h hzA
        · exact h
      · intro hzB hzA
        exact Set.disjoint_left.mp hdisj hzA hzB
    have hAc : IsClosed A := by
      rw [← isOpen_compl_iff, hAcompl]
      exact hBo
    exact ⟨A, ⟨hAc, hAo⟩, hxA, fun h ↦ Set.disjoint_left.mp hdisj h hyB⟩
  choose A hAcl hxA hyA using hsep
  have hcomp : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
  have hcov : Uᶜ ⊆ ⋃ y : ↥(Uᶜ), (A y)ᶜ := fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyA ⟨y, hy⟩⟩
  obtain ⟨F, hFsub⟩ := hcomp.elim_finite_subcover (fun y : ↥(Uᶜ) ↦ (A y)ᶜ)
    (fun y ↦ (hAcl y).1.isOpen_compl) hcov
  let C : Set Z := ⋂ y ∈ F, A y
  refine ⟨C, ?_, ?_, ?_⟩
  · exact isClopen_biInter_finset fun y _ ↦ hAcl y
  · exact mem_iInter₂.mpr fun y _ ↦ hxA y
  · intro z hz
    by_contra hzU
    obtain ⟨y, hyF, hyz⟩ := mem_iUnion₂.mp (hFsub hzU)
    exact hyz (mem_iInter₂.mp hz y hyF)

/-- Every open neighborhood in `KSpace = P \ {corner}` contains a clopen neighborhood. -/
lemma exists_isClopen_subset_kspace {k : KSpace} {U : Set KSpace} (hUo : IsOpen U) (hkU : k ∈ U) :
    ∃ C : Set KSpace, IsClopen C ∧ k ∈ C ∧ C ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, hWpre⟩ := hUo
  have hkW : k.val ∈ W := by
    rw [← hWpre] at hkU
    exact hkU
  obtain ⟨D, hDcl, hkD, hDW⟩ := exists_isClopen_subset_of_compact hWo hkW
  refine ⟨Subtype.val ⁻¹' D, hDcl.preimage continuous_subtypeVal, hkD, ?_⟩
  intro x hx
  rw [← hWpre]
  exact hDW hx

/-- Underlying set `K × P` of the counterexample space, wrapped to carry the custom topology. -/
structure CounterSpace where
  /-- The base point in the deleted Tychonoff plank `K`. -/
  fst : KSpace
  /-- The fiber point in the closed Tychonoff plank `P`. -/
  snd : Plank

/-- Custom topology on `CounterSpace`: open sets are unions of Type 1 (`{k} × V`, `c ∉ V`) and
Type 2 (`U × W`, `c ∈ W`) rectangles. -/
instance : TopologicalSpace CounterSpace where
  IsOpen S :=
    (∀ x ∈ S, x.snd ≠ corner →
      ∃ V : Set Plank, IsOpen V ∧ x.snd ∈ V ∧ corner ∉ V ∧
        {y : CounterSpace | y.fst = x.fst ∧ y.snd ∈ V} ⊆ S) ∧
    (∀ x ∈ S, x.snd = corner →
      ∃ (U : Set KSpace) (W : Set Plank), IsOpen U ∧ IsOpen W ∧
        x.fst ∈ U ∧ corner ∈ W ∧
        {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} ⊆ S)
  isOpen_univ := by
    refine ⟨fun x _ hne ↦ ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
      subset_univ _⟩, fun x _ _ ↦ ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial,
      subset_univ _⟩⟩
  isOpen_inter S₁ S₂ h₁ h₂ := by
    refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
    · obtain ⟨V₁, hV₁o, hxV₁, hcV₁, hsub₁⟩ := h₁.1 x hx.1 hne
      obtain ⟨V₂, hV₂o, hxV₂, hcV₂, hsub₂⟩ := h₂.1 x hx.2 hne
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩, fun h ↦ hcV₁ h.1,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1, hy.2.1⟩, hsub₂ ⟨hy.1, hy.2.2⟩⟩⟩
    · obtain ⟨U₁, W₁, hU₁o, hW₁o, hxU₁, hcW₁, hsub₁⟩ := h₁.2 x hx.1 heq
      obtain ⟨U₂, W₂, hU₂o, hW₂o, hxU₂, hcW₂, hsub₂⟩ := h₂.2 x hx.2 heq
      exact ⟨U₁ ∩ U₂, W₁ ∩ W₂, hU₁o.inter hU₂o, hW₁o.inter hW₂o, ⟨hxU₁, hxU₂⟩, ⟨hcW₁, hcW₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, hy.2.1⟩, hsub₂ ⟨hy.1.2, hy.2.2⟩⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
    · obtain ⟨S, hS𝒮, hxS⟩ := mem_sUnion.mp hx
      obtain ⟨V, hVo, hxV, hcV, hsub⟩ := (h𝒮 S hS𝒮).1 x hxS hne
      exact ⟨V, hVo, hxV, hcV, hsub.trans (subset_sUnion_of_mem hS𝒮)⟩
    · obtain ⟨S, hS𝒮, hxS⟩ := mem_sUnion.mp hx
      obtain ⟨U, W, hUo, hWo, hxU, hcW, hsub⟩ := (h𝒮 S hS𝒮).2 x hxS heq
      exact ⟨U, W, hUo, hWo, hxU, hcW, hsub.trans (subset_sUnion_of_mem hS𝒮)⟩

lemma isOpen_type1 {k : KSpace} {V : Set Plank} (hVo : IsOpen V) (hcV : corner ∉ V) :
    IsOpen {y : CounterSpace | y.fst = k ∧ y.snd ∈ V} := by
  refine ⟨fun x hx _ ↦ ⟨V, hVo, hx.2, hcV, fun y hy ↦ ⟨hy.1.trans hx.1, hy.2⟩⟩,
    fun x hx heq ↦ absurd (heq ▸ hx.2) hcV⟩

lemma isClosed_type1 {k : KSpace} {V : Set Plank} (hVcl : IsClopen V) (hcV : corner ∉ V) :
    IsClosed {y : CounterSpace | y.fst = k ∧ y.snd ∈ V} := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx hne ↦ ?_, fun x _ _ ↦ ?_⟩
  · by_cases hxV : x.snd ∈ V
    · have hneK : x.fst ≠ k := fun h ↦ hx ⟨h, hxV⟩
      exact ⟨V, hVcl.2, hxV, hcV, fun y hy hyB ↦ hneK (hy.1.symm.trans hyB.1)⟩
    · exact ⟨Vᶜ ∩ {corner}ᶜ, hVcl.1.isOpen_compl.inter isClosed_singleton.isOpen_compl,
        ⟨hxV, hne⟩, fun h ↦ h.2 rfl, fun y hy hyB ↦ hy.2.1 hyB.2⟩
  · exact ⟨univ, Vᶜ, isOpen_univ, hVcl.1.isOpen_compl, trivial, hcV,
      fun y hy hyB ↦ hy.2 hyB.2⟩

lemma isOpen_type2 {U : Set KSpace} {W : Set Plank} (hUo : IsOpen U) (hWo : IsOpen W)
    (hcW : corner ∈ W) :
    IsOpen {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} := by
  refine ⟨fun x hx hne ↦ ⟨W ∩ {corner}ᶜ, hWo.inter isClosed_singleton.isOpen_compl,
      ⟨hx.2, hne⟩, fun h ↦ h.2 rfl, fun y hy ↦ ⟨hy.1 ▸ hx.1, hy.2.1⟩⟩,
    fun x hx _ ↦ ⟨U, W, hUo, hWo, hx.1, hcW, subset_rfl⟩⟩

lemma isClosed_type2 {U : Set KSpace} {W : Set Plank} (hUcl : IsClopen U) (hWcl : IsClopen W)
    (hcW : corner ∈ W) :
    IsClosed {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
  · by_cases hxU : x.fst ∈ U
    · have hxW : x.snd ∉ W := fun h ↦ hx ⟨hxU, h⟩
      exact ⟨Wᶜ, hWcl.1.isOpen_compl, hxW, fun h ↦ h hcW, fun y hy hyB ↦ hy.2 hyB.2⟩
    · exact ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
        fun y hy hyB ↦ hxU (hy.1 ▸ hyB.1)⟩
  · have hxU : x.fst ∉ U := fun h ↦ hx ⟨h, heq ▸ hcW⟩
    exact ⟨Uᶜ, univ, hUcl.1.isOpen_compl, isOpen_univ, hxU, trivial,
      fun y hy hyB ↦ hy.1 hyB.1⟩

instance : T1Space CounterSpace where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine ⟨fun y hy hne ↦ ?_, fun y hy heq ↦ ?_⟩
    · by_cases hfst : y.fst = x.fst
      · have hsnd : y.snd ≠ x.snd := fun h ↦ hy (by cases x; cases y; simp_all)
        exact ⟨{x.snd}ᶜ ∩ {corner}ᶜ,
          isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl,
          ⟨hsnd, hne⟩, fun h ↦ h.2 rfl, fun z hz hzx ↦ hz.2.1 (congrArg CounterSpace.snd hzx)⟩
      · exact ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
          fun z hz hzx ↦ hfst (hz.1.symm.trans (congrArg CounterSpace.fst hzx))⟩
    · by_cases hfst : y.fst = x.fst
      · have hsnd : x.snd ≠ corner := fun h ↦ hy (by cases x; cases y; simp_all)
        exact ⟨univ, {x.snd}ᶜ, isOpen_univ, isClosed_singleton.isOpen_compl, trivial, hsnd.symm,
          fun z hz hzx ↦ hz.2 (congrArg CounterSpace.snd hzx)⟩
      · exact ⟨{x.fst}ᶜ, univ, isClosed_singleton.isOpen_compl, isOpen_univ, hfst, trivial,
          fun z hz hzx ↦ hz.1 (congrArg CounterSpace.fst hzx)⟩

instance : RegularSpace CounterSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨S, hSs, hSo, hxS⟩ := mem_nhds_iff.mp hs
  by_cases hcor : x.snd = corner
  · obtain ⟨U, W, hUo, hWo, hxU, hcW, hsub⟩ := hSo.2 x hxS hcor
    obtain ⟨U', hU'cl, hxU', hU'U⟩ := exists_isClopen_subset_kspace hUo hxU
    obtain ⟨W', hW'cl, hcW', hW'W⟩ := exists_isClopen_subset_of_compact hWo hcW
    let B : Set CounterSpace := {y | y.fst ∈ U' ∧ y.snd ∈ W'}
    refine ⟨B, (isOpen_type2 hU'cl.2 hW'cl.2 hcW').mem_nhds ⟨hxU', hcor ▸ hcW'⟩,
      isClosed_type2 hU'cl hW'cl hcW', fun y hy ↦ hSs (hsub ⟨hU'U hy.1, hW'W hy.2⟩)⟩
  · obtain ⟨V, hVo, hxV, hcV, hsub⟩ := hSo.1 x hxS hcor
    obtain ⟨V', hV'cl, hxV', hV'V⟩ := exists_isClopen_subset_of_compact hVo hxV
    have hcV' : corner ∉ V' := fun h ↦ hcV (hV'V h)
    let B : Set CounterSpace := {y | y.fst = x.fst ∧ y.snd ∈ V'}
    refine ⟨B, (isOpen_type1 hV'cl.2 hcV').mem_nhds ⟨rfl, hxV'⟩,
      isClosed_type1 hV'cl hcV', fun y hy ↦ hSs (hsub ⟨hy.1, hV'V hy.2⟩)⟩

/-- The open subspace `Q = K × (P \ {corner}) ⊆ CounterSpace`. -/
def QSet : Set CounterSpace := {x : CounterSpace | x.snd ≠ corner}

/-- Partition of a compact clopen subset `C ⊆ P \ {corner}` into `k` pairwise disjoint clopen
sets refining an open cover `U` of `CounterSpace` on the fiber `{a} × C`. -/
lemma fiber_clopen_partition {k : ℕ} (U : Fin k → Set CounterSpace)
    (hUo : ∀ i, IsOpen (U i)) (hUcov : ⋃ i, U i = univ) (a : KSpace)
    {C : Set Plank} (hCcl : IsClopen C) (hcC : corner ∉ C) :
    ∃ E : Fin k → Set Plank,
      (∀ i, IsClopen (E i)) ∧ (∀ i, E i ⊆ C) ∧ (⋃ i, E i = C) ∧
      Pairwise (fun i j ↦ Disjoint (E i) (E j)) ∧
      (∀ i, ∀ p ∈ E i, CounterSpace.mk a p ∈ U i) := by
  classical
  have hcovP : ∀ p : ↥C, ∃ (i : Fin k) (B : Set Plank),
      IsClopen B ∧ p.val ∈ B ∧ corner ∉ B ∧ ∀ q ∈ B, CounterSpace.mk a q ∈ U i := by
    intro p
    have hmem : CounterSpace.mk a p.val ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    have hne : p.val ≠ corner := fun h ↦ hcC (h ▸ p.property)
    obtain ⟨V, hVo, hpV, hcV, hsub⟩ := (hUo i).1 ⟨a, p.val⟩ hi hne
    obtain ⟨B, hBcl, hpB, hBV⟩ := exists_isClopen_subset_of_compact hVo hpV
    exact ⟨i, B, hBcl, hpB, fun h ↦ hcV (hBV h), fun q hq ↦ hsub ⟨rfl, hBV hq⟩⟩
  choose idx B hBcl hpB hcB hBU using hcovP
  have hCcomp : IsCompact C := hCcl.1.isCompact
  have hcovB : C ⊆ ⋃ p : ↥C, B p := fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hpB ⟨p, hp⟩⟩
  obtain ⟨F, hFsub⟩ := hCcomp.elim_finite_subcover B (fun p ↦ (hBcl p).2) hcovB
  let L : List ↥C := F.toList
  let idxL (s : Fin L.length) : Fin k := idx L[s]
  let BL (s : Fin L.length) : Set Plank := B L[s]
  have hBLcl : ∀ s, IsClopen (BL s) := fun s ↦ hBcl L[s]
  have hBLU : ∀ s, ∀ q ∈ BL s, CounterSpace.mk a q ∈ U (idxL s) := fun s ↦ hBU L[s]
  let D (s : Fin L.length) : Set Plank :=
    C ∩ BL s ∩ ⋂ t ∈ Finset.univ.filter (fun t : Fin L.length ↦ t.val < s.val), (BL t)ᶜ
  have hDcl : ∀ s, IsClopen (D s) := fun s ↦
    (hCcl.inter (hBLcl s)).inter (isClopen_biInter_finset fun t _ ↦ (hBLcl t).compl)
  have hDdisj : Pairwise fun s₁ s₂ ↦ Disjoint (D s₁) (D s₂) := by
    intro s₁ s₂ hne
    rw [Set.disjoint_left]
    intro p hp₁ hp₂
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hgt
    · exact (mem_iInter₂.mp hp₂.2 s₁ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩)) hp₁.1.2
    · exact (mem_iInter₂.mp hp₁.2 s₂ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hgt⟩)) hp₂.1.2
  have hDcov : ∀ p ∈ C, ∃ s : Fin L.length, p ∈ D s := by
    intro p hpC
    have hex : ∃ n : ℕ, ∃ hn : n < L.length, p ∈ BL ⟨n, hn⟩ := by
      obtain ⟨q, hqF, hpBq⟩ := mem_iUnion₂.mp (hFsub hpC)
      have hqL : q ∈ L := Finset.mem_toList.mpr hqF
      obtain ⟨n, hn, hLn⟩ := List.getElem_of_mem hqL
      refine ⟨n, hn, ?_⟩
      change p ∈ B L[n]
      rwa [hLn]
    let n₀ := Nat.find hex
    obtain ⟨hn₀, hpB₀⟩ := Nat.find_spec hex
    refine ⟨⟨n₀, hn₀⟩, ⟨hpC, hpB₀⟩, ?_⟩
    refine mem_iInter₂.mpr fun t ht hpt ↦ ?_
    exact Nat.find_min hex (Finset.mem_filter.mp ht).2 ⟨t.isLt, hpt⟩
  let E (i : Fin k) : Set Plank :=
    ⋃ s ∈ Finset.univ.filter (fun s : Fin L.length ↦ idxL s = i), D s
  refine ⟨E, fun i ↦ isClopen_biUnion_finset fun s _ ↦ hDcl s, ?_, ?_, ?_, ?_⟩
  · intro i p hp
    obtain ⟨s, _, hps⟩ := mem_iUnion₂.mp hp
    exact hps.1.1
  · ext p
    constructor
    · intro hp
      obtain ⟨i, hi⟩ := mem_iUnion.mp hp
      obtain ⟨s, _, hps⟩ := mem_iUnion₂.mp hi
      exact hps.1.1
    · intro hpC
      obtain ⟨s, hps⟩ := hDcov p hpC
      exact mem_iUnion.mpr ⟨idxL s,
        mem_iUnion₂.mpr ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩, hps⟩⟩
  · intro i j hij
    rw [Set.disjoint_left]
    intro p hpi hpj
    obtain ⟨s₁, hs₁, hp₁⟩ := mem_iUnion₂.mp hpi
    obtain ⟨s₂, hs₂, hp₂⟩ := mem_iUnion₂.mp hpj
    have hne : s₁ ≠ s₂ := fun h ↦
      hij ((Finset.mem_filter.mp hs₁).2.symm.trans (h ▸ (Finset.mem_filter.mp hs₂).2))
    exact Set.disjoint_left.mp (hDdisj hne) hp₁ hp₂
  · intro i p hp
    obtain ⟨s, hs, hps⟩ := mem_iUnion₂.mp hp
    rw [← (Finset.mem_filter.mp hs).2]
    exact hBLU s p hps.1.2

/-- `dim(QSet, CounterSpace) = 0`. -/
lemma relDimLe_zero_QSet : RelDimLe 0 QSet := by
  intro k U hUo hUcov
  have hfiber : ∀ a : KSpace, ∃ F : Fin k → Set Plank,
      (∀ i, IsOpen (F i) ∧ corner ∉ F i) ∧
      (∀ p : Plank, p ≠ corner → ∃ i, p ∈ F i) ∧
      Pairwise (fun i j ↦ Disjoint (F i) (F j)) ∧
      (∀ i, ∀ p ∈ F i, CounterSpace.mk a p ∈ U i) := by
    intro a
    have hcor : CounterSpace.mk a corner ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hcor
    obtain ⟨Oa, Wa, _, hWao, haOa, hcWa, hsubWa⟩ := (hUo i₀).2 ⟨a, corner⟩ hi₀ rfl
    obtain ⟨W, hWcl, hcW, hWWa⟩ := exists_isClopen_subset_of_compact hWao hcWa
    obtain ⟨E, hEcl, hEsub, hEcov, hEdisj, hEU⟩ :=
      fiber_clopen_partition U hUo hUcov a hWcl.compl (fun h ↦ h hcW)
    let F (i : Fin k) : Set Plank :=
      E i ∪ (if i = i₀ then W \ {corner} else ∅)
    refine ⟨F, ?_, ?_, ?_, ?_⟩
    · intro i
      refine ⟨?_, ?_⟩
      · refine (hEcl i).2.union ?_
        split_ifs
        · exact hWcl.2.sdiff isClosed_singleton
        · exact isOpen_empty
      · rintro (hE | hW)
        · exact (hEsub i hE) hcW
        · split_ifs at hW
          · exact hW.2 rfl
          · exact hW
    · intro p hpne
      by_cases hpW : p ∈ W
      · refine ⟨i₀, Or.inr ?_⟩
        simp only [↓reduceIte]
        exact ⟨hpW, hpne⟩
      · have hpC : p ∈ ⋃ i, E i := by rw [hEcov]; exact hpW
        obtain ⟨i, hi⟩ := mem_iUnion.mp hpC
        exact ⟨i, Or.inl hi⟩
    · intro i j hij
      rw [Set.disjoint_left]
      intro p hpi hpj
      rcases hpi with hEi | hWi <;> rcases hpj with hEj | hWj
      · exact Set.disjoint_left.mp (hEdisj hij) hEi hEj
      · split_ifs at hWj
        · exact (hEsub i hEi) hWj.1
        · exact hWj
      · split_ifs at hWi
        · exact (hEsub j hEj) hWi.1
        · exact hWi
      · split_ifs at hWi hWj with hi hj
        · exact hij (hi.trans hj.symm)
        · exact hWj
        · exact hWi
        · exact hWi
    · intro i p hp
      rcases hp with hE | hW
      · exact hEU i p hE
      · split_ifs at hW with hi
        · subst hi
          exact hsubWa ⟨haOa, hWWa hW.1⟩
        · exact False.elim hW
  choose F hFo hFcov hFdisj hFU using hfiber
  let V (i : Fin k) : Set ↥QSet := {q : ↥QSet | q.val.snd ∈ F q.val.fst i}
  refine ⟨k, V, ?_, ?_, ?_⟩
  · intro i
    refine ⟨?_, i, fun q hq ↦ hFU q.val.fst i q.val.snd hq⟩
    rw [isOpen_induced_iff]
    refine ⟨⋃ a : KSpace, {y : CounterSpace | y.fst = a ∧ y.snd ∈ F a i},
      isOpen_iUnion fun a ↦ isOpen_type1 (hFo a i).1 (hFo a i).2, ?_⟩
    ext q
    simp only [V, mem_preimage, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨a, ha, hF⟩
      exact ha ▸ hF
    · intro h
      exact ⟨q.val.fst, rfl, h⟩
  · ext q
    simp only [mem_iUnion, mem_univ, iff_true]
    exact hFcov q.val.fst q.val.snd q.property
  · intro q
    rw [Set.ncard_le_one_iff_eq]
    obtain ⟨i, hi⟩ := hFcov q.val.fst q.val.snd q.property
    refine Or.inr ⟨i, Set.ext fun j ↦ ⟨fun hj ↦ ?_, fun hj ↦ hj ▸ hi⟩⟩
    by_contra hne
    exact Set.disjoint_left.mp (hFdisj q.val.fst hne) hj hi

/-- Every space with `CoveringDimLe 0` is normal. -/
lemma normalSpace_of_coveringDimLe_zero {Z : Type} [TopologicalSpace Z]
    (h0 : CoveringDimLe 0 Z) : NormalSpace Z := by
  refine ⟨fun A B hAc hBc hAB ↦ ?_⟩
  let U : Fin 2 → Set Z := ![Aᶜ, Bᶜ]
  have hUo : ∀ i : Fin 2, IsOpen (U i) := by
    intro i; fin_cases i
    · exact hAc.isOpen_compl
    · exact hBc.isOpen_compl
  have hUcov : ⋃ i : Fin 2, U i = univ := by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hzA : z ∈ A
    · exact ⟨1, fun hzB ↦ Set.disjoint_left.mp hAB hzA hzB⟩
    · exact ⟨0, hzA⟩
  obtain ⟨m, V, hV, hVcov, hVord⟩ := h0 2 U hUo hUcov
  let OA : Set Z := ⋃ (j : Fin m) (_ : V j ⊆ Bᶜ), V j
  let OB : Set Z := ⋃ (j : Fin m) (_ : ¬ V j ⊆ Bᶜ), V j
  refine ⟨OA, OB, isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1,
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1, ?_, ?_, ?_⟩
  · intro z hzA
    have hzm : z ∈ ⋃ j, V j := by rw [hVcov]; trivial
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzm
    obtain ⟨i, hi⟩ := (hV j).2
    have hsub : V j ⊆ Bᶜ := by
      fin_cases i
      · exact absurd hzA (hi hzj)
      · exact hi
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hsub, hzj⟩⟩
  · intro z hzB
    have hzm : z ∈ ⋃ j, V j := by rw [hVcov]; trivial
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzm
    have hnsub : ¬ V j ⊆ Bᶜ := fun h ↦ h hzj hzB
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hnsub, hzj⟩⟩
  · rw [Set.disjoint_left]
    intro z hzA hzB
    simp only [OA, OB, mem_iUnion] at hzA hzB
    obtain ⟨j₁, hj₁sub, hzj₁⟩ := hzA
    obtain ⟨j₂, hj₂nsub, hzj₂⟩ := hzB
    have hne : j₁ ≠ j₂ := fun h ↦ hj₂nsub (h ▸ hj₁sub)
    have hcard : ({j₁, j₂} : Set (Fin m)).ncard ≤ {j : Fin m | z ∈ V j}.ncard :=
      Set.ncard_le_ncard (fun j hj ↦ by rcases hj with rfl | rfl <;> assumption) (Set.toFinite _)
    rw [Set.ncard_pair hne] at hcard
    have hle := hVord z
    omega

/-- Any space admitting a closed embedding of `KSpace` (the deleted Tychonoff plank) is not
normal. -/
lemma not_normalSpace_of_closedEmbedding_kspace {Z : Type} [TopologicalSpace Z]
    {e : KSpace → Z} (he : Topology.IsClosedEmbedding e) : ¬ NormalSpace Z := by
  intro _
  have _ : NormalSpace KSpace := he.normalSpace
  exact TychonoffPlank.not_normalSpace_deleted_onePoint inferInstance

/-- Embedding `KSpace` into `Y` as `K × {corner}` when `K × {corner} ⊆ Y`. -/
lemma closedEmbedding_top {Y : Set CounterSpace} (hAll : ∀ a : KSpace, ⟨a, corner⟩ ∈ Y) :
    Topology.IsClosedEmbedding (fun a : KSpace ↦ (⟨⟨a, corner⟩, hAll a⟩ : ↥Y)) := by
  let e : KSpace → ↥Y := fun a ↦ ⟨⟨a, corner⟩, hAll a⟩
  have hcont : Continuous e := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_def]
    intro S hSo
    rw [isOpen_iff_forall_mem_open]
    intro a ha
    obtain ⟨U, _, hUo, _, haU, hcW, hsub⟩ := hSo.2 ⟨a, corner⟩ ha rfl
    exact ⟨U, fun b hb ↦ hsub ⟨hb, hcW⟩, hUo, haU⟩
  have hind : Topology.IsInducing e := by
    rw [Topology.isInducing_iff]
    refine le_antisymm hcont.le_induced ?_
    intro U hUo
    refine ⟨Subtype.val ⁻¹' {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ (univ : Set Plank)},
      (isOpen_type2 hUo isOpen_univ trivial).preimage continuous_subtypeVal, ?_⟩
    ext a
    simp only [mem_univ, and_true, preimage_ofPred_eq, ofPred_mem_eq, e]
  have hinj : Function.Injective e := fun a b h ↦ congrArg (fun y : ↥Y ↦ y.val.fst) h
  have hclosed : IsClosed (range e) := by
    rw [isClosed_induced_iff]
    refine ⟨{y : CounterSpace | y.snd = corner}, ?_, ?_⟩
    · rw [← isOpen_compl_iff]
      refine ⟨fun x hx hne ↦ ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
        fun y hy ↦ hy.2⟩, fun x hx heq ↦ absurd heq hx⟩
    · ext ⟨⟨a, p⟩, hp⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_range, Subtype.mk.injEq, CounterSpace.mk.injEq,
        e]
      constructor
      · intro hp'
        exact ⟨a, rfl, hp'.symm⟩
      · rintro ⟨b, _, hp'⟩
        exact hp'.symm
  exact ⟨⟨hind, hinj⟩, hclosed⟩

/-- Embedding `KSpace` into `Y` as `{a₀} × (P \ {corner})` when `QSet ⊆ Y` and
`⟨a₀, corner⟩ ∉ Y`. -/
lemma closedEmbedding_fiber {Y : Set CounterSpace} (hQY : QSet ⊆ Y) {a₀ : KSpace}
    (hnot : ⟨a₀, corner⟩ ∉ Y) :
    Topology.IsClosedEmbedding (fun p : KSpace ↦ (⟨⟨a₀, p.val⟩, hQY p.property⟩ : ↥Y)) := by
  let e : KSpace → ↥Y := fun p ↦ ⟨⟨a₀, p.val⟩, hQY p.property⟩
  have hcont : Continuous e := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_def]
    intro S hSo
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨V, hVo, hpV, _, hsub⟩ := hSo.1 ⟨a₀, p.val⟩ hp p.property
    exact ⟨Subtype.val ⁻¹' V, fun q hq ↦ hsub ⟨rfl, hq⟩,
      hVo.preimage continuous_subtypeVal, hpV⟩
  have hind : Topology.IsInducing e := by
    rw [Topology.isInducing_iff]
    refine le_antisymm hcont.le_induced ?_
    intro U hUo
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    let V' : Set Plank := V ∩ {corner}ᶜ
    have hV'o : IsOpen V' := hVo.inter isClosed_singleton.isOpen_compl
    have hcV' : corner ∉ V' := fun h ↦ h.2 rfl
    refine ⟨Subtype.val ⁻¹' {y : CounterSpace | y.fst = a₀ ∧ y.snd ∈ V'},
      (isOpen_type1 hV'o hcV').preimage continuous_subtypeVal, ?_⟩
    ext p
    simp only [e, V', mem_preimage, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
      true_and, and_iff_left_iff_imp]
    intro _
    exact p.property
  have hinj : Function.Injective e := fun p q h ↦
    Subtype.ext (congrArg (fun y : ↥Y ↦ y.val.snd) h)
  have hclosed : IsClosed (range e) := by
    rw [isClosed_induced_iff]
    refine ⟨{y : CounterSpace | y.fst = a₀}, ?_, ?_⟩
    · rw [← isOpen_compl_iff]
      have hopen : IsOpen ({y : CounterSpace | y.fst ∈ ({a₀}ᶜ : Set KSpace) ∧
          y.snd ∈ (univ : Set Plank)}) :=
        isOpen_type2 isClosed_singleton.isOpen_compl isOpen_univ trivial
      convert hopen using 1
      ext y
      simp only [mem_compl_iff, mem_ofPred_eq, mem_singleton_iff, mem_univ, and_true]
    · ext ⟨⟨a, p⟩, hp⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_range, Subtype.mk.injEq, CounterSpace.mk.injEq,
        e]
      constructor
      · rintro rfl
        have hpne : p ≠ corner := fun h ↦ hnot (h ▸ hp)
        exact ⟨⟨p, hpne⟩, rfl, rfl⟩
      · rintro ⟨q, ha, _⟩
        exact ha.symm
  exact ⟨⟨hind, hinj⟩, hclosed⟩

/-- **TBE-OP-4612** is false: `CounterSpace` is regular `T₁` and `QSet ⊆ CounterSpace` satisfies
`RelDimLe 0 QSet`, yet no intermediate subspace `QSet ⊆ Y ⊆ CounterSpace` is normal (hence none
satisfies `CoveringDimLe 0 ↥Y`). -/
theorem disproved : ¬ QagtPartQ1.GeorgiouMegaritisRelDimEqualsMinIntermediateDim := by
  intro h
  obtain ⟨Y, hQY, hYdim⟩ := h CounterSpace QSet 0 inferInstance inferInstance relDimLe_zero_QSet
  have hYnorm : NormalSpace ↥Y := normalSpace_of_coveringDimLe_zero hYdim
  by_cases hAll : ∀ a : KSpace, ⟨a, corner⟩ ∈ Y
  · exact not_normalSpace_of_closedEmbedding_kspace (closedEmbedding_top hAll) hYnorm
  · push Not at hAll
    obtain ⟨a₀, ha₀⟩ := hAll
    exact not_normalSpace_of_closedEmbedding_kspace (closedEmbedding_fiber hQY ha₀) hYnorm

end TopologyByExample.OpenProblems.Solutions.TbeOp4612

end
end _Consolidated_001

-- Source: TbeOp4624/Grid.lean
section _Consolidated_002

/-!
# Disjoint grid refinements in finite cubes

Translated rational grids have disjoint possible cutting coordinates at different phases.
Each point of a finite cube therefore avoids the cuts at some phase, at every rational scale.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

/-- The finite cube used for the component of dimension `n`. -/
abbrev Cube (n : ℕ) := Fin n → unitInterval

private def phase (k : ℕ) : ℝ := k * Real.sqrt 2

/-- No coordinate of the point lies on a translated rational grid of this phase. -/
def Avoids {n : ℕ} (k : ℕ) (x : Cube n) : Prop :=
  ∀ i, Irrational ((x i : ℝ) - phase k)

private theorem unique_bad {z : ℝ} {k l : ℕ}
    (hk : ¬ Irrational (z - phase k)) (hl : ¬ Irrational (z - phase l)) : k = l := by
  classical
  obtain ⟨q, hq⟩ := not_not.mp hk
  obtain ⟨r, hr⟩ := not_not.mp hl
  by_contra h
  have hn : (k : ℤ) - l ≠ 0 := by exact_mod_cast sub_ne_zero.mpr (show (k : ℤ) ≠ l by omega)
  have hi := (irrational_intCast_mul_iff (m := (k : ℤ) - l)).2 ⟨hn, irrational_sqrt_two⟩
  apply hi
  refine ⟨r - q, ?_⟩
  push_cast
  unfold phase at hq hr
  linarith

/-- Finitely many coordinates rule out only finitely many phases. -/
theorem exists_avoids {n : ℕ} (x : Cube n) : ∃ k, Avoids k x := by
  classical
  let B (i : Fin n) : Set ℕ := {k | ¬ Irrational ((x i : ℝ) - phase k)}
  have hf : (⋃ i, B i).Finite := finite_iUnion fun i =>
    (show (B i).Subsingleton from fun _ ha _ hb => unique_bad ha hb).finite
  obtain ⟨k, hk⟩ := hf.exists_notMem
  exact ⟨k, fun i => by
    by_contra h
    exact hk (mem_iUnion.mpr ⟨i, h⟩)⟩

private def box {n : ℕ} (t e : ℝ) (b : Fin n → ℤ) : Set (Cube n) :=
  {x | ∀ i, t + b i * e < (x i : ℝ) ∧ (x i : ℝ) < t + (b i + 1) * e}

private theorem open_box {n : ℕ} (t e : ℝ) (b : Fin n → ℤ) : IsOpen (box t e b) := by
  have h (i : Fin n) : Continuous (fun x : Cube n => (x i : ℝ)) :=
    continuous_subtypeVal.comp (continuous_apply i)
  have he : box t e b = ⋂ i, {x : Cube n | t + b i * e < (x i : ℝ)} ∩
      {x : Cube n | (x i : ℝ) < t + (b i + 1) * e} := by
    ext x
    simp only [box, mem_ofPred_eq, mem_iInter, mem_inter_iff]
  rw [he]
  exact isOpen_iInter_of_finite fun i =>
    (isOpen_lt continuous_const (h i)).inter (isOpen_lt (h i) continuous_const)

/-- For any open cover, disjoint open boxes refine the cover and cover all points avoiding
the rational translates of the given phase. -/
theorem grid_refinement {n : ℕ} (k : ℕ) (U : Set (Set (Cube n)))
    (hU : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = univ) :
    ∃ F : Set (Set (Cube n)), (∀ V ∈ F, IsOpen V ∧ ∃ W ∈ U, V ⊆ W) ∧
      F.PairwiseDisjoint id ∧ ∀ x, Avoids k x → x ∈ ⋃₀ F := by
  classical
  obtain ⟨δ, hd, hδ⟩ := lebesgue_number_lemma_of_metric_sUnion isCompact_univ hU hc.ge
  obtain ⟨q, hq, hqδ⟩ := exists_rat_btwn hd
  let e : ℝ := q
  have he : 0 < e := hq
  let t := phase k
  let F := {V : Set (Cube n) | ∃ b : Fin n → ℤ, V = box t e b ∧ V.Nonempty}
  refine ⟨F, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl, x, hx⟩
    obtain ⟨W, hW, hb⟩ := hδ x (mem_univ _)
    refine ⟨open_box .., W, hW, fun y hy => hb ((dist_pi_lt_iff hd).2 fun i => ?_)⟩
    change |(y i : ℝ) - (x i : ℝ)| < δ
    rw [abs_lt]
    have := hx i
    have := hy i
    change 0 < e at he
    change e < δ at hqδ
    constructor <;> linarith
  · rintro V ⟨b, rfl, _⟩ W ⟨c, rfl, _⟩ hbc
    refine disjoint_left.mpr fun x hx hy => hbc ?_
    congr 1
    funext i
    have hb := hx i
    have hc' := hy i
    by_contra h
    rcases lt_or_gt_of_ne h with hlt | hgt
    · have h1 : (b i : ℝ) + 1 ≤ c i := by exact_mod_cast (show b i + 1 ≤ c i by omega)
      nlinarith [mul_le_mul_of_nonneg_right h1 he.le]
    · have h1 : (c i : ℝ) + 1 ≤ b i := by exact_mod_cast (show c i + 1 ≤ b i by omega)
      nlinarith [mul_le_mul_of_nonneg_right h1 he.le]
  · intro x hx
    let v (i : Fin n) := ((x i : ℝ) - t) / e
    let b (i : Fin n) := ⌊v i⌋
    have hb (i : Fin n) : (b i : ℝ) < v i := by
      refine (Int.floor_le _).lt_of_ne fun h => hx i ?_
      refine ⟨(b i : ℚ) * q, ?_⟩
      push_cast
      exact (eq_div_iff he.ne').mp h
    have hin : x ∈ box t e b := by
      intro i
      have h₁ := (lt_div_iff₀ he).mp (hb i)
      have h₂ := (div_lt_iff₀ he).mp (Int.lt_floor_add_one (v i))
      change t + b i * e < _ ∧ _ < t + (b i + 1) * e
      change (x i : ℝ) - t < ((b i : ℝ) + 1) * e at h₂
      constructor <;> linarith
    exact mem_sUnion.mpr ⟨_, ⟨b, rfl, x, hin⟩, hin⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4624

end
end _Consolidated_002

-- Source: TbeOp4652.lean
section _Consolidated_003

/-!
# TBE-OP-4652: Open-closed finite-to-one preimages preserve uniform bases at non-isolated points

We prove `QagtPartQ1.LinLinOpenClosedFiniteToOneInverseUniformBase`
(F. Lin & S. Lin, QAGT 28(2), Question 3.5, p. 8): if `f : X → Y` is an open, closed,
finite-to-one continuous surjection between regular `T₁` spaces and `Y` has a uniform base at
non-isolated points, then `X` also has a uniform base at non-isolated points.

## Proof overview

1. **Non-isolated preservation:** Because `f` is continuous with finite fibers and `X` is `T₁`,
   `f(x)` is non-isolated in `Y` whenever `x` is non-isolated in `X`.
2. **Nested development at non-isolated points:** Iteratively peeling `⊆`-maximal elements from
   the uniform base `ℬ_Y` yields open covers `𝒜_n` of `Y` that are point-finite and star-shrinking
   at every non-isolated point `y ∈ Y'`. Passing to finite intersections produces a nested
   refinement sequence `{𝒢_n}` with the same properties.
3. **Fiber-size stratification:** For each `k ≥ 1`, let `Y_{≥ k} = {y | k ≤ |f⁻¹(y)|}` (open in
   `Y` since `X` is `T₂` and `f` is open) and `Y_k = {y | |f⁻¹(y)| = k}`. Using that `f` is both
   open and closed, every `y ∈ Y_k` has an open neighborhood `O` whose preimage splits into `k`
   pairwise disjoint open sheets each mapping onto `O`.
4. **Point-finite-at-`Y'` sheeted covers `𝒲_k`:** Selecting from each `𝒢_n` those `k`-sheeted
   sets meeting `Y_k` that are not contained in any earlier-stage member yields a family `𝒲_k`
   covering `Y_k ∩ Y'` and point-finite at every `y ∈ Y'` (bounded via `k > k₀`, `k < k₀` using
   openness of `Y_{≥ k+1}`, and `k = k₀` using the first `G* ∈ 𝒲_{k₀}` containing `y`).
5. **Lifted basis `ℬ_X`:** Taking isolated singletons together with `W_i(G) ∩ f⁻¹(H)` for
   `G ∈ 𝒲_k`, `H ∈ 𝒢_m`, `H ⊆ G`, and `H ∩ Y_k ≠ ∅` yields a uniform base at non-isolated points
   of `X`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4652

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- Step 1: Under a continuous finite-to-one map from a `T₁` space, non-isolated points map to
non-isolated points. -/
lemma not_isOpen_singleton_apply {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] {f : X → Y} (hf : Continuous f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite)
    {x : X} (hx : ¬ IsOpen ({x} : Set X)) : ¬ IsOpen ({f x} : Set Y) := by
  intro hfy
  have hpreOpen : IsOpen (f ⁻¹' {f x}) := hfy.preimage hf
  have hdiffClosed : IsClosed (f ⁻¹' {f x} \ {x}) := ((hfin (f x)).sdiff).isClosed
  have hsing : ({x} : Set X) = f ⁻¹' {f x} \ (f ⁻¹' {f x} \ {x}) := by
    ext z
    simp only [mem_singleton_iff, Set.mem_sdiff, mem_preimage, not_and, not_not]
    constructor
    · rintro rfl
      exact ⟨rfl, fun _ ↦ rfl⟩
    · rintro ⟨hz, h⟩
      exact h hz
  rw [hsing] at hx
  exact hx (hpreOpen.sdiff hdiffClosed)

/-- Every nonempty finite family of sets has a `⊆`-maximal member. -/
lemma exists_maximal_of_finite {Y : Type} {S : Set (Set Y)} (hS : S.Finite) (hne : S.Nonempty) :
    ∃ M ∈ S, ∀ W ∈ S, M ⊆ W → W = M := by
  classical
  have haux : ∀ F : Finset (Set Y), F.Nonempty → ∃ M ∈ F, ∀ W ∈ F, M ⊆ W → W = M := by
    intro F
    induction F using Finset.induction with
    | empty => intro h; exact False.elim (Finset.not_nonempty_empty h)
    | @insert a t hat ih =>
      intro _
      by_cases ht : t.Nonempty
      · obtain ⟨M, hMt, hMmax⟩ := ih ht
        by_cases hMa : M ⊆ a
        · refine ⟨a, Finset.mem_insert_self a t, fun W hW haW ↦ ?_⟩
          rcases Finset.mem_insert.mp hW with rfl | hWt
          · rfl
          · have hWM := hMmax W hWt (hMa.trans haW)
            exact Subset.antisymm (hWM ▸ hMa) haW
        · refine ⟨M, Finset.mem_insert_of_mem hMt, fun W hW hMW ↦ ?_⟩
          rcases Finset.mem_insert.mp hW with rfl | hWt
          · exact absurd hMW hMa
          · exact hMmax W hWt hMW
      · rw [Finset.not_nonempty_iff_eq_empty] at ht
        subst ht
        exact ⟨a, Finset.mem_singleton_self a, fun W hW _ ↦ Finset.mem_singleton.mp hW⟩
  obtain ⟨M, hM, hmax⟩ := haux hS.toFinset (hS.toFinset_nonempty.mpr hne)
  exact ⟨M, hS.mem_toFinset.mp hM, fun W hW ↦ hmax W (hS.mem_toFinset.mpr hW)⟩

/-- Peeling `⊆`-maximal elements from a family of sets. -/
def maxSets {Y : Type} (𝒮 : Set (Set Y)) : Set (Set Y) :=
  {V ∈ 𝒮 | ∀ W ∈ 𝒮, V ⊆ W → W = V}

/-- Iteratively peel `⊆`-maximal elements from `ℬ₀`. -/
def peelRec {Y : Type} (ℬ₀ : Set (Set Y)) : ℕ → Set (Set Y)
  | 0 => ℬ₀
  | n + 1 => peelRec ℬ₀ n \ maxSets (peelRec ℬ₀ n)

lemma peelRec_antitone {Y : Type} (ℬ₀ : Set (Set Y)) : Antitone (peelRec ℬ₀) :=
  antitone_nat_of_succ_le fun _ ↦ sdiff_subset

/-- In a `T₁` space, a non-isolated point belongs to infinitely many members of any basis. -/
lemma infinite_basis_mem_of_not_isOpen {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) : {V ∈ B | y ∈ V}.Infinite := by
  intro hfin
  have hopen : IsOpen (⋂ V ∈ {V ∈ B | y ∈ V}, V) :=
    hfin.isOpen_biInter fun V hV ↦ hB.isOpen hV.1
  have heq : (⋂ V ∈ {V ∈ B | y ∈ V}, V) = {y} := by
    ext z
    simp only [mem_iInter, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hz
      by_contra hne
      obtain ⟨V, hVB, hyV, hVsub⟩ := hB.exists_subset_of_mem_open
        (show y ∈ ({z}ᶜ : Set Y) from Ne.symm hne) isClosed_singleton.isOpen_compl
      exact hVsub (hz V ⟨hVB, hyV⟩) rfl
    · rintro rfl V hV
      exact hV.2
  rw [heq] at hopen
  exact hy hopen

/-- Every member of `peelRec ℬ₀ n` containing a non-isolated point `y` lies inside a maximal
member of `peelRec ℬ₀ n`. -/
lemma exists_maxSets_superset {Y : Type} [TopologicalSpace Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hunif : ∀ y : Y, ¬ IsOpen ({y} : Set Y) → ∀ U : Set Y, IsOpen U → y ∈ U →
      {V ∈ B | y ∈ V ∧ ¬ V ⊆ U}.Finite)
    {ℬ₀ : Set (Set Y)} (hℬ₀sub : ℬ₀ ⊆ B) (n : ℕ) {V : Set Y} (hV : V ∈ peelRec ℬ₀ n)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) (hyV : y ∈ V) :
    ∃ M ∈ maxSets (peelRec ℬ₀ n), V ⊆ M := by
  let S : Set (Set Y) := {W ∈ peelRec ℬ₀ n | V ⊆ W}
  have hSfin : S.Finite := by
    have hsub : S ⊆ insert V {W ∈ B | y ∈ W ∧ ¬ W ⊆ V} := by
      intro W hW
      by_cases hWV : W ⊆ V
      · exact Or.inl (Subset.antisymm hWV hW.2)
      · exact Or.inr ⟨hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hW.1), hW.2 hyV, hWV⟩
    exact ((hunif y hy V (hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hV))) hyV).insert
      V).subset hsub
  obtain ⟨M, hMS, hMmax⟩ := exists_maximal_of_finite hSfin ⟨V, hV, subset_rfl⟩
  refine ⟨M, ⟨hMS.1, fun W hW hMW ↦ ?_⟩, hMS.2⟩
  exact hMmax W ⟨hW, hMS.2.trans hMW⟩ hMW

/-- Induction proving that at every stage `n`, `peelRec ℬ₀ n` has infinitely many sets containing
`y` while `maxSets (peelRec ℬ₀ n)` has only finitely many sets containing `y`. -/
lemma peelRec_infinite_and_maxSets_finite {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hunif : ∀ y : Y, ¬ IsOpen ({y} : Set Y) → ∀ U : Set Y, IsOpen U → y ∈ U →
      {V ∈ B | y ∈ V ∧ ¬ V ⊆ U}.Finite)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) :
    let ℬ₀ := {V ∈ B | ∃ z ∈ V, ¬ IsOpen ({z} : Set Y)}
    ∀ n : ℕ, {V ∈ peelRec ℬ₀ n | y ∈ V}.Infinite ∧
      {M ∈ maxSets (peelRec ℬ₀ n) | y ∈ M}.Finite := by
  intro ℬ₀ n
  have hℬ₀sub : ℬ₀ ⊆ B := fun _ h ↦ h.1
  have hstep : ∀ k : ℕ, {V ∈ peelRec ℬ₀ k | y ∈ V}.Infinite →
      {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M}.Finite := by
    intro k hinf
    obtain ⟨V₀, hV₀, hyV₀⟩ := hinf.nonempty
    have hsub : {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M} ⊆
        insert V₀ {W ∈ B | y ∈ W ∧ ¬ W ⊆ V₀} := by
      rintro M ⟨hMmax, hyM⟩
      by_cases hMV : M ⊆ V₀
      · exact Or.inl (hMmax.2 V₀ hV₀ hMV).symm
      · exact Or.inr ⟨hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le k) hMmax.1), hyM, hMV⟩
    exact ((hunif y hy V₀ (hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le k) hV₀)))
      hyV₀).insert V₀).subset hsub
  induction n with
  | zero =>
    have hinf0 : {V ∈ peelRec ℬ₀ 0 | y ∈ V}.Infinite := by
      have heq : {V ∈ peelRec ℬ₀ 0 | y ∈ V} = {V ∈ B | y ∈ V} := by
        ext V
        simp only [peelRec, ℬ₀, mem_ofPred_eq]
        exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, y, h.2, hy⟩, h.2⟩⟩
      rw [heq]
      exact infinite_basis_mem_of_not_isOpen hB hy
    exact ⟨hinf0, hstep 0 hinf0⟩
  | succ k ih =>
    have hinf : {V ∈ peelRec ℬ₀ (k + 1) | y ∈ V}.Infinite := by
      have heq : {V ∈ peelRec ℬ₀ (k + 1) | y ∈ V} =
          {V ∈ peelRec ℬ₀ k | y ∈ V} \ {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M} := by
        ext V
        simp only [peelRec, mem_ofPred_eq, Set.mem_sdiff]
        tauto
      rw [heq]
      exact ih.1.sdiff ih.2
    exact ⟨hinf, hstep (k + 1) hinf⟩

/-- After `|F|` peels, no member of the finite bad set `F = {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}` remains
in `peelRec ℬ₀ n`. -/
lemma badSet_disjoint_peelRec {Y : Type}
    {ℬ₀ : Set (Set Y)} {y : Y} {U : Set Y}
    (hFfin : {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}.Finite) :
    ∃ N : ℕ, ∀ V ∈ peelRec ℬ₀ N, y ∈ V → V ⊆ U := by
  let F : Set (Set Y) := {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}
  have hdec : ∀ m : ℕ, ∀ k : ℕ, (F ∩ peelRec ℬ₀ k).ncard ≤ m →
      (F ∩ peelRec ℬ₀ (k + m)) = ∅ := by
    intro m
    induction m with
    | zero =>
      intro k hle
      have hfin : (F ∩ peelRec ℬ₀ k).Finite := hFfin.inter_of_left _
      exact (Set.ncard_eq_zero hfin).mp (Nat.eq_zero_of_le_zero hle)
    | succ r ih =>
      intro k hle
      have hfin : (F ∩ peelRec ℬ₀ k).Finite := hFfin.inter_of_left _
      by_cases hempty : F ∩ peelRec ℬ₀ k = ∅
      · refine Set.eq_empty_of_subset ?_ hempty
        exact inter_subset_inter_right F (peelRec_antitone ℬ₀ (Nat.le_add_right k (r + 1)))
      · have hne : (F ∩ peelRec ℬ₀ k).Nonempty := Set.ne_empty_iff_nonempty.mp hempty
        obtain ⟨V₀, hV₀mem, hV₀max⟩ := exists_maximal_of_finite hfin hne
        have hV₀isMax : V₀ ∈ maxSets (peelRec ℬ₀ k) := by
          refine ⟨hV₀mem.2, fun W hW hVW ↦ ?_⟩
          have hWinF : W ∈ F := ⟨peelRec_antitone ℬ₀ (Nat.zero_le k) hW, hVW hV₀mem.1.2.1,
            fun hWU ↦ hV₀mem.1.2.2 (hVW.trans hWU)⟩
          exact hV₀max W ⟨hWinF, hW⟩ hVW
        have hssub : F ∩ peelRec ℬ₀ (k + 1) ⊂ F ∩ peelRec ℬ₀ k := by
          refine ⟨fun W hW ↦ ⟨hW.1, hW.2.1⟩, fun hsub ↦ ?_⟩
          exact (hsub hV₀mem).2.2 hV₀isMax
        have hlt : (F ∩ peelRec ℬ₀ (k + 1)).ncard < (F ∩ peelRec ℬ₀ k).ncard :=
          Set.ncard_lt_ncard hssub hfin
        have hle' : (F ∩ peelRec ℬ₀ (k + 1)).ncard ≤ r :=
          Nat.le_of_lt_succ (lt_of_lt_of_le hlt hle)
        have hres := ih (k + 1) hle'
        simpa only [Nat.add_assoc, Nat.add_comm 1 r] using hres
  refine ⟨F.ncard, fun V hV hyV ↦ ?_⟩
  by_contra hnotSub
  have hmem : V ∈ F ∩ peelRec ℬ₀ (0 + F.ncard) := by
    rw [Nat.zero_add]
    exact ⟨⟨peelRec_antitone ℬ₀ (Nat.zero_le _) hV, hyV, hnotSub⟩, hV⟩
  have h0 : (F ∩ peelRec ℬ₀ 0).ncard ≤ F.ncard :=
    Set.ncard_le_ncard inter_subset_left hFfin
  rw [hdec F.ncard 0 h0] at hmem
  exact hmem

/-- Iterated pairwise intersections turning a cover sequence `A` into a nested sequence. -/
def nestedCover {Y : Type} (A : ℕ → Set (Set Y)) : ℕ → Set (Set Y)
  | 0 => A 0
  | n + 1 => Set.image2 (· ∩ ·) (nestedCover A n) (A (n + 1))

/-- Step 2: From `HasUniformBaseAtNonIsolated Y` (`T1Space Y`), build a nested sequence of open
covers `G : ℕ → Set (Set Y)` that are point-finite and star-shrinking at non-isolated points. -/
lemma exists_nested_dev_at_nonIsolated {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (hY : HasUniformBaseAtNonIsolated Y) :
    ∃ G : ℕ → Set (Set Y),
      (∀ n, ∀ U ∈ G n, IsOpen U) ∧
      (∀ n, ⋃₀ G n = univ) ∧
      (∀ n, ∀ V ∈ G (n + 1), ∃ U ∈ G n, V ⊆ U) ∧
      (∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite) ∧
      (∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
        ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U) := by
  obtain ⟨B, hB, hunif⟩ := hY
  let ℬ₀ : Set (Set Y) := {V ∈ B | ∃ z ∈ V, ¬ IsOpen ({z} : Set Y)}
  have hℬ₀sub : ℬ₀ ⊆ B := fun _ h ↦ h.1
  let A : ℕ → Set (Set Y) := fun n ↦
    maxSets (peelRec ℬ₀ n) ∪ {V | ∃ z : Y, IsOpen ({z} : Set Y) ∧ V = {z}}
  have hAopen : ∀ n, ∀ U ∈ A n, IsOpen U := by
    rintro n U (hM | ⟨z, hzo, rfl⟩)
    · exact hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hM.1))
    · exact hzo
  have hAcov : ∀ n, ⋃₀ A n = univ := by
    intro n
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hy : IsOpen ({y} : Set Y)
    · exact ⟨{y}, Or.inr ⟨y, hy, rfl⟩, rfl⟩
    · obtain ⟨V, hV, hyV⟩ := (peelRec_infinite_and_maxSets_finite hB hunif hy n).1.nonempty
      obtain ⟨M, hM, hVM⟩ := exists_maxSets_superset hB hunif hℬ₀sub n hV hy hyV
      exact ⟨M, Or.inl hM, hVM hyV⟩
  have hApf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ A n | y ∈ U}.Finite := by
    intro n y hy
    have heq : {U ∈ A n | y ∈ U} = {M ∈ maxSets (peelRec ℬ₀ n) | y ∈ M} := by
      ext U
      simp only [A, mem_ofPred_eq, mem_union]
      constructor
      · rintro ⟨hM | ⟨z, hzo, rfl⟩, hyU⟩
        · exact ⟨hM, hyU⟩
        · exact absurd (hyU ▸ hzo) hy
      · rintro ⟨hM, hyM⟩
        exact ⟨Or.inl hM, hyM⟩
    rw [heq]
    exact (peelRec_infinite_and_maxSets_finite hB hunif hy n).2
  have hAdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ V ∈ A N, y ∈ V → V ⊆ U := by
    intro y hy U hUo hyU
    have hFfin : {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}.Finite :=
      (hunif y hy U hUo hyU).subset fun V hV ↦ ⟨hV.1.1, hV.2⟩
    obtain ⟨N, hN⟩ := badSet_disjoint_peelRec hFfin
    refine ⟨N, fun V hV hyV ↦ ?_⟩
    rcases hV with hM | ⟨z, hzo, rfl⟩
    · exact hN V hM.1 hyV
    · exact absurd (hyV ▸ hzo) hy
  let G : ℕ → Set (Set Y) := nestedCover A
  have hGopen : ∀ n, ∀ U ∈ G n, IsOpen U := by
    intro n
    induction n with
    | zero => exact hAopen 0
    | succ k ih =>
      rintro _ ⟨U, hU, V, hV, rfl⟩
      exact (ih U hU).inter (hAopen (k + 1) V hV)
  have hGcov : ∀ n, ⋃₀ G n = univ := by
    intro n
    induction n with
    | zero => exact hAcov 0
    | succ k ih =>
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy₁ : y ∈ ⋃₀ G k := by rw [ih]; trivial
      have hy₂ : y ∈ ⋃₀ A (k + 1) := by rw [hAcov (k + 1)]; trivial
      obtain ⟨U, hU, hyU⟩ := mem_sUnion.mp hy₁
      obtain ⟨V, hV, hyV⟩ := mem_sUnion.mp hy₂
      exact ⟨U ∩ V, ⟨U, hU, V, hV, rfl⟩, hyU, hyV⟩
  have hGref : ∀ n, ∀ V ∈ G (n + 1), ∃ U ∈ G n, V ⊆ U := by
    rintro n _ ⟨U, hU, _, _, rfl⟩
    exact ⟨U, hU, inter_subset_left⟩
  have hGpf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite := by
    intro n y hy
    induction n with
    | zero => exact hApf 0 y hy
    | succ k ih =>
      have hsub : {W ∈ G (k + 1) | y ∈ W} ⊆
          Set.image2 (· ∩ ·) {U ∈ G k | y ∈ U} {V ∈ A (k + 1) | y ∈ V} := by
        rintro _ ⟨⟨U, hU, V, hV, rfl⟩, hyU, hyV⟩
        exact ⟨U, ⟨hU, hyU⟩, V, ⟨hV, hyV⟩, rfl⟩
      exact (ih.image2 (· ∩ ·) (hApf (k + 1) y hy)).subset hsub
  have hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U := by
    intro y hy U hUo hyU
    obtain ⟨N, hN⟩ := hAdev y hy U hUo hyU
    refine ⟨N, fun n hn ↦ ?_⟩
    induction n, hn using Nat.le_induction with
    | base =>
      cases N with
      | zero => exact hN
      | succ k =>
        rintro _ ⟨_, _, V, hV, rfl⟩ ⟨_, hyV⟩
        exact inter_subset_right.trans (hN V hV hyV)
    | succ k _ ih =>
      rintro _ ⟨W, hW, _, _, rfl⟩ ⟨hyW, _⟩
      exact inter_subset_left.trans (ih W hW hyW)
  exact ⟨G, hGopen, hGcov, hGref, hGpf, hGdev⟩

/-- `Y_{≥ k}`: points of `Y` whose fiber has cardinality at least `k`. -/
def Yge {X Y : Type} (f : X → Y) (k : ℕ) : Set Y :=
  {y : Y | k ≤ (f ⁻¹' {y}).ncard}

/-- `Y_k`: points of `Y` whose fiber has cardinality exactly `k`. -/
def Yeq {X Y : Type} (f : X → Y) (k : ℕ) : Set Y :=
  {y : Y | (f ⁻¹' {y}).ncard = k}

/-- In a Hausdorff space, any `k` distinct points admit pairwise disjoint open neighborhoods. -/
lemma exists_pairwiseDisjoint_open_nhds {X : Type} [TopologicalSpace X] [T2Space X]
    {k : ℕ} (x : Fin k → X) (hx : Injective x) :
    ∃ A : Fin k → Set X, (∀ i, IsOpen (A i) ∧ x i ∈ A i) ∧
      Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
  have hsep : ∀ i j : Fin k, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ x i ∈ U ∧ (i ≠ j → x j ∈ V ∧ Disjoint U V) := by
    intro i j
    by_cases h : i = j
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, fun hne ↦ absurd h hne⟩
    · obtain ⟨U, V, hUo, hVo, hxi, hxj, hdisj⟩ := t2_separation (hx.ne h)
      exact ⟨U, V, hUo, hVo, hxi, fun _ ↦ ⟨hxj, hdisj⟩⟩
  choose U V hUo hVo hxU hV using hsep
  let A : Fin k → Set X := fun i ↦
    (⋂ j : Fin k, U i j) ∩ ⋂ j : Fin k, if j = i then univ else V j i
  refine ⟨A, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · refine (isOpen_iInter_of_finite fun j ↦ hUo i j).inter (isOpen_iInter_of_finite fun j ↦ ?_)
    split_ifs
    · exact isOpen_univ
    · exact hVo j i
  · refine ⟨mem_iInter.mpr fun j ↦ hxU i j, mem_iInter.mpr fun j ↦ ?_⟩
    split_ifs with hji
    · trivial
    · exact (hV j i hji).1
  · intro i j hij
    rw [Set.disjoint_left]
    intro z hzi hzj
    have hzU : z ∈ U i j := mem_iInter.mp hzi.1 j
    have hzV : z ∈ V i j := by
      have hmem := mem_iInter.mp hzj.2 i
      simpa only [hij, ↓reduceIte] using hmem
    exact Set.disjoint_left.mp (hV i j hij).2 hzU hzV

/-- `Y_{≥ k}` is open in `Y` when `X` is `T₂` and `f` is open. -/
lemma isOpen_Yge {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hfOpen : IsOpenMap f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) (k : ℕ) :
    IsOpen (Yge f k) := by
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  let _ : Fintype ↥(f ⁻¹' {y}) := (hfin y).fintype
  have hcardEq : Fintype.card ↥(f ⁻¹' {y}) = (f ⁻¹' {y}).ncard := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
  have hkLe : k ≤ Fintype.card ↥(f ⁻¹' {y}) := by
    rw [hcardEq]
    exact hy
  let equivF := Fintype.equivFin ↥(f ⁻¹' {y})
  let x : Fin k → X := fun i ↦ (equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩).val
  have hxinj : Injective x := by
    intro i j hij
    have hsub : equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩ =
        equivF.symm ⟨j.val, lt_of_lt_of_le j.isLt hkLe⟩ := Subtype.ext hij
    have hfinEq := equivF.symm.injective hsub
    exact Fin.ext (by simpa only using congrArg Fin.val hfinEq)
  have hfx : ∀ i : Fin k, f (x i) = y := fun i ↦
    (equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩).property
  obtain ⟨A, hA, hAdisj⟩ := exists_pairwiseDisjoint_open_nhds x hxinj
  let O : Set Y := ⋂ i : Fin k, f '' A i
  refine ⟨O, ?_, isOpen_iInter_of_finite fun i ↦ hfOpen (A i) (hA i).1,
    mem_iInter.mpr fun i ↦ ⟨x i, (hA i).2, hfx i⟩⟩
  intro y' hy'
  have hpick : ∀ i : Fin k, ∃ z ∈ A i, f z = y' := fun i ↦ mem_iInter.mp hy' i
  choose z hzA hfz using hpick
  have hzinj : Injective z := by
    intro i j hij
    by_contra hne
    exact Set.disjoint_left.mp (hAdisj hne) (hzA i) (hij ▸ hzA j)
  have hsub : range z ⊆ f ⁻¹' {y'} := by
    rintro _ ⟨i, rfl⟩
    exact hfz i
  have hnc : k = (range z).ncard := by
    rw [Set.ncard_range_of_injective hzinj, Nat.card_eq_fintype_card, Fintype.card_fin]
  rw [Yge, mem_ofPred_eq, hnc]
  exact Set.ncard_le_ncard hsub (hfin y')

/-- `O ⊆ Y` is `k`-sheeted if `f⁻¹(O)` partitions into `k` pairwise disjoint open sets each
mapping onto `O`. -/
def SplitOpen {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (k : ℕ) (O : Set Y) : Prop :=
  IsOpen O ∧ ∃ W : Fin k → Set X,
    (∀ i, IsOpen (W i)) ∧ Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧
    (⋃ i, W i = f ⁻¹' O) ∧ ∀ i, f '' W i = O

lemma SplitOpen.subset_Yge {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {k : ℕ} {O : Set Y}
    (hO : SplitOpen f k O) : O ⊆ Yge f k := by
  obtain ⟨_, W, _, hWdisj, _, hWsurj⟩ := hO
  intro y hyO
  have hpick : ∀ i : Fin k, ∃ z ∈ W i, f z = y := fun i ↦ by
    have : y ∈ f '' W i := by rw [hWsurj i]; exact hyO
    exact this
  choose z hzW hfz using hpick
  have hzinj : Injective z := by
    intro i j hij
    by_contra hne
    exact Set.disjoint_left.mp (hWdisj hne) (hzW i) (hij ▸ hzW j)
  have hsub : range z ⊆ f ⁻¹' {y} := by
    rintro _ ⟨i, rfl⟩
    exact hfz i
  have hnc : k = (range z).ncard := by
    rw [Set.ncard_range_of_injective hzinj, Nat.card_eq_fintype_card, Fintype.card_fin]
  rw [Yge, mem_ofPred_eq, hnc]
  exact Set.ncard_le_ncard hsub (hfin y)

lemma SplitOpen.mono {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {k : ℕ} {O O' : Set Y}
    (hO : SplitOpen f k O) (hO'o : IsOpen O') (hsub : O' ⊆ O) : SplitOpen f k O' := by
  obtain ⟨_, W, hWo, hWdisj, hWcov, hWsurj⟩ := hO
  refine ⟨hO'o, fun i ↦ W i ∩ f ⁻¹' O', fun i ↦ (hWo i).inter (hO'o.preimage hf),
    fun i j hij ↦ (hWdisj hij).mono inter_subset_left inter_subset_left, ?_, ?_⟩
  · ext x
    simp only [mem_iUnion, mem_inter_iff, mem_preimage]
    constructor
    · rintro ⟨_, _, hx⟩; exact hx
    · intro hxO'
      have hxW : x ∈ ⋃ i, W i := by rw [hWcov]; exact hsub hxO'
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxW
      exact ⟨i, hi, hxO'⟩
  · intro i
    ext y
    constructor
    · rintro ⟨x, ⟨_, hxf⟩, rfl⟩; exact hxf
    · intro hyO'
      have hyf : y ∈ f '' W i := by rw [hWsurj i]; exact hsub hyO'
      obtain ⟨x, hxW, rfl⟩ := hyf
      exact ⟨x, ⟨hxW, hyO'⟩, rfl⟩

/-- Every point `y ∈ Y_k` has a `k`-sheeted open neighborhood `O` when `f` is open and closed. -/
lemma exists_splitOpen_of_Yeq {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {k : ℕ} {y : Y} (hy : y ∈ Yeq f k) :
    ∃ O : Set Y, SplitOpen f k O ∧ y ∈ O := by
  let _ : Fintype ↥(f ⁻¹' {y}) := (hfin y).fintype
  have hcard : Fintype.card ↥(f ⁻¹' {y}) = k := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
    exact hy
  let e : Fin k ≃ ↥(f ⁻¹' {y}) := (Fintype.equivFinOfCardEq hcard).symm
  let x : Fin k → X := fun i ↦ (e i).val
  have hxinj : Injective x := Subtype.val_injective.comp e.injective
  obtain ⟨A, hA, hAdisj⟩ := exists_pairwiseDisjoint_open_nhds x hxinj
  let O : Set Y := (⋂ i : Fin k, f '' A i) ∩ (f '' (⋃ i : Fin k, A i)ᶜ)ᶜ
  have hOo : IsOpen O :=
    (isOpen_iInter_of_finite fun i ↦ hfOpen (A i) (hA i).1).inter
      (hfClosed _ (isOpen_iUnion fun i ↦ (hA i).1).isClosed_compl).isOpen_compl
  have hyO : y ∈ O := by
    refine ⟨mem_iInter.mpr fun i ↦ ⟨x i, (hA i).2, (e i).property⟩, ?_⟩
    rintro ⟨z, hzNot, hfz⟩
    let i := e.symm ⟨z, hfz⟩
    have hzi : z = x i := by
      change z = (e (e.symm ⟨z, hfz⟩)).val
      simp only [Equiv.apply_symm_apply]
    exact hzNot (mem_iUnion.mpr ⟨i, hzi ▸ (hA i).2⟩)
  refine ⟨O, ⟨hOo, fun i ↦ A i ∩ f ⁻¹' O, fun i ↦ (hA i).1.inter (hOo.preimage hf),
    fun i j hij ↦ (hAdisj hij).mono inter_subset_left inter_subset_left, ?_, ?_⟩, hyO⟩
  · ext z
    simp only [mem_iUnion, mem_inter_iff, mem_preimage]
    constructor
    · rintro ⟨_, _, hz⟩; exact hz
    · intro hzO
      by_contra hnot
      push Not at hnot
      have hzNot : z ∈ (⋃ i : Fin k, A i)ᶜ := by
        intro hmem
        obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
        exact hnot i hi hzO
      exact hzO.2 ⟨z, hzNot, rfl⟩
  · intro i
    ext y'
    constructor
    · rintro ⟨z, ⟨_, hzO⟩, rfl⟩; exact hzO
    · intro hy'O
      obtain ⟨z, hzA, rfl⟩ := mem_iInter.mp hy'O.1 i
      exact ⟨z, ⟨hzA, hy'O⟩, rfl⟩

/-- Recursive cover `𝒲_{k, n}` of `Y_k`-meeting `k`-sheeted sets from `G n` not contained in any
earlier stage. -/
def sheetLayer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (G : ℕ → Set (Set Y)) (k : ℕ) : ℕ → Set (Set Y)
  | n => {U ∈ G n | (U ∩ Yeq f k).Nonempty ∧ SplitOpen f k U ∧
      ∀ (r : ℕ) (_ : r < n), ∀ U' ∈ sheetLayer f G k r, ¬ U ⊆ U'}

/-- Combined family `𝒲_k = ⋃ n, 𝒲_{k, n}`. -/
def sheetFam {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (G : ℕ → Set (Set Y)) (k : ℕ) : Set (Set Y) :=
  ⋃ n : ℕ, sheetLayer f G k n

lemma mem_sheetLayer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} {G : ℕ → Set (Set Y)} {k n : ℕ} {U : Set Y} :
    U ∈ sheetLayer f G k n ↔
      U ∈ G n ∧ (U ∩ Yeq f k).Nonempty ∧ SplitOpen f k U ∧
      ∀ (r : ℕ) (_ : r < n), ∀ U' ∈ sheetLayer f G k r, ¬ U ⊆ U' := by
  rw [sheetLayer]
  rfl

/-- On a `k`-sheeted set `U` containing `y ∈ Y_k`, if `x ∈ W i` and `U_X ∋ x` is open, then there
is an open `O' ⊆ U` containing `y` with `W i ∩ f⁻¹(O') ⊆ U_X`. -/
lemma closed_map_sheet_shrink {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hfClosed : IsClosedMap f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite)
    {k : ℕ} {U : Set Y} {W : Fin k → Set X}
    (hUo : IsOpen U) (hWo : ∀ j, IsOpen (W j))
    (hWdisj : Pairwise fun j₁ j₂ ↦ Disjoint (W j₁) (W j₂))
    (hWcov : ⋃ j, W j = f ⁻¹' U) (hWsurj : ∀ j, f '' W j = U)
    {x : X} (hyk : f x ∈ Yeq f k) (hyU : f x ∈ U)
    {i : Fin k} (hxi : x ∈ W i) {UX : Set X} (hUXo : IsOpen UX) (hxUX : x ∈ UX) :
    ∃ O' : Set Y, IsOpen O' ∧ f x ∈ O' ∧ O' ⊆ U ∧ W i ∩ f ⁻¹' O' ⊆ UX := by
  have huniq : ∀ z : X, f z = f x → z ∈ W i → z = x := by
    intro z hfz hzWi
    by_contra hne
    have hpick : ∀ j : Fin k, ∃ p ∈ W j, f p = f x := fun j ↦ by
      have : f x ∈ f '' W j := by rw [hWsurj j]; exact hyU
      exact this
    choose p hpW hfp using hpick
    let g : Option (Fin k) → X
      | none => z
      | some j => if j = i then x else p j
    have hginj : Injective g := by
      intro a b hab
      cases a with
      | none =>
        cases b with
        | none => rfl
        | some j =>
          dsimp only [g] at hab
          split_ifs at hab with hj
          · exact absurd hab hne
          · exact absurd (hab ▸ hpW j) (Set.disjoint_left.mp (hWdisj (Ne.symm hj)) hzWi)
      | some j₁ =>
        cases b with
        | none =>
          dsimp only [g] at hab
          split_ifs at hab with hj₁
          · exact absurd hab.symm hne
          · exact absurd (hab ▸ hzWi) (Set.disjoint_left.mp (hWdisj hj₁) (hpW j₁))
        | some j₂ =>
          dsimp only [g] at hab
          by_cases h₁ : j₁ = i <;> by_cases h₂ : j₂ = i
          · exact congrArg some (h₁.trans h₂.symm)
          · simp only [h₁, h₂, ↓reduceIte] at hab
            exact absurd (hab ▸ hpW j₂) (Set.disjoint_left.mp (hWdisj (Ne.symm h₂)) hxi)
          · simp only [h₁, h₂, ↓reduceIte] at hab
            exact absurd (hab ▸ hxi) (Set.disjoint_left.mp (hWdisj h₁) (hpW j₁))
          · simp only [h₁, h₂, ↓reduceIte] at hab
            by_contra hne'
            have hne'' : j₁ ≠ j₂ := fun h ↦ hne' (congrArg some h)
            exact Set.disjoint_left.mp (hWdisj hne'') (hpW j₁) (hab ▸ hpW j₂)
    have hgsub : range g ⊆ f ⁻¹' {f x} := by
      rintro _ ⟨a, rfl⟩
      cases a with
      | none => exact hfz
      | some j =>
        dsimp only [g]
        split_ifs
        · rfl
        · exact hfp j
    have hnc : k + 1 = (range g).ncard := by
      rw [Set.ncard_range_of_injective hginj, Nat.card_eq_fintype_card, Fintype.card_option,
        Fintype.card_fin]
    have hle := Set.ncard_le_ncard hgsub (hfin (f x))
    have heq : (f ⁻¹' {f x}).ncard = k := hyk
    omega
  let F : Set X := ((W i ∩ UX) ∪ ⋃ (j : Fin k) (_ : j ≠ i), W j)ᶜ
  have hFc : IsClosed F :=
    (((hWo i).inter hUXo).union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j)).isClosed_compl
  have hnotMem : f x ∉ f '' F := by
    rintro ⟨z, hzF, hfz⟩
    apply hzF
    have hzW : z ∈ ⋃ j : Fin k, W j := by
      rw [hWcov]
      change f z ∈ U
      rwa [hfz]
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzW
    by_cases hji : j = i
    · subst hji
      have hzx : z = x := huniq z hfz hzj
      exact Or.inl ⟨hzj, hzx ▸ hxUX⟩
    · exact Or.inr (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hji, hzj⟩⟩)
  let O' : Set Y := U ∩ (f '' F)ᶜ
  refine ⟨O', hUo.inter (hfClosed F hFc).isOpen_compl, ⟨hyU, hnotMem⟩, inter_subset_left, ?_⟩
  rintro z ⟨hzWi, hzO'⟩
  have hzNotF : z ∉ F := fun hzF ↦ hzO'.2 ⟨z, hzF, rfl⟩
  have hzin : z ∈ (W i ∩ UX) ∪ ⋃ (j : Fin k) (_ : j ≠ i), W j := not_not.mp hzNotF
  rcases hzin with ⟨_, hzUX⟩ | hother
  · exact hzUX
  · simp only [mem_iUnion] at hother
    obtain ⟨j, hji, hzj⟩ := hother
    exact False.elim (Set.disjoint_left.mp (hWdisj hji) hzj hzWi)

/-- `sheetFam f G k` covers `Y_k ∩ Y'`. -/
lemma sheetFam_covers {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {G : ℕ → Set (Set Y)}
    (hGopen : ∀ n, ∀ U ∈ G n, IsOpen U) (hGcov : ∀ n, ⋃₀ G n = univ)
    (hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U)
    {k : ℕ} {y : Y} (hyk : y ∈ Yeq f k) (hy : ¬ IsOpen ({y} : Set Y)) :
    ∃ n : ℕ, ∃ U ∈ sheetLayer f G k n, y ∈ U := by
  obtain ⟨O, hOsplit, hyO⟩ := exists_splitOpen_of_Yeq hf hfOpen hfClosed hfin hyk
  obtain ⟨N, hN⟩ := hGdev y hy O hOsplit.1 hyO
  have hyG : y ∈ ⋃₀ G N := by rw [hGcov N]; trivial
  obtain ⟨U₀, hU₀G, hyU₀⟩ := mem_sUnion.mp hyG
  have hU₀split : SplitOpen f k U₀ := hOsplit.mono hf (hGopen N U₀ hU₀G) (hN N le_rfl U₀ hU₀G hyU₀)
  by_cases hmin : ∀ (r : ℕ) (_ : r < N), ∀ U' ∈ sheetLayer f G k r, ¬ U₀ ⊆ U'
  · exact ⟨N, U₀, mem_sheetLayer.mpr ⟨hU₀G, ⟨y, hyU₀, hyk⟩, hU₀split, hmin⟩, hyU₀⟩
  · push Not at hmin
    obtain ⟨r, _, U', hU'mem, hU₀sub⟩ := hmin
    exact ⟨r, U', hU'mem, hU₀sub hyU₀⟩

/-- `sheetFam f G k` is point-finite at every non-isolated point `y ∈ Y'`. -/
lemma sheetFam_pointFinite {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {G : ℕ → Set (Set Y)}
    (hGopen : ∀ n, ∀ U ∈ G n, IsOpen U) (hGcov : ∀ n, ⋃₀ G n = univ)
    (hGpf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite)
    (hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U)
    (k : ℕ) {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) :
    {U ∈ sheetFam f G k | y ∈ U}.Finite := by
  let k₀ : ℕ := (f ⁻¹' {y}).ncard
  rcases lt_trichotomy k k₀ with hlt | rfl | hgt
  · have hyge : y ∈ Yge f (k + 1) := Nat.succ_le_of_lt hlt
    obtain ⟨N, hN⟩ := hGdev y hy (Yge f (k + 1)) (isOpen_Yge hfOpen hfin (k + 1)) hyge
    have hsub : {U ∈ sheetFam f G k | y ∈ U} ⊆ ⋃ n : Fin N, {U ∈ G n.val | y ∈ U} := by
      rintro U ⟨hUfam, hyU⟩
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hUn' := mem_sheetLayer.mp hUn
      have hnlt : n < N := by
        by_contra hge
        have hUsub : U ⊆ Yge f (k + 1) := hN n (Nat.le_of_not_lt hge) U hUn'.1 hyU
        obtain ⟨z, hzU, hzk⟩ := hUn'.2.1
        have hzge : k + 1 ≤ (f ⁻¹' {z}).ncard := hUsub hzU
        have hzeq : (f ⁻¹' {z}).ncard = k := hzk
        omega
      exact mem_iUnion.mpr ⟨⟨n, hnlt⟩, hUn'.1, hyU⟩
    exact (finite_iUnion fun n : Fin N ↦ hGpf n.val y hy).subset hsub
  · obtain ⟨r₀, U₀, hU₀mem, hyU₀⟩ :=
      sheetFam_covers hf hfOpen hfClosed hfin hGopen hGcov hGdev (show y ∈ Yeq f k₀ from rfl) hy
    have hU₀mem' := mem_sheetLayer.mp hU₀mem
    obtain ⟨N, hN⟩ := hGdev y hy U₀ (hGopen r₀ U₀ hU₀mem'.1) hyU₀
    let M : ℕ := max N (r₀ + 1)
    have hsub : {U ∈ sheetFam f G k₀ | y ∈ U} ⊆ ⋃ n : Fin M, {U ∈ G n.val | y ∈ U} := by
      rintro U ⟨hUfam, hyU⟩
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hUn' := mem_sheetLayer.mp hUn
      have hnlt : n < M := by
        by_contra hge
        have hnM : M ≤ n := Nat.le_of_not_lt hge
        have hUsub : U ⊆ U₀ := hN n (le_trans (le_max_left N (r₀ + 1)) hnM) U hUn'.1 hyU
        have hrn : r₀ < n := Nat.lt_of_succ_le (le_trans (le_max_right N (r₀ + 1)) hnM)
        exact hUn'.2.2.2 r₀ hrn U₀ hU₀mem hUsub
      exact mem_iUnion.mpr ⟨⟨n, hnlt⟩, hUn'.1, hyU⟩
    exact (finite_iUnion fun n : Fin M ↦ hGpf n.val y hy).subset hsub
  · have hempty : {U ∈ sheetFam f G k | y ∈ U} = ∅ := by
      ext U
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro hUfam hyU
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hge : k ≤ (f ⁻¹' {y}).ncard := (mem_sheetLayer.mp hUn).2.2.1.subset_Yge hfin hyU
      omega
    rw [hempty]
    exact finite_empty

/-- **TBE-OP-4652** is true: open-closed finite-to-one continuous surjections between regular `T₁`
spaces inversely preserve uniform bases at non-isolated points. -/
theorem proved : QagtPartQ1.LinLinOpenClosedFiniteToOneInverseUniformBase := by
  intro X Y _ _ f hRegX hT1X hRegY hT1Y hf hfOpen hfClosed hfSurj hfin hY
  have _ : T2Space X := inferInstance
  obtain ⟨G, hGopen, hGcov, _, hGpf, hGdev⟩ := exists_nested_dev_at_nonIsolated hY
  have hchooseSheet : ∀ (k : ℕ) (U : ↥(sheetFam f G k)), ∃ W : Fin k → Set X,
      (∀ i, IsOpen (W i)) ∧ Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧
      (⋃ i, W i = f ⁻¹' U.val) ∧ ∀ i, f '' W i = U.val := by
    intro k U
    obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
    exact (mem_sheetLayer.mp hUn).2.2.1.2
  choose sheet hSheetOpen hSheetDisj hSheetCov hSheetSurj using hchooseSheet
  let lifted : Set (Set X) :=
    {V | ∃ (k : ℕ) (U : ↥(sheetFam f G k)) (i : Fin k) (m : ℕ) (H : Set Y),
      H ∈ G m ∧ H ⊆ U.val ∧ (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H}
  let BX : Set (Set X) :=
    {V | ∃ x : X, IsOpen ({x} : Set X) ∧ V = {x}} ∪ lifted
  have hBXopen : ∀ V ∈ BX, IsOpen V := by
    rintro V (⟨x, hxo, rfl⟩ | ⟨k, U, i, m, H, hHG, _, _, rfl⟩)
    · exact hxo
    · exact (hSheetOpen k U i).inter ((hGopen m H hHG).preimage hf)
  refine ⟨BX, TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds hBXopen ?_, ?_⟩
  · intro x UX hxUX hUXo
    by_cases hxIso : IsOpen ({x} : Set X)
    · exact ⟨{x}, Or.inl ⟨x, hxIso, rfl⟩, rfl, singleton_subset_iff.mpr hxUX⟩
    · have hfy : ¬ IsOpen ({f x} : Set Y) := not_isOpen_singleton_apply hf hfin hxIso
      let k : ℕ := (f ⁻¹' {f x}).ncard
      obtain ⟨n, U, hUn, hfxU⟩ :=
        sheetFam_covers hf hfOpen hfClosed hfin hGopen hGcov hGdev (show f x ∈ Yeq f k from rfl) hfy
      let Usub : ↥(sheetFam f G k) := ⟨U, mem_iUnion.mpr ⟨n, hUn⟩⟩
      have hxW : x ∈ ⋃ i : Fin k, sheet k Usub i := by
        rw [hSheetCov k Usub]
        exact hfxU
      obtain ⟨i, hxi⟩ := mem_iUnion.mp hxW
      obtain ⟨O', hO'o, hfxO', hO'U, hWsub⟩ := closed_map_sheet_shrink hfClosed hfin
        (hGopen n U (mem_sheetLayer.mp hUn).1) (hSheetOpen k Usub) (hSheetDisj k Usub)
        (hSheetCov k Usub) (hSheetSurj k Usub) (show f x ∈ Yeq f k from rfl) hfxU hxi hUXo hxUX
      obtain ⟨m, hm⟩ := hGdev (f x) hfy O' hO'o hfxO'
      have hfxGm : f x ∈ ⋃₀ G m := by rw [hGcov m]; trivial
      obtain ⟨H, hHG, hfxH⟩ := mem_sUnion.mp hfxGm
      have hHO' : H ⊆ O' := hm m le_rfl H hHG hfxH
      refine ⟨sheet k Usub i ∩ f ⁻¹' H,
        Or.inr ⟨k, Usub, i, m, H, hHG, hHO'.trans hO'U, ⟨f x, hfxH, rfl⟩, rfl⟩,
        ⟨hxi, hfxH⟩, (inter_subset_inter_right _ (preimage_mono hHO')).trans hWsub⟩
  · intro x hxIso UX hUXo hxUX
    have hfy : ¬ IsOpen ({f x} : Set Y) := not_isOpen_singleton_apply hf hfin hxIso
    let k₀ : ℕ := (f ⁻¹' {f x}).ncard
    have hKfin : ∀ k : ℕ, k ≤ k₀ →
        ∀ U : ↥(sheetFam f G k), f x ∈ U.val → ∀ i : Fin k,
          {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧ (H ∩ Yeq f k).Nonempty ∧
            V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX}.Finite := by
      intro k hk U hfxU i
      by_cases hkeq : k = k₀
      · have hyk : f x ∈ Yeq f k := hkeq.symm
        by_cases hxi : x ∈ sheet k U i
        · obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
          obtain ⟨O', hO'o, hfxO', _, hWsub⟩ := closed_map_sheet_shrink hfClosed hfin
            (hGopen n U.val (mem_sheetLayer.mp hUn).1) (hSheetOpen k U) (hSheetDisj k U)
            (hSheetCov k U) (hSheetSurj k U) hyk hfxU hxi hUXo hxUX
          obtain ⟨M, hM⟩ := hGdev (f x) hfy O' hO'o hfxO'
          have hsub : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} ⊆
              (fun H : Set Y ↦ sheet k U i ∩ f ⁻¹' H) ''
                ⋃ m : Fin M, {H ∈ G m.val | f x ∈ H} := by
            rintro V ⟨m, H, hHG, _, _, rfl, ⟨_, hfxH⟩, hnotSub⟩
            have hmlt : m < M := by
              by_contra hge
              have hHO' : H ⊆ O' := hM m (Nat.le_of_not_lt hge) H hHG hfxH
              exact hnotSub ((inter_subset_inter_right _ (preimage_mono hHO')).trans hWsub)
            exact ⟨H, mem_iUnion.mpr ⟨⟨m, hmlt⟩, hHG, hfxH⟩, rfl⟩
          exact ((finite_iUnion fun m : Fin M ↦ hGpf m.val (f x) hfy).image _).subset hsub
        · have hempty : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} = ∅ := by
            ext V
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
            rintro ⟨_, _, _, _, _, rfl, ⟨hxi', _⟩, _⟩
            exact hxi hxi'
          rw [hempty]
          exact finite_empty
      · have hklt : k < k₀ := lt_of_le_of_ne hk hkeq
        have hyge : f x ∈ Yge f (k + 1) := Nat.succ_le_of_lt hklt
        obtain ⟨M, hM⟩ := hGdev (f x) hfy (Yge f (k + 1)) (isOpen_Yge hfOpen hfin (k + 1)) hyge
        have hsub : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
            (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} ⊆
            (fun H : Set Y ↦ sheet k U i ∩ f ⁻¹' H) ''
              ⋃ m : Fin M, {H ∈ G m.val | f x ∈ H} := by
          rintro V ⟨m, H, hHG, _, ⟨z, hzH, hzk⟩, rfl, ⟨_, hfxH⟩, _⟩
          have hmlt : m < M := by
            by_contra hge
            have hHsub : H ⊆ Yge f (k + 1) := hM m (Nat.le_of_not_lt hge) H hHG hfxH
            have hzge : k + 1 ≤ (f ⁻¹' {z}).ncard := hHsub hzH
            have hzeq : (f ⁻¹' {z}).ncard = k := hzk
            omega
          exact ⟨H, mem_iUnion.mpr ⟨⟨m, hmlt⟩, hHG, hfxH⟩, rfl⟩
        exact ((finite_iUnion fun m : Fin M ↦ hGpf m.val (f x) hfy).image _).subset hsub
    have hBigFin : (⋃ k : Fin (k₀ + 1),
        ⋃ U ∈ {U : ↥(sheetFam f G k.val) | f x ∈ U.val},
          ⋃ i : Fin k.val,
            {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k.val).Nonempty ∧ V = sheet k.val U i ∩ f ⁻¹' H ∧
              x ∈ V ∧ ¬ V ⊆ UX}).Finite := by
      refine finite_iUnion fun k ↦ ?_
      have hUfin : {U : ↥(sheetFam f G k.val) | f x ∈ U.val}.Finite := by
        have hpf := sheetFam_pointFinite hf hfOpen hfClosed hfin hGopen hGcov hGpf hGdev k.val hfy
        exact (hpf.preimage Subtype.val_injective.injOn).subset fun U hU ↦ ⟨U.property, hU⟩
      refine hUfin.biUnion fun U hfxU ↦ finite_iUnion fun i ↦ ?_
      exact hKfin k.val (Nat.le_of_lt_succ k.isLt) U hfxU i
    refine hBigFin.subset ?_
    rintro V ⟨hVBX, hxV, hnotSub⟩
    rcases hVBX with ⟨z, hzo, rfl⟩ | ⟨k, U, i, m, H, hHG, hHU, hHY, rfl⟩
    · exact absurd (hxV ▸ hzo) hxIso
    · have hfxU : f x ∈ U.val := hHU hxV.2
      obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
      have hkLe : k ≤ k₀ := (mem_sheetLayer.mp hUn).2.2.1.subset_Yge hfin hfxU
      refine mem_iUnion.mpr ⟨⟨k, Nat.lt_succ_of_le hkLe⟩,
        mem_iUnion₂.mpr ⟨U, hfxU, mem_iUnion.mpr ⟨i, m, H, hHG, hHU, hHY, rfl, hxV, hnotSub⟩⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4652

end
end _Consolidated_003

-- Source: TbeOp4707.lean
section _Consolidated_004

/-!
# `{L₁, L₂}-wid = S-wid` for two ordinary ANR-compacta

Problem TBE-OP-4707 (Fedorchuk, Question 3.5) asks: if `L₁` and `L₂` are ordinary
ANR-compacta, that is `Lᵢ-wid = S-wid`, is `{L₁, L₂}-wid = S-wid`? With the notions as defined in
the library (a sequence of partial maps is inessential when each map extends over an open set
and these open sets cover the space), the answer is yes.

A `{L₁, L₂}`-wid space is `L₁`-wid (colour every map with `L₁`), hence S-wid. Conversely, let `X`
be S-wid, so `L₁`-wid and `L₂`-wid. Given a sequence of partial maps, each into `L₁` or `L₂`, one
of the two colours occurs infinitely often; the subsequence of maps of that colour has a finite
inessential subsequence, which is also a finite inessential subsequence of the whole sequence.
More generally `classLWid_of_forall` shows that a normal `T₁` space is `ℒ`-wid for a finite family
`ℒ` as soon as it is `L`-wid for each member.

## References and sources

* V. V. Fedorchuk, "Questions on dimensions modulo simplicial complexes. II.
  Infinite-dimensional spaces", *Questions Answers Gen. Topology* 28 (2010), 27–53,
  Question 3.5, Definition 3.1, Theorem 2.15 and Proposition 2.25 (read). Fedorchuk defines
  inessentiality through maps into cones and joins (Definitions 2.9–2.11); the library's
  formulation is the one described above, and the equivalence of the two formulations was not
  checked here. In Fedorchuk's setting the answer also follows from
  Theorem 2.15 (`S-wid ⊂ ℒ-wid` for every class `ℒ`) and Proposition 2.25 (a larger class gives
  a smaller `ℒ-wid`) of the same paper. The answer is elementary for the question as printed.

The pigeonhole argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4707

open TopologyByExample.OpenProblems.QagtPartQ1

variable {ι : Type} (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))

/-- Transport along an equality of indices preserves continuity. -/
theorem continuous_cast {i j : ι} (h : i = j) {A : Type} [TopologicalSpace A] (φ : A → L i)
    (hφ : @Continuous A (L i) _ (tL i) φ) :
    @Continuous A (L j) _ (tL j) (fun a => cast (congrArg L h) (φ a)) := by
  subst h
  exact hφ

/-- A normal `T₁` space that is `L`-wid for each member of a finite family `ℒ` is `ℒ`-wid. -/
theorem classLWid_of_forall [Finite ι] (X : Type) [TopologicalSpace X] [NormalSpace X]
    [T1Space X] (h : ∀ i, @IsLWid (L i) (tL i) X _) : IsClassLWid L tL X := by
  refine ⟨inferInstance, inferInstance, fun c F f hf => ?_⟩
  obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber c
  have hinf : {n | c n = i}.Infinite := Set.infinite_coe_iff.1 hi
  set e := Nat.nth fun n => c n = i
  have he : ∀ m, c (e m) = i := fun m => Nat.nth_mem_of_infinite hinf m
  obtain ⟨k, idx, hidx, U, hU, hcov, hg⟩ := (h i).2.2 (fun m => F (e m))
    (fun m x => cast (congrArg L (he m)) (f (e m) x))
    (fun m => ⟨(hf (e m)).1, continuous_cast L tL (he m) _ (hf (e m)).2⟩)
  refine ⟨k, e ∘ idx, (Nat.nth_injective hinf).comp hidx, U, hU, hcov, fun j => ?_⟩
  obtain ⟨g, hgc, hgf⟩ := hg j
  refine ⟨fun u => cast (congrArg L (he (idx j))).symm (g u),
    continuous_cast L tL (he (idx j)).symm _ hgc, fun x hx hu => ?_⟩
  simp only [hgf x hx hu, cast_cast, cast_eq, Function.comp]

/-- The answer to Fedorchuk's question is positive. -/
theorem proved : QagtPartQ1.FedorchukPairOfOrdinaryANRsHasSWid := by
  intro L₁ L₂ X t₁ t₂ _ _ _ o₁ o₂
  constructor
  · intro hC
    exact (o₁ X).1 ⟨hC.1, hC.2.1, fun F f hf => hC.2.2 (fun _ => true) F f hf⟩
  · intro hS
    have : NormalSpace X := hS.1
    have : T1Space X := hS.2.1
    refine classLWid_of_forall _ _ X ?_
    rintro (_ | _)
    · exact (o₂ X).2 hS
    · exact (o₁ X).2 hS

end TopologyByExample.OpenProblems.Solutions.TbeOp4707

end
end _Consolidated_004

-- Source: TbeOp4806.lean
section _Consolidated_005

/-!
# TBE-OP-4806: `α`-closed subspaces of `αα`-paracompact spaces are `αα`-paracompact

We prove `QagtPartQ1.AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact` (Al-Zoubi, QAGT 28(1),
Question 3.10, p. 7): every `α`-closed subspace `A` of an `αα`-paracompact space `X` is
`αα`-paracompact.

## Proof

1. If `A` is `α`-closed in `X` and `U` is `α`-open in the subspace `A`, then `U ∪ Aᶜ` is `α`-open
   in `X`.
2. Given an `α`-open cover `𝒰` of a nonempty `α`-closed subspace `A`, the family
   `{U ∪ Aᶜ | U ∈ 𝒰}` is an `α`-open cover of `X`, so it has a locally finite `α`-open refinement
   `𝒱` in `X`.
3. Choosing for each `V ∈ 𝒱` a set `U_V ∈ 𝒰` with `V ⊆ U_V ∪ Aᶜ`, the family of sets
   `Q V = U_V ∩ (Subtype.val ⁻¹' interior (closure (interior V)))` is an `α`-open refinement of `𝒰`
   (as the intersection of an `α`-open set and an open set in `A` is `α`-open in `A`), covers `A`
   (since `V ⊆ interior (closure (interior V))`), and is locally finite in `A` (since any open set
   in `X` meeting `interior (closure (interior V))` meets `V`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4806

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1
open Set Filter Topology

/-- The intersection of an `α`-open set and an open set is `α`-open. -/
lemma isAlphaOpen_inter_open {Y : Type} [TopologicalSpace Y] {U O : Set Y}
    (hU : IsAlphaOpen U) (hO : IsOpen O) : IsAlphaOpen (U ∩ O) := by
  intro y ⟨hyU, hyO⟩
  have h1 : y ∈ interior (closure (interior U)) ∩ O := ⟨hU hyU, hyO⟩
  rw [← hO.interior_eq, ← interior_inter] at h1
  refine interior_mono ?_ h1
  intro z ⟨hzcl, hzO⟩
  have h2 : z ∈ closure (interior U ∩ O) := by
    rw [mem_closure_iff]
    intro W hWo hzW
    obtain ⟨w, hw, hwInt⟩ := mem_closure_iff.mp hzcl (W ∩ O) (hWo.inter hO) ⟨hzW, hzO⟩
    exact ⟨w, hw.1, hwInt, hw.2⟩
  have h3 : interior U ∩ O = interior (U ∩ O) := by
    rw [interior_inter, hO.interior_eq]
  rwa [← h3]

/-- If `A` is `α`-closed in `X` and `U` is `α`-open in `↥A`, then `Subtype.val '' U ∪ Aᶜ` is
`α`-open in `X`. -/
lemma isAlphaOpen_union_compl {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsAlphaClosed A) {U : Set ↥A} (hU : IsAlphaOpen U) :
    IsAlphaOpen ((Subtype.val '' U) ∪ Aᶜ) := by
  let U' : Set X := (Subtype.val '' U) ∪ Aᶜ
  intro x hx
  rcases hx with ⟨a, haU, rfl⟩ | hxAc
  · have ha : a ∈ interior (closure (interior U)) := hU haU
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.mp (isOpen_interior (s := closure (interior U)))
    have haW : a.val ∈ W := by
      have : a ∈ Subtype.val ⁻¹' W := hWpre ▸ ha
      exact this
    have hWsub : W ⊆ closure (interior U') := by
      intro y hyW
      rw [mem_closure_iff]
      intro O hOo hyO
      let O' : Set X := O ∩ W
      have hO'o : IsOpen O' := hOo.inter hWo
      have hyO' : y ∈ O' := ⟨hyO, hyW⟩
      by_cases hhit : (O' ∩ interior Aᶜ).Nonempty
      · obtain ⟨z, hzO', hzInt⟩ := hhit
        exact ⟨z, hzO'.1, interior_mono subset_union_right hzInt⟩
      · rw [not_nonempty_iff_eq_empty] at hhit
        have hO'subA : O' ⊆ A := by
          intro z hzO'
          by_contra hzAc
          have hzcl : z ∈ closure (interior Aᶜ) := interior_subset (hA hzAc)
          obtain ⟨w, hwO', hwInt⟩ := mem_closure_iff.mp hzcl O' hO'o hzO'
          have : w ∈ O' ∩ interior Aᶜ := ⟨hwO', hwInt⟩
          rw [hhit] at this
          exact this
        let y' : ↥A := ⟨y, hO'subA hyO'⟩
        have hy'cl : y' ∈ closure (interior U) := by
          have : y' ∈ Subtype.val ⁻¹' W := hyW
          rw [hWpre] at this
          exact interior_subset this
        have hpreO'o : IsOpen (Subtype.val ⁻¹' O' : Set ↥A) := hO'o.preimage continuous_subtypeVal
        obtain ⟨b, hbO', hbInt⟩ := mem_closure_iff.mp hy'cl _ hpreO'o hyO'
        obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.mp (isOpen_interior (s := U))
        have hbG : b.val ∈ G := by
          have : b ∈ Subtype.val ⁻¹' G := hGpre ▸ hbInt
          exact this
        have hOGsub : O' ∩ G ⊆ U' := by
          intro z ⟨hzO', hzG⟩
          left
          refine ⟨⟨z, hO'subA hzO'⟩, ?_, rfl⟩
          have hzpre : (⟨z, hO'subA hzO'⟩ : ↥A) ∈ Subtype.val ⁻¹' G := hzG
          rw [hGpre] at hzpre
          exact interior_subset hzpre
        exact ⟨b.val, hbO'.1,
          interior_maximal hOGsub (hO'o.inter hGo) ⟨hbO', hbG⟩⟩
    exact interior_maximal hWsub hWo haW
  · exact interior_mono (closure_mono (interior_mono subset_union_right)) (hA hxAc)

/-- **TBE-OP-4806** holds: every `α`-closed subspace of an `αα`-paracompact space is
`αα`-paracompact. -/
theorem proved : QagtPartQ1.AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact := by
  intro X _ A hX hA 𝒰 h𝒰o h𝒰cov
  by_cases hAne : A.Nonempty
  · have h𝒰ne : 𝒰.Nonempty := by
      obtain ⟨x, hxA⟩ := hAne
      have hmem : (⟨x, hxA⟩ : ↥A) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
      obtain ⟨U, hU𝒰, _⟩ := hmem
      exact ⟨U, hU𝒰⟩
    let ext : Set ↥A → Set X := fun U ↦ (Subtype.val '' U) ∪ Aᶜ
    let 𝒰' : Set (Set X) := ext '' 𝒰
    have h𝒰'o : ∀ W ∈ 𝒰', IsAlphaOpen W := by
      rintro _ ⟨U, hU𝒰, rfl⟩
      exact isAlphaOpen_union_compl hA (h𝒰o U hU𝒰)
    have h𝒰'cov : ⋃₀ 𝒰' = univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hxA : x ∈ A
      · have hmem : (⟨x, hxA⟩ : ↥A) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
        obtain ⟨U, hU𝒰, hxU⟩ := hmem
        exact ⟨ext U, ⟨U, hU𝒰, rfl⟩, Or.inl ⟨⟨x, hxA⟩, hxU, rfl⟩⟩
      · obtain ⟨U₀, hU₀𝒰⟩ := h𝒰ne
        exact ⟨ext U₀, ⟨U₀, hU₀𝒰, rfl⟩, Or.inr hxA⟩
    obtain ⟨𝒱, h𝒱ref, h𝒱cov, h𝒱lf⟩ := hX 𝒰' h𝒰'o h𝒰'cov
    have hchoose : ∀ V : 𝒱, ∃ U ∈ 𝒰, V.val ⊆ ext U := fun V ↦ by
      obtain ⟨_, ⟨U, hU𝒰, rfl⟩, hVU⟩ := (h𝒱ref V.val V.property).2
      exact ⟨U, hU𝒰, hVU⟩
    choose U_of hU_of_mem hU_of_sub using hchoose
    let Q : 𝒱 → Set ↥A := fun V ↦
      U_of V ∩ (Subtype.val ⁻¹' interior (closure (interior V.val)))
    let 𝒲 : Set (Set ↥A) := range Q
    refine ⟨𝒲, ?_, ?_, ?_⟩
    · rintro _ ⟨V, rfl⟩
      refine ⟨isAlphaOpen_inter_open (h𝒰o (U_of V) (hU_of_mem V))
        (isOpen_interior.preimage continuous_subtypeVal),
        U_of V, hU_of_mem V, inter_subset_left⟩
    · ext a
      simp only [mem_sUnion, mem_univ, iff_true]
      have haV : a.val ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
      obtain ⟨V, hV𝒱, haVmem⟩ := haV
      refine ⟨Q ⟨V, hV𝒱⟩, ⟨⟨V, hV𝒱⟩, rfl⟩, ?_, ?_⟩
      · rcases hU_of_sub ⟨V, hV𝒱⟩ haVmem with ⟨b, hbU, hba⟩ | haAc
        · have hab : b = a := Subtype.ext hba
          exact hab ▸ hbU
        · exact False.elim (haAc a.property)
      · exact (h𝒱ref V hV𝒱).1 haVmem
    · intro a
      obtain ⟨O, hOnhds, hOfin⟩ := h𝒱lf a.val
      obtain ⟨O₀, hO₀sub, hO₀o, haO₀⟩ := mem_nhds_iff.mp hOnhds
      refine ⟨Subtype.val ⁻¹' O₀, (hO₀o.preimage continuous_subtypeVal).mem_nhds haO₀, ?_⟩
      choose rep hrep using fun W : 𝒲 ↦ W.property
      have hrep_inj : Function.Injective rep := fun W₁ W₂ h ↦
        Subtype.ext (by rw [← hrep W₁, ← hrep W₂, h])
      have hsub : rep '' {W : 𝒲 | (W.val ∩ (Subtype.val ⁻¹' O₀)).Nonempty} ⊆
          {V : 𝒱 | (V.val ∩ O).Nonempty} := by
        rintro _ ⟨W, ⟨b, hbW, hbO₀⟩, rfl⟩
        rw [← hrep W] at hbW
        have hbcl : b.val ∈ closure (interior (rep W).val) := interior_subset hbW.2
        obtain ⟨z, hzO₀, hzInt⟩ := mem_closure_iff.mp hbcl O₀ hO₀o hbO₀
        exact ⟨z, interior_subset hzInt, hO₀sub hzO₀⟩
      exact (hOfin.subset hsub).of_finite_image hrep_inj.injOn
  · refine ⟨∅, fun _ h ↦ False.elim h, ?_, ?_⟩
    · ext a
      exact False.elim (hAne ⟨a.val, a.property⟩)
    · intro a
      exact False.elim (hAne ⟨a.val, a.property⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4806

end
end _Consolidated_005

-- Source: FedorchukDim/Correction.lean
section _Consolidated_006

/-!
# Correcting a map through a homotopy domination on its given domain

Let `L₁` be an ANR-compactum, and let `u : L₁ → L₂`, `v : L₂ → L₁` and a homotopy `H` from
`v ∘ u` to the identity of `L₁` be given. Let `X` be a normal space, `A ⊆ X` closed, `W ⊆ X` any
subset containing `A`, `f : A → L₁` continuous and `g : W → L₂` continuous with `g = u ∘ f` on `A`.
Then (`exists_correction`) there is a continuous `k : W → L₁` with `k = f` on `A`.

The proof does not use any normality of `W`, only that of `X`. Extend `f` to an open neighbourhood
of `A` through the cube `ℕ → ℝ` (`AnrExtend`), compare `v ∘ g` with this extension along the
straight segment in the cube followed by the homotopy `H`, and cut the resulting homotopy off with
an Urysohn function of `X` that equals `1` on `A` and vanishes outside a neighbourhood on which the
segment stays inside the neighbourhood retract of `L₁`.

This is the key step in the solution of V. V. Fedorchuk's Questions 8.3 and 8.5 of *Questions on
dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 1–25 (whose Proposition 8.4 treats hereditarily normal spaces), and Question
3.3 of *III. Transfinite dimensions*, same volume, 109–132 (Proposition 3.4 there). The
correction-on-the-given-domain argument was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and was checked by the agents and by Lean. It is not claimed
to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- **Correction lemma.** Let `H` be a homotopy from `v ∘ u` to the identity of the ANR-compactum
`L₁`. If `X` is normal, `A ⊆ W ⊆ X` with `A` closed, `f : A → L₁` is continuous and `g : W → L₂` is
continuous with `g = u ∘ f` on `A`, then some continuous `k : W → L₁` agrees with `f` on `A`. -/
theorem exists_correction {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) {u : L₁ → L₂} {v : L₂ → L₁} {H : L₁ × unitInterval → L₁}
    (hv : Continuous v) (hH : Continuous H)
    (hH0 : ∀ x, H (x, 0) = v (u x)) (hH1 : ∀ x, H (x, 1) = x)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {A W : Set X} (hA : IsClosed A)
    (hAW : A ⊆ W) (f : A → L₁) (hf : Continuous f) (g : W → L₂) (hg : Continuous g)
    (hgf : ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), g ⟨x, hw⟩ = u (f ⟨x, hx⟩)) :
    ∃ k : W → L₁, Continuous k ∧
      ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), k ⟨x, hw⟩ = f ⟨x, hx⟩ := by
  obtain ⟨e, he, O, hO, hsub, r, hr, hre⟩ := exists_retraction_total hL₁
  obtain ⟨q, hq, hqA⟩ := exists_tietze hA (e ∘ f) (he.comp hf)
  -- the two maps to compare on `W`
  let b : W → L₁ := fun w => v (g w)
  have hb : Continuous b := hv.comp hg
  let hh : W → L₁ := fun w => r (q w)
  let OW : Set W := {w | q w ∈ O}
  have hOW : IsOpen OW := hO.preimage (hq.comp continuous_subtypeVal)
  have hhOn : ContinuousOn hh OW :=
    hr.comp (hq.comp continuous_subtypeVal).continuousOn fun _ hw => hw
  have hhA : ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), hh ⟨x, hw⟩ = f ⟨x, hx⟩ := by
    intro x hx _
    change r (q x) = _
    rw [show q x = e (f ⟨x, hx⟩) from hqA ⟨x, hx⟩, hre]
  have hqO : ∀ x ∈ A, q x ∈ O := fun x hx => by
    rw [show q x = e (f ⟨x, hx⟩) from hqA ⟨x, hx⟩]
    exact hsub (mem_range_self _)
  -- the set where the straight segment stays in `O`
  let Gs : Set ((ℕ → ℝ) × (ℕ → ℝ)) :=
    {p | ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • p.1 + s • p.2 ∈ O}
  let pr : W → (ℕ → ℝ) × (ℕ → ℝ) := fun w => (e (b w), e (H (hh w, 0)))
  have hprOn : ContinuousOn pr OW :=
    (he.comp hb).continuousOn.prodMk
      ((he.comp hH).comp_continuousOn (hhOn.prodMk continuousOn_const))
  let D : Set W := OW ∩ pr ⁻¹' Gs
  have hD : IsOpen D := hprOn.isOpen_inter_preimage hOW (isOpen_segmentSet hO)
  obtain ⟨N, hN, hND⟩ := isOpen_induced_iff.mp hD
  have hAN : A ⊆ N := by
    intro x hx
    have hw : (⟨x, hAW hx⟩ : W) ∈ D := by
      refine ⟨hqO x hx, ?_⟩
      change ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • e (b _) + s • e (H (hh _, 0)) ∈ O
      have hbx : b ⟨x, hAW hx⟩ = H (hh ⟨x, hAW hx⟩, 0) := by
        rw [hH0, hhA x hx]
        exact congrArg v (hgf x hx _)
      rw [hbx]
      exact mem_segmentSet_self (hsub (mem_range_self _))
    rw [← hND] at hw
    exact hw
  obtain ⟨U₁, hU₁, hAU₁, hU₁N⟩ := normal_exists_closure_subset hA hN hAN
  obtain ⟨lam, hlam0, hlam1, -⟩ := exists_continuous_zero_one_of_isClosed hU₁.isClosed_compl hA
    (disjoint_compl_left_iff_subset.mpr hAU₁)
  -- the cut-off parameters
  let s : W → ℝ := fun w => (projIcc (0 : ℝ) 1 zero_le_one (2 * lam w) : ℝ)
  let σ : W → unitInterval := fun w => projIcc (0 : ℝ) 1 zero_le_one (2 * lam w - 1)
  have hs : Continuous s := continuous_subtypeVal.comp
    (continuous_projIcc.comp (continuous_const.mul (lam.continuous.comp continuous_subtypeVal)))
  have hσ : Continuous σ := continuous_projIcc.comp
    ((continuous_const.mul (lam.continuous.comp continuous_subtypeVal)).sub continuous_const)
  let P : W → (ℕ → ℝ) := fun w => (1 - s w) • e (b w) + s w • e (H (hh w, σ w))
  let k : W → L₁ := fun w => r (P w)
  have hPO : ∀ w ∈ D, P w ∈ O := by
    rintro w ⟨-, hwG⟩
    by_cases hle : 2 * lam w - 1 ≤ 0
    · have hσ0 : σ w = 0 := by
        simp only [σ, projIcc_of_le_left _ hle]
        rfl
      change (1 - s w) • e (b w) + s w • e (H (hh w, σ w)) ∈ O
      rw [hσ0]
      exact hwG (s w) (projIcc (0 : ℝ) 1 zero_le_one (2 * lam w)).property
    · have hs1 : s w = 1 := by
        simp only [s, projIcc_of_right_le _ (by linarith : (1 : ℝ) ≤ 2 * lam w)]
      change (1 - s w) • e (b w) + s w • e (H (hh w, σ w)) ∈ O
      rw [hs1, sub_self, zero_smul, zero_add, one_smul]
      exact hsub (mem_range_self _)
  refine ⟨k, continuous_iff_continuousAt.mpr fun w => ?_, ?_⟩
  · by_cases hwc : (w : X) ∈ closure U₁
    · have hwD : w ∈ D := by
        rw [← hND]
        exact hU₁N hwc
      have hhw : ContinuousAt hh w := hhOn.continuousAt (hOW.mem_nhds hwD.1)
      have hPw : ContinuousAt P w := by
        refine ((continuous_const.sub hs).continuousAt.smul (he.comp hb).continuousAt).add
          (hs.continuousAt.smul ?_)
        exact he.continuousAt.comp (hH.continuousAt.comp (hhw.prodMk hσ.continuousAt))
      exact (hr.continuousAt (hO.mem_nhds (hPO w hwD))).comp hPw
    · have hT : IsOpen {w : W | (w : X) ∉ closure U₁} :=
        isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
      refine hb.continuousAt.congr (Filter.eventually_of_mem (hT.mem_nhds hwc) ?_)
      intro w' hw'
      have hl : lam w' = 0 := hlam0 fun h => hw' (subset_closure h)
      have hs0 : s w' = 0 := by
        simp only [s, hl, mul_zero, projIcc_left]
      change b w' = r ((1 - s w') • e (b w') + s w' • e (H (hh w', σ w')))
      rw [hs0, sub_zero, one_smul, zero_smul, add_zero, hre]
  · intro x hx hw
    have hl : lam x = 1 := hlam1 hx
    have hs1 : s ⟨x, hw⟩ = 1 := by
      simp only [s, hl]
      rw [projIcc_of_right_le _ (by norm_num : (1 : ℝ) ≤ 2 * 1)]
    have hσ1 : σ ⟨x, hw⟩ = 1 := by
      simp only [σ, hl]
      rw [projIcc_of_right_le _ (by norm_num : (1 : ℝ) ≤ 2 * 1 - 1)]
      rfl
    change r ((1 - s ⟨x, hw⟩) • e (b _) + s ⟨x, hw⟩ • e (H (hh _, σ ⟨x, hw⟩))) = _
    rw [hs1, hσ1, sub_self, zero_smul, zero_add, one_smul, hH1, hre, hhA x hx hw]

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_006

-- Source: TbeOp4712.lean
section _Consolidated_007

/-!
# TBE-OP-4712: weakly infinite-dimensional spaces are `𝒦`-weakly infinite-dimensional

We prove `QagtPartQ1.FedorchukWidSubsetKWid`, recorded from V. V. Fedorchuk, *Questions on
dimensions modulo simplicial complexes. II. Infinite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 27–53, Question 2.1 (the source was read): is every weakly
infinite-dimensional space `𝒦`-weakly infinite-dimensional?

In the source `𝒦` is a class of finite simplicial complexes, and `X` is `𝒦`-wid when every
infinite sequence of complexes from `𝒦` is inessential in `X` (Definitions 2.6 and 2.7 there).
The catalogue statement fixes one complex `K` for all stages. We prove the general form
`inessential_of_isWeaklyInfiniteDimensional`: in a weakly infinite-dimensional normal space every
infinite sequence of finite simplicial complexes is inessential. This answers the question for
every class of complexes, and `proved` is its case of a constant sequence.

Fix a vertex `vₙ` of the `n`-th complex; every non-face contains a vertex other than `vₙ`. At
stage `n`, swell the closed family `F n` to an open family `O n` with the same empty non-face
intersections (`TbeOp1242.exists_open_swelling`). Weak infinite-dimensionality applied to the
pairs `Aₙ = ⋃ i, F n i` and `Bₙ = (⋃ i, O n i)ᶜ` gives disjoint open `Gₙ ⊇ Aₙ`, `Hₙ ⊇ Bₙ` with
`⋃ n, (Gₙ ∪ Hₙ) = X`. Put `U n i = Gₙ ∩ O n i` for `i ≠ vₙ` and `U n vₙ = (Gₙ ∩ O n vₙ) ∪ Hₙ`:
the vertex `vₙ` absorbs `Hₙ`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. It is short and elementary; no published source
recording it was found, it is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4712

open TopologyByExample.OpenProblems.QagtPartQ1

/-- In a weakly infinite-dimensional normal space, every infinite sequence `(Kₙ)` of finite
simplicial complexes is inessential (Fedorchuk's Definition 2.6 in part II): for closed families
`F n` whose nerves lie in `Kₙ` there are open enlargements `U n` whose nerves lie in `Kₙ`, with
`⋃ n, ⋃ i, U n i` the whole space. -/
theorem inessential_of_isWeaklyInfiniteDimensional {m : ℕ → ℕ}
    {K : ∀ n, Set (Finset (Fin (m n)))} (hK : ∀ n, IsSimplicialComplex (m n) (K n))
    {X : Type} [TopologicalSpace X] [NormalSpace X] (hW : IsWeaklyInfiniteDimensional X)
    (F : ∀ n, Fin (m n) → Set X)
    (hF : ∀ n, (∀ i, IsClosed (F n i)) ∧ ∀ s : Finset (Fin (m n)), s ∉ K n →
      (⋂ i ∈ s, F n i) = ∅) :
    ∃ U : ∀ n, Fin (m n) → Set X,
      (∀ n, (∀ i, IsOpen (U n i) ∧ F n i ⊆ U n i) ∧
        ∀ s : Finset (Fin (m n)), s ∉ K n → (⋂ i ∈ s, U n i) = ∅) ∧
      ⋃ n, ⋃ i, U n i = univ := by
  classical
  let v : ∀ n, Fin (m n) := fun n ↦ ⟨0, (hK n).1⟩
  have hv : ∀ n, ∀ s : Finset (Fin (m n)), s ∉ K n → ∃ i ∈ s, i ≠ v n := by
    intro n s hs
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hs ((hK n).2.2 _ ((hK n).2.1 (v n)) s fun i hi ↦ Finset.mem_singleton.2 (h i hi))
  have swell : ∀ n, ∃ O : Fin (m n) → Set X, (∀ i, IsOpen (O i) ∧ F n i ⊆ O i) ∧
      ∀ s : Finset (Fin (m n)), s ∉ K n → (⋂ i ∈ s, O i) = ∅ := by
    intro n
    obtain ⟨O, hOo, hFO, -, hOn⟩ := TbeOp1242.exists_open_swelling (F n) (fun _ ↦ univ)
      (hF n).1 (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
    refine ⟨O, fun i ↦ ⟨hOo i, hFO i⟩, fun s hs ↦ ?_⟩
    exact eq_empty_of_subset (iInter₂_mono fun i _ ↦ subset_closure) (hOn s ((hF n).2 s hs))
  choose O hO hOK using swell
  unfold IsWeaklyInfiniteDimensional at hW
  obtain ⟨G, H, hGH, hcov⟩ := hW (fun n ↦ ⋃ i, F n i) (fun n ↦ (⋃ i, O n i)ᶜ) fun n ↦
    ⟨isClosed_iUnion_of_finite fun i ↦ (hF n).1 i,
      (isOpen_iUnion fun i ↦ (hO n i).1).isClosed_compl,
      disjoint_compl_right_iff_subset.2 (iUnion_mono fun i ↦ (hO n i).2)⟩
  have hFG : ∀ n i, F n i ⊆ G n := fun n i ↦
    (subset_iUnion (F n) i).trans (hGH n).2.2.2.1
  refine ⟨fun n i ↦ if i = v n then (G n ∩ O n i) ∪ H n else G n ∩ O n i,
    fun n ↦ ⟨fun i ↦ ⟨?_, ?_⟩, fun s hs ↦ ?_⟩, ?_⟩
  · have hGO : IsOpen (G n ∩ O n i) := (hGH n).1.inter (hO n i).1
    dsimp only
    split_ifs
    exacts [hGO.union (hGH n).2.1, hGO]
  · have hsub : F n i ⊆ G n ∩ O n i := subset_inter (hFG n i) (hO n i).2
    dsimp only
    split_ifs
    exacts [hsub.trans subset_union_left, hsub]
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hxs : ∀ i ∈ s, x ∈ if i = v n then (G n ∩ O n i) ∪ H n else G n ∩ O n i :=
      fun i hi ↦ mem_iInter₂.1 hx i hi
    by_cases hxH : x ∈ H n
    · obtain ⟨j, hj, hjv⟩ := hv n s hs
      have hxj := hxs j hj
      simp only [hjv, ↓reduceIte] at hxj
      exact (hGH n).2.2.1.le_bot ⟨hxj.1, hxH⟩
    · have hxO : x ∈ ⋂ i ∈ s, O n i := by
        refine mem_iInter₂.2 fun i hi ↦ ?_
        have hxi := hxs i hi
        split_ifs at hxi
        · exact (hxi.resolve_right hxH).2
        · exact hxi.2
      rw [hOK n s hs] at hxO
      exact hxO
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∉ ⋂ n, (G n ∪ H n)ᶜ := by rw [hcov]; exact notMem_empty x
    simp only [mem_iInter, mem_compl_iff, not_forall, not_not] at hx
    obtain ⟨n, hxn⟩ := hx
    refine mem_iUnion.2 ⟨n, ?_⟩
    rcases hxn with hxG | hxH
    · have hxB : x ∉ (⋃ i, O n i)ᶜ := fun hB ↦
        (hGH n).2.2.1.le_bot ⟨hxG, (hGH n).2.2.2.2 hB⟩
      rw [notMem_compl_iff] at hxB
      obtain ⟨i, hi⟩ := mem_iUnion.1 hxB
      refine mem_iUnion.2 ⟨i, ?_⟩
      dsimp only
      split_ifs
      exacts [Or.inl ⟨hxG, hi⟩, ⟨hxG, hi⟩]
    · exact mem_iUnion.2 ⟨v n, by simp only [↓reduceIte, mem_union, mem_inter_iff, hxH, or_true]⟩

/-- **TBE-OP-4712.** Every weakly infinite-dimensional normal `T₁` space is `K`-weakly
infinite-dimensional for every finite simplicial complex `K`. -/
theorem proved : FedorchukWidSubsetKWid := by
  intro m K X _ hK hN hT hW
  exact ⟨hN, hT, fun F hF ↦
    inessential_of_isWeaklyInfiniteDimensional (m := fun _ ↦ m) (K := fun _ ↦ K)
      (fun _ ↦ hK) hW F hF⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4712

end
end _Consolidated_007

-- Source: TbeOp4512.lean
section _Consolidated_008

/-!
# TBE-OP-4512: games of length `ω₁` on metrizable spaces

We prove `proved : FedorchukMetricSelectiveGameLengthLeOmegaOne`. The strategy built here wins
the game of length `ω₁` on every metrizable space for every family of open covers; neither the
refinement-closure hypothesis nor the existence of a winning strategy of some length is used.

At countably many scales take locally finite families of bumps subordinate to balls.
Cut all the bumps at a common threshold. At each point there are only countably many
exceptional positive thresholds and the atoms of finitely many scales shrink to the point.
This supplies a winning strategy lasting at most the first uncountable ordinal.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter TopologicalSpace Topology Function Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4512

private abbrev Stage := (Ordinal.omega 1 : Ordinal.{0}).ToType

private theorem stage_card : Cardinal.mk Stage = Cardinal.aleph 1 := by
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private instance : Uncountable Stage := Cardinal.aleph0_lt_mk_iff.mp (by
  rw [stage_card]
  exact Cardinal.aleph0_lt_aleph_one)

private def threshold : Stage ↪ Ioo (0 : ℝ) 1 :=
  Classical.choice ((Cardinal.le_def _ _).mp (by
    rw [stage_card, Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.aleph_one_le_continuum))

private def labels {X : Type} [TopologicalSpace X] (f : BumpCovering X X) (t : ℝ) (x : X) :
    Set X := {i | t < f i x}

private theorem labels_near {X : Type} [TopologicalSpace X] (f : BumpCovering X X)
    {t : ℝ} (ht : 0 < t) (x : X) (hx : ∀ i, f i x ≠ t) :
    ∀ᶠ y in 𝓝 x, labels f t y = labels f t x := by
  obtain ⟨U, hU, hfin⟩ := f.locallyFinite x
  let J := {i | (support (f i) ∩ U).Nonempty}
  have hnear (i : X) : ∀ᶠ y in 𝓝 x, t < f i y ↔ t < f i x := by
    rcases lt_or_gt_of_ne (hx i) with hl | hr
    · filter_upwards [(isOpen_lt (f i).continuous continuous_const).mem_nhds hl] with y hy
      simp only [not_lt_of_gt hy, not_lt_of_gt hl]
    · filter_upwards [(isOpen_lt continuous_const (f i).continuous).mem_nhds hr] with y hy
      simp only [hy, hr]
  have hJ : ∀ᶠ y in 𝓝 x, ∀ i ∈ J, t < f i y ↔ t < f i x :=
    hfin.eventually_all.mpr fun i _ => hnear i
  filter_upwards [hU, hJ] with y hy hsign
  ext i
  by_cases hi : i ∈ J
  · exact hsign i hi
  · have he (z : X) (hz : z ∈ U) : f i z = 0 := by
      by_contra hn
      exact hi ⟨z, hn, hz⟩
    simp only [labels, mem_ofPred_eq, he y hy, ht.le.not_gt, he x (mem_of_mem_nhds hU)]

private def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

private theorem bumps_exist (X : Type) [MetricSpace X] (n : ℕ) :
    ∃ f : BumpCovering X X, f.IsSubordinate (fun x => ball x (radius n)) :=
  BumpCovering.exists_isSubordinate isClosed_univ _ (fun _ => isOpen_ball)
    (fun x _ => mem_iUnion.mpr ⟨x, mem_ball_self (radius_pos _)⟩)

private theorem fine_atoms {X : Type} [MetricSpace X] (f : ℕ → BumpCovering X X)
    (hf : ∀ n, (f n).IsSubordinate (fun x => ball x (radius n))) {t : ℝ}
    (ht : t ∈ Ioo (0 : ℝ) 1) (U : Set (Set X)) (hU : ∀ W ∈ U, IsOpen W)
    (hc : ⋃₀ U = univ) (x : X) : ∃ n, ∃ W ∈ U, cell (fun n => labels (f n) t) n x ⊆ W := by
  obtain ⟨W, hw, hx⟩ := hc.ge (mem_univ x)
  obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp (hU W hw) x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos he)
  change radius n < ε / 2 at hn
  let i := (f n).ind x (mem_univ x)
  have h1 : f n i x = 1 := (f n).ind_apply x _
  have hb (y : X) (hy : t < f n i y) : dist y i < radius n :=
    hf n i (subset_closure (show y ∈ support (f n i) from (ht.1.trans hy).ne'))
  have hix : i ∈ labels (f n) t x := by
    change t < f n i x
    rw [h1]
    exact ht.2
  refine ⟨n, W, hw, fun y hy => hε ?_⟩
  have hiy : i ∈ labels (f n) t y := by
    have he : labels (f n) t y = labels (f n) t x := hy n le_rfl
    exact he.symm ▸ hix
  have hyi := hb y hiy
  have hxi := hb x hix
  rw [dist_comm x i] at hxi
  exact (dist_triangle y i x).trans_lt (by linarith)

private theorem exists_good_stage {X : Type} [TopologicalSpace X] (f : ℕ → BumpCovering X X)
    (x : X) : ∃ j : Stage, ∀ n i, f n i x ≠ (threshold j : ℝ) := by
  let S := ⋃ n, (fun i => f n i x) '' {i | f n i x ≠ 0}
  have hc : S.Countable := countable_iUnion fun n => ((f n).point_finite x).countable.image _
  have hi : Injective (fun j => (threshold j : ℝ)) := Subtype.val_injective.comp threshold.injective
  obtain ⟨j, hj⟩ := nonempty_compl.mpr (show (fun j => (threshold j : ℝ)) ⁻¹' S ≠ univ
    from fun h => not_countable_univ (h ▸ hc.preimage hi))
  refine ⟨j, fun n i e => hj (mem_iUnion.mpr ⟨n, i, ?_, e⟩)⟩
  change f n i x ≠ 0
  exact e.symm ▸ (threshold j).property.1.ne'

private theorem metric_game (X : Type) [MetricSpace X] (A : Set (Set (Set X)))
    (ha : ∀ U ∈ A, (∀ W ∈ U, IsOpen W) ∧ ⋃₀ U = univ) :
    QagtPartQ1.TwoWinsSelectiveGame (Ordinal.omega 1) A := by
  classical
  choose f hf using bumps_exist X
  let lab (j : Stage) (n : ℕ) := labels (f n) (threshold j : ℝ)
  have move (j : Stage) (U : ↥A) := stopping_refinement (lab j) U.val
    (fine_atoms f hf (threshold j).property U.val (ha _ U.property).1 (ha _ U.property).2)
  choose V hv hd hcov using move
  let s (j : Stage) (H : {i : Stage // i ≤ j} → Set (Set X)) :=
    if h : H ⟨j, le_rfl⟩ ∈ A then V j ⟨_, h⟩ else ∅
  refine ⟨s, ?_⟩
  intro W hW
  have he (j : Stage) : s j (fun i => W i.val) = V j ⟨W j, hW j⟩ := by simp only [hW, ↓reduceDIte,
      s]
  constructor
  · intro j
    rw [he]
    exact ⟨hv j _, hd j _⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := exists_good_stage f x
    apply mem_iUnion.mpr
    refine ⟨j, ?_⟩
    rw [he]
    apply hcov
    intro n
    apply mem_interior_iff_mem_nhds.mpr
    change ∀ᶠ y in 𝓝 x, ∀ k ≤ n, lab j k y = lab j k x
    exact (finite_Iic n).eventually_all.mpr fun k _ =>
      labels_near _ (threshold j).property.1 _ (hj k)

/-- In every metrizable space Player TWO can cover all points in the first uncountably
many innings of the selective-screenability game on open covers. -/
theorem proved : QagtPartQ1.FedorchukMetricSelectiveGameLengthLeOmegaOne := by
  intro X _ A hX hA _ _
  let _ := metrizableSpaceMetric X
  exact metric_game X A hA

end TopologyByExample.OpenProblems.Solutions.TbeOp4512

end
end _Consolidated_008

-- Source: TbeOp4624/Game.lean
section _Consolidated_009

/-!
# The countable game on a sum of cubes

Each inning handles one dimension and one grid phase. The chosen open boxes depend
only on the current cover.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

open QagtPartQ1

/-- The topological sum of the finite-dimensional cubes. -/
abbrev Space := Σ n : ℕ, Cube n

private def Legal (U F : Set (Set Space)) : Prop :=
  (∀ V ∈ F, IsOpen V ∧ ∃ W ∈ U, V ⊆ W) ∧ F.PairwiseDisjoint id

private theorem play (n k : ℕ) (U : Set (Set Space)) (hu : U ∈ openCoversSizeLe 2 Space) :
    ∃ F, Legal U F ∧ ∀ x : Cube n, Avoids k x → Sigma.mk n x ∈ ⋃₀ F := by
  let inc : Cube n → Space := Sigma.mk n
  let B := (fun W => inc ⁻¹' W) '' U
  have hopen : ∀ V ∈ B, IsOpen V := by
    rintro _ ⟨W, hW, rfl⟩
    exact (hu.1 W hW).preimage continuous_sigmaMk
  have hcover : ⋃₀ B = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨W, hW, hx⟩ := mem_sUnion.mp (hu.2.1.ge (mem_univ (inc x)))
    exact mem_sUnion.mpr ⟨_, ⟨W, hW, rfl⟩, hx⟩
  obtain ⟨F, hF, hd, hs⟩ := grid_refinement k B hopen hcover
  refine ⟨(fun V => inc '' V) '' F, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨ho, _, ⟨W, hW, rfl⟩, hsub⟩ := hF V hV
    exact ⟨isOpenMap_sigmaMk V ho, W, hW, image_subset_iff.mpr hsub⟩
  · rintro _ ⟨V, hV, rfl⟩ _ ⟨W, hW, rfl⟩ hn
    exact (hd hV hW fun h => hn (h ▸ rfl)).image sigma_mk_injective.injOn
      (subset_univ _) (subset_univ _)
  · intro x hx
    obtain ⟨V, hV, hm⟩ := mem_sUnion.mp (hs x hx)
    exact mem_sUnion.mpr ⟨_, ⟨V, hV, rfl⟩, x, hm, rfl⟩

/-- TWO wins the length-ω selective-screenability game on the sum of all finite cubes. -/
theorem wins : TwoWinsSelectiveGame ω (openCoversSizeLe 2 Space) := by
  classical
  let e : (ω : Ordinal.{0}).ToType ≃ ℕ × ℕ := Classical.choice (Cardinal.eq.mp (by
    simp only [Cardinal.mk_toType, Ordinal.card_omega0, Cardinal.mk_eq_aleph0]))
  let S (i : (ω : Ordinal.{0}).ToType) (U : Set (Set Space)) :=
    if h : U ∈ openCoversSizeLe 2 Space then (play (e i).1 (e i).2 U h).choose else ∅
  have hs i U (h : U ∈ openCoversSizeLe 2 Space) : Legal U (S i U) ∧
      ∀ x : Cube (e i).1, Avoids (e i).2 x → Sigma.mk _ x ∈ ⋃₀ S i U := by
    simpa only [S, dite_eq_left h] using (play (e i).1 (e i).2 U h).choose_spec
  refine ⟨fun i history => S i (history ⟨i, le_rfl⟩), fun A hA =>
    ⟨fun i => (hs i (A i) (hA i)).1, eq_univ_of_forall ?_⟩⟩
  rintro ⟨n, x⟩
  obtain ⟨k, hk⟩ := exists_avoids x
  obtain ⟨i, hi⟩ := e.surjective (n, k)
  apply mem_iUnion.mpr
  refine ⟨i, ?_⟩
  have h := (hs i (A i) (hA i)).2
  rw [hi] at h
  exact h x hk

end TopologyByExample.OpenProblems.Solutions.TbeOp4624

end
end _Consolidated_009

-- Source: TbeOp4624/NoFinite.lean
section _Consolidated_010

/-!
# Finite families of disjoint refinements cannot cover all the cubes

The first `r` pairs of coordinate strips force partitions separating opposite faces in the
`r`-dimensional component. The intersection of these partitions gives a point missed by
all `r` refining families.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

private abbrev SumCube := Σ n : ℕ, Cube n

private def coord (k : ℕ) (x : SumCube) : ℝ :=
  if h : k < x.1 then x.2 ⟨k, h⟩ else 0

private theorem continuous_coord (k : ℕ) : Continuous (coord k) := by
  apply continuous_sigma
  intro n
  by_cases h : k < n
  · simpa [coord, h, Function.comp_def] using
      continuous_subtypeVal.comp (continuous_apply (⟨k, h⟩ : Fin n) (A := fun _ => unitInterval))
  · simpa [coord, h] using (continuous_const : Continuous (fun _ : Cube n => (0 : ℝ)))

private def leftStrip (k : ℕ) : Set SumCube := {x | coord k x < 2 / 3}
private def rightStrip (k : ℕ) : Set SumCube := {x | 1 / 3 < coord k x}

private def strips (k : ℕ) : Set (Set SumCube) := {leftStrip k, rightStrip k}

private theorem strips_cover (k : ℕ) :
    (∀ U ∈ strips k, IsOpen U) ∧ ⋃₀ strips k = univ ∧ (strips k).Finite ∧
      (strips k).ncard ≤ 2 := by
  refine ⟨?_, eq_univ_of_forall fun x => ?_, (finite_singleton _).insert _, ?_⟩
  · rintro U (rfl | h)
    · exact isOpen_lt (continuous_coord k) continuous_const
    · obtain rfl := mem_singleton_iff.mp h
      exact isOpen_lt continuous_const (continuous_coord k)
  · by_cases h : coord k x < 2 / 3
    · exact mem_sUnion.mpr ⟨leftStrip k, by simp [strips], h⟩
    · exact mem_sUnion.mpr ⟨rightStrip k, by simp [strips], by
        change 1 / 3 < coord k x
        linarith⟩
  · by_cases h : leftStrip k = rightStrip k
    · simp only [strips, h, mem_singleton_iff, insert_eq_of_mem, ncard_singleton, Nat.one_le_ofNat]
    · exact (ncard_pair h).le

private theorem separating_sides (k : ℕ) (F : Set (Set SumCube))
    (hF : ∀ V ∈ F, IsOpen V ∧ ∃ U ∈ strips k, V ⊆ U) (hd : F.PairwiseDisjoint id) :
    ∃ P Q : Set SumCube, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧
      {x | coord k x < 1 / 3} ⊆ P ∧ {x | 2 / 3 < coord k x} ⊆ Q ∧ ⋃₀ F ⊆ P ∪ Q := by
  classical
  let FL := {V ∈ F | V ⊆ leftStrip k}
  let FR := {V ∈ F | ¬ V ⊆ leftStrip k}
  let L := ⋃₀ FL
  let R := ⋃₀ FR
  have hL : IsOpen L := isOpen_sUnion fun V hV => (hF V hV.1).1
  have hR : IsOpen R := isOpen_sUnion fun V hV => (hF V hV.1).1
  have hLL : L ⊆ leftStrip k := by
    rintro x ⟨V, hV, hx⟩
    exact hV.2 hx
  have hRR : R ⊆ rightStrip k := by
    rintro x ⟨V, hV, hx⟩
    obtain ⟨U, hU, hsub⟩ := (hF V hV.1).2
    rcases (show U = leftStrip k ∨ U = rightStrip k by simpa [strips] using hU) with rfl | rfl
    · exact False.elim (hV.2 hsub)
    · exact hsub hx
  have hLR : Disjoint L R := by
    apply disjoint_left.mpr
    rintro x ⟨V, hV, hxV⟩ ⟨W, hW, hxW⟩
    exact disjoint_left.mp (hd hV.1 hW.1 (fun he => hW.2 (he ▸ hV.2))) hxV hxW
  let P := {x | coord k x < 1 / 3} ∪ L
  let Q := {x | 2 / 3 < coord k x} ∪ R
  refine ⟨P, Q, (isOpen_lt (continuous_coord k) continuous_const).union hL,
    (isOpen_lt continuous_const (continuous_coord k)).union hR, ?_,
    subset_union_left, subset_union_left, ?_⟩
  · apply disjoint_left.mpr
    intro x hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · change coord k x < 1 / 3 at hx
      change 2 / 3 < coord k x at hy
      linarith
    · exact lt_asymm (show coord k x < 1 / 3 from hx) (hRR hy)
    · exact lt_asymm (show 2 / 3 < coord k x from hy) (hLL hx)
    · exact disjoint_left.mp hLR hx hy
  · rintro x ⟨V, hV, hx⟩
    by_cases h : V ⊆ leftStrip k
    · exact .inl (.inr ⟨V, ⟨hV, h⟩, hx⟩)
    · exact .inr (.inr ⟨V, ⟨hV, h⟩, hx⟩)

/-- No finite initial sequence of disjoint refinements of the coordinate strip covers
can cover the topological sum of all finite cubes. -/
theorem not_smc : ¬ QagtPartQ1.IsSMCSpace 2 (Σ n : ℕ, Cube n) := by
  rintro ⟨_, _, h⟩
  obtain ⟨r, F, hF, hc⟩ := h strips strips_cover
  choose P Q hP hQ hd hl hr hcov using fun i : Fin r =>
    separating_sides i.val (F i) (hF i).1 (hF i).2
  let e := Sigma.mk (β := Cube) r
  let L (i : Fin r) := (e ⁻¹' (P i ∪ Q i))ᶜ
  have hpart (i : Fin r) :
      IsPartitionBetween (L i) {x | x i = 0} {x | x i = 1} := by
    refine ⟨((hP i).union (hQ i) |>.preimage continuous_sigmaMk).isClosed_compl,
      e ⁻¹' P i, e ⁻¹' Q i, (hP i).preimage continuous_sigmaMk,
      (hQ i).preimage continuous_sigmaMk, (hd i).preimage e, ?_, ?_, by simp [L]⟩
    · intro x hx
      apply hl i
      change coord i.val (e x) < 1 / 3
      have hx' : x i = 0 := hx
      simp only [coord, i.isLt, ↓reduceDIte, Fin.eta, hx', Icc.coe_zero, one_div, inv_pos,
          Nat.ofNat_pos, e]
    · intro x hx
      apply hr i
      change 2 / 3 < coord i.val (e x)
      have hx' : x i = 1 := hx
      norm_num [e, coord, i.isLt, hx']
  obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter r L hpart
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ (e x)))
  exact (mem_iInter.mp hx i) (hcov i hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp4624

end
end _Consolidated_010

-- Source: FedorchukDim/Rank.lean
section _Consolidated_011

/-!
# Monotonicity of `L-Ind` and `tr-L-Ind` under homotopy domination

If an ANR-compactum `L₁` is homotopy dominated by `L₂`, then on every normal space `X` we have
`L₁-Ind X ≤ L₂-Ind X` (`lIndLe_of_dominated`) and `tr-L₁-Ind X ≤ tr-L₂-Ind X`
(`trLIndLe_of_dominated`). The witness for `L₁` is the witness for `L₂` restricted to closed sets:
in a step for a closed set `S`, a map `f` on `S ∩ F` is pushed to `L₂`, the `L₂`-step gives an open
`U` and an extension over `S ∩ U`, and `exists_correction` turns that extension into an extension
of `f` over the same `S ∩ U`; the residual set `S \ U` is again closed.

This answers V. V. Fedorchuk's Question 8.5 of *Questions on dimensions modulo simplicial
complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010) 1–25 (whose
Proposition 8.4 treats hereditarily normal spaces), and Question 3.3 of *III. Transfinite
dimensions*, same volume, 109–132 (Proposition 3.4 there). The source states these questions for
classes of ANR-compacta; `classLIndLe_of_dominated`, `classLIndLe_iff_of_dominated` and
`classTrLIndLe_of_dominated` are the class versions, proved by the same argument applied to each
member. The correction-on-the-given-domain argument was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- If the ANR-compactum `L₁` is homotopy dominated by `L₂`, then `L₂-Ind X ≤ n` implies
`L₁-Ind X ≤ n` for every normal space `X`. -/
theorem lIndLe_of_dominated {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) (hdom : IsHomotopyDominated L₁ L₂)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} (h : LIndLe n L₂ X) :
    LIndLe n L₁ X := by
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdom
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun k S => IsClosed S ∧ R k S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro k S ⟨hSc, hRS⟩ F hF f hf
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, hR⟩ := hstep k S hRS F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction hL₁ hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, hSc.sdiff hU, hR⟩

/-- If the ANR-compactum `L₁` is homotopy dominated by `L₂`, then `tr-L₂-Ind X ≤ α` implies
`tr-L₁-Ind X ≤ α` for every normal space `X`. -/
theorem trLIndLe_of_dominated {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) (hdom : IsHomotopyDominated L₁ L₂)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {α : Ordinal} (h : TrLIndLe α L₂ X) :
    TrLIndLe α L₁ X := by
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdom
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun β S => IsClosed S ∧ R β S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro β S hβ ⟨hSc, hRS⟩ F hF f hf
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, γ, hγ, hR⟩ :=
    hstep β S hβ hRS F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction hL₁ hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, γ, hγ, hSc.sdiff hU, hR⟩

/-- **Class version.** Let `ℒ₁ = (L₁ i)` and `ℒ₂ = (L₂ j)` be families of spaces, each `L₁ i` an
ANR-compactum homotopy dominated by some `L₂ j` (Fedorchuk's `ℒ₁ ≤_h ℒ₂`). Then `ℒ₂-Ind X ≤ n`
implies `ℒ₁-Ind X ≤ n` for every normal space `X`. -/
theorem classLIndLe_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i))
    (hdom : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} (h : ClassLIndLe n L₂ t₂ X) :
    ClassLIndLe n L₁ t₁ X := by
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun k S => IsClosed S ∧ R k S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro k S ⟨hSc, hRS⟩ i F hF f hf
  obtain ⟨j, hdij⟩ := hdom i
  let _ := t₁ i
  let _ := t₂ j
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdij
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, hR⟩ := hstep k S hRS j F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction (hL₁ i) hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, hSc.sdiff hU, hR⟩

/-- **Class version, mutual domination.** If every member of each of the families `ℒ₁`, `ℒ₂` of
ANR-compacta is homotopy dominated by some member of the other, then `ℒ₁-Ind X ≤ n` if and only if
`ℒ₂-Ind X ≤ n`, for every normal space `X`. -/
theorem classLIndLe_iff_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i)) (hL₂ : ∀ j, @IsANRCompact (L₂ j) (t₂ j))
    (h₁₂ : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    (h₂₁ : ∀ j, ∃ i, @IsHomotopyDominated (L₂ j) (L₁ i) (t₂ j) (t₁ i))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} :
    ClassLIndLe n L₁ t₁ X ↔ ClassLIndLe n L₂ t₂ X :=
  ⟨classLIndLe_of_dominated hL₂ h₂₁, classLIndLe_of_dominated hL₁ h₁₂⟩

/-- **Class version, transfinite.** If each member of the family `ℒ₁` is an ANR-compactum
homotopy dominated by some member of `ℒ₂`, then `tr-ℒ₂-Ind X ≤ α` implies `tr-ℒ₁-Ind X ≤ α` for
every normal space `X`. -/
theorem classTrLIndLe_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i))
    (hdom : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {α : Ordinal}
    (h : ClassTrLIndLe α L₂ t₂ X) : ClassTrLIndLe α L₁ t₁ X := by
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun β S => IsClosed S ∧ R β S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro β S hβ ⟨hSc, hRS⟩ i F hF f hf
  obtain ⟨j, hdij⟩ := hdom i
  let _ := t₁ i
  let _ := t₂ j
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdij
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, γ, hγ, hR⟩ :=
    hstep β S hβ hRS j F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction (hL₁ i) hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, γ, hγ, hSc.sdiff hU, hR⟩

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_011

-- Source: TbeOp4701.lean
section _Consolidated_012

/-!
# TBE-OP-4701: `tr-L-Ind = trInd` for a disconnected ANR-compactum `L`

We prove `QagtPartQ1.FedorchukDisconnectedTrLIndEqualsTrInd`: for every disconnected
ANR-compactum `L`, every normal `T₁` space `X` and every ordinal `α`, `tr-L-Ind X ≤ α` if and only
if `trInd X ≤ α`. This answers Question 3.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. III. Transfinite dimensions*, Questions Answers Gen. Topology 28 (2010)
109–132, where Theorem 3.11 gives the equality for hereditarily normal spaces. The finite
analogue is Question 8.4 of V. V. Fedorchuk, *Questions on dimensions modulo simplicial
complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010) 1–25
(Theorem 8.7: `L-Ind X ≤ Ind X` for normal `X`; Theorem 8.10: equality for hereditarily normal
`X` when the class contains a disconnected compactum); see `TbeOp4602`.

The Lean statement takes a single disconnected `L`, while the source asks about a class `ℒ` of
ANR-compacta containing a disconnected one. The class question reduces to the single one: if
`L ∈ ℒ` is disconnected, then `trInd X = tr-{L}-Ind X ≤ tr-ℒ-Ind X ≤ trInd X` by the transfinite
analogues of Fedorchuk's Proposition 8.3 and Theorem 8.7 (Theorem 3.7 of part III).

The answer to the question as printed also follows from results stated in part III (Proposition
2.4: `tr-S⁰-Ind = trInd`; Theorem 3.7: `tr-L-Ind ≤ trInd`) together with the elementary remark
that a retract `L₁` of `L₂` satisfies `tr-L₁-Ind X ≤ tr-L₂-Ind X` (compose with the inclusion and
the retraction), since `S⁰` is a retract of every disconnected compactum. The proof here is
direct (module `FedorchukDim.TwoColour` and the shared extension lemma
`FedorchukDim.exists_nhds_extension`):

* `trInd X ≤ α ⇒ tr-L-Ind X ≤ α`: restrict the `trInd` relation to closed sets; extend a map on
  `S ∩ F` over an open `O`, separate `S ∩ F` from the complement of `O` by `V`, and use the
  extension on `S ∩ V` and a constant on `S \ closure (S ∩ V)`.
* `tr-L-Ind X ≤ α ⇒ trInd X ≤ α`: colour `S ∩ F` and `S \ U` by points inside and outside a proper
  clopen subset `L₀` of `L`, extend, and take the preimage of `L₀`; the residual frontier lies in
  the residual set of the `tr-L-Ind` step. The new relation holds of closed subsets of sets in the
  old relation.

The two-colour/frontier argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and was checked by the agents and by Lean; the heredity built
into the relation and the reduction between the finite and ordinal forms are the agents' own
arrangement. The result is not claimed as new, and this proof has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4701

/-- For a disconnected ANR-compactum `L` and a normal space `X`, the relational forms of
`tr-L-Ind X ≤ α` and `trInd X ≤ α` agree. -/
theorem ordRel_lStep_iff_ordRel_indStep {L X : Type} [TopologicalSpace L] [TopologicalSpace X]
    [NormalSpace X] (hL : QagtPartQ1.IsANRCompact L) (hdisc : ¬ ConnectedSpace L)
    (α : Ordinal.{0}) : OrdRel (LStep L (X := X)) α ↔ OrdRel (IndStep (X := X)) α := by
  have : Nonempty L := hL.1
  obtain ⟨L₀, hL₀, l₀, h₀, l₁, h₁⟩ := exists_isClopen_of_not_connectedSpace hdisc
  have hext : HasNhdsExtension L X := fun A hA f hf =>
    FedorchukDim.exists_nhds_extension hL hA f hf
  exact ⟨ordRel_indStep_of_ordRel_lStep hL₀ h₀ h₁, ordRel_lStep_of_ordRel_indStep hext⟩

/-- **TBE-OP-4701.** For a disconnected ANR-compactum `L`, `tr-L-Ind X = trInd X` for every normal
`T₁` space `X`. -/
theorem proved : QagtPartQ1.FedorchukDisconnectedTrLIndEqualsTrInd := by
  intro L X _ _ α hL hdisc hN _
  exact ordRel_lStep_iff_ordRel_indStep (X := X) hL hdisc α

end TopologyByExample.OpenProblems.Solutions.TbeOp4701

end
end _Consolidated_012

-- Source: TbeOp4624.lean
section _Consolidated_013

/-!
# TBE-OP-4624: the game of length `ω` does not give `S-m-C`

We prove `disproved : ¬ FedorchukCountableGameRankImpliesSMCSpace`, with `m = 2` and the
topological sum of the cubes `[0, 1]ⁿ`.

The topological sum of the finite cubes is normal and metrizable. Grid refinements win
the game, while opposite faces obstruct every finite response to a particular sequence.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

/-- A countable selective-screenability game rank does not imply the Smirnov property. -/
theorem disproved : ¬ QagtPartQ1.FedorchukCountableGameRankImpliesSMCSpace := by
  intro h
  apply not_smc
  exact h 2 Space le_rfl inferInstance inferInstance
    ⟨ω, by rw [← Ordinal.omega_zero, Ordinal.omega_lt_omega]; exact zero_lt_one, wins⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4624

end
end _Consolidated_013

-- Source: TbeOp4704.lean
section _Consolidated_014

/-!
# TBE-OP-4704: `L-Ind` is monotone under homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyDominatedMonotoneLInd`: if `L₁` and `L₂` are
ANR-compacta and `L₁` is homotopy dominated by `L₂`, then `L₂-Ind X ≤ n` implies
`L₁-Ind X ≤ n` for every normal `T₁` space `X`. This is Question 8.5 of V. V. Fedorchuk,
*Questions on dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions
Answers Gen. Topology 28 (2010) 1–25, where Proposition 8.4 proves the hereditarily normal case.
The source states the question for classes of ANR-compacta (`ℒ₁ ≤_h ℒ₂`: every member of `ℒ₁`
is dominated by some member of `ℒ₂`); the catalogue statement is for single compacta, and the class
version is `FedorchukDim.classLIndLe_of_dominated`, proved by the same argument. The `T₁` hypothesis
is not used.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4704

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4704.** Homotopy domination of ANR-compacta `L₁ ≤_h L₂` gives
`L₁-Ind X ≤ L₂-Ind X` on every normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyDominatedMonotoneLInd := by
  intro L₁ L₂ X _ _ _ n hL₁ _ hdom _ _ h
  exact lIndLe_of_dominated hL₁ hdom h

end TopologyByExample.OpenProblems.Solutions.TbeOp4704

end
end _Consolidated_014

-- Source: TbeOp4705.lean
section _Consolidated_015

/-!
# TBE-OP-4705: `L-Ind` is invariant under mutual homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyEquivPreservesLInd`: if `L₁` and `L₂` are ANR-compacta
each homotopy dominated by the other, then `L₁-Ind X ≤ n ↔ L₂-Ind X ≤ n` for every normal `T₁`
space `X`. In the statement `IsHomotopyEquivDom` is mutual homotopy domination, which is weaker
than homotopy equivalence, so this implies Question 8.3 of V. V. Fedorchuk, *Questions on
dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 1–25, as asked (Proposition 8.4 there proves the hereditarily normal case).
The catalogue statement is for single compacta where the source states classes; the class
version is `FedorchukDim.classLIndLe_iff_of_dominated`, proved by the same argument. The proof
applies `lIndLe_of_dominated` in both directions.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4705

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4705.** Mutually homotopy dominating ANR-compacta have the same `L-Ind` on every
normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyEquivPreservesLInd := by
  intro L₁ L₂ X _ _ _ n hL₁ hL₂ hdom _ _
  exact ⟨lIndLe_of_dominated hL₂ hdom.2, lIndLe_of_dominated hL₁ hdom.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4705

end
end _Consolidated_015

-- Source: TbeOp4737.lean
section _Consolidated_016

/-!
# TBE-OP-4737: `tr-L-Ind` is monotone under homotopy domination on normal spaces

We prove `QagtPartQ1.FedorchukHomotopyDominatedMonotoneTrLInd`: if `L₁` and `L₂` are
ANR-compacta and `L₁` is homotopy dominated by `L₂`, then `tr-L₂-Ind X ≤ α` implies
`tr-L₁-Ind X ≤ α` for every normal `T₁` space `X` and ordinal `α`. This is Question 3.3 of
V. V. Fedorchuk, *Questions on dimensions modulo simplicial complexes. III. Transfinite
dimensions*, Questions Answers Gen. Topology 28 (2010) 109–132, where Proposition 3.4 proves the
hereditarily normal case. The source states the question for classes of ANR-compacta
(Definition 3.3 there); the catalogue statement is for single compacta, and the class version is
`FedorchukDim.classTrLIndLe_of_dominated`, proved by the same argument. The `T₁` hypothesis is
not used.

The correction-on-the-given-domain argument (`exists_correction`) was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4737

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4737.** Homotopy domination of ANR-compacta `L₁ ≤_h L₂` gives
`tr-L₁-Ind X ≤ tr-L₂-Ind X` on every normal `T₁` space. -/
theorem proved : QagtPartQ1.FedorchukHomotopyDominatedMonotoneTrLInd := by
  intro L₁ L₂ X _ _ _ α hL₁ _ hdom _ _ h
  exact trLIndLe_of_dominated hL₁ hdom h

end TopologyByExample.OpenProblems.Solutions.TbeOp4737

end
end _Consolidated_016

-- Source: TbeOp4602.lean
section _Consolidated_017

/-!
# TBE-OP-4602: `L-Ind = Ind` for a disconnected ANR-compactum `L`

We prove `QagtPartQ1.FedorchukDisconnectedLIndEqualsLargeInd`: for every disconnected
ANR-compactum `L`, every normal `T₁` space `X` and every `n : ℕ`, `L-Ind X ≤ n` if and only if
`Ind X ≤ n`. This answers Question 8.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010)
1–25, where Theorem 8.7 gives `L-Ind X ≤ Ind X` for every normal `X` and Theorem 8.10 gives
equality for hereditarily normal `X` when the class contains a disconnected compactum. The
transfinite analogue is Question 3.4 of V. V. Fedorchuk, *Questions on dimensions modulo
simplicial complexes. III. Transfinite dimensions*, Questions Answers Gen. Topology 28 (2010)
109–132 (Theorem 3.11); see `TbeOp4701`.

The Lean statement takes a single disconnected `L`, while the source asks about a class `ℒ` of
ANR-compacta containing a disconnected one. The class question reduces to the single one: if
`L ∈ ℒ` is disconnected, then `Ind X = {L}-Ind X ≤ ℒ-Ind X ≤ Ind X` by Fedorchuk's
Proposition 8.3 and Theorem 8.7.

The answer to the question as printed also follows from results stated in the source (Theorem 8.7,
and `S⁰-Ind = Ind`, which is Proposition 7.2 in the language of partitions) together with the
elementary remark that a retract `L₁` of `L₂` satisfies `L₁-Ind X ≤ L₂-Ind X`, since `S⁰` is a
retract of every disconnected compactum.

The proof here is a chain of equivalences:
`L-Ind X ≤ n` is the finite relational form `FinRel (LStep L) n`, which agrees with the ordinal
form at `n` (`finRel_iff_ordRel`); that is equivalent to the ordinal form of `trInd X ≤ n` by the
argument of `TbeOp4701`; back to the finite relational form of `Ind`, and finally to the recursive
`LargeInductiveDimLe n X` (`largeInductiveDimLe_iff_finRel`).

The two-colour/frontier argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and was checked by the agents and by Lean; the heredity built
into the relation and the reduction between the finite and ordinal forms are the agents' own
arrangement. The result is not claimed as new, and this proof has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.FedorchukDim

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4602

/-- **TBE-OP-4602.** For a disconnected ANR-compactum `L`, `L-Ind X = Ind X` for every normal
`T₁` space `X`. -/
theorem proved : QagtPartQ1.FedorchukDisconnectedLIndEqualsLargeInd := by
  intro L X _ _ n hL hdisc hN _
  have e : QagtPartQ1.LIndLe n L X ↔ FinRel (LStep L (X := X)) n := Iff.rfl
  rw [e, finRel_iff_ordRel _ lStep_mono lStep_empty,
    TbeOp4701.ordRel_lStep_iff_ordRel_indStep hL hdisc,
    ← finRel_iff_ordRel _ indStep_mono indStep_empty, largeInductiveDimLe_iff_finRel]

end TopologyByExample.OpenProblems.Solutions.TbeOp4602

end
end _Consolidated_017
