/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.BlockerBridge
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Model.Elements

/-!
# No exceptional blockers at intermediate stages

Apply the two-filter hypothesis afresh to a proposed obstruction. Choose the model
to contain its names. The two generic extensions share the low part of the sequence
and the stem family, so the common-blocker argument removes all designated rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T U : ZFSet.{u}}
  {G : Set ZFSet.{u}} {hG : IsGeneric P G}

/-- If high rows can be kept out of a second extension through the same condition,
blockers avoiding arbitrary countable sets can avoid the whole sequence. -/
theorem FamilyIn.noBlockers
    (h : FamilyIn T (genericSet P G) (aleph1In M.carrier) U (M.extend _ hG).carrier)
    (ht : T ∈ M.carrier) (hc : HasCCC M.carrier P) (hp : PairsForRows P T) :
    NoBlockers (M.extend _ hG).carrier (ran U) := by
  by_contra hn
  obtain ⟨p, hpg, σ, τ, a, hf⟩ := h.obstruction ht hn
  obtain ⟨θ, K, hk, hl, hpair⟩ := hp
    [P.P, P.le, P.one, powersetIn M.carrier P.P, sepA M.carrier, ZFSet.prod ZFSet.omega (zfNat 2),
      σ.code, τ.code] (by
        simp [P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem, sepA_mem,
          prod_mem omega_mem zfNat_two_mem, σ.mem, τ.mem])
  simp only [List.forall_mem_cons] at hl
  obtain ⟨h₁, h₂, h₃, h₄, ha, hr, hs, ht, -⟩ := hl
  have k : ForcingModel P θ K := ⟨hk.toElemModel, h₁, h₂, h₃, hk.member h₄⟩
  obtain ⟨L, R, hl, hr', hpl, hpr, hagree, hout⟩ := hpair p (hG.subset hpg)
  obtain ⟨hu, hd, ha', hb, hn'⟩ := hf L hl hpl
  obtain ⟨hu', -⟩ := hf R hr' hpr
  obtain ⟨hD, hlo⟩ := agree_rows k hc ha hr hs ht hl hr' (fun q hq ↦ (hagree q hq).mp)
    hu.2.1 hd
  have hlm : M.carrier ⊆ (M.extend _ hl).carrier := subset_genericExtension _ hl.one_mem
  have hrm : M.carrier ⊆ (M.extend _ hr').carrier := subset_genericExtension _ hr'.one_mem
  have hi := inter_mem hk.internal (aleph1In_mem (M := M.carrier))
  obtain ⟨j, hj, hj'⟩ := isCountableIn_of_subset hi hk.internal zfInter_subset_left hk.countable
  apply hn'
  refine blocked_shared (τ.eval_mem hl) (V := (M.extend _ hl).carrier)
    (W := (M.extend _ hr').carrier) (hD.symm ▸ τ.eval_mem hr') hd ha' (hlm hi) (hrm hi)
    zfInter_subset_right (hlm hj) (hrm hj) hj' hu.1 hu'.1 hu.2.1 hu'.2.1
    (fun i h ↦ hlo i (ZFSet.mem_inter.mp h).2 (ZFSet.mem_inter.mp h).1) ?_ hb
  exact fun i hi hn ↦ hout _ hu i hi fun hik ↦ hn (ZFSet.mem_inter.mpr ⟨hik, hi⟩)

assert_standard_axioms FamilyIn.noBlockers

end TopologyByExample.Forcing.FreeQSet
