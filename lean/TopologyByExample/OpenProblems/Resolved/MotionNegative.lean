/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.Resolved.MotionProfile
import TopologyByExample.OpenProblems.Resolved.MotionColor
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib.Data.Finsupp.Fintype
import Mathlib.Data.Finsupp.Encodable

/-!
# A periodic uncountable group with discontinuous compact-open operations

If all compact sets are finite and the translations on an abelian group are
continuous, then compact-open composition and inversion would make the original
space a topological group. Every countable T₁ topological group is totally disconnected.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.Resolved.ContactRigid
open TopologyByExample.OpenProblems.Resolved.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion

section Translations

variable {A : Type} [AddCommGroup A] [TopologicalSpace A]
    (hc : ∀ v : A, Continuous (fun x : A ↦ v + x))

private def tr (t : A) : A ≃ₜ A where
  toFun x := t + x
  invFun x := -t + x
  left_inv _ := neg_add_cancel_left _ _
  right_inv _ := add_neg_cancel_left _ _
  continuous_toFun := hc t
  continuous_invFun := hc (-t)

include hc in
public theorem regular_of_translations [T1Space A]
    (hfin : ∀ S : Set A, IsCompact S → S.Finite) (h : CompactOpenHomeoGroup A) :
    T35Space A := by
  let : TopologicalSpace (A ≃ₜ A) := compactOpenHomeoTopology A
  have hs : Continuous (tr hc) := by
    refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr ?_)
    intro S hS U hU
    have he : {t | MapsTo ((tr hc t).toContinuousMap) S U} =
        ⋂ x ∈ S, {t | t + x ∈ U} := by
      ext t
      exact ⟨fun ht ↦ mem_iInter₂.mpr fun _ hx ↦ ht hx,
        fun ht _ hx ↦ mem_iInter₂.mp ht _ hx⟩
    change IsOpen {t | MapsTo ((tr hc t).toContinuousMap) S U}
    rw [he]
    refine (hfin S hS).isOpen_biInter fun x _ ↦ ?_
    have h' : Continuous (fun t : A ↦ t + x) := by simpa [add_comm] using hc x
    exact hU.preimage h'
  have eval : Continuous (fun f : C(A, A) ↦ f 0) := continuous_eval_const _
  have ev : Continuous (fun f : A ≃ₜ A ↦ f 0) :=
    eval.comp
      (show Continuous (fun f : A ≃ₜ A ↦ f.toContinuousMap) from continuous_induced_dom)
  have comp := ev.comp (h.continuous_comp.comp
    ((hs.comp continuous_snd).prodMk (hs.comp continuous_fst)))
  have add : Continuous (fun p : A × A ↦ p.1 + p.2) := by
    change Continuous (fun p : A × A ↦ p.1 + (p.2 + 0)) at comp
    simpa only [add_zero] using comp
  have neg : Continuous (fun x : A ↦ -x) := by
    have h' := ev.comp (h.continuous_symm.comp hs)
    change Continuous (fun x : A ↦ -x + 0) at h'
    simpa only [add_zero] using h'
  have : ContinuousAdd A := ⟨add⟩
  have : ContinuousNeg A := ⟨neg⟩
  have : IsTopologicalAddGroup A := ⟨⟩
  let : UniformSpace A := IsTopologicalAddGroup.rightUniformSpace A
  exact @T35Space.mk _ _ inferInstance UniformSpace.toCompletelyRegularSpace

include hc in
public theorem negative [Countable A] [Nontrivial A] [T1Space A] [PreconnectedSpace A]
    (hfin : ∀ S : Set A, IsCompact S → S.Finite) : ¬ CompactOpenHomeoGroup A := by
  intro h
  have : T35Space A := regular_of_translations hc hfin h
  have hn : (Set.univ : Set A).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl isPreconnected_univ
  obtain ⟨x, y, hxy⟩ := exists_pair_ne A
  exact hxy (hn (mem_univ x) (mem_univ y))

end Translations

public theorem free {I K : Type} [Field K] [Nonempty I] {p : Filter I}
    [TopologicalSpace (V I K)] (hc : ∀ g : actionOn p K, Continuous (fun x : V I K ↦ g • x)) :
    ¬ HomeomorphismFixedPointProperty (V I K) := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (0 : V I K)
  obtain ⟨x, hx⟩ := h.out (tr (fun v ↦ hc (translation p v)) a)
  exact ha (add_right_cancel ((show a + x = x from hx).trans (zero_add x).symm))

/-- TBE-OP-6270. An uncountable periodic affine action with no compact-open group. -/
public theorem op6270 : HomeomorphismProfile00001011101100001101000 := by
  have : Countable F := countable_field
  obtain ⟨c, hp, -⟩ := patterns_exists F
  have r := rich hp
  obtain ⟨t, ht, hconn, hc, he, hm, _, _, _, hf⟩ :=
    decorated_rich r (separates two r) (of_two two) (0 : X F) ∅ (by simp) (by simp)
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, hgrp⟩ :=
    properties (uncountable F) (fun _ _ ↦ faithful) two hm period hc he
  exact ⟨X F, t, htwo, htor, hnc, ht, hconn, hnm, hcnt,
    negative (fun v ↦ hc (shift v)) (hf rfl), free hc, hslh, hcdh, hgrp⟩

end TopologyByExample.OpenProblems.Resolved.Motion
