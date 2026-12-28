/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin
public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed

/-!
# Positivity of the possibilities for an open relation

Suppose a ccc forcing offers witnesses on a positive set of tuples.
A maximal antichain of conditions with only a thin set of possibilities
has just one countable set of exceptions. A witness avoiding this set
forces the realized tuples to be positive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureTraces CaptureVertices CaptureRank

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {X m p A : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The tuples for which a witness can be found below a given condition. -/
def PossibleBelow (P : ForcingPoset V) (R : ZFSet.{u} → ZFSet.{u} → Prop) (p t : ZFSet.{u}) :=
  ∃ q ∈ P.P, P.Le q p ∧ R q t

/-- If the possible tuples are positive, this persists below a stronger condition. -/
theorem positive_below (hc : HasCCC V P) (hx : X ∈ V) (hm : m ∈ V)
    (hd : Definable2 V R) (hdown : ∀ q r t, P.Le r q → R q t → R r t)
    (hp : ¬ Thin V X m (PossibleBelow P R p)) :
    ∃ q, P.Le q p ∧ ∀ r ∈ P.P, P.Le r q → ¬ Thin V X m (PossibleBelow P R r) := by
  have hP := P.P_mem
  have ht := tuples_mem _ hx _ hm
  have hposs : Definable2 V (PossibleBelow P R) := by
    unfold PossibleBelow
    zfdef [definable_le P, hd]
  have hfew : Definable1 V fun r ↦ Thin V X m (PossibleBelow P R r) := by
    unfold Thin
    zfdef [definable1_isCountableIn, definable_distinct, definable_avoids, hposs]
  obtain ⟨B, hb, hsub, hmax⟩ := exists_max_antichain_in_subset P
    (sep_mem_of_definable hfew hP) ZFSet.sep_subset
  obtain ⟨hb', hanti⟩ := (mem_antichainsIn P).mp hb
  obtain ⟨D, hD, hs, hcD, h⟩ := thin_union hx hm hb' (hc _ hb' hanti)
    hposs (fun _ hr ↦ (ZFSet.mem_sep.mp (hsub hr)).2)
  obtain ⟨t, ht', he, ha, hq⟩ :=
    (not_not.mp (fun hn ↦ hp (thin_iff.mpr hn))) D hD hs hcD
  obtain ⟨q, _, hqp, hqt⟩ := (ZFSet.mem_sep.mp hq).2
  refine ⟨_, hqp, fun r hr hrq hf ↦ ?_⟩
  obtain ⟨b, hb, w, hw, hwr, hwb⟩ := hmax r (ZFSet.mem_sep.mpr ⟨hr, hf⟩)
  exact h _ ht' he ha ⟨_, hb, w, hw, hwb, hdown _ _ _ (hwr.trans hrq) hqt⟩

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- If positivity of possible tuples persists, the realized set is positive. -/
theorem positive_of_possible (hc : HasCCC M.carrier Q) (hg : IsGeneric Q G)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hd : Definable2 M.carrier R)
    (hp : p ∈ G)
    (h : ∀ r ∈ Q.P, Q.Le r p → ¬ Thin M.carrier X m (PossibleBelow Q R r))
    (ha : ∀ r ∈ G, ∀ t ∈ tuples M.carrier X m, R r t → t ∈ A) :
    Positive (M.extend _ hg).carrier X m A := by
  intro D hD hs hcD
  obtain ⟨B, hB, hbx, hbc, hdb⟩ := cover hc hg hx hD hs hcD
  have hmv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hmv
  have hdef : Definable1 M.carrier fun q ↦ ∃ t ∈ tuples M.carrier X m,
      Distinct m t ∧ Avoids m t B ∧ R q t := by
    zfdef [definable_distinct, definable_avoids, hd]
  obtain ⟨q, hq, ⟨t, ht, hdt, hat, hqt⟩, -⟩ := hg.meets_definable_denseBelow hp hdef
    fun r hr hrp ↦ by
      obtain ⟨t, ht, hdt, hat, hrt⟩ :=
        (not_not.mp (fun hn ↦ h _ hr hrp (thin_iff.mpr hn))) B hB hbx hbc
      obtain ⟨q, hq, hqr, hqt⟩ := (ZFSet.mem_sep.mp hrt).2
      exact ⟨_, hq, hqr, _, ht, hdt, hat, hqt⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  rw [tuples_ext hv hx hm]
  exact ⟨_, ht, hdt, hat.mono hdb, ha _ hq _ ht hqt⟩

end TopologyByExample.Forcing.CaptureEvents
