/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.BlockerCone
public import TopologyByExample.Forcing.FreeHechler.Bridge
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# The shared part of a proposed obstruction

The elementary bridge fixes the set of stems and the family values at all indices
in the submodel. Each is a countable subset of a fixed countable set in the ground
submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {θ K : ZFSet.{u}} {σ τ : P.Name}

/-- Agreement on the model fixes a named family of stems and all low real values
of a named sequence. -/
theorem agree_rows (k : ForcingModel P θ K) (hc : HasCCC M.carrier P)
    (ha : sepA M.carrier ∈ K) (hr : ZFSet.prod ZFSet.omega (zfNat 2) ∈ K)
    (hs : σ.code ∈ K) (ht : τ.code ∈ K)
    (hg : IsGeneric P G) (hh : IsGeneric P H) (hm : ∀ p ∈ K, p ∈ G → p ∈ H)
    (hu : IsInjection (aleph1In M.carrier) (cantorRealsIn (M.extend _ hg).carrier) (σ.eval hg))
    (hd : τ.eval hg ⊆ sepA (M.extend _ hg).carrier) :
    τ.eval hg = τ.eval hh ∧ ∀ i ∈ aleph1In M.carrier, i ∈ K →
      apply (σ.eval hg) i = apply (σ.eval hh) i := by
  obtain ⟨b, he, hf⟩ := k.exists_bridge hc hg hh hm
  have eq (ρ : P.Name) (hρ : ρ.code ∈ K) : b.map (ρ.eval hg) = ρ.eval hh :=
    he _ hρ ρ.isName
  have mem (ρ : P.Name) (hρ : ρ.code ∈ K) : ρ.eval hg ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hρ, ρ.isName, rfl⟩
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have fixed {x A : ZFSet.{u}} (hx : x ∈ genericSubmodel P K G) (hA : A ∈ K)
      (hc : IsCountableIn M.carrier A) (hs : x ⊆ A) : b.map x = x :=
    b.fixed_countable hx
      (isCountableIn_of_subset (b.source.inside hx) (hsub (k.inside hA)) hs
        (hc.in_larger_model hsub))
      (fun y hy ↦ hf y (k.countable_sub hA hc (hs hy)))
  rw [sepA_eq hsub] at hd
  refine ⟨(fixed (mem τ ht) ha ?_ hd).symm.trans (eq τ ht), fun i hi hik ↦ ?_⟩
  · exact isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
      (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)
  have hi' : i ∈ genericSubmodel P K G :=
    ((genericSubmodel_inter_ground M P k.toElemModel k.power k.points k.order k.one
      hg (k.generic hc hg)).mpr hik).1
  have hreal := (mem_cantorRealsIn.mp (apply_mem_codomain hu.1 hi)).2
  have h := fixed (b.source.lookup (mem σ hs) hi') hr
    (isCountableIn_prod omega_mem zfNat_two_mem isCountableIn_omega (isCountableIn_zfNat 2))
    hreal.1
  rw [b.lookup (mem σ hs) hi', eq σ hs, hf _ hik] at h
  exact h.symm

end TopologyByExample.Forcing.FreeQSet
