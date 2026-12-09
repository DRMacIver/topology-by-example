/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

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
  simp

lemma ord_le_add_right (a b : Ordinal.{0}) : a ≤ a + b := by
  simp

lemma ord_succ_pos (a : Ordinal.{0}) : (0 : Ordinal.{0}) < Order.succ a :=
  lt_of_le_of_lt (bot_le : (0 : Ordinal.{0}) ≤ a) (Order.lt_succ a)

lemma one_add_omega0 : (1 : Ordinal.{0}) + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.add_omega0 (by simp)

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
      simpa [Order.succ_eq_add_one] using hsucc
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
    simpa using lt_of_lt_of_le hlt (omega0_le_of_isSuccLimit hα)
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
    ⟨univ, hRZ_top, by simp⟩, ?_, ?_⟩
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
        ext y'; simp [e]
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
    exact hVo (f z₁).val hz₁ (f z₂).val (by simpa [hf_ord] using hle)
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
        exact hUo z hzU (g w) (by simpa [hg_ord] using hzw)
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
            simp [ord_ofOrd, h0θ]
          rw [hempty] at hmem
          exact hmem
        · let a : AlexOrd γ := ofOrd (lt_of_lt_of_le hηθ hθγ)
          have ha_ord : a.ord = η := ord_ofOrd _
          let S : Set (AlexOrd γ) := {x | x.ord < θ}
          have haS : a ∈ S := by simp [S, ha_ord, hηθ]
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
        simpa [Order.succ_eq_add_one, add_assoc] using x.ord_lt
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
      simp [hx0]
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
          lt_of_lt_of_le (by simp : (0 : Ordinal.{0}) < 1) (ord_le_add_right 1 β)
        have hmem : ofOrd (lt_trans h0lt htop_lt) ∈
            ({x : AlexOrd (1 + (β + 1)) | x.ord < 1 + β} : Set _) := by
          simp [ord_ofOrd, h0lt]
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
  simp [limUp]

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
          · simp [ofAlex, top] at htop
        · intro haW
          exact Or.inl ⟨a, haW, rfl⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hWne
      exact ⟨∅, isOpen_empty, by simp [hWne]⟩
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
      rw [frontier_limUp]; simp [ord_ofAlex, AlexOrd.ord_ofOrd, z.ord_lt]⟩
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
    exact hVo.1 (f z₁).val hz₁ (f z₂).val (by simpa [hf_ord] using hle)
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
        exact hUo z hzU (g w) (by simpa [hg_ord] using hzw)
      · intro hw
        exact ⟨g w, hw, by rw [hg_ord]⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hUne
      exact ⟨∅, isOpen_empty, by simp [hUne]⟩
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
          simp [ord_ofAlex, AlexOrd.ord_ofOrd, h0lt]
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
        fun h ↦ by simp at h, fun S hS ↦ hS rfl, ?_⟩, fun _ ↦ ⟨()⟩,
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
      lt_of_lt_of_le (by simp : (0 : Ordinal.{0}) < 1) (ord_le_add_right 1 (β + 1))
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
            ext y; simp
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
            | infty => simp [hkU]
            | coe x => simp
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
