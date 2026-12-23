/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Zones
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Limit numbers closed under the relations of a submodel

Let `K` be a countable elementary submodel. There is a sequence of limit ordinals `ζ k` in `K` such
that for each relation in `K` which relates all countable ordinals to countable ordinals, almost all
`ζ k` are closed under this relation. If `T` is a zone for this sequence, then each condition in `K`
has an extension in `K` which belongs to a given dense set in `K` and whose new points are in `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight
open FarRelationRows (sup)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {D K T ζ e p x θ : ZFSet.{u}}

/-- Almost all members of the sequence are closed under each total relation in `K`. -/
def Sweeps (V : Set ZFSet.{u}) [TransitiveModel V] (K ζ : ZFSet.{u}) : Prop :=
  ∀ B ∈ K, (∀ y ∈ aleph1In V, ∃ a ∈ aleph1In V, ZFSet.pair y a ∈ B) → ∃ n ∈ ZFSet.omega,
    ∀ k ∈ ZFSet.omega, n ∈ k → ∀ y ∈ apply ζ k, ∃ a ∈ apply ζ k, ZFSet.pair y a ∈ B

/-- Finitely many total relations in the submodel have a common closed limit ordinal in the
submodel. -/
private theorem exists_closed_model (hK : Model V θ K) (hne : ∃ x, x ∈ K) {E : ZFSet.{u}}
    (hE : E ∈ K) (hEf : {x | x ∈ E}.Finite)
    (h : ∀ B ∈ E, ∀ y ∈ aleph1In V, ∃ a ∈ aleph1In V, ZFSet.pair y a ∈ B) :
    ∃ z ∈ aleph1In V, z ∈ K ∧ Lim z ∧ ∀ B ∈ E, ∀ y ∈ z, ∃ a ∈ z, ZFSet.pair y a ∈ B := by
  have hEV := hK.trans hE
  have h1 := hK.aleph1 hne.choose_spec
  have h0 := elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 hne
  obtain ⟨C, -, hC, hCc⟩ := IndependentSplitting.exists_club_closed (M := V)
    (R := fun γ β ↦ ∀ B ∈ E, ∃ a ∈ β, ZFSet.pair γ a ∈ B) (by zfdef) fun γ hγ ↦ by
      have := trans (aleph1In_mem (M := V)) hγ
      obtain ⟨α, hα, h'⟩ := exists_countable_bound hEV
        (CccPrecaliber.isCountableIn_of_finite hEV hEf) (R := fun B a ↦ ZFSet.pair γ a ∈ B)
          (by zfdef) fun B hB ↦ h B hB γ hγ
      exact ⟨α, hα, h'⟩
  obtain ⟨z, hz, -⟩ := hC.2.1 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨h2, h3⟩ := hCc z hz
  have hz1 := hC.1 hz
  have hzo := (isOrdinal_aleph1In.mem hz1).isTransitive
  obtain ⟨z', hz'K, hz'⟩ := hK.pick (sep_mem_model hK h1 (R := fun z ↦ (∅ ∈ z ∧ ∀ γ ∈ z,
    ∃ β ∈ z, γ ∈ β) ∧ ∀ B ∈ E, ∀ y ∈ z, ∃ a ∈ z, ZFSet.pair y a ∈ B) (by bdef hne))
      ⟨z, ZFSet.mem_sep.mpr ⟨hz1, ⟨h2, fun γ hγ ↦ let ⟨β, hβ, h, _⟩ := h3 γ hγ; ⟨β, hβ, h⟩⟩,
        fun B hB y hy ↦ by
          obtain ⟨β, hβ, -, β', hβ', h4⟩ := h3 y hy
          obtain ⟨a, ha, h5⟩ := h4 B hB
          exact ⟨a, hzo.mem_trans ha (hzo.mem_trans hβ' hβ), h5⟩⟩⟩
  obtain ⟨hz', h4, h5⟩ := ZFSet.mem_sep.mp hz'
  exact ⟨z', hz', hz'K, h4, h5⟩

/-- **Limit numbers.** -/
theorem exists_heights (hK : Model V θ K) (hne : ∃ x, x ∈ K) :
    ∃ ζ, Heights V K ζ ∧ Sweeps V K ζ := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hKV := hK.elem.1
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hKV hω hx₀ hK.elem.2.1
  have heF := isFunction_of_isFunc hef
  obtain ⟨ζ, hζ, hζf, hζP⟩ := exists_selector_of_definable hω h1 (P := fun k z ↦ z ∈ K ∧
    (∅ ∈ z ∧ ∀ γ ∈ z, ∃ β ∈ z, γ ∈ β) ∧ ∀ j ∈ k, ∀ B ∈ K, ZFSet.pair j B ∈ e →
      (∀ y ∈ aleph1In V, ∃ a ∈ aleph1In V, ZFSet.pair y a ∈ B) → ∀ y ∈ z, ∃ a ∈ z,
        ZFSet.pair y a ∈ B) (by zfdef) fun k hk ↦ by
    let E := ZFSet.sep (fun B ↦ (∃ j ∈ k, ZFSet.pair j B ∈ e) ∧
      ∀ y ∈ aleph1In V, ∃ a ∈ aleph1In V, ZFSet.pair y a ∈ B) K
    have hkf : {j | j ∈ k}.Finite := by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact (Set.finite_range fun i : Fin n ↦ zfNat.{u} i).subset fun j hj ↦
        let ⟨i, h⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hj)
        ⟨⟨i, zfNat_mem_iff.mp (h ▸ hj)⟩, h.symm⟩
    have hEf : {B | B ∈ E}.Finite := (hkf.image (apply e)).subset fun B hB ↦ by
      obtain ⟨-, ⟨j, hj, h⟩, -⟩ := ZFSet.mem_sep.mp hB
      exact ⟨j, hj, apply_eq_of_mem heF h⟩
    have hEK := hK.finite_mem hx₀ hEf fun B hB ↦ (ZFSet.mem_sep.mp hB).1
    obtain ⟨z, hz, hzK, hl, h⟩ := exists_closed_model hK ⟨x₀, hx₀⟩ hEK hEf
      fun B hB ↦ (ZFSet.mem_sep.mp hB).2.2
    exact ⟨z, hz, hzK, hl, fun j hj B hB hjB ht ↦ h B (ZFSet.mem_sep.mpr ⟨hB, ⟨j, hj, hjB⟩, ht⟩)⟩
  have hsw : Sweeps V K ζ := fun B hB ht ↦ by
    obtain ⟨n, hn, h⟩ := hes B hB
    exact ⟨n, hn, fun k hk hnk ↦ (hζP k hk).2.2 n hnk B hB h ht⟩
  refine ⟨ζ, ⟨hζ, hζf, fun k hk ↦ (hζP k hk).2.1, fun k hk ↦ (hζP k hk).1, fun y hy hyK ↦ ?_⟩, hsw⟩
  obtain ⟨n, hn, h⟩ := hsw _ (model_prod_mem hK (hK.aleph1 hyK) (hK.finite_mem hyK (x := {y})
    (by simp) (by simpa using hyK))) fun y' hy' ↦ ⟨y, hy, ZFSet.pair_mem_prod.mpr
      ⟨hy', ZFSet.mem_singleton.mpr rfl⟩⟩
  refine ⟨n, hn, fun k hk hnk ↦ ?_⟩
  obtain ⟨a, ha, h'⟩ := h k hk hnk ∅ (hζP k hk).2.1.1
  rwa [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').2] at ha

namespace Tame

variable (S : Tame V X U A)

include S

/-- **The step for a dense set.** -/
theorem exists_dense_step (hK : Model V θ K) (hL : S.poset.le ∈ K) (Z : Heights V K ζ)
    (hZ : Sweeps V K ζ) (hp : p ∈ conds V X U A) (hpK : p ∈ K) (hDK : D ∈ K)
    (hDs : D ⊆ conds V X U A) (hd : ∀ q ∈ conds V X U A, ∃ r ∈ D, CondLe V X U A r q)
    (hT : Good V X U A K ζ T) : ∃ q ∈ D, q ∈ K ∧ CondLe V X U A q p ∧
      ∀ e ∈ sup q, e ∉ sup p → e ∈ T := by
  have hX := S.index_mem
  obtain ⟨v, hv, hvK, W, -, hW, hTm⟩ := hT
  obtain ⟨⟨hXK, -, -⟩, -⟩ := Spaces.pars_mem_model hK hp hpK
  have hvK' : v ∈ K := hK.finite_mem hXK ((mem_finSubsetsIn_iff hX).mp hv).2 fun _ h ↦ hvK h
  obtain ⟨B, hB, hBt, hBP⟩ := S.exists_bound_model hK hL hp hpK hDK hDs hd hv hvK'
  obtain ⟨n, hn, h⟩ := hZ B hB hBt
  obtain ⟨k, hk, hnk, b, hb, y, hy, hkW⟩ := hW.1 n hn
  obtain ⟨hbf, hbK, hbz⟩ := hW.2 k hk b hb y hy hkW
  have hz := Z.aleph1 hk
  obtain ⟨hyz, hbz⟩ := hbz _ hz ((Z.pair_iff hk).mpr rfl)
  obtain ⟨a, ha, hya⟩ := h k hk hnk y hyz
  have hyK := hK.countable_subset (Z.model k hk) (isCountableIn_of_mem_aleph1In hz) hyz
  obtain ⟨q, hq, hqK, hqp, hqb, hqy⟩ := hBP y hy hyK a hya _ hz ha b hb hbK hbf hbz
  refine ⟨q, hq, hqK, hqp, fun e heq hep ↦ ?_⟩
  obtain ⟨-, hs, hsc⟩ := (mem_ctbl (cells_mem hX)).mp (mem_conds (hDs hq)).1
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs heq)
  obtain ⟨hiK, hxK⟩ := hK.unpair (hK.countable_subset
    (Spaces.pars_mem_model hK (hDs hq) hqK).2.2.1 hsc heq)
  exact (hTm i hi x hx).mpr ⟨hiK, hxK, fun hiv ↦ ⟨k, hk, b, hb, y, hy, hkW,
    hqy i hiv x hx heq hep, hqb i hi x hx heq hep⟩⟩

end Tame

end TopologyByExample.Forcing.SpacePromise
