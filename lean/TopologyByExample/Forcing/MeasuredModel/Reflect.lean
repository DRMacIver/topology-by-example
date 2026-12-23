/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.CodeName
public import TopologyByExample.Forcing.RandomGuess.Successor
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.SuppliedRates.Hereditary
import all TopologyByExample.Forcing.LaverHitting.Successor

/-!
# The iteration theorem for a point given at an early stage

We iterate proper posets with countable support. Suppose that from the stage `β₀` on each iterand
has the one-step property for all points and all sequences of lengths. Let `D` be a table of names
at the stage `β₀` for a function which codes a point and a sequence of lengths. Then conditions
which keep this point off the narrow slaloms can be extended to all later stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept
open ProperIteration (prod_mem_submodel)
open LaverHitting.Successor (stage)

/-- The iterands from the stage `β₀` on have the one-step property for all points and all lengths,
with a parameter which consists of a set of the ground model and a set `H(l)`. -/
@[expose] def PointSteps {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ) (β₀ z₀ l : ZFSet.{u}) :
    Prop :=
  ∀ γ (hγ : γ ∈ κ), β₀ ⊆ γ → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
    IsRegularCardinalIn (M.extend _ hK).carrier l ∧ aleph1In (M.extend _ hK).carrier ∈ l ∧
      ∀ (k : ℕ → ℕ) (y : ℕ → Bool),
        (Ar (reals (M.extend _ hK).carrier) fun p : ℕ × ℕ ↦ k p.1 = p.2) →
        {i | y i = true} ∈ reals (M.extend _ hK).carrier →
          OneStepR (M.extend _ hK) (pointSystem y) (rates k) ((csIterStageQ M S hγ).eval hK)
            (ZFSet.pair z₀ (heredCardLtIn (M.extend _ hK).carrier l))

/-- The system with trivial bad tests. -/
@[expose] noncomputable def freeSystem : TestSystem.{u} := codedSystem (fun _ ↦ 0) fun _ ↦ false

/-- The system belongs to every model. -/
theorem isIn_freeSystem {V : Set ZFSet.{u}} [TransitiveModel V] : freeSystem.{u}.IsIn V := by
  have hA := arithClosed_reals (V := V)
  refine isIn_codedSystem (by arith hA) ?_
  have h : {i : ℕ | (fun _ : ℕ ↦ false) i = true} = ∅ := by simp
  rw [h]
  change natSet.{u} ∅ ∈ V
  refine Eq.mp (congrArg (· ∈ V) ?_) (empty_mem V)
  exact ((ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨n, hn, -⟩ := (ZFSet.mem_sep.mp hz).2
    exact hn).symm

/-- The values of a function with a table in the submodel are arithmetical in the extension of the
submodel. -/
theorem ar_values {V : CTM.{u}} {Q : ForcingPoset V.carrier} {K : Set ZFSet.{u}}
    {θ N D : ZFSet.{u}} (hK : IsGeneric Q K) (hm : Model V.carrier θ N) (hQ : Has N Q)
    (hm' : ArithModel (V.extend Q hK).carrier θ (genericSubmodel Q N K)) (hDN : D ∈ N) {f : ℕ → ℕ}
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v) :
    Ar (reals (genericSubmodel Q N K)) fun p : ℕ × ℕ ↦ f p.1 = p.2 := by
  have h𝒩 := hm'.arithClosed
  have hne := hm'.nonempty
  have hω := hm'.omega
  have hωω := prod_mem_submodel hm'.model hω hω
  have hD := sub_extend' hm hQ hK hDN
  obtain ⟨Γ, hΓ, hΓK⟩ := exists_genericSet hm hQ hK
  have h1 := ar_of_bdef hm' (R := fun j v _ _ _ ↦ ∃ t ∈ Γ, ∃ y ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    y = ZFSet.pair j v ∧ ZFSet.pair t y ∈ D) (by bdef hne)
  refine (h1.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith h𝒩)).of_iff fun p ↦ ?_
  rw [← hf]
  constructor
  · rintro ⟨t, ht, _, -, rfl, h⟩
    exact ⟨t, hΓK.mp ht, h⟩
  · rintro ⟨t, ht, h⟩
    exact ⟨t, hΓK.mpr ht, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, rfl, h⟩

/-- The coded lengths are arithmetical. -/
theorem ar_lenF {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {f : ℕ → ℕ}
    (hf : Ar 𝒩 fun p : ℕ × ℕ ↦ f p.1 = p.2) : Ar 𝒩 fun p : ℕ × ℕ ↦ lenF f p.1 = p.2 := by
  have h2 : Primrec fun m : ℕ ↦ 2 * m := Primrec.nat_mul.comp (.const 2) .id
  exact hf.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (2 * p.1, p.2)) (by arith h𝒩 [h2])

/-- The coded point belongs to the extension. -/
private theorem ptF_mem_extend {V : CTM.{u}} {Q : ForcingPoset V.carrier} {K : Set ZFSet.{u}}
    {D : ZFSet.{u}} (hK : IsGeneric Q K) (hDV : D ∈ V.carrier) {f : ℕ → ℕ}
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v) :
    {i | ptF f i = true} ∈ reals (V.extend Q hK).carrier := by
  have hA := arithClosed_reals (V := (V.extend Q hK).carrier)
  have h2 : Primrec fun m : ℕ ↦ 2 * m + 1 :=
    Primrec.succ.comp (Primrec.nat_mul.comp (.const 2) .id)
  have hO : pairs.{u} (fun i j ↦ j = 2 * i + 1) ∈ (V.extend Q hK).carrier :=
    pairs_mem (by arith hA [h2])
  have hD : D ∈ (V.extend Q hK).carrier := subset_genericExtension _ hK.one_mem hDV
  have hΓ : genericSet Q K ∈ (V.extend Q hK).carrier :=
    genericSet_mem_genericExtension Q hK.toIsFilter
  have hω : ZFSet.omega.{u} ∈ (V.extend Q hK).carrier := omega_mem
  have h1 : ZFSet.sep (fun i ↦ ∃ j ∈ ZFSet.omega, ZFSet.pair i j ∈
      pairs.{u} (fun i j ↦ j = 2 * i + 1) ∧ ∃ t ∈ genericSet Q K, ∃ v ∈ ZFSet.omega,
        ¬v = ∅ ∧ ZFSet.pair t (ZFSet.pair j v) ∈ D) ZFSet.omega ∈
          (V.extend Q hK).carrier := sep_mem_of_definable (by zfdef) hω
  change natSet _ ∈ (V.extend Q hK).carrier
  convert h1 using 1
  ext x
  rw [natSet, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
  constructor
  · rintro ⟨i', hi, he⟩
    obtain rfl := zfNat_injective he
    obtain ⟨t, ht, htD⟩ := (hf (2 * i + 1) _).mpr rfl
    have hne : f (2 * i + 1) ≠ 0 := by simpa [ptF] using hi
    exact ⟨_, zfNat_mem_omega _, pair_mem.mpr rfl, t, (mem_genericSet hK.subset).mpr ht, _,
      zfNat_mem_omega _, fun h0 ↦ hne (zfNat_injective h0), htD⟩
  · rintro ⟨j, hj, hij, t, ht, v, hv, h0, htD⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain rfl := pair_mem.mp hij
    refine ⟨i, ?_, rfl⟩
    have h := (hf _ _).mp ⟨t, (mem_genericSet hK.subset).mp ht, htD⟩
    have hne : v ≠ 0 := fun h ↦ h0 (h ▸ rfl)
    simpa [ptF, h] using hne

/-- Tables with the same names for the lengths give the same lengths. -/
theorem lenF_congr {K : Set ZFSet.{u}} {D E : ZFSet.{u}} {f e : ℕ → ℕ}
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v)
    (he : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ E) ↔ e j = v)
    (h : ∀ t, ∀ m v : ℕ, ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ D ↔
      ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ E) : lenF f = lenF e := by
  funext m
  refine (hf _ _).mp ?_
  obtain ⟨t, ht, htE⟩ := (he (2 * m) _).mpr rfl
  exact ⟨t, ht, (h _ _ _).mpr htE⟩

variable {M : CTM.{u}} {κ β₀ z₀ l E U : ZFSet.{u}} {S : CSIterSpec M κ} {h₀ : β₀ ∈ insert κ κ}

/-- The values given by a table at an early stage. -/
theorem exists_values_stage {γ D W : ZFSet.{u}} (hγ : γ ∈ insert κ κ) (hβγ : β₀ ⊆ γ)
    {K : Set ZFSet.{u}} (hK : IsGeneric (P S hγ) K) (hDM : D ∈ M.carrier)
    (hD : Table (P S h₀) ZFSet.omega ZFSet.omega W D) : ∃ f : ℕ → ℕ, ∀ j v : ℕ,
      (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v := by
  obtain ⟨f, hf⟩ := exists_values (csIter_generic_restrict S h₀ hγ hβγ hK) (fun _ h ↦ h) hDM hD
  refine ⟨f, fun j v ↦ ?_⟩
  rw [← hf]
  exact ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ⟨(hD.mem h).1, ht⟩, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, ht.2, h⟩⟩

/-- **Extension of good conditions for the coded point.** The names of the lengths are given by a
table `E`. There is a parameter which depends on `E` and not on the point, such that, for the
submodels which contain it, good conditions at the stages from `β₀` on extend to later stages. -/
theorem exists_extendsAt (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier) (hS : PointSteps S β₀ z₀ l) (hEM : E ∈ M.carrier)
    (hE : Table (P S h₀) ZFSet.omega ZFSet.omega U E) :
    ∃ z ∈ M.carrier, ∀ D ∈ M.carrier, ∀ W, Table (P S h₀) ZFSet.omega ZFSet.omega W D →
      (∀ t, ∀ m v : ℕ, ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ D ↔
        ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ E) →
      ∀ α (hα : α ∈ insert κ κ), Relative.ExtendsAt S freeSystem β₀ (badName (P S h₀).P D)
        codedRates codedInclusions codedIndices z hα := by
  obtain ⟨z₁, hz₁, hpar⟩ := SuppliedRates.exists_param_hered S
    (TransitiveModel.pair_mem hz₀ primSet_mem) hl
  refine ⟨ZFSet.pair z₁ E, TransitiveModel.pair_mem hz₁ hEM, fun D hDM W hD hDE α hα ↦
    Relative.extendsAt_all isIn_freeSystem (badName_isBadName hDM hD) mergesR_coded hprop hlim
      (fun {γ θ N} hγ hs hβγ K hK A hγN hm' ↦ ?_) hα⟩
  have hm := A.model
  obtain ⟨hz₁N, hEN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 A.param
  have hγ' := ZFSet.mem_insert_of_mem κ hγ
  have hPN := (A.stage hγ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN).has
  obtain ⟨hreg, h1, hstep⟩ := hS γ hγ hβγ K hK
  have hzK := hpar hγ' hK hm hz₁N hPN hm' hreg.1
  obtain ⟨h2, hHK⟩ := elemSubmodel_pair_proj_mem hm'.mem hm'.regular hm'.elem.2.2 hzK
  obtain ⟨hz₀K, hpr⟩ := elemSubmodel_pair_proj_mem hm'.mem hm'.regular hm'.elem.2.2 h2
  have hmA : ArithModel (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) :=
    ⟨hm', hpr⟩
  have h𝒩 := hmA.arithClosed
  obtain ⟨f, hf⟩ := exists_values_stage hγ' hβγ hK hDM hD
  obtain ⟨e, he⟩ := exists_values_stage hγ' hβγ hK hEM hE
  have hsub : reals (genericSubmodel (stage S hγ) N K) ⊆ reals (M.extend _ hK).carrier :=
    fun _ h ↦ hm'.trans h
  have hle : Ar (reals (genericSubmodel (stage S hγ) N K)) fun p : ℕ × ℕ ↦ lenF f p.1 = p.2 :=
    lenF_congr hf he hDE ▸ ar_lenF h𝒩 (ar_values hK hm hPN hmA hEN he)
  have hζ := elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2 hz₀K hHK
  unfold freeSystem
  rw [systemAt_badName hγ' hβγ hK hD hf]
  exact exists_oneStepR_coded_mem hmA (hprop γ hγ K hK)
    (powerset_prod_mem hm' (subset_genericExtension _ hK.one_mem hl) hreg h1
      hHK hmA.omega fun _ h ↦ h) hle hζ (hstep _ _ (hsub hle) (ptF_mem_extend hK hDM hf))

end TopologyByExample.Forcing.MeasuredModel
