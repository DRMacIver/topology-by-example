/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Instances
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part03`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4615.lean
section _Consolidated_001

/-!
# TBE-OP-4615: Compact `T₀` space with prescribed `ind` and dimensional kernel cardinality

We prove `QagtPartQ2.MegaritisCompactPrescribedIndAndKernelCard` (Megaritis, *Topics in dimension
theory*, QAGT 35(2), Question 2.18, p. 81): for every ordinal `α : Ordinal.{0}` and every cardinal
`ν ≥ 1`, there exists a compact `T₀`-space `X` with `TransfiniteSmallIndEq α X` and
`#(dimKernelTransfinite α X) = ν`.

## Proof Overview

1. **General dimension lemmas:**
   - `TransfiniteSmallIndLe` is hereditary under `IsInducing` maps (in particular subspaces and
     homeomorphisms).
   - If `K` has a clopen base (`HasClopenBase K`), then `TransfiniteSmallIndLe ξ Z` implies
     `TransfiniteSmallIndLe ξ (K × Z)` and
     `TransfiniteSmallIndAtLe β (K × Y) (k, y) ↔ TransfiniteSmallIndAtLe β Y y`.
     Hence `dimKernelTransfinite α (K × Y) = univ ×ˢ dimKernelTransfinite α Y`.
2. **Alexandroff ordinal spaces `AlexOrd γ`:** Equip `γ.ToType` with the upper-set topology.
   We prove `TransfiniteSmallIndLe β (AlexOrd γ) ↔ γ ≤ 1 + β`, so
   `TransfiniteSmallIndEq β (AlexOrd (1 + β))` holds for every ordinal `β`.
3. **Single-kernel-point compact `T₀` space `Y_α` with `ind(Y_α) = α`:**
   - `α = 0`: `Y_0 = Unit`.
   - `α = β + 1`: `Y_α = AlexOrd (1 + (β + 1))`, compact (the least element `0` lies only in
     `univ`), `T₀`, with `dimKernelTransfinite α Y_α = {top}` where `top.ord = 1 + β`.
   - `α` limit (`Order.IsSuccLimit α`): `Y_α = LimAlexOrd α hα` on `Option α.ToType` with
     `top = none`, where open sets are upper sets whose membership of `top` requires some
     `some a ∈ U`. Every nonempty open set equals `{z | a.ord ≤ z.ord}` with frontier
     homeomorphic to `AlexOrd a.ord`; `Y_α` is compact `T₀` with `TransfiniteSmallIndEq α Y_α`
     and `dimKernelTransfinite α Y_α = {top}`.
4. **Multiplying the kernel to cardinality `ν`:** Take `K = Fin n` (discrete) when `ν = n < ℵ₀`,
   and `K = OnePoint ν.out` (with discrete `ν.out`) when `ℵ₀ ≤ ν`. Then `K` is compact `T₀` with
   `HasClopenBase K` and `#K = ν`, so `X = K × Y_α` satisfies all requirements.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4615

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology
open scoped Cardinal

section OrdinalHelpers

lemma ord_le_add_left (a b : Ordinal.{0}) : b ≤ a + b := by
  simp only [self_le_add_left]

lemma ord_le_add_right (a b : Ordinal.{0}) : a ≤ a + b := by
  simp only [le_add_iff_nonneg_right, zero_le]

lemma ord_succ_pos (a : Ordinal.{0}) : (0 : Ordinal.{0}) < Order.succ a :=
  lt_of_le_of_lt (bot_le : (0 : Ordinal.{0}) ≤ a) (Order.lt_succ a)

lemma one_add_omega0 : (1 : Ordinal.{0}) + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.add_omega0 (by simp only [Ordinal.one_lt_omega0])

lemma one_add_eq_self_of_omega0_le {β : Ordinal.{0}} (h : Ordinal.omega0 ≤ β) :
    (1 : Ordinal.{0}) + β = β := by
  have hsub := Ordinal.add_sub_cancel_of_le h
  rw [← hsub, ← add_assoc, one_add_omega0]

lemma omega0_le_of_isSuccLimit {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    Ordinal.omega0 ≤ α := by
  have hnat : ∀ n : ℕ, (n : Ordinal.{0}) < α := by
    intro n
    induction n with
    | zero => exact hα.bot_lt
    | succ k ih =>
      have hsucc : Order.succ (k : Ordinal.{0}) < α := hα.succ_lt ih
      simpa only [Nat.cast_add, Nat.cast_one, gt_iff_lt, Order.succ_eq_add_one] using hsucc
  rw [Ordinal.omega0_le]
  exact fun n ↦ le_of_lt (hnat n)

lemma one_add_eq_self_of_isSuccLimit {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    (1 : Ordinal.{0}) + α = α :=
  one_add_eq_self_of_omega0_le (omega0_le_of_isSuccLimit hα)

lemma one_add_lt_of_isSuccLimit {α β : Ordinal.{0}} (hα : Order.IsSuccLimit α) (hβα : β < α) :
    (1 : Ordinal.{0}) + β < α := by
  by_cases hω : β < Ordinal.omega0
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hω
    have hlt : ((1 + n : ℕ) : Ordinal.{0}) < Ordinal.omega0 := Ordinal.natCast_lt_omega0 (1 + n)
    simpa only [gt_iff_lt, Nat.cast_add,
        Nat.cast_one] using lt_of_lt_of_le hlt (omega0_le_of_isSuccLimit hα)
  · rw [one_add_eq_self_of_omega0_le (not_lt.mp hω)]
    exact hβα

lemma exists_lt_le_one_add {β θ : Ordinal.{0}} (hβ : 0 < β) (hθ : θ < 1 + β) :
    ∃ ξ < β, θ ≤ 1 + ξ := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit β with rfl | ⟨δ, hδ⟩ | hlim
  · exact absurd hβ (lt_irrefl 0)
  · have hβeq : β = δ + 1 := by rw [← hδ, Order.succ_eq_add_one]
    have hθ' : θ < Order.succ (1 + δ) := by
      rw [Order.succ_eq_add_one, add_assoc]
      exact hβeq ▸ hθ
    exact ⟨δ, hδ ▸ Order.lt_succ δ, Order.le_of_lt_succ hθ'⟩
  · rw [one_add_eq_self_of_isSuccLimit hlim] at hθ
    exact ⟨θ, hθ, ord_le_add_left 1 θ⟩

end OrdinalHelpers

section GeneralDimLemmas

/-- A topological space has a base of clopen sets. -/
def HasClopenBase (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (k : K) (U : Set K), IsOpen U → k ∈ U → ∃ W : Set K, IsClopen W ∧ k ∈ W ∧ W ⊆ U

lemma hasClopenBase_subtype {K : Type} [TopologicalSpace K] (hK : HasClopenBase K) (S : Set K) :
    HasClopenBase S := by
  intro k U hUo hkU
  rw [isOpen_induced_iff] at hUo
  obtain ⟨O, hOo, rfl⟩ := hUo
  obtain ⟨W, hWcl, hkW, hWO⟩ := hK k.val O hOo hkU
  refine ⟨Subtype.val ⁻¹' W, ⟨hWcl.isClosed.preimage continuous_subtypeVal,
    hWcl.isOpen.preimage continuous_subtypeVal⟩, hkW, fun x hx ↦ hWO hx⟩

/-- `TransfiniteSmallIndLe` is preserved backward along `IsInducing` maps. -/
lemma transfiniteSmallIndLe_of_isInducing {A Z : Type} [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : Topology.IsInducing e) {ξ : Ordinal.{0}} (hZ : TransfiniteSmallIndLe ξ Z) :
    TransfiniteSmallIndLe ξ A := by
  obtain ⟨RZ, hRZ_top, hRZ_zero, hRZ_step⟩ := hZ
  refine ⟨fun η T ↦ ∃ S : Set Z, RZ η S ∧ e '' T ⊆ S,
    ⟨univ, hRZ_top, subset_univ _⟩, ?_, ?_⟩
  · rintro T ⟨S, hS0, hsub⟩
    rw [hRZ_zero S hS0] at hsub
    exact image_eq_empty.mp (subset_empty_iff.mp hsub)
  · rintro β T hβ ⟨S, hRS, hsub⟩ a haT U hUo haU
    rw [he.isOpen_iff] at hUo
    obtain ⟨U', hU'o, rfl⟩ := hUo
    obtain ⟨V', hV'o, heaV', hV'U', γ, hγβ, hRγ⟩ :=
      hRZ_step β S hβ hRS (e a) (hsub ⟨a, haT, rfl⟩) U' hU'o haU
    refine ⟨e ⁻¹' V', hV'o.preimage he.continuous, heaV', preimage_mono hV'U',
      γ, hγβ, (S ∩ closure (S ∩ V')) \ V', hRγ, ?_⟩
    rintro _ ⟨b, ⟨⟨hbT, hbcl⟩, hbV⟩, rfl⟩
    refine ⟨⟨hsub ⟨b, hbT, rfl⟩, ?_⟩, hbV⟩
    have himg : e b ∈ closure (e '' (T ∩ e ⁻¹' V')) :=
      image_closure_subset_closure_image he.continuous ⟨b, hbcl, rfl⟩
    refine closure_mono ?_ himg
    rintro _ ⟨c, ⟨hcT, hcV⟩, rfl⟩
    exact ⟨hsub ⟨c, hcT, rfl⟩, hcV⟩

/-- Product with a space having a clopen base does not increase `TransfiniteSmallIndLe`. -/
lemma transfiniteSmallIndLe_prod_of_clopenBase {K Z : Type} [TopologicalSpace K]
    [TopologicalSpace Z] (hK : HasClopenBase K) {ξ : Ordinal.{0}} (hZ : TransfiniteSmallIndLe ξ Z) :
    TransfiniteSmallIndLe ξ (K × Z) := by
  obtain ⟨RZ, hRZ_top, hRZ_zero, hRZ_step⟩ := hZ
  refine ⟨fun η S ↦ ∃ A : Set Z, RZ η A ∧ S ⊆ univ ×ˢ A,
    ⟨univ, hRZ_top, by simp only [univ_prod_univ, Std.le_refl]⟩, ?_, ?_⟩
  · rintro S ⟨A, hA0, hSA⟩
    rw [hRZ_zero A hA0, prod_empty] at hSA
    exact subset_empty_iff.mp hSA
  · rintro β S hβ ⟨A, hRA, hSA⟩ ⟨k, z⟩ hkzS U hUo hkzU
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hkU₁, hzU₂, hUprod⟩ := isOpen_prod_iff.mp hUo k z hkzU
    obtain ⟨W, hWcl, hkW, hWU₁⟩ := hK k U₁ hU₁o hkU₁
    have hzA : z ∈ A := (hSA hkzS).2
    obtain ⟨V₂, hV₂o, hzV₂, hV₂U₂, γ, hγβ, hRγ⟩ := hRZ_step β A hβ hRA z hzA U₂ hU₂o hzU₂
    refine ⟨W ×ˢ V₂, hWcl.isOpen.prod hV₂o, ⟨hkW, hzV₂⟩,
      subset_trans (prod_mono hWU₁ hV₂U₂) hUprod, γ, hγβ,
      (A ∩ closure (A ∩ V₂)) \ V₂, hRγ, ?_⟩
    rintro ⟨k', z'⟩ ⟨⟨hk'z'S, hk'z'cl⟩, hk'z'V⟩
    have hsub_cl : S ∩ (W ×ˢ V₂) ⊆ W ×ˢ (A ∩ V₂) :=
      fun p ⟨hpS, hpW, hpV₂⟩ ↦ ⟨hpW, (hSA hpS).2, hpV₂⟩
    have hcl_mem : (k', z') ∈ closure W ×ˢ closure (A ∩ V₂) := by
      rw [← closure_prod_eq]
      exact closure_mono hsub_cl hk'z'cl
    rw [hWcl.isClosed.closure_eq] at hcl_mem
    have hz'V₂ : z' ∉ V₂ := fun hz' ↦ hk'z'V ⟨hcl_mem.1, hz'⟩
    exact ⟨trivial, ⟨(hSA hk'z'S).2, hcl_mem.2⟩, hz'V₂⟩

/-- Local transfinite dimension in `K × Y` equals local transfinite dimension in `Y` when `K`
has a clopen base. -/
lemma transfiniteSmallIndAtLe_prod_iff {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y]
    (hK : HasClopenBase K) (k : K) (y : Y) (β : Ordinal.{0}) :
    TransfiniteSmallIndAtLe β (K × Y) (k, y) ↔ TransfiniteSmallIndAtLe β Y y := by
  constructor
  · intro h U hUo hyU
    obtain ⟨V', hV'o, hkyV', hV'U, h0, hpos⟩ := h (univ ×ˢ U) (isOpen_univ.prod hUo) ⟨trivial, hyU⟩
    let e : Y → K × Y := fun y' ↦ (k, y')
    have he_ind : Topology.IsInducing e := by
      rw [Topology.isInducing_iff]
      ext s
      constructor
      · intro hs
        refine ⟨univ ×ˢ s, isOpen_univ.prod hs, ?_⟩
        ext y'; simp only [mem_univ, mk_preimage_prod_right, e]
      · rintro ⟨t, ht, rfl⟩
        exact ht.preimage (continuous_const.prodMk continuous_id)
    let V : Set Y := e ⁻¹' V'
    have hVo : IsOpen V := hV'o.preimage he_ind.continuous
    have hfront_sub : e '' frontier V ⊆ frontier V' := by
      rintro _ ⟨y', hy', rfl⟩
      rw [hVo.frontier_eq] at hy'
      rw [hV'o.frontier_eq]
      refine ⟨?_, hy'.2⟩
      have h1 : e y' ∈ closure (e '' V) :=
        image_closure_subset_closure_image he_ind.continuous ⟨y', hy'.1, rfl⟩
      exact closure_mono (image_preimage_subset e V') h1
    refine ⟨V, hVo, hkyV', fun y' hy' ↦ (hV'U hy').2, ?_, ?_⟩
    · intro hβ0
      have hemt : frontier V' = ∅ := h0 hβ0
      rw [hemt] at hfront_sub
      exact image_eq_empty.mp (subset_empty_iff.mp hfront_sub)
    · intro hβpos
      obtain ⟨γ, hγβ, hdim⟩ := hpos hβpos
      refine ⟨γ, hγβ, ?_⟩
      let e' : frontier V → frontier V' := fun z ↦ ⟨e z.val, hfront_sub ⟨z.val, z.prop, rfl⟩⟩
      have he'_ind : Topology.IsInducing e' :=
        Topology.IsInducing.of_comp
          ((he_ind.comp Topology.IsInducing.subtypeVal).continuous.subtype_mk _)
          continuous_subtypeVal (by
            have hcomp : Subtype.val ∘ e' = e ∘ Subtype.val := rfl
            rw [hcomp]
            exact he_ind.comp Topology.IsInducing.subtypeVal)
      exact transfiniteSmallIndLe_of_isInducing he'_ind hdim
  · intro h U hUo hkyU
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hkU₁, hyU₂, hUprod⟩ := isOpen_prod_iff.mp hUo k y hkyU
    obtain ⟨W, hWcl, hkW, hWU₁⟩ := hK k U₁ hU₁o hkU₁
    obtain ⟨V₂, hV₂o, hyV₂, hV₂U₂, h0, hpos⟩ := h U₂ hU₂o hyU₂
    have hVo : IsOpen (W ×ˢ V₂) := hWcl.isOpen.prod hV₂o
    have hfront : frontier (W ×ˢ V₂) = W ×ˢ frontier V₂ := by
      rw [hVo.frontier_eq, hV₂o.frontier_eq, closure_prod_eq, hWcl.isClosed.closure_eq]
      ext ⟨k', y'⟩
      simp only [Set.mem_sdiff, mem_prod]
      tauto
    refine ⟨W ×ˢ V₂, hVo, ⟨hkW, hyV₂⟩, subset_trans (prod_mono hWU₁ hV₂U₂) hUprod, ?_, ?_⟩
    · intro hβ0
      rw [hfront, h0 hβ0, prod_empty]
    · intro hβpos
      obtain ⟨γ, hγβ, hdim⟩ := hpos hβpos
      refine ⟨γ, hγβ, ?_⟩
      have hprod_dim : TransfiniteSmallIndLe γ (W × frontier V₂) :=
        transfiniteSmallIndLe_prod_of_clopenBase (hasClopenBase_subtype hK W) hdim
      let g : frontier (W ×ˢ V₂) → W × frontier V₂ := fun z ↦
        ⟨⟨z.val.1, ((Set.ext_iff.mp hfront z.val).mp z.prop).1⟩,
          ⟨z.val.2, ((Set.ext_iff.mp hfront z.val).mp z.prop).2⟩⟩
      have hg_ind : Topology.IsInducing g := by
        have hcomp : (fun p : W × frontier V₂ ↦ (p.1.val, p.2.val)) ∘ g = Subtype.val := rfl
        have hind_prod : Topology.IsInducing (fun p : W × frontier V₂ ↦ (p.1.val, p.2.val)) :=
          Topology.IsInducing.subtypeVal.prodMap Topology.IsInducing.subtypeVal
        have hcont_g : Continuous g := by
          refine Continuous.prodMk ?_ ?_
          · exact continuous_fst.comp continuous_subtypeVal |>.subtype_mk _
          · exact continuous_snd.comp continuous_subtypeVal |>.subtype_mk _
        exact Topology.IsInducing.of_comp hcont_g hind_prod.continuous
          (hcomp ▸ Topology.IsInducing.subtypeVal)
      exact transfiniteSmallIndLe_of_isInducing hg_ind hprod_dim

lemma dimKernelTransfinite_prod_of_clopenBase {K Y : Type} [TopologicalSpace K]
    [TopologicalSpace Y] (hK : HasClopenBase K) (α : Ordinal.{0}) :
    dimKernelTransfinite α (K × Y) = univ ×ˢ dimKernelTransfinite α Y := by
  ext ⟨k, y⟩
  simp only [dimKernelTransfinite, mem_ofPred_eq, mem_prod, mem_univ, true_and,
    transfiniteSmallIndAtLe_prod_iff hK]

end GeneralDimLemmas

section AlexandroffOrdinal

/-- The ordinal `γ` equipped with the upper-set (Alexandroff) topology. -/
structure AlexOrd (γ : Ordinal.{0}) where
  /-- The underlying element of `γ.ToType`. -/
  val : γ.ToType

namespace AlexOrd

variable {γ : Ordinal.{0}}

/-- Ordinal rank (`< γ`) of a point in `AlexOrd γ`. -/
noncomputable def ord (x : AlexOrd γ) : Ordinal.{0} :=
  Ordinal.typein ((· < ·) : γ.ToType → γ.ToType → Prop) x.val

lemma ord_lt (x : AlexOrd γ) : x.ord < γ := by
  have h := Ordinal.typein_lt_type ((· < ·) : γ.ToType → γ.ToType → Prop) x.val
  rwa [Ordinal.type_toType] at h

/-- Point of `AlexOrd γ` corresponding to an ordinal `θ < γ`. -/
noncomputable def ofOrd {θ : Ordinal.{0}} (h : θ < γ) : AlexOrd γ :=
  ⟨Ordinal.enum ((· < ·) : γ.ToType → γ.ToType → Prop)
    ⟨θ, by rw [Ordinal.type_toType]; exact h⟩⟩

lemma ord_ofOrd {θ : Ordinal.{0}} (h : θ < γ) : (ofOrd h).ord = θ :=
  Ordinal.typein_enum ((· < ·) : γ.ToType → γ.ToType → Prop) _

lemma ord_inj : Function.Injective (ord : AlexOrd γ → Ordinal.{0}) := by
  intro a b hab
  cases a; cases b
  congr
  exact (Ordinal.typein ((· < ·) : γ.ToType → γ.ToType → Prop)).injective hab

instance instTopologicalSpace (γ : Ordinal.{0}) : TopologicalSpace (AlexOrd γ) where
  IsOpen U := ∀ a ∈ U, ∀ b : AlexOrd γ, a.ord ≤ b.ord → b ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter _ _ hs ht := fun a ⟨has, hat⟩ b hab ↦ ⟨hs a has b hab, ht a hat b hab⟩
  isOpen_sUnion _ hS := fun a ⟨s, hsS, has⟩ b hab ↦ ⟨s, hsS, hS s hsS a has b hab⟩

/-- Principal upper set `{x : AlexOrd γ | a.ord ≤ x.ord}`. -/
def upSet (a : AlexOrd γ) : Set (AlexOrd γ) :=
  {x | a.ord ≤ x.ord}

lemma isOpen_upSet (a : AlexOrd γ) : IsOpen (upSet a) :=
  fun _ hx _ hxy ↦ le_trans (show a.ord ≤ _ from hx) hxy

lemma mem_upSet_self (a : AlexOrd γ) : a ∈ upSet a :=
  show a.ord ≤ a.ord from le_rfl

lemma upSet_subset_of_isOpen {U : Set (AlexOrd γ)} (hUo : IsOpen U) {a : AlexOrd γ} (ha : a ∈ U) :
    upSet a ⊆ U :=
  fun b hab ↦ hUo a ha b hab

lemma mem_closure_iff_exists_ge {S : Set (AlexOrd γ)} {x : AlexOrd γ} :
    x ∈ closure S ↔ ∃ y ∈ S, x.ord ≤ y.ord := by
  rw [mem_closure_iff]
  constructor
  · intro h
    obtain ⟨y, hyU, hyS⟩ := h (upSet x) (isOpen_upSet x) (mem_upSet_self x)
    exact ⟨y, hyS, hyU⟩
  · rintro ⟨y, hyS, hxy⟩ U hUo hxU
    exact ⟨y, hUo x hxU y hxy, hyS⟩

lemma frontier_upSet (a : AlexOrd γ) : frontier (upSet a) = {x : AlexOrd γ | x.ord < a.ord} := by
  rw [(isOpen_upSet a).frontier_eq]
  ext x
  simp only [Set.mem_sdiff, mem_closure_iff_exists_ge, upSet, mem_ofPred_eq, not_le]
  constructor
  · exact fun h ↦ h.2
  · intro hxa
    exact ⟨⟨a, le_rfl, le_of_lt hxa⟩, hxa⟩

instance instT0Space (γ : Ordinal.{0}) : T0Space (AlexOrd γ) := by
  refine ⟨fun a b h ↦ ?_⟩
  apply ord_inj
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hmem : a ∈ upSet b ↔ b ∈ upSet b := h.mem_open_iff (isOpen_upSet b)
    exact not_le_of_gt hlt (hmem.mpr (mem_upSet_self b))
  · have hmem : a ∈ upSet a ↔ b ∈ upSet a := h.mem_open_iff (isOpen_upSet a)
    exact not_le_of_gt hgt (hmem.mp (mem_upSet_self a))

lemma compactSpace_of_pos (hγ : 0 < γ) : CompactSpace (AlexOrd γ) := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_⟩
  let x₀ : AlexOrd γ := ofOrd hγ
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x₀))
  refine ⟨{i}, fun y _ ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  exact hUo i x₀ hi y (by rw [ord_ofOrd hγ]; exact bot_le)

/-- `frontier (upSet a)` is homeomorphic to `AlexOrd a.ord`. -/
lemma transfiniteSmallIndLe_frontier_upSet_iff (a : AlexOrd γ) (ξ : Ordinal.{0}) :
    TransfiniteSmallIndLe ξ (frontier (upSet a)) ↔ TransfiniteSmallIndLe ξ (AlexOrd a.ord) := by
  have hmem_lt : ∀ z : frontier (upSet a), z.val.ord < a.ord :=
    fun z ↦ (Set.ext_iff.mp (frontier_upSet a) z.val).mp z.prop
  let f : AlexOrd a.ord → frontier (upSet a) := fun z ↦
    ⟨ofOrd (lt_trans z.ord_lt a.ord_lt), by rw [frontier_upSet]; simp [ord_ofOrd, z.ord_lt]⟩
  let g : frontier (upSet a) → AlexOrd a.ord := fun z ↦ ofOrd (hmem_lt z)
  have hf_ord : ∀ z : AlexOrd a.ord, (f z).val.ord = z.ord :=
    fun z ↦ ord_ofOrd (lt_trans z.ord_lt a.ord_lt)
  have hg_ord : ∀ z : frontier (upSet a), (g z).ord = z.val.ord := fun z ↦ ord_ofOrd (hmem_lt z)
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    intro z₁ hz₁ z₂ hle
    exact hVo (f z₁).val hz₁ (f z₂).val (by simpa only [hf_ord] using hle)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_induced_iff]
    refine ⟨{x : AlexOrd γ | ∃ z ∈ U, z.ord ≤ x.ord}, ?_, ?_⟩
    · rintro x₁ ⟨z, hzU, hzx⟩ x₂ hx12
      exact ⟨z, hzU, le_trans hzx hx12⟩
    · ext w
      simp only [mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨z, hzU, hzw⟩
        exact hUo z hzU (g w) (by simpa only [hg_ord] using hzw)
      · intro hw
        exact ⟨g w, hw, by rw [hg_ord]⟩
  have hfg : ∀ z, f (g z) = z := fun z ↦
    Subtype.ext (ord_inj (by rw [hf_ord, hg_ord]))
  have hgf : ∀ z, g (f z) = z := fun z ↦
    ord_inj (by rw [hg_ord, hf_ord])
  have hf_ind : Topology.IsInducing f :=
    Topology.IsInducing.of_comp hf_cont hg_cont (by
      have heq : g ∘ f = id := funext hgf
      rw [heq]; exact Topology.IsInducing.id)
  have hg_ind : Topology.IsInducing g :=
    Topology.IsInducing.of_comp hg_cont hf_cont (by
      have heq : f ∘ g = id := funext hfg
      rw [heq]; exact Topology.IsInducing.id)
  exact ⟨transfiniteSmallIndLe_of_isInducing hf_ind, transfiniteSmallIndLe_of_isInducing hg_ind⟩

/-- Exact characterization: `TransfiniteSmallIndLe β (AlexOrd γ) ↔ γ ≤ 1 + β`. -/
lemma transfiniteSmallIndLe_iff (γ β : Ordinal.{0}) :
    TransfiniteSmallIndLe β (AlexOrd γ) ↔ γ ≤ 1 + β := by
  constructor
  · rintro ⟨R, hRtop, hR0, hRstep⟩
    have hmain : ∀ η : Ordinal.{0}, ∀ θ ≤ γ, R η {x : AlexOrd γ | x.ord < θ} → θ ≤ η := by
      intro η
      induction η using WellFoundedLT.induction with
      | ind η ih =>
        intro θ hθγ hRθ
        by_contra hlt
        have hηθ : η < θ := not_le.mp hlt
        have h0le : (0 : Ordinal.{0}) ≤ η := bot_le
        rcases eq_or_lt_of_le h0le with h0 | hηpos
        · have hempty : {x : AlexOrd γ | x.ord < θ} = ∅ := hR0 _ (h0 ▸ hRθ)
          have h0θ : (0 : Ordinal.{0}) < θ := h0 ▸ hηθ
          have hmem : ofOrd (lt_of_lt_of_le h0θ hθγ) ∈ ({x : AlexOrd γ | x.ord < θ} : Set _) := by
            simp only [mem_ofPred_eq, ord_ofOrd, h0θ]
          rw [hempty] at hmem
          exact hmem
        · let a : AlexOrd γ := ofOrd (lt_of_lt_of_le hηθ hθγ)
          have ha_ord : a.ord = η := ord_ofOrd _
          let S : Set (AlexOrd γ) := {x | x.ord < θ}
          have haS : a ∈ S := by simp only [mem_ofPred_eq, ha_ord, hηθ, S]
          obtain ⟨V, hVo, haV, hVsub, η', hη'lt, hRη'⟩ :=
            hRstep η S hηpos hRθ a haS (upSet a) (isOpen_upSet a) (mem_upSet_self a)
          have hVeq : V = upSet a := subset_antisymm hVsub (upSet_subset_of_isOpen hVo haV)
          have hfront_eq : (S ∩ closure (S ∩ V)) \ V = {y : AlexOrd γ | y.ord < η} := by
            rw [hVeq]
            ext y
            simp only [Set.mem_sdiff, mem_inter_iff, mem_closure_iff_exists_ge, upSet,
              mem_ofPred_eq, not_le]
            constructor
            · intro h; exact ha_ord ▸ h.2
            · intro hyη
              refine ⟨⟨lt_trans hyη hηθ, a, ⟨haS, le_rfl⟩, le_of_lt (ha_ord.symm ▸ hyη)⟩,
                ha_ord.symm ▸ hyη⟩
          rw [hfront_eq] at hRη'
          have hle : η ≤ η' := ih η' hη'lt η (le_of_lt (lt_of_lt_of_le hηθ hθγ)) hRη'
          exact not_lt_of_ge hle hη'lt
    have huniv : {x : AlexOrd γ | x.ord < γ} = univ := by
      ext x
      exact ⟨fun _ ↦ trivial, fun _ ↦ x.ord_lt⟩
    rw [← huniv] at hRtop
    exact hmain (1 + β) γ le_rfl hRtop
  · intro hle
    refine ⟨fun η S ↦ ∀ x ∈ S, x.ord < η,
      fun x _ ↦ lt_of_lt_of_le x.ord_lt hle, ?_, ?_⟩
    · intro S hS
      ext x
      exact ⟨fun hx ↦ absurd (hS x hx) (not_lt_of_ge bot_le), False.elim⟩
    · intro η S _ hRS x hxS U hUo hxU
      refine ⟨upSet x, isOpen_upSet x, mem_upSet_self x, upSet_subset_of_isOpen hUo hxU,
        x.ord, hRS x hxS, fun y hy ↦ not_le.mp hy.2⟩

lemma transfiniteSmallIndEq_one_add (α : Ordinal.{0}) :
    TransfiniteSmallIndEq α (AlexOrd (1 + α)) := by
  refine ⟨(transfiniteSmallIndLe_iff (1 + α) α).mpr le_rfl, ?_, ?_⟩
  · rintro rfl
    exact ⟨ofOrd (by simp : (0 : Ordinal.{0}) < 1 + 0)⟩
  · intro β hβα hle
    rw [transfiniteSmallIndLe_iff] at hle
    exact not_lt_of_ge hle ((add_lt_add_iff_left 1).mpr hβα)

/-- For a successor `α = β + 1`, `AlexOrd (1 + (β + 1))` has dimensional kernel `{top}` where
`top.ord = 1 + β`. -/
lemma dimKernelTransfinite_succ (β : Ordinal.{0}) :
    ∃ top : AlexOrd (1 + (β + 1)),
      dimKernelTransfinite (β + 1) (AlexOrd (1 + (β + 1))) = {top} := by
  have htop_lt : (1 : Ordinal.{0}) + β < 1 + (β + 1) := by
    rw [← add_assoc, ← Order.succ_eq_add_one]
    exact Order.lt_succ (1 + β)
  let top : AlexOrd (1 + (β + 1)) := ofOrd htop_lt
  refine ⟨top, ?_⟩
  have htop_ord : top.ord = 1 + β := ord_ofOrd htop_lt
  have hβ1_pos : (0 : Ordinal.{0}) < β + 1 := by
    rw [← Order.succ_eq_add_one]
    exact ord_succ_pos β
  ext x
  simp only [dimKernelTransfinite, mem_ofPred_eq, mem_singleton_iff]
  constructor
  · rintro ⟨_, hmin⟩
    by_contra hne
    have hxlt : x.ord < 1 + β := by
      have h1 : x.ord < Order.succ (1 + β) := by
        simpa only [Order.succ_eq_add_one, add_assoc] using x.ord_lt
      exact lt_of_le_of_ne (Order.le_of_lt_succ h1) (fun h ↦ hne (ord_inj (h.trans htop_ord.symm)))
    refine hmin β (by rw [← Order.succ_eq_add_one]; exact Order.lt_succ β) ?_
    intro U hUo hxU
    refine ⟨upSet x, isOpen_upSet x, mem_upSet_self x, upSet_subset_of_isOpen hUo hxU, ?_, ?_⟩
    · intro hβ0
      have hx0 : x.ord = 0 := by
        have hx1 : x.ord < 1 := lt_of_lt_of_eq hxlt (by rw [hβ0, add_zero])
        have hle0 : x.ord ≤ 0 := Order.le_of_lt_succ (by simpa [Order.succ_eq_add_one] using hx1)
        exact le_antisymm hle0 bot_le
      rw [frontier_upSet]
      ext z
      simp only [hx0, not_lt_zero, ofPred_false, mem_empty_iff_false]
    · intro hβpos
      obtain ⟨ξ, hξβ, hxξ⟩ := exists_lt_le_one_add hβpos hxlt
      refine ⟨ξ, hξβ, ?_⟩
      rw [transfiniteSmallIndLe_frontier_upSet_iff, transfiniteSmallIndLe_iff]
      exact hxξ
  · rintro rfl
    refine ⟨?_, ?_⟩
    · intro U hUo htopU
      refine ⟨upSet top, isOpen_upSet top, mem_upSet_self top, upSet_subset_of_isOpen hUo htopU,
        fun h0 ↦ absurd h0 (ne_of_gt hβ1_pos), fun _ ↦ ?_⟩
      refine ⟨β, by rw [← Order.succ_eq_add_one]; exact Order.lt_succ β, ?_⟩
      rw [transfiniteSmallIndLe_frontier_upSet_iff, htop_ord, transfiniteSmallIndLe_iff]
    · intro η hη hAt
      obtain ⟨V, hVo, htopV, hVsub, h0, hpos⟩ :=
        hAt (upSet top) (isOpen_upSet top) (mem_upSet_self top)
      have hVeq : V = upSet top := subset_antisymm hVsub (upSet_subset_of_isOpen hVo htopV)
      rw [hVeq] at h0 hpos
      have h0le : (0 : Ordinal.{0}) ≤ η := bot_le
      rcases eq_or_lt_of_le h0le with hη0 | hηpos
      · have hempty := h0 hη0.symm
        rw [frontier_upSet, htop_ord] at hempty
        have h0lt : (0 : Ordinal.{0}) < 1 + β :=
          lt_of_lt_of_le (by simp only [Order.lt_one_iff]) (ord_le_add_right 1 β)
        have hmem : ofOrd (lt_trans h0lt htop_lt) ∈
            ({x : AlexOrd (1 + (β + 1)) | x.ord < 1 + β} : Set _) := by
          simp only [mem_ofPred_eq, ord_ofOrd, h0lt]
        rw [hempty] at hmem
        exact hmem
      · obtain ⟨ξ, hξη, hdim⟩ := hpos hηpos
        rw [transfiniteSmallIndLe_frontier_upSet_iff, htop_ord, transfiniteSmallIndLe_iff] at hdim
        have hβle : β ≤ ξ := (add_le_add_iff_left 1).mp hdim
        have hηle : η ≤ β := Order.le_of_lt_succ (by simpa [Order.succ_eq_add_one] using hη)
        exact not_lt_of_ge (le_trans hηle hβle) hξη

end AlexOrd

end AlexandroffOrdinal

section LimitAlexandroff

/-- Compact `T₀` space for a limit ordinal `α` (`Option α.ToType` with `none` as top point). -/
structure LimAlexOrd (α : Ordinal.{0}) (hα : Order.IsSuccLimit α) where
  /-- Underlying `Option α.ToType` value (`none` for the top point, `some a` for `a < α`). -/
  val : Option α.ToType

namespace LimAlexOrd

variable {α : Ordinal.{0}} {hα : Order.IsSuccLimit α}

/-- The top point of `LimAlexOrd α hα`. -/
def top : LimAlexOrd α hα := ⟨none⟩

/-- Inclusion of `AlexOrd α` into `LimAlexOrd α hα`. -/
def ofAlex (a : AlexOrd α) : LimAlexOrd α hα := ⟨some a.val⟩

/-- Ordinal rank (`≤ α`) of a point in `LimAlexOrd α hα`. -/
noncomputable def ord (x : LimAlexOrd α hα) : Ordinal.{0} :=
  match x.val with
  | none => α
  | some a => Ordinal.typein ((· < ·) : α.ToType → α.ToType → Prop) a

lemma ord_top : (top : LimAlexOrd α hα).ord = α := rfl

lemma ord_ofAlex (a : AlexOrd α) : (ofAlex (hα := hα) a).ord = a.ord := rfl

lemma ord_le (x : LimAlexOrd α hα) : x.ord ≤ α := by
  cases x with
  | mk xv =>
    cases xv with
    | none => exact le_rfl
    | some a => exact le_of_lt (AlexOrd.ord_lt (AlexOrd.mk a))

lemma ord_inj : Function.Injective (ord : LimAlexOrd α hα → Ordinal.{0}) := by
  intro x y hxy
  cases x with
  | mk xv =>
    cases y with
    | mk yv =>
      cases xv with
      | none =>
        cases yv with
        | none => rfl
        | some b =>
          exact absurd hxy.symm (ne_of_lt (AlexOrd.ord_lt (AlexOrd.mk b)))
      | some a =>
        cases yv with
        | none =>
          exact absurd hxy (ne_of_lt (AlexOrd.ord_lt (AlexOrd.mk a)))
        | some b =>
          have hab : a = b :=
            (Ordinal.typein ((· < ·) : α.ToType → α.ToType → Prop)).injective hxy
          exact congrArg (fun t ↦ LimAlexOrd.mk (some t)) hab

instance instTopologicalSpace (α : Ordinal.{0}) (hα : Order.IsSuccLimit α) :
    TopologicalSpace (LimAlexOrd α hα) where
  IsOpen U :=
    (∀ a ∈ U, ∀ b : LimAlexOrd α hα, a.ord ≤ b.ord → b ∈ U) ∧
    (top ∈ U → ∃ a : AlexOrd α, ofAlex a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨AlexOrd.ofOrd hα.bot_lt, trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun a ⟨has, hat⟩ b hab ↦ ⟨hs.1 a has b hab, ht.1 a hat b hab⟩, fun htop ↦ ?_⟩
    obtain ⟨a₁, ha₁⟩ := hs.2 htop.1
    obtain ⟨a₂, ha₂⟩ := ht.2 htop.2
    rcases le_total a₁.ord a₂.ord with hle | hle
    · exact ⟨a₂, hs.1 _ ha₁ _ hle, ha₂⟩
    · exact ⟨a₁, ha₁, ht.1 _ ha₂ _ hle⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a ⟨s, hsS, has⟩ b hab ↦ ⟨s, hsS, (hS s hsS).1 a has b hab⟩, fun ⟨s, hsS, htop⟩ ↦ ?_⟩
    obtain ⟨a, ha⟩ := (hS s hsS).2 htop
    exact ⟨a, s, hsS, ha⟩

/-- Basic open set `{z : LimAlexOrd α hα | a.ord ≤ z.ord}`. -/
def limUp (a : AlexOrd α) : Set (LimAlexOrd α hα) :=
  {z | a.ord ≤ z.ord}

lemma isOpen_limUp (a : AlexOrd α) : IsOpen (limUp (hα := hα) a) :=
  ⟨fun _ hz _ hzw ↦ le_trans (show a.ord ≤ _ from hz) hzw,
    fun _ ↦ ⟨a, show a.ord ≤ (ofAlex (hα := hα) a).ord from le_rfl⟩⟩

lemma mem_limUp_top (a : AlexOrd α) : top ∈ limUp (hα := hα) a :=
  le_of_lt a.ord_lt

lemma mem_limUp_self (a : AlexOrd α) : ofAlex a ∈ limUp (hα := hα) a :=
  show a.ord ≤ (ofAlex (hα := hα) a).ord from le_rfl

lemma compactSpace : CompactSpace (LimAlexOrd α hα) := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_⟩
  let x₀ : LimAlexOrd α hα := ofAlex (AlexOrd.ofOrd hα.bot_lt)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x₀))
  refine ⟨{i}, fun y _ ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  have hx₀ : x₀.ord = 0 := AlexOrd.ord_ofOrd hα.bot_lt
  exact (hUo i).1 x₀ hi y (by rw [hx₀]; exact bot_le)

instance instT0Space : T0Space (LimAlexOrd α hα) := by
  refine ⟨fun x y h ↦ ?_⟩
  apply ord_inj
  by_contra hne
  have hsep : ∀ u v : LimAlexOrd α hα, u.ord < v.ord →
      ∃ U : Set (LimAlexOrd α hα), IsOpen U ∧ v ∈ U ∧ u ∉ U := by
    intro u v huv
    cases v with
    | mk vv =>
      cases vv with
      | some b =>
        let b' : AlexOrd α := ⟨b⟩
        refine ⟨limUp b', isOpen_limUp b', mem_limUp_self b', ?_⟩
        exact not_le_of_gt huv
      | none =>
        have hu_lt : u.ord < α := huv
        have hsucc_lt : Order.succ u.ord < α := hα.succ_lt hu_lt
        let a : AlexOrd α := AlexOrd.ofOrd hsucc_lt
        refine ⟨limUp a, isOpen_limUp a, mem_limUp_top a, ?_⟩
        change ¬ a.ord ≤ u.ord
        rw [AlexOrd.ord_ofOrd]
        exact not_le_of_gt (Order.lt_succ u.ord)
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨U, hUo, hyU, hxU⟩ := hsep x y hlt
    exact hxU ((h.mem_open_iff hUo).mpr hyU)
  · obtain ⟨U, hUo, hxU, hyU⟩ := hsep y x hgt
    exact hyU ((h.mem_open_iff hUo).mp hxU)

/-- Every nonempty open set in `LimAlexOrd α hα` equals `limUp a` for some `a : AlexOrd α`. -/
lemma eq_limUp_of_isOpen_nonempty {U : Set (LimAlexOrd α hα)} (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ a : AlexOrd α, U = limUp a := by
  have htop : top ∈ U := by
    obtain ⟨z, hz⟩ := hUne
    exact hUo.1 z hz top z.ord_le
  obtain ⟨a₀, ha₀⟩ := hUo.2 htop
  let S : Set α.ToType := {b : α.ToType | ofAlex (hα := hα) ⟨b⟩ ∈ U}
  have hSne : S.Nonempty := ⟨a₀.val, ha₀⟩
  let m : α.ToType := WellFounded.min (wellFounded_lt (α := α.ToType)) S hSne
  have hmS : m ∈ S := WellFounded.min_mem _ S hSne
  refine ⟨⟨m⟩, ?_⟩
  ext z
  constructor
  · intro hzU
    cases z with
    | mk zv =>
      cases zv with
      | none => exact mem_limUp_top ⟨m⟩
      | some b =>
        have hbS : b ∈ S := hzU
        have hnotlt : ¬ b < m := (wellFounded_lt (α := α.ToType)).not_lt_min S hbS
        have hle : m ≤ b := not_lt.mp hnotlt
        exact (Ordinal.typein ((· < ·) : α.ToType → α.ToType → Prop)).monotone hle
  · intro hz
    exact hUo.1 (ofAlex ⟨m⟩) hmS z hz

lemma frontier_limUp (a : AlexOrd α) :
    frontier (limUp (hα := hα) a) = {z : LimAlexOrd α hα | z.ord < a.ord} := by
  rw [(isOpen_limUp a).frontier_eq]
  have hcl : closure (limUp (hα := hα) a) = univ := by
    ext z
    simp only [mem_univ, iff_true, mem_closure_iff]
    intro U hUo hzU
    have htop : top ∈ U := hUo.1 z hzU top z.ord_le
    exact ⟨top, htop, mem_limUp_top a⟩
  rw [hcl]
  ext z
  simp only [limUp, mem_sdiff, mem_univ, mem_ofPred_eq, not_le, true_and]

lemma isInducing_ofAlex : Topology.IsInducing (ofAlex (hα := hα)) := by
  rw [Topology.isInducing_iff]
  ext W
  constructor
  · intro hWo
    by_cases hWne : W.Nonempty
    · obtain ⟨a₀, ha₀⟩ := hWne
      refine ⟨ofAlex '' W ∪ {top}, ?_, ?_⟩
      · refine ⟨?_, fun _ ↦ ⟨a₀, Or.inl ⟨a₀, ha₀, rfl⟩⟩⟩
        rintro x (⟨a, haW, rfl⟩ | rfl) y hxy
        · cases y with
          | mk yv =>
            cases yv with
            | none => exact Or.inr rfl
            | some b =>
              exact Or.inl ⟨⟨b⟩, hWo a haW ⟨b⟩ hxy, rfl⟩
        · exact Or.inr (ord_inj (le_antisymm y.ord_le hxy))
      · ext a
        simp only [mem_preimage, mem_union, mem_image, mem_singleton_iff]
        constructor
        · rintro (⟨b, hbW, hab⟩ | htop)
          · have : b = a := by
              cases a; cases b
              simp only [ofAlex, mk.injEq, Option.some.injEq] at hab
              subst hab; rfl
            exact this ▸ hbW
          · simp only [ofAlex, top, mk.injEq, reduceCtorEq] at htop
        · intro haW
          exact Or.inl ⟨a, haW, rfl⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hWne
      exact ⟨∅, isOpen_empty, by simp only [preimage_empty, hWne]⟩
  · rintro ⟨U, hUo, rfl⟩
    intro a ha b hab
    exact hUo.1 (ofAlex a) ha (ofAlex b) hab

lemma transfiniteSmallIndLe_frontier_limUp_iff (a : AlexOrd α) (ξ : Ordinal.{0}) :
    TransfiniteSmallIndLe ξ (frontier (limUp (hα := hα) a)) ↔
      TransfiniteSmallIndLe ξ (AlexOrd a.ord) := by
  have hmem_lt : ∀ z : frontier (limUp (hα := hα) a), z.val.ord < a.ord :=
    fun z ↦ (Set.ext_iff.mp (frontier_limUp a) z.val).mp z.prop
  let f : AlexOrd a.ord → frontier (limUp (hα := hα) a) := fun z ↦
    ⟨ofAlex (AlexOrd.ofOrd (lt_trans z.ord_lt a.ord_lt)), by
      rw [frontier_limUp]; simp only [mem_ofPred_eq, ord_ofAlex, AlexOrd.ord_ofOrd, z.ord_lt]⟩
  let g : frontier (limUp (hα := hα) a) → AlexOrd a.ord := fun z ↦ AlexOrd.ofOrd (hmem_lt z)
  have hf_ord : ∀ z : AlexOrd a.ord, (f z).val.ord = z.ord := fun z ↦ AlexOrd.ord_ofOrd _
  have hg_ord : ∀ z : frontier (limUp (hα := hα) a), (g z).ord = z.val.ord :=
    fun z ↦ AlexOrd.ord_ofOrd _
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    intro z₁ hz₁ z₂ hle
    exact hVo.1 (f z₁).val hz₁ (f z₂).val (by simpa only [hf_ord] using hle)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_induced_iff]
    by_cases hUne : U.Nonempty
    · obtain ⟨u₀, hu₀⟩ := hUne
      let O : Set (LimAlexOrd α hα) := {x | ∃ z ∈ U, z.ord ≤ x.ord}
      have hOo : IsOpen O := by
        refine ⟨fun x₁ ⟨z, hzU, hzx⟩ x₂ hx12 ↦ ⟨z, hzU, le_trans hzx hx12⟩, fun _ ↦ ?_⟩
        exact ⟨AlexOrd.ofOrd (lt_trans u₀.ord_lt a.ord_lt), u₀, hu₀,
          by rw [ord_ofAlex, AlexOrd.ord_ofOrd]⟩
      refine ⟨O, hOo, ?_⟩
      ext w
      simp only [mem_preimage, O, mem_ofPred_eq]
      constructor
      · rintro ⟨z, hzU, hzw⟩
        exact hUo z hzU (g w) (by simpa only [hg_ord] using hzw)
      · intro hw
        exact ⟨g w, hw, by rw [hg_ord]⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hUne
      exact ⟨∅, isOpen_empty, by simp only [preimage_empty, hUne]⟩
  have hfg : ∀ z, f (g z) = z := fun z ↦ Subtype.ext (ord_inj (by rw [hf_ord, hg_ord]))
  have hgf : ∀ z, g (f z) = z := fun z ↦ AlexOrd.ord_inj (by rw [hg_ord, hf_ord])
  have hf_ind : Topology.IsInducing f :=
    Topology.IsInducing.of_comp hf_cont hg_cont (by
      have heq : g ∘ f = id := funext hgf
      rw [heq]; exact Topology.IsInducing.id)
  have hg_ind : Topology.IsInducing g :=
    Topology.IsInducing.of_comp hg_cont hf_cont (by
      have heq : f ∘ g = id := funext hfg
      rw [heq]; exact Topology.IsInducing.id)
  exact ⟨transfiniteSmallIndLe_of_isInducing hf_ind, transfiniteSmallIndLe_of_isInducing hg_ind⟩

lemma transfiniteSmallIndEq : TransfiniteSmallIndEq α (LimAlexOrd α hα) := by
  refine ⟨?_, fun h0 ↦ absurd h0 (ne_of_gt hα.bot_lt), ?_⟩
  · refine ⟨fun η S ↦ η < α → ∀ z ∈ S, z.ord < η,
      fun hlt ↦ by rw [one_add_eq_self_of_isSuccLimit hα] at hlt; exact absurd hlt (lt_irrefl α),
      ?_, ?_⟩
    · intro S hS
      ext z
      exact ⟨fun hz ↦ absurd (hS hα.bot_lt z hz) (not_lt_of_ge bot_le), False.elim⟩
    · intro η S _ hRS x hxS U hUo hxU
      by_cases hηα : η < α
      · have hxη : x.ord < η := hRS hηα x hxS
        have hxα : x.ord < α := lt_trans hxη hηα
        let a : AlexOrd α := AlexOrd.ofOrd hxα
        have ha_ord : a.ord = x.ord := AlexOrd.ord_ofOrd hxα
        have haeq : ofAlex (hα := hα) a = x := ord_inj ha_ord
        refine ⟨limUp a, isOpen_limUp a, haeq ▸ mem_limUp_self a,
          fun y hy ↦ hUo.1 x hxU y (ha_ord ▸ hy),
          a.ord, ha_ord ▸ hxη, fun _ y hy ↦ not_le.mp hy.2⟩
      · have hαle : α ≤ η := not_lt.mp hηα
        obtain ⟨a, rfl⟩ := eq_limUp_of_isOpen_nonempty hUo ⟨x, hxU⟩
        refine ⟨limUp a, isOpen_limUp a, hxU, subset_rfl,
          a.ord, lt_of_lt_of_le a.ord_lt hαle, fun _ y hy ↦ not_le.mp hy.2⟩
  · intro β hβα hle
    have hA : TransfiniteSmallIndLe β (AlexOrd α) :=
      transfiniteSmallIndLe_of_isInducing (isInducing_ofAlex (hα := hα)) hle
    rw [AlexOrd.transfiniteSmallIndLe_iff] at hA
    exact not_lt_of_ge hA (one_add_lt_of_isSuccLimit hα hβα)

lemma dimKernelTransfinite_eq :
    dimKernelTransfinite α (LimAlexOrd α hα) = {top} := by
  ext x
  simp only [dimKernelTransfinite, mem_ofPred_eq, mem_singleton_iff]
  constructor
  · rintro ⟨_, hmin⟩
    cases x with
    | mk xv =>
      cases xv with
      | none => rfl
      | some b =>
        exfalso
        let a : AlexOrd α := ⟨b⟩
        have hβlt : Order.succ a.ord < α := hα.succ_lt a.ord_lt
        refine hmin (Order.succ a.ord) hβlt ?_
        intro U hUo hxU
        refine ⟨limUp a, isOpen_limUp a, mem_limUp_self a,
          fun y hy ↦ hUo.1 (ofAlex a) hxU y hy,
          fun h0 ↦ absurd h0 (ne_of_gt (ord_succ_pos a.ord)), fun _ ↦ ?_⟩
        refine ⟨a.ord, Order.lt_succ a.ord, ?_⟩
        rw [transfiniteSmallIndLe_frontier_limUp_iff, AlexOrd.transfiniteSmallIndLe_iff]
        exact ord_le_add_left 1 a.ord
  · rintro rfl
    refine ⟨?_, ?_⟩
    · intro U hUo htopU
      obtain ⟨a, rfl⟩ := eq_limUp_of_isOpen_nonempty hUo ⟨top, htopU⟩
      refine ⟨limUp a, isOpen_limUp a, mem_limUp_top a, subset_rfl,
        fun h0 ↦ absurd h0 (ne_of_gt hα.bot_lt), fun _ ↦ ?_⟩
      refine ⟨a.ord, a.ord_lt, ?_⟩
      rw [transfiniteSmallIndLe_frontier_limUp_iff, AlexOrd.transfiniteSmallIndLe_iff]
      exact ord_le_add_left 1 a.ord
    · intro β hβα hAt
      have h1β : (1 : Ordinal.{0}) + β < α := one_add_lt_of_isSuccLimit hα hβα
      have hsucc : Order.succ (1 + β) < α := hα.succ_lt h1β
      let a : AlexOrd α := AlexOrd.ofOrd hsucc
      obtain ⟨V, hVo, htopV, hVsub, h0, hpos⟩ := hAt (limUp a) (isOpen_limUp a) (mem_limUp_top a)
      obtain ⟨b, rfl⟩ := eq_limUp_of_isOpen_nonempty hVo ⟨top, htopV⟩
      have hab : a.ord ≤ b.ord := hVsub (mem_limUp_self b)
      rw [AlexOrd.ord_ofOrd] at hab
      have h0le : (0 : Ordinal.{0}) ≤ β := bot_le
      rcases eq_or_lt_of_le h0le with hβ0 | hβpos
      · have hempty := h0 hβ0.symm
        rw [frontier_limUp] at hempty
        have h0lt : (0 : Ordinal.{0}) < b.ord := lt_of_lt_of_le (ord_succ_pos _) hab
        have hmem : ofAlex (hα := hα) (AlexOrd.ofOrd hα.bot_lt) ∈
            ({z : LimAlexOrd α hα | z.ord < b.ord} : Set _) := by
          simp only [bot_eq_zero', mem_ofPred_eq, ord_ofAlex, AlexOrd.ord_ofOrd, h0lt]
        rw [hempty] at hmem
        exact hmem
      · obtain ⟨ξ, hξβ, hdim⟩ := hpos hβpos
        rw [transfiniteSmallIndLe_frontier_limUp_iff, AlexOrd.transfiniteSmallIndLe_iff] at hdim
        have hlt : 1 + ξ < Order.succ (1 + β) :=
          lt_trans ((add_lt_add_iff_left 1).mpr hξβ) (Order.lt_succ (1 + β))
        exact not_lt_of_ge (le_trans hab hdim) hlt

end LimAlexOrd

end LimitAlexandroff

section BaseSpaces

/-- For every ordinal `α`, there is a compact `T₀`-space `Y` with `TransfiniteSmallIndEq α Y`
and `#(dimKernelTransfinite α Y) = 1`. -/
lemma exists_base_space (α : Ordinal.{0}) :
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T0Space Y ∧
      TransfiniteSmallIndEq α Y ∧ #(dimKernelTransfinite α Y) = 1 := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit α with rfl | ⟨β, hβ⟩ | hlim
  · refine ⟨Unit, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
    · refine ⟨⟨fun η S ↦ η = 0 → S = ∅,
        fun h ↦ by simp only [add_zero, one_ne_zero] at h, fun S hS ↦ hS rfl, ?_⟩, fun _ ↦ ⟨()⟩,
        fun β hβ ↦ absurd hβ (not_lt_of_ge bot_le)⟩
      intro η S hη _ x hxS U hUo hxU
      refine ⟨U, hUo, hxU, subset_rfl, 0, hη, fun _ ↦ ?_⟩
      ext y
      simp only [Set.mem_sdiff, mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _
      have hyx : y = x := Subsingleton.elim y x
      exact fun hnot ↦ hnot (hyx ▸ hxU)
    · have hkern : dimKernelTransfinite 0 Unit = {()} := by
        ext u
        simp only [dimKernelTransfinite, mem_ofPred_eq, mem_singleton_iff]
        refine ⟨fun _ ↦ trivial, fun _ ↦ ⟨?_, fun β hβ ↦ absurd hβ (not_lt_of_ge bot_le)⟩⟩
        intro U hUo huU
        refine ⟨U, hUo, huU, subset_rfl, fun _ ↦ ?_, fun h0 ↦ absurd h0 (lt_irrefl 0)⟩
        rw [hUo.frontier_eq]
        ext y
        simp only [Set.mem_sdiff, mem_empty_iff_false, iff_false, not_and, not_not]
        intro _
        exact Subsingleton.elim y u ▸ huU
      rw [hkern, Cardinal.mk_singleton]
  · have hαeq : α = β + 1 := by rw [← hβ, Order.succ_eq_add_one]
    rw [hαeq]
    have hpos : (0 : Ordinal.{0}) < 1 + (β + 1) :=
      lt_of_lt_of_le (by simp only [Order.lt_one_iff]) (ord_le_add_right 1 (β + 1))
    obtain ⟨top, htop⟩ := AlexOrd.dimKernelTransfinite_succ β
    refine ⟨AlexOrd (1 + (β + 1)), inferInstance, AlexOrd.compactSpace_of_pos hpos, inferInstance,
      AlexOrd.transfiniteSmallIndEq_one_add (β + 1), ?_⟩
    rw [htop, Cardinal.mk_singleton]
  · refine ⟨LimAlexOrd α hlim, inferInstance, LimAlexOrd.compactSpace, inferInstance,
      LimAlexOrd.transfiniteSmallIndEq, ?_⟩
    rw [LimAlexOrd.dimKernelTransfinite_eq, Cardinal.mk_singleton]

/-- For every cardinal `ν ≥ 1`, there is a compact `T₀`-space `K` with a clopen base and
`#K = ν`. -/
lemma exists_clopenBase_compact_card {ν : Cardinal.{0}} (hν : 1 ≤ ν) :
    ∃ (K : Type) (_ : TopologicalSpace K),
      CompactSpace K ∧ T0Space K ∧ HasClopenBase K ∧ #K = ν := by
  by_cases hfin : ν < ℵ₀
  · obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.mp hfin
    refine ⟨Fin n, ⊥, Finite.compactSpace, inferInstance, ?_, by simp⟩
    intro k U _ hkU
    exact ⟨{k}, ⟨isClosed_discrete _, isOpen_discrete _⟩, rfl, singleton_subset_iff.mpr hkU⟩
  · have hinf : ℵ₀ ≤ ν := not_lt.mp hfin
    let _ : TopologicalSpace ν.out := ⊥
    have _ : DiscreteTopology ν.out := ⟨rfl⟩
    refine ⟨OnePoint ν.out, inferInstance, inferInstance, ?_, ?_, ?_⟩
    · refine ⟨fun a b h ↦ ?_⟩
      cases a with
      | infty =>
        cases b with
        | infty => rfl
        | coe y =>
          have hopen : IsOpen ({(y : OnePoint ν.out)} : Set (OnePoint ν.out)) := by
            rw [← Set.image_singleton]
            exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
          have hmem := (h.mem_open_iff hopen).mpr rfl
          exact absurd hmem (OnePoint.infty_ne_coe y)
      | coe x =>
        have hopen : IsOpen ({(x : OnePoint ν.out)} : Set (OnePoint ν.out)) := by
          rw [← Set.image_singleton]
          exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
        exact ((h.mem_open_iff hopen).mp rfl).symm
    · intro k U hUo hkU
      cases k with
      | coe x =>
        have hopen : IsOpen ({(x : OnePoint ν.out)} : Set (OnePoint ν.out)) := by
          rw [← Set.image_singleton]
          exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
        have hclosed : IsClosed ({(x : OnePoint ν.out)} : Set (OnePoint ν.out)) := by
          rw [← isOpen_compl_iff, OnePoint.isOpen_iff_of_mem (by simp [OnePoint.infty_ne_coe])]
          have hpre : ((↑) : ν.out → OnePoint ν.out) ⁻¹' {(x : OnePoint ν.out)}ᶜ = {x}ᶜ := by
            ext y; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
                OnePoint.some_eq_iff]
          rw [hpre, compl_compl]
          exact ⟨isClosed_discrete _, isCompact_singleton⟩
        exact ⟨{(x : OnePoint ν.out)}, ⟨hclosed, hopen⟩, rfl, singleton_subset_iff.mpr hkU⟩
      | infty =>
        have hclosed : IsClosed U := by
          rw [← isOpen_compl_iff]
          have hsub : Uᶜ = ((↑) : ν.out → OnePoint ν.out) ''
              (((↑) : ν.out → OnePoint ν.out) ⁻¹' Uᶜ) := by
            ext z
            cases z with
            | infty => simp only [mem_compl_iff, hkU, not_true_eq_false, preimage_compl, mem_image,
                mem_preimage, OnePoint.coe_ne_infty, and_false, exists_false]
            | coe x => simp only [mem_compl_iff, preimage_compl, mem_image, mem_preimage,
                OnePoint.some_eq_iff, exists_eq_right]
          rw [hsub]
          exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
        exact ⟨U, ⟨hclosed, hUo⟩, hkU, subset_rfl⟩
    · have heq : OnePoint ν.out = Option ν.out := rfl
      rw [heq, Cardinal.mk_option, Cardinal.mk_out, Cardinal.add_one_eq hinf]

end BaseSpaces

/-- **TBE-OP-4615** is true: for every ordinal `α` and every cardinal `ν ≥ 1`, there exists a
compact `T₀`-space `X` with `ind(X) = α` and `#(K(X)) = ν`. -/
theorem proved : QagtPartQ2.MegaritisCompactPrescribedIndAndKernelCard := by
  intro α ν hν
  obtain ⟨Y, _, hYcomp, hYT0, hYind, hYkern⟩ := exists_base_space α
  obtain ⟨K, _, hKcomp, hKT0, hKbase, hKcard⟩ := exists_clopenBase_compact_card hν
  have hKne : Nonempty K := by
    rw [← Cardinal.mk_ne_zero_iff, hKcard]
    exact ne_of_gt (lt_of_lt_of_le zero_lt_one hν)
  obtain ⟨k₀⟩ := hKne
  refine ⟨K × Y, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · refine ⟨transfiniteSmallIndLe_prod_of_clopenBase hKbase hYind.1, ?_, ?_⟩
    · intro hα0
      obtain ⟨y₀⟩ := hYind.2.1 hα0
      exact ⟨(k₀, y₀)⟩
    · intro β hβα hle
      have he_ind : Topology.IsInducing (fun y : Y ↦ (k₀, y)) := by
        rw [Topology.isInducing_iff]
        ext s
        constructor
        · intro hs; exact ⟨univ ×ˢ s, isOpen_univ.prod hs, by ext y; simp⟩
        · rintro ⟨t, ht, rfl⟩; exact ht.preimage (continuous_const.prodMk continuous_id)
      exact hYind.2.2 β hβα (transfiniteSmallIndLe_of_isInducing he_ind hle)
  · rw [dimKernelTransfinite_prod_of_clopenBase hKbase α,
      Cardinal.mk_congr (Equiv.Set.prod univ (dimKernelTransfinite α Y)),
      Cardinal.mk_prod, Cardinal.mk_univ, Cardinal.lift_id, Cardinal.lift_id,
      hKcard, hYkern, mul_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp4615

end
end _Consolidated_001

-- Source: TbeOp4668.lean
section _Consolidated_002

/-!
# TBE-OP-4668: A union of two homeomorphic images of Vitali sets can have the Baire property

We disprove `QagtPartQ2.ChatyrkoNyagahakwaHomeoImagesVitaliUnionNoBaireProperty`
(Chatyrko and Nyagahakwa, *Vitali selectors in topological groups and related semigroups of sets*,
QAGT 33(2), Question 3.1, p. 97).

## Counterexample

Take `G = ℝ`, `Q = ℚ`, and `n = 0` (two homeomorphisms `id` and `f : ℝ ≃ₜ ℝ`).
On the nonempty complete metric space `H = {f : ℝ ≃ₜ ℝ | ∃ C, ∀ x, |f x - x| ≤ C}` with metric
`d(f, g) = sup_x |f x - g x| + sup_x |f⁻¹ x - g⁻¹ x|`, every nonempty alternating word `w` in
`g_q(x) = x + q` (`q ∈ ℚ \ {0}`) and `h_r(x) = f(f⁻¹(x) + r)` (`r ∈ ℚ \ {0}`) and every rational
open interval `(a, b)` defines an open dense set `U(w, a, b) = {f ∈ H | ∃ x ∈ (a, b), w_f(x) ≠ x}`
(proved by strong induction on `|w|`, using conjugation for odd/L-starting words and a local
piecewise-linear tent perturbation for even `R..L` words).

By the Baire Category Theorem in `H`, pick `f ∈ ⋂ U(w, a, b)`. Then `M = ⋃_{w ≠ ε} Fix(w_f)` is
meagre in `ℝ`, and on `E = ℝ \ M` the bipartite graph between `ℝ / ℚ` and `f(ℝ / ℚ)` with edge
set `E` is a simple forest. Orienting every edge toward a chosen root in its component splits
`E = A ∪ B` with `A` and `f⁻¹(B)` each meeting every `ℚ`-coset in at most one point. Extending them
to Vitali `ℚ`-selectors `V₀, V₁` yields `E ⊆ V₀ ∪ f(V₁)`, so `(V₀ ∪ f(V₁))ᶜ ⊆ M` is meagre and
`V₀ ∪ f(V₁)` has the Baire property (witnessed by `U = univ`).

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4668

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter

/-! ### 1. Complete metric space of bounded-displacement homeomorphisms of `ℝ` -/

/-- Homeomorphisms `f : ℝ ≃ₜ ℝ` of bounded displacement `sup_x |f x - x| < ∞`. -/
@[ext]
structure BddHomeo where
  /-- The underlying homeomorphism `ℝ ≃ₜ ℝ`. -/
  toHomeomorph : ℝ ≃ₜ ℝ
  /-- Bounded displacement bound. -/
  bdd : ∃ C : ℝ, ∀ x : ℝ, |toHomeomorph x - x| ≤ C

instance : Inhabited BddHomeo :=
  ⟨⟨Homeomorph.refl ℝ, ⟨0, fun x => by simp⟩⟩⟩

private lemma bddHomeo_symm_bdd (f : BddHomeo) :
    ∃ C : ℝ, ∀ x : ℝ, |f.toHomeomorph.symm x - x| ≤ C := by
  rcases f.bdd with ⟨C, hC⟩
  refine ⟨C, fun x => ?_⟩
  have h := hC (f.toHomeomorph.symm x)
  rw [f.toHomeomorph.apply_symm_apply, abs_sub_comm] at h
  exact h

private lemma bddAbove_fwd (f g : BddHomeo) :
    BddAbove (range fun x : ℝ => |f.toHomeomorph x - g.toHomeomorph x|) := by
  rcases f.bdd with ⟨Cf, hCf⟩
  rcases g.bdd with ⟨Cg, hCg⟩
  refine ⟨Cf + Cg, ?_⟩
  rintro _ ⟨x, rfl⟩
  calc |f.toHomeomorph x - g.toHomeomorph x|
      = |(f.toHomeomorph x - x) + (x - g.toHomeomorph x)| := by ring_nf
    _ ≤ |f.toHomeomorph x - x| + |x - g.toHomeomorph x| := abs_add_le _ _
    _ = |f.toHomeomorph x - x| + |g.toHomeomorph x - x| := by rw [abs_sub_comm x]
    _ ≤ Cf + Cg := add_le_add (hCf x) (hCg x)

private lemma bddAbove_bwd (f g : BddHomeo) :
    BddAbove (range fun x : ℝ => |f.toHomeomorph.symm x - g.toHomeomorph.symm x|) := by
  rcases bddHomeo_symm_bdd f with ⟨Cf, hCf⟩
  rcases bddHomeo_symm_bdd g with ⟨Cg, hCg⟩
  refine ⟨Cf + Cg, ?_⟩
  rintro _ ⟨x, rfl⟩
  calc |f.toHomeomorph.symm x - g.toHomeomorph.symm x|
      = |(f.toHomeomorph.symm x - x) + (x - g.toHomeomorph.symm x)| := by ring_nf
    _ ≤ |f.toHomeomorph.symm x - x| + |x - g.toHomeomorph.symm x| := abs_add_le _ _
    _ = |f.toHomeomorph.symm x - x| + |g.toHomeomorph.symm x - x| := by rw [abs_sub_comm x]
    _ ≤ Cf + Cg := add_le_add (hCf x) (hCg x)

/-- Forward uniform distance `sup_x |f x - g x|`. -/
def distFwd (f g : BddHomeo) : ℝ :=
  ⨆ x : ℝ, |f.toHomeomorph x - g.toHomeomorph x|

/-- Backward uniform distance `sup_x |f⁻¹ x - g⁻¹ x|`. -/
def distBwd (f g : BddHomeo) : ℝ :=
  ⨆ x : ℝ, |f.toHomeomorph.symm x - g.toHomeomorph.symm x|

private lemma le_distFwd (f g : BddHomeo) (x : ℝ) :
    |f.toHomeomorph x - g.toHomeomorph x| ≤ distFwd f g :=
  le_ciSup (bddAbove_fwd f g) x

private lemma le_distBwd (f g : BddHomeo) (x : ℝ) :
    |f.toHomeomorph.symm x - g.toHomeomorph.symm x| ≤ distBwd f g :=
  le_ciSup (bddAbove_bwd f g) x

private lemma distFwd_nonneg (f g : BddHomeo) : 0 ≤ distFwd f g :=
  le_trans (abs_nonneg _) (le_distFwd f g 0)

private lemma distBwd_nonneg (f g : BddHomeo) : 0 ≤ distBwd f g :=
  le_trans (abs_nonneg _) (le_distBwd f g 0)

private lemma distFwd_le_iff {f g : BddHomeo} {C : ℝ} :
    distFwd f g ≤ C ↔ ∀ x : ℝ, |f.toHomeomorph x - g.toHomeomorph x| ≤ C := by
  constructor
  · intro h x; exact le_trans (le_distFwd f g x) h
  · intro h; exact ciSup_le h

private lemma distBwd_le_iff {f g : BddHomeo} {C : ℝ} :
    distBwd f g ≤ C ↔ ∀ x : ℝ, |f.toHomeomorph.symm x - g.toHomeomorph.symm x| ≤ C := by
  constructor
  · intro h x; exact le_trans (le_distBwd f g x) h
  · intro h; exact ciSup_le h

private lemma distFwd_self (f : BddHomeo) : distFwd f f = 0 := by
  apply le_antisymm _ (distFwd_nonneg f f)
  exact ciSup_le fun x => by simp only [sub_self, abs_zero, Std.le_refl]

private lemma distBwd_self (f : BddHomeo) : distBwd f f = 0 := by
  apply le_antisymm _ (distBwd_nonneg f f)
  exact ciSup_le fun x => by simp only [sub_self, abs_zero, Std.le_refl]

private lemma distFwd_comm (f g : BddHomeo) : distFwd f g = distFwd g f := by
  simp only [distFwd, abs_sub_comm]

private lemma distBwd_comm (f g : BddHomeo) : distBwd f g = distBwd g f := by
  simp only [distBwd, abs_sub_comm]

private lemma distFwd_triangle (f g h : BddHomeo) :
    distFwd f h ≤ distFwd f g + distFwd g h := by
  refine ciSup_le fun x => ?_
  calc |f.toHomeomorph x - h.toHomeomorph x|
      = |(f.toHomeomorph x - g.toHomeomorph x) + (g.toHomeomorph x - h.toHomeomorph x)| := by
        ring_nf
    _ ≤ |f.toHomeomorph x - g.toHomeomorph x| + |g.toHomeomorph x - h.toHomeomorph x| :=
        abs_add_le _ _
    _ ≤ distFwd f g + distFwd g h := add_le_add (le_distFwd f g x) (le_distFwd g h x)

private lemma distBwd_triangle (f g h : BddHomeo) :
    distBwd f h ≤ distBwd f g + distBwd g h := by
  refine ciSup_le fun x => ?_
  calc |f.toHomeomorph.symm x - h.toHomeomorph.symm x|
      = |(f.toHomeomorph.symm x - g.toHomeomorph.symm x) +
          (g.toHomeomorph.symm x - h.toHomeomorph.symm x)| := by ring_nf
    _ ≤ |f.toHomeomorph.symm x - g.toHomeomorph.symm x| +
          |g.toHomeomorph.symm x - h.toHomeomorph.symm x| := abs_add_le _ _
    _ ≤ distBwd f g + distBwd g h := add_le_add (le_distBwd f g x) (le_distBwd g h x)

instance : MetricSpace BddHomeo where
  dist f g := distFwd f g + distBwd f g
  dist_self f := by simp only [distFwd_self, distBwd_self, add_zero]
  dist_comm f g := by rw [distFwd_comm, distBwd_comm]
  dist_triangle f g h := by linarith [distFwd_triangle f g h, distBwd_triangle f g h]
  eq_of_dist_eq_zero {f g} hfg := by
    have hf0 : distFwd f g = 0 := le_antisymm (by linarith [distBwd_nonneg f g])
      (distFwd_nonneg f g)
    apply BddHomeo.ext
    apply Homeomorph.ext
    intro x
    have hx : |f.toHomeomorph x - g.toHomeomorph x| ≤ 0 := hf0 ▸ le_distFwd f g x
    exact sub_eq_zero.mp (abs_nonpos_iff.mp hx)

private lemma dist_bddHomeo_eq (f g : BddHomeo) :
    dist f g = distFwd f g + distBwd f g := rfl

private lemma abs_apply_sub_le_dist (f g : BddHomeo) (x : ℝ) :
    |f.toHomeomorph x - g.toHomeomorph x| ≤ dist f g := by
  rw [dist_bddHomeo_eq]
  linarith [le_distFwd f g x, distBwd_nonneg f g]

private lemma abs_symm_sub_le_dist (f g : BddHomeo) (x : ℝ) :
    |f.toHomeomorph.symm x - g.toHomeomorph.symm x| ≤ dist f g := by
  rw [dist_bddHomeo_eq]
  linarith [le_distBwd f g x, distFwd_nonneg f g]

/-- Uniform limit of a uniformly Cauchy sequence of functions `ℕ → ℝ → ℝ`. -/
private lemma exists_uniform_limit (F : ℕ → ℝ → ℝ) (hcont : ∀ n, Continuous (F n))
    (hcauchy : ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x, |F m x - F n x| ≤ ε) :
    ∃ L : ℝ → ℝ, Continuous L ∧ ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ x, |F n x - L x| ≤ ε := by
  have hpt : ∀ x : ℝ, ∃ y : ℝ, Tendsto (fun n => F n x) atTop (𝓝 y) := fun x => by
    apply cauchySeq_tendsto_of_complete
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := hcauchy (ε / 2) (half_pos hε)
    exact ⟨N, fun m hm n hn => by
      rw [Real.dist_eq]
      exact lt_of_le_of_lt (hN m hm n hn x) (half_lt_self hε)⟩
  choose L hL using hpt
  have hunif : ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ x, |F n x - L x| ≤ ε := fun ε hε => by
    obtain ⟨N, hN⟩ := hcauchy ε hε
    refine ⟨N, fun n hn x => ?_⟩
    have hlim : Tendsto (fun m => |F n x - F m x|) atTop (𝓝 |F n x - L x|) :=
      ((tendsto_const_nhds.sub (hL x)).abs)
    exact le_of_tendsto hlim (eventually_atTop.mpr ⟨N, fun m hm => hN n hn m hm x⟩)
  have hLcont : Continuous L := by
    rw [Metric.continuous_iff]
    intro x ε hε
    obtain ⟨N, hN⟩ := hunif (ε / 3) (by positivity)
    obtain ⟨δ, hδ, hFN⟩ := Metric.continuous_iff.mp (hcont N) x (ε / 3) (by positivity)
    refine ⟨δ, hδ, fun y hy => ?_⟩
    rw [Real.dist_eq]
    have h1 : |L y - F N y| ≤ ε / 3 := by rw [abs_sub_comm]; exact hN N le_rfl y
    have h2 : |F N y - F N x| < ε / 3 := by simpa only [Real.dist_eq] using hFN y hy
    have h3 : |F N x - L x| ≤ ε / 3 := hN N le_rfl x
    have htri1 : |L y - F N x| ≤ |L y - F N y| + |F N y - F N x| := by
      have : L y - F N x = (L y - F N y) + (F N y - F N x) := by ring
      rw [this]; exact abs_add_le _ _
    have htri2 : |L y - L x| ≤ |L y - F N x| + |F N x - L x| := by
      have : L y - L x = (L y - F N x) + (F N x - L x) := by ring
      rw [this]; exact abs_add_le _ _
    linarith
  exact ⟨L, hLcont, hunif⟩

instance : CompleteSpace BddHomeo := by
  refine Metric.complete_of_cauchySeq_tendsto fun u hu => ?_
  have hcauchy_fwd : ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x,
      |(u m).toHomeomorph x - (u n).toHomeomorph x| ≤ ε := fun ε hε => by
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    exact ⟨N, fun m hm n hn x => le_of_lt (lt_of_le_of_lt (abs_apply_sub_le_dist (u m) (u n) x)
      (hN m hm n hn))⟩
  have hcauchy_bwd : ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x,
      |(u m).toHomeomorph.symm x - (u n).toHomeomorph.symm x| ≤ ε := fun ε hε => by
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    exact ⟨N, fun m hm n hn x => le_of_lt (lt_of_le_of_lt (abs_symm_sub_le_dist (u m) (u n) x)
      (hN m hm n hn))⟩
  obtain ⟨F, hFcont, hFunif⟩ :=
    exists_uniform_limit (fun n => (u n).toHomeomorph) (fun n => (u n).toHomeomorph.continuous)
      hcauchy_fwd
  obtain ⟨G, hGcont, hGunif⟩ :=
    exists_uniform_limit (fun n => (u n).toHomeomorph.symm)
      (fun n => (u n).toHomeomorph.continuous_invFun) hcauchy_bwd
  have hFG : ∀ x, F (G x) = x := fun x => by
    apply eq_of_forall_dist_le
    intro ε hε
    rw [Real.dist_eq]
    obtain ⟨δ, hδ, hFc⟩ := Metric.continuous_iff.mp hFcont (G x) (ε / 2) (half_pos hε)
    obtain ⟨N₁, hN₁⟩ := hFunif (ε / 2) (half_pos hε)
    obtain ⟨N₂, hN₂⟩ := hGunif (δ / 2) (half_pos hδ)
    let N := max N₁ N₂
    have h1 : |F (G x) - F ((u N).toHomeomorph.symm x)| < ε / 2 := by
      have hlt : dist ((u N).toHomeomorph.symm x) (G x) < δ := by
        rw [Real.dist_eq]
        exact lt_of_le_of_lt (hN₂ N (le_max_right _ _) x) (half_lt_self hδ)
      rw [abs_sub_comm]
      simpa only [gt_iff_lt, Real.dist_eq] using hFc ((u N).toHomeomorph.symm x) hlt
    have h2 : |F ((u N).toHomeomorph.symm x) - x| ≤ ε / 2 := by
      rw [abs_sub_comm]
      have h := hN₁ N (le_max_left _ _) ((u N).toHomeomorph.symm x)
      rwa [(u N).toHomeomorph.apply_symm_apply] at h
    have htri : |F (G x) - x| ≤ |F (G x) - F ((u N).toHomeomorph.symm x)| +
        |F ((u N).toHomeomorph.symm x) - x| := by
      have : F (G x) - x = (F (G x) - F ((u N).toHomeomorph.symm x)) +
          (F ((u N).toHomeomorph.symm x) - x) := by ring
      rw [this]; exact abs_add_le _ _
    linarith
  have hGF : ∀ x, G (F x) = x := fun x => by
    apply eq_of_forall_dist_le
    intro ε hε
    rw [Real.dist_eq]
    obtain ⟨δ, hδ, hGc⟩ := Metric.continuous_iff.mp hGcont (F x) (ε / 2) (half_pos hε)
    obtain ⟨N₁, hN₁⟩ := hGunif (ε / 2) (half_pos hε)
    obtain ⟨N₂, hN₂⟩ := hFunif (δ / 2) (half_pos hδ)
    let N := max N₁ N₂
    have h1 : |G (F x) - G ((u N).toHomeomorph x)| < ε / 2 := by
      have hlt : dist ((u N).toHomeomorph x) (F x) < δ := by
        rw [Real.dist_eq]
        exact lt_of_le_of_lt (hN₂ N (le_max_right _ _) x) (half_lt_self hδ)
      rw [abs_sub_comm]
      simpa only [gt_iff_lt, Real.dist_eq] using hGc ((u N).toHomeomorph x) hlt
    have h2 : |G ((u N).toHomeomorph x) - x| ≤ ε / 2 := by
      rw [abs_sub_comm]
      have h := hN₁ N (le_max_left _ _) ((u N).toHomeomorph x)
      rwa [(u N).toHomeomorph.symm_apply_apply] at h
    have htri : |G (F x) - x| ≤ |G (F x) - G ((u N).toHomeomorph x)| +
        |G ((u N).toHomeomorph x) - x| := by
      have : G (F x) - x = (G (F x) - G ((u N).toHomeomorph x)) +
          (G ((u N).toHomeomorph x) - x) := by ring
      rw [this]; exact abs_add_le _ _
    linarith
  have hFbdd : ∃ C : ℝ, ∀ x : ℝ, |F x - x| ≤ C := by
    obtain ⟨N, hN⟩ := hFunif 1 zero_lt_one
    rcases (u N).bdd with ⟨C, hC⟩
    refine ⟨C + 1, fun x => ?_⟩
    calc |F x - x|
        = |(F x - (u N).toHomeomorph x) + ((u N).toHomeomorph x - x)| := by ring_nf
      _ ≤ |F x - (u N).toHomeomorph x| + |(u N).toHomeomorph x - x| := abs_add_le _ _
      _ = |(u N).toHomeomorph x - F x| + |(u N).toHomeomorph x - x| := by rw [abs_sub_comm (F x)]
      _ ≤ 1 + C := add_le_add (hN N le_rfl x) (hC x)
      _ = C + 1 := add_comm _ _
  let lim : BddHomeo := ⟨⟨⟨F, G, hGF, hFG⟩, hFcont, hGcont⟩, hFbdd⟩
  refine ⟨lim, Metric.tendsto_atTop.mpr fun ε hε => ?_⟩
  obtain ⟨N₁, hN₁⟩ := hFunif (ε / 4) (by positivity)
  obtain ⟨N₂, hN₂⟩ := hGunif (ε / 4) (by positivity)
  refine ⟨max N₁ N₂, fun n hn => ?_⟩
  rw [dist_bddHomeo_eq]
  have h1 : distFwd (u n) lim ≤ ε / 4 :=
    distFwd_le_iff.mpr (hN₁ n (le_of_max_le_left hn))
  have h2 : distBwd (u n) lim ≤ ε / 4 :=
    distBwd_le_iff.mpr (hN₂ n (le_of_max_le_right hn))
  linarith

/-! ### 2. Alternating words and joint continuity of evaluation -/

/-- The two sides of an alternating word (`L` for `x ↦ x + q`, `R` for `x ↦ f(f⁻¹(x) + r)`). -/
inductive Side where
  | L
  | R
  deriving DecidableEq

/-- A nonzero rational number. -/
abbrev Qnz := {q : ℚ // q ≠ 0}

/-- One step of an alternating word. -/
abbrev Step := Side × Qnz

/-- Adjacent steps in `w` have opposite `Side`s. -/
def IsAltChain : List Step → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.1 ≠ b.1 ∧ IsAltChain (b :: rest)

/-- A nonempty alternating word in `L` and `R`. -/
def IsAltWord (w : List Step) : Prop :=
  w ≠ [] ∧ IsAltChain w

private lemma isAltChain_append_iff {l₁ l₂ : List Step} :
    IsAltChain (l₁ ++ l₂) ↔
      IsAltChain l₁ ∧ IsAltChain l₂ ∧
        ∀ a b, l₁.getLast? = some a → l₂.head? = some b → a.1 ≠ b.1 := by
  induction l₁ with
  | nil => simp only [List.nil_append, IsAltChain, List.getLast?_nil, reduceCtorEq, ne_eq,
      IsEmpty.forall_iff, implies_true, and_true, true_and]
  | cons x xs ih =>
    cases xs with
    | nil =>
      cases l₂ with
      | nil => simp only [List.append_nil, IsAltChain, List.getLast?_singleton, Option.some.injEq,
          List.head?_nil, reduceCtorEq, ne_eq, IsEmpty.forall_iff, implies_true, and_self]
      | cons y ys => simp [IsAltChain]; tauto
    | cons x' xs' =>
      simp only [List.cons_append, IsAltChain, List.getLast?_cons_cons]
      rw [← List.cons_append, ih]
      tauto

private lemma isAltChain_parity : ∀ (l : List Step), IsAltChain l →
    ∀ a b, l.head? = some a → l.getLast? = some b →
      (Even l.length → a.1 ≠ b.1) ∧ (Odd l.length → a.1 = b.1) := by
  intro l
  induction l with
  | nil => intro _ _ _ h; simp only [List.head?_nil, reduceCtorEq] at h
  | cons x xs ih =>
    intro hcl a b ha hb
    simp only [List.head?_cons, Option.some.injEq] at ha; subst ha
    cases xs with
    | nil =>
      simp only [List.getLast?_singleton, Option.some.injEq] at hb; subst hb
      exact ⟨fun h => by simp at h, fun _ => rfl⟩
    | cons y ys =>
      have hxy : x.1 ≠ y.1 := hcl.1
      have ih' := ih hcl.2 y b rfl (by simpa only [List.getLast?_cons_cons] using hb)
      constructor
      · intro hev
        have hodd : Odd (y :: ys).length := by
          rcases hev with ⟨k, hk⟩
          simp only [List.length_cons] at hk ⊢
          exact ⟨k - 1, by omega⟩
        have := ih'.2 hodd
        rwa [← this]
      · intro hodd
        have hev : Even (y :: ys).length := by
          rcases hodd with ⟨k, hk⟩
          simp only [List.length_cons] at hk ⊢
          exact ⟨k, by omega⟩
        have hne := ih'.1 hev
        cases h1 : x.1 <;> cases h2 : y.1 <;> cases h3 : b.1 <;> simp_all

private lemma countable_side : Countable Side := by
  have hinj : Function.Injective (fun s : Side => match s with | .L => false | .R => true) := by
    intro a b h; cases a <;> cases b <;> simp_all
  exact Function.Injective.countable hinj

private lemma countable_step : Countable Step := by
  have : Countable Side := countable_side
  infer_instance

/-- Action of a single step on `ℝ` for `f : BddHomeo`. -/
def evalStep (f : BddHomeo) : Step → ℝ ≃ₜ ℝ
  | (.L, q) => Homeomorph.addRight (q.val : ℝ)
  | (.R, r) => f.toHomeomorph.symm.trans ((Homeomorph.addRight (r.val : ℝ)).trans f.toHomeomorph)

/-- Action of a word (applied right-to-left) on `ℝ`. -/
def evalWord (f : BddHomeo) : List Step → ℝ ≃ₜ ℝ
  | [] => Homeomorph.refl ℝ
  | s :: ws => (evalWord f ws).trans (evalStep f s)

@[simp]
private lemma evalWord_nil (f : BddHomeo) (x : ℝ) : evalWord f [] x = x := rfl

@[simp]
private lemma evalWord_cons (f : BddHomeo) (s : Step) (ws : List Step) (x : ℝ) :
    evalWord f (s :: ws) x = evalStep f s (evalWord f ws x) := rfl

private lemma evalWord_append (f : BddHomeo) (w₁ w₂ : List Step) (x : ℝ) :
    evalWord f (w₁ ++ w₂) x = evalWord f w₁ (evalWord f w₂ x) := by
  induction w₁ with
  | nil => rfl
  | cons s ws ih => simp only [List.cons_append, evalWord_cons, ih]

private lemma continuous_bddHomeo_eval :
    Continuous (fun p : BddHomeo × ℝ => p.1.toHomeomorph p.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, x⟩ ε hε
  obtain ⟨δ, hδ, hfc⟩ := Metric.continuous_iff.mp f.toHomeomorph.continuous x (ε / 2) (half_pos hε)
  refine ⟨min δ (ε / 2), lt_min hδ (half_pos hε), ?_⟩
  rintro ⟨g, y⟩ hgy
  rw [Prod.dist_eq, max_lt_iff] at hgy
  have h1 : |g.toHomeomorph y - f.toHomeomorph y| < ε / 2 :=
    lt_of_le_of_lt (abs_apply_sub_le_dist g f y) (lt_of_lt_of_le hgy.1 (min_le_right _ _))
  have h2 : |f.toHomeomorph y - f.toHomeomorph x| < ε / 2 := by
    simpa only [Real.dist_eq] using hfc y (lt_of_lt_of_le hgy.2 (min_le_left _ _))
  rw [Real.dist_eq]
  calc |g.toHomeomorph y - f.toHomeomorph x|
      = |(g.toHomeomorph y - f.toHomeomorph y) + (f.toHomeomorph y - f.toHomeomorph x)| := by
        ring_nf
    _ ≤ |g.toHomeomorph y - f.toHomeomorph y| + |f.toHomeomorph y - f.toHomeomorph x| :=
        abs_add_le _ _
    _ < ε / 2 + ε / 2 := add_lt_add h1 h2
    _ = ε := add_halves ε

private lemma continuous_bddHomeo_symm_eval :
    Continuous (fun p : BddHomeo × ℝ => p.1.toHomeomorph.symm p.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, x⟩ ε hε
  obtain ⟨δ, hδ, hfc⟩ :=
    Metric.continuous_iff.mp f.toHomeomorph.continuous_invFun x (ε / 2) (half_pos hε)
  refine ⟨min δ (ε / 2), lt_min hδ (half_pos hε), ?_⟩
  rintro ⟨g, y⟩ hgy
  rw [Prod.dist_eq, max_lt_iff] at hgy
  have h1 : |g.toHomeomorph.symm y - f.toHomeomorph.symm y| < ε / 2 :=
    lt_of_le_of_lt (abs_symm_sub_le_dist g f y) (lt_of_lt_of_le hgy.1 (min_le_right _ _))
  have h2 : |f.toHomeomorph.symm y - f.toHomeomorph.symm x| < ε / 2 := by
    simpa only [Equiv.invFun_as_coe, Homeomorph.coe_symm_toEquiv,
        Real.dist_eq] using hfc y (lt_of_lt_of_le hgy.2 (min_le_left _ _))
  rw [Real.dist_eq]
  calc |g.toHomeomorph.symm y - f.toHomeomorph.symm x|
      = |(g.toHomeomorph.symm y - f.toHomeomorph.symm y) +
          (f.toHomeomorph.symm y - f.toHomeomorph.symm x)| := by ring_nf
    _ ≤ |g.toHomeomorph.symm y - f.toHomeomorph.symm y| +
          |f.toHomeomorph.symm y - f.toHomeomorph.symm x| := abs_add_le _ _
    _ < ε / 2 + ε / 2 := add_lt_add h1 h2
    _ = ε := add_halves ε

private lemma continuous_evalStep (s : Step) :
    Continuous (fun p : BddHomeo × ℝ => evalStep p.1 s p.2) := by
  rcases s with ⟨side, q⟩
  cases side with
  | L => exact continuous_snd.add continuous_const
  | R =>
    have h1 : Continuous (fun p : BddHomeo × ℝ => p.1.toHomeomorph.symm p.2 + (q.val : ℝ)) :=
      continuous_bddHomeo_symm_eval.add continuous_const
    exact continuous_bddHomeo_eval.comp (continuous_fst.prodMk h1)

private lemma continuous_evalWord (w : List Step) :
    Continuous (fun p : BddHomeo × ℝ => evalWord p.1 w p.2) := by
  induction w with
  | nil => exact continuous_snd
  | cons s ws ih =>
    exact (continuous_evalStep s).comp (continuous_fst.prodMk ih)

/-! ### 3. Local piecewise-linear tent perturbation -/

/-- Piecewise-linear tent homeomorphism moving `z` to `z + η` and fixing `ℝ \ (z - δ, z + δ)`. -/
private def tentFwd (z δ η : ℝ) (t : ℝ) : ℝ :=
  if t ≤ z - δ then t
  else if t ≤ z then (z - δ) + ((δ + η) / δ) * (t - (z - δ))
  else if t ≤ z + δ then (z + η) + ((δ - η) / δ) * (t - z)
  else t

private def tentBwd (z δ η : ℝ) (t : ℝ) : ℝ :=
  if t ≤ z - δ then t
  else if t ≤ z + η then (z - δ) + (δ / (δ + η)) * (t - (z - δ))
  else if t ≤ z + δ then z + (δ / (δ - η)) * (t - (z + η))
  else t

private lemma tentFwd_bwd {z δ η : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) (t : ℝ) :
    tentFwd z δ η (tentBwd z δ η t) = t := by
  have h1 : 0 < δ + η := by linarith
  have h2 : 0 < δ - η := by linarith
  dsimp only [tentBwd]
  split_ifs with hA hB hC
  · dsimp only [tentFwd]; simp only [hA, ↓reduceIte]
  · dsimp only [tentFwd]
    have hgt : ¬ (z - δ) + δ / (δ + η) * (t - (z - δ)) ≤ z - δ := by
      have : 0 < δ / (δ + η) * (t - (z - δ)) := mul_pos (by positivity) (by linarith)
      linarith
    have hle : (z - δ) + δ / (δ + η) * (t - (z - δ)) ≤ z := by
      have : δ / (δ + η) * (t - (z - δ)) ≤ δ := by
        rw [div_mul_eq_mul_div, div_le_iff₀ h1]
        nlinarith
      linarith
    simp only [hgt, hle, ↓reduceIte]
    field_simp; ring
  · dsimp only [tentFwd]
    have hgt1 : ¬ z + δ / (δ - η) * (t - (z + η)) ≤ z - δ := by
      have : 0 < δ / (δ - η) * (t - (z + η)) := mul_pos (by positivity) (by linarith)
      linarith
    have hgt2 : ¬ z + δ / (δ - η) * (t - (z + η)) ≤ z := by
      have : 0 < δ / (δ - η) * (t - (z + η)) := mul_pos (by positivity) (by linarith)
      linarith
    have hle : z + δ / (δ - η) * (t - (z + η)) ≤ z + δ := by
      have : δ / (δ - η) * (t - (z + η)) ≤ δ := by
        rw [div_mul_eq_mul_div, div_le_iff₀ h2]
        nlinarith
      linarith
    simp only [hgt1, hgt2, hle, ↓reduceIte]
    field_simp; ring
  · dsimp only [tentFwd]
    have h1' : ¬ t ≤ z - δ := by linarith
    have h2' : ¬ t ≤ z := by linarith
    simp only [h1', h2', hC, ↓reduceIte]

private lemma tentBwd_fwd {z δ η : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) (t : ℝ) :
    tentBwd z δ η (tentFwd z δ η t) = t := by
  have h1 : 0 < δ + η := by linarith
  have h2 : 0 < δ - η := by linarith
  dsimp only [tentFwd]
  split_ifs with hA hB hC
  · dsimp only [tentBwd]; simp only [hA, ↓reduceIte]
  · dsimp only [tentBwd]
    have hgt : ¬ (z - δ) + (δ + η) / δ * (t - (z - δ)) ≤ z - δ := by
      have : 0 < (δ + η) / δ * (t - (z - δ)) := mul_pos (by positivity) (by linarith)
      linarith
    have hle : (z - δ) + (δ + η) / δ * (t - (z - δ)) ≤ z + η := by
      have : (δ + η) / δ * (t - (z - δ)) ≤ δ + η := by
        rw [div_mul_eq_mul_div, div_le_iff₀ hδ]
        nlinarith
      linarith
    simp only [hgt, hle, ↓reduceIte]
    field_simp; ring
  · dsimp only [tentBwd]
    have hgt1 : ¬ (z + η) + (δ - η) / δ * (t - z) ≤ z - δ := by
      have : 0 < (δ - η) / δ * (t - z) := mul_pos (by positivity) (by linarith)
      linarith
    have hgt2 : ¬ (z + η) + (δ - η) / δ * (t - z) ≤ z + η := by
      have : 0 < (δ - η) / δ * (t - z) := mul_pos (by positivity) (by linarith)
      linarith
    have hle : (z + η) + (δ - η) / δ * (t - z) ≤ z + δ := by
      have : (δ - η) / δ * (t - z) ≤ δ - η := by
        rw [div_mul_eq_mul_div, div_le_iff₀ hδ]
        nlinarith
      linarith
    simp only [hgt1, hgt2, hle, ↓reduceIte]
    field_simp; ring
  · dsimp only [tentBwd]
    have h1' : ¬ t ≤ z - δ := by linarith
    have h2' : ¬ t ≤ z + η := by linarith
    simp only [h1', h2', hC, ↓reduceIte]

private lemma continuous_tentFwd {z δ η : ℝ} (hδ : 0 < δ) : Continuous (tentFwd z δ η) := by
  have hc1 : Continuous (fun t : ℝ => (z - δ) + ((δ + η) / δ) * (t - (z - δ))) := by fun_prop
  have hc2 : Continuous (fun t : ℝ => (z + η) + ((δ - η) / δ) * (t - z)) := by fun_prop
  have hpart1 : Continuous (fun t : ℝ =>
      if t ≤ z + δ then (z + η) + ((δ - η) / δ) * (t - z) else t) := by
    refine Continuous.if_le hc2 continuous_id continuous_id continuous_const fun t ht => ?_
    rw [ht]; field_simp; ring
  have hpart2 : Continuous (fun t : ℝ =>
      if t ≤ z then (z - δ) + ((δ + η) / δ) * (t - (z - δ))
      else if t ≤ z + δ then (z + η) + ((δ - η) / δ) * (t - z) else t) := by
    refine Continuous.if_le hc1 hpart1 continuous_id continuous_const fun t ht => ?_
    have hle : z ≤ z + δ := by linarith
    rw [ht]; simp only [hle, ↓reduceIte]; field_simp; ring
  refine Continuous.if_le continuous_id hpart2 continuous_id continuous_const fun t ht => ?_
  have hle : z - δ ≤ z := by linarith
  rw [ht]; simp only [hle, ↓reduceIte]; ring

private lemma continuous_tentBwd {z δ η : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) :
    Continuous (tentBwd z δ η) := by
  have h1 : 0 < δ + η := by linarith
  have h2 : 0 < δ - η := by linarith
  have hc1 : Continuous (fun t : ℝ => (z - δ) + (δ / (δ + η)) * (t - (z - δ))) := by fun_prop
  have hc2 : Continuous (fun t : ℝ => z + (δ / (δ - η)) * (t - (z + η))) := by fun_prop
  have hpart1 : Continuous (fun t : ℝ =>
      if t ≤ z + δ then z + (δ / (δ - η)) * (t - (z + η)) else t) := by
    refine Continuous.if_le hc2 continuous_id continuous_id continuous_const fun t ht => ?_
    rw [ht]; field_simp; ring
  have hpart2 : Continuous (fun t : ℝ =>
      if t ≤ z + η then (z - δ) + (δ / (δ + η)) * (t - (z - δ))
      else if t ≤ z + δ then z + (δ / (δ - η)) * (t - (z + η)) else t) := by
    refine Continuous.if_le hc1 hpart1 continuous_id continuous_const fun t ht => ?_
    have hle : z + η ≤ z + δ := by linarith
    rw [ht]; simp only [hle, ↓reduceIte]; field_simp; ring
  refine Continuous.if_le continuous_id hpart2 continuous_id continuous_const fun t ht => ?_
  have hle : z - δ ≤ z + η := by linarith
  rw [ht]; simp only [hle, ↓reduceIte]; ring

private def tentHomeo {z δ η : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) : ℝ ≃ₜ ℝ where
  toFun := tentFwd z δ η
  invFun := tentBwd z δ η
  left_inv := tentBwd_fwd hδ hη0 hηδ
  right_inv := tentFwd_bwd hδ hη0 hηδ
  continuous_toFun := continuous_tentFwd hδ
  continuous_invFun := continuous_tentBwd hδ hη0 hηδ

private lemma tentFwd_eq_self {z δ η t : ℝ} (h : |t - z| ≥ δ) : tentFwd z δ η t = t := by
  dsimp only [tentFwd]
  rcases le_or_gt t (z - δ) with hle | hgt
  · simp only [hle, ↓reduceIte]
  · have hge : t ≥ z + δ := by
      rcases le_abs.mp h with h1 | h2 <;> linarith
    have hgt1 : ¬ t ≤ z - δ := not_le.mpr hgt
    have hgt2 : ¬ t ≤ z := by linarith
    rcases eq_or_lt_of_le hge with rfl | hgt3
    · simp only [hgt1, hgt2, le_rfl, ↓reduceIte]
      have hδpos : δ ≠ 0 := by linarith
      field_simp; ring
    · have hgt3' : ¬ t ≤ z + δ := by linarith
      simp only [hgt1, hgt2, hgt3', ↓reduceIte]

private lemma tentBwd_eq_self {z δ η t : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ)
    (h : |t - z| ≥ δ) : tentBwd z δ η t = t := by
  have hf := tentFwd_eq_self (z := z) (δ := δ) (η := η) h
  have := tentBwd_fwd (z := z) hδ hη0 hηδ t
  rwa [hf] at this

private lemma tentFwd_at_center {z δ η : ℝ} (hδ : 0 < δ) : tentFwd z δ η z = z + η := by
  dsimp only [tentFwd]
  have h1 : ¬ z ≤ z - δ := by linarith
  simp only [h1, le_rfl, ↓reduceIte]
  field_simp; ring

private lemma tentFwd_mem_ball {z δ η t : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ)
    (ht : |t - z| ≤ δ) : |tentFwd z δ η t - z| ≤ δ := by
  rw [abs_le] at ht ⊢
  dsimp only [tentFwd]
  split_ifs with hA hB hC
  · constructor <;> linarith
  · have h1 : 0 ≤ (δ + η) / δ * (t - (z - δ)) := mul_nonneg (by positivity) (by linarith)
    have h2 : (δ + η) / δ * (t - (z - δ)) ≤ δ + η := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hδ]; nlinarith
    constructor <;> linarith
  · have h1 : 0 ≤ (δ - η) / δ * (t - z) := mul_nonneg (by positivity) (by linarith)
    have h2 : (δ - η) / δ * (t - z) ≤ δ - η := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hδ]; nlinarith
    constructor <;> linarith
  · constructor <;> linarith

private lemma tentBwd_disp {z δ η t : ℝ} (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) :
    |tentBwd z δ η t - t| ≤ η := by
  have h1 : 0 < δ + η := by linarith
  have h2 : 0 < δ - η := by linarith
  dsimp only [tentBwd]
  split_ifs with hA hB hC
  · simp only [sub_self, abs_zero, hη0.le]
  · rw [abs_le]
    have hdiff : (z - δ) + δ / (δ + η) * (t - (z - δ)) - t =
        -(η / (δ + η)) * (t - (z - δ)) := by field_simp; ring
    rw [hdiff]
    have hlo : 0 ≤ η / (δ + η) * (t - (z - δ)) := mul_nonneg (by positivity) (by linarith)
    have hhi : η / (δ + η) * (t - (z - δ)) ≤ η := by
      rw [div_mul_eq_mul_div, div_le_iff₀ h1]; nlinarith
    constructor <;> linarith
  · rw [abs_le]
    have hdiff : z + δ / (δ - η) * (t - (z + η)) - t =
        -(η / (δ - η)) * ((z + δ) - t) := by field_simp; ring
    rw [hdiff]
    have hlo : 0 ≤ η / (δ - η) * ((z + δ) - t) := mul_nonneg (by positivity) (by linarith)
    have hhi : η / (δ - η) * ((z + δ) - t) ≤ η := by
      rw [div_mul_eq_mul_div, div_le_iff₀ h2]; nlinarith
    constructor <;> linarith
  · simp only [sub_self, abs_zero, hη0.le]

/-- Perturbed homeomorphism `f ∘ φ` in `BddHomeo`. -/
private def perturbBdd (f : BddHomeo) (z : ℝ) {δ η : ℝ} (hδ : 0 < δ) (hη0 : 0 < η)
    (hηδ : η < δ) : BddHomeo where
  toHomeomorph := (tentHomeo (z := z) hδ hη0 hηδ).trans f.toHomeomorph
  bdd := by
    rcases f.bdd with ⟨C, hC⟩
    refine ⟨C + 2 * δ, fun t => ?_⟩
    change |f.toHomeomorph (tentFwd z δ η t) - t| ≤ C + 2 * δ
    by_cases ht : |t - z| ≤ δ
    · have hft : |tentFwd z δ η t - z| ≤ δ := tentFwd_mem_ball hδ hη0 hηδ ht
      have hdiff : |tentFwd z δ η t - t| ≤ 2 * δ := by
        calc |tentFwd z δ η t - t|
            = |(tentFwd z δ η t - z) + (z - t)| := by ring_nf
          _ ≤ |tentFwd z δ η t - z| + |z - t| := abs_add_le _ _
          _ = |tentFwd z δ η t - z| + |t - z| := by rw [abs_sub_comm z]
          _ ≤ δ + δ := add_le_add hft ht
          _ = 2 * δ := by ring
      calc |f.toHomeomorph (tentFwd z δ η t) - t|
          = |(f.toHomeomorph (tentFwd z δ η t) - tentFwd z δ η t) + (tentFwd z δ η t - t)| := by
            ring_nf
        _ ≤ |f.toHomeomorph (tentFwd z δ η t) - tentFwd z δ η t| + |tentFwd z δ η t - t| :=
            abs_add_le _ _
        _ ≤ C + 2 * δ := add_le_add (hC _) hdiff
    · rw [tentFwd_eq_self (le_of_not_ge ht)]
      linarith [hC t]

private lemma dist_perturbBdd_lt (f : BddHomeo) (z : ℝ) {δ η ε : ℝ}
    (hδ : 0 < δ) (hη0 : 0 < η) (hηδ : η < δ) (hε : 0 < ε)
    (hfcont : ∀ s, |s - z| ≤ δ → |f.toHomeomorph s - f.toHomeomorph z| < ε / 4)
    (hηε : η < ε / 4) :
    dist (perturbBdd f z hδ hη0 hηδ) f < ε := by
  rw [dist_bddHomeo_eq]
  have hfwd : distFwd (perturbBdd f z hδ hη0 hηδ) f ≤ ε / 2 := by
    rw [distFwd_le_iff]
    intro t
    change |f.toHomeomorph (tentFwd z δ η t) - f.toHomeomorph t| ≤ ε / 2
    by_cases ht : |t - z| ≤ δ
    · have h1 := hfcont (tentFwd z δ η t) (tentFwd_mem_ball hδ hη0 hηδ ht)
      have h2 := hfcont t ht
      calc |f.toHomeomorph (tentFwd z δ η t) - f.toHomeomorph t|
          = |(f.toHomeomorph (tentFwd z δ η t) - f.toHomeomorph z) +
              (f.toHomeomorph z - f.toHomeomorph t)| := by ring_nf
        _ ≤ |f.toHomeomorph (tentFwd z δ η t) - f.toHomeomorph z| +
              |f.toHomeomorph z - f.toHomeomorph t| := abs_add_le _ _
        _ = |f.toHomeomorph (tentFwd z δ η t) - f.toHomeomorph z| +
              |f.toHomeomorph t - f.toHomeomorph z| := by rw [abs_sub_comm (f.toHomeomorph z)]
        _ ≤ ε / 4 + ε / 4 := by linarith
        _ = ε / 2 := by ring
    · rw [tentFwd_eq_self (le_of_not_ge ht), sub_self, abs_zero]
      positivity
  have hbwd : distBwd (perturbBdd f z hδ hη0 hηδ) f ≤ η := by
    rw [distBwd_le_iff]
    intro y
    change |tentBwd z δ η (f.toHomeomorph.symm y) - f.toHomeomorph.symm y| ≤ η
    exact tentBwd_disp hδ hη0 hηδ
  linarith

/-! ### 4. Openness and density of `U(w, a, b)` by strong induction on `|w|` -/

/-- Rational open interval parameters `a < b`. -/
abbrev RatInt := {p : ℚ × ℚ // p.1 < p.2}

/-- The set of `f ∈ BddHomeo` for which `w_f` does not fix `(a, b)` pointwise. -/
private def openSetU (w : List Step) (I : RatInt) : Set BddHomeo :=
  {f | ∃ x ∈ Ioo (I.val.1 : ℝ) (I.val.2 : ℝ), evalWord f w x ≠ x}

private lemma isOpen_openSetU (w : List Step) (I : RatInt) : IsOpen (openSetU w I) := by
  have heq : openSetU w I = ⋃ x ∈ Ioo (I.val.1 : ℝ) (I.val.2 : ℝ),
      {f : BddHomeo | evalWord f w x ≠ x} := by ext f; simp only [openSetU, mem_Ioo, ne_eq,
          mem_ofPred_eq, mem_iUnion, exists_prop]
  rw [heq]
  refine isOpen_biUnion fun x _ => ?_
  have hcont : Continuous (fun f : BddHomeo => evalWord f w x) :=
    (continuous_evalWord w).comp (continuous_id.prodMk continuous_const)
  exact isOpen_ne_fun hcont continuous_const

/-- If `f` avoids fixing any rational interval under `w`, then `Fix(w_f)` is closed and nowhere
dense. -/
private lemma isNowhereDense_fix_of_forall_ratInt (f : BddHomeo) (w : List Step)
    (h : ∀ I : RatInt, f ∈ openSetU w I) :
    IsNowhereDense {x : ℝ | evalWord f w x = x} := by
  have hcl : IsClosed {x : ℝ | evalWord f w x = x} :=
    isClosed_eq (evalWord f w).continuous continuous_id
  rw [IsNowhereDense, hcl.closure_eq]
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
  obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (by linarith : x - ε < x)
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (by linarith : x < x + ε)
  have hab : a < b := by exact_mod_cast lt_trans ha2 hb1
  obtain ⟨y, hyI, hyne⟩ := h ⟨(a, b), hab⟩
  have hyball : y ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hyI.1], by linarith [hyI.2]⟩
  exact hyne (interior_subset (hball hyball))

private lemma exists_ratInt_subset_open {U : Set ℝ} (hUo : IsOpen U) (hne : U.Nonempty) :
    ∃ I : RatInt, Ioo (I.val.1 : ℝ) (I.val.2 : ℝ) ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x hx
  obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (by linarith : x - ε < x)
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (by linarith : x < x + ε)
  have hab : a < b := by exact_mod_cast lt_trans ha2 hb1
  refine ⟨⟨(a, b), hab⟩, fun y hy => hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  exact ⟨by linarith [hy.1], by linarith [hy.2]⟩

/-- Alternating words of length `2k` starting with `R` and ending with `L` decompose as `k`
`(R, L)` pairs. -/
private def pairsToWord : List (Qnz × Qnz) → List Step
  | [] => []
  | (r, q) :: rest => (.R, r) :: (.L, q) :: pairsToWord rest

private lemma length_pairsToWord (ps : List (Qnz × Qnz)) :
    (pairsToWord ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons p rest ih => simp only [pairsToWord, List.length_cons, ih]; omega

private lemma pairsToWord_append (l₁ l₂ : List (Qnz × Qnz)) :
    pairsToWord (l₁ ++ l₂) = pairsToWord l₁ ++ pairsToWord l₂ := by
  induction l₁ with
  | nil => rfl
  | cons p rest ih => simp only [List.cons_append, pairsToWord, ih]

private lemma isAltWord_pairsToWord {ps : List (Qnz × Qnz)} (hne : ps ≠ []) :
    IsAltWord (pairsToWord ps) := by
  induction ps with
  | nil => exact (hne rfl).elim
  | cons p rest ih =>
    rcases p with ⟨r, q⟩
    cases rest with
    | nil => exact ⟨by simp [pairsToWord], ⟨by simp, trivial⟩⟩
    | cons p' rest' =>
      have ih' := ih (List.cons_ne_nil _ _)
      rcases p' with ⟨r', q'⟩
      refine ⟨by simp only [pairsToWord, ne_eq, reduceCtorEq, not_false_eq_true], ?_⟩
      exact ⟨by simp, by simp, ih'.2⟩

private lemma exists_pairs_of_RL_word (w : List Step) (hw : IsAltWord w)
    (heven : Even w.length)
    (hhead : ∀ s, w.head? = some s → s.1 = .R) :
    ∃ ps : List (Qnz × Qnz), ps ≠ [] ∧ w = pairsToWord ps := by
  match w with
  | [] => exact (hw.1 rfl).elim
  | [s] =>
    simp only [List.length_cons, List.length_nil, zero_add, Nat.not_even_one] at heven
  | [s₁, s₂] =>
    have hs1 : s₁.1 = .R := hhead s₁ rfl
    have hs2 : s₂.1 = .L := by
      have hne : s₁.1 ≠ s₂.1 := hw.2.1
      cases h2 : s₂.1 <;> simp_all
    refine ⟨[(s₁.2, s₂.2)], by simp only [ne_eq, List.cons_ne_self, not_false_eq_true], ?_⟩
    rcases s₁ with ⟨a₁, q₁⟩; rcases s₂ with ⟨a₂, q₂⟩
    dsimp only at hs1 hs2; subst hs1; subst hs2; rfl
  | s₁ :: s₂ :: s₃ :: rest =>
    have hs1 : s₁.1 = .R := hhead s₁ rfl
    have hch1 : s₁.1 ≠ s₂.1 := hw.2.1
    have hch2 : s₂.1 ≠ s₃.1 := hw.2.2.1
    have hs2 : s₂.1 = .L := by cases h2 : s₂.1 <;> simp_all
    have hs3 : s₃.1 = .R := by cases h3 : s₃.1 <;> simp_all
    have hw' : IsAltWord (s₃ :: rest) := ⟨List.cons_ne_nil _ _, hw.2.2.2⟩
    have heven' : Even (s₃ :: rest).length := by
      rcases heven with ⟨k, hk⟩
      simp only [List.length_cons] at hk ⊢
      exact ⟨k - 1, by omega⟩
    obtain ⟨ps, hpsne, hps⟩ :=
      exists_pairs_of_RL_word (s₃ :: rest) hw' heven' (fun s hs => by
        simp only [List.head?_cons, Option.some.injEq] at hs; subst hs; exact hs3)
    refine ⟨(s₁.2, s₂.2) :: ps, List.cons_ne_nil _ _, ?_⟩
    rcases s₁ with ⟨a₁, q₁⟩; rcases s₂ with ⟨a₂, q₂⟩
    dsimp only at hs1 hs2; subst hs1; subst hs2
    simp only [hps, pairsToWord]

private lemma mem_tails_iff {α : Type*} {t l : List α} :
    t ∈ l.tails ↔ ∃ pref, pref ++ t = l := by
  induction l with
  | nil =>
    simp only [List.tails, List.mem_singleton]
    constructor
    · intro h; exact ⟨[], by simpa only [List.nil_append] using h⟩
    · rintro ⟨p, hp⟩; cases p <;> simp_all
  | cons a rest ih =>
    simp only [List.tails, List.mem_cons]
    constructor
    · rintro (rfl | h)
      · exact ⟨[], rfl⟩
      · obtain ⟨p, hp⟩ := ih.mp h
        exact ⟨a :: p, by simp only [List.cons_append, hp]⟩
    · rintro ⟨p, hp⟩
      cases p with
      | nil => exact Or.inl (by simpa only [List.nil_append] using hp)
      | cons b bs =>
        simp only [List.cons_append, List.cons.injEq] at hp
        exact Or.inr (ih.mpr ⟨bs, hp.2⟩)

/-- Evaluate `pairsToWord` inductively on a perturbed homeomorphism `g` that agrees with `f` on
all intermediate values `B_j` and `C_j`. -/
private lemma evalWord_pairsToWord_eq {f g : BddHomeo} (ps : List (Qnz × Qnz)) (x : ℝ)
    (hB : ∀ t ∈ List.tails ps, ∀ p rest, t = p :: rest →
      let y := evalWord f (pairsToWord rest) x + (p.2.val : ℝ)
      g.toHomeomorph.symm y = f.toHomeomorph.symm y)
    (hC : ∀ t ∈ List.tails ps, ∀ p rest, t = p :: rest →
      let c := f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
        (p.1.val : ℝ)
      g.toHomeomorph c = f.toHomeomorph c) :
    evalWord g (pairsToWord ps) x = evalWord f (pairsToWord ps) x := by
  induction ps with
  | nil => rfl
  | cons p rest ih =>
    have hmem_self : (p :: rest) ∈ List.tails (p :: rest) := mem_tails_iff.mpr ⟨[], rfl⟩
    have hrest_eq : evalWord g (pairsToWord rest) x = evalWord f (pairsToWord rest) x := by
      apply ih
      · intro t ht p' rest' hteq
        obtain ⟨pref, hpref⟩ := mem_tails_iff.mp ht
        exact hB t (mem_tails_iff.mpr ⟨p :: pref, by simp [hpref]⟩) p' rest' hteq
      · intro t ht p' rest' hteq
        obtain ⟨pref, hpref⟩ := mem_tails_iff.mp ht
        exact hC t (mem_tails_iff.mpr ⟨p :: pref, by simp [hpref]⟩) p' rest' hteq
    simp only [pairsToWord, evalWord_cons, evalStep, Homeomorph.trans_apply,
      Homeomorph.coe_addRight, hrest_eq]
    rw [hB (p :: rest) hmem_self p rest rfl]
    exact hC (p :: rest) hmem_self p rest rfl

private lemma isAltWord_pairsToWord_append_R (ps : List (Qnz × Qnz)) (hps : ps ≠ []) (r : Qnz) :
    IsAltWord (pairsToWord ps ++ [(.R, r)]) := by
  induction ps with
  | nil => exact (hps rfl).elim
  | cons p rest ih =>
    rcases p with ⟨r₀, q₀⟩
    cases rest with
    | nil => exact ⟨by simp [pairsToWord], ⟨by simp, by simp, trivial⟩⟩
    | cons p' rest' =>
      have ih' := ih (List.cons_ne_nil _ _)
      rcases p' with ⟨r', q'⟩
      refine ⟨by simp [pairsToWord], ?_⟩
      exact ⟨by simp, by simp, ih'.2⟩

private lemma exists_pos_lt_list_dist (z : ℝ) (l : List ℝ) (h : ∀ y ∈ l, y ≠ z) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ y ∈ l, δ ≤ |y - z| := by
  induction l with
  | nil => exact ⟨1, zero_lt_one, fun _ hy => (List.not_mem_nil hy).elim⟩
  | cons a rest ih =>
    obtain ⟨δ, hδ, hrest⟩ := ih (fun y hy => h y (List.mem_cons_of_mem a hy))
    have ha : 0 < |a - z| := abs_pos.mpr (sub_ne_zero.mpr (h a List.mem_cons_self))
    refine ⟨min δ |a - z|, lt_min hδ ha, fun y hy => ?_⟩
    rcases List.mem_cons.mp hy with rfl | hy'
    · exact min_le_right _ _
    · exact le_trans (min_le_left _ _) (hrest y hy')

private lemma isOpen_dense_iInter_list {α : Type*} [TopologicalSpace α] (l : List (Set α))
    (h : ∀ s ∈ l, IsOpen s ∧ Dense s) :
    IsOpen (⋂ s ∈ l, s) ∧ Dense (⋂ s ∈ l, s) := by
  induction l with
  | nil => simp only [List.not_mem_nil, iInter_of_empty, iInter_univ, isOpen_univ, dense_univ,
      and_self]
  | cons a rest ih =>
    have ha := h a List.mem_cons_self
    have hr := ih (fun s hs => h s (List.mem_cons_of_mem a hs))
    have heq : (⋂ s ∈ (a :: rest), s) = a ∩ ⋂ s ∈ rest, s := by ext x; simp only [List.mem_cons,
        iInter_iInter_eq_or_left, mem_inter_iff, mem_iInter]
    rw [heq]
    exact ⟨ha.1.inter hr.1, ha.2.inter_of_isOpen_left hr.2 ha.1⟩

private lemma isOpen_dense_preimage_compl_fix (f : BddHomeo) (u : List Step) (h : ℝ ≃ₜ ℝ)
    (hu : ∀ J : RatInt, f ∈ openSetU u J) :
    IsOpen (h ⁻¹' {y : ℝ | evalWord f u y = y}ᶜ) ∧
      Dense (h ⁻¹' {y : ℝ | evalWord f u y = y}ᶜ) := by
  have hnd := isNowhereDense_fix_of_forall_ratInt f u hu
  have hcl : IsClosed {y : ℝ | evalWord f u y = y} :=
    isClosed_eq (evalWord f u).continuous continuous_id
  have hdense : Dense {y : ℝ | evalWord f u y = y}ᶜ := by
    intro y
    rw [mem_closure_iff]
    intro U hU hyU
    by_contra hem
    rw [Set.not_nonempty_iff_eq_empty] at hem
    have hsub : U ⊆ {y : ℝ | evalWord f u y = y} := fun z hz => by
      by_contra hz'
      exact Set.eq_empty_iff_forall_notMem.mp hem z ⟨hz, hz'⟩
    have hyint : y ∈ interior (closure {y : ℝ | evalWord f u y = y}) :=
      mem_interior.mpr ⟨U, hsub.trans subset_closure, hU, hyU⟩
    rw [hnd] at hyint
    exact hyint
  refine ⟨hcl.isOpen_compl.preimage h.continuous, fun x => ?_⟩
  rw [mem_closure_iff]
  intro U hU hxU
  obtain ⟨y, hyU, hyS⟩ := hdense.inter_open_nonempty (h '' U) (h.isOpenMap _ hU) ⟨h x, x, hxU, rfl⟩
  rcases hyU with ⟨z, hzU, rfl⟩
  exact ⟨z, hzU, hyS⟩

/-- Helper: given `f` avoiding all shorter alternating words, find `x₀ ∈ I` avoiding all
intermediate coincidences `C_{k-1}(x) = B_j(x)` and `C_{k-1}(x) = C_j(x)`. -/
private lemma exists_good_point_RL (f : BddHomeo) (p_top : Qnz × Qnz) (ps_tail : List (Qnz × Qnz))
    (I : RatInt)
    (hf : ∀ w' : List Step, IsAltWord w' →
      w'.length < (pairsToWord (p_top :: ps_tail)).length →
      ∀ J : RatInt, f ∈ openSetU w' J) :
    ∃ x₀ ∈ Ioo (I.val.1 : ℝ) (I.val.2 : ℝ),
      let z := f.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x₀ + (p_top.2.val : ℝ)) +
        (p_top.1.val : ℝ)
      (∀ t ∈ List.tails (p_top :: ps_tail), ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) ≠ z) ∧
      (∀ t ∈ List.tails ps_tail, ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) +
          (p.1.val : ℝ) ≠ z) := by
  let zFn : ℝ → ℝ := fun x =>
    f.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x + (p_top.2.val : ℝ)) +
      (p_top.1.val : ℝ)
  have hfz : ∀ x, f.toHomeomorph (zFn x) = evalWord f (pairsToWord (p_top :: ps_tail)) x := by
    intro x; simp only [ne_eq, pairsToWord, evalWord_cons, evalStep, Homeomorph.coe_addRight,
        Homeomorph.trans_apply, zFn]
  have hopen_dense_B : ∀ t ∈ List.tails (p_top :: ps_tail),
      IsOpen {x : ℝ | ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) ≠ zFn x} ∧
      Dense {x : ℝ | ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) ≠ zFn x} := by
    intro t ht
    cases t with
    | nil =>
      have : {x : ℝ | ∀ p rest, ([] : List (Qnz × Qnz)) = p :: rest →
          f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) ≠ zFn x} =
          univ := by
        ext x; simp only [List.nil_eq, reduceCtorEq, ne_eq, IsEmpty.forall_iff, implies_true,
            ofPred_true, mem_univ]
      rw [this]; exact ⟨isOpen_univ, dense_univ⟩
    | cons p rest =>
      have hset : {x : ℝ | ∀ p' rest', (p :: rest) = p' :: rest' →
            f.toHomeomorph.symm (evalWord f (pairsToWord rest') x + (p'.2.val : ℝ)) ≠ zFn x} =
          {x : ℝ | f.toHomeomorph.symm
            (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) = zFn x}ᶜ := by
        ext x; simp only [List.cons.injEq, ne_eq, and_imp, forall_apply_eq_imp_iff, forall_eq',
            mem_ofPred_eq, mem_compl_iff]
      rw [hset]
      obtain ⟨pref, hpref⟩ := mem_tails_iff.mp ht
      cases pref with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at hpref
        rcases hpref with ⟨rfl, rfl⟩
        have hempty : {x : ℝ | f.toHomeomorph.symm
            (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) = zFn x} = ∅ := by
          ext x
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, zFn]
          intro heq
          have hr0 : (p.1.val : ℝ) = 0 := by linarith
          exact p.1.property (Rat.cast_eq_zero.mp hr0)
        rw [hempty, compl_empty]
        exact ⟨isOpen_univ, dense_univ⟩
      | cons p0 pref' =>
        simp only [List.cons_append, List.cons.injEq] at hpref
        rcases hpref with ⟨hp0, htail⟩
        subst p0
        let u : List Step := pairsToWord (p_top :: pref') ++ [(.R, p.1)]
        have hu_alt : IsAltWord u := isAltWord_pairsToWord_append_R (p_top :: pref')
          (List.cons_ne_nil _ _) p.1
        have hu_len : u.length < (pairsToWord (p_top :: ps_tail)).length := by
          have hlen_tail : pref'.length + (rest.length + 1) = ps_tail.length := by
            have := congrArg List.length htail
            simp only [List.length_append, List.length_cons] at this; omega
          simp only [u, List.length_append, length_pairsToWord, List.length_cons, List.length_nil]
          omega
        let hY : ℝ ≃ₜ ℝ := (evalWord f (pairsToWord rest)).trans (Homeomorph.addRight (p.2.val : ℝ))
        have hpre_eq : {x : ℝ | f.toHomeomorph.symm
            (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) = zFn x} =
            hY ⁻¹' {y : ℝ | evalWord f u y = y} := by
          ext x
          simp only [mem_ofPred_eq, mem_preimage]
          have h2 : evalWord f (pairsToWord (p_top :: ps_tail)) x = evalWord f u (hY x) := by
            rw [← htail]
            have happ : pairsToWord (p_top :: (pref' ++ p :: rest)) =
                pairsToWord (p_top :: pref') ++ pairsToWord (p :: rest) :=
              pairsToWord_append (p_top :: pref') (p :: rest)
            rw [happ, evalWord_append]
            simp only [u, evalWord_append, pairsToWord, evalWord_cons, evalStep, hY,
              Homeomorph.trans_apply, Homeomorph.coe_addRight, evalWord_nil]
          constructor
          · intro heq
            have h1 := congrArg f.toHomeomorph heq
            rw [f.toHomeomorph.apply_symm_apply, hfz x, h2] at h1
            exact h1.symm
          · intro heq
            apply f.toHomeomorph.injective
            rw [f.toHomeomorph.apply_symm_apply, hfz x, h2, heq]
            rfl
        rw [hpre_eq, ← preimage_compl]
        exact isOpen_dense_preimage_compl_fix f u hY (hf u hu_alt hu_len)
  have hopen_dense_C : ∀ t ∈ List.tails ps_tail,
      IsOpen {x : ℝ | ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
          (p.1.val : ℝ) ≠ zFn x} ∧
      Dense {x : ℝ | ∀ p rest, t = p :: rest →
        f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
          (p.1.val : ℝ) ≠ zFn x} := by
    intro t ht
    cases t with
    | nil =>
      have : {x : ℝ | ∀ p rest, ([] : List (Qnz × Qnz)) = p :: rest →
          f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
            (p.1.val : ℝ) ≠ zFn x} = univ := by ext x; simp only [List.nil_eq, reduceCtorEq, ne_eq,
                IsEmpty.forall_iff, implies_true, ofPred_true, mem_univ]
      rw [this]; exact ⟨isOpen_univ, dense_univ⟩
    | cons p rest =>
      have hset : {x : ℝ | ∀ p' rest', (p :: rest) = p' :: rest' →
            f.toHomeomorph.symm (evalWord f (pairsToWord rest') x + (p'.2.val : ℝ)) +
              (p'.1.val : ℝ) ≠ zFn x} =
          {x : ℝ | f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
            (p.1.val : ℝ) = zFn x}ᶜ := by ext x; simp only [List.cons.injEq, ne_eq, and_imp,
                forall_apply_eq_imp_iff, forall_eq', mem_ofPred_eq, mem_compl_iff]
      rw [hset]
      obtain ⟨pref', htail⟩ := mem_tails_iff.mp ht
      let v : List Step := pairsToWord (p_top :: pref')
      have hv_alt : IsAltWord v := isAltWord_pairsToWord (List.cons_ne_nil _ _)
      have hv_len : v.length < (pairsToWord (p_top :: ps_tail)).length := by
        have hlen_tail : pref'.length + (rest.length + 1) = ps_tail.length := by
          have := congrArg List.length htail; simp at this; omega
        simp only [v, length_pairsToWord, List.length_cons]
        omega
      let hA : ℝ ≃ₜ ℝ := evalWord f (pairsToWord (p :: rest))
      have hpre_eq : {x : ℝ | f.toHomeomorph.symm (evalWord f (pairsToWord rest) x +
          (p.2.val : ℝ)) + (p.1.val : ℝ) = zFn x} = hA ⁻¹' {y : ℝ | evalWord f v y = y} := by
        ext x
        simp only [mem_ofPred_eq, mem_preimage]
        have h2 : evalWord f (pairsToWord (p_top :: ps_tail)) x = evalWord f v (hA x) := by
          rw [← htail]
          have happ : pairsToWord (p_top :: (pref' ++ p :: rest)) =
              pairsToWord (p_top :: pref') ++ pairsToWord (p :: rest) :=
            pairsToWord_append (p_top :: pref') (p :: rest)
          rw [happ, evalWord_append]
        constructor
        · intro heq
          have h1 := congrArg f.toHomeomorph heq
          rw [hfz x, h2] at h1
          exact h1.symm
        · intro heq
          apply f.toHomeomorph.injective
          rw [hfz x, h2, heq]
          rfl
      rw [hpre_eq, ← preimage_compl]
      exact isOpen_dense_preimage_compl_fix f v hA (hf v hv_alt hv_len)
  let lB : List (Set ℝ) := (List.tails (p_top :: ps_tail)).map fun t =>
    {x : ℝ | ∀ p rest, t = p :: rest →
      f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) ≠ zFn x}
  let lC : List (Set ℝ) := (List.tails ps_tail).map fun t =>
    {x : ℝ | ∀ p rest, t = p :: rest →
      f.toHomeomorph.symm (evalWord f (pairsToWord rest) x + (p.2.val : ℝ)) +
        (p.1.val : ℝ) ≠ zFn x}
  have hgood := isOpen_dense_iInter_list (lB ++ lC) (fun s hs => by
    rcases List.mem_append.mp hs with hsB | hsC
    · rcases List.mem_map.mp hsB with ⟨t, ht, rfl⟩
      exact hopen_dense_B t ht
    · rcases List.mem_map.mp hsC with ⟨t, ht, rfl⟩
      exact hopen_dense_C t ht)
  have hI_ne : (Ioo (I.val.1 : ℝ) (I.val.2 : ℝ)).Nonempty :=
    nonempty_Ioo.mpr (Rat.cast_lt.mpr I.property)
  obtain ⟨x₀, hx₀I, hx₀good⟩ := hgood.2.inter_open_nonempty _ isOpen_Ioo hI_ne
  refine ⟨x₀, hx₀I, fun t ht p rest hteq => ?_, fun t ht p rest hteq => ?_⟩
  · have hmem := mem_iInter₂.mp hx₀good _ (List.mem_append_left lC (List.mem_map_of_mem ht))
    exact hmem p rest hteq
  · have hmem := mem_iInter₂.mp hx₀good _ (List.mem_append_right lB (List.mem_map_of_mem ht))
    exact hmem p rest hteq

/-- Density of `openSetU w I` for the even `R..L` case, assuming density for all shorter words. -/
private lemma dense_openSetU_RL {ps : List (Qnz × Qnz)} (hps : ps ≠ []) (I : RatInt)
    (hIH : ∀ w' : List Step, IsAltWord w' → w'.length < (pairsToWord ps).length →
      ∀ J : RatInt, Dense (openSetU w' J)) :
    Dense (openSetU (pairsToWord ps) I) := by
  cases ps with
  | nil => exact (hps rfl).elim
  | cons p_top ps_tail =>
    have : Countable Step := countable_step
    let Idx := Σ w' : {w' : List Step // IsAltWord w' ∧
      w'.length < (pairsToWord (p_top :: ps_tail)).length}, RatInt
    have hD_dense : Dense (⋂ p : Idx, openSetU p.1.val p.2) :=
      dense_iInter_of_isOpen (fun p => isOpen_openSetU p.1.val p.2)
        (fun p => hIH p.1.val p.1.property.1 p.1.property.2 p.2)
    rw [Metric.dense_iff]
    intro f₀ ε hε
    obtain ⟨f, hff₀, hfD⟩ := Metric.dense_iff.mp hD_dense f₀ (ε / 2) (half_pos hε)
    have hf_short : ∀ w' : List Step, IsAltWord w' →
        w'.length < (pairsToWord (p_top :: ps_tail)).length →
        ∀ J : RatInt, f ∈ openSetU w' J := fun w' hw' hlen J =>
      mem_iInter.mp hfD ⟨⟨w', hw', hlen⟩, J⟩
    obtain ⟨x₀, hx₀I, hBne, hCne⟩ := exists_good_point_RL f p_top ps_tail I hf_short
    by_cases hfix : evalWord f (pairsToWord (p_top :: ps_tail)) x₀ = x₀
    · let z : ℝ := f.toHomeomorph.symm
        (evalWord f (pairsToWord ps_tail) x₀ + (p_top.2.val : ℝ)) + (p_top.1.val : ℝ)
      let avoidB : List ℝ := (List.tails (p_top :: ps_tail)).filterMap fun t =>
        match t with
        | [] => none
        | p :: rest => some (f.toHomeomorph.symm
            (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)))
      let avoidC : List ℝ := (List.tails ps_tail).filterMap fun t =>
        match t with
        | [] => none
        | p :: rest => some (f.toHomeomorph.symm
            (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) + (p.1.val : ℝ))
      have havoid : ∀ y ∈ avoidB ++ avoidC, y ≠ z := by
        intro y hy
        rcases List.mem_append.mp hy with hyB | hyC
        · rcases List.mem_filterMap.mp hyB with ⟨t, ht, hsome⟩
          cases t with
          | nil => simp only [reduceCtorEq] at hsome
          | cons p rest =>
            simp only [Option.some.injEq] at hsome
            rw [← hsome]
            exact hBne (p :: rest) ht p rest rfl
        · rcases List.mem_filterMap.mp hyC with ⟨t, ht, hsome⟩
          cases t with
          | nil => simp only [reduceCtorEq] at hsome
          | cons p rest =>
            simp only [Option.some.injEq] at hsome
            rw [← hsome]
            exact hCne (p :: rest) ht p rest rfl
      obtain ⟨δ₁, hδ₁, hδ₁_le⟩ := exists_pos_lt_list_dist z (avoidB ++ avoidC) havoid
      obtain ⟨δ₂, hδ₂, hfc⟩ := Metric.continuous_iff.mp f.toHomeomorph.continuous z
        ((ε / 2) / 4) (by positivity)
      let δ : ℝ := min δ₁ (δ₂ / 2)
      have hδ : 0 < δ := lt_min hδ₁ (half_pos hδ₂)
      let η : ℝ := min (δ / 2) ((ε / 2) / 8)
      have hη0 : 0 < η := lt_min (half_pos hδ) (by positivity)
      have hηδ : η < δ := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
      let g : BddHomeo := perturbBdd f z hδ hη0 hηδ
      have hdgf : dist g f < ε / 2 := dist_perturbBdd_lt f z hδ hη0 hηδ (half_pos hε)
        (fun s hs => by
          have hs' : dist s z < δ₂ := by
            rw [Real.dist_eq]
            exact lt_of_le_of_lt hs (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hδ₂))
          simpa only [gt_iff_lt, Real.dist_eq] using hfc s hs')
        (lt_of_le_of_lt (min_le_right _ _) (by linarith))
      have htail_eq : evalWord g (pairsToWord ps_tail) x₀ =
          evalWord f (pairsToWord ps_tail) x₀ := by
        apply evalWord_pairsToWord_eq
        · intro t ht p rest hteq
          have hmem : f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) ∈
              avoidB ++ avoidC := by
            apply List.mem_append_left
            obtain ⟨pref, hpref⟩ := mem_tails_iff.mp ht
            exact List.mem_filterMap.mpr ⟨p :: rest, hteq ▸ mem_tails_iff.mpr
              ⟨p_top :: pref, by simp only [List.cons_append, hpref]⟩, rfl⟩
          have hge : |f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) - z| ≥
              δ := le_trans (min_le_left _ _) (hδ₁_le _ hmem)
          change tentBwd z δ η (f.toHomeomorph.symm _) = f.toHomeomorph.symm _
          exact tentBwd_eq_self hδ hη0 hηδ hge
        · intro t ht p rest hteq
          have hmem : f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) +
              (p.1.val : ℝ) ∈ avoidB ++ avoidC := by
            apply List.mem_append_right
            exact List.mem_filterMap.mpr ⟨p :: rest, hteq ▸ ht, rfl⟩
          have hge : |f.toHomeomorph.symm (evalWord f (pairsToWord rest) x₀ + (p.2.val : ℝ)) +
              (p.1.val : ℝ) - z| ≥ δ := le_trans (min_le_left _ _) (hδ₁_le _ hmem)
          change f.toHomeomorph (tentFwd z δ η _) = f.toHomeomorph _
          rw [tentFwd_eq_self hge]
      have htop_B : g.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x₀ + (p_top.2.val : ℝ)) =
          f.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x₀ + (p_top.2.val : ℝ)) := by
        have hmem : f.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x₀ +
            (p_top.2.val : ℝ)) ∈ avoidB ++ avoidC := by
          apply List.mem_append_left
          exact List.mem_filterMap.mpr ⟨p_top :: ps_tail, mem_tails_iff.mpr ⟨[], rfl⟩, rfl⟩
        have hge : |f.toHomeomorph.symm (evalWord f (pairsToWord ps_tail) x₀ +
            (p_top.2.val : ℝ)) - z| ≥ δ := le_trans (min_le_left _ _) (hδ₁_le _ hmem)
        change tentBwd z δ η (f.toHomeomorph.symm _) = f.toHomeomorph.symm _
        exact tentBwd_eq_self hδ hη0 hηδ hge
      have hgeval : evalWord g (pairsToWord (p_top :: ps_tail)) x₀ =
          f.toHomeomorph (z + η) := by
        simp only [pairsToWord, evalWord_cons, evalStep, Homeomorph.trans_apply,
          Homeomorph.coe_addRight, htail_eq, htop_B]
        change f.toHomeomorph (tentFwd z δ η z) = f.toHomeomorph (z + η)
        rw [tentFwd_at_center hδ]
      have hdgf₀ : dist g f₀ < ε :=
        lt_of_le_of_lt (dist_triangle g f f₀) (by linarith [Metric.mem_ball.mp hff₀])
      refine ⟨g, hdgf₀, x₀, hx₀I, ?_⟩
      rw [hgeval, ← hfix]
      have hfz : evalWord f (pairsToWord (p_top :: ps_tail)) x₀ = f.toHomeomorph z := by
        simp only [pairsToWord, evalWord_cons, evalStep, ne_eq, Homeomorph.coe_addRight,
            Homeomorph.trans_apply, z]
      rw [hfz]
      intro heq
      have := f.toHomeomorph.injective heq
      linarith
    · exact ⟨f, lt_trans (Metric.mem_ball.mp hff₀) (half_lt_self hε), x₀, hx₀I, hfix⟩

/-- Odd-length step `m ≥ 3` of the strong induction: conjugate by the last step to reduce length. -/
private lemma dense_openSetU_odd {s₁ s₂ : Step} {rest : List Step}
    (hw : IsAltWord (s₁ :: s₂ :: rest)) (hodd : Odd (s₁ :: s₂ :: rest).length) (I : RatInt)
    (hIH : ∀ w' : List Step, IsAltWord w' → w'.length < (s₁ :: s₂ :: rest).length →
      ∀ J : RatInt, Dense (openSetU w' J)) :
    Dense (openSetU (s₁ :: s₂ :: rest) I) := by
  have hrest_ne : rest ≠ [] := by
    rintro rfl
    rcases hodd with ⟨k, hk⟩
    simp only [List.length_cons, List.length_nil, zero_add, Nat.reduceAdd, Nat.reduceEqDiff,
        mul_eq_one, OfNat.ofNat_ne_one, false_and] at hk
  let s_last : Step := (s₂ :: rest).getLast (List.cons_ne_nil _ _)
  let mid : List Step := (s₂ :: rest).dropLast
  have hdecomp : s₂ :: rest = mid ++ [s_last] := (List.dropLast_append_getLast _).symm
  have hmid_ne : mid ≠ [] := by
    intro h
    have hlen0 : rest.length = 0 := by
      have := congrArg List.length hdecomp
      rw [h] at this
      simp only [List.length_cons, List.nil_append, List.length_nil] at this
      omega
    exact hrest_ne (List.eq_nil_of_length_eq_zero hlen0)
  have hsame_side : s₁.1 = s_last.1 :=
    (isAltChain_parity (s₁ :: s₂ :: rest) hw.2 s₁ s_last rfl
      (by rw [List.getLast?_cons_cons, List.getLast?_eq_some_getLast])).2 hodd
  have hstep_comb : ∀ (f : BddHomeo) (q₁ q₂ : Qnz) (side : Side) (y : ℝ),
      evalStep f (side, q₂) (evalStep f (side, q₁) y) =
        if h0 : q₁.val + q₂.val = 0 then y
        else evalStep f (side, ⟨q₁.val + q₂.val, h0⟩) y := by
    intro f q₁ q₂ side y
    cases side with
    | L =>
      split_ifs with h0
      · simp only [evalStep, Homeomorph.coe_addRight]
        have : (q₁.val : ℝ) + (q₂.val : ℝ) = 0 := by exact_mod_cast h0
        linarith
      · simp only [evalStep, Homeomorph.coe_addRight, Rat.cast_add]; ring
    | R =>
      split_ifs with h0
      · simp only [evalStep, Homeomorph.trans_apply, Homeomorph.coe_addRight,
          f.toHomeomorph.symm_apply_apply]
        have : (q₁.val : ℝ) + (q₂.val : ℝ) = 0 := by exact_mod_cast h0
        have heq : f.toHomeomorph.symm y + (q₁.val : ℝ) + (q₂.val : ℝ) =
            f.toHomeomorph.symm y := by linarith
        rw [heq, f.toHomeomorph.apply_symm_apply]
      · simp only [evalStep, Homeomorph.trans_apply, Homeomorph.coe_addRight,
          f.toHomeomorph.symm_apply_apply, Rat.cast_add]
        congr 1; ring
  have hconj : ∀ f x,
      evalStep f s_last (evalWord f (s₁ :: s₂ :: rest) x) =
        evalStep f s_last (evalStep f s₁ (evalWord f mid (evalStep f s_last x))) := fun f x => by
    rw [hdecomp]
    simp only [evalWord_cons, evalWord_append, evalWord_nil]
  have hmid_ch : IsAltChain mid := by
    have hch : IsAltChain (s₂ :: rest) := hw.2.2
    rw [hdecomp] at hch
    exact (isAltChain_append_iff.mp hch).1
  have hmid_head : ∀ s, mid.head? = some s → s.1 ≠ s₁.1 := by
    intro s hs
    have hch := hw.2
    rw [hdecomp] at hch
    have hcons : (s₁ :: mid) ++ [s_last] = s₁ :: (mid ++ [s_last]) := rfl
    rw [← hcons] at hch
    have hch1 := (isAltChain_append_iff.mp hch).1
    cases hmid : mid with
    | nil => exact (hmid_ne hmid).elim
    | cons m ms =>
      rw [hmid] at hs hch1
      simp only [List.head?_cons, Option.some.injEq] at hs; subst hs
      exact hch1.1.symm
  have hmid_len : mid.length < (s₁ :: s₂ :: rest).length := by
    have := congrArg List.length hdecomp
    simp only [List.length_cons, List.length_append] at this ⊢
    omega
  by_cases hsum0 : s₁.2.val + s_last.2.val = 0
  · have hmid_alt : IsAltWord mid := ⟨hmid_ne, hmid_ch⟩
    have hD : Dense (⋂ J : RatInt, openSetU mid J) :=
      dense_iInter_of_isOpen (fun J => isOpen_openSetU mid J)
        (fun J => hIH mid hmid_alt hmid_len J)
    refine hD.mono fun f hf => ?_
    have hUopen : IsOpen ((evalStep f s_last) '' Ioo (I.val.1 : ℝ) (I.val.2 : ℝ)) :=
      (evalStep f s_last).isOpenMap _ isOpen_Ioo
    have hUne : ((evalStep f s_last) '' Ioo (I.val.1 : ℝ) (I.val.2 : ℝ)).Nonempty :=
      (nonempty_Ioo.mpr (Rat.cast_lt.mpr I.property)).image _
    obtain ⟨J, hJsub⟩ := exists_ratInt_subset_open hUopen hUne
    obtain ⟨y, hyJ, hyne⟩ := mem_iInter.mp hf J
    obtain ⟨x, hxI, rfl⟩ := hJsub hyJ
    refine ⟨x, hxI, fun hfix => hyne ?_⟩
    have h1 := congrArg (evalStep f s_last) hfix
    rw [hconj f x] at h1
    rcases s₁ with ⟨side₁, q₁⟩
    rcases s_last with ⟨side₂, q₂⟩
    dsimp only at hsame_side hsum0
    subst hsame_side
    rw [hstep_comb f q₁ q₂ side₁, dite_eq_left_of_eq_true (eq_true hsum0)] at h1
    exact h1
  · let s_comb : Step := (s₁.1, ⟨s₁.2.val + s_last.2.val, hsum0⟩)
    let w' : List Step := s_comb :: mid
    have hw'_alt : IsAltWord w' := by
      refine ⟨List.cons_ne_nil _ _, ?_⟩
      change IsAltChain (s_comb :: mid)
      cases hmid : mid with
      | nil => exact (hmid_ne hmid).elim
      | cons m₀ ms =>
        exact ⟨(hmid_head m₀ (by simp only [hmid, List.head?_cons])).symm, hmid ▸ hmid_ch⟩
    have hw'_len : w'.length < (s₁ :: s₂ :: rest).length := by
      have := congrArg List.length hdecomp
      simp only [w', List.length_cons, List.length_append] at this ⊢
      omega
    have hD : Dense (⋂ J : RatInt, openSetU w' J) :=
      dense_iInter_of_isOpen (fun J => isOpen_openSetU w' J)
        (fun J => hIH w' hw'_alt hw'_len J)
    refine hD.mono fun f hf => ?_
    have hUopen : IsOpen ((evalStep f s_last) '' Ioo (I.val.1 : ℝ) (I.val.2 : ℝ)) :=
      (evalStep f s_last).isOpenMap _ isOpen_Ioo
    have hUne : ((evalStep f s_last) '' Ioo (I.val.1 : ℝ) (I.val.2 : ℝ)).Nonempty :=
      (nonempty_Ioo.mpr (Rat.cast_lt.mpr I.property)).image _
    obtain ⟨J, hJsub⟩ := exists_ratInt_subset_open hUopen hUne
    obtain ⟨y, hyJ, hyne⟩ := mem_iInter.mp hf J
    obtain ⟨x, hxI, rfl⟩ := hJsub hyJ
    refine ⟨x, hxI, fun hfix => hyne ?_⟩
    have h1 := congrArg (evalStep f s_last) hfix
    rw [hconj f x] at h1
    rcases s₁ with ⟨side₁, q₁⟩
    rcases s_last with ⟨side₂, q₂⟩
    dsimp only at hsame_side hsum0
    subst hsame_side
    rw [hstep_comb f q₁ q₂ side₁, dite_eq_right_of_eq_false (eq_false hsum0)] at h1
    exact h1

/-- Strong induction on `|w|`: `openSetU w I` is dense in `BddHomeo` for every nonempty alternating
word `w` and rational open interval `I`. -/
private lemma dense_openSetU : ∀ (m : ℕ) (w : List Step),
    IsAltWord w → w.length = m → ∀ I : RatInt, Dense (openSetU w I) := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro w hw hlen I
    match w with
    | [] => exact (hw.1 rfl).elim
    | [s] =>
      rw [Metric.dense_iff]
      intro f₀ ε hε
      obtain ⟨x, hxI⟩ := nonempty_Ioo.mpr (Rat.cast_lt (K := ℝ).mpr I.property)
      refine ⟨f₀, by simpa only [Metric.mem_ball, dist_self, gt_iff_lt] using hε, x, hxI, ?_⟩
      rcases s with ⟨side, q⟩
      cases side with
      | L =>
        simp only [evalWord_cons, evalWord_nil, evalStep, Homeomorph.coe_addRight]
        intro heq
        exact q.property (Rat.cast_eq_zero (α := ℝ).mp (by linarith))
      | R =>
        simp only [evalWord_cons, evalWord_nil, evalStep, Homeomorph.trans_apply,
          Homeomorph.coe_addRight]
        intro heq
        have h1 := congrArg f₀.toHomeomorph.symm heq
        rw [f₀.toHomeomorph.symm_apply_apply] at h1
        exact q.property (Rat.cast_eq_zero (α := ℝ).mp (by linarith))
    | s₁ :: s₂ :: rest =>
      by_cases heven : Even (s₁ :: s₂ :: rest).length
      · cases hs1 : s₁.1 with
        | R =>
          obtain ⟨ps, hpsne, hps⟩ := exists_pairs_of_RL_word (s₁ :: s₂ :: rest) hw heven
            (fun s hs => by
              simp only [List.head?_cons, Option.some.injEq] at hs; subst hs; exact hs1)
          rw [hps]
          exact dense_openSetU_RL hpsne I fun w' hw' hlen' J =>
            ih w'.length (by rw [← hlen, hps]; exact hlen') w' hw' rfl J
        | L =>
          have hs2 : s₂.1 = .R := by
            have hne : s₁.1 ≠ s₂.1 := hw.2.1
            cases h2 : s₂.1 <;> simp_all
          let w' : List Step := (s₂ :: rest) ++ [s₁]
          have hw'_len : w'.length = (s₁ :: s₂ :: rest).length := by simp [w']
          have hw'_even : Even w'.length := hw'_len ▸ heven
          have hw'_alt : IsAltWord w' := by
            refine ⟨by simp [w'], isAltChain_append_iff.mpr ⟨hw.2.2, trivial, fun x y hx hy => ?_⟩⟩
            simp only [List.head?_cons, Option.some.injEq] at hy; subst hy
            exact ((isAltChain_parity (s₁ :: s₂ :: rest) hw.2 s₁ x rfl
              (by simpa only [List.getLast?_cons_cons] using hx)).1 heven).symm
          obtain ⟨ps, hpsne, hps⟩ := exists_pairs_of_RL_word w' hw'_alt hw'_even
            (fun s hs => by simp only [w', List.cons_append, List.head?_cons,
              Option.some.injEq] at hs; subst hs; exact hs2)
          let I' : RatInt := ⟨(I.val.1 - s₁.2.val, I.val.2 - s₁.2.val),
            sub_lt_sub_right I.property _⟩
          have hdense' : Dense (openSetU w' I') := by
            rw [hps]
            exact dense_openSetU_RL hpsne I' fun u hu hlu J =>
              ih u.length (by rw [← hlen, ← hw'_len, hps]; exact hlu) u hu rfl J
          refine hdense'.mono fun f hf => ?_
          rcases hf with ⟨y, hyI', hyne⟩
          rcases s₁ with ⟨a, q⟩
          dsimp only at hs1
          subst hs1
          refine ⟨y + (q.val : ℝ), ⟨?_, ?_⟩, ?_⟩
          · have h1 := hyI'.1; simp only [I', Rat.cast_sub] at h1; linarith
          · have h2 := hyI'.2; simp only [I', Rat.cast_sub] at h2; linarith
          · intro hfix
            apply hyne
            have hstep : evalWord f w' y = evalWord f (s₂ :: rest) (y + (q.val : ℝ)) := by
              simp only [w', evalWord_append, evalWord_cons, evalWord_nil, evalStep,
                Homeomorph.coe_addRight]
            rw [hstep]
            have h1 : evalWord f ((.L, q) :: s₂ :: rest) (y + (q.val : ℝ)) =
                evalWord f (s₂ :: rest) (y + (q.val : ℝ)) + (q.val : ℝ) := by
              simp only [evalWord_cons, evalStep, Homeomorph.coe_addRight]
            linarith
      · exact dense_openSetU_odd hw (Nat.not_even_iff_odd.mp heven) I fun w' hw' hlen' J =>
          ih w'.length (hlen ▸ hlen') w' hw' rfl J

/-- Existence of a generic `f : BddHomeo` such that `⋃_{w ≠ ε} Fix(w_f)` is meagre. -/
private lemma exists_generic_homeo :
    ∃ f : BddHomeo, ∀ (w : List Step), IsAltWord w → ∀ I : RatInt, f ∈ openSetU w I := by
  have : Countable Step := countable_step
  let Idx := Σ w : {w : List Step // IsAltWord w}, RatInt
  have hdense : Dense (⋂ p : Idx, openSetU p.1.val p.2) :=
    dense_iInter_of_isOpen (fun p => isOpen_openSetU p.1.val p.2)
      (fun p => dense_openSetU p.1.val.length p.1.val p.1.property rfl p.2)
  obtain ⟨f, hf⟩ := hdense.nonempty
  exact ⟨f, fun w hw I => mem_iInter.mp hf ⟨⟨w, hw⟩, I⟩⟩

/-! ### 5. Bipartite forest orientation and Vitali selector decomposition -/

private def ratSet : Set ℝ := range ((↑) : ℚ → ℝ)

private def ratSetoid : Setoid ℝ where
  r x y := x - y ∈ ratSet
  iseqv :=
    { refl := fun x => ⟨0, by simp only [Rat.cast_zero, sub_self]⟩
      symm := fun {x y} ⟨q, hq⟩ => ⟨-q, by push_cast; linarith⟩
      trans := fun {x y z} ⟨q₁, h₁⟩ ⟨q₂, h₂⟩ => ⟨q₁ + q₂, by push_cast; linarith⟩ }

private abbrev Coset := Quotient ratSetoid

private def mkQ (x : ℝ) : Coset := Quotient.mk ratSetoid x

private abbrev Vert := Coset ⊕ Coset

/-- A partial `ℚ`-selector (meeting each `ℚ`-coset in at most one point) extends to a Vitali
`ℚ`-selector. -/
private lemma exists_vitaliSelector_of_partial (A : Set ℝ)
    (hpart : ∀ x ∈ A, ∀ y ∈ A, x - y ∈ ratSet → x = y) :
    ∃ V : Set ℝ, IsVitaliSelector ratSet V ∧ A ⊆ V := by
  classical
  let pick : Coset → ℝ := fun c =>
    if h : ∃ a ∈ A, mkQ a = c then h.choose else Quotient.out c
  have hpick_mk : ∀ c : Coset, mkQ (pick c) = c := fun c => by
    dsimp only [pick]
    split_ifs with h
    · exact h.choose_spec.2
    · exact Quotient.out_eq c
  refine ⟨range pick, fun x => ?_, fun a ha => ?_⟩
  · refine ⟨pick (mkQ x), ⟨⟨mkQ x, rfl⟩, ?_⟩, ?_⟩
    · exact Quotient.exact (hpick_mk (mkQ x)).symm
    · rintro y ⟨⟨c, rfl⟩, hxy⟩
      have hmk : mkQ (pick c) = mkQ x := (Quotient.sound hxy).symm
      rw [hpick_mk] at hmk
      rw [hmk]
  · refine ⟨mkQ a, ?_⟩
    have hex : ∃ a' ∈ A, mkQ a' = mkQ a := ⟨a, ha, rfl⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact hpart hex.choose hex.choose_spec.1 a ha (Quotient.exact hex.choose_spec.2)

/-- Adjacency in the bipartite graph on `Coset ⊕ Coset` with edge set `E`. -/
private def Adj (f : BddHomeo) (E : Set ℝ) : Vert → Vert → Prop
  | .inl c₁, .inr c₂ => ∃ x ∈ E, mkQ x = c₁ ∧ mkQ (f.toHomeomorph.symm x) = c₂
  | .inr c₂, .inl c₁ => ∃ x ∈ E, mkQ x = c₁ ∧ mkQ (f.toHomeomorph.symm x) = c₂
  | .inl _, .inl _ => False
  | .inr _, .inr _ => False

private lemma adj_symm {f : BddHomeo} {E : Set ℝ} {u v : Vert} (h : Adj f E u v) :
    Adj f E v u := by
  cases u <;> cases v <;> exact h

private lemma adj_bipartite {f : BddHomeo} {E : Set ℝ} {u v : Vert} (h : Adj f E u v) :
    (u.isLeft ∧ v.isRight) ∨ (u.isRight ∧ v.isLeft) := by
  cases u <;> cases v <;> simp_all [Adj]

/-- A walk in `(Vert, Adj f E)` represented as a nonempty list of vertices. -/
private inductive IsWalk (f : BddHomeo) (E : Set ℝ) : List Vert → Prop
  | single (u : Vert) : IsWalk f E [u]
  | cons {u v : Vert} {vs : List Vert} :
      Adj f E u v → IsWalk f E (v :: vs) → IsWalk f E (u :: v :: vs)

private lemma isWalk_ne_nil {f : BddHomeo} {E : Set ℝ} {l : List Vert} (h : IsWalk f E l) :
    l ≠ [] := by
  cases h <;> simp

private lemma isWalk_append {f : BddHomeo} {E : Set ℝ} {l₁ l₂ : List Vert} {w : Vert}
    (h₁ : IsWalk f E (l₁ ++ [w])) (h₂ : IsWalk f E (w :: l₂)) :
    IsWalk f E (l₁ ++ w :: l₂) := by
  induction l₁ with
  | nil => exact h₂
  | cons a rest ih =>
    cases rest with
    | nil =>
      cases h₁ with
      | cons hadj _ => exact IsWalk.cons hadj h₂
    | cons b bs =>
      cases h₁ with
      | cons hadj hrest => exact IsWalk.cons hadj (ih hrest)

private lemma isWalk_reverse {f : BddHomeo} {E : Set ℝ} {l : List Vert} (h : IsWalk f E l) :
    IsWalk f E l.reverse := by
  induction h with
  | single u => exact IsWalk.single u
  | @cons u v vs hadj hrest ih =>
    rw [List.reverse_cons]
    rw [List.reverse_cons] at ih ⊢
    rw [List.append_assoc]
    exact isWalk_append ih (IsWalk.cons (adj_symm hadj) (IsWalk.single u))

private lemma isWalk_take {f : BddHomeo} {E : Set ℝ} {l : List Vert} (h : IsWalk f E l)
    {k : ℕ} (hk : 1 ≤ k) : IsWalk f E (l.take k) := by
  induction h generalizing k with
  | single u =>
    cases k with
    | zero => omega
    | succ k' => simp only [List.take_succ_cons, List.take_nil, IsWalk.single]
  | @cons u v vs hadj hrest ih =>
    cases k with
    | zero => omega
    | succ k' =>
      cases k' with
      | zero => exact IsWalk.single u
      | succ k'' =>
        have h1 : (u :: v :: vs).take (k'' + 2) = u :: (v :: vs).take (k'' + 1) := rfl
        rw [h1]
        have hsub := ih (Nat.succ_le_succ (Nat.zero_le k''))
        cases hv : (v :: vs).take (k'' + 1) with
        | nil => exact (isWalk_ne_nil hsub hv).elim
        | cons w ws =>
          have hwv : w = v := by
            have := congrArg List.head? hv; simp at this; exact this.symm
          subst hwv
          rw [hv] at hsub
          exact IsWalk.cons hadj hsub

private lemma isWalk_drop {f : BddHomeo} {E : Set ℝ} {l : List Vert} (h : IsWalk f E l)
    {k : ℕ} (hk : k < l.length) : IsWalk f E (l.drop k) := by
  induction h generalizing k with
  | single u =>
    cases k with
    | zero => exact IsWalk.single u
    | succ _ => simp only [List.length_cons, List.length_nil, zero_add, Order.lt_one_iff,
        Nat.add_eq_zero_iff, one_ne_zero, and_false] at hk
  | @cons u v vs hadj hrest ih =>
    cases k with
    | zero => exact IsWalk.cons hadj hrest
    | succ k' =>
      simp only [List.drop_succ_cons]
      exact ih (by simp only [List.length_cons] at hk ⊢; omega)

private lemma isWalk_parity {f : BddHomeo} {E : Set ℝ} {l : List Vert} (h : IsWalk f E l) :
    ∀ u v, l.head? = some u → l.getLast? = some v →
      (Even (l.length - 1) ↔ u.isLeft = v.isLeft) := by
  induction h with
  | single w =>
    intro u v hu hv
    simp only [List.head?_cons, List.getLast?_singleton, Option.some.injEq] at hu hv
    subst hu; subst hv
    simp only [List.length_cons, List.length_nil, zero_add, tsub_self, Even.zero]
  | @cons a b bs hadj hrest ih =>
    intro u v hu hv
    simp only [List.head?_cons, Option.some.injEq] at hu; subst hu
    have hv' : (b :: bs).getLast? = some v := by simpa only [List.getLast?_cons_cons] using hv
    have ih' := ih b v rfl hv'
    have hflip : a.isLeft ≠ b.isLeft := by
      cases a <;> cases b <;> simp_all [Adj]
    have hlen : (a :: b :: bs).length - 1 = ((b :: bs).length - 1) + 1 := by simp
    rw [hlen, Nat.even_add_one, ih']
    cases ha : a.isLeft <;> cases hb : b.isLeft <;> cases hv0 : v.isLeft <;> simp_all

private lemma no_parallel_edges {f : BddHomeo} {E : Set ℝ}
    (hE : ∀ x ∈ E, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x)
    {x y : ℝ} (hx : x ∈ E) (hxyQ : mkQ x = mkQ y)
    (hxyF : mkQ (f.toHomeomorph.symm x) = mkQ (f.toHomeomorph.symm y)) : x = y := by
  by_contra hne
  obtain ⟨q, hq⟩ := Quotient.exact hxyQ.symm
  have hq0 : q ≠ 0 := by
    intro h0; apply hne; subst h0; simp only [Rat.cast_zero] at hq; linarith
  obtain ⟨r, hr⟩ := Quotient.exact hxyF
  have hr0 : r ≠ 0 := by
    intro h0; apply hne; subst h0; simp only [Rat.cast_zero] at hr
    exact f.toHomeomorph.symm.injective (by linarith)
  let w : List Step := [(.R, ⟨r, hr0⟩), (.L, ⟨q, hq0⟩)]
  have hw : IsAltWord w := ⟨by simp [w], ⟨by simp, trivial⟩⟩
  apply hE x hx w hw
  simp only [w, evalWord_cons, evalWord_nil, evalStep, Homeomorph.trans_apply,
    Homeomorph.coe_addRight]
  have hy : x + (q : ℝ) = y := by linarith
  rw [hy]
  have hfx : f.toHomeomorph.symm y + (r : ℝ) = f.toHomeomorph.symm x := by linarith
  rw [hfx, f.toHomeomorph.apply_symm_apply]

/-- An open `Nodup` walk starting and ending at `Sum.inl` of length `≥ 3` yields an alternating
word starting and ending with `R` mapping the first edge to the last edge's right endpoint. -/
private lemma open_walk_inl_to_word {f : BddHomeo} {E : Set ℝ} :
    ∀ (n : ℕ) (l : List Vert), l.length = n →
      IsWalk f E l → l.Nodup → 3 ≤ l.length →
      ∀ (x₀ : ℝ) (v₀ u_end : Coset) (rest : List Vert),
        l = .inl (mkQ x₀) :: .inr v₀ :: rest →
        l.getLast? = some (.inl u_end) →
        x₀ ∈ E → mkQ (f.toHomeomorph.symm x₀) = v₀ →
        ∃ (w : List Step) (y_end : ℝ) (v_prev : Coset),
          IsAltWord w ∧ (∀ s, w.head? = some s → s.1 = .R) ∧
          (∀ s, w.getLast? = some s → s.1 = .R) ∧
          y_end ∈ E ∧ mkQ y_end = u_end ∧ mkQ (f.toHomeomorph.symm y_end) = v_prev ∧
          l.dropLast.getLast? = some (.inr v_prev) ∧
          evalWord f w x₀ = y_end := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro l hlen hwalk hnodup hge3 x₀ v₀ u_end rest hl hlast hx₀ hv₀
    subst hl
    cases rest with
    | nil => simp only [List.length_cons, List.length_nil, zero_add, Nat.reduceAdd,
        Nat.reduceLeDiff] at hge3
    | cons u₁ rest₁ =>
      cases hwalk with
      | cons hadj0 hwalk1 =>
        cases hwalk1 with
        | cons hadj1 hwalk2 =>
          cases u₁ with
          | inr _ => exact hadj1.elim
          | inl c₁ =>
            rcases hadj1 with ⟨y₀, hy₀E, hy₀c₁, hy₀v₀⟩
            have hc0_ne_c1 : mkQ x₀ ≠ c₁ := by
              intro heq
              have hnot := (List.nodup_cons.mp hnodup).1
              apply hnot
              rw [heq]; simp only [List.mem_cons, reduceCtorEq, true_or, or_true]
            have hx₀y₀ : x₀ ≠ y₀ := fun h => hc0_ne_c1 (by rw [h, hy₀c₁])
            obtain ⟨r₀, hr₀⟩ := Quotient.exact (hv₀.trans hy₀v₀.symm).symm
            have hr₀0 : r₀ ≠ 0 := by
              intro h0; apply hx₀y₀; subst h0; simp only [Rat.cast_zero] at hr₀
              exact f.toHomeomorph.symm.injective (by linarith)
            have hstep0 : evalStep f (.R, ⟨r₀, hr₀0⟩) x₀ = y₀ := by
              simp only [evalStep, Homeomorph.trans_apply, Homeomorph.coe_addRight]
              have : f.toHomeomorph.symm x₀ + (r₀ : ℝ) = f.toHomeomorph.symm y₀ := by linarith
              rw [this, f.toHomeomorph.apply_symm_apply]
            cases rest₁ with
            | nil =>
              simp only [List.getLast?_cons_cons, List.getLast?_singleton, Option.some.injEq,
                Sum.inl.injEq] at hlast
              subst hlast
              refine ⟨[(.R, ⟨r₀, hr₀0⟩)], y₀, v₀,
                ⟨by simp only [ne_eq, List.cons_ne_self, not_false_eq_true], trivial⟩,
                fun s hs => by simp only [List.head?_cons, Option.some.injEq] at hs; subst hs; rfl,
                fun s hs => by
                  simp only [List.getLast?_singleton, Option.some.injEq] at hs; subst hs; rfl,
                hy₀E, hy₀c₁, hy₀v₀, by simp, by simp [hstep0]⟩
            | cons v₁ rest₂ =>
              cases hwalk2 with
              | cons hadj2 hwalk3 =>
                cases v₁ with
                | inl _ => exact hadj2.elim
                | inr d₁ =>
                  rcases hadj2 with ⟨x₁, hx₁E, hx₁c₁, hx₁d₁⟩
                  have hv0_ne_d1 : v₀ ≠ d₁ := by
                    intro heq
                    have hnd1 := (List.nodup_cons.mp hnodup).2
                    have hnot := (List.nodup_cons.mp hnd1).1
                    apply hnot; rw [heq]; simp only [List.mem_cons, reduceCtorEq, true_or, or_true]
                  have hy₀x₁ : y₀ ≠ x₁ := fun h => hv0_ne_d1 (by rw [← hy₀v₀, h, hx₁d₁])
                  obtain ⟨q₀, hq₀⟩ := Quotient.exact (hy₀c₁.trans hx₁c₁.symm).symm
                  have hq₀0 : q₀ ≠ 0 := by
                    intro h0; apply hy₀x₁; subst h0; simp only [Rat.cast_zero] at hq₀; linarith
                  have hstep1 : evalStep f (.L, ⟨q₀, hq₀0⟩) y₀ = x₁ := by
                    simp only [evalStep, Homeomorph.coe_addRight]; linarith
                  have hsub_walk : IsWalk f E (.inl c₁ :: .inr d₁ :: rest₂) :=
                    IsWalk.cons ⟨x₁, hx₁E, hx₁c₁, hx₁d₁⟩ hwalk3
                  have hsub_nd : (.inl c₁ :: .inr d₁ :: rest₂ : List Vert).Nodup :=
                    (List.nodup_cons.mp (List.nodup_cons.mp hnodup).2).2
                  have hsub_last : (.inl c₁ :: .inr d₁ :: rest₂ : List Vert).getLast? =
                      some (.inl u_end) := by
                    simpa only [List.getLast?_cons_cons] using hlast
                  have hsub_ge3 : 3 ≤ (.inl c₁ :: .inr d₁ :: rest₂ : List Vert).length := by
                    cases rest₂ with
                    | nil =>
                      simp only [List.getLast?_cons_cons, List.getLast?_singleton,
                        Option.some.injEq] at hsub_last
                      exact absurd hsub_last (by simp only [reduceCtorEq, not_false_eq_true])
                    | cons _ _ => simp only [List.length_cons, le_add_iff_nonneg_left, zero_le]
                  have hsub_lt : (.inl c₁ :: .inr d₁ :: rest₂ : List Vert).length < n := by
                    simp only [List.length_cons] at hlen ⊢; omega
                  have hsub_eq : (.inl c₁ :: .inr d₁ :: rest₂ : List Vert) =
                      .inl (mkQ x₁) :: .inr d₁ :: rest₂ := by rw [hx₁c₁]
                  obtain ⟨w_tail, y_end, v_prev, hwt_alt, hwt_head, hwt_last, hy_end, hy_end_c,
                    hy_end_v, hdrop_last, hwt_eval⟩ :=
                    ih _ hsub_lt (.inl c₁ :: .inr d₁ :: rest₂) rfl hsub_walk hsub_nd hsub_ge3
                      x₁ d₁ u_end rest₂ hsub_eq hsub_last hx₁E hx₁d₁
                  let w : List Step := w_tail ++ [(.L, ⟨q₀, hq₀0⟩), (.R, ⟨r₀, hr₀0⟩)]
                  have hw_alt : IsAltWord w := by
                    refine ⟨by simp [w], ?_⟩
                    rw [isAltChain_append_iff]
                    refine ⟨hwt_alt.2, ⟨by simp, trivial⟩, fun a b ha hb => ?_⟩
                    have haR : a.1 = .R := hwt_last a ha
                    simp only [List.head?_cons, Option.some.injEq] at hb
                    rw [← hb, haR]; simp only [ne_eq, reduceCtorEq, not_false_eq_true]
                  have hw_head : ∀ s, w.head? = some s → s.1 = .R := by
                    intro s hs
                    cases hw0 : w_tail with
                    | nil => exact (hwt_alt.1 hw0).elim
                    | cons t ts =>
                      simp only [w, hw0, List.cons_append, List.head?_cons,
                        Option.some.injEq] at hs
                      exact hwt_head s (by simp only [hw0, hs, List.head?_cons])
                  have hw_last : ∀ s, w.getLast? = some s → s.1 = .R := by
                    intro s hs
                    have : w.getLast? = some (.R, ⟨r₀, hr₀0⟩) := by simp only [ne_eq,
                        List.getLast?_append, List.getLast?_cons_cons, List.getLast?_singleton,
                        Option.some_or, w]
                    rw [this, Option.some.injEq] at hs
                    rw [← hs]
                  have hdrop_eq : (.inl (mkQ x₀) :: .inr v₀ :: .inl c₁ :: .inr d₁ :: rest₂ :
                      List Vert).dropLast.getLast? = some (.inr v_prev) := by
                    cases rest₂ with
                    | nil =>
                      simp only [List.getLast?_cons_cons, List.getLast?_singleton,
                        Option.some.injEq] at hsub_last
                      exact absurd hsub_last (by simp only [reduceCtorEq, not_false_eq_true])
                    | cons a as =>
                      simpa only [ne_eq, reduceCtorEq, not_false_eq_true,
                          List.dropLast_cons_of_ne_nil, List.getLast?_cons_cons] using hdrop_last
                  refine ⟨w, y_end, v_prev, hw_alt, hw_head, hw_last, hy_end, hy_end_c, hy_end_v,
                    hdrop_eq, ?_⟩
                  simp only [w, evalWord_append, evalWord_cons, evalWord_nil, hstep0, hstep1]
                  exact hwt_eval

/-- A simple closed walk of length `≥ 5` starting at `Sum.inl` cannot exist when `E` avoids all
fixed points of nonempty alternating words. -/
private lemma no_simple_cycle_inl {f : BddHomeo} {E : Set ℝ}
    (hE : ∀ x ∈ E, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x)
    (c' : List Vert) (hwalk' : IsWalk f E c') (hnd' : c'.dropLast.Nodup) (hge5' : 5 ≤ c'.length)
    (hcl' : c'.head? = c'.getLast?) (hhead' : ∀ u, c'.head? = some u → u.isLeft = true) :
    False := by
  cases c' with
  | nil => simp only [List.length_nil, nonpos_iff_eq_zero, OfNat.ofNat_ne_zero] at hge5'
  | cons u₀ rest =>
    cases u₀ with
    | inr _ =>
      have := hhead' (.inr _) rfl
      simp only [Sum.isLeft_inr, Bool.false_eq_true] at this
    | inl c₀ =>
      cases rest with
      | nil => simp only [List.length_cons, List.length_nil, zero_add,
          Nat.not_ofNat_le_one] at hge5'
      | cons v₀ rest₁ =>
        cases hwalk' with
        | cons hadj0 hwalk1 =>
          cases v₀ with
          | inl _ => exact hadj0.elim
          | inr d₀ =>
            rcases hadj0 with ⟨x₀, hx₀E, rfl, hx₀d₀⟩
            have hadj0' : Adj f E (.inl (mkQ x₀)) (.inr d₀) := ⟨x₀, hx₀E, rfl, hx₀d₀⟩
            let c_full : List Vert := .inl (mkQ x₀) :: .inr d₀ :: rest₁
            let c_dl : List Vert := c_full.dropLast
            let l : List Vert := c_dl.dropLast
            have hc_len : 5 ≤ c_full.length := hge5'
            have hnd_dl : c_dl.Nodup := hnd'
            have hwalk_full : IsWalk f E c_full := IsWalk.cons hadj0' hwalk1
            have hne_c : c_full ≠ [] := List.cons_ne_nil _ _
            have hdl_len : 4 ≤ c_dl.length := by
              simp only [c_dl, List.length_dropLast]; omega
            have hdrop_ne : c_dl ≠ [] := fun h => by rw [h] at hdl_len; simp only [List.length_nil,
                nonpos_iff_eq_zero, OfNat.ofNat_ne_zero] at hdl_len
            have hl_len : 3 ≤ l.length := by
              simp only [l, List.length_dropLast]; omega
            have hc_last : c_full.getLast? = some (.inl (mkQ x₀)) := hcl'.symm
            have hc_decomp : c_full = c_dl ++ [.inl (mkQ x₀)] := by
              have h1 := List.dropLast_append_getLast hne_c
              have h2 : c_full.getLast hne_c = .inl (mkQ x₀) := by
                have := List.getLast?_eq_some_getLast hne_c
                rw [hc_last] at this; exact Option.some.inj this.symm
              rw [← h2]; exact h1.symm
            have hwalk_dl : IsWalk f E c_dl := by
              have h1 : c_dl = c_full.take c_dl.length := by
                have := List.take_left' (l₁ := c_dl) (l₂ := [.inl (mkQ x₀)]) rfl
                rw [← hc_decomp] at this; exact this.symm
              rw [h1]
              exact isWalk_take hwalk_full (by omega)
            have hwalk_l : IsWalk f E l := by
              have h1 : l = c_dl.take l.length := by
                have h2 := List.dropLast_append_getLast hdrop_ne
                have h3 := List.take_left' (l₁ := l) (l₂ := [c_dl.getLast hdrop_ne]) rfl
                rw [h2] at h3; exact h3.symm
              rw [h1]; exact isWalk_take hwalk_dl (by omega)
            have hl_nd : l.Nodup := by
              have hpre : l <+: c_dl := List.dropLast_prefix c_dl
              rcases hpre with ⟨t, ht⟩
              rw [← ht] at hnd_dl
              exact (List.nodup_append.mp hnd_dl).1
            let v_last : Vert := c_dl.getLast hdrop_ne
            have hdl_decomp : c_dl = l ++ [v_last] := (List.dropLast_append_getLast hdrop_ne).symm
            have hadj_last : Adj f E v_last (.inl (mkQ x₀)) := by
              have h2 : c_full = l ++ [v_last, .inl (mkQ x₀)] := by
                rw [hc_decomp, hdl_decomp, List.append_assoc]; rfl
              have hdrop_w := isWalk_drop hwalk_full (k := l.length) (by rw [h2]; simp)
              rw [h2, List.drop_left] at hdrop_w
              cases hdrop_w with
              | cons hadj _ => exact hadj
            cases hv_last : v_last with
            | inl _ => rw [hv_last] at hadj_last; exact hadj_last.elim
            | inr d_last =>
              rw [hv_last] at hadj_last hdl_decomp
              rcases hadj_last with ⟨y_fin, hy_finE, hy_fin_c0, hy_fin_dlast⟩
              have hl_ne : l ≠ [] := fun h => by rw [h] at hl_len; simp only [List.length_nil,
                  nonpos_iff_eq_zero, OfNat.ofNat_ne_zero] at hl_len
              let u_prev : Vert := l.getLast hl_ne
              have hl_decomp : l = l.dropLast ++ [u_prev] :=
                (List.dropLast_append_getLast hl_ne).symm
              have hadj_prev : Adj f E u_prev (.inr d_last) := by
                have h2 : c_dl = l.dropLast ++ [u_prev, .inr d_last] := by
                  conv_lhs => rw [hdl_decomp, hl_decomp, List.append_assoc]
                  rfl
                have hdrop_w := isWalk_drop hwalk_dl (k := l.dropLast.length) (by rw [h2]; simp)
                rw [h2, List.drop_left] at hdrop_w
                cases hdrop_w with
                | cons hadj _ => exact hadj
              cases hu_prev : u_prev with
              | inr _ => rw [hu_prev] at hadj_prev; exact hadj_prev.elim
              | inl c_prev =>
                rw [hu_prev] at hadj_prev
                rcases hadj_prev with ⟨x_last, hx_lastE, hx_last_cprev, hx_last_dlast⟩
                have hl_start : ∃ rest_l, l = .inl (mkQ x₀) :: .inr d₀ :: rest_l := by
                  have hpre : l <+: c_full :=
                    (List.dropLast_prefix c_dl).trans (List.dropLast_prefix c_full)
                  rcases hpre with ⟨t, ht⟩
                  cases hl_def : l with
                  | nil => rw [hl_def] at hl_len; simp only [List.length_nil, nonpos_iff_eq_zero,
                      OfNat.ofNat_ne_zero] at hl_len
                  | cons a as =>
                    cases as with
                    | nil => rw [hl_def] at hl_len; simp only [List.length_cons, List.length_nil,
                        zero_add, Nat.not_ofNat_le_one] at hl_len
                    | cons b bs =>
                      rw [hl_def] at ht
                      simp only [c_full, List.cons_append, List.cons.injEq] at ht
                      exact ⟨bs, by rw [ht.1, ht.2.1]⟩
                obtain ⟨rest_l, hl_eq⟩ := hl_start
                have hl_last : l.getLast? = some (.inl c_prev) := by
                  rw [List.getLast?_eq_some_getLast hl_ne]; exact congrArg some hu_prev
                obtain ⟨w_open, y_prev, v_prev, hwo_alt, hwo_head, _, hy_prevE, hy_prev_c,
                  hy_prev_v, hldrop_last, hwo_eval⟩ :=
                  open_walk_inl_to_word l.length l rfl hwalk_l hl_nd hl_len x₀ d₀ c_prev rest_l
                    hl_eq hl_last hx₀E hx₀d₀
                have hvprev_ne_dlast : v_prev ≠ d_last := by
                  intro heq
                  rw [hdl_decomp] at hnd_dl
                  have hmem_l : (Sum.inr v_prev : Vert) ∈ l :=
                    List.dropLast_subset l (List.mem_of_getLast? hldrop_last)
                  have hdisj := (List.nodup_append.mp hnd_dl).2.2 (.inr v_prev) hmem_l
                    (.inr d_last) List.mem_cons_self
                  exact hdisj (by rw [heq])
                have hcprev_ne_c0 : c_prev ≠ mkQ x₀ := by
                  intro heq
                  have hmem_tail : (Sum.inl c_prev : Vert) ∈ (.inr d₀ :: rest_l : List Vert) := by
                    have hlast' : (.inr d₀ :: rest_l : List Vert).getLast? =
                        some (.inl c_prev) := by
                      rw [hl_eq] at hl_last
                      simpa only [List.getLast?_cons_cons] using hl_last
                    exact List.mem_of_getLast? hlast'
                  rw [hl_eq] at hl_nd
                  exact (List.nodup_cons.mp hl_nd).1 (heq ▸ hmem_tail)
                have hyprev_ne_xlast : y_prev ≠ x_last :=
                  fun h => hvprev_ne_dlast (by rw [← hy_prev_v, h, hx_last_dlast])
                obtain ⟨q_last, hq_last⟩ := Quotient.exact (hy_prev_c.trans hx_last_cprev.symm).symm
                have hq_last0 : q_last ≠ 0 := by
                  intro h0; apply hyprev_ne_xlast; subst h0; simp at hq_last; linarith
                have hstepL : evalStep f (.L, ⟨q_last, hq_last0⟩) y_prev = x_last := by
                  simp only [evalStep, Homeomorph.coe_addRight]; linarith
                have hxlast_ne_yfin : x_last ≠ y_fin :=
                  fun h => hcprev_ne_c0 (by rw [← hx_last_cprev, h, hy_fin_c0])
                obtain ⟨r_last, hr_last⟩ :=
                  Quotient.exact (hx_last_dlast.trans hy_fin_dlast.symm).symm
                have hr_last0 : r_last ≠ 0 := by
                  intro h0; apply hxlast_ne_yfin; subst h0; simp only [Rat.cast_zero] at hr_last
                  exact f.toHomeomorph.symm.injective (by linarith)
                have hstepR : evalStep f (.R, ⟨r_last, hr_last0⟩) x_last = y_fin := by
                  simp only [evalStep, Homeomorph.trans_apply, Homeomorph.coe_addRight]
                  have : f.toHomeomorph.symm x_last + (r_last : ℝ) = f.toHomeomorph.symm y_fin := by
                    linarith
                  rw [this, f.toHomeomorph.apply_symm_apply]
                have hch_w1 : IsAltChain
                    ((.R, ⟨r_last, hr_last0⟩) :: (.L, ⟨q_last, hq_last0⟩) :: w_open) := by
                  cases hw0 : w_open with
                  | nil => exact (hwo_alt.1 hw0).elim
                  | cons t ts =>
                    have htR : t.1 = .R := hwo_head t (by simp only [hw0, List.head?_cons])
                    exact ⟨by simp, by simp [htR], hw0 ▸ hwo_alt.2⟩
                by_cases hfin_eq : y_fin = x₀
                · let w_cyc : List Step :=
                    (.R, ⟨r_last, hr_last0⟩) :: (.L, ⟨q_last, hq_last0⟩) :: w_open
                  apply hE x₀ hx₀E w_cyc ⟨List.cons_ne_nil _ _, hch_w1⟩
                  simp only [w_cyc, evalWord_cons, hwo_eval, hstepL, hstepR, hfin_eq]
                · obtain ⟨q_fin, hq_fin⟩ := Quotient.exact hy_fin_c0.symm
                  have hq_fin0 : q_fin ≠ 0 := by
                    intro h0; apply hfin_eq; subst h0; simp only [Rat.cast_zero] at hq_fin; linarith
                  let w_cyc : List Step := (.L, ⟨q_fin, hq_fin0⟩) ::
                    (.R, ⟨r_last, hr_last0⟩) :: (.L, ⟨q_last, hq_last0⟩) :: w_open
                  have hw_cyc_alt : IsAltWord w_cyc := ⟨List.cons_ne_nil _ _, ⟨by simp, hch_w1⟩⟩
                  apply hE x₀ hx₀E w_cyc hw_cyc_alt
                  simp only [w_cyc, evalWord_cons, hwo_eval, hstepL, hstepR]
                  simp only [evalStep, Homeomorph.coe_addRight]
                  linarith

/-- A simple closed walk of length `≥ 5` cannot exist in `(Vert, Adj f E)` when `E` avoids all
fixed points of nonempty alternating words. -/
private lemma no_simple_cycle {f : BddHomeo} {E : Set ℝ}
    (hE : ∀ x ∈ E, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x)
    (c : List Vert) (hwalk : IsWalk f E c) (hnd : c.dropLast.Nodup) (hge5 : 5 ≤ c.length)
    (hclosed : c.head? = c.getLast?) : False := by
  cases c with
  | nil => simp only [List.length_nil, nonpos_iff_eq_zero, OfNat.ofNat_ne_zero] at hge5
  | cons u rest =>
    cases u with
    | inl c₀ =>
      exact no_simple_cycle_inl hE (.inl c₀ :: rest) hwalk hnd hge5 hclosed
        (fun w hw => by simp only [List.head?_cons, Option.some.injEq] at hw; subst hw; rfl)
    | inr d₀ =>
      cases rest with
      | nil => simp only [List.length_cons, List.length_nil, zero_add, Nat.not_ofNat_le_one] at hge5
      | cons v rest' =>
        cases hwalk with
        | cons hadj0 hwalk1 =>
          cases v with
          | inr _ => exact hadj0.elim
          | inl c₁ =>
            let c' : List Vert := (.inl c₁ :: rest') ++ [.inl c₁]
            have hrest_last : (.inl c₁ :: rest').getLast? = some (.inr d₀) := by
              simpa only [List.getLast?_cons_cons, List.head?_cons] using hclosed.symm
            have hdecomp : (.inl c₁ :: rest') = (.inl c₁ :: rest').dropLast ++ [.inr d₀] := by
              have hne : (.inl c₁ :: rest') ≠ [] := List.cons_ne_nil _ _
              have h1 := List.dropLast_append_getLast hne
              have h2 : (.inl c₁ :: rest').getLast hne = .inr d₀ := by
                have := List.getLast?_eq_some_getLast (l := .inl c₁ :: rest') hne
                rw [hrest_last] at this
                exact Option.some.inj this.symm
              rw [← h2]; exact h1.symm
            have hwalk' : IsWalk f E c' := by
              have hwalk_p : IsWalk f E ((.inl c₁ :: rest').dropLast ++ [.inr d₀]) :=
                hdecomp ▸ hwalk1
              have hc'_eq : c' = (.inl c₁ :: rest').dropLast ++ (.inr d₀ :: [.inl c₁]) := by
                dsimp only [c']
                conv_lhs => rw [hdecomp]
                rw [List.append_assoc]; rfl
              rw [hc'_eq]
              exact isWalk_append hwalk_p (IsWalk.cons hadj0 (IsWalk.single (.inl c₁)))
            have hnd' : c'.dropLast.Nodup := by
              have h1 : c'.dropLast = .inl c₁ :: rest' := by
                dsimp only [c']
                rw [List.dropLast_append_of_ne_nil (by simp)]
                simp only [List.dropLast_singleton, List.append_nil]
              rw [h1]
              have hperm : (.inl c₁ :: rest').Perm (.inr d₀ :: .inl c₁ :: rest').dropLast := by
                have hdrop : (.inr d₀ :: .inl c₁ :: rest').dropLast =
                    .inr d₀ :: (.inl c₁ :: rest').dropLast := by
                  simp only [ne_eq, reduceCtorEq, not_false_eq_true, List.dropLast_cons_of_ne_nil]
                rw [hdrop]
                conv_lhs => rw [hdecomp]
                exact List.perm_append_singleton _ _
              exact hperm.nodup_iff.mpr hnd
            have hlen' : 5 ≤ c'.length := by simp [c'] at hge5 ⊢; omega
            have hcl' : c'.head? = c'.getLast? := by
              dsimp only [c']
              rw [List.getLast?_append_of_ne_nil _ (by simp)]
              rfl
            exact no_simple_cycle_inl hE c' hwalk' hnd' hlen' hcl'
              (fun w hw => by
                simp only [c', List.cons_append, List.head?_cons, Option.some.injEq] at hw
                subst hw; rfl)

/-- Reachability equivalence relation on `(Vert, Adj f E)`. -/
private def Reachable (f : BddHomeo) (E : Set ℝ) (u v : Vert) : Prop :=
  ∃ l : List Vert, IsWalk f E l ∧ l.head? = some u ∧ l.getLast? = some v

private def compSetoid (f : BddHomeo) (E : Set ℝ) : Setoid Vert where
  r := Reachable f E
  iseqv :=
    { refl := fun u => ⟨[u], IsWalk.single u, rfl, rfl⟩
      symm := fun {u v} ⟨l, hw, hh, hl⟩ =>
        ⟨l.reverse, isWalk_reverse hw, by rwa [List.head?_reverse], by rwa [List.getLast?_reverse]⟩
      trans := fun {u v w} ⟨l₁, hw₁, hh₁, hl₁⟩ ⟨l₂, hw₂, hh₂, hl₂⟩ => by
        cases l₂ with
        | nil => simp only [List.head?_nil, reduceCtorEq] at hh₂
        | cons b bs =>
          simp only [List.head?_cons, Option.some.injEq] at hh₂
          rcases hh₂ with rfl
          have hne₁ : l₁ ≠ [] := isWalk_ne_nil hw₁
          have hdecomp : l₁ = l₁.dropLast ++ [b] := by
            have h1 := List.dropLast_append_getLast hne₁
            have h2 : l₁.getLast hne₁ = b := by
              have := List.getLast?_eq_some_getLast hne₁
              rw [hl₁] at this; exact Option.some.inj this.symm
            rw [← h2]; exact h1.symm
          refine ⟨l₁.dropLast ++ b :: bs, isWalk_append (hdecomp ▸ hw₁) hw₂, ?_, ?_⟩
          · cases hd : l₁.dropLast with
            | nil =>
              rw [hd, List.nil_append] at hdecomp
              rw [hdecomp] at hh₁; simpa only [List.nil_append, List.head?_cons,
                  Option.some.injEq] using hh₁
            | cons a as =>
              rw [hd] at hdecomp
              rw [hdecomp] at hh₁; simpa only [List.cons_append, List.head?_cons,
                  Option.some.injEq] using hh₁
          · rw [List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)]
            exact hl₂ }

/-- A shortest walk between two vertices is `Nodup`. -/
private lemma shortest_walk_nodup {f : BddHomeo} {E : Set ℝ} {u r : Vert} {l : List Vert}
    (hw : IsWalk f E l) (hh : l.head? = some u) (hl : l.getLast? = some r)
    (hmin : ∀ l' : List Vert, IsWalk f E l' → l'.head? = some u → l'.getLast? = some r →
      l.length ≤ l'.length) : l.Nodup := by
  by_contra hdup
  rw [List.nodup_iff_injective_getElem, Function.Injective] at hdup
  push Not at hdup
  obtain ⟨i, j, hget, hne⟩ := hdup
  have hij : i.val < j.val ∨ j.val < i.val := lt_or_gt_of_ne (fun h => hne (Fin.ext h))
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i hget.symm hne.symm hij.symm (hij.resolve_left hlt)
  let p₁ : List Vert := l.take (i.val + 1)
  let p₂ : List Vert := l.drop j.val
  have hw₁ : IsWalk f E p₁ := isWalk_take hw (Nat.succ_le_succ (Nat.zero_le _))
  have hw₂ : IsWalk f E p₂ := isWalk_drop hw j.isLt
  have hp₁_decomp : p₁ = l.take i.val ++ [l[i.val]] := List.take_succ_eq_append_getElem i.isLt
  have hp₂_decomp : p₂ = l[j.val] :: l.drop (j.val + 1) := List.drop_eq_getElem_cons j.isLt
  let l' : List Vert := l.take i.val ++ l[j.val] :: l.drop (j.val + 1)
  have hw' : IsWalk f E l' := by
    apply isWalk_append (w := l[j.val])
    · rwa [← hget, ← hp₁_decomp]
    · rwa [← hp₂_decomp]
  have hh' : l'.head? = some u := by
    cases hi : i.val with
    | zero =>
      simp only [l', hi, List.take_zero, List.nil_append, List.head?_cons]
      have h0 : l[0]'(by omega) = u := by
        cases l with
        | nil => simp only [List.head?_nil, reduceCtorEq] at hh
        | cons a as =>
          simp only [List.getElem_cons_zero]
          simp only [List.head?_cons, Option.some.injEq] at hh
          exact hh
      rw [← hget]; simpa only [hi, Option.some.injEq] using congrArg some h0
    | succ i' =>
      simp only [l', hi]
      cases l with
      | nil => simp only [List.head?_nil, reduceCtorEq] at hh
      | cons a as =>
        simp only [List.take_succ_cons, List.cons_append, List.head?_cons]
        exact hh
  have hl' : l'.getLast? = some r := by
    simp only [l', List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)]
    rw [← hp₂_decomp]
    have := List.getLast?_drop (l := l) (i := j.val)
    simp only [show ¬ l.length ≤ j.val by omega, ↓reduceIte] at this
    rw [this]; exact hl
  have hlen' : l'.length < l.length := by
    simp only [l', List.length_append, List.length_take, List.length_cons, List.length_drop]
    have hi_le : i.val ≤ l.length := le_of_lt i.isLt
    have hj_le : j.val + 1 ≤ l.length := j.isLt
    omega
  have := hmin l' hw' hh' hl'
  omega

/-- First intersection of two lists `p₁, p₂` sharing a common element. -/
private lemma exists_first_mem {α : Type*} (p₁ p₂ : List α) (h : ∃ x ∈ p₁, x ∈ p₂) :
    ∃ (pref₁ : List α) (w : α) (suf₁ : List α),
      p₁ = pref₁ ++ w :: suf₁ ∧ w ∈ p₂ ∧ ∀ y ∈ pref₁, y ∉ p₂ := by
  classical
  induction p₁ with
  | nil => rcases h with ⟨_, h1, _⟩; simp only [List.not_mem_nil] at h1
  | cons a rest ih =>
    by_cases ha : a ∈ p₂
    · exact ⟨[], a, rest, rfl, ha, fun _ hy => (List.not_mem_nil hy).elim⟩
    · have h' : ∃ x ∈ rest, x ∈ p₂ := by
        rcases h with ⟨x, hx1, hx2⟩
        rcases List.mem_cons.mp hx1 with rfl | hx1'
        · exact (ha hx2).elim
        · exact ⟨x, hx1', hx2⟩
      obtain ⟨pref₁, w, suf₁, hrest, hw2, hdisj⟩ := ih h'
      refine ⟨a :: pref₁, w, suf₁, by rw [hrest]; rfl, hw2, fun y hy => ?_⟩
      rcases List.mem_cons.mp hy with rfl | hy'
      · exact ha
      · exact hdisj y hy'

/-- Two distinct neighbors `v₁ ≠ v₂` of `u` in a forest cannot both have distance `< dist(u)` to
the component root. -/
private lemma forest_unique_parent {f : BddHomeo} {E : Set ℝ}
    (hE : ∀ x ∈ E, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x)
    {u v₁ v₂ r : Vert} (hadj₁ : Adj f E u v₁) (hadj₂ : Adj f E u v₂) (hvne : v₁ ≠ v₂)
    {p₁ p₂ : List Vert}
    (hw₁ : IsWalk f E p₁) (hh₁ : p₁.head? = some v₁) (hl₁ : p₁.getLast? = some r)
    (hnd₁ : p₁.Nodup) (hu₁ : u ∉ p₁)
    (hw₂ : IsWalk f E p₂) (hh₂ : p₂.head? = some v₂) (hl₂ : p₂.getLast? = some r)
    (hnd₂ : p₂.Nodup) (hu₂ : u ∉ p₂) : False := by
  have hr₁ : r ∈ p₁ := List.mem_of_getLast? hl₁
  have hr₂ : r ∈ p₂ := List.mem_of_getLast? hl₂
  obtain ⟨pref₁, w, suf₁, hp₁, hw₂_mem, hdisj₁⟩ := exists_first_mem p₁ p₂ ⟨r, hr₁, hr₂⟩
  obtain ⟨pref₂, suf₂, hp₂⟩ := List.append_of_mem hw₂_mem
  let c : List Vert := u :: pref₁ ++ [w] ++ pref₂.reverse ++ [u]
  have hwalk_p1w : IsWalk f E (pref₁ ++ [w]) := by
    have h1 : pref₁ ++ [w] = p₁.take (pref₁.length + 1) := by
      rw [hp₁, List.take_append]; simp only [add_tsub_cancel_left, List.take_succ_cons,
          List.take_zero, List.append_cancel_right_eq, List.take_self_eq_iff,
          le_add_iff_nonneg_right, zero_le]
    rw [h1]; exact isWalk_take hw₁ (Nat.succ_le_succ (Nat.zero_le _))
  have hwalk_p2w : IsWalk f E (pref₂ ++ [w]) := by
    have h1 : pref₂ ++ [w] = p₂.take (pref₂.length + 1) := by
      rw [hp₂, List.take_append]; simp only [add_tsub_cancel_left, List.take_succ_cons,
          List.take_zero, List.append_cancel_right_eq, List.take_self_eq_iff,
          le_add_iff_nonneg_right, zero_le]
    rw [h1]; exact isWalk_take hw₂ (Nat.succ_le_succ (Nat.zero_le _))
  have hwalk_rev : IsWalk f E (w :: pref₂.reverse) := by
    have hrev := isWalk_reverse hwalk_p2w
    simpa only [List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append,
        List.cons_append] using hrev
  have hwalk_u1 : IsWalk f E (u :: (pref₁ ++ [w])) := by
    cases hpref₁ : pref₁ with
    | nil =>
      rw [hpref₁, List.nil_append] at hp₁
      rw [hp₁] at hh₁
      simp only [List.head?_cons, Option.some.injEq] at hh₁
      subst hh₁; exact IsWalk.cons hadj₁ (IsWalk.single w)
    | cons a as =>
      rw [hpref₁, List.cons_append] at hp₁
      rw [hp₁] at hh₁
      simp only [List.head?_cons, Option.some.injEq] at hh₁
      subst hh₁
      rw [hpref₁] at hwalk_p1w
      exact IsWalk.cons hadj₁ hwalk_p1w
  have hwalk_2u : IsWalk f E ((w :: pref₂.reverse) ++ [u]) := by
    cases hpref₂ : pref₂ with
    | nil =>
      rw [hpref₂, List.nil_append] at hp₂
      rw [hp₂] at hh₂
      simp only [List.head?_cons, Option.some.injEq] at hh₂
      subst hh₂
      exact IsWalk.cons (adj_symm hadj₂) (IsWalk.single u)
    | cons b bs =>
      rw [hpref₂, List.cons_append] at hp₂
      rw [hp₂] at hh₂
      simp only [List.head?_cons, Option.some.injEq] at hh₂
      subst hh₂
      rw [hpref₂] at hwalk_rev
      have heq : (w :: (b :: bs).reverse) ++ [u] = (w :: bs.reverse) ++ [b, u] := by
        simp only [List.reverse_cons, List.cons_append, List.append_assoc, List.nil_append]
      have hwalk_rev' : IsWalk f E ((w :: bs.reverse) ++ [b]) := by
        simpa only [List.cons_append, List.reverse_cons] using hwalk_rev
      rw [heq]
      exact isWalk_append hwalk_rev' (IsWalk.cons (adj_symm hadj₂) (IsWalk.single u))
  have hwalk_c : IsWalk f E c := by
    have hc_eq : c = (u :: pref₁) ++ w :: (pref₂.reverse ++ [u]) := by
      simp only [List.append_assoc, List.cons_append, List.nil_append, c]
    rw [hc_eq]
    have h1 : IsWalk f E ((u :: pref₁) ++ [w]) := by simpa only [List.cons_append] using hwalk_u1
    have h2 : IsWalk f E (w :: (pref₂.reverse ++ [u])) := by simpa only [
        List.cons_append] using hwalk_2u
    exact isWalk_append h1 h2
  have hdl_eq : c.dropLast = u :: (pref₁ ++ (w :: pref₂.reverse)) := by
    have hc_eq : c = (u :: (pref₁ ++ (w :: pref₂.reverse))) ++ [u] := by
      simp only [List.append_assoc, List.cons_append, List.nil_append, c]
    rw [hc_eq, List.dropLast_append_of_ne_nil (by simp)]
    simp only [List.dropLast_singleton, List.append_nil]
  have hnd_c : c.dropLast.Nodup := by
    rw [hdl_eq, List.nodup_cons]
    refine ⟨?_, ?_⟩
    · intro hmem
      rcases List.mem_append.mp hmem with h1 | h2
      · exact hu₁ (hp₁ ▸ List.mem_append_left _ h1)
      · rcases List.mem_cons.mp h2 with rfl | h2'
        · exact hu₁ (hp₁ ▸ List.mem_append_right _ List.mem_cons_self)
        · exact hu₂ (hp₂ ▸ List.mem_append_left _ (List.mem_reverse.mp h2'))
    · rw [List.nodup_append]
      have hnd_p1 : pref₁.Nodup := (List.nodup_append.mp (hp₁ ▸ hnd₁)).1
      have hnd_p2 : pref₂.Nodup := (List.nodup_append.mp (hp₂ ▸ hnd₂)).1
      have hw_not_p2 : w ∉ pref₂ := fun hw =>
        (List.nodup_append.mp (hp₂ ▸ hnd₂)).2.2 w hw w List.mem_cons_self rfl
      refine ⟨hnd_p1, List.nodup_cons.mpr ⟨by simpa only [List.mem_reverse] using hw_not_p2,
        List.nodup_reverse.mpr hnd_p2⟩, ?_⟩
      intro a ha b hb hab
      subst hab
      rcases List.mem_cons.mp hb with rfl | hb'
      · exact hdisj₁ a ha hw₂_mem
      · exact hdisj₁ a ha (hp₂ ▸ List.mem_append_left _ (List.mem_reverse.mp hb'))
  have hcl_c : c.head? = c.getLast? := by
    have hc_eq : c = (u :: (pref₁ ++ (w :: pref₂.reverse))) ++ [u] := by
      simp only [List.append_assoc, List.cons_append, List.nil_append, c]
    rw [hc_eq, List.getLast?_append_of_ne_nil _ (by simp)]
    rfl
  have hge5_c : 5 ≤ c.length := by
    have heven : Even (c.length - 1) := (isWalk_parity hwalk_c u u (by simp [c])
      (by rw [← hcl_c]; simp [c])).mpr rfl
    have hgt3 : 3 < c.length := by
      have hne_both : ¬ (pref₁ = [] ∧ pref₂ = []) := by
        rintro ⟨h1, h2⟩
        rw [h1, List.nil_append] at hp₁; rw [hp₁] at hh₁
        rw [h2, List.nil_append] at hp₂; rw [hp₂] at hh₂
        simp only [List.head?_cons, Option.some.injEq] at hh₁ hh₂
        exact hvne (hh₁.symm.trans hh₂)
      have hpos : 0 < pref₁.length + pref₂.length := by
        by_contra h0
        have h1 : pref₁ = [] := List.eq_nil_of_length_eq_zero (by omega)
        have h2 : pref₂ = [] := List.eq_nil_of_length_eq_zero (by omega)
        exact hne_both ⟨h1, h2⟩
      simp only [c, List.length_cons, List.length_append, List.length_reverse]
      omega
    rcases heven with ⟨k, hk⟩
    omega
  exact no_simple_cycle hE c hwalk_c hnd_c hge5_c hcl_c

/-- Given `f` avoiding all fixed points of nonempty alternating words on `E`, partition `E = A ∪ B`
so `A` and `f⁻¹(B)` are partial `ℚ`-selectors. -/
private lemma exists_vitali_partition (f : BddHomeo) (E : Set ℝ)
    (hE : ∀ x ∈ E, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x) :
    ∃ (V₀ V₁ : Set ℝ), IsVitaliSelector ratSet V₀ ∧ IsVitaliSelector ratSet V₁ ∧
      E ⊆ V₀ ∪ f.toHomeomorph '' V₁ := by
  classical
  let cs := compSetoid f E
  let rootOf : Vert → Vert := fun u => @Quotient.out Vert cs (Quotient.mk cs u)
  have hreach_root : ∀ u : Vert, ∃ n : ℕ, ∃ l : List Vert,
      IsWalk f E l ∧ l.head? = some u ∧ l.getLast? = some (rootOf u) ∧ l.length = n := fun u => by
    have hq : Quotient.mk cs u = Quotient.mk cs (rootOf u) := (Quotient.out_eq _).symm
    obtain ⟨l, hw, hh, hl⟩ := Quotient.exact hq
    exact ⟨l.length, l, hw, hh, hl, rfl⟩
  let d : Vert → ℕ := fun u => Nat.find (hreach_root u)
  have hd_spec : ∀ u : Vert, ∃ l : List Vert,
      IsWalk f E l ∧ l.head? = some u ∧ l.getLast? = some (rootOf u) ∧ l.length = d u :=
    fun u => Nat.find_spec (hreach_root u)
  have hd_min : ∀ u l, IsWalk f E l → l.head? = some u → l.getLast? = some (rootOf u) →
      d u ≤ l.length := fun u l hw hh hl => Nat.find_min' (hreach_root u) ⟨l, hw, hh, hl, rfl⟩
  have hroot_eq : ∀ {u v : Vert}, Adj f E u v → rootOf u = rootOf v := fun {u v} hadj => by
    have hr : Reachable f E u v := ⟨[u, v], IsWalk.cons hadj (IsWalk.single v), rfl, rfl⟩
    have hmk : Quotient.mk cs u = Quotient.mk cs v := Quotient.sound hr
    dsimp only [rootOf]
    rw [hmk]
  have hd_ne : ∀ {u v : Vert}, Adj f E u v → d u ≠ d v := fun {u v} hadj heq => by
    obtain ⟨l₁, hw₁, hh₁, hl₁, hlen₁⟩ := hd_spec u
    obtain ⟨l₂, hw₂, hh₂, hl₂, hlen₂⟩ := hd_spec v
    have hreq : rootOf u = rootOf v := hroot_eq hadj
    rw [← hreq] at hl₂
    have hp₁ := isWalk_parity hw₁ u (rootOf u) hh₁ hl₁
    have hp₂ := isWalk_parity hw₂ v (rootOf u) hh₂ hl₂
    have hlen_eq : l₁.length = l₂.length := by rw [hlen₁, hlen₂, heq]
    rw [hlen_eq] at hp₁
    have hiff := hp₁.symm.trans hp₂
    have hlr : u.isLeft = v.isLeft := by
      cases hu : u.isLeft <;> cases hv : v.isLeft <;> cases hr : (rootOf u).isLeft <;>
        simp [hu, hv, hr] at hiff ⊢
    cases u <;> cases v <;> simp_all [Adj]
  let A : Set ℝ := {x ∈ E | d (.inr (mkQ (f.toHomeomorph.symm x))) < d (.inl (mkQ x))}
  let B : Set ℝ := {x ∈ E | d (.inl (mkQ x)) < d (.inr (mkQ (f.toHomeomorph.symm x)))}
  have hEsub : E ⊆ A ∪ B := by
    intro x hx
    have hadj : Adj f E (.inl (mkQ x)) (.inr (mkQ (f.toHomeomorph.symm x))) :=
      ⟨x, hx, rfl, rfl⟩
    rcases lt_or_gt_of_ne (hd_ne hadj) with hlt | hgt
    · exact Or.inr ⟨hx, hlt⟩
    · exact Or.inl ⟨hx, hgt⟩
  have hA_part : ∀ x ∈ A, ∀ y ∈ A, x - y ∈ ratSet → x = y := by
    intro x hx y hy hxy
    have hmk : mkQ x = mkQ y := Quotient.sound hxy
    by_cases hmkF : mkQ (f.toHomeomorph.symm x) = mkQ (f.toHomeomorph.symm y)
    · exact no_parallel_edges hE hx.1 hmk hmkF
    · exfalso
      let u : Vert := .inl (mkQ x)
      let v₁ : Vert := .inr (mkQ (f.toHomeomorph.symm x))
      let v₂ : Vert := .inr (mkQ (f.toHomeomorph.symm y))
      have hadj₁ : Adj f E u v₁ := ⟨x, hx.1, rfl, rfl⟩
      have hadj₂ : Adj f E u v₂ := ⟨y, hy.1, hmk.symm, rfl⟩
      have hvne : v₁ ≠ v₂ := fun h => hmkF (Sum.inr.inj h)
      obtain ⟨p₁, hw₁, hh₁, hl₁, hlen₁⟩ := hd_spec v₁
      obtain ⟨p₂, hw₂, hh₂, hl₂, hlen₂⟩ := hd_spec v₂
      have hr₁ : rootOf v₁ = rootOf u := (hroot_eq hadj₁).symm
      have hr₂ : rootOf v₂ = rootOf u := (hroot_eq hadj₂).symm
      rw [hr₁] at hl₁; rw [hr₂] at hl₂
      have hnd₁ : p₁.Nodup := shortest_walk_nodup hw₁ hh₁ hl₁ fun l' hw' hh' hl' =>
        hlen₁ ▸ hd_min v₁ l' hw' hh' (hr₁.symm ▸ hl')
      have hnd₂ : p₂.Nodup := shortest_walk_nodup hw₂ hh₂ hl₂ fun l' hw' hh' hl' =>
        hlen₂ ▸ hd_min v₂ l' hw' hh' (hr₂.symm ▸ hl')
      have hu₁ : u ∉ p₁ := fun hum => by
        obtain ⟨pref, suf, hp₁⟩ := List.append_of_mem hum
        have hdrop := isWalk_drop hw₁ (k := pref.length) (by rw [hp₁]; simp)
        rw [hp₁, List.drop_left] at hdrop
        have hl_suf : (u :: suf).getLast? = some (rootOf u) := by
          rw [hp₁, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)] at hl₁
          exact hl₁
        have hle := hd_min u (u :: suf) hdrop rfl hl_suf
        have hlt : (u :: suf).length ≤ p₁.length := by rw [hp₁]; simp only [List.length_cons,
            List.length_append, le_add_iff_nonneg_left, zero_le]
        have hlt_d : d v₁ < d u := hx.2
        omega
      have hu₂ : u ∉ p₂ := fun hum => by
        obtain ⟨pref, suf, hp₂⟩ := List.append_of_mem hum
        have hdrop := isWalk_drop hw₂ (k := pref.length) (by rw [hp₂]; simp)
        rw [hp₂, List.drop_left] at hdrop
        have hl_suf : (u :: suf).getLast? = some (rootOf u) := by
          rw [hp₂, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)] at hl₂
          exact hl₂
        have hle := hd_min u (u :: suf) hdrop rfl hl_suf
        have hlt : (u :: suf).length ≤ p₂.length := by rw [hp₂]; simp only [List.length_cons,
            List.length_append, le_add_iff_nonneg_left, zero_le]
        have hlt_d : d v₂ < d u := by simpa only [hmk, v₂, u] using hy.2
        omega
      exact forest_unique_parent hE hadj₁ hadj₂ hvne hw₁ hh₁ hl₁ hnd₁ hu₁ hw₂ hh₂ hl₂ hnd₂ hu₂
  have hB_part : ∀ x' ∈ f.toHomeomorph.symm '' B, ∀ y' ∈ f.toHomeomorph.symm '' B,
      x' - y' ∈ ratSet → x' = y' := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
    have hmkF : mkQ (f.toHomeomorph.symm x) = mkQ (f.toHomeomorph.symm y) := Quotient.sound hxy
    by_cases hmk : mkQ x = mkQ y
    · exact congrArg f.toHomeomorph.symm (no_parallel_edges hE hx.1 hmk hmkF)
    · exfalso
      let u : Vert := .inr (mkQ (f.toHomeomorph.symm x))
      let v₁ : Vert := .inl (mkQ x)
      let v₂ : Vert := .inl (mkQ y)
      have hadj₁ : Adj f E u v₁ := ⟨x, hx.1, rfl, rfl⟩
      have hadj₂ : Adj f E u v₂ := ⟨y, hy.1, rfl, hmkF.symm⟩
      have hvne : v₁ ≠ v₂ := fun h => hmk (Sum.inl.inj h)
      obtain ⟨p₁, hw₁, hh₁, hl₁, hlen₁⟩ := hd_spec v₁
      obtain ⟨p₂, hw₂, hh₂, hl₂, hlen₂⟩ := hd_spec v₂
      have hr₁ : rootOf v₁ = rootOf u := (hroot_eq hadj₁).symm
      have hr₂ : rootOf v₂ = rootOf u := (hroot_eq hadj₂).symm
      rw [hr₁] at hl₁; rw [hr₂] at hl₂
      have hnd₁ : p₁.Nodup := shortest_walk_nodup hw₁ hh₁ hl₁ fun l' hw' hh' hl' =>
        hlen₁ ▸ hd_min v₁ l' hw' hh' (hr₁.symm ▸ hl')
      have hnd₂ : p₂.Nodup := shortest_walk_nodup hw₂ hh₂ hl₂ fun l' hw' hh' hl' =>
        hlen₂ ▸ hd_min v₂ l' hw' hh' (hr₂.symm ▸ hl')
      have hu₁ : u ∉ p₁ := fun hum => by
        obtain ⟨pref, suf, hp₁⟩ := List.append_of_mem hum
        have hdrop := isWalk_drop hw₁ (k := pref.length) (by rw [hp₁]; simp)
        rw [hp₁, List.drop_left] at hdrop
        have hl_suf : (u :: suf).getLast? = some (rootOf u) := by
          rw [hp₁, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)] at hl₁
          exact hl₁
        have hle := hd_min u (u :: suf) hdrop rfl hl_suf
        have hlt : (u :: suf).length ≤ p₁.length := by rw [hp₁]; simp only [List.length_cons,
            List.length_append, le_add_iff_nonneg_left, zero_le]
        have hlt_d : d v₁ < d u := hx.2
        omega
      have hu₂ : u ∉ p₂ := fun hum => by
        obtain ⟨pref, suf, hp₂⟩ := List.append_of_mem hum
        have hdrop := isWalk_drop hw₂ (k := pref.length) (by rw [hp₂]; simp)
        rw [hp₂, List.drop_left] at hdrop
        have hl_suf : (u :: suf).getLast? = some (rootOf u) := by
          rw [hp₂, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)] at hl₂
          exact hl₂
        have hle := hd_min u (u :: suf) hdrop rfl hl_suf
        have hlt : (u :: suf).length ≤ p₂.length := by rw [hp₂]; simp only [List.length_cons,
            List.length_append, le_add_iff_nonneg_left, zero_le]
        have hlt_d : d v₂ < d u := by simpa only [hmkF, v₂, u] using hy.2
        omega
      exact forest_unique_parent hE hadj₁ hadj₂ hvne hw₁ hh₁ hl₁ hnd₁ hu₁ hw₂ hh₂ hl₂ hnd₂ hu₂
  obtain ⟨V₀, hV₀, hAV₀⟩ := exists_vitaliSelector_of_partial A hA_part
  obtain ⟨V₁, hV₁, hBV₁⟩ := exists_vitaliSelector_of_partial (f.toHomeomorph.symm '' B) hB_part
  refine ⟨V₀, V₁, hV₀, hV₁, fun x hx => ?_⟩
  rcases hEsub hx with hxA | hxB
  · exact Or.inl (hAV₀ hxA)
  · exact Or.inr ⟨f.toHomeomorph.symm x, hBV₁ ⟨x, hxB, rfl⟩, f.toHomeomorph.apply_symm_apply x⟩

/-- Disproof of `QagtPartQ2.ChatyrkoNyagahakwaHomeoImagesVitaliUnionNoBaireProperty`
(TBE-OP-4668). -/
theorem disproved : ¬ ChatyrkoNyagahakwaHomeoImagesVitaliUnionNoBaireProperty := by
  intro h
  have hnotMeagre : ¬ IsMeagre (univ : Set ℝ) := by
    intro hm
    have hres : (univ : Set ℝ)ᶜ ∈ residual ℝ := hm
    simp only [compl_univ] at hres
    exact (dense_of_mem_residual hres).nonempty.ne_empty rfl
  have hnotCount : ¬ Countable ℝ := not_countable_iff.mpr inferInstance
  have h0Q : (0 : ℝ) ∈ ratSet := ⟨0, by simp only [Rat.cast_zero]⟩
  have hsubQ : ∀ x ∈ ratSet, ∀ y ∈ ratSet, x - y ∈ ratSet := by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩
    exact ⟨p - q, by push_cast; ring⟩
  obtain ⟨f, hf⟩ := exists_generic_homeo
  let M : Set ℝ := ⋃ w : {w : List Step // IsAltWord w}, {x : ℝ | evalWord f w.val x = x}
  have : Countable Step := countable_step
  have hM_meagre : IsMeagre M := by
    change Mᶜ ∈ residual ℝ
    simp only [M, compl_iUnion]
    exact countable_iInter_mem.mpr fun w =>
      (isNowhereDense_fix_of_forall_ratInt f w.val (hf w.val w.property)).isMeagre
  have hE : ∀ x ∈ Mᶜ, ∀ w : List Step, IsAltWord w → evalWord f w x ≠ x := by
    intro x hx w hw hfix
    exact hx (mem_iUnion.mpr ⟨⟨w, hw⟩, hfix⟩)
  obtain ⟨V₀, V₁, hV₀, hV₁, hEsub⟩ := exists_vitali_partition f Mᶜ hE
  let U : Fin 2 → Set ℝ := ![V₀, V₁]
  let φ : Fin 2 → ℝ ≃ₜ ℝ := ![Homeomorph.refl ℝ, f.toHomeomorph]
  have hU_sv : ∀ i : Fin 2, InFiniteUnionVitali ratSet (U i) := by
    intro i
    fin_cases i
    · exact ⟨0, fun _ => V₀, fun _ => hV₀, (iUnion_const V₀).symm⟩
    · exact ⟨0, fun _ => V₁, fun _ => hV₁, (iUnion_const V₁).symm⟩
  have hnoBaire := h ℝ inferInstance (continuous_fst.sub continuous_snd) hnotCount hnotMeagre
    ratSet h0Q hsubQ (countable_range _) Rat.denseRange_cast 0 U φ hU_sv
  apply hnoBaire
  refine ⟨univ, isOpen_univ, ?_⟩
  have hunion : (⋃ i : Fin 2, φ i '' U i) = V₀ ∪ f.toHomeomorph '' V₁ := by
    ext x
    simp only [mem_iUnion, mem_image, Fin.exists_fin_two, Fin.isValue, Matrix.cons_val_zero,
        Homeomorph.refl_apply, id_eq, exists_eq_right, Matrix.cons_val_one,
        Matrix.cons_val_fin_one, mem_union, φ, U]
  rw [hunion]
  have hdiff : ((V₀ ∪ f.toHomeomorph '' V₁) \ univ) ∪ (univ \ (V₀ ∪ f.toHomeomorph '' V₁)) ⊆ M := by
    intro x hx
    rcases hx with ⟨_, hnu⟩ | ⟨_, hnv⟩
    · exact (hnu trivial).elim
    · by_contra hxM
      exact hnv (hEsub hxM)
  exact hM_meagre.mono hdiff

end TopologyByExample.OpenProblems.Solutions.TbeOp4668

end
end _Consolidated_002

-- Source: ZCompactOpen.lean
section _Consolidated_003

/-!
# When the `Z`-compact-open topology is the compact-open topology

Georgiou, Megaritis and Papadopoulos call a set `f ⁻¹' U`, with `f : C(Y, Z)` and `U ⊆ Z` open, a
`Z`-open subset of `Y`; the `Z`-open sets form a subbasis of a topology `τ_Y^Z`, coarser than the
topology of `Y`. A set is `Z`-compact if it is compact for `τ_Y^Z`, and the `Z`-compact-open
topology `t_co^Z` on `C(Y, Z)` is built from `Z`-compact sets as the compact-open topology is
built from compact sets.

When the `Z`-open sets generate the topology of `Y`, Alexander's subbasis theorem shows that the
`Z`-compact sets are exactly the compact sets, so `t_co^Z` is the compact-open topology. We record
two situations where this happens:

* `Y` completely regular and `Z = ℝ`: every open set is a union of sets `f ⁻¹' (-∞, 1)`;
* `Y = ι → Z` with the product topology, for any `Z`: the product topology is generated by the
  preimages of open sets under the coordinate maps.

## Main results

* `TopologyByExample.OpenProblems.Solutions.ZCompactOpen.isZCompact_iff_isCompact`
* `TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_eq_compactOpen`
* `TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_real_eq`
* `TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_pi_eq`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.ZCompactOpen

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

/-- Every `Z`-open set is open. -/
theorem isOpen_of_mem_zOpenSets {W : Set Y} (hW : W ∈ zOpenSets Y Z) : IsOpen W := by
  obtain ⟨f, U, hU, rfl⟩ := hW
  exact hU.preimage f.continuous

/-- The topology of `Y` is finer than the topology generated by the `Z`-open sets. -/
theorem le_generateFrom_zOpenSets :
    ‹TopologicalSpace Y› ≤ generateFrom (zOpenSets Y Z) :=
  le_generateFrom fun _ hW ↦ isOpen_of_mem_zOpenSets hW

/-- If every open set of `Y` is open for the topology generated by the `Z`-open sets, then the
`Z`-open sets generate the topology of `Y`. -/
theorem eq_generateFrom_zOpenSets_of_le (h : generateFrom (zOpenSets Y Z) ≤ ‹TopologicalSpace Y›) :
    ‹TopologicalSpace Y› = generateFrom (zOpenSets Y Z) :=
  le_antisymm le_generateFrom_zOpenSets h

/-- If the `Z`-open sets generate the topology of `Y`, then a subset of `Y` is `Z`-compact if and
only if it is compact (Alexander's subbasis theorem). -/
theorem isZCompact_iff_isCompact (h : ‹TopologicalSpace Y› = generateFrom (zOpenSets Y Z))
    (K : Set Y) : IsZCompact Z K ↔ IsCompact K := by
  constructor
  · intro hZ
    refine isCompact_generateFrom h fun P hP hKP ↦ ?_
    obtain ⟨F, hF, hK⟩ := hZ P hP hKP
    exact ⟨↑F, fun U hU ↦ hF U hU, F.finite_toSet, by simpa [sUnion_eq_biUnion] using hK⟩
  · intro hK 𝒰 h𝒰 hcov
    obtain ⟨b, hb, hbf, hKb⟩ := hK.elim_finite_subcover_image (c := id) (b := 𝒰)
      (fun U hU ↦ isOpen_of_mem_zOpenSets (h𝒰 U hU)) (by simpa [sUnion_eq_biUnion] using hcov)
    exact ⟨hbf.toFinset, fun U hU ↦ hb (by simpa using hU), by simpa using hKb⟩

/-- If the `Z`-open sets generate the topology of `Y`, then the `Z`-compact-open topology on
`C(Y, Z)` is the compact-open topology. -/
theorem zCompactOpenTopology_eq_compactOpen
    (h : ‹TopologicalSpace Y› = generateFrom (zOpenSets Y Z)) :
    zCompactOpenTopology Y Z = ContinuousMap.compactOpen := by
  unfold zCompactOpenTopology
  rw [ContinuousMap.compactOpen_eq]
  congr 1
  ext S
  simp only [mem_ofPred_eq, mem_image2, isZCompact_iff_isCompact h]
  constructor
  · rintro ⟨K, U, hK, hU, rfl⟩
    exact ⟨K, hK, U, hU, by ext f; simp [mapsTo_iff_image_subset]⟩
  · rintro ⟨K, hK, U, hU, rfl⟩
    exact ⟨K, U, hK, hU, by ext f; simp [mapsTo_iff_image_subset]⟩

/-- In a completely regular space the `ℝ`-open sets generate the topology. -/
theorem eq_generateFrom_zOpenSets_real [CompletelyRegularSpace Y] :
    ‹TopologicalSpace Y› = generateFrom (zOpenSets Y ℝ) := by
  refine eq_generateFrom_zOpenSets_of_le fun s hs ↦ ?_
  rw [@isOpen_iff_forall_mem_open Y (generateFrom (zOpenSets Y ℝ))]
  intro x hx
  obtain ⟨f, hf, hfx, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen x s hs hx
  let g : C(Y, ℝ) := ⟨fun y ↦ (f y : ℝ), continuous_subtypeVal.comp hf⟩
  refine ⟨g ⁻¹' Iio 1, ?_, isOpen_generateFrom_of_mem ⟨g, Iio 1, isOpen_Iio, rfl⟩, ?_⟩
  · intro y hy
    by_contra hys
    have : f y = 1 := hf1 hys
    simp only [ContinuousMap.coe_mk, mem_preimage, this, Icc.coe_one, mem_Iio, lt_self_iff_false,
        g] at hy
  · simp only [ContinuousMap.coe_mk, mem_preimage, hfx, Icc.coe_zero, mem_Iio, zero_lt_one, g]

/-- For every completely regular space `Y`, the `ℝ`-compact-open topology on `C(Y, ℝ)` is the
compact-open topology. -/
theorem zCompactOpenTopology_real_eq [CompletelyRegularSpace Y] :
    zCompactOpenTopology Y ℝ = ContinuousMap.compactOpen :=
  zCompactOpenTopology_eq_compactOpen eq_generateFrom_zOpenSets_real

/-- In a power `ι → Z` with the product topology, the `Z`-open sets generate the topology. -/
theorem eq_generateFrom_zOpenSets_pi (ι : Type) :
    (Pi.topologicalSpace : TopologicalSpace (ι → Z)) = generateFrom (zOpenSets (ι → Z) Z) := by
  refine eq_generateFrom_zOpenSets_of_le (le_iInf fun i ↦ ?_)
  refine continuous_iff_le_induced.1 (continuous_def.2 fun U hU ↦ ?_)
  exact isOpen_generateFrom_of_mem ⟨⟨fun f ↦ f i, continuous_apply i⟩, U, hU, rfl⟩

/-- For every space `Z` and index type `ι`, the `Z`-compact-open topology on `C(ι → Z, Z)` is the
compact-open topology. -/
theorem zCompactOpenTopology_pi_eq (ι : Type) :
    zCompactOpenTopology (ι → Z) Z = ContinuousMap.compactOpen :=
  zCompactOpenTopology_eq_compactOpen (eq_generateFrom_zOpenSets_pi ι)

end TopologyByExample.OpenProblems.Solutions.ZCompactOpen

end
end _Consolidated_003

-- Source: TbeOp3884.lean
section _Consolidated_004

/-!
# Hereditarily monotonically Sokolov spaces have a countable network

We prove `QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic`, a positive answer to
Tkachuk's question whether a Tychonoff space all of whose subspaces are monotonically Sokolov has
a countable network.

No subspace carries an `ω₁`-obstruction, since a space with one is not monotonically Sokolov, so
the space is separable. Take a countable dense set `D` and the family `ℱ` of the singletons of
points of `D`. The retraction `r ℱ` fixes every point of `D`, so it is the identity, and the
countable external network `N ℱ` of its range is a countable network of the whole space.

## References and sources

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology 35
  (2017), 1–48: Problems 49 and 50, p. 28, and Definitions 4.3, 4.4, 4.19, 5.18 and 5.22 (read).

Positive answers are reported to appear in F. Casarrubias-Segura and R. Rojas-Hernández,
*Hereditarily monotonically Sokolov spaces have countable network weight*, Topology Appl. 260
(2019), 178–188. That paper was not obtained and was not read; the proof here is self-contained
and may differ from the published one.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3884

/-- A Tychonoff space all of whose subspaces are monotonically Sokolov has a countable network
(Tkachuk's Problem 50). -/
theorem proved : TkachukHereditarilyMonotonicallySokolovCosmic := by
  intro X _ _ hY
  have : SeparableSpace X := separableSpace_of_forall_not_obstruction fun Y h =>
    not_isMonotonicallySokolovSpace h (hY Y)
  have : SeparableSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).symm.surjective.denseRange.separableSpace
      (Homeomorph.Set.univ X).symm.continuous
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (univ : Set X)
  obtain ⟨-, r, N, h1, -, -⟩ := hY univ
  obtain ⟨hrc, -, hrF, hNc, hnet⟩ := h1 ((fun d => {d}) '' D) (hDc.image _)
    (by rintro _ ⟨d, -, rfl⟩; exact isClosed_singleton)
  have hr : r ((fun d => {d}) '' D) = id :=
    hrc.ext_on hD continuous_id fun d hd => hrF {d} ⟨d, hd, rfl⟩ ⟨d, rfl, rfl⟩
  refine hasCountableNetwork_of_univ ⟨_, hNc, fun U hU x hx => hnet x ⟨x, ?_⟩ U hU hx⟩
  rw [hr]; rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3884

end
end _Consolidated_004

-- Source: TbeOp0809/Jones.lean
section _Consolidated_005

/-!
# A closed family coded by binary choices

The diagonal argument is the usual Jones obstruction to normality, stated relative to
the closure of a countable set. Compactness in the coarser membership topology
will certify closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- Binary sequences coding both branches and subsets of a countable space. -/
abbrev Branch := ℕ → Bool

/-- The closure of a countable set cannot contain this closed discrete family. -/
theorem jones {Y : Type} [TopologicalSpace Y] [NormalSpace Y] (q : Branch → Y)
    (hc : IsClosed (range q)) (hd : ∀ b, ∃ V : Set Y, IsOpen V ∧ q b ∈ V ∧
      ∀ c, q c ∈ V → b = c)
    (D : Set Y) (hD : D.Countable) (hdense : ∀ b, q b ∈ closure D) : False := by
  classical
  have allClosed (S : Set Branch) : IsClosed (q '' S) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨b, rfl⟩ := closure_minimal (image_subset_range q S) hc hy
    obtain ⟨V, hv, hvb, hi⟩ := hd b
    obtain ⟨_, hcv, ⟨c, hc, rfl⟩⟩ := _root_.mem_closure_iff.mp hy V hv hvb
    exact ⟨c, hc, congrArg q (hi c hcv).symm⟩
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hD
  let code (b : Branch) := {y : Y | ∃ i : ↥D, i.val = y ∧ b (e i) = true}
  let S := {b | q b ∉ closure (code b)}
  have dis : Disjoint (q '' S) (q '' Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨b, hb, rfl⟩ ⟨c, hc, heq⟩
    obtain ⟨_, _, hvb, hi⟩ := hd b
    exact hc ((hi c (heq.symm ▸ hvb)) ▸ hb)
  obtain ⟨U, V, hu, hv, hs, ht, hdis⟩ :=
    normal_separation (allClosed S) (allClosed Sᶜ) dis
  let b (n : ℕ) : Bool := decide (∃ i : ↥D, e i = n ∧ i.val ∈ U)
  have eq : code b = U ∩ D := by
    ext y
    constructor
    · rintro ⟨i, rfl, hi⟩
      obtain ⟨j, hj, huj⟩ := of_decide_eq_true hi
      exact ⟨he hj ▸ huj, i.property⟩
    · rintro ⟨h, h'⟩
      exact ⟨⟨y, h'⟩, rfl, decide_eq_true ⟨⟨y, h'⟩, rfl, h⟩⟩
  by_cases hb : b ∈ S
  · apply hb
    rw [eq]
    exact hu.inter_closure ⟨hs (mem_image_of_mem _ hb), hdense b⟩
  · apply hb
    change q b ∉ closure (code b)
    rw [eq]
    exact fun h ↦ disjoint_left.mp (hdis.closure_left hv)
      (closure_mono inter_subset_left h) (ht ⟨b, hb, rfl⟩)

variable {I X : Type} [MetricSpace X] {f : Spaced I X}

/-- Compact parameter space and clopen membership give a closed range. -/
theorem closed_branches (q : Branch → Spot f)
    (h : ∀ i, IsClopen {b | i ∈ (q b).s}) : IsClosed (range q) := by
  let G := {z : Spot f × Branch | ∀ i, i ∈ z.1.s ↔ i ∈ (q z.2).s}
  have hg : IsClosed G := by
    refine closed_all fun i ↦ ?_
    simp only [iff_iff_implies_and_implies]
    refine closed_and (closed_imp ?_ ?_) (closed_imp ?_ ?_)
    · exact (closed_miss i).preimage continuous_fst
    · exact (h i).1.preimage continuous_snd
    · exact (h i).2.isClosed_compl.preimage continuous_snd
    · exact (closed_bit i).preimage continuous_fst
  have eq : range q = Prod.fst '' G := by
    ext y
    constructor
    · rintro ⟨b, rfl⟩
      exact ⟨(q b, b), fun _ ↦ Iff.rfl, rfl⟩
    · rintro ⟨⟨z, b⟩, hz, rfl⟩
      exact ⟨b, (Spot.ext (Set.ext hz)).symm⟩
  rw [eq]
  exact isClosedMap_fst_of_compactSpace _ hg

/-- Branches differing only on countably many bits share a countable dense hull. -/
theorem common_closure (q : Branch → Spot f) (S : Set I) (hs : S.Countable)
    (h : ∀ b c i, i ∉ S → i ∈ (q b).s → i ∈ (q c).s) :
    ∃ D : Set (Spot f), D.Countable ∧ ∀ b, q b ∈ closure D := by
  classical
  let C := (q (fun _ ↦ true)).s \ S
  let D := {A : Spot f | C ⊆ A.s ∧ (A.s ∩ S).Finite ∧ A.s ⊆ C ∪ S}
  refine ⟨D, ?_, fun b ↦ _root_.mem_closure_iff.mpr ?_⟩
  · have := hs.to_subtype
    let emb (A : ↥D) : Finset ↥S :=
      ((A.property.2.1.preimage (f := (Subtype.val : ↥S → I))
        Subtype.val_injective.injOn)).toFinset
    have he (A : ↥D) (i : ↥S) : i ∈ emb A ↔ i.val ∈ A.val.s := by
      simp only [preimage_inter, Subtype.coe_preimage_self, subset_univ, inf_of_le_left,
          Finite.mem_toFinset, mem_preimage, emb]
    apply countable_coe_iff.mp
    apply Injective.countable (f := emb)
    intro A B hab
    apply Subtype.ext
    apply Spot.ext
    ext i
    by_cases hi : i ∈ S
    · rw [← he A ⟨i, hi⟩, hab, he]
    · exact ⟨fun ha ↦ B.property.1 ((A.property.2.2 ha).resolve_right hi),
        fun hb ↦ A.property.1 ((B.property.2.2 hb).resolve_right hi)⟩
  · intro U hu hb
    obtain ⟨t⟩ := getTests hu hb
    obtain ⟨i, hi⟩ := (q b).ne
    let A : Spot f := ⟨C ∪ insert i t.F, i, Or.inr (mem_insert _ _)⟩
    have sub : A.s ⊆ (q b).s := by
      rintro j (hj | hj)
      · exact h _ b j hj.2 hj.1
      · exact insert_subset hi t.sub hj
    refine ⟨A, t.down (fun j hj ↦ Or.inr (mem_insert_of_mem _ hj)) sub,
      ⟨subset_union_left, (t.fin.insert i).subset ?_, ?_⟩⟩
    · exact fun _ hj ↦ hj.1.resolve_left (fun hc ↦ hc.2 hj.2)
    · intro j hj
      by_cases hk : j ∈ S
      · exact Or.inr hk
      · exact Or.inl ⟨h b _ j hk (sub hj), hk⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_005

-- Source: TbeOp0809/Tails.lean
section _Consolidated_006

/-!
# Separating two families of tails

The use of tails is inspired by Hernández-Gutiérrez and Szeptycki,
*Wijsman hyperspaces of non-separable metric spaces* (arXiv:1312.1705). Here a fixed set
can remain in every tail, and all ambient probes participate in the finite tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X} {M S : Set O}

/-- A marked part S and a common part M. An extra test excludes M as a limit
whenever M is nonempty. -/
structure Split (f : Spaced O X) (M S : Set O) : Prop where
  /-- The marked part contains unboundedly many points. -/
  large : ¬S.Countable
  /-- The marked points are outside the common part. -/
  sep : Disjoint S M
  /-- The unmarked part also persists. -/
  rest : ¬(M ∪ S)ᶜ.Countable
  /-- Exclusion of the potential extra limit. -/
  guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ S).Countable

/-- Membership in a marked tail keeps all subsequent unmarked points. -/
private def Final (M S : Set O) (A : Spot f) : Prop :=
  M ⊆ A.s ∧ Disjoint S A.s ∧
    ∀ i j, i ≤ j → i ∉ M → j ∉ S → i ∈ A.s → j ∈ A.s

private def tails (f : Spaced O X) (M S : Set O) :=
  {A : Spot f | Final M S A ∧ ¬A.s ⊆ M}

private theorem final_closed (f : Spaced O X) (M S : Set O) :
    IsClosed {A : Spot f | Final M S A} := by
  refine closed_and ?_ (closed_and ?_ ?_)
  · change IsClosed {A : Spot f | ∀ i : O, i ∈ M → i ∈ A.s}
    exact closed_all fun i ↦ closed_all fun _ ↦ closed_bit i
  · simp only [disjoint_left]
    exact closed_all fun i ↦ closed_all fun _ ↦ closed_miss i
  · exact closed_all fun _ ↦ closed_all fun _ ↦ closed_all fun _ ↦
      closed_all fun _ ↦ closed_all fun _ ↦ closed_imp (closed_miss _) (closed_bit _)

private theorem tails_closed
    (guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ S).Countable) :
    IsClosed (tails f M S) := by
  rcases guard with rfl | ⟨p, hd, hp⟩
  · have eq : tails f ∅ S = {A : Spot f | Final ∅ S A} := by
      ext A
      exact ⟨And.left, fun h ↦ ⟨h, fun he ↦ (A.ne.mono he).ne_empty rfl⟩⟩
    rw [eq]
    exact final_closed _ _ _
  · have eq : tails f M S =
        {A : Spot f | Final M S A ∧ infDist p.x (f.pt '' A.s) ≤ p.r} := by
      ext A
      constructor
      · rintro ⟨ha, hn⟩
        obtain ⟨i, hi, hmi⟩ := not_subset.mp hn
        obtain ⟨j, hj, hji⟩ := fresh hp (OmegaOne.countable_Iio i)
        have hj' := ha.2.2 i j (not_lt.mp hji) hmi hj.2 hi
        exact ⟨ha, (infDist_le_dist_of_mem (mem_image_of_mem f.pt hj')).trans hj.1⟩
      · rintro ⟨ha, hl⟩
        obtain ⟨_, ⟨j, hj, rfl⟩, hh⟩ :=
          (infDist_lt_iff (A.ne.image f.pt)).mp (lt_of_le_of_lt hl p.gap)
        exact ⟨ha, fun sub ↦ disjoint_left.mp hd hh (sub hj)⟩
    rw [eq]
    exact closed_and (final_closed _ _ _) (isClosed_le (spot_cont _) continuous_const)

private theorem disjoint_tails (s : Split f M S) :
    Disjoint (tails f M S) (tails f M ∅) := by
  apply disjoint_left.mpr
  intro A ha hb
  obtain ⟨i, hi, him⟩ := not_subset.mp hb.2
  obtain ⟨j, hj, hji⟩ := fresh s.large (OmegaOne.countable_Iio i)
  exact disjoint_left.mp ha.1.2.1 hj (hb.1.2.2 i j (not_lt.mp hji) him (by simp) hi)

private def tail (f : Spaced O X) (M S : Set O) (h : ¬(M ∪ S)ᶜ.Countable)
    (α : O) : Spot f :=
  ⟨M ∪ (Ici α \ S), by
    obtain ⟨i, hi, hk⟩ := fresh h (OmegaOne.countable_Iio α)
    exact ⟨i, Or.inr ⟨mem_Ici.mpr (not_lt.mp hk), fun hs ↦ hi (Or.inr hs)⟩⟩⟩

private theorem in_tails (h : ¬(M ∪ S)ᶜ.Countable) (d : Disjoint S M) (α : O) :
    tail f M S h α ∈ tails f M S := by
  obtain ⟨i, hi, hk⟩ := fresh h (OmegaOne.countable_Iio α)
  refine ⟨⟨subset_union_left, disjoint_union_right.mpr ⟨d, disjoint_sdiff_right⟩, ?_⟩, ?_⟩
  · intro j k hjk hj hk hj'
    exact Or.inr ⟨le_trans (hj'.resolve_left hj).1 hjk, hk⟩
  · exact fun sub ↦ hi (Or.inl (sub (Or.inr ⟨mem_Ici.mpr (not_lt.mp hk), fun hs ↦ hi (Or.inr hs)⟩)))

private theorem outside_countable {h : ¬(M ∪ S)ᶜ.Countable} {α : O} {p : Probe X}
    (hd : Disjoint (trace f p) (tail f M S h α).s) : (trace f p \ S).Countable := by
  apply Countable.mono _ (OmegaOne.countable_Iio α)
  intro i hi
  change i < α
  exact lt_of_not_ge fun he ↦ disjoint_left.mp hd hi.1 (Or.inr ⟨he, hi.2⟩)

/-- One probe captures an uncountable part of the marking with only countably many
outside exceptions. -/
@[expose] def LargeProbe (f : Spaced O X) (M S : Set O) : Prop :=
  ∃ p, Disjoint (trace f p) M ∧ (trace f p \ S).Countable ∧ ¬(near f p).Countable

/-- Small traces which occur together in finite lists detect any earlier positive test.
The set of exceptions for a positive witness is countable. -/
private def Lists (f : Spaced O X) (M : Set O) : Prop :=
  ∃ T : O → Finset (Probe X),
    (∀ β, ∀ p ∈ T β, Disjoint (trace f p) M ∧ (trace f p).Countable) ∧
    ∀ N : Set O, N.Countable → ∃ F E : Set O, F.Finite ∧ Disjoint F N ∧ E.Countable ∧
      ∀ β ∉ E, ∃ p ∈ T β, ∃ i ∈ F, i ∈ near f p

private theorem get_lists (hn : WNormal X) (s : Split f M S)
    (hl : ¬LargeProbe f M S) : Lists f M := by
  classical
  have inst := normal_spots f hn
  have guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ ∅).Countable := by
    rcases s.guard with h | ⟨p, d, hp⟩
    · exact Or.inl h
    · exact Or.inr ⟨p, d, fun hc ↦ hp (Countable.mono sdiff_subset (by simpa using hc))⟩
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := normal_separation (tails_closed s.guard)
    (tails_closed guard) (disjoint_tails s)
  have rest : ¬(M ∪ (∅ : Set O))ᶜ.Countable :=
    fun hc ↦ s.rest (Countable.mono (compl_subset_compl.mpr
      (union_subset_union_right M (empty_subset _))) hc)
  let B := tail f M ∅ rest
  let t (β : O) := (getTests hv (hb (in_tails rest (by simp only [empty_disjoint]) β))).some
  refine ⟨fun β ↦ (t β).T, ?_, ?_⟩
  · intro β p hp
    exact ⟨((t β).avoid hp).mono_right subset_union_left,
      by simpa only [sdiff_empty] using outside_countable ((t β).avoid hp)⟩
  intro N hN
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hN
  obtain ⟨α, hα⟩ := exists_gt γ
  let A := tail f M S s.rest α
  obtain ⟨u⟩ := getTests hu (ha (in_tails s.rest s.sep α))
  have small (p) (hp : p ∈ u.T) : (near f p).Countable := by
    by_contra h
    exact hl ⟨p, (u.avoid hp).mono_right subset_union_left, outside_countable (u.avoid hp), h⟩
  let W := ⋃ p ∈ (u.T : Set (Probe X)), near f p
  have hw : W.Countable := u.T.countable_toSet.biUnion small
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hw
  refine ⟨u.F \ M, Iic δ, u.fin.subset sdiff_subset, ?_, OmegaOne.countable_Iic _, ?_⟩
  · apply disjoint_left.mpr
    intro i hi
    have hia := ((u.sub hi.1).resolve_left hi.2).1
    exact fun h ↦ (hα.trans_le hia).not_ge (hγ h)
  intro β hβ
  let C : Spot f := ⟨(B β).s ∪ u.F, (B β).ne.mono subset_union_left⟩
  have hc : C ∈ U := by
    refine u.capture C subset_union_right (fun p hp ↦ disjoint_left.mpr ?_)
    intro i hi hj
    have miss := disjoint_left.mp (u.avoid hp) (near_sub _ _ hi)
    rcases hj with (h | h) | h
    · exact miss (Or.inl h)
    · exact hβ (h.1.trans (hδ (mem_biUnion hp hi)))
    · exact miss (u.sub h)
  by_contra! h
  refine disjoint_left.mp hd hc ((t β).capture C
    ((t β).sub.trans subset_union_left) (fun p hp ↦ disjoint_left.mpr ?_))
  intro i hi hj
  have miss := disjoint_left.mp ((t β).avoid hp) (near_sub _ _ hi)
  exact hj.elim miss fun h' ↦ h p hp i ⟨h', fun hm ↦ miss (Or.inl hm)⟩ hi

/-- If there is no large probe, a single probe with countable outer trace sees an
infinite set of points. Among them we can insist on avoiding any countable list
of exceptional points and any pointwise countable forbidden relation. -/
theorem tails_test (hn : WNormal X) (s : Split f M S) (hl : ¬LargeProbe f M S)
    (N : Set O) (hN : N.Countable) (bad : O → Set O) (hb : ∀ i, (bad i).Countable) :
    ∃ p, Disjoint (trace f p) M ∧ (trace f p).Countable ∧ (near f p).Infinite ∧
      ∃ i ∈ near f p, i ∉ N ∧ ∃ j ∈ near f p, j ∉ bad i := by
  classical
  obtain ⟨T, ht, hx⟩ := get_lists hn s hl
  let J := {z : Set O × Set O // z.1.Finite ∧ z.2.Countable}
  let forbidden (z : J) := ⋃ i ∈ z.val.1, insert i (bad i)
  have small (z : J) : (forbidden z).Countable :=
    z.property.1.countable.biUnion fun i _ ↦ (hb i).insert _
  let P (_ : O) (D : Set O) (z : J) :=
    Disjoint z.val.1 (N ∪ D) ∧
      ∀ β ∉ z.val.2, ∃ p ∈ T β, ∃ i ∈ z.val.1, i ∈ near f p
  have step (i D) (hd : D.Countable) : ∃ z, P i D z := by
    obtain ⟨F, E, h, k, l, m⟩ := hx (N ∪ D) (hN.union hd)
    exact ⟨⟨(F, E), h, l⟩, k, m⟩
  obtain ⟨g, hg⟩ := select forbidden small P step
  let a := Infinite.natEmbedding O
  have hc : (⋃ n, (g (a n)).val.2).Countable :=
    countable_iUnion fun n ↦ (g (a n)).property.2
  obtain ⟨β, _, hβ⟩ := fresh not_countable_univ hc
  choose p hp y hy hy' using fun n ↦
    (hg (a n)).2 β (fun h ↦ hβ (mem_iUnion.mpr ⟨n, h⟩))
  have away {m n : ℕ} (h : a m < a n) : y n ∉ insert (y m) (bad (y m)) :=
    fun h' ↦ disjoint_left.mp (hg (a n)).1 (hy n)
      (Or.inr (mem_iUnion.mpr ⟨a m, mem_iUnion.mpr ⟨h, mem_biUnion (hy m) h'⟩⟩))
  have yi : Injective y := by
    intro m n he
    rcases lt_trichotomy (a m) (a n) with h | h | h
    · exact (away h (Or.inl he.symm)).elim
    · exact a.injective h
    · exact (away h (Or.inl he)).elim
  obtain ⟨q, hq, hi⟩ : ∃ q ∈ T β, {n | p n = q}.Infinite := by
    by_contra! hf
    apply infinite_univ (α := ℕ)
    apply ((T β).finite_toSet.biUnion (t := fun q ↦ {n | p n = q}) hf).subset
    exact fun n _ ↦ mem_biUnion (hp n) rfl
  have sub : y '' {n | p n = q} ⊆ near f q := by
    rintro _ ⟨n, hn, rfl⟩
    exact (show p n = q from hn) ▸ hy' n
  refine ⟨q, (ht _ _ hq).1, (ht _ _ hq).2, (hi.image yi.injOn).mono sub, ?_⟩
  obtain ⟨m, hm, n, hn', hne⟩ := hi.nontrivial
  have pair (j k : ℕ) (hj : p j = q) (hk : p k = q) (h : a j < a k) :
      ∃ i ∈ near f q, i ∉ N ∧ ∃ l ∈ near f q, l ∉ bad i :=
    ⟨y j, hj ▸ hy' j, fun h' ↦ disjoint_left.mp (hg (a j)).1 (hy j) (Or.inl h'),
      y k, hk ▸ hy' k, fun h' ↦ away h (Or.inr h')⟩
  exact (lt_or_gt_of_ne (a.injective.ne hne)).elim (pair m n hm hn') (pair n m hn' hm)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_006

-- Source: TbeOp1286.lean
section _Consolidated_007

/-!
# A universal analytic ideal on `ℕ`

There is an analytic proper ideal `I` on `ℕ`, containing the finite sets, which is universal for
analytic ideals in the plain sense: every analytic ideal `J` on `ℕ` containing the finite sets is
isomorphic to the restriction `I ↾ X` of `I` to some `I`-positive set `X`. The question also asks
for a Fraïssé-universal analytic ideal, one for which moreover, for every `A ⊆ ℕ`, `I ↾ A` or
`I ↾ (ℕ \ A)` is isomorphic to `I`; that version is not addressed here, and nothing is claimed
about it. As in the statement, ideals are taken to contain all finite sets, as the ideals in the
paper's results do.

The ideal lives on the nodes of the binary tree. A closed set `D` of codes `(c, w, a)` has every
nonempty analytic subset of `ℕ → Bool` as a section, and `I` is generated by the finite sets and
the sets of nodes of the branch `c` at the levels in `a`, for `(c, w, a) ∈ D`. Distinct branches
share only finitely many nodes, so the restriction of `I` to the branch of a code `c` of `J` is a
copy of `J`.

Source: M. Hrušák and D. Meza-Alcántara, Universal submeasures and ideals, Questions and Answers in
General Topology 31 (2013), Question 2.2(2) (read).

The construction (an ideal generated by branch subsets of the binary tree coded by a universal
analytic set) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. No published source recording this answer was
found; the argument is elementary for the plain question. Not claimed as new (it may well be known);
not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1286

/-- There is a universal analytic ideal on `ℕ`: an analytic proper ideal containing the finite
sets, such that every analytic ideal containing the finite sets is isomorphic to its restriction to
some positive set. -/
theorem proved : HrusakMezaUniversalAnalyticIdeal := by
  refine ⟨universalIdeal, isIdealOnNat_universalIdeal, isAnalyticSet_universalIdeal, ?_⟩
  intro J hJ hJa
  rcases hJa with hempty | ⟨h, hh, hrange⟩
  · exact absurd (show (fun _ => false) ∈ idealAsCantorSet J by simpa using hJ.1)
      (hempty ▸ notMem_empty _)
  have hc : ∀ a : ℕ → Bool, (∃ w, (code h, w, a) ∈ D) ↔ {n | a n = true} ∈ J := fun a => by
    rw [section_code hh, hrange]
    rfl
  refine ⟨range (node (code h)), ?_, Equiv.ofInjective _ (node_injective _), fun A => ?_⟩
  · rw [← image_univ]
    exact fun hmem => hJ.2.2.2.2 ((E_mem_iff hJ hc univ).1 hmem)
  · have : (Subtype.val : range (node (code h)) → ℕ) ''
        (Equiv.ofInjective _ (node_injective (code h)) '' A) = E (code h) A := by
      rw [image_image]
      rfl
    simp only [IdealRestrict, mem_ofPred_eq, this]
    exact (E_mem_iff hJ hc A).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1286

end
end _Consolidated_007

-- Source: TbeOp2247/Frame.lean
section _Consolidated_008

/-!
# Independent choices of points in finite Wijsman tests

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanFrame : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

/-- A closed set hits the image of a test set in the compatible metric. -/
@[expose] def Hits (e : X ≃ₜ Y) (F : VietorisHyperspace Y) (S : Set X) : Prop :=
  ∃ x ∈ S, e x ∈ F.val

/-- Wijsman tests with finitely many independently movable witnesses. -/
structure Frame (e : X ≃ₜ Y) (A : VietorisHyperspace Y) (U : Set (VietorisHyperspace Y))
    (scale : ℝ) where
  /-- Balls in the compatible metric. -/
  balls : Finset (X × ℝ)
  /-- At least one witness will survive. -/
  inhabited : balls.Nonempty
  /-- Centers belong to the current set and radii respect the given scale. -/
  small : ∀ b ∈ balls, e b.1 ∈ A.val ∧ 0 < b.2 ∧ b.2 ≤ scale
  /-- The player's answer. -/
  answer : Set (VietorisHyperspace Y)
  /-- The answer is legal. -/
  legal : IsOpen[wijsmanTopology Y] answer ∧ A ∈ answer ∧ answer ⊆ U
  /-- The answer requires all tests to be hit. -/
  hits : ∀ F ∈ answer, ∀ b ∈ balls, Hits e F (ball b.1 b.2)
  /-- A forced test must contain an entire witness ball. -/
  forces : ∀ S : Set X, (∀ F ∈ answer, Hits e F S) → ∃ b ∈ balls, ball b.1 b.2 ⊆ S
  /-- Closed region enforcing lower bounds. -/
  safe : Set Y
  /-- The region absorbs limits. -/
  closed_safe : IsClosed safe
  /-- All points in an answering set are safe. -/
  inside : ∀ F ∈ answer, F.val ⊆ safe
  /-- Meeting the closures of the balls suffices inside the safe region. -/
  capture : ∀ F : VietorisHyperspace Y, F.val ⊆ safe →
    (∀ b ∈ balls, Hits e F (closure (ball b.1 b.2))) → F ∈ U

private theorem narrow (e : X ≃ₜ Y) {S : Set Y} (hS : IsOpen S)
    {y : Y} (hy : y ∈ S) {s : ℝ} (hs : 0 < s) :
    ∃ r, 0 < r ∧ r ≤ s ∧ closure (ball (e.symm y) r) ⊆ e ⁻¹' S := by
  obtain ⟨t, ht, hsub⟩ := Metric.isOpen_iff.mp (hS.preimage e.continuous) (e.symm y) (by
    simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy)
  refine ⟨min s (t / 2), lt_min hs (by positivity), min_le_left .., ?_⟩
  apply Subset.trans closure_ball_subset_closedBall
  exact (closedBall_subset_ball ((min_le_right ..).trans_lt (by linarith))).trans hsub

/-- Legal moves admit independent finite ball tests at any positive scale. -/
theorem frame_exists (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) {s : ℝ} (hs : 0 < s) : Nonempty (Frame e A U s) := by
  classical
  let w := (window_exists hU hA).some
  let J := ↥w.needs
  choose y hy hyO using fun i : J ↦ (w.tests i i.property).2
  choose r hr hrs hsub using fun i : J ↦ narrow e
    ((w.tests i i.property).1.inter w.room_nhds.1) ⟨hyO i, w.room_nhds.2 (hy i)⟩ hs
  let b (i : J) : X × ℝ := (e.symm (y i), r i)
  let B := Finset.univ.image b
  let W := w.lower ∩ ⋂ i : J, {F : VietorisHyperspace Y | Hits e F (ball (b i).1 (b i).2)}
  have hmem (i : J) : b i ∈ B := Finset.mem_image_of_mem b (Finset.mem_univ i)
  have htest {F : VietorisHyperspace Y} (h : F ∈ W) (i : J) :
      Hits e F (ball (b i).1 (b i).2) := mem_iInter.mp h.2 i
  have inside {F : VietorisHyperspace Y} (h : F ∈ W) := w.inside F h.1
  have capture (F : VietorisHyperspace Y) (h : F.val ⊆ w.safe)
      (ht : ∀ z ∈ B, Hits e F (closure (ball z.1 z.2))) : F ∈ U := by
    apply w.capture F h
    intro S hS
    let i : J := ⟨S, hS⟩
    obtain ⟨x, hx, hF⟩ := ht (b i) (hmem i)
    exact ⟨e x, hF, (hsub i hx).1⟩
  obtain ⟨O, hO⟩ := w.inhabited
  let i₀ : J := ⟨O, hO⟩
  refine ⟨⟨B, ⟨_, hmem i₀⟩, ?_, W, ⟨?_, ?_, ?_⟩, ?_, ?_, w.safe, w.closed_safe,
    fun _ h ↦ inside h, capture⟩⟩
  · intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨by simpa only [Homeomorph.apply_symm_apply, b] using hy i, hr i, hrs i⟩
  · apply w.neighborhood.1.inter (isOpen_iInter_of_finite fun i ↦ ?_)
    convert open_hits (e.isOpenMap _ (isOpen_ball (x := (b i).1) (ε := (b i).2))) using 1
    ext F
    simp only [mem_ofPred_eq, Hits, Set.Nonempty, mem_inter_iff, mem_image]
    aesop
  · refine ⟨w.neighborhood.2, mem_iInter.mpr fun i ↦ ⟨(b i).1, mem_ball_self (hr i), ?_⟩⟩
    simpa [b] using hy i
  · intro F h
    apply capture F (inside h)
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨x, hx, hxF⟩ := htest h i
    exact ⟨x, subset_closure hx, hxF⟩
  · intro F h z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact htest h i
  · intro S hf
    by_contra! hn
    choose p hp hpS using fun i : J ↦ not_subset.mp (hn (b i) (hmem i))
    let F : VietorisHyperspace Y :=
      ⟨range (fun i ↦ e (p i)), (finite_range _).isClosed, ⟨_, i₀, rfl⟩⟩
    have hF : F ∈ W := by
      refine ⟨w.free F ?_, mem_iInter.mpr fun i ↦ ⟨p i, hp i, i, rfl⟩⟩
      rintro _ ⟨i, rfl⟩
      exact (hsub i (subset_closure (hp i))).2
    obtain ⟨x, hx, i, he⟩ := hf F hF
    exact hpS i (e.injective he ▸ hx)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_008

-- Source: TbeOp4388.lean
section _Consolidated_009

/-!
# The `ℝ`-compact-open topology on `C(ℝ^ω, ℝ)` is the compact-open topology

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower`,
Question 4 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General Topology*
32 (2014)): the compact-open topology and the `ℝ`-compact-open topology coincide on
`C(ℕ → ℝ, ℝ)`.

The question has a short affirmative answer. In a completely regular space the sets `f ⁻¹' U`,
with `f` real-valued continuous and `U` open, generate the topology, so by Alexander's subbasis
theorem the `ℝ`-compact sets are the compact sets, and the two topologies coincide on `C(Y, ℝ)`
for every completely regular `Y`
(`TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_real_eq`). The
space `ℕ → ℝ` is metrizable, hence completely regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4388

/-- The compact-open and `ℝ`-compact-open topologies coincide on `C(ℕ → ℝ, ℝ)`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesRealPower :=
  ZCompactOpen.zCompactOpenTopology_real_eq

end TopologyByExample.OpenProblems.Solutions.TbeOp4388

end
end _Consolidated_009

-- Source: TbeOp2295.lean
section _Consolidated_010

/-!
# A realcompact Sokolov space which fails to be Lindelöf

Sakai's ordinal example solves Tkachuk's question. Applying the tuple reflection theorem
to closed sets puts the retracted tuples back in the original closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2295
open SakaiOrdinal QagtPartQ2

/-- Sakai's ordinal space has the Sokolov property. -/
theorem sokolov (φ : ℝ → OmegaOne) : IsSokolovSpace (X φ) := by
  refine ⟨inferInstance, fun F hF ↦ ?_⟩
  obtain ⟨r, hr, hnet, E, hE⟩ := exists_reflection φ (fun n _ ↦ F n)
  exact ⟨r, hr, hnet, fun n p hp ↦ closure_minimal (hE n 0).2.1 (hF n) ((hE n 0).2.2 p hp)⟩

/-- A realcompact Sokolov space need not be Lindelöf. -/
theorem disproved : ¬ TkachukSokolovRealcompactIsLindelof := by
  obtain ⟨φ, hφ⟩ := exists_height
  have hr := realcompact φ
  exact fun h ↦ not_lindelof φ hφ (h _ (sokolov φ)
    ⟨inferInstance, C(X φ, ℝ), realEvaluation, hr.isClosedEmbedding_realEvaluation⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2295

end
end _Consolidated_010
