/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Labelled
public import TopologyByExample.Forcing.OrbitReserve.Preparation
public import TopologyByExample.Forcing.OrbitReserve.Book
import TopologyByExample.Forcing.Preservation.GCH

/-!
# Adding the Cohen real and running the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitShield OrbitTree OrbitPair

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {R D π X z j t c : ZFSet.{u}}

variable (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
  (trans omega_mem (zfNat_mem_omega 1))) G)

local notation "N" => CTM.extend M _ hG
local notation "V" => CTM.carrier N
local notation "W" => aleph1In V
local notation "C" => cohenReal1 M hG

/-- Start the iteration after one Cohen real. The first tree chooses
the branch and the product hypothesis preserves the auxiliary order. -/
theorem launch (hg : GCHIn M.carrier) (h : Start M.carrier R D π X z j) (ht : t ∈ M.carrier)
    (U : ForcingPoset M.carrier) (hpt : t = ∅ → ∀ u ∈ U.P, u = U.one)
    (hi : HasCCC M.carrier (prodPoset (first h) U)) :
    ∃ p : Orbit.Plan N, ∃ B : Book N, p.Core B ∧
      HasCCC V (prodPoset (B.poset B.index_top) (U.lift (subset_genericExtension _ hG.one_mem))) ∧
      ∀ L, ∀ hl : IsGeneric (B.poset B.index_top) L,
        OrbitUT.LabelledIn (CTM.extend N _ hl).carrier ∧
          (t = ∅ → FreeOrBoundedIn (CTM.extend N _ hl).carrier) := by
  have hv : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have ha : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hc := cohenPoset_hasCCC ha
  have hw : W = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hG
  have hg' := ccc_small_preserves_gchIn M _ hc (hasInjectionIn_trans
    (cohenPoset M.carrier (zfNat 1) ha).P_mem omega_mem aleph1In_mem cohenPoset_one_isCountableIn
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hg hG
  have hs : C ⊆ ZFSet.omega := fun _ hm ↦ ((mem_cohenReal1_iff M hG).mp hm).1
  have hh := gchIn_implies_chIn hg
  have h' := start_cohen hG h
  have hp : first h' = (first h).lift hv := ForcingPoset.ext hw rfl rfl
  have hprod (Q : ForcingPoset V) (hq : Shield M.carrier C Q) :
      HasCCC V (prodPoset Q (prodPoset (first h') (U.lift hv))) := by
    rw [hp]
    exact hq.prod_ccc hG hi
  obtain ⟨p, -, hx, hz, q, he, hu, hQ⟩ := exists_scheme hv hw hh (cohenReal1_mem M hG)
    hs hg' h' (hv ht) (U.lift hv) hpt hprod
  obtain ⟨B, s⟩ := q.exists_run
  refine ⟨p, B, s.core hu, ?_, fun _ hl ↦ ⟨labelled hG hh h hx hz hQ s hu hl,
    fun e ↦ s.freeOrBoundedIn hu (he.trans e) hl⟩⟩
  have h₀ : ∅ ∈ aleph2In V := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hb := s.product hu B.index_top ⟨_, q.visits _ h₀⟩
  exact hasCCC_of_prod (CoherentTree.prod_hasCCC_comm (OrbitCombine.rotate hb))

end TopologyByExample.Forcing.OrbitReserve
