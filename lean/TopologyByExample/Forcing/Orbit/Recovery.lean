/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Saturate
public import TopologyByExample.Forcing.Boolean.Reading.NiceName

/-!
# Reading the original generic on a countable set of conditions

A single condition anchors a countable list of tests when any translate
containing it has to agree on the list. In that case the orbit filter
alone together with the anchor tells us which tests passed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I A C X Y : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- For every countable ground list there is a member of the filter such that every
allowed translate containing it agrees with the original filter on the list. -/
@[expose] def Anchored (P : ForcingPoset M.carrier) (I A C : ZFSet.{u})
    (G : Set ZFSet.{u}) : Prop :=
  ∀ D ∈ M.carrier, D ⊆ P.P → IsCountableIn M.carrier D →
    ∃ p ∈ G, ∀ g ∈ finSubsetsIn M.carrier I, g ⊆ C → p ∈ move P A g G →
      ∀ q ∈ D, apply (apply A g) q = q

namespace Action

theorem trace (a : Action P I A) (hc : C ∈ M.carrier) (hG : IsGeneric P G)
    (ha : Anchored P I A C G) (hx : X ∈ M.carrier) (hs : X ⊆ P.P)
    (hx' : IsCountableIn M.carrier X) :
    ZFSet.sep (· ∈ G) X ∈ (M.extend _ (a.sat_generic hc hG)).carrier := by
  let L := genericSet (a.preorder hc) (saturation P I A C G)
  let V := M.extend _ (a.sat_generic hc hG)
  have hmv : M.carrier ⊆ V.carrier := subset_genericExtension _ (a.sat_generic hc hG).one_mem
  have hL : L ∈ V.carrier := genericSet_mem_genericExtension _ (a.sat_generic hc hG).toIsFilter
  obtain ⟨p, hp, h⟩ := ha X hx hs hx'
  have hpm := hmv (trans P.P_mem (hG.subset hp))
  have hl := hmv P.le_mem
  let Z := ZFSet.sep (fun q ↦ ∃ r ∈ L, P.Le r p ∧ P.Le r q) X
  have hz : Z ∈ V.carrier := sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef) (hmv hx)
  have eq : ZFSet.sep (· ∈ G) X = Z := by
    refine ZFSet.ext fun q ↦ ?_
    unfold Z
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hq ↦ ⟨fun hq' ↦ ?_, ?_⟩
    · obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq'
      exact ⟨r, (mem_genericSet (a.sat_generic hc hG).subset).mpr
        (a.sub_sat hG hr), hrp, hrq⟩
    rintro ⟨r, hr, hrp, hrq⟩
    obtain ⟨g, hg, hgc, hrg⟩ := (mem_genericSet (a.sat_generic hc hG).subset).mp hr
    have h' := a.generic hg hG
    have hq' := (h'.upward hrg (hs hq) hrq).2
    rwa [h g hg hgc (h'.upward hrg (hG.subset hp) hrp) q hq] at hq'
  exact eq.symm ▸ hz

/-- No new subsets of countable ground sets are added between the two extensions. -/
theorem recover (a : Action P I A) (hc : C ∈ M.carrier) (hG : IsGeneric P G)
    (hccc : HasCCC M.carrier P) (ha : Anchored P I A C G) (hx : X ∈ M.carrier)
    (hcx : IsCountableIn M.carrier X) (hy : Y ∈ (M.extend _ hG).carrier) (hs : Y ⊆ X) :
    Y ∈ (M.extend _ (a.sat_generic hc hG)).carrier := by
  let V := M.extend _ (a.sat_generic hc hG)
  have hmv : M.carrier ⊆ V.carrier := subset_genericExtension _ (a.sat_generic hc hG).one_mem
  obtain ⟨τ, rfl⟩ := (ForcingPoset.Name.mem_extension_iff hG).mp hy
  obtain ⟨b, hb⟩ := τ.exists_nice hx
  have hd : dom b.relation ⊆ P.P := by
    intro p hp
    obtain ⟨x, h⟩ := mem_dom.mp hp
    exact (ZFSet.pair_mem_prod.mp (b.relation_subset h)).1
  have hd' := dom_mem b.relation_mem
  have ht := a.trace hc hG ha hd' hd (hasInjectionIn_trans hd' b.relation_mem omega_mem
    (hasInjectionIn_domain b.relation_mem) (b.countable_relation hccc hcx))
  have hm := hmv b.mem
  let Z := ZFSet.sep (fun x ↦ ∃ p ∈ ZFSet.sep (· ∈ G) (dom b.relation), p ∈ apply b.table x) X
  have hz : Z ∈ V.carrier := sep_mem_of_definable (by zfdef) (hmv hx)
  have eq : b.asName.eval hG = Z := by
    refine ZFSet.ext fun x ↦ ?_
    unfold Z
    rw [b.mem_eval, ZFSet.mem_sep]
    exact and_congr_right fun hx' ↦ ⟨fun ⟨p, hp, h⟩ ↦
      ⟨p, ZFSet.mem_sep.mpr ⟨mem_dom.mpr ⟨x, b.mem_relation.mpr ⟨hx', h⟩⟩, hp⟩, h⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, (ZFSet.mem_sep.mp hp).2, h⟩⟩
  rw [hb, ZFSet.inter_eq_right_of_subset hs] at eq
  exact eq.symm ▸ hz

end Action

end TopologyByExample.Forcing.Orbit
