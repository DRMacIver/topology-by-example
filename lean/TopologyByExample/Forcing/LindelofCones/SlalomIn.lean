/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.Layer018

/-!
# The slalom property in transitive models

The slalom property for a transitive model `M` says that `M` has a set of slaloms which injects
into the first uncountable ordinal of `M` and captures each function in `M`. If each function of an
extension `W` of a model `V` of CH is captured by a slalom in `V`, and both models have the same
first uncountable ordinal, then the slaloms in `V` show the slalom property in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

/-- In the model there is a set `D` of size at most `ℵ₁` of slaloms, subsets `S` of `ω × ω` whose
section at each `n` has at most `n + 1` elements, such that each function from `ω` to `ω` is
captured by a member of `D` at almost all places. -/
def SlalomPropertyIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, HasInjectionIn M D (aleph1In M) ∧
    (∀ S ∈ D, S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
      HasInjectionIn M (ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ S) ZFSet.omega) (insert n n)) ∧
    ∀ f ∈ omegaFunsIn M, ∃ S ∈ D, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      ZFSet.pair n (apply f n) ∈ S

namespace PartitionForcing

/-- If all functions in an extension of a model of CH are captured by slaloms in the model, and the
extension has the same first uncountable ordinal, then the slalom property holds in the
extension. -/
theorem Slalom.slalomPropertyIn {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) (hCH : CHIn V) (h1 : aleph1In W = aleph1In V) (hs : Slalom V W) :
    SlalomPropertyIn W := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega.{u} ∈ V := prod_mem hw hw
  have hV (k : ℕ) : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  have hD : ZFSet.sep (Slim V ZFSet.omega (fun n ↦ n + 1))
      (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ V :=
    sep_mem_of_definable (definable_slim hγ hw) (powersetIn_mem hww)
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hD (powersetIn_mem hww) aleph1In_mem
    (hasInjectionIn_of_subset hD ZFSet.sep_subset)
    (hasInjectionIn_trans (powersetIn_mem hww) (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hww hw
        (hasInjectionIn_infinite_ord_prod_omega hw isOrdinal_omega fun _ h ↦ h)) hCH)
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
  · obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
    obtain ⟨S, hS, hfS⟩ := hs _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hw f
      hfW hfF
    refine ⟨S, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hww).mpr ⟨hS.mem, hS.sub⟩, hS⟩, ∅,
      ZFSet.omega_zero, fun n hn _ ↦ hfS ?_⟩
    exact pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn)

end PartitionForcing

end TopologyByExample.Forcing
