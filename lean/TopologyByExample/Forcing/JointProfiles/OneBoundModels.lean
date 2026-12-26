/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Layer007
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# Localisation below one bound in extensions

Let `W` be an extension of a model `V` of the continuum hypothesis with the same `ω₁`. If all
functions of `W` below a function `b` of `V` are captured by slaloms of `V` whose width `c` is much
smaller than `b`, then localisation below one bound holds in `W`. This applies to extensions which
localise functions for the bounds and the widths of the splitting posets of an uncountable `Q`-set.
The principle remains true in extensions with the same reals and the same `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Filter

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing CreatureQSet ProperPreservation

variable {M V W N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] [TransitiveModel W]
  [TransitiveModel N]

omit [TransitiveModel V] in
private theorem Width.apply_eq {c : ℕ → ℕ} {γ : ZFSet.{u}} (h : Width V c γ) (n : ℕ) :
    apply γ (zfNat n) = zfNat (c n) :=
  apply_eq_of_mem (isFunction_of_isFunc h.func) (h.val n)

/-- If the functions below `b` in an extension of a model `V` of the continuum hypothesis with the
same `ω₁` are captured by slaloms of `V` of a much smaller width, then localisation below one bound
holds in the extension. -/
theorem oneBoundLocalizationIn_of_slaloms (hVW : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) {c b : ℕ → ℕ} {γ β : ZFSet.{u}} (hγ : Width V c γ)
    (hβ : Width V b β) (hcb : ∀ k, ∀ᶠ n in atTop, 2 ^ 2 ^ (k * c n) ≤ b n)
    (h : ∀ g ∈ W, ZFSet.IsFunc ZFSet.omega ZFSet.omega g →
      (∀ n m : ℕ, ZFSet.pair (zfNat n) (zfNat m) ∈ g → m ≤ b n) →
        ∃ S, Slim V ZFSet.omega c S ∧ g ⊆ S) : OneBoundLocalizationIn W := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hww := prod_mem hω hω
  have hP := powersetIn_mem hww
  have hF := sep_mem_of_definable (definable_slim hγ hω) hP
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hF hP aleph1In_mem
    (hasInjectionIn_of_subset hF ZFSet.sep_subset) (hasInjectionIn_trans hP (powersetIn_mem hω)
      aleph1In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn hww hω
        hasInjectionIn_omega_prod_omega) hCH)
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hVW hγ.mem, hγ.func⟩, β,
    mem_omegaFunsIn.mpr ⟨hVW hβ.mem, hβ.func⟩, fun k hk ↦ ?_, _, hVW hF, ⟨i, hVW hi, h1 ▸ hinj⟩,
    fun T hT n hn a ha _ hak ↦ ?_, fun g hg hgb ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hcb k)
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [Width.apply_eq hγ, Width.apply_eq hβ, hasInjectionIn_powersetIn_powersetIn]
    exact hm n (zfNat_subset_iff.mp hmn)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [Width.apply_eq hγ]
    refine (hasInjectionIn_iff_size ha (TransitiveModel.trans omega_mem (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
    rw [size_zfNat]
    exact (Set.encard_le_encard fun k hk ↦ hak k hk).trans ((ZFSet.mem_sep.mp hT).2.bound n)
  · obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
    have hgi := isFunction_of_isFunc hgf
    obtain ⟨S, hS, hgS⟩ := h g hgW hgf fun n m hnm ↦ by
      have := hgb _ (zfNat_mem_omega n)
      rw [apply_eq_of_mem hgi hnm, Width.apply_eq hβ] at this
      exact zfNat_subset_iff.mp this
    exact ⟨S, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hww).mpr ⟨hS.mem, hS.sub⟩, hS⟩, fun n hn ↦
      hgS (pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn))⟩

/-- An extension with the same reals and the same `ω₁` keeps localisation below one bound. -/
theorem SameReals.oneBoundLocalizationIn (h : SameReals M N) (hM : OneBoundLocalizationIn M) :
    OneBoundLocalizationIn N := by
  have up {a b : ZFSet.{u}} (hi : HasInjectionIn M a b) : HasInjectionIn N a b :=
    let ⟨i, hi, hi'⟩ := hi
    ⟨i, h.subset hi, hi'⟩
  obtain ⟨w, hw, b, hb, ho, F, hF, hF1, hFT, hFg⟩ := hM
  refine ⟨w, h.funs ▸ hw, b, h.funs ▸ hb, fun k hk ↦ ?_, F, h.subset hF, h.aleph1 ▸ up hF1,
    fun T hT n hn a ha haω hak ↦ ?_, fun g hg ↦ hFg g (h.funs ▸ hg)⟩
  · obtain ⟨m, hm, ho⟩ := ho k hk
    refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
    have := ho n hn hmn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn)
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hb).2 hn)
    rw [ha, hd, hasInjectionIn_powersetIn_powersetIn] at this ⊢
    exact this
  · have hTM : T ∈ M := TransitiveModel.trans hF hT
    have hnM : n ∈ M := TransitiveModel.trans omega_mem hn
    have hs : ZFSet.sep (fun k ↦ ZFSet.pair n k ∈ T) ZFSet.omega ∈ M :=
      sep_mem_of_definable (by zfdef) omega_mem
    exact hasInjectionIn_trans ha (h.subset hs)
      (h.subset (TransitiveModel.trans omega_mem
        (apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn)))
      (hasInjectionIn_of_subset ha fun k hk ↦ ZFSet.mem_sep.mpr ⟨haω hk, hak k hk⟩)
      (up (hFT T hT n hn _ hs (fun k hk ↦ (ZFSet.mem_sep.mp hk).1)
        fun k hk ↦ (ZFSet.mem_sep.mp hk).2))

/-- The relation of the numbers at most `b n`. -/
theorem exists_below {b : ℕ → ℕ} {β : ZFSet.{u}} (hβ : Width V b β) :
    ∃ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      ∀ n m : ℕ, ZFSet.pair (zfNat n) (zfNat m) ∈ F ↔ m ≤ b n := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have := hβ.mem
  refine ⟨ZFSet.pairSep (fun n m ↦ ∃ k ∈ ZFSet.omega, ZFSet.pair n k ∈ β ∧ m ⊆ k) ZFSet.omega
    ZFSet.omega, pairSep_mem (by zfdef) hω hω, fun z hz ↦ ?_, fun n m ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨_, -, _, -, he, k, -, hk, hmk⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hβ.eq hk] at hmk
    exact zfNat_subset_iff.mp hmk
  · exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega m, rfl, _,
      zfNat_mem_omega _, hβ.val n, zfNat_subset_iff.mpr h⟩

/-- **Localisation below one bound from the splitting posets.** An extension with the same `ω₁` of a
model of the continuum hypothesis, which localises functions for the widths and the bounds of the
parameters, has localisation below one bound. -/
theorem CreatureQSet.LocalizesIn.oneBoundLocalizationIn
    (h : LocalizesIn (widths M) (CreatureQSet.Bound M) M W) (hMW : M ⊆ W) (hCH : CHIn M)
    (h1 : aleph1In W = aleph1In M) : OneBoundLocalizationIn W := by
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M) Num.primrec_s'
  have hb : CreatureQSet.Bound M fun n ↦ 2 ^ 2 ^ Num.P n := bound_P.pow.pow
  obtain ⟨β, hβ⟩ := hb.1
  obtain ⟨φ, hφ⟩ := hb.pow.1
  refine oneBoundLocalizationIn_of_slaloms hMW hCH h1 hσ hβ (fun k ↦ ?_) fun g hg hgf hgb ↦ ?_
  · filter_upwards [eventually_ge_atTop k] with n hn
    refine Nat.pow_le_pow_right two_pos (Nat.pow_le_pow_right two_pos ?_)
    have h1 := Num.lt_s' n
    rw [← Num.s'_pow n, pow_succ]
    exact Nat.mul_le_mul_right _ ((by omega : k ≤ Num.s' n).trans (Nat.le_self_pow (by omega) _))
  · obtain ⟨F, hF, hFs, hFi⟩ := exists_below hβ
    refine h _ σ hσ grows_s' (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' _
      omega_mem F hF hFs ⟨_, hb.pow, fun n ↦ ?_⟩ g hg hgf fun z hz ↦ ?_
    · refine (Set.encard_le_encard (t := {x | x ∈ zfNat (2 ^ 2 ^ 2 ^ Num.P n)})
        fun m hm ↦ ?_).trans (size_zfNat _).le
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hFs hm)).2
      exact zfNat_mem_iff.mpr (((hFi n m).mp hm).trans_lt Nat.lt_two_pow_self)
    · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact (hFi n m).mpr (hgb n m hz)

end TopologyByExample.Forcing
