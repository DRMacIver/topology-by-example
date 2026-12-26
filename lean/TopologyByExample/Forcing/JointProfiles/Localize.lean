/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Models
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# The slalom property in extensions with the Laver property

Let the iterands of a countable support iteration of length `ω₂` over a model of CH have the Laver
property. If `𝔡 = ℵ₁` in the last model, then the slalom property holds there. Indeed a dominating
family of size `ℵ₁` belongs to the model of an intermediate stage. This model satisfies CH, so it
has only `ℵ₁` slaloms, and by the Laver property of the rest of the iteration they capture every
function which is bounded by a member of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing ProperIteration

/-- Under the Laver property, a function below a bound of the smaller model is captured by a
slalom of the smaller model. -/
theorem Localizes.exists_slim {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V]
    (h : Localizes L V W) {γ r g : ZFSet.{u}} (hγ : Width L (fun n ↦ n + 1) γ)
    (hr : r ∈ omegaFunsIn V) (hgW : g ∈ W) (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hgr : ∀ n ∈ ZFSet.omega, apply g n ⊆ apply r n) :
    ∃ S, Slim V ZFSet.omega (fun n ↦ n + 1) S ∧ g ⊆ S := by
  obtain ⟨hrV, hrf⟩ := mem_omegaFunsIn.mp hr
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hri := isFunction_of_isFunc hrf
  have hgi := isFunction_of_isFunc hgf
  let B := ZFSet.pairSep (fun n k ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ r ∧ k ⊆ m)
    ZFSet.omega ZFSet.omega
  have hB : B ∈ V := pairSep_mem (by zfdef) hω hω
  have hBs : B ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hrn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply r n) ∈ r :=
    pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)
  refine h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ hn.trans n.le_succ⟩) (fun n ↦ n.succ_pos) _
    omega_mem B hB hBs (fun n ↦ ?_) g hgW hgf fun z hz ↦ ?_
  · obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
    refine ((Set.finite_le_nat m).image zfNat).subset fun k hk ↦ ?_
    obtain ⟨_, -, _, hk, heq, l, -, hl, hkl⟩ := ZFSet.mem_pairSep.mp hk
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    rw [← apply_eq_of_mem hri hl, hm] at hkl
    exact ⟨k, zfNat_subset_iff.mp hkl, rfl⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.mem_pairSep.mpr ⟨n, hn, y, hy, rfl, _, apply_mem_codomain hrf hn, hrn hn,
      apply_eq_of_mem hgi hz ▸ hgr n hn⟩

/-- Under the Laver property over a model `V` of the continuum hypothesis, if the functions of `V`
dominate, then the slalom property holds. -/
theorem Localizes.slalomPropertyIn {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V]
    [TransitiveModel W] (hVW : V ⊆ W) (h : Localizes L V W) (hLV : L ⊆ V) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V)
    (hd : ∀ f ∈ omegaFunsIn W, ∃ r ∈ omegaFunsIn V, EventuallyLe f r) : SlalomPropertyIn W := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega.{u} ∈ V := prod_mem hw hw
  have hV (k : ℕ) : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  obtain ⟨γ, hγ⟩ : ∃ γ, Width L (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  have hγV : Width V (fun n ↦ n + 1) γ := ⟨hLV hγ.mem, hγ.func, hγ.val⟩
  have hD : ZFSet.sep (Slim V ZFSet.omega (fun n ↦ n + 1))
      (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ V :=
    sep_mem_of_definable (definable_slim hγV hw) (powersetIn_mem hww)
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hD (powersetIn_mem hww) aleph1In_mem
    (hasInjectionIn_of_subset hD ZFSet.sep_subset)
    (hasInjectionIn_trans (powersetIn_mem hww) (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hww hw hasInjectionIn_omega_prod_omega) hCH)
  refine ⟨_, hVW hD, ⟨i, hVW hi, h1 ▸ hinj⟩, fun S hS ↦ ?_, fun f hf ↦ ?_⟩
  · have hSl := (ZFSet.mem_sep.mp hS).2
    refine ⟨hSl.sub, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hsl := slice_sep_mem hSl.mem hw (hV n)
    have h : HasInjectionIn V (ZFSet.sep (fun x ↦ ZFSet.pair (zfNat n) x ∈ S) ZFSet.omega)
        (zfNat (n + 1)) := by
      rw [hasInjectionIn_iff_size hsl (hV _) (size_zfNat (n + 1) ▸ ENat.natCast_ne_top _),
        size_zfNat, size, ← slice_eq_sep hSl.sub]
      exact hSl.bound n
    obtain ⟨j, hj, hj'⟩ := h
    exact ⟨j, hVW hj, hj'⟩
  · obtain ⟨r, hr, N, hN, hfr⟩ := hd f hf
    obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
    have hfi := isFunction_of_isFunc hfF
    have hwW := hVW hw
    have hNW := TransitiveModel.trans hwW hN
    have h0W : (∅ : ZFSet.{u}) ∈ W := empty_mem W
    -- Change the values of the function below `N` to zero.
    let g := ZFSet.pairSep (fun n k ↦ (N ⊆ n → ZFSet.pair n k ∈ f) ∧ (¬ N ⊆ n → k = ∅))
      ZFSet.omega ZFSet.omega
    have hgW : g ∈ W := pairSep_mem (by zfdef) hwW hwW
    have hgi {n k : ZFSet.{u}} : ZFSet.pair n k ∈ g ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
        (N ⊆ n → ZFSet.pair n k ∈ f) ∧ (¬ N ⊆ n → k = ∅) := by
      refine ⟨fun h ↦ ?_, fun ⟨hn, hk, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨n, hn, k, hk, rfl, h⟩⟩
      obtain ⟨_, hn, _, hk, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hk, h⟩
    have hgF : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
      refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
      · obtain ⟨n, hn, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
      · by_cases hNn : N ⊆ n
        · obtain ⟨k, hk, hu⟩ := hfF.2 n hn
          exact ⟨k, hgi.mpr ⟨hn, (ZFSet.pair_mem_prod.mp (hfF.1 hk)).2, fun _ ↦ hk,
            fun h ↦ (h hNn).elim⟩, fun k' hk' ↦ hu k' ((hgi.mp hk').2.2.1 hNn)⟩
        · exact ⟨∅, hgi.mpr ⟨hn, ZFSet.omega_zero, fun h ↦ (hNn h).elim, fun _ ↦ rfl⟩,
            fun k' hk' ↦ (hgi.mp hk').2.2.2 hNn⟩
    have hgv {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply g n) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hn)
    have hge {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hNn : N ⊆ n) : apply g n = apply f n :=
      (apply_eq_of_mem hfi ((hgi.mp (hgv hn)).2.2.1 hNn)).symm
    obtain ⟨S, hS, hgS⟩ := h.exists_slim hγ hr hgW hgF fun n hn ↦ by
      by_cases hNn : N ⊆ n
      · exact hge hn hNn ▸ hfr n hn hNn
      · rw [(hgi.mp (hgv hn)).2.2.2 hNn]
        exact ZFSet.empty_subset _
    exact ⟨S, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hww).mpr ⟨hS.mem, hS.sub⟩, hS⟩, N, hN,
      fun n hn hNn ↦ hge hn hNn ▸ hgS (hgv hn)⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **The slalom property in iterations.** Let the iterands of a countable support iteration of
length `ω₂` be proper and have the Laver property, and let the iteration have the `ℵ₂`-chain
condition and satisfy the continuum hypothesis at every stage before the last. If `𝔡 = ℵ₁` in the
last model, then the slalom property holds there. -/
theorem AllLaver.slalomPropertyIn_of_chStages (hS : AllLaver S) (hAll : CHStages S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hω hω
  obtain ⟨D, hD, hD1, hDs, hDd⟩ := hd
  obtain ⟨β, hβ, hDβ⟩ := hAll.exists_stage_family hG hww
    (hasInjectionIn_trans hww hω aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))) hD
    (fun f hf ↦ (mem_omegaFunsIn.mp (hDs hf)).2.1) hD1
  replace hDβ := hDβ β hβ fun _ h ↦ h
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hloc : Localizes M.carrier (M.extend _ hK).carrier (M.extend _ hG).carrier :=
    laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) β (ZFSet.mem_insert_of_mem _ hβ)
      (isOrdinal_aleph2In.isTransitive _ hβ) G hG
  refine hloc.slalomPropertyIn (upTo_subset hG hβ) (subset_genericExtension _ hK.one_mem)
    (hAll.ch hβ hK)
    ((iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK).symm) fun f hf ↦ ?_
  obtain ⟨r, hr, hfr⟩ := hDd f hf
  exact ⟨r, mem_omegaFunsIn.mpr ⟨TransitiveModel.trans hDβ hr, (mem_omegaFunsIn.mp (hDs hr)).2⟩,
    hfr⟩

/-- **The slalom property in iterations.** Over a model of the continuum hypothesis, let the
iterands of a countable support iteration of length `ω₂` satisfy the isomorphism condition and have
the Laver property. If `𝔡 = ℵ₁` in the last model, then the slalom property holds there. -/
theorem AllLaver.slalomPropertyIn (hS : AllLaver S) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier :=
  hS.slalomPropertyIn_of_chStages (hAll.chStages hCH) hG hd

end TopologyByExample.Forcing.ProperPreservation
