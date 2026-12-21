/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Higher-cardinal strong fan tightness and `κ`-Rothberger boundaries

This file formalises Theorem 4.1 and Proposition 4.2 on lifting selection principles to an
arbitrary infinite regular cardinal `κ`:

1. `TightnessAtMost`, `WayBelowCard`, `CoreCompactCard`, `StrongFanTightnessCard`, and
   `RothbergerCard`: the `κ`-analogues of countable tightness, the way-below relation,
   core-compactness, strong fan tightness `S_κ^1(Ω_x, Ω_x)`, and the `κ`-Rothberger property.
2. **Theorem 4.1 (`strongFanTightnessCard_of_coreCompactCard`)**: for every infinite regular
   cardinal `κ` with `κ^{<κ} = κ` (i.e. `∀ c < κ, κ ^ c ≤ κ`), every `κ`-core-compact
   space with tightness `≤ κ` satisfies `κ`-strong fan tightness — with zero separation axioms
   and no `P_κ` assumption.
3. **Proposition 4.2**:
   - `rothbergerCard_of_weight_lt`: for every infinite regular cardinal `κ`, every space with a
     topological basis of cardinality `< κ` is `κ`-Rothberger.
   - `unitInterval_alephOne_rothberger_counterexample`: assuming `ℵ₁ < 𝔠` (`¬CH`), the unit
     interval `[0, 1]` is compact, has `G_{ℵ₁}` points (in fact `G_δ` points), is
     `ℵ₁`-Rothberger, and has cardinality `> ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.HigherCardinalStrongFanTightness

universe u

/-! ### 1. Cardinal-indexed topological definitions -/

section Definitions

variable (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u})

/-- Tightness at most `κ`: whenever `x ∈ closure A`, there is `C ⊆ A` of cardinality `≤ κ`
with `x ∈ closure C`. -/
def TightnessAtMost : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → ∃ C ⊆ A, #C ≤ κ ∧ x ∈ closure C

/-- The `κ`-way-below relation `V ≪_κ U`: `V ⊆ U` and every open cover of `U` in `X` has a
subfamily of cardinality `< κ` covering `V`. -/
def WayBelowCard {X : Type u} [TopologicalSpace X] (κ : Cardinal.{u}) (V U : Set X) : Prop :=
  V ⊆ U ∧ ∀ 𝒰 : Set (Set X), (∀ W ∈ 𝒰, IsOpen W) → U ⊆ ⋃₀ 𝒰 →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 < κ ∧ V ⊆ ⋃₀ 𝒱

/-- A space is `κ`-core-compact if every open neighbourhood `U` of `x` contains an open
neighbourhood `V` of `x` with `V ≪_κ U`. -/
def CoreCompactCard : Prop :=
  ∀ (U : Set X), IsOpen U → ∀ x ∈ U,
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowCard κ V U

/-- `κ`-strong fan tightness `S_κ^1(Ω_x, Ω_x)`: from any `κ`-indexed sequence of sets
accumulating at `x`, one can pick one point from each set whose range accumulates at `x`. -/
def StrongFanTightnessCard : Prop :=
  ∀ (x : X) (A : κ.ord.ToType → Set X), (∀ α, x ∈ closure (A α)) →
    ∃ b : κ.ord.ToType → X, (∀ α, b α ∈ A α) ∧ x ∈ closure (range b)

/-- The `κ`-Rothberger property `S_κ^1(𝒪, 𝒪)`: from any `κ`-indexed sequence of nonempty
open covers of `X`, one can select a single member from each cover whose union is `univ`. -/
def RothbergerCard : Prop :=
  ∀ (𝒰 : κ.ord.ToType → Set (Set X)),
    (∀ α, (𝒰 α).Nonempty ∧ (∀ U ∈ 𝒰 α, IsOpen U) ∧ ⋃₀ (𝒰 α) = univ) →
    ∃ f : κ.ord.ToType → Set X, (∀ α, f α ∈ 𝒰 α) ∧ (⋃ α, f α) = univ

end Definitions

/-! ### 2. Cardinality and regularity helpers on `κ.ord.ToType` -/

section CardinalHelpers

variable {κ : Cardinal.{u}}

private theorem mk_Iio_lt (α : κ.ord.ToType) : #(Iio α) < κ := by
  let o : Ordinal.{u} := (Ordinal.ToType.mk.symm α).val
  have ho : o < κ.ord := (Ordinal.ToType.mk.symm α).property
  have heq : #(Iio α) = o.card := by
    let e : Iio α ≃ o.ToType :=
      { toFun := fun x ↦
          Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm x.val).val,
            Ordinal.ToType.mk.symm.strictMono x.property⟩
        invFun := fun y ↦
          ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val,
            (Ordinal.ToType.mk.symm y).property.trans ho⟩,
          Ordinal.ToType.mk.symm.strictMono.lt_iff_lt.mp (by
            have h := (Ordinal.ToType.mk.symm y).property
            change (Ordinal.ToType.mk.symm (Ordinal.ToType.mk _)).val < o
            rw [OrderIso.symm_apply_apply]
            exact h)⟩
        left_inv := fun x ↦ Subtype.ext (by
          change Ordinal.ToType.mk
            ⟨(Ordinal.ToType.mk.symm (Ordinal.ToType.mk _)).val, _⟩ = x.val
          rw [OrderIso.symm_apply_apply]
          exact OrderIso.apply_symm_apply Ordinal.ToType.mk x.val)
        right_inv := fun y ↦ by
          apply Ordinal.ToType.mk.symm.injective
          rw [OrderIso.symm_apply_apply]
          apply Subtype.ext
          change (Ordinal.ToType.mk.symm (Ordinal.ToType.mk _)).val =
            (Ordinal.ToType.mk.symm y).val
          rw [OrderIso.symm_apply_apply] }
    rw [Cardinal.mk_congr e, Cardinal.mk_toType]
  rw [heq]
  exact Cardinal.lt_ord.mp ho

private theorem mk_Iic_lt (hinf : ℵ₀ ≤ κ) (α : κ.ord.ToType) : #(Iic α) < κ := by
  have hsub : Iic α = insert α (Iio α) := by
    ext x
    simp [le_iff_eq_or_lt]
  rw [hsub]
  calc #(insert α (Iio α) : Set κ.ord.ToType)
      ≤ #(Iio α) + 1 := by
        have h := Cardinal.mk_union_le ({α} : Set κ.ord.ToType) (Iio α)
        rw [← insert_eq] at h
        simpa [add_comm] using h
    _ < κ := Cardinal.add_lt_of_lt hinf (mk_Iio_lt α) (lt_of_lt_of_le Cardinal.one_lt_aleph0 hinf)

private theorem exists_strict_upper_bound (hreg : κ.IsRegular) {S : Set κ.ord.ToType}
    (hS : #S < κ) : ∃ γ : κ.ord.ToType, ∀ α ∈ S, α < γ := by
  have he : Order.cof κ.ord.ToType = κ := by
    rw [Ordinal.cof_toType, hreg.cof_ord]
  have hn : ¬IsCofinal S := fun h ↦ hS.not_ge (he.ge.trans (Order.cof_le h))
  obtain ⟨γ, hγ⟩ := not_isCofinal_iff.mp hn
  exact ⟨γ, fun α hα ↦ hγ α hα⟩

end CardinalHelpers

/-! ### 3. Theorem 4.1: `κ`-strong fan tightness in `κ`-core-compact spaces -/

section Theorem41

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

private theorem supports_card {B : κ.ord.ToType → Type u}
    (hinf : ℵ₀ ≤ κ) (hpow : ∀ c : Cardinal.{u}, c < κ → κ ^ c ≤ κ)
    (hB : ∀ α, #(B α) ≤ κ) :
    ∃ I : (∀ α, B α) → κ.ord.ToType → κ.ord.ToType,
      ∀ f g, f ≠ g → ∃ β₀ : κ.ord.ToType,
        ∀ γ : κ.ord.ToType, β₀ < γ → ∀ δ : κ.ord.ToType, I f γ ≠ I g δ := by
  classical
  have hmk : #κ.ord.ToType = κ := Cardinal.mk_ord_toType κ
  have hqex (α : κ.ord.ToType) : ∃ q : B α → κ.ord.ToType, Function.Injective q := by
    obtain ⟨e⟩ : Nonempty (B α ↪ κ.ord.ToType) := (hB α).trans_eq hmk.symm
    exact ⟨e, e.injective⟩
  choose q hq using hqex
  let Seg : Type u := Σ γ : κ.ord.ToType, (Iio γ → κ.ord.ToType)
  have hSeg_le : #Seg ≤ κ := by
    rw [Cardinal.mk_sigma]
    have hterm (γ : κ.ord.ToType) : #(Iio γ → κ.ord.ToType) ≤ κ := by
      rw [Cardinal.mk_arrow, hmk]
      simp only [Cardinal.lift_id]
      exact hpow #(Iio γ) (mk_Iio_lt γ)
    calc Cardinal.sum (fun γ : κ.ord.ToType ↦ #(Iio γ → κ.ord.ToType))
        ≤ Cardinal.sum (fun _ : κ.ord.ToType ↦ κ) := Cardinal.sum_le_sum _ _ hterm
      _ = #κ.ord.ToType * κ := by
          simpa only [Cardinal.lift_id] using Cardinal.sum_const κ.ord.ToType κ
      _ = κ * κ := by rw [hmk]
      _ = κ := Cardinal.mul_eq_self hinf
  obtain ⟨enc⟩ : Nonempty (Seg ↪ κ.ord.ToType) := hSeg_le.trans_eq hmk.symm
  let I (f : ∀ α, B α) (γ : κ.ord.ToType) : κ.ord.ToType :=
    enc ⟨γ, fun β ↦ q β.val (f β.val)⟩
  refine ⟨I, fun f g hfg ↦ ?_⟩
  obtain ⟨β₀, hβ₀⟩ := Function.ne_iff.mp hfg
  refine ⟨β₀, fun γ hγ δ heq ↦ ?_⟩
  obtain ⟨rfl, hfun⟩ := Sigma.mk.inj (enc.injective heq)
  have hval := congrFun (eq_of_heq hfun) ⟨β₀, hγ⟩
  exact hβ₀ (hq β₀ hval)

private theorem combine_card {B : κ.ord.ToType → Type u} {C : Type u}
    (hreg : κ.IsRegular) (hC : #C ≤ κ)
    (d : ∀ α, B α) (f : C → ∀ α, B α)
    (I : (∀ α, B α) → κ.ord.ToType → κ.ord.ToType)
    (hi : ∀ f₁ f₂, f₁ ≠ f₂ → ∃ β₀ : κ.ord.ToType,
      ∀ γ : κ.ord.ToType, β₀ < γ → ∀ δ : κ.ord.ToType, I f₁ γ ≠ I f₂ δ) :
    ∃ g : ∀ α, B α, ∀ y : C, ∃ γ₀ : κ.ord.ToType,
      ∀ γ : κ.ord.ToType, γ₀ ≤ γ → g (I (f y) γ) = f y (I (f y) γ) := by
  classical
  have hinf : ℵ₀ ≤ κ := hreg.aleph0_le
  have hmk : #κ.ord.ToType = κ := Cardinal.mk_ord_toType κ
  obtain ⟨e⟩ : Nonempty (C ↪ κ.ord.ToType) := hC.trans_eq hmk.symm
  let D (α : κ.ord.ToType) : Set C := {y | ∃ γ, I (f y) γ = α}
  have hsel (α : κ.ord.ToType) :
      ∃ v : B α, ∀ y ∈ D α, ∃ z ∈ D α, e z ≤ e y ∧ v = f z α := by
    by_cases hne : (D α).Nonempty
    · let S : Set κ.ord.ToType := e '' D α
      have hSne : S.Nonempty := hne.image e
      let m : κ.ord.ToType := wellFounded_lt.min S hSne
      have hmS : m ∈ S := wellFounded_lt.min_mem S hSne
      obtain ⟨z, hzD, hzm⟩ := hmS
      refine ⟨f z α, fun y hyD ↦ ⟨z, hzD, ?_, rfl⟩⟩
      rw [hzm]
      exact le_of_not_gt fun hlt ↦
        wellFounded_lt.not_lt_min S (mem_image_of_mem e hyD) hlt
    · exact ⟨d α, fun y hy ↦ (hne ⟨y, hy⟩).elim⟩
  choose g hg using hsel
  refine ⟨g, fun y ↦ ?_⟩
  let E : Set C := {z | e z ≤ e y}
  have hElt : #E < κ := by
    have hinj : Function.Injective (fun z : E ↦ (⟨e z.val, z.property⟩ : Iic (e y))) := by
      intro z₁ z₂ h
      exact Subtype.ext (e.injective (congrArg Subtype.val h))
    exact (Cardinal.mk_le_of_injective hinj).trans_lt (mk_Iic_lt hinf (e y))
  have hbound_ex (z : E) :
      ∃ β : κ.ord.ToType, f z.val ≠ f y →
        ∀ γ : κ.ord.ToType, β < γ → ∀ δ : κ.ord.ToType,
          I (f y) γ ≠ I (f z.val) δ := by
    by_cases heq : f z.val = f y
    · exact ⟨e y, fun hne ↦ (hne heq).elim⟩
    · obtain ⟨β, hβ⟩ := hi (f y) (f z.val) (Ne.symm heq)
      exact ⟨β, fun _ ↦ hβ⟩
  choose β hβ using hbound_ex
  have hTlt : #(range β) < κ := Cardinal.mk_range_le.trans_lt hElt
  obtain ⟨γ₀, hγ₀⟩ := exists_strict_upper_bound hreg hTlt
  refine ⟨γ₀, fun γ hγ ↦ ?_⟩
  obtain ⟨z, hzD, hle, hgeq⟩ := hg (I (f y) γ) y ⟨γ, rfl⟩
  have hfz : f z = f y := by
    by_contra hne
    obtain ⟨δ, hδ⟩ := hzD
    have hlt : β ⟨z, hle⟩ < γ := (hγ₀ _ (mem_range_self ⟨z, hle⟩)).trans_le hγ
    exact hβ ⟨z, hle⟩ hne γ hlt δ hδ.symm
  rw [hgeq, hfz]

/-- **Theorem 4.1**: Let `κ` be an infinite regular cardinal satisfying `κ^{<κ} = κ` (that is,
`∀ c < κ, κ ^ c ≤ κ`). Every `κ`-core-compact space `X` with tightness at most `κ` has
`κ`-strong fan tightness, with zero separation axioms and no `P_κ` assumption. -/
theorem strongFanTightnessCard_of_coreCompactCard
    (hreg : κ.IsRegular) (hpow : ∀ c : Cardinal.{u}, c < κ → κ ^ c ≤ κ)
    (hcore : CoreCompactCard X κ) (htight : TightnessAtMost X κ) :
    StrongFanTightnessCard X κ := by
  classical
  have hinf : ℵ₀ ≤ κ := hreg.aleph0_le
  intro x A hA
  choose B hBA hBcard hBx using fun α ↦ htight (A α) x (hA α)
  obtain ⟨I, hi⟩ := supports_card (B := fun α ↦ B α) hinf hpow hBcard
  let F (f : ∀ α, B α) (γ : κ.ord.ToType) : X := (f (I f γ)).val
  let IsCofinalCluster (y : X) (h : κ.ord.ToType → X) : Prop :=
    ∀ W : Set X, IsOpen W → y ∈ W →
      ∀ γ₀ : κ.ord.ToType, ∃ γ : κ.ord.ToType, γ₀ ≤ γ ∧ h γ ∈ W
  let S : Set X := {y | ∃ f : ∀ α, B α, IsCofinalCluster y (F f)}
  have hxS : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hUo hxU ↦ ?_
    obtain ⟨V, hVo, hxV, hway⟩ := hcore U hUo x hxU
    choose a haV haB using fun α ↦ mem_closure_iff.mp (hBx α) V hVo hxV
    let f : ∀ α, B α := fun α ↦ ⟨a α, haB α⟩
    have hFV (γ : κ.ord.ToType) : F f γ ∈ V := haV (I f γ)
    by_contra hno
    have hmiss : ∀ y : U, ∃ W : Set X, IsOpen W ∧ y.val ∈ W ∧
        ∃ γy : κ.ord.ToType, ∀ γ : κ.ord.ToType, γy ≤ γ → F f γ ∉ W := by
      intro y
      have hnot : ¬IsCofinalCluster y.val (F f) :=
        fun hc ↦ hno ⟨y.val, y.property, f, hc⟩
      dsimp only [IsCofinalCluster] at hnot
      push Not at hnot
      exact hnot
    choose W hWo hyW γy hγy using hmiss
    have hUcov : U ⊆ ⋃₀ (range W) := fun y hyU ↦
      mem_sUnion.mpr ⟨W ⟨y, hyU⟩, mem_range_self (⟨y, hyU⟩ : U), hyW ⟨y, hyU⟩⟩
    obtain ⟨𝒱, h𝒱sub, h𝒱lt, hVcov⟩ :=
      hway.2 (range W) (by rintro _ ⟨y, rfl⟩; exact hWo y) hUcov
    choose yof hyof using fun v : 𝒱 ↦ h𝒱sub v.property
    have hTlt : #(range fun v : 𝒱 ↦ γy (yof v)) < κ := Cardinal.mk_range_le.trans_lt h𝒱lt
    obtain ⟨γstar, hγstar⟩ := exists_strict_upper_bound hreg hTlt
    obtain ⟨v, hv𝒱, hFv⟩ := mem_sUnion.mp (hVcov (hFV γstar))
    have hveq : W (yof ⟨v, hv𝒱⟩) = v := hyof ⟨v, hv𝒱⟩
    rw [← hveq] at hFv
    exact hγy (yof ⟨v, hv𝒱⟩) γstar
      (le_of_lt (hγstar _ (mem_range_self (⟨v, hv𝒱⟩ : 𝒱)))) hFv
  obtain ⟨C, hCS, hCcard, hxC⟩ := htight S x hxS
  choose f hf using fun y : C ↦ hCS y.property
  choose dval _ hdB using fun α ↦ mem_closure_iff.mp (hBx α) univ isOpen_univ (mem_univ x)
  obtain ⟨g, hg⟩ := combine_card hreg hCcard (fun α ↦ ⟨dval α, hdB α⟩) f I hi
  refine ⟨fun α ↦ (g α).val, fun α ↦ hBA α (g α).property,
    closure_minimal (s := C) ?_ isClosed_closure hxC⟩
  intro z hzC
  let y : C := ⟨z, hzC⟩
  obtain ⟨γ₀, hγ₀⟩ := hg y
  refine mem_closure_iff.mpr fun W hWo hzW ↦ ?_
  obtain ⟨γ, hγ, hFγ⟩ := hf y W hWo hzW γ₀
  refine ⟨(g (I (f y) γ)).val, ?_, mem_range_self (I (f y) γ)⟩
  rwa [hγ₀ γ hγ]

end Theorem41

/-! ### 4. Proposition 4.2: Weight `< κ` implies `κ`-Rothberger and the `[0, 1]` counterexample -/

section Proposition42

/-- **Proposition 4.2(1)**: For every infinite regular cardinal `κ`, every topological space with a
topological basis of cardinality `< κ` is `κ`-Rothberger. -/
theorem rothbergerCard_of_weight_lt {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}
    (hreg : κ.IsRegular) {B : Set (Set X)} (hB : IsTopologicalBasis B) (hBcard : #B < κ) :
    RothbergerCard X κ := by
  classical
  intro 𝒰 h𝒰
  let S (b : B) : Set κ.ord.ToType := {α | ∃ U ∈ 𝒰 α, b.val ⊆ U}
  let Bsmall : Set B := {b | #(S b) < κ}
  let Bbig : Set B := {b | ¬#(S b) < κ}
  have hsmall_bd (b : Bsmall) : ∃ γ : κ.ord.ToType, ∀ α ∈ S b.val, α < γ :=
    exists_strict_upper_bound hreg b.property
  choose γs hγs using hsmall_bd
  have hBsmall_lt : #Bsmall < κ :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hBcard
  have hγs_lt : #(range γs) < κ := Cardinal.mk_range_le.trans_lt hBsmall_lt
  obtain ⟨α₀, hα₀⟩ := exists_strict_upper_bound hreg hγs_lt
  have hBbig_cov : ∀ x : X, ∃ b : Bbig, x ∈ b.val.val := by
    intro x
    have hxU : x ∈ ⋃₀ (𝒰 α₀) := (h𝒰 α₀).2.2.symm ▸ mem_univ x
    obtain ⟨U, hUmem, hxU'⟩ := mem_sUnion.mp hxU
    obtain ⟨b, hbB, hxb, hbU⟩ := hB.exists_subset_of_mem_open hxU' ((h𝒰 α₀).2.1 U hUmem)
    have hbig : (⟨b, hbB⟩ : B) ∈ Bbig := by
      intro hsm
      have hαin : α₀ ∈ S ⟨b, hbB⟩ := ⟨U, hUmem, hbU⟩
      have hlt₁ : α₀ < γs ⟨⟨b, hbB⟩, hsm⟩ := hγs ⟨⟨b, hbB⟩, hsm⟩ α₀ hαin
      have hlt₂ : γs ⟨⟨b, hbB⟩, hsm⟩ < α₀ :=
        hα₀ _ (mem_range_self (⟨⟨b, hbB⟩, hsm⟩ : Bsmall))
      exact lt_asymm hlt₁ hlt₂
    exact ⟨⟨⟨b, hbB⟩, hbig⟩, hxb⟩
  let μ : Cardinal.{u} := #Bbig
  have hμlt : μ < κ :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hBcard
  have heq_μ : #μ.ord.ToType = #Bbig := Cardinal.mk_ord_toType μ
  obtain ⟨e⟩ := Cardinal.eq.mp heq_μ
  let step (ξ : μ.ord.ToType) (prev : ∀ η : μ.ord.ToType, η < ξ → κ.ord.ToType) :
      κ.ord.ToType :=
    let P : Set κ.ord.ToType := range fun η : Iio ξ ↦ prev η.val η.property
    have hPlt : #P < κ := by
      have h1 : #P ≤ #(Iio ξ) := Cardinal.mk_range_le
      have h2 : #(Iio ξ) ≤ #μ.ord.ToType := Cardinal.mk_le_of_injective Subtype.val_injective
      exact (h1.trans (h2.trans_eq heq_μ)).trans_lt hμlt
    have hne : (S (e ξ).val \ P).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact (e ξ).property ((Cardinal.mk_le_mk_of_subset hemp).trans_lt hPlt)
    hne.choose
  let assign : μ.ord.ToType → κ.ord.ToType := wellFounded_lt.fix step
  have hassign_spec (ξ : μ.ord.ToType) :
      assign ξ ∈ S (e ξ).val ∧
        ∀ η : μ.ord.ToType, η < ξ → assign ξ ≠ assign η := by
    have hfix : assign ξ = step ξ (fun η _ ↦ assign η) := wellFounded_lt.fix_eq step ξ
    let P : Set κ.ord.ToType := range fun η : Iio ξ ↦ assign η.val
    have hPlt : #P < κ := by
      have h1 : #P ≤ #(Iio ξ) := Cardinal.mk_range_le
      have h2 : #(Iio ξ) ≤ #μ.ord.ToType := Cardinal.mk_le_of_injective Subtype.val_injective
      exact (h1.trans (h2.trans_eq heq_μ)).trans_lt hμlt
    have hne : (S (e ξ).val \ P).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact (e ξ).property ((Cardinal.mk_le_mk_of_subset hemp).trans_lt hPlt)
    have hmem : assign ξ ∈ S (e ξ).val \ P := by
      rw [hfix]
      exact hne.choose_spec
    exact ⟨hmem.1, fun η hη heq ↦ hmem.2 ⟨⟨η, hη⟩, heq.symm⟩⟩
  have hassign_inj : Function.Injective assign := by
    intro η ξ heq
    rcases lt_trichotomy η ξ with hlt | rfl | hgt
    · exact ((hassign_spec ξ).2 η hlt heq.symm).elim
    · rfl
    · exact ((hassign_spec η).2 ξ hgt heq).elim
  have hpick (α : κ.ord.ToType) :
      ∃ U ∈ 𝒰 α, ∀ ξ : μ.ord.ToType, assign ξ = α → (e ξ).val.val ⊆ U := by
    rcases Classical.em (∃ ξ : μ.ord.ToType, assign ξ = α) with ⟨ξ, hξ⟩ | hnone
    · obtain ⟨U, hUmem, hsub⟩ := hξ ▸ (hassign_spec ξ).1
      refine ⟨U, hUmem, fun ξ' hξ' ↦ ?_⟩
      have heq : ξ' = ξ := hassign_inj (hξ'.trans hξ.symm)
      exact heq ▸ hsub
    · obtain ⟨U, hUmem⟩ := (h𝒰 α).1
      exact ⟨U, hUmem, fun ξ hξ ↦ (hnone ⟨ξ, hξ⟩).elim⟩
  choose f hf_mem hf_sub using hpick
  refine ⟨f, hf_mem, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨b, hxb⟩ := hBbig_cov x
  let ξ : μ.ord.ToType := e.symm b
  refine mem_iUnion.mpr ⟨assign ξ, hf_sub (assign ξ) ξ rfl ?_⟩
  simpa [ξ] using hxb

/-- **Proposition 4.2(2)**: Assuming `ℵ₁ < 𝔠` (`¬CH`), the Euclidean unit interval `[0, 1]`
is compact, has `G_{ℵ₁}` points (indeed `G_δ` points), is `ℵ₁`-Rothberger, and has
cardinality strictly larger than `ℵ₁`. -/
theorem unitInterval_alephOne_rothberger_counterexample
    (hnotCH : Cardinal.aleph.{0} 1 < 𝔠) :
    CompactSpace (Set.Icc (0 : ℝ) 1) ∧
    (∀ x : Set.Icc (0 : ℝ) 1, ∃ 𝒰 : Set (Set (Set.Icc (0 : ℝ) 1)),
      #𝒰 ≤ Cardinal.aleph.{0} 1 ∧ (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x}) ∧
    RothbergerCard (Set.Icc (0 : ℝ) 1) (Cardinal.aleph.{0} 1) ∧
    Cardinal.aleph.{0} 1 < #(Set.Icc (0 : ℝ) 1) := by
  refine ⟨inferInstance, ?_, ?_, ?_⟩
  · intro x
    let ball (n : ℕ) : Set (Set.Icc (0 : ℝ) 1) :=
      Metric.ball x (1 / ((n : ℝ) + 1))
    refine ⟨range ball, ?_, ?_, ?_⟩
    · calc #(range ball)
          ≤ #ℕ := Cardinal.mk_range_le
        _ = ℵ₀ := Cardinal.mk_nat
        _ ≤ Cardinal.aleph 1 := Cardinal.aleph0_lt_aleph_one.le
    · rintro _ ⟨n, rfl⟩
      exact Metric.isOpen_ball
    · ext y
      simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
        mem_singleton_iff, ball, Metric.mem_ball]
      constructor
      · intro h
        by_contra hne
        have hpos : 0 < dist y x := dist_pos.mpr hne
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        exact (not_lt_of_ge hn.le) (h n)
      · rintro rfl n
        rw [dist_self]
        positivity
  · obtain ⟨B, hBcnt, -, hB⟩ := exists_countable_basis (Set.Icc (0 : ℝ) 1)
    have hBcard : #B < Cardinal.aleph 1 :=
      (Cardinal.mk_le_aleph0_iff.mpr hBcnt).trans_lt Cardinal.aleph0_lt_aleph_one
    exact rothbergerCard_of_weight_lt Cardinal.isRegular_aleph_one hB hBcard
  · rwa [Cardinal.mk_Icc_real zero_lt_one]

end Proposition42

end TopologyByExample.HigherCardinalStrongFanTightness
