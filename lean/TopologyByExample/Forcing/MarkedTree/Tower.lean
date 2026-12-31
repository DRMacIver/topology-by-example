/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Stages
public import TopologyByExample.Forcing.TowerPoints.Reflect

/-!
# Tower tasks preserve reflection

The common finite set of natural numbers determines a centred piece of
the tower order. It is in every elementary submodel, even for an extension
whose promises are outside that submodel. Reflect the possibility of a
table entry with a refinement in this piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit ProperIteration TowerPoints PartitionTight
open BoundedQSet PartitionForcing StageReflect

namespace Tower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W c g T : ZFSet.{u}}
  (hW : W ∈ V) (hc : c ∈ V) (hg : g ∈ V)

private theorem compatible {s F G : ZFSet.{u}}
    (hp : ZFSet.pair s F ∈ (promise hW hc hg).P)
    (hq : ZFSet.pair s G ∈ (promise hW hc hg).P) :
    (promise hW hc hg).Compat (ZFSet.pair s F) (ZFSet.pair s G) := by
  obtain ⟨hs, hF⟩ := ZFSet.pair_mem_prod.mp hp
  have hG := (ZFSet.pair_mem_prod.mp hq).2
  have hu := union_mem_finSubsetsIn hW hF hG
  exact ⟨ZFSet.pair s (F ∪ G), ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩,
    (promise_le hW hc hg).mpr ⟨hs, hu, hs, hF, subset_rfl,
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h e ↦ (e h).elim⟩,
    (promise_le hW hc hg).mpr ⟨hs, hu, hs, hG, subset_rfl,
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h e ↦ (e h).elim⟩⟩

/-- Every order adding a pseudointersection to a family indexed by countable
ordinals is stable for the marked tree. -/
theorem stable (hs : W ⊆ aleph1In V) : Stable T (promise hW hc hg) := by
  intro θ K L h δ H hpow hp hl hph hlh h1 hheight _ hrel p hp' hpk
  obtain ⟨q, hqp, hqg, hqm⟩ := promise_pic hW hc hg hs θ K L h H hpow hp hl hph hlh _ hp' hpk
  refine ⟨q, hqp, hqg, hqm, ?_⟩
  let P := promise hW hc hg
  have hm : Model V θ K := ⟨H.mem, H.regular, H.large, H.left⟩
  have hδ : δ ∈ aleph1In V := by
    exact hheight ▸ hm.height_mem
  intro D hD u hu hud v hv _ hvu
  obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨-, hsub, hfin⟩ := (mem_finSubsetsIn omega_mem).mp hs
  have hsk := hm.finite_mem hp hfin.finite fun _ hn ↦
    hm.countable_subset (hm.omega_mem hp) isCountableIn_omega (hsub hn)
  let X := ZFSet.sUnion (ZFSet.sUnion P.P)
  have hx : X ∈ K := hm.sUnion_mem (hm.sUnion_mem hp)
  have he : ∃ a, a ∈ K := ⟨_, hD⟩
  let R := fun a ↦ ∃ t ∈ P.P, ZFSet.pair t a ∈ D ∧
    ∃ w ∈ P.P, ZFSet.pair w t ∈ P.le ∧ ∃ G ∈ X, w = ZFSet.pair s G
  have ht : ZFSet.sep R (aleph1In V) ∈ K := sep_mem_model hm h1 (by unfold R; bdef he)
  have hd : δ ∈ ZFSet.sep R (aleph1In V) := ZFSet.mem_sep.mpr
    ⟨hδ, _, hu, hud, _, hv, hvu, _, snd_mem_sUnion_sUnion hv, rfl⟩
  obtain ⟨a, ha, had⟩ := hrel _ ht hd
  obtain ⟨-, t, ht, hta, w, hw, hwt, G, -, rfl⟩ := ZFSet.mem_sep.mp had
  obtain ⟨r, hr, hrv, hrw⟩ := compatible hW hc hg hv hw
  exact ⟨_, ha, _, ht, hta, _, hr, hrv, hrw.trans hwt⟩

variable {M : CTM.{u}} {b : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- Tower tasks in an iteration with the indicated cardinal preservation. -/
theorem not_tower_final (hb : b ∈ M.carrier) (hbk : IsBookkeeping M b)
    (hS : Bounds S) (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (ht : TasksOccur (TowerPoints.described M.carrier) hb S (∅ ∈ ·))
    (hG : IsGeneric (full S) G) : ¬ TowerNumberEqAleph1In (finalModel hG).carrier := by
  rintro ⟨T, hT, htow⟩
  rw [hS.preserves hG] at htow
  obtain ⟨c, hc, h0, hn, α, hα, he⟩ := TowerPoints.exists_code hS.cc hPs hG hT htow
  obtain ⟨β, hβ, hαβ, hbβ, htask⟩ := ht c hc h0 hn α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbk.1) hbβ
  have hK := generic_upTo hG hβ
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsub'⟩ := htask _ hK H hH
  exact not_tower (hN aleph1In_mem) (hN (entry_mem hb (trans aleph2In_mem hβ)))
    (genericSet_mem_genericExtension _ hK.toIsFilter) hH' (stage_subset hG hβ)
    (hsub (hsub' (genericSet_mem_genericExtension _ hH'.toIsFilter)))
    ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩ (he β hβ hαβ) htow

end Tower

end TopologyByExample.Forcing.MarkedTree
