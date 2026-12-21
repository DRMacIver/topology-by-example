/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SymmetricOrderTwoLifts
public import Mathlib.GroupTheory.Finiteness
public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.GroupTheory.FreeGroup.Center
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Subpath
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.PathDevelopment
import TopologyByExample.Theorems.PathDevelopmentHomotopy
import TopologyByExample.Theorems.PathDevelopmentTrans
import Mathlib.Tactic.TypeStar

/-!
# Locally free and free fundamental groups in non-Hausdorff dimension one

We characterize the finite partial-lift property `PartialLifts G` from `PartialLiftAbelianization`
as exact **local freeness** (`LocallyFree G`: every finitely generated subgroup of `G` is free),
using residual finiteness of free groups, Mal'cev's Hopfian theorem, minimal-rank free quotients,
and the Nielsen–Schreier theorem.

We then apply this equivalence to upgrade the one-dimensional fundamental group theorems of
`OrderTwoLifts` and `SymmetricOrderTwoLifts` from torsion-freeness to local freeness of
`FundamentalGroup X x` (and freeness when finitely generated), under `R0Space`, compact point
closures with compact closed countably compact sets, countably metacompact meta-Lindelöf,
submetacompact, and van Douwen D-space hypotheses.

Finally, we generalize the order-two chart-lifting and path-development construction to arbitrary
global open refinements of order at most two. This produces a global section into the free group
on `FundamentalGroup X x`, proving `IsFreeGroup (FundamentalGroup X x)` for:
* every compact space with `DimAtMostOneSpace X` and `CWComplexes.SemilocallySimple X` (with zero
  separation axioms, not even `T0Space`), and
* every paracompact normal (in particular, paracompact Hausdorff) space with `DimAtMostOneSpace X`
  and `CWComplexes.SemilocallySimple X`, via a self-contained proof of Dowker's finite-order
  refinement theorem.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

/-! ## Section 1: Combinatorial group theory and `PartialLifts ↔ LocallyFree` -/

/-- A group is locally free if every finitely generated subgroup is a free group. -/
@[expose] def LocallyFree (G : Type*) [Group G] : Prop :=
  ∀ H : Subgroup G, Group.FG H → IsFreeGroup H

/-! ### Residual finiteness of free groups and Mal'cev's Hopfian theorem -/

section ResidualFiniteness

private def partialStep {B : Type*} [DecidableEq B] (L : List (B × Bool)) (b : B)
    (v : Fin (L.length + 1)) : Option (Fin (L.length + 1)) :=
  if hv : v.val < L.length ∧ L[v.val]? = some (b, false) then
    some ⟨v.val + 1, Nat.succ_lt_succ hv.1⟩
  else if 0 < v.val ∧ L[v.val - 1]? = some (b, true) then
    some ⟨v.val - 1, Nat.lt_of_le_of_lt (Nat.sub_le _ _) v.isLt⟩
  else
    none

private theorem partialStep_false {B : Type*} [DecidableEq B] {L : List (B × Bool)} {b : B}
    {i : ℕ} (hi : i < L.length) (hL : L[i] = (b, false)) :
    partialStep L b ⟨i, Nat.lt_succ_of_lt hi⟩ = some ⟨i + 1, Nat.succ_lt_succ hi⟩ := by
  simp [partialStep, hi, hL]

private theorem partialStep_true {B : Type*} [DecidableEq B] {L : List (B × Bool)}
    (hred : FreeGroup.IsReduced L) {b : B} {i : ℕ} (hi : i < L.length) (hL : L[i] = (b, true)) :
    partialStep L b ⟨i + 1, Nat.succ_lt_succ hi⟩ = some ⟨i, Nat.lt_succ_of_lt hi⟩ := by
  have hne : ¬ (i + 1 < L.length ∧ L[i + 1]? = some (b, false)) := by
    rintro ⟨hi', hget'⟩
    have hL' : L[i + 1] = (b, false) := by
      rw [List.getElem?_eq_getElem hi'] at hget'
      exact Option.some.inj hget'
    have hch := List.isChain_iff_getElem.mp hred i hi'
    rw [hL, hL'] at hch
    exact Bool.noConfusion (hch rfl)
  have hget : L[i]? = some (b, true) := by rw [List.getElem?_eq_getElem hi, hL]
  simp [partialStep, hne, hget]

private theorem partialStep_inj {B : Type*} [DecidableEq B] {L : List (B × Bool)}
    (hred : FreeGroup.IsReduced L) (b : B) {v₁ v₂ u : Fin (L.length + 1)}
    (h₁ : partialStep L b v₁ = some u) (h₂ : partialStep L b v₂ = some u) :
    v₁ = v₂ := by
  unfold partialStep at h₁ h₂
  split_ifs at h₁ with ha₁ hb₁
  · split_ifs at h₂ with ha₂ hb₂
    · apply Fin.ext
      have e₁ := congrArg Fin.val (Option.some.inj h₁)
      have e₂ := congrArg Fin.val (Option.some.inj h₂)
      dsimp at e₁ e₂
      omega
    · have e₁ := congrArg Fin.val (Option.some.inj h₁)
      have e₂ := congrArg Fin.val (Option.some.inj h₂)
      dsimp at e₁ e₂
      have hv₂ : v₂.val - 1 = v₁.val + 1 := by omega
      have hlt : v₁.val + 1 < L.length := by omega
      have hch := List.isChain_iff_getElem.mp hred v₁.val hlt
      have hL₁ : L[v₁.val] = (b, false) := by
        have := ha₁.2
        rw [List.getElem?_eq_getElem ha₁.1] at this
        exact Option.some.inj this
      have hL₂ : L[v₁.val + 1] = (b, true) := by
        have := hb₂.2
        rw [hv₂, List.getElem?_eq_getElem hlt] at this
        exact Option.some.inj this
      rw [hL₁, hL₂] at hch
      exact Bool.noConfusion (hch rfl)
  · split_ifs at h₂ with ha₂ hb₂
    · have e₁ := congrArg Fin.val (Option.some.inj h₁)
      have e₂ := congrArg Fin.val (Option.some.inj h₂)
      dsimp at e₁ e₂
      have hv₁ : v₁.val - 1 = v₂.val + 1 := by omega
      have hlt : v₂.val + 1 < L.length := by omega
      have hch := List.isChain_iff_getElem.mp hred v₂.val hlt
      have hL₂ : L[v₂.val] = (b, false) := by
        have := ha₂.2
        rw [List.getElem?_eq_getElem ha₂.1] at this
        exact Option.some.inj this
      have hL₁ : L[v₂.val + 1] = (b, true) := by
        have := hb₁.2
        rw [hv₁, List.getElem?_eq_getElem hlt] at this
        exact Option.some.inj this
      rw [hL₂, hL₁] at hch
      exact Bool.noConfusion (hch rfl)
    · apply Fin.ext
      have e₁ := congrArg Fin.val (Option.some.inj h₁)
      have e₂ := congrArg Fin.val (Option.some.inj h₂)
      dsimp at e₁ e₂
      omega

private noncomputable def extendPartialPerm {n : ℕ} (f : Fin n → Option (Fin n))
    (hinj : ∀ v₁ v₂ u, f v₁ = some u → f v₂ = some u → v₁ = v₂) :
    Equiv.Perm (Fin n) := by
  classical
  let dom : Finset (Fin n) := Finset.univ.filter fun v ↦ (f v).isSome
  let g (v : dom) : Fin n := (f v.val).get (Finset.mem_filter.mp v.property).2
  have hg_inj : Function.Injective g := by
    intro v₁ v₂ h
    apply Subtype.ext
    exact hinj v₁.val v₂.val (g v₁)
      (Option.some_get (Finset.mem_filter.mp v₁.property).2).symm
      (h ▸ (Option.some_get (Finset.mem_filter.mp v₂.property).2).symm)
  let img : Finset (Fin n) := Finset.univ.image g
  let e₁ : {v : Fin n // v ∈ dom} ≃ {u : Fin n // u ∈ img} :=
    Equiv.ofBijective (fun v ↦ ⟨g v, Finset.mem_image_of_mem g (Finset.mem_univ v)⟩)
      ⟨fun v₁ v₂ h ↦ hg_inj (congrArg Subtype.val h), fun ⟨u, hu⟩ ↦ by
        obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hu
        exact ⟨v, rfl⟩⟩
  have hcard : Fintype.card {v : Fin n // v ∉ dom} = Fintype.card {u : Fin n // u ∉ img} := by
    have h1 : img.card = dom.card := by
      rw [Finset.card_image_of_injective _ hg_inj, Finset.card_univ, Fintype.card_coe]
    have h2 : Fintype.card {v : Fin n // v ∉ dom} = (domᶜ : Finset (Fin n)).card := by
      rw [← Fintype.card_coe]
      exact Fintype.card_congr (Equiv.subtypeEquivRight fun _ ↦ Finset.mem_compl.symm)
    have h3 : Fintype.card {u : Fin n // u ∉ img} = (imgᶜ : Finset (Fin n)).card := by
      rw [← Fintype.card_coe]
      exact Fintype.card_congr (Equiv.subtypeEquivRight fun _ ↦ Finset.mem_compl.symm)
    rw [h2, h3, Finset.card_compl, Finset.card_compl, h1]
  let e₂ : {v : Fin n // v ∉ dom} ≃ {u : Fin n // u ∉ img} := Fintype.equivOfCardEq hcard
  exact (Equiv.sumCompl (· ∈ dom)).symm.trans ((Equiv.sumCongr e₁ e₂).trans
    (Equiv.sumCompl (· ∈ img)))

private theorem extendPartialPerm_apply {n : ℕ} (f : Fin n → Option (Fin n))
    (hinj : ∀ v₁ v₂ u, f v₁ = some u → f v₂ = some u → v₁ = v₂)
    {v u : Fin n} (h : f v = some u) :
    extendPartialPerm f hinj v = u := by
  classical
  have hv : v ∈ Finset.univ.filter fun w ↦ (f w).isSome := by
    simp [h]
  unfold extendPartialPerm
  simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_pos hv, Equiv.sumCongr_apply,
    Sum.map_inl, Equiv.sumCompl_apply_inl]
  change (f v).get _ = u
  simp [h]

/-- Residual finiteness of free groups into finite symmetric groups: every nontrivial element of
`FreeGroup B` has nontrivial image under a homomorphism to `Equiv.Perm (Fin n)` for some `n`. -/
theorem FreeGroup.exists_perm_ne_one {B : Type*} {w : FreeGroup B} (hw : w ≠ 1) :
    ∃ (n : ℕ) (ψ : FreeGroup B →* Equiv.Perm (Fin n)), ψ w ≠ 1 := by
  classical
  let L := w.toWord
  have hLne : L ≠ [] := mt FreeGroup.toWord_eq_nil_iff.mp hw
  have hred : FreeGroup.IsReduced L := FreeGroup.isReduced_toWord
  have hpos : 0 < L.length := List.length_pos_of_ne_nil hLne
  let π (b : B) : Equiv.Perm (Fin (L.length + 1)) :=
    extendPartialPerm (partialStep L b) (fun _ _ _ ↦ partialStep_inj hred b)
  let ψ : FreeGroup B →* Equiv.Perm (Fin (L.length + 1)) := FreeGroup.lift π
  have hletter (i : ℕ) (hi : i < L.length) :
      ψ (FreeGroup.mk [L[i]]) ⟨i + 1, Nat.succ_lt_succ hi⟩ =
        ⟨i, Nat.lt_succ_of_lt hi⟩ := by
    rcases hLi : L[i] with ⟨b, s⟩
    cases s
    · have h1 : FreeGroup.mk [(b, false)] = (FreeGroup.of b)⁻¹ := rfl
      rw [h1, map_inv]
      apply (π b).injective
      change (π b) ((π b)⁻¹ ⟨i + 1, Nat.succ_lt_succ hi⟩) =
        (π b) ⟨i, Nat.lt_succ_of_lt hi⟩
      rw [← Equiv.Perm.mul_apply, mul_inv_cancel, Equiv.Perm.one_apply]
      exact (extendPartialPerm_apply _ _ (partialStep_false hi hLi)).symm
    · have h1 : FreeGroup.mk [(b, true)] = FreeGroup.of b := rfl
      rw [h1]
      change (π b) ⟨i + 1, Nat.succ_lt_succ hi⟩ = ⟨i, Nat.lt_succ_of_lt hi⟩
      exact extendPartialPerm_apply _ _ (partialStep_true hred hi hLi)
  have hdrop : ∀ k : ℕ, k ≤ L.length →
      ψ (FreeGroup.mk (L.drop (L.length - k))) ⟨L.length, Nat.lt_succ_self _⟩ =
        ⟨L.length - k, Nat.lt_succ_of_le (Nat.sub_le _ _)⟩ := by
    intro k
    induction k with
    | zero =>
      intro _
      simp only [Nat.sub_zero, List.drop_length]
      change ψ 1 _ = _
      simp
    | succ k ih =>
      intro hk
      have hlt : L.length - (k + 1) < L.length := by omega
      have heq : L.length - (k + 1) + 1 = L.length - k := by omega
      rw [List.drop_eq_getElem_cons hlt]
      have hmul : FreeGroup.mk (L[L.length - (k + 1)] :: L.drop (L.length - (k + 1) + 1)) =
          FreeGroup.mk [L[L.length - (k + 1)]] *
            FreeGroup.mk (L.drop (L.length - (k + 1) + 1)) := rfl
      rw [hmul, map_mul, Equiv.Perm.mul_apply, heq, ih (Nat.le_of_succ_le hk)]
      convert hletter (L.length - (k + 1)) hlt using 2
      exact Fin.ext heq.symm
  refine ⟨L.length + 1, ψ, fun h1 ↦ ?_⟩
  have h0 := hdrop L.length le_rfl
  simp only [Nat.sub_self, List.drop_zero] at h0
  have hwmk : FreeGroup.mk L = w := FreeGroup.mk_toWord
  rw [hwmk, h1, Equiv.Perm.one_apply] at h0
  have hval := congrArg Fin.val h0
  dsimp at hval
  omega

/-- Residual finiteness of free groups: every nontrivial element of `FreeGroup B` survives in a
homomorphism to some finite group. -/
theorem FreeGroup.residuallyFinite {B : Type*} {w : FreeGroup B} (hw : w ≠ 1) :
    ∃ (Q : Type) (_ : Group Q) (_ : Finite Q) (ψ : FreeGroup B →* Q), ψ w ≠ 1 := by
  obtain ⟨n, ψ, hψ⟩ := FreeGroup.exists_perm_ne_one hw
  exact ⟨Equiv.Perm (Fin n), inferInstance, inferInstance, ψ, hψ⟩

/-- Mal'cev's theorem: every finitely generated residually finite group is Hopfian (every
surjective endomorphism is injective). -/
theorem malcev_hopfian {K : Type*} [Group K] [Group.FG K]
    (hrf : ∀ x : K, x ≠ 1 →
      ∃ (Q : Type) (_ : Group Q) (_ : Finite Q) (ψ : K →* Q), ψ x ≠ 1)
    (φ : K →* K) (hφ : Function.Surjective φ) : Function.Injective φ := by
  rw [injective_iff_map_eq_one]
  intro x hx
  by_contra hne
  obtain ⟨Q, _, _, ψ, hψ⟩ := hrf x hne
  obtain ⟨S, hS, hSfin⟩ := Group.fg_iff.mp (inferInstance : Group.FG K)
  have : Finite S := hSfin.to_subtype
  let res : (K →* Q) → (S → Q) := fun f s ↦ f s.val
  have hres_inj : Function.Injective res := by
    intro f g hfg
    have hle : (⊤ : Subgroup K) ≤ f.eqLocus g := by
      rw [← hS, Subgroup.closure_le]
      intro s hs
      exact congrFun hfg ⟨s, hs⟩
    ext y
    exact hle (Subgroup.mem_top y)
  have : Finite (K →* Q) := Finite.of_injective res hres_inj
  let comp : (K →* Q) → (K →* Q) := fun f ↦ f.comp φ
  have hcomp_inj : Function.Injective comp := by
    intro f g hfg
    ext y
    obtain ⟨z, rfl⟩ := hφ y
    exact DFunLike.congr_fun hfg z
  obtain ⟨f, hf⟩ := Finite.surjective_of_injective hcomp_inj ψ
  apply hψ
  rw [← hf, MonoidHom.comp_apply, hx, map_one]

/-- Every finitely generated free group is Hopfian. -/
theorem IsFreeGroup.hopfian {K : Type*} [Group K] [IsFreeGroup K] [Group.FG K]
    (φ : K →* K) (hφ : Function.Surjective φ) : Function.Injective φ := by
  apply malcev_hopfian _ φ hφ
  intro x hx
  let e := IsFreeGroup.toFreeGroup K
  have hxe : e x ≠ 1 := fun h ↦ hx (e.injective (h.trans (map_one e).symm))
  obtain ⟨Q, _, _, ψ, hψ⟩ := FreeGroup.residuallyFinite hxe
  exact ⟨Q, inferInstance, inferInstance, ψ.comp e.toMonoidHom, hψ⟩

end ResidualFiniteness

/-! ### Exact equivalence `PartialLifts G ↔ LocallyFree G` -/

section Characterization

variable {G : Type*} [Group G]

/-- Universal free-group reformulation of `PartialLifts`: a group admits finite partial lifts
through `FreeGroup G` iff every finite subset admits a partial lift through some free group. -/
theorem PartialLifts.iff_exists_freeGroup {G : Type u} [Group G] :
    PartialLifts G ↔
      ∀ S : Finset G, ∃ (F : Type u) (_ : Group F) (_ : IsFreeGroup F)
        (φ : F →* G) (l : G → F),
        (∀ g ∈ S, φ (l g) = g) ∧
        ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S → l (a * b) = l a * l b := by
  constructor
  · intro h S
    obtain ⟨l, hr, hm⟩ := h S
    exact ⟨FreeGroup G, inferInstance, inferInstance, FreeGroup.lift id, l, hr, hm⟩
  · intro h S
    obtain ⟨F, _, _, φ, l, hr, hm⟩ := h S
    let ψ : F →* FreeGroup G :=
      IsFreeGroup.lift fun b : IsFreeGroup.Generators F ↦ FreeGroup.of (φ (IsFreeGroup.of b))
    have hcomp : (FreeGroup.lift id).comp ψ = φ := by
      apply IsFreeGroup.ext_hom
      intro b
      simp [ψ]
    refine ⟨fun g ↦ ψ (l g), fun g hg ↦ ?_, fun a ha b hb hab ↦ ?_⟩
    · rw [← MonoidHom.comp_apply, hcomp, hr g hg]
    · dsimp only
      rw [hm a ha b hb hab, map_mul]

/-- The finite partial-lift property is inherited by arbitrary subgroups. -/
theorem PartialLifts.subgroup (h : PartialLifts G) (H : Subgroup G) : PartialLifts H := by
  classical
  rw [PartialLifts.iff_exists_freeGroup]
  intro S
  obtain ⟨l, hr, hm⟩ := h (S.image Subtype.val)
  let K : Subgroup (FreeGroup G) := Subgroup.closure (Set.range fun s : S ↦ l s.val)
  have hK : K.map (FreeGroup.lift id) ≤ H := by
    rw [Subgroup.map_le_iff_le_comap, Subgroup.closure_le]
    rintro _ ⟨s, rfl⟩
    change FreeGroup.lift id (l s.val) ∈ H
    rw [hr s.val (Finset.mem_image_of_mem Subtype.val s.property)]
    exact s.val.property
  let φ : K →* H :=
    { toFun := fun k ↦ ⟨FreeGroup.lift id k.val, hK ⟨k.val, k.property, rfl⟩⟩
      map_one' := Subtype.ext (map_one _)
      map_mul' := fun _ _ ↦ Subtype.ext (map_mul _ _ _) }
  let l' (x : H) : K :=
    if hx : x ∈ S then ⟨l x.val, Subgroup.subset_closure ⟨⟨x, hx⟩, rfl⟩⟩ else 1
  refine ⟨K, inferInstance, inferInstance, φ, l', fun x hx ↦ ?_, fun a ha b hb hab ↦ ?_⟩
  · apply Subtype.ext
    simp only [φ, l', dite_eq_left hx, MonoidHom.coe_mk, OneHom.coe_mk]
    exact hr x.val (Finset.mem_image_of_mem Subtype.val hx)
  · apply Subtype.ext
    simp only [l', dite_eq_left ha, dite_eq_left hb, dite_eq_left hab, Subgroup.coe_mul]
    exact hm a.val (Finset.mem_image_of_mem Subtype.val ha)
      b.val (Finset.mem_image_of_mem Subtype.val hb)
      (by simpa only [Subgroup.coe_mul] using Finset.mem_image_of_mem Subtype.val hab)

/-- If a free group `H` is a homomorphic image of `FreeGroup T` for a finite type `T`, then
the free basis of `H` is finite of cardinality at most `Fintype.card T`. -/
private theorem free_generators_card_le {T H : Type*} [Fintype T] [Group H] [IsFreeGroup H]
    (q : FreeGroup T →* H) (hq : Function.Surjective q) :
    Finite (IsFreeGroup.Generators H) ∧
      Nat.card (IsFreeGroup.Generators H) ≤ Fintype.card T := by
  classical
  let B := IsFreeGroup.Generators H
  let Q := Equiv.Perm (Fin 2)
  let Φ : (B → Q) → (T → Q) := fun f t ↦ IsFreeGroup.lift f (q (FreeGroup.of t))
  have hΦ : Function.Injective Φ := by
    intro f₁ f₂ h
    have hcomp : (IsFreeGroup.lift f₁).comp q = (IsFreeGroup.lift f₂).comp q := by
      apply FreeGroup.ext_hom
      intro t
      exact congrFun h t
    have heq : IsFreeGroup.lift f₁ = IsFreeGroup.lift f₂ := by
      refine DFunLike.ext _ _ fun y ↦ ?_
      obtain ⟨z, rfl⟩ := hq y
      exact DFunLike.congr_fun hcomp z
    exact IsFreeGroup.lift.injective heq
  have : Finite (B → Q) := Finite.of_injective Φ hΦ
  let sw : Q := Equiv.swap 0 1
  have hsw : sw ≠ 1 := by
    intro h
    have h0 := Equiv.congr_fun h 0
    simp [sw] at h0
  let emb : B → (B → Q) := fun b b' ↦ if b' = b then sw else 1
  have hemb : Function.Injective emb := by
    intro b₁ b₂ h
    by_contra hne
    have := congrFun h b₁
    simp [emb, hne, hsw] at this
  have hBfin : Finite B := Finite.of_injective emb hemb
  let : Fintype B := Fintype.ofFinite B
  have hcard : Fintype.card (B → Q) ≤ Fintype.card (T → Q) :=
    Fintype.card_le_of_injective Φ hΦ
  simp only [Fintype.card_fun] at hcard
  have hQ : Fintype.card Q = 2 := by simp [Q, Fintype.card_perm]
  rw [hQ] at hcard
  refine ⟨hBfin, ?_⟩
  rw [Nat.card_eq_fintype_card]
  exact (Nat.pow_le_pow_iff_right (by omega)).mp hcard

private def wordEval {T G : Type*} [Group G] (f : T → G) : List (T × Bool) → G
  | [] => 1
  | (t, b) :: L => (if b then f t else (f t)⁻¹) * wordEval f L

private theorem wordEval_eq_lift {T G : Type*} [Group G] (f : T → G) (L : List (T × Bool)) :
    wordEval f L = FreeGroup.lift f (FreeGroup.mk L) := by
  induction L with
  | nil =>
    change 1 = FreeGroup.lift f 1
    rw [map_one]
  | cons a L ih =>
    rcases a with ⟨t, b⟩
    have hmul : FreeGroup.mk ((t, b) :: L) = FreeGroup.mk [(t, b)] * FreeGroup.mk L := rfl
    rw [wordEval, hmul, map_mul, ih]
    cases b
    · change (f t)⁻¹ * _ = FreeGroup.lift f (FreeGroup.of t)⁻¹ * _
      rw [map_inv, FreeGroup.lift_apply_of]
    · change f t * _ = FreeGroup.lift f (FreeGroup.of t) * _
      rw [FreeGroup.lift_apply_of]

private noncomputable def wordSuffixes {T G : Type*} [Group G] (f : T → G) :
    List (T × Bool) → Finset G
  | [] => {1}
  | (t, b) :: L => by
    classical
    exact insert (wordEval f ((t, b) :: L)) (wordSuffixes f L)

private theorem wordEval_mem_wordSuffixes {T G : Type*} [Group G] (f : T → G)
    (L : List (T × Bool)) : wordEval f L ∈ wordSuffixes f L := by
  cases L with
  | nil => simp [wordEval, wordSuffixes]
  | cons a L =>
    rcases a with ⟨t, b⟩
    classical
    simp [wordSuffixes]

private theorem wordSuffixes_subset_cons {T G : Type*} [Group G] (f : T → G)
    (a : T × Bool) (L : List (T × Bool)) :
    wordSuffixes f L ⊆ wordSuffixes f (a :: L) := by
  rcases a with ⟨t, b⟩
  classical
  exact Finset.subset_insert _ _

private theorem lift_mk_eq_partialLift {T G : Type*} [Group G] {f : T → G}
    {S : Finset G} {l : G → FreeGroup G}
    (hl1 : l 1 = 1) (hlinv : ∀ t : T, l (f t)⁻¹ = (l (f t))⁻¹)
    (hfS : ∀ t : T, f t ∈ S) (hfinvS : ∀ t : T, (f t)⁻¹ ∈ S)
    (hm : ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S → l (a * b) = l a * l b)
    (L : List (T × Bool)) (hL : wordSuffixes f L ⊆ S) :
    FreeGroup.lift (fun t ↦ l (f t)) (FreeGroup.mk L) = l (wordEval f L) := by
  induction L with
  | nil =>
    change FreeGroup.lift (fun t ↦ l (f t)) 1 = l 1
    rw [map_one, hl1]
  | cons a L ih =>
    rcases a with ⟨t, b⟩
    have hL' : wordSuffixes f L ⊆ S := (wordSuffixes_subset_cons f (t, b) L).trans hL
    have hmul : FreeGroup.mk ((t, b) :: L) = FreeGroup.mk [(t, b)] * FreeGroup.mk L := rfl
    rw [hmul, map_mul, ih hL', wordEval]
    have h1 : (if b then f t else (f t)⁻¹) ∈ S := by
      cases b <;> simp [hfS, hfinvS]
    have h2 : wordEval f L ∈ S := hL' (wordEval_mem_wordSuffixes f L)
    have h12 : (if b then f t else (f t)⁻¹) * wordEval f L ∈ S :=
      hL (wordEval_mem_wordSuffixes f ((t, b) :: L))
    rw [hm _ h1 _ h2 h12]
    cases b
    · change FreeGroup.lift (fun t ↦ l (f t)) (FreeGroup.of t)⁻¹ * _ = l (f t)⁻¹ * _
      rw [map_inv, FreeGroup.lift_apply_of, hlinv]
    · change FreeGroup.lift (fun t ↦ l (f t)) (FreeGroup.of t) * _ = l (f t) * _
      rw [FreeGroup.lift_apply_of]

/-- Any group with the finite partial-lift property is locally free. -/
theorem PartialLifts.locallyFree (h : PartialLifts G) : LocallyFree G := by
  classical
  intro H hHfg
  obtain ⟨S₀, hS₀, hS₀fin⟩ := Group.fg_iff.mp hHfg
  let T : Finset G := hS₀fin.toFinset.image Subtype.val
  have hTH : ∀ t : T, t.val ∈ H := by
    rintro ⟨g, hg⟩
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hg
    exact x.property
  let qH : FreeGroup T →* H := FreeGroup.lift fun t ↦ ⟨t.val, hTH t⟩
  have hqH_surj : Function.Surjective qH := by
    rw [← MonoidHom.range_eq_top, ← top_le_iff, ← hS₀, Subgroup.closure_le]
    intro x hx
    have hxT : x.val ∈ T := Finset.mem_image_of_mem Subtype.val (hS₀fin.mem_toFinset.mpr hx)
    refine ⟨FreeGroup.of ⟨x.val, hxT⟩, ?_⟩
    simp [qH]
  let q : FreeGroup T →* G := H.subtype.comp qH
  have hq_eq : q = FreeGroup.lift Subtype.val := by
    apply FreeGroup.ext_hom
    intro t
    simp [q, qH]
  have hq_ker : q.ker = qH.ker := by
    ext u
    simp [q, MonoidHom.mem_ker]
  let P (r : ℕ) : Prop :=
    ∃ (N : Subgroup (FreeGroup T)) (_ : N.Normal),
      N ≤ q.ker ∧ ∃ (hf : IsFreeGroup (FreeGroup T ⧸ N)),
        @Nat.card (@IsFreeGroup.Generators (FreeGroup T ⧸ N) _ hf) = r
  have hPex : ∃ r, P r := by
    have hbot : IsFreeGroup (FreeGroup T ⧸ (⊥ : Subgroup (FreeGroup T))) :=
      IsFreeGroup.ofMulEquiv (QuotientGroup.quotientBot (G := FreeGroup T)).symm
    exact ⟨@Nat.card (@IsFreeGroup.Generators _ _ hbot), ⊥, inferInstance, bot_le, hbot, rfl⟩
  let r₀ := Nat.find hPex
  obtain ⟨N₀, hN₀_norm, hN₀_le, hN₀_free, hr₀⟩ := Nat.find_spec hPex
  have : N₀.Normal := hN₀_norm
  have : IsFreeGroup (FreeGroup T ⧸ N₀) := hN₀_free
  let H₀ := FreeGroup T ⧸ N₀
  let α₀ : FreeGroup T →* H₀ := QuotientGroup.mk' N₀
  have hα₀_surj : Function.Surjective α₀ := QuotientGroup.mk'_surjective N₀
  -- Step 2: `N₀` is the normal closure of a finite set `E₀`.
  choose pre hpre using fun b : IsFreeGroup.Generators H₀ ↦ hα₀_surj (IsFreeGroup.of b)
  let sec : H₀ →* FreeGroup T := IsFreeGroup.lift pre
  have hασ : α₀.comp sec = MonoidHom.id H₀ := by
    apply IsFreeGroup.ext_hom
    intro b
    simp [sec, hpre]
  let E₀ : Finset (FreeGroup T) :=
    Finset.univ.image fun t : T ↦ FreeGroup.of t * (sec (α₀ (FreeGroup.of t)))⁻¹
  have hE₀_sub : (E₀ : Set (FreeGroup T)) ⊆ N₀ := by
    rintro u hu
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hu)
    have h1 : α₀ (FreeGroup.of t * (sec (α₀ (FreeGroup.of t)))⁻¹) = 1 := by
      rw [map_mul, map_inv, ← MonoidHom.comp_apply, hασ, MonoidHom.id_apply, mul_inv_cancel]
    exact (QuotientGroup.eq_one_iff _).mp h1
  have hN₀_eq : N₀ = Subgroup.normalClosure (E₀ : Set (FreeGroup T)) := by
    apply le_antisymm
    · let K := Subgroup.normalClosure (E₀ : Set (FreeGroup T))
      let p := QuotientGroup.mk' K
      have hp : p = (p.comp sec).comp α₀ := by
        apply FreeGroup.ext_hom
        intro t
        have ht : FreeGroup.of t * (sec (α₀ (FreeGroup.of t)))⁻¹ ∈ K :=
          Subgroup.subset_normalClosure
            (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ (Finset.mem_univ t)))
        have hp1 : p (FreeGroup.of t * (sec (α₀ (FreeGroup.of t)))⁻¹) = 1 :=
          (QuotientGroup.eq_one_iff _).mpr ht
        rw [map_mul, map_inv, mul_inv_eq_one] at hp1
        exact hp1
      intro u hu
      have hαu : α₀ u = 1 := (QuotientGroup.eq_one_iff _).mpr hu
      have hpu : p u = 1 := by
        rw [hp, MonoidHom.comp_apply, MonoidHom.comp_apply, hαu, map_one, map_one]
      exact (QuotientGroup.eq_one_iff _).mp hpu
    · exact Subgroup.normalClosure_le_normal hE₀_sub
  -- Step 3 & 4: Show `N₀ = q.ker` by contradiction using `PartialLifts` and Hopfianity.
  have hN₀_top : N₀ = q.ker := by
    by_contra hne
    have hlt : N₀ < q.ker := lt_of_le_of_ne hN₀_le hne
    obtain ⟨w, hw_ker, hw_not⟩ := exists_mem_notMem_of_lt hlt
    let R₁ : Finset (FreeGroup T) := insert w E₀
    have hR₁_ker : ∀ u ∈ R₁, q u = 1 := by
      intro u hu
      rcases Finset.mem_insert.mp hu with rfl | huE
      · exact hw_ker
      · exact hN₀_le (hE₀_sub (Finset.mem_coe.mpr huE))
    let S : Finset G :=
      insert 1 ((T ∪ T.image (·⁻¹)) ∪
        R₁.biUnion fun u ↦ wordSuffixes (Subtype.val : T → G) u.toWord)
    obtain ⟨l, hl, hm⟩ := h S
    have h1S : (1 : G) ∈ S := Finset.mem_insert_self 1 _
    have htS : ∀ t : T, t.val ∈ S := fun t ↦
      Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_union_left _ t.property))
    have htinvS : ∀ t : T, t.val⁻¹ ∈ S := fun t ↦
      Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_union_right _ (Finset.mem_image_of_mem _ t.property)))
    have hl1 : l 1 = 1 := by
      apply mul_left_cancel (a := l 1)
      rw [← hm 1 h1S 1 h1S (by simpa using h1S), one_mul, mul_one]
    have hlinv : ∀ t : T, l t.val⁻¹ = (l t.val)⁻¹ := fun t ↦
      eq_inv_of_mul_eq_one_right (by
        rw [← hm t.val (htS t) t.val⁻¹ (htinvS t) (by simpa using h1S), mul_inv_cancel, hl1])
    let α : FreeGroup T →* FreeGroup G := FreeGroup.lift fun t ↦ l t.val
    have hπα : (FreeGroup.lift id).comp α = q := by
      rw [hq_eq]
      apply FreeGroup.ext_hom
      intro t
      simpa [α] using hl t.val (htS t)
    let N₁ := α.ker
    have hN₁_le : N₁ ≤ q.ker := by
      intro u hu
      rw [MonoidHom.mem_ker, ← hπα, MonoidHom.comp_apply, MonoidHom.mem_ker.mp hu, map_one]
    have hR₁_N₁ : ∀ u ∈ R₁, u ∈ N₁ := by
      intro u hu
      rw [MonoidHom.mem_ker]
      have hsub : wordSuffixes (Subtype.val : T → G) u.toWord ⊆ S :=
        (Finset.subset_biUnion_of_mem
          (fun u : FreeGroup T ↦ wordSuffixes (Subtype.val : T → G) u.toWord) hu).trans
          ((Finset.subset_union_right).trans (Finset.subset_insert 1 _))
      have hev := lift_mk_eq_partialLift hl1 hlinv htS htinvS hm u.toWord hsub
      rw [FreeGroup.mk_toWord] at hev
      change α u = 1
      rw [show α u = l (wordEval Subtype.val u.toWord) from hev, wordEval_eq_lift,
        FreeGroup.mk_toWord, ← hq_eq, hR₁_ker u hu, hl1]
    have hN₀_le_N₁ : N₀ ≤ N₁ := by
      rw [hN₀_eq]
      exact Subgroup.normalClosure_le_normal fun u hu ↦
        hR₁_N₁ u (Finset.mem_insert_of_mem (Finset.mem_coe.mp hu))
    have hw_N₁ : w ∈ N₁ := hR₁_N₁ w (Finset.mem_insert_self w E₀)
    let H₁ := FreeGroup T ⧸ N₁
    have hN₁_free : IsFreeGroup H₁ :=
      IsFreeGroup.ofMulEquiv (QuotientGroup.quotientKerEquivRange α).symm
    have : IsFreeGroup H₁ := hN₁_free
    let β : H₀ →* H₁ :=
      QuotientGroup.map N₀ N₁ (MonoidHom.id _) (by simpa using hN₀_le_N₁)
    have hβ_surj : Function.Surjective β := by
      intro y
      obtain ⟨u, rfl⟩ := QuotientGroup.mk_surjective y
      exact ⟨QuotientGroup.mk u, rfl⟩
    have hβ_not_inj : ¬ Function.Injective β := by
      intro hinj
      have h1 : β (QuotientGroup.mk w) = β 1 := by
        change QuotientGroup.mk w = (1 : H₁)
        exact (QuotientGroup.eq_one_iff w).mpr hw_N₁
      have h2 := hinj h1
      exact hw_not ((QuotientGroup.eq_one_iff w).mp h2)
    have hB₀_fin : Finite (IsFreeGroup.Generators H₀) :=
      (free_generators_card_le α₀ hα₀_surj).1
    let : Fintype (IsFreeGroup.Generators H₀) := Fintype.ofFinite _
    have hrank_le : Nat.card (IsFreeGroup.Generators H₁) ≤
        Nat.card (IsFreeGroup.Generators H₀) := by
      have hcomp_surj : Function.Surjective (β.comp (IsFreeGroup.mulEquiv H₀).toMonoidHom) :=
        hβ_surj.comp (IsFreeGroup.mulEquiv H₀).surjective
      have hle := (free_generators_card_le _ hcomp_surj).2
      rwa [← Nat.card_eq_fintype_card] at hle
    have hrank_ge : Nat.card (IsFreeGroup.Generators H₀) ≤
        Nat.card (IsFreeGroup.Generators H₁) := by
      rw [hr₀]
      exact Nat.find_min' hPex ⟨N₁, inferInstance, hN₁_le, hN₁_free, rfl⟩
    have hrank_eq : Nat.card (IsFreeGroup.Generators H₁) =
        Nat.card (IsFreeGroup.Generators H₀) := le_antisymm hrank_le hrank_ge
    have hB₁_fin : Finite (IsFreeGroup.Generators H₁) :=
      (free_generators_card_le (QuotientGroup.mk' N₁) (QuotientGroup.mk'_surjective N₁)).1
    let : Fintype (IsFreeGroup.Generators H₁) := Fintype.ofFinite _
    have hcard_eq : Fintype.card (IsFreeGroup.Generators H₁) =
        Fintype.card (IsFreeGroup.Generators H₀) := by
      simpa only [Nat.card_eq_fintype_card] using hrank_eq
    let ι : H₁ ≃* H₀ :=
      (IsFreeGroup.toFreeGroup H₁).trans
        ((FreeGroup.freeGroupCongr (Fintype.equivOfCardEq hcard_eq)).trans
          (IsFreeGroup.mulEquiv H₀))
    let φ : H₀ →* H₀ := ι.toMonoidHom.comp β
    have hφ_surj : Function.Surjective φ := ι.surjective.comp hβ_surj
    have hφ_inj : Function.Injective φ := IsFreeGroup.hopfian φ hφ_surj
    exact hβ_not_inj (Function.Injective.of_comp (f := ι) hφ_inj)
  have heq : H₀ ≃* H :=
    (QuotientGroup.quotientMulEquivOfEq (hN₀_top.trans hq_ker)).trans
      (QuotientGroup.quotientKerEquivOfSurjective qH hqH_surj)
  exact IsFreeGroup.ofMulEquiv heq

/-- Every locally free group satisfies `PartialLifts`. -/
theorem LocallyFree.partialLifts (h : LocallyFree G) : PartialLifts G := by
  classical
  intro S
  let H : Subgroup G := Subgroup.closure (S : Set G)
  have hHfg : Group.FG H := by
    refine Group.fg_of_surjective (f := FreeGroup.lift fun s : S ↦
      (⟨s.val, Subgroup.subset_closure s.property⟩ : H)) ?_
    rintro ⟨x, hx⟩
    induction hx using Subgroup.closure_induction with
    | mem y hy => exact ⟨FreeGroup.of ⟨y, hy⟩, by simp⟩
    | one => exact ⟨1, map_one _⟩
    | mul a b _ _ iha ihb =>
      obtain ⟨ua, ha⟩ := iha
      obtain ⟨ub, hb⟩ := ihb
      exact ⟨ua * ub, by simp [ha, hb]⟩
    | inv a _ iha =>
      obtain ⟨ua, ha⟩ := iha
      exact ⟨ua⁻¹, by simp [ha]; rfl⟩
  have : IsFreeGroup H := h H hHfg
  let ψ : H →* FreeGroup G :=
    IsFreeGroup.lift fun b : IsFreeGroup.Generators H ↦
      FreeGroup.of ((IsFreeGroup.of b : H) : G)
  have hcomp : (FreeGroup.lift id).comp ψ = H.subtype := by
    apply IsFreeGroup.ext_hom
    intro b
    simp [ψ]
  let l (g : G) : FreeGroup G := if hg : g ∈ H then ψ ⟨g, hg⟩ else 1
  refine ⟨l, fun g hg ↦ ?_, fun a ha b hb hab ↦ ?_⟩
  · have hgH : g ∈ H := Subgroup.subset_closure hg
    simp only [l, dite_eq_left hgH]
    exact DFunLike.congr_fun hcomp ⟨g, hgH⟩
  · have haH : a ∈ H := Subgroup.subset_closure ha
    have hbH : b ∈ H := Subgroup.subset_closure hb
    have habH : a * b ∈ H := Subgroup.subset_closure hab
    simp only [l, dite_eq_left haH, dite_eq_left hbH, dite_eq_left habH]
    exact map_mul ψ ⟨a, haH⟩ ⟨b, hbH⟩

/-- **Main algebraic characterization:** a group satisfies `PartialLifts` if and only if it is
locally free. -/
theorem partialLifts_iff_locallyFree : PartialLifts G ↔ LocallyFree G :=
  ⟨PartialLifts.locallyFree, LocallyFree.partialLifts⟩

/-- A finitely generated locally free group is a free group. -/
theorem LocallyFree.isFreeGroup_of_fg [Group.FG G] (h : LocallyFree G) : IsFreeGroup G := by
  have : Group.FG (⊤ : Subgroup G) := Group.fg_def.mp inferInstance
  have : IsFreeGroup (⊤ : Subgroup G) := h ⊤ inferInstance
  exact IsFreeGroup.ofMulEquiv Subgroup.topEquiv

/-- A finitely generated group admitting finite partial lifts is a free group. -/
theorem PartialLifts.isFreeGroup_of_fg [Group.FG G] (h : PartialLifts G) : IsFreeGroup G :=
  h.locallyFree.isFreeGroup_of_fg

/-- A group satisfies `PartialLifts` if and only if every homomorphism from a finitely presented
group into `G` lifts along `FreeGroup.lift id : FreeGroup G →* G`. -/
theorem partialLifts_iff_fpLifting :
    PartialLifts G ↔
      ∀ (α : Type) [Finite α] (R : Set (FreeGroup α)), R.Finite →
        ∀ f : (FreeGroup α ⧸ Subgroup.normalClosure R) →* G,
          ∃ g : (FreeGroup α ⧸ Subgroup.normalClosure R) →* FreeGroup G,
            (FreeGroup.lift id).comp g = f := by
  classical
  constructor
  · intro h α _ R _ f
    have : Group.FG (FreeGroup α ⧸ Subgroup.normalClosure R) := inferInstance
    have : Group.FG f.range := Group.fg_of_surjective f.rangeRestrict_surjective
    have : IsFreeGroup f.range := h.locallyFree f.range inferInstance
    let s : f.range →* FreeGroup G :=
      IsFreeGroup.lift fun b : IsFreeGroup.Generators f.range ↦
        FreeGroup.of ((IsFreeGroup.of b : f.range) : G)
    have hcomp : (FreeGroup.lift id).comp s = f.range.subtype := by
      apply IsFreeGroup.ext_hom
      intro b
      simp [s]
    refine ⟨s.comp f.rangeRestrict, DFunLike.ext _ _ fun x ↦ ?_⟩
    change (FreeGroup.lift id) (s (f.rangeRestrict x)) = f x
    rw [← MonoidHom.comp_apply, hcomp]
    rfl
  · intro hfp S
    let e : Fin S.card ≃ S := (Fintype.equivFinOfCardEq (Fintype.card_coe S)).symm
    let R : Set (FreeGroup (Fin S.card)) :=
      {u | ∃ (a b c : Fin S.card), (e a : G) * (e b : G) = (e c : G) ∧
        u = (FreeGroup.of c)⁻¹ * (FreeGroup.of a * FreeGroup.of b)}
    have hRfin : R.Finite := by
      let f3 : Fin S.card × Fin S.card × Fin S.card → FreeGroup (Fin S.card) :=
        fun p ↦ (FreeGroup.of p.2.2)⁻¹ * (FreeGroup.of p.1 * FreeGroup.of p.2.1)
      refine (Set.finite_range f3).subset ?_
      rintro u ⟨a, b, c, -, rfl⟩
      exact ⟨(a, b, c), rfl⟩
    let φ : FreeGroup (Fin S.card) →* G := FreeGroup.lift fun i ↦ (e i : G)
    have hRker : Subgroup.normalClosure R ≤ φ.ker := by
      refine Subgroup.normalClosure_le_normal ?_
      rintro u ⟨a, b, c, habc, rfl⟩
      simp [φ, MonoidHom.mem_ker, habc]
    let f : (FreeGroup (Fin S.card) ⧸ Subgroup.normalClosure R) →* G :=
      QuotientGroup.lift (Subgroup.normalClosure R) φ hRker
    obtain ⟨g, hg⟩ := hfp (Fin S.card) R hRfin f
    let l (x : G) : FreeGroup G :=
      if hx : x ∈ S then g (QuotientGroup.mk (FreeGroup.of (e.symm ⟨x, hx⟩))) else 1
    refine ⟨l, fun x hx ↦ ?_, fun a ha b hb hab ↦ ?_⟩
    · simp only [l, dite_eq_left hx]
      rw [← MonoidHom.comp_apply, hg]
      change φ (FreeGroup.of (e.symm ⟨x, hx⟩)) = x
      simp [φ]
    · simp only [l, dite_eq_left ha, dite_eq_left hb, dite_eq_left hab, ← map_mul]
      congr 1
      rw [← QuotientGroup.mk_mul, QuotientGroup.eq]
      exact Subgroup.subset_normalClosure
        ⟨e.symm ⟨a, ha⟩, e.symm ⟨b, hb⟩, e.symm ⟨a * b, hab⟩, by simp, rfl⟩

/-- Every finitely generated abelian subgroup of a group with `PartialLifts` is cyclic. -/
theorem PartialLifts.locallyCyclic_of_comm (h : PartialLifts G)
    (H : Subgroup G) [Group.FG H] [IsMulCommutative H] : IsCyclic H := by
  have : IsFreeGroup H := h.locallyFree H inferInstance
  exact IsFreeGroup.isCyclic_iff_isMulCommutative.mpr inferInstance

/-- `ℤ × ℤ` (in multiplicative form) is not cyclic. -/
private theorem not_isCyclic_prod_int : ¬ IsCyclic (Multiplicative ℤ × Multiplicative ℤ) := by
  rintro ⟨⟨g, hg⟩⟩
  obtain ⟨m, hm⟩ := hg (Multiplicative.ofAdd (1 : ℤ), 1)
  obtain ⟨n, hn⟩ := hg (1, Multiplicative.ofAdd (1 : ℤ))
  have hm1 : m * Multiplicative.toAdd g.1 = 1 := by
    have := congrArg (fun p : Multiplicative ℤ × Multiplicative ℤ ↦
      Multiplicative.toAdd p.1) hm
    simpa [zsmul_eq_mul] using this
  have hm2 : m * Multiplicative.toAdd g.2 = 0 := by
    have := congrArg (fun p : Multiplicative ℤ × Multiplicative ℤ ↦
      Multiplicative.toAdd p.2) hm
    simpa [zsmul_eq_mul] using this
  have hn1 : n * Multiplicative.toAdd g.1 = 0 := by
    have := congrArg (fun p : Multiplicative ℤ × Multiplicative ℤ ↦
      Multiplicative.toAdd p.1) hn
    simpa [zsmul_eq_mul] using this
  have hn2 : n * Multiplicative.toAdd g.2 = 1 := by
    have := congrArg (fun p : Multiplicative ℤ × Multiplicative ℤ ↦
      Multiplicative.toAdd p.2) hn
    simpa [zsmul_eq_mul] using this
  have hm0 : m ≠ 0 := by intro h0; simp [h0] at hm1
  have hn0 : n ≠ 0 := by intro h0; simp [h0] at hn2
  have hg2 : Multiplicative.toAdd g.2 = 0 := (mul_eq_zero.mp hm2).resolve_left hm0
  simp [hg2] at hn2

/-- The free abelian group `ℤ × ℤ` does not satisfy `PartialLifts`. -/
theorem not_partialLifts_prod_int : ¬ PartialLifts (Multiplicative ℤ × Multiplicative ℤ) := by
  intro h
  have : Group.FG (Multiplicative ℤ × Multiplicative ℤ) := by
    rw [Group.fg_iff]
    refine ⟨{(Multiplicative.ofAdd 1, 1), (1, Multiplicative.ofAdd 1)}, ?_, by simp⟩
    rw [eq_top_iff]
    rintro ⟨a, b⟩ _
    have h1 : (Multiplicative.ofAdd (1 : ℤ), (1 : Multiplicative ℤ)) ∈
        Subgroup.closure ({(Multiplicative.ofAdd 1, 1), (1, Multiplicative.ofAdd 1)} :
          Set (Multiplicative ℤ × Multiplicative ℤ)) :=
      Subgroup.subset_closure (by simp)
    have h2 : ((1 : Multiplicative ℤ), Multiplicative.ofAdd (1 : ℤ)) ∈
        Subgroup.closure ({(Multiplicative.ofAdd 1, 1), (1, Multiplicative.ofAdd 1)} :
          Set (Multiplicative ℤ × Multiplicative ℤ)) :=
      Subgroup.subset_closure (by simp)
    have hmul := Subgroup.mul_mem _ (Subgroup.zpow_mem _ h1 (Multiplicative.toAdd a))
      (Subgroup.zpow_mem _ h2 (Multiplicative.toAdd b))
    convert hmul using 1
    ext <;> simp
  have : IsFreeGroup (Multiplicative ℤ × Multiplicative ℤ) := h.isFreeGroup_of_fg
  exact not_isCyclic_prod_int (IsFreeGroup.isCyclic_iff_isMulCommutative.mpr inferInstance)

/-- No group satisfying `PartialLifts` can be isomorphic to `ℤ × ℤ`. -/
theorem PartialLifts.not_mulEquiv_prod_int (h : PartialLifts G) :
    IsEmpty (G ≃* Multiplicative ℤ × Multiplicative ℤ) := by
  refine ⟨fun e ↦ not_partialLifts_prod_int ?_⟩
  rw [partialLifts_iff_locallyFree] at h ⊢
  intro H hHfg
  let H' : Subgroup G := H.comap e.toMonoidHom
  let eH : H' ≃* H :=
    { toFun := fun x ↦ ⟨e x.val, x.property⟩
      invFun := fun y ↦ ⟨e.symm y.val, by simp [H']⟩
      left_inv := fun x ↦ Subtype.ext (e.symm_apply_apply x.val)
      right_inv := fun y ↦ Subtype.ext (e.apply_symm_apply y.val)
      map_mul' := fun x y ↦ Subtype.ext (map_mul e x.val y.val) }
  have : Group.FG H' := Group.fg_of_surjective (f := eH.symm.toMonoidHom) eH.symm.surjective
  have : IsFreeGroup H' := h H' inferInstance
  exact IsFreeGroup.ofMulEquiv eH

/-- No group satisfying `PartialLifts` admits an injective homomorphism from `ℤ × ℤ`. -/
theorem PartialLifts.no_int_prod_subgroup (h : PartialLifts G)
    (f : Multiplicative ℤ × Multiplicative ℤ →* G) : ¬ Function.Injective f := by
  intro hfinj
  have hsub : PartialLifts f.range := h.subgroup f.range
  let e : f.range ≃* Multiplicative ℤ × Multiplicative ℤ :=
    (MulEquiv.ofBijective f.rangeRestrict ⟨fun a b hab ↦ hfinj (congrArg Subtype.val hab),
      f.rangeRestrict_surjective⟩).symm
  exact (hsub.not_mulEquiv_prod_int).false e

end Characterization

/-! ## Section 2: Local freeness of fundamental groups in dimension one -/

section TopologicalLocalFreeness

variable {X : Type*} [TopologicalSpace X]

/-- Every fundamental group of a space with `LiftedGroups X` is locally free. -/
theorem LiftedGroups.locallyFree_fundamental (h : LiftedGroups X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (h x).locallyFree

/-- Any finitely generated fundamental group of a space with `LiftedGroups X` is free. -/
theorem LiftedGroups.isFreeGroup_fundamental_of_fg (h : LiftedGroups X) (x : X)
    [Group.FG (FundamentalGroup X x)] : IsFreeGroup (FundamentalGroup X x) :=
  (h x).isFreeGroup_of_fg

/-- In an `R₀` space of covering dimension at most `1` with local control of parallel paths,
every fundamental group is locally free. -/
theorem locallyFree_fundamental_of_dimAtMostOne_r0 [DimAtMostOneSpace X] [R0Space X]
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (LiftedGroups.of_r0 hs).locallyFree_fundamental x

/-- In a space of covering dimension at most `1` with local control of parallel paths, compact
point closures, and compactness of closed countably compact subsets, every fundamental group is
locally free. -/
theorem locallyFree_fundamental_of_dimAtMostOne_compactPoints [DimAtMostOneSpace X]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hc : ∀ {H : Set X}, IsClosed H → IsCountablyCompact H → IsCompact H)
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (LiftedGroups.of_compact_points hp hc hs).locallyFree_fundamental x

/-- In a countably metacompact meta-Lindelöf space of covering dimension at most `1` with local
control of parallel paths, every fundamental group is locally free. -/
theorem locallyFree_fundamental_of_dimAtMostOne_meta [DimAtMostOneSpace X]
    [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (LiftedGroups.of_meta hs).locallyFree_fundamental x

/-- In a submetacompact space of covering dimension at most `1` with local control of parallel
paths, every fundamental group is locally free. -/
theorem locallyFree_fundamental_of_dimAtMostOne_submeta [DimAtMostOneSpace X]
    [SubmetacompactSpace X] (hs : CWComplexes.SemilocallySimple X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (LiftedGroups.of_submeta hs).locallyFree_fundamental x

/-- In a van Douwen D-space of covering dimension at most `1` with local control of parallel
paths, every fundamental group is locally free. -/
theorem locallyFree_fundamental_of_dimAtMostOne_dSpace [DimAtMostOneSpace X]
    (hd : VanDouwenDSpace X) (hs : CWComplexes.SemilocallySimple X) (x : X) :
    LocallyFree (FundamentalGroup X x) :=
  (LiftedGroups.of_kernel hd hs).locallyFree_fundamental x

end TopologicalLocalFreeness

/-! ## Section 3: Global freeness from global order-two open refinements -/

section GlobalFreeness

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

private theorem increment_eq {G : Type*} [Group G] {a b c d : G} (h : a⁻¹ * b = c⁻¹ * d) :
    (FreeGroup.of (c * a⁻¹) * FreeGroup.of a)⁻¹ *
      (FreeGroup.of (d * b⁻¹) * FreeGroup.of b) =
      (FreeGroup.of a)⁻¹ * FreeGroup.of b := by
  have he : d * b⁻¹ = c * a⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul.mp h.symm, ← mul_assoc c, mul_inv_cancel_right]
  rw [he, mul_inv_rev, mul_assoc, inv_mul_cancel_left]

omit [TopologicalSpace X] in
/-- Generalization of `FreeCharts.liftCharts` to an arbitrary index type `ι` of multiplicity at
most two at every point. -/
private theorem liftCharts_of_order_two {G ι : Type*} [Group G]
    (U : ι → Set X) (g : ι → X → G)
    (ho : ∀ x i j k, x ∈ U i → x ∈ U j → x ∈ U k → i = j ∨ i = k ∨ j = k) :
    ∃ k : ι → X → FreeGroup G,
      (∀ i x, x ∈ U i → FreeGroup.lift id (k i x) = g i x) ∧
      ∀ i j x y, x ∈ U i → x ∈ U j → y ∈ U i → y ∈ U j →
        (g i y)⁻¹ * g i x = (g j y)⁻¹ * g j x →
        (k i y)⁻¹ * k i x = (k j y)⁻¹ * k j x := by
  classical
  rcases isEmpty_or_nonempty ι with he | he
  · exact ⟨isEmptyElim, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i⟩
  let pick (s : Set ι) := if h : s.Nonempty then h.choose else Classical.arbitrary ι
  have hp (s : Set ι) (h : s.Nonempty) : pick s ∈ s := by
    rw [show pick s = h.choose from dite_eq_left h]
    exact h.choose_spec
  let a (x : X) := pick {i | x ∈ U i}
  let k (i : ι) (x : X) :=
    FreeGroup.of (g i x * (g (a x) x)⁻¹) * FreeGroup.of (g (a x) x)
  refine ⟨k, fun i x _ ↦ ?_, ?_⟩
  · simp [k]
  intro i j x y hix hjx hiy hjy h
  by_cases hij : i = j
  · rw [hij]
  have pair {z : X} (hi : z ∈ U i) (hj : z ∈ U j) : a z = pick {i, j} := by
    apply congrArg pick
    ext r
    constructor
    · intro hr
      rcases ho z i j r hi hj hr with h' | rfl | rfl
      · exact (hij h').elim
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact hi
      · exact hj
  dsimp only [k]
  rw [pair hix hjx, pair hiy hjy]
  rcases mem_insert_iff.mp (hp {i, j} (insert_nonempty ..)) with h' | h'
  · rw [h']
    exact (increment_eq rfl).trans (increment_eq h).symm
  · rw [mem_singleton_iff.mp h']
    exact (increment_eq h.symm).trans (increment_eq rfl).symm

private theorem same_endpoint_global {G ι : Type*} [Group G]
    {U : ι → Set X} {k : ι → X → G}
    {x y : X} (ho : ∀ i, IsOpen (U i))
    (ha : ∀ r : I → X, Continuous r → FreeCharts.Agree U k r)
    {p q : Path x y} (H : Path.Homotopy p q) (hu : ∀ z, ∃ i, H z ∈ U i)
    {D E : I → G} (hd : FreeCharts.Develops U k p D) (he : FreeCharts.Develops U k q E)
    (hz : D 0 = 1) (he0 : E 0 = 1) : D 1 = E 1 := by
  choose R hr hdr using fun s ↦ FreeCharts.exists_development ho (H.eval s).continuous
    (fun t ↦ hu (s, t)) (ha _ (H.eval s).continuous)
  have hc (t : I) : Continuous (fun s ↦ H (s, t)) :=
    H.continuous.comp (continuous_id.prodMk continuous_const)
  choose C _ hdc using fun t ↦ FreeCharts.exists_development ho (hc t)
    (fun s ↦ hu (s, t)) (ha _ (hc t))
  have heq := FreeCharts.square ho H H.continuous (fun s t ↦ hu (s, t))
    (fun s ↦ (H.source s).trans (H.source 0).symm)
    (fun s ↦ (H.target s).trans (H.target 0).symm) R hdr hr C hdc
  have row (s : I) (a : I → G) (hd' : FreeCharts.Develops U k (H.eval s) a) (ha' : a 0 = 1) :
      a 1 = R s 1 :=
    FreeCharts.endpoint ho (H.eval s).continuous (fun t ↦ hu (s, t)) hd' (hdr s)
      (ha'.trans (hr s).symm)
  exact (row 0 D (by rwa [H.eval_zero]) hz).trans
    (heq.trans (row 1 E (by rwa [H.eval_one]) he0).symm)

private theorem subpath_mem_global {x y : X} (p : Path x y) {a b : I} (hab : a ≤ b) {V : Set X}
    (h : ∀ t ∈ Icc a b, p t ∈ V) : ∀ t, p.subpath a b t ∈ V := by
  rw [← range_subset_iff, Path.range_subpath_of_le _ _ _ hab]
  exact image_subset_iff.mpr h

private theorem cast_value_global {G : Type*} (v : ∀ {a b : X}, Path a b → G)
    {x y x' y' : X} (p : Path x y) (hx : x' = x) (hy : y' = y) :
    v (p.cast hx hy) = v p := by
  subst x' y'
  rfl

private theorem project_global {G ι : Type*} [Group G] {U : ι → Set X}
    {g : ι → X → G} {k : ι → X → FreeGroup G} {x y : X}
    (v : ∀ {a b : X}, Path a b → G)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q)
    (ho : ∀ i, IsOpen (U i))
    (hg : ∀ i {a b : X} (p : Path a b), (∀ t, p t ∈ U i) → (g i b)⁻¹ * g i a = v p)
    (hk : ∀ i z, z ∈ U i → FreeGroup.lift id (k i z) = g i z)
    (p : Path x y) (hp : ∀ t, ∃ i, p t ∈ U i)
    {D : I → FreeGroup G} (hd : FreeCharts.Develops U k p D) (hz : D 0 = 1) :
    FreeGroup.lift id (D 1) = v p := by
  have h₁ : FreeCharts.Develops U g p (fun s ↦ FreeGroup.lift id (D s)) := by
    intro i a b hab h
    dsimp only
    rw [hd i a b hab h, map_mul, map_mul, map_inv, hk i _ (h _ (right_mem_Icc.mpr hab)),
      hk i _ (h _ (left_mem_Icc.mpr hab))]
  have h₂ : FreeCharts.Develops U g p (fun s ↦ v (p.subpath 0 s)) := by
    intro i a b hab h
    rw [hg i _ (subpath_mem_global p hab h), ← ht]
    exact (hh _ _ (Path.Homotopic.subpath_trans_subpath p 0 a b)).symm
  have h₀ : FreeGroup.lift id (D 0) = v (p.subpath 0 0) := by
    obtain ⟨i, hi⟩ := hp 0
    rw [hz, map_one, Path.subpath_self, ← hg i _ (fun _ ↦ hi), inv_mul_cancel]
  have h := FreeCharts.endpoint ho p.continuous hp h₁ h₂ h₀
  rwa [Path.subpath_zero_one, cast_value_global v] at h

/-- **Global freeness from global order-two refinements:** if `X` has local control of parallel
paths and every open neighbourhood assignment admits a global open refinement of order at most
two covering all of `X`, then `FundamentalGroup X x` is a free group for every `x : X`. -/
theorem isFreeGroup_fundamental_of_global_orderTwo {X : Type u} [TopologicalSpace X]
    (hs : CWComplexes.SemilocallySimple X)
    (href : ∀ (W : X → Set X), (∀ z, IsOpen (W z)) → (∀ z, z ∈ W z) →
      ∃ (ι : Type u) (U : ι → Set X) (r : ι → X),
        (∀ i, IsOpen (U i)) ∧ (∀ i, U i ⊆ W (r i)) ∧ (∀ z, ∃ i, z ∈ U i) ∧
        ∀ z i j k, z ∈ U i → z ∈ U j → z ∈ U k → i = j ∨ i = k ∨ j = k)
    (x : X) : IsFreeGroup (FundamentalGroup X x) := by
  classical
  obtain ⟨W, g, v, ho, hw, hg, ht, hl, -, hh⟩ := FreeCharts.routes x hs
  obtain ⟨ι, U, r, hu, hr, hcov, hord⟩ := href W ho hw
  have hv (i : ι) {a b : X} (q : Path a b) (hq : ∀ t, q t ∈ U i) :
      (g (r i) b)⁻¹ * g (r i) a = v q := hg _ _ fun t ↦ hr i (hq t)
  obtain ⟨k, hk, hinc⟩ := liftCharts_of_order_two U (g ∘ r) hord
  have ha (q : I → X) (hq : Continuous q) : FreeCharts.Agree U k q := by
    let γ : Path (q 0) (q 1) := ⟨⟨q, hq⟩, rfl, rfl⟩
    intro i j a b hab hi hj
    refine hinc i j _ _ (hi _ (left_mem_Icc.mpr hab)) (hj _ (left_mem_Icc.mpr hab))
      (hi _ (right_mem_Icc.mpr hab)) (hj _ (right_mem_Icc.mpr hab)) ?_
    exact (hv i _ (subpath_mem_global γ hab hi)).trans (hv j _ (subpath_mem_global γ hab hj)).symm
  choose p hp using fun a : FundamentalGroup X x ↦
    Path.Homotopic.Quotient.mk_surjective a.toPath
  have hrel (a b : FundamentalGroup X x) : (p (a * b)).Homotopic ((p b).trans (p a)) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [hp, Path.Homotopic.Quotient.mk_trans, hp, hp]
    rfl
  choose D hz hd using fun a : FundamentalGroup X x ↦
    FreeCharts.exists_development hu (p a).continuous (fun t ↦ hcov (p a t))
      (ha _ (p a).continuous)
  have hmul (a b : FundamentalGroup X x) : D (a * b) 1 = D a 1 * D b 1 := by
    let H : Path.Homotopy (p (a * b)) ((p b).trans (p a)) := Classical.choice (hrel a b)
    obtain ⟨E, he₀, he'⟩ := FreeCharts.exists_development hu ((p b).trans (p a)).continuous
      (fun t ↦ hcov _) (ha _ ((p b).trans (p a)).continuous)
    refine (same_endpoint_global hu ha H (fun z ↦ hcov (H z)) (hd (a * b)) he'
      (hz (a * b)) he₀).trans ?_
    exact FreeCharts.develops_trans _ _ (hd b) (hd a) he' (hz b) (hz a) he₀ hu
      (fun t ↦ hcov _) (fun t ↦ hcov _)
  have h1 : D 1 1 = 1 := by
    apply mul_left_cancel (a := D 1 1)
    rw [← hmul 1 1, one_mul, mul_one]
  let ℓ : FundamentalGroup X x →* FreeGroup (FundamentalGroup X x) :=
    { toFun := fun a ↦ D a 1
      map_one' := h1
      map_mul' := hmul }
  have hsec (a : FundamentalGroup X x) : FreeGroup.lift id (ℓ a) = a :=
    (project_global v ht hh hu hv hk (p a) (fun t ↦ hcov _) (hd a) (hz a)).trans
      ((hl (p a)).trans (congrArg FundamentalGroup.fromPath (hp a)))
  have hℓ_inj : Function.Injective ℓ := by
    intro a b hab
    rw [← hsec a, ← hsec b, hab]
  let e : ℓ.range ≃* FundamentalGroup X x :=
    (MulEquiv.ofBijective ℓ.rangeRestrict ⟨fun a b hab ↦ hℓ_inj (congrArg Subtype.val hab),
      ℓ.rangeRestrict_surjective⟩).symm
  exact IsFreeGroup.ofMulEquiv e

omit [TopologicalSpace X] in
private theorem orderTwo_of_ncard_le_two {ι : Type*} {U : ι → Set X}
    (hfin : ∀ z, {i | z ∈ U i}.Finite) (hord : ∀ z, {i | z ∈ U i}.ncard ≤ 2)
    (z : X) (i j k : ι) (hi : z ∈ U i) (hj : z ∈ U j) (hk : z ∈ U k) :
    i = j ∨ i = k ∨ j = k := by
  by_contra h
  push Not at h
  obtain ⟨hij, hik, hjk⟩ := h
  have hsub : ({i, j, k} : Set ι) ⊆ {r | z ∈ U r} := by
    rintro r (rfl | rfl | rfl) <;> assumption
  have h3 : ({i, j, k} : Set ι).ncard ≤ 2 :=
    (ncard_le_ncard hsub (hfin z)).trans (hord z)
  have hcard : ({i, j, k} : Set ι).ncard = 3 := by
    rw [ncard_insert_of_notMem (by simp [hij, hik]), ncard_pair hjk]
  omega

/-- **Zero-separation compact freeness theorem:** every compact space of covering dimension at most
`1` with local control of parallel paths (with no separation axioms whatsoever, not even `T₀`)
has free fundamental group at every basepoint. -/
theorem isFreeGroup_fundamental_of_compact_dimAtMostOne {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [DimAtMostOneSpace X]
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  classical
  apply isFreeGroup_fundamental_of_global_orderTwo hs _ x
  intro W ho hw
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho
    fun z _ ↦ mem_iUnion.mpr ⟨z, hw z⟩
  let m := Fintype.card s
  let e : Fin m ≃ s := (Fintype.equivFin s).symm
  have hcov : (⋃ i : Fin m, W (e i)) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp (hs (mem_univ z))
    obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
    exact mem_iUnion.mpr ⟨i, show z ∈ W (e i) by rw [hi]; exact hzy⟩
  obtain ⟨U, hUo, hUW, hUcov, hUord⟩ := DimAtMostOneSpace.out m (fun i ↦ W (e i))
    (fun i ↦ ho (e i)) hcov
  refine ⟨ULift (Fin m), fun i ↦ U i.down, fun i ↦ (e i.down).val, fun i ↦ hUo i.down,
    fun i ↦ hUW i.down, fun z ↦ ?_, fun z i j k hi hj hk ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov ▸ mem_univ z)
    exact ⟨ULift.up i, hi⟩
  · have h := orderTwo_of_ncard_le_two (fun _ ↦ toFinite _) hUord z i.down j.down k.down hi hj hk
    rcases h with h | h | h
    · exact Or.inl (ULift.ext h)
    · exact Or.inr (Or.inl (ULift.ext h))
    · exact Or.inr (Or.inr (ULift.ext h))

/-! ### Dowker's finite-order refinement theorem for paracompact normal spaces -/

section Dowker

private structure CountableStep (X : Type*) [TopologicalSpace X]
    (W : ℕ → Set X) (n m : ℕ) where
  H : Fin m → Set X
  R : Set X
  H_open : ∀ k, IsOpen (H k)
  R_open : IsOpen R
  H_sub : ∀ k : Fin m, H k ⊆ W k.val
  R_sub : R ⊆ ⋃ j ≥ m, W j
  cover : ∀ x : X, (∃ k, x ∈ H k) ∨ x ∈ R
  order : ∀ x : X, {k : Fin m | x ∈ H k}.ncard ≤ n + 1
  order_R : ∀ x ∈ R, {k : Fin m | x ∈ H k}.ncard ≤ n

private noncomputable def countableStepNext {X : Type*} [TopologicalSpace X]
    {W : ℕ → Set X} (hWo : ∀ k, IsOpen (W k)) {n : ℕ} (hdim : CoveringDimLe X n)
    {m : ℕ} (st : CountableStep X W n m) :
    {st' : CountableStep X W n (m + 1) //
      (∀ (k : Fin m), st'.H k.castSucc ⊆ st.H k) ∧
      (∀ (k : Fin m) (x : X),
        x ∉ closure st.R → x ∈ st.H k → x ∈ st'.H k.castSucc)} := by
  classical
  let C := closure st.R
  let A : Fin (m + 3) → Set X := fun i ↦
    if h1 : i.val < m then st.H ⟨i.val, h1⟩
    else if i.val = m then st.R ∩ W m
    else if i.val = m + 1 then st.R ∩ ⋃ j ≥ m + 1, W j
    else Cᶜ
  have hAo : ∀ i, IsOpen (A i) := by
    intro i
    dsimp only [A]
    split_ifs
    · exact st.H_open _
    · exact st.R_open.inter (hWo m)
    · exact st.R_open.inter (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j)
    · exact isClosed_closure.isOpen_compl
  have hAcov : (⋃ i, A i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases st.cover x with ⟨k, hk⟩ | hxR
    · refine mem_iUnion.mpr ⟨⟨k.val, by omega⟩, ?_⟩
      simp [A, k.isLt, hk]
    · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (st.R_sub hxR)
      rcases eq_or_lt_of_le hj with rfl | hgt
      · refine mem_iUnion.mpr ⟨⟨m, by omega⟩, ?_⟩
        simp [A, hxR, hxj]
      · refine mem_iUnion.mpr ⟨⟨m + 1, by omega⟩, ?_⟩
        have hge : j ≥ m + 1 := hgt
        simp only [A, show ¬ m + 1 < m by omega, ↓reduceDIte,
          show m + 1 ≠ m by omega, ↓reduceIte]
        exact ⟨hxR, mem_iUnion₂.mpr ⟨j, hge, hxj⟩⟩
  have hBex := hdim (m + 3) A hAo hAcov
  let B := hBex.choose
  have hBo : ∀ i, IsOpen (B i) := hBex.choose_spec.1
  have hBA : ∀ i, B i ⊆ A i := hBex.choose_spec.2.1
  have hBcov : (⋃ i, B i) = univ := hBex.choose_spec.2.2.1
  have hBord : ∀ x, {i : Fin (m + 3) | x ∈ B i}.ncard ≤ n + 1 := hBex.choose_spec.2.2.2
  let H' : Fin (m + 1) → Set X := fun k ↦
    if hk : k.val < m then
      B ⟨k.val, by omega⟩ ∪ (st.H ⟨k.val, hk⟩ ∩ Cᶜ)
    else
      B ⟨m, by omega⟩
  let R' : Set X := B ⟨m + 1, by omega⟩
  have hH'o : ∀ k, IsOpen (H' k) := by
    intro k
    dsimp only [H']
    split_ifs with hk
    · exact (hBo _).union ((st.H_open _).inter isClosed_closure.isOpen_compl)
    · exact hBo _
  have hH'sub : ∀ k : Fin (m + 1), H' k ⊆ W k.val := by
    intro k
    dsimp only [H']
    split_ifs with hk
    · refine union_subset ?_ (inter_subset_left.trans (st.H_sub _))
      have hsub := hBA ⟨k.val, by omega⟩
      simp only [A, hk, ↓reduceDIte] at hsub
      exact hsub.trans (st.H_sub _)
    · have hkm : k.val = m := by omega
      rw [hkm]
      have hsub := hBA ⟨m, by omega⟩
      simp only [A, lt_irrefl, ↓reduceDIte, ↓reduceIte] at hsub
      exact hsub.trans inter_subset_right
  have hR'sub : R' ⊆ ⋃ j ≥ m + 1, W j := by
    have hsub := hBA ⟨m + 1, by omega⟩
    simp only [A, show ¬ m + 1 < m by omega, ↓reduceDIte,
      show m + 1 ≠ m by omega, ↓reduceIte] at hsub
    exact hsub.trans inter_subset_right
  have hcov' : ∀ x, (∃ k, x ∈ H' k) ∨ x ∈ R' := by
    intro x
    by_cases hxC : x ∈ C
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hBcov ▸ mem_univ x)
      by_cases hi1 : i.val < m
      · refine Or.inl ⟨⟨i.val, by omega⟩, ?_⟩
        simp only [H', hi1, ↓reduceDIte]
        exact Or.inl hi
      · by_cases hi2 : i.val = m
        · refine Or.inl ⟨⟨m, by omega⟩, ?_⟩
          simp only [H', lt_irrefl, ↓reduceDIte]
          convert hi using 2
          exact Fin.ext hi2.symm
        · by_cases hi3 : i.val = m + 1
          · refine Or.inr ?_
            change x ∈ B ⟨m + 1, by omega⟩
            convert hi using 2
            exact Fin.ext hi3.symm
          · have hsub := hBA i hi
            simp only [A, hi1, ↓reduceDIte, hi2, hi3, ↓reduceIte] at hsub
            exact (hsub hxC).elim
    · rcases st.cover x with ⟨k, hk⟩ | hxR
      · refine Or.inl ⟨k.castSucc, ?_⟩
        simp only [H', Fin.val_castSucc, k.isLt, ↓reduceDIte]
        exact Or.inr ⟨hk, hxC⟩
      · exact (hxC (subset_closure hxR)).elim
  have hR'_sub_C : R' ⊆ C := by
    intro x hxR'
    have hsub := hBA ⟨m + 1, by omega⟩ hxR'
    simp only [A, show ¬ m + 1 < m by omega, ↓reduceDIte,
      show m + 1 ≠ m by omega, ↓reduceIte] at hsub
    exact subset_closure hsub.1
  let f : Fin (m + 1) → Fin (m + 3) := fun k ↦ ⟨k.val, by omega⟩
  have hfinj : Function.Injective f := fun a b h ↦
    Fin.ext (congrArg (Fin.val : Fin (m + 3) → ℕ) h)
  have himg_of_C (x : X) (hxC : x ∈ C) :
      f '' {k : Fin (m + 1) | x ∈ H' k} ⊆ {i : Fin (m + 3) | x ∈ B i} := by
    rintro _ ⟨k, hk, rfl⟩
    change x ∈ H' k at hk
    by_cases hkm : k.val < m
    · simp only [H', hkm, ↓reduceDIte] at hk
      rcases hk with h1 | ⟨-, h2⟩
      · exact h1
      · exact (h2 hxC).elim
    · simp only [H', hkm, ↓reduceDIte] at hk
      have hkeq : k.val = m := by omega
      change x ∈ B (f k)
      convert hk using 2
      exact Fin.ext hkeq
  have hord' : ∀ x, {k : Fin (m + 1) | x ∈ H' k}.ncard ≤ n + 1 := by
    intro x
    by_cases hxC : x ∈ C
    · have hle := (ncard_le_ncard (himg_of_C x hxC) (toFinite _)).trans (hBord x)
      rwa [ncard_image_of_injective _ hfinj] at hle
    · have hnotm : x ∉ H' ⟨m, Nat.lt_succ_self m⟩ := by
        intro hxm
        simp only [H', lt_irrefl, ↓reduceDIte] at hxm
        have hsub := hBA ⟨m, by omega⟩ hxm
        simp only [A, lt_irrefl, ↓reduceDIte, ↓reduceIte] at hsub
        exact hxC (subset_closure hsub.1)
      have hsub : {k : Fin (m + 1) | x ∈ H' k} ⊆
          Fin.castSucc '' {k : Fin m | x ∈ st.H k} := by
        intro k hk
        have hkm : k.val < m := by
          by_contra hge
          have hkeq : k = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext (by
            have := k.isLt
            dsimp only
            omega)
          exact hnotm (hkeq ▸ hk)
        refine ⟨⟨k.val, hkm⟩, ?_, Fin.ext rfl⟩
        change x ∈ H' k at hk
        simp only [H', hkm, ↓reduceDIte] at hk
        rcases hk with h1 | ⟨h2, -⟩
        · have hb := hBA ⟨k.val, by omega⟩ h1
          simpa [A, hkm] using hb
        · exact h2
      calc {k : Fin (m + 1) | x ∈ H' k}.ncard
          ≤ (Fin.castSucc '' {k : Fin m | x ∈ st.H k}).ncard :=
            ncard_le_ncard hsub (toFinite _)
        _ = {k : Fin m | x ∈ st.H k}.ncard :=
            ncard_image_of_injective _ (Fin.castSucc_injective m)
        _ ≤ n + 1 := st.order x
  have hordR' : ∀ x ∈ R', {k : Fin (m + 1) | x ∈ H' k}.ncard ≤ n := by
    intro x hxR'
    have hxC : x ∈ C := hR'_sub_C hxR'
    have hnot : (⟨m + 1, by omega⟩ : Fin (m + 3)) ∉ f '' {k : Fin (m + 1) | x ∈ H' k} := by
      rintro ⟨k, -, hk⟩
      have := congrArg (Fin.val : Fin (m + 3) → ℕ) hk
      dsimp [f] at this
      omega
    have hsub : insert (⟨m + 1, by omega⟩ : Fin (m + 3))
        (f '' {k : Fin (m + 1) | x ∈ H' k}) ⊆ {i : Fin (m + 3) | x ∈ B i} :=
      insert_subset hxR' (himg_of_C x hxC)
    have hle := (ncard_le_ncard hsub (toFinite _)).trans (hBord x)
    rw [ncard_insert_of_notMem hnot (toFinite _), ncard_image_of_injective _ hfinj] at hle
    omega
  refine ⟨⟨H', R', hH'o, hBo _, hH'sub, hR'sub, hcov', hord', hordR'⟩,
    fun k x hx ↦ ?_, fun k x hxC hx ↦ ?_⟩
  · simp only [H', Fin.val_castSucc, k.isLt, ↓reduceDIte] at hx
    rcases hx with h1 | ⟨h2, -⟩
    · have hsub := hBA ⟨k.val, by omega⟩ h1
      simpa [A, k.isLt] using hsub
    · exact h2
  · simp only [H', Fin.val_castSucc, k.isLt, ↓reduceDIte]
    exact Or.inr ⟨hx, hxC⟩

/-- **Countable locally finite shrinking lemma (Dowker):** in any topological space with
`CoveringDimLe X n` (no separation axioms needed), every countable locally finite open cover
admits an open shrinking of order at most `n + 1`. -/
theorem exists_shrinking_of_locallyFinite_nat {n : ℕ} (hdim : CoveringDimLe X n)
    (W : ℕ → Set X) (hWo : ∀ k, IsOpen (W k)) (hWcov : (⋃ k, W k) = univ)
    (hWlf : LocallyFinite W) :
    ∃ H : ℕ → Set X, (∀ k, IsOpen (H k)) ∧ (∀ k, H k ⊆ W k) ∧
      (⋃ k, H k) = univ ∧
      ∀ x : X, {k : ℕ | x ∈ H k}.Finite ∧ {k : ℕ | x ∈ H k}.ncard ≤ n + 1 := by
  classical
  let st0 : CountableStep X W n 0 :=
    { H := isEmptyElim
      R := univ
      H_open := fun k ↦ isEmptyElim k
      R_open := isOpen_univ
      H_sub := fun k ↦ isEmptyElim k
      R_sub := fun x _ ↦ by
        obtain ⟨k, hk⟩ := mem_iUnion.mp (hWcov ▸ mem_univ x)
        exact mem_iUnion₂.mpr ⟨k, Nat.zero_le k, hk⟩
      cover := fun _ ↦ Or.inr (mem_univ _)
      order := fun x ↦ by
        have h0 : {k : Fin 0 | x ∈ (isEmptyElim k : Set X)} = ∅ :=
          eq_empty_of_forall_notMem fun k _ ↦ Fin.elim0 k
        rw [h0, ncard_empty]
        exact Nat.zero_le _
      order_R := fun x _ ↦ by
        have h0 : {k : Fin 0 | x ∈ (isEmptyElim k : Set X)} = ∅ :=
          eq_empty_of_forall_notMem fun k _ ↦ Fin.elim0 k
        rw [h0, ncard_empty]
        exact Nat.zero_le _ }
  let seq : ∀ m : ℕ, CountableStep X W n m :=
    fun m ↦ Nat.rec st0 (fun _ st ↦ (countableStepNext hWo hdim st).val) m
  have hstep_sub (m : ℕ) (k : Fin m) : (seq (m + 1)).H k.castSucc ⊆ (seq m).H k :=
    (countableStepNext hWo hdim (seq m)).property.1 k
  have hstep_eq (m : ℕ) (k : Fin m) (x : X) (hx : x ∉ closure (seq m).R) :
      x ∈ (seq m).H k → x ∈ (seq (m + 1)).H k.castSucc :=
    (countableStepNext hWo hdim (seq m)).property.2 k x hx
  have hmono : ∀ (k m₁ m₂ : ℕ) (h1 : k < m₁) (h12 : m₁ ≤ m₂),
      (seq m₂).H ⟨k, lt_of_lt_of_le h1 h12⟩ ⊆ (seq m₁).H ⟨k, h1⟩ := by
    intro k m₁ m₂ h1 h12
    induction h12 with
    | refl => exact Subset.rfl
    | @step m h1m ih =>
      exact (hstep_sub m ⟨k, lt_of_lt_of_le h1 h1m⟩).trans ih
  let H (k : ℕ) : Set X := ⋂ (m : ℕ) (hm : k < m), (seq m).H ⟨k, hm⟩
  have hHsub (k : ℕ) : H k ⊆ W k :=
    (iInter₂_subset (k + 1) (Nat.lt_succ_self k)).trans
      ((seq (k + 1)).H_sub ⟨k, Nat.lt_succ_self k⟩)
  have hlocal (x : X) : ∃ (N : Set X) (M : ℕ), IsOpen N ∧ x ∈ N ∧
      (∀ j ≥ M, Disjoint N (W j)) ∧
      (∀ k (hk : k < M), H k ∩ N = (seq M).H ⟨k, hk⟩ ∩ N) := by
    obtain ⟨N₀, hN₀, hfin⟩ := hWlf x
    obtain ⟨N, hNN₀, hNo, hxN⟩ := mem_nhds_iff.mp hN₀
    have hfin' : {j : ℕ | (W j ∩ N).Nonempty}.Finite :=
      hfin.subset fun j ⟨y, hyW, hyN⟩ ↦ ⟨y, hyW, hNN₀ hyN⟩
    let M : ℕ := hfin'.toFinset.sup (fun j ↦ j + 1)
    have hdisj (j : ℕ) (hj : j ≥ M) : Disjoint N (W j) := by
      refine disjoint_left.mpr fun y hyN hyW ↦ ?_
      have hmem : j ∈ hfin'.toFinset := hfin'.mem_toFinset.mpr ⟨y, hyW, hyN⟩
      have hle : j + 1 ≤ M := Finset.le_sup (f := fun j ↦ j + 1) hmem
      omega
    have hNcompl (m : ℕ) (hm : M ≤ m) : N ⊆ (closure (seq m).R)ᶜ := by
      intro y hyN hyC
      obtain ⟨z, hzN, hzR⟩ := mem_closure_iff.mp hyC N hNo hyN
      obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp ((seq m).R_sub hzR)
      exact disjoint_left.mp (hdisj j (hm.trans hj)) hzN hzj
    have hstab : ∀ (t : ℕ) (k : ℕ) (hk : k < M) (y : X), y ∈ N →
        y ∈ (seq M).H ⟨k, hk⟩ → y ∈ (seq (M + t)).H ⟨k, by omega⟩ := by
      intro t
      induction t with
      | zero => intro k hk y _ hy; exact hy
      | succ t ih =>
        intro k hk y hyN hy
        exact hstep_eq (M + t) ⟨k, by omega⟩ y (hNcompl (M + t) (Nat.le_add_right M t) hyN)
          (ih k hk y hyN hy)
    refine ⟨N, M, hNo, hxN, hdisj, fun k hk ↦ ?_⟩
    ext y
    constructor
    · rintro ⟨hyH, hyN⟩
      exact ⟨mem_iInter₂.mp hyH M hk, hyN⟩
    · rintro ⟨hyM, hyN⟩
      refine ⟨mem_iInter₂.mpr fun m hm ↦ ?_, hyN⟩
      rcases le_total m M with hle | hge
      · exact hmono k m M hm hle hyM
      · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hge
        exact hstab t k hk y hyN hyM
  refine ⟨H, ?_, hHsub, ?_, ?_⟩
  · intro k
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨N, M, hNo, hxN, hdisj, hloc⟩ := hlocal x
    have hkM : k < M := by
      by_contra hge
      exact disjoint_left.mp (hdisj k (not_lt.mp hge)) hxN (hHsub k hx)
    refine ⟨(seq M).H ⟨k, hkM⟩ ∩ N, ?_, ((seq M).H_open _).inter hNo, ?_⟩
    · rw [← hloc k hkM]
      exact inter_subset_left
    · rw [← hloc k hkM]
      exact ⟨hx, hxN⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨N, M, -, hxN, hdisj, hloc⟩ := hlocal x
    have hxnotR : x ∉ (seq M).R := by
      intro hxR
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp ((seq M).R_sub hxR)
      exact disjoint_left.mp (hdisj j hj) hxN hxj
    rcases (seq M).cover x with ⟨k, hk⟩ | hxR
    · refine mem_iUnion.mpr ⟨k.val, ?_⟩
      have hmem : x ∈ (seq M).H k ∩ N := ⟨hk, hxN⟩
      rw [← hloc k.val k.isLt] at hmem
      exact hmem.1
    · exact (hxnotR hxR).elim
  · intro x
    obtain ⟨N, M, -, hxN, hdisj, hloc⟩ := hlocal x
    have hsub : {k : ℕ | x ∈ H k} ⊆ Fin.val '' {k : Fin M | x ∈ (seq M).H k} := by
      intro k hk
      have hkM : k < M := by
        by_contra hge
        exact disjoint_left.mp (hdisj k (not_lt.mp hge)) hxN (hHsub k hk)
      refine ⟨⟨k, hkM⟩, ?_, rfl⟩
      have hmem : x ∈ H k ∩ N := ⟨hk, hxN⟩
      rw [hloc k hkM] at hmem
      exact hmem.1
    have hfin : {k : ℕ | x ∈ H k}.Finite := (toFinite _).subset hsub
    refine ⟨hfin, ?_⟩
    calc {k : ℕ | x ∈ H k}.ncard
        ≤ (Fin.val '' {k : Fin M | x ∈ (seq M).H k}).ncard := ncard_le_ncard hsub (toFinite _)
      _ = {k : Fin M | x ∈ (seq M).H k}.ncard := ncard_image_of_injective _ Fin.val_injective
      _ ≤ n + 1 := (seq M).order x

/-- **Dowker's theorem (paracompact normal spaces):** if `X` is paracompact and normal with
`CoveringDimLe X n`, then every open neighbourhood assignment admits a global open refinement
of order at most `n + 1`. -/
theorem exists_finiteOrder_refinement_of_paracompact_normal {X : Type u} [TopologicalSpace X]
    [ParacompactSpace X] [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe X n)
    (W : X → Set X) (hWo : ∀ z, IsOpen (W z)) (hWz : ∀ z, z ∈ W z) :
    ∃ (ι : Type u) (T : ι → Set X) (r : ι → X),
      (∀ i, IsOpen (T i)) ∧ (∀ i, T i ⊆ W (r i)) ∧ (∀ z, ∃ i, z ∈ T i) ∧
      ∀ z, {i | z ∈ T i}.Finite ∧ {i | z ∈ T i}.ncard ≤ n + 1 := by
  classical
  have hWcov : (⋃ z, W z) = univ := eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, hWz z⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVW⟩ := precise_refinement W hWo hWcov
  obtain ⟨V', hV'cov, hV'o, hV'cl⟩ :=
    exists_iUnion_eq_closure_subset hVo (fun x ↦ hVlf.point_finite x) hVcov
  choose f hf0 hf1 hfIcc using fun a : X ↦
    exists_continuous_zero_one_of_isClosed (hVo a).isClosed_compl isClosed_closure
      (disjoint_compl_left_iff_subset.mpr (hV'cl a))
  have hfpos_mem (a : X) {x : X} (hx : 0 < f a x) : x ∈ V a := by
    by_contra hnot
    have := hf0 a hnot
    change f a x = 0 at this
    linarith
  let U (s : Finset X) : Set X :=
    {x : X | (∀ a ∈ s, 0 < f a x) ∧ ∀ a ∈ s, ∀ b, b ∉ s → f b x < f a x}
  have hUo (s : Finset X) : IsOpen (U s) := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨hxpos, hxgt⟩
    obtain ⟨N₀, hN₀, hfin⟩ := hVlf x
    obtain ⟨N, hNN₀, hNo, hxN⟩ := mem_nhds_iff.mp hN₀
    have hfin' : {b : X | (V b ∩ N).Nonempty}.Finite :=
      hfin.subset fun b ⟨y, hyV, hyN⟩ ↦ ⟨y, hyV, hNN₀ hyN⟩
    let F₀ : Finset X := hfin'.toFinset
    let N₁ : Set X := ⋂ a ∈ s, {y : X | 0 < f a y}
    let N₂ : Set X := ⋂ a ∈ s, ⋂ b ∈ F₀ \ s, {y : X | f b y < f a y}
    refine ⟨N ∩ (N₁ ∩ N₂), ?_, ?_, hxN, ?_, ?_⟩
    · rintro y ⟨hyN, hy1, hy2⟩
      refine ⟨fun a ha ↦ mem_iInter₂.mp hy1 a ha, fun a ha b hb ↦ ?_⟩
      by_cases hbF : b ∈ F₀
      · exact mem_iInter₂.mp (mem_iInter₂.mp hy2 a ha) b (Finset.mem_sdiff.mpr ⟨hbF, hb⟩)
      · have hyb : y ∉ V b := fun hyV ↦ hbF (hfin'.mem_toFinset.mpr ⟨y, hyV, hyN⟩)
        have hfb : f b y = 0 := hf0 b hyb
        rw [hfb]
        exact mem_iInter₂.mp hy1 a ha
    · refine hNo.inter ((isOpen_biInter_finset fun a _ ↦
          isOpen_lt continuous_const (f a).continuous).inter
        (isOpen_biInter_finset fun a _ ↦ isOpen_biInter_finset fun b _ ↦
          isOpen_lt (f b).continuous (f a).continuous))
    · exact mem_iInter₂.mpr hxpos
    · exact mem_iInter₂.mpr fun a ha ↦ mem_iInter₂.mpr fun b hb ↦
        hxgt a ha b (Finset.mem_sdiff.mp hb).2
  have hUdisj {s t : Finset X} (hcard : s.card = t.card) (hne : s ≠ t) :
      Disjoint (U s) (U t) := by
    refine disjoint_left.mpr fun x hxs hxt ↦ ?_
    have hnsub : ¬ s ⊆ t := fun hsub ↦ hne (Finset.eq_of_subset_of_card_le hsub hcard.ge)
    have hnsub' : ¬ t ⊆ s := fun hsub ↦ hne (Finset.eq_of_subset_of_card_le hsub hcard.le).symm
    obtain ⟨a, has, hat⟩ := Finset.not_subset.mp hnsub
    obtain ⟨b, hbt, hbs⟩ := Finset.not_subset.mp hnsub'
    linarith [hxs.2 a has b hbs, hxt.2 b hbt a hat]
  let G (k : ℕ) : Set X := ⋃ (s : Finset X) (_ : s.card = k + 1), U s
  have hGo (k : ℕ) : IsOpen (G k) := isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ hUo s
  have hGcov : (⋃ k, G k) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hSx_fin : {a : X | 0 < f a x}.Finite :=
      (hVlf.point_finite x).subset fun a ha ↦ hfpos_mem a ha
    let Sx : Finset X := hSx_fin.toFinset
    have hSx_ne : Sx.Nonempty := by
      obtain ⟨a, ha⟩ := mem_iUnion.mp (hV'cov ▸ mem_univ x)
      refine ⟨a, hSx_fin.mem_toFinset.mpr ?_⟩
      have hfa : f a x = 1 := hf1 a (subset_closure ha)
      change 0 < f a x
      linarith
    obtain ⟨a₀, ha₀, hmax⟩ := Sx.exists_max_image (fun a ↦ f a x) hSx_ne
    let s : Finset X := Sx.filter fun a ↦ f a x = f a₀ x
    have hs_ne : s.Nonempty := ⟨a₀, Finset.mem_filter.mpr ⟨ha₀, rfl⟩⟩
    have hpos_a₀ : 0 < f a₀ x := hSx_fin.mem_toFinset.mp ha₀
    have hxs : x ∈ U s := by
      refine ⟨fun a ha ↦ ?_, fun a ha b hb ↦ ?_⟩
      · rw [(Finset.mem_filter.mp ha).2]
        exact hpos_a₀
      · rw [(Finset.mem_filter.mp ha).2]
        by_cases hbSx : b ∈ Sx
        · exact lt_of_le_of_ne (hmax b hbSx) fun heq ↦ hb (Finset.mem_filter.mpr ⟨hbSx, heq⟩)
        · have hle : f b x ≤ 0 := not_lt.mp (mt hSx_fin.mem_toFinset.mpr hbSx)
          linarith
    refine mem_iUnion.mpr ⟨s.card - 1, mem_iUnion₂.mpr ⟨s, ?_, hxs⟩⟩
    have := hs_ne.card_pos
    omega
  have hGlf : LocallyFinite G := by
    intro x
    obtain ⟨N, hN, hfin⟩ := hVlf x
    let K : ℕ := hfin.toFinset.card
    refine ⟨N, hN, (Set.finite_lt_nat K).subset ?_⟩
    rintro k ⟨y, hyG, hyN⟩
    obtain ⟨s, hscard, hys⟩ := mem_iUnion₂.mp hyG
    have hsub : s ⊆ hfin.toFinset := fun a ha ↦
      hfin.mem_toFinset.mpr ⟨y, hfpos_mem a (hys.1 a ha), hyN⟩
    have hle : s.card ≤ K := Finset.card_le_card hsub
    change k < K
    omega
  obtain ⟨H, hHo, hHG, hHcov, hHord⟩ :=
    exists_shrinking_of_locallyFinite_nat hdim G hGo hGcov hGlf
  let ι := {s : Finset X // s.Nonempty}
  let T (s : ι) : Set X := H (s.val.card - 1) ∩ U s.val
  let r (s : ι) : X := s.property.choose
  refine ⟨ι, T, r, fun s ↦ (hHo _).inter (hUo _), fun s x hx ↦ ?_,
    fun z ↦ ?_, fun z ↦ ?_⟩
  · exact hVW (r s) (hfpos_mem (r s) (hx.2.1 (r s) s.property.choose_spec))
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hHcov ▸ mem_univ z)
    obtain ⟨s, hscard, hzs⟩ := mem_iUnion₂.mp (hHG k hk)
    have hsne : s.Nonempty := Finset.card_pos.mp (by omega)
    refine ⟨⟨s, hsne⟩, ?_, hzs⟩
    have : s.card - 1 = k := by omega
    rwa [this]
  · let proj : ι → ℕ := fun s ↦ s.val.card - 1
    have hmap : MapsTo proj {s : ι | z ∈ T s} {k : ℕ | z ∈ H k} := fun s hs ↦ hs.1
    have hinj : InjOn proj {s : ι | z ∈ T s} := by
      intro s hs t ht heq
      apply Subtype.ext
      by_contra hne
      have hcard : s.val.card = t.val.card := by
        have h1 := s.property.card_pos
        have h2 := t.property.card_pos
        dsimp [proj] at heq
        omega
      exact disjoint_left.mp (hUdisj hcard hne) hs.2 ht.2
    have hfin : {s : ι | z ∈ T s}.Finite :=
      ((hHord z).1.subset hmap.image_subset).of_finite_image hinj
    refine ⟨hfin, (ncard_le_ncard_of_injOn proj hmap hinj (hHord z).1).trans (hHord z).2⟩

/-- In a paracompact normal space of covering dimension at most `1` with local control of parallel
paths, every fundamental group is a free group. -/
theorem isFreeGroup_fundamental_of_paracompact_normal_dimAtMostOne {X : Type u} [TopologicalSpace X]
    [ParacompactSpace X] [NormalSpace X] [DimAtMostOneSpace X]
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  apply isFreeGroup_fundamental_of_global_orderTwo hs _ x
  intro W ho hw
  obtain ⟨ι, T, r, hTo, hTW, hTcov, hTord⟩ :=
    exists_finiteOrder_refinement_of_paracompact_normal DimAtMostOneSpace.out W ho hw
  exact ⟨ι, T, r, hTo, hTW, hTcov,
    orderTwo_of_ncard_le_two (fun z ↦ (hTord z).1) (fun z ↦ (hTord z).2)⟩

/-- In a paracompact Hausdorff space of covering dimension at most `1` with local control of
parallel paths, every fundamental group is a free group. -/
theorem isFreeGroup_fundamental_of_paracompact_t2_dimAtMostOne {X : Type u} [TopologicalSpace X]
    [ParacompactSpace X] [T2Space X] [DimAtMostOneSpace X]
    (hs : CWComplexes.SemilocallySimple X) (x : X) :
    IsFreeGroup (FundamentalGroup X x) :=
  isFreeGroup_fundamental_of_paracompact_normal_dimAtMostOne hs x

end Dowker

end GlobalFreeness

end TopologyByExample
