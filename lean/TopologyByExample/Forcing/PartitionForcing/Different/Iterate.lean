/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.PartitionForcing.Different.Bounding
public import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.ProperPreservation.Covering.Iterate
import Mathlib.Data.Set.Finite.Lattice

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

open TransitiveModel PPointLimit ProperPreservation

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

/-- A relation whose sections are finite of any size is a sequence of finite sets. -/
private theorem sized_prod {V : Set ZFSet.{u}} {X S : ZFSet.{u}} :
    Covering.Sized V (ZFSet.prod ZFSet.omega ZFSet.omega) X S ↔ Fat V X S :=
  ⟨fun h ↦ ⟨h.mem, h.sub, h.finite⟩, fun h ↦ ⟨h.mem, h.sub, fun n ↦ ⟨(slice S n).ncard,
    ⟨_, le_rfl, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩,
      (h.fin n).cast_ncard_eq.ge⟩⟩⟩

/-- A sequence of finite sets in the extension is covered by one of the ground model. -/
theorem Bounding.cover {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W)
    (hs : Bounding V W) {X U : ZFSet.{u}} (hX : X ∈ V) (hU : Fat W X U) :
    ∃ T, Fat V X T ∧ U ⊆ T := by
  have h : Covering.Catches (Covering.finiteSets V) (fun _ ↦ True) V W :=
    Covering.catches_true.mpr fun _ hγ X hX f hf hfun ↦ by
      obtain ⟨S, hS, hfS⟩ := hs X hX f hf hfun
      exact ⟨S, hγ ▸ sized_prod.mpr hS, hfS⟩
  obtain ⟨T, hT, hUT⟩ := h.cover (σ := ZFSet.prod ZFSet.omega ZFSet.omega) subset_rfl hVW rfl
    (prod_mem omega_mem omega_mem) (fun _ a b _ _ ↦ ⟨a * b, le_rfl,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩) hX (prod_mem omega_mem hX)
    trivial (sized_prod.mpr hU) hU.sub
  exact ⟨T, sized_prod.mp hT, hUT⟩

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
  intro β hβ G hG X hX f hf hfun
  have h := Covering.catches_iteration (𝒲 := Covering.finiteSets M.carrier) (Covering.noBound _)
    (fun _ ↦ rfl) hprop (fun γ hγ K hK H hH ↦ by
      rintro _ rfl X hX _ _ _ _ f hf hfun _
      obtain ⟨S, hS, hfS⟩ := hS γ hγ K hK H hH X (subset_genericExtension _ hK.one_mem hX) f hf hfun
      exact ⟨S, sized_prod.mpr hS, hfS⟩) hβ hG
  obtain ⟨S, hS, hfS⟩ := Covering.catches_true.mp h _ rfl X hX f hf hfun
  exact ⟨S, sized_prod.mp hS, hfS⟩

/-- **Souslin trees in iterations.** A countable support iteration of proper posets preserves a
Souslin tree if each iterand preserves it over the preceding model. -/
theorem souslin_iteration_of_step (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
          IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  ProperPreservation.extension_induction (C := fun N ↦ IsBinarySouslinTreeIn N.carrier T) hTS
    (fun γ hγ K hK h H hH ↦ hS γ hγ K hK H hH h)
    fun _ _ hne hl ih _ hG ↦ souslin_limit hprop hT hTS hne hl ih hG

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
