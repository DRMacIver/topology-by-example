/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.BoundingLimit
public import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Data.Set.Finite.Lattice
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import all TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import all TopologyByExample.Forcing.Examples.DominatingNumberBase

/-!
# Preservation of bounding extensions and of Souslin trees

An extension is bounding if every function in it from the natural numbers to a set of the ground
model is contained in a sequence of finite sets of the ground model. We show that a countable
support iteration of proper posets is bounding if each iterand gives a bounding extension of the
preceding model. Similarly, the iteration preserves a Souslin tree if each iterand does.

Over a model of CH, a bounding extension with the same `ω₁` satisfies `𝔡 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

/-- Extensions with the slalom property are bounding. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Slalom.bounding
    {V W : Set ZFSet.{u}} [TransitiveModel V] (h : Slalom V W) : Bounding V W := by
  intro X hX f hf hfun
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨S, hS, hfS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ show k ≤ n + 1 by omega⟩)
    (fun n ↦ show 1 ≤ n + 1 by omega) X hX f hf hfun
  exact ⟨S, ⟨hS.mem, hS.sub, fun n ↦ Set.finite_of_encard_le_coe (hS.bound n)⟩, hfS⟩

section Iteration

variable {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Bounding iterations.** A countable support iteration of proper posets is bounding if each
iterand gives a bounding extension of the preceding model. -/
theorem bounding_iteration (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Bounding (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      Bounding M.carrier (M.extend _ hG).carrier := by
  refine stage_induction (fun _ _ hG ↦ (slalom_zero hG).bounding) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ bounding_limit hprop hne hl (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have := (M.extend _ hK).model
  exact Bounding.trans (W := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
    (ih K hK) (hS γ hγ K hK H hH)

/-- **Souslin trees in iterations.** A countable support iteration of proper posets preserves a
Souslin tree if each iterand preserves it over the preceding model. -/
theorem souslin_iteration_of_step (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
          IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine stage_induction (fun _ _ hG ↦ souslin_zero hprop hT hTS hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ souslin_limit hprop hT hTS hne hl
      (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  have hs := hS γ hγ K hK H hH (ih K hK)
  revert hs
  generalize M.extend _ hJ = A at he ⊢
  generalize (M.extend _ hK).extend _ hH = B at he ⊢
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  obtain rfl : A = B := he
  exact id

end Iteration

section Cardinals

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {f : ZFSet.{u}}

/-- Every function of a bounding extension is dominated by one of the ground model. -/
theorem Bounding.dominated (hs : Bounding V W) (hf : f ∈ omegaFunsIn W) :
    ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨S, hS, hfS⟩ := hs _ hw f hfW hfF
  have hSm := hS.mem
  obtain ⟨g, hg, hgF, hgs⟩ := exists_selector_of_definable hw hw
    (P := fun n b ↦ ∀ x ∈ ZFSet.omega, ZFSet.pair n x ∈ S → x ∈ b) (by zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, hb⟩ := ((hS.fin n).preimage zfNat_injective.injOn).bddAbove
      refine ⟨_, zfNat_mem_omega (b + 1), fun x hxw hx ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxw
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hb hx))
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgF⟩, fun n hn ↦ hgs n hn _ (apply_mem_codomain hfF hn)
    (hfS (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn)))⟩

/-- Bounding extensions of a model of CH satisfy `𝔡 = ℵ₁` if they have the same `ω₁`. -/
theorem Bounding.dominatingNumberEqAleph1In (hVW : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (hs : Bounding V W) : DominatingNumberEqAleph1In W := by
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    aleph1In_mem (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hCH
  refine ⟨omegaFunsIn V, hVW omegaFunsIn_mem, ⟨i, hVW hi, h1 ▸ hinj⟩, fun f hf ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨h, hf⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨hVW h, hf⟩
  · obtain ⟨g, hg, hfg⟩ := hs.dominated hf
    exact ⟨g, hg, ∅, ZFSet.omega_zero, fun n hn _ ↦ (isOrdinal_omega.mem
      (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn)).isTransitive _ (hfg n hn)⟩

end Cardinals

end TopologyByExample.Forcing.PartitionForcing.Different
