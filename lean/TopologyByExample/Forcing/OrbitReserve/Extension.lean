/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Launch
public import TopologyByExample.Forcing.Orbit.Profile

/-!
# An extension with a labelled tower

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitShield OrbitTree OrbitPair

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {R D π X z j t c : ZFSet.{u}}

open UniverseProfile

/-- Pass to the common extension by the Cohen real and the scheduled
iteration. A product with the first tree suffices to keep the auxiliary
order ccc. -/
theorem extension (hg : GCHIn M.carrier) (h : Start M.carrier R D π X z j)
    (ht : t ∈ M.carrier) (U : ForcingPoset M.carrier)
    (hpt : t = ∅ → ∀ u ∈ U.P, u = U.one)
    (hi : HasCCC M.carrier (prodPoset (first h) U)) :
    ∃ N : CTM.{u}, ∃ hv : M.carrier ⊆ N.carrier, aleph1In N.carrier = aleph1In M.carrier ∧
      HasCCC N.carrier (U.lift hv) ∧ OrbitUT.LabelledIn N.carrier ∧
      (t = ∅ → FreeOrBoundedIn N.carrier) ∧
      ∀ sh : Bool, (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) →
        (withQSet false true true true true false false sh).Holds N.carrier ∧
          ContinuumEqAleph2In N.carrier := by
  have ha : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  let Q := cohenPoset M.carrier (zfNat 1) ha
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  obtain ⟨_, B, s, hc, hf⟩ := launch hG hg h ht U hpt hi
  obtain ⟨L, hl, -⟩ := exists_generic (M.extend _ hG) (B.poset B.index_top)
    (B.poset B.index_top).one_mem_P
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hn : (M.extend _ hG).carrier ⊆ ((M.extend _ hG).extend _ hl).carrier := B.subset_ext _ hl
  have hw := (B.aleph1_stage _ hl).trans (ccc_aleph1In_eq M Q (cohenPoset_hasCCC ha) hG)
  exact ⟨_, hv.trans hn, hw, lift_hasCCC_of_prod (B.hasCCC _) hc hl, (hf _ hl).1,
    (hf _ hl).2, fun _ ↦ s.profile_of_tree hl⟩

end TopologyByExample.Forcing.OrbitReserve
