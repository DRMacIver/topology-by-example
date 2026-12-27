/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Capture.Iteration.Basic.BookDef
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Preservation.CountableDecision

/-!
# Uniform countable witnesses for replacements

A rule specifies how an element of a test can be replaced by another.
The available constants and the set to avoid are both countable. For a
ccc order the existence of a sufficient set of constants in each generic
extension is equivalent to one ground set working below every condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces CapturePatterns CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X T B E D D' A I p q t : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable supply of constants suffices to replace each element of a test
in response to any countable set to avoid. -/
def Replaces (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) : Prop :=
  ∃ D ∈ cntSubsetsIn V X, ∀ t ∈ B, ∀ A ∈ cntSubsetsIn V X, ∃ u ∈ B, R D A t u

/-- A definable rule that allows more constants and fewer exclusions. -/
structure Replacement (V : Set ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The rule is first order in all four arguments. -/
  definable : Def4 V R
  /-- Enlarging the supply or shrinking the excluded set preserves a response. -/
  mono : ∀ ⦃D D' A A' t u⦄, D ⊆ D' → A' ⊆ A → R D A t u → R D' A' t u

namespace Replacement

/-- Every request at a condition can be answered below it. -/
def Replies (P : ForcingPoset V) (X T E : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (D p : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, Forces P E p t → ∀ A ∈ cntSubsetsIn V X,
    ∃ r ∈ P.P, P.Le r p ∧ ∃ u ∈ T, Forces P E r u ∧ R D A t u

/-- Every old countable subset is still countable in a larger model. -/
theorem countable_mono (hs : V ⊆ W) (hx : X ∈ V) :
    cntSubsetsIn V X ⊆ cntSubsetsIn W X := by
  intro D hd
  obtain ⟨hd, hdx, f, hf, hi⟩ := (mem_cntSubsetsIn hx).mp hd
  exact (mem_cntSubsetsIn (hs hx)).mpr ⟨hs hd, hdx, _, hs hf, hi⟩

/-- Combine countably many requests for countably many constants. -/
theorem common {S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I) (hs : Definable2 V S)
    (hm : ∀ i ∈ I, ∀ D D', D ⊆ D' → S i D → S i D')
    (h : ∀ i ∈ I, ∃ D ∈ cntSubsetsIn V X, S i D) :
    ∃ D ∈ cntSubsetsIn V X, ∀ i ∈ I, S i D := by
  obtain ⟨D, hd, hdx, hc, hh⟩ := witness_union hi hc hx hs fun i hi ↦ by
    obtain ⟨D, hd, h⟩ := h i hi
    obtain ⟨hd, hdx, hc⟩ := (mem_cntSubsetsIn hx).mp hd
    exact ⟨_, hd, hdx, hc, h⟩
  refine ⟨_, (mem_cntSubsetsIn hx).mpr ⟨hd, hdx, hc⟩, fun i hi ↦ ?_⟩
  obtain ⟨B, -, hs, h⟩ := hh i hi
  exact hm i hi _ _ hs h

/-- Responses persist when constants are added. -/
theorem Replies.mono {P : ForcingPoset V} (h : Replies P X T E R D p)
    (hr : Replacement V R) (hd : D ⊆ D') : Replies P X T E R D' p := by
  intro t ht hf A ha
  obtain ⟨r, hrp, hl, u, hu, hf, h⟩ := h t ht hf A ha
  exact ⟨_, hrp, hl, _, hu, hf, hr.mono hd (fun _ h ↦ h) h⟩

/-- The existence of responses at a given condition is first order. -/
theorem def_replies (hr : Replacement V R) {P : ForcingPoset V} (hx : X ∈ V)
    (ht : T ∈ V) (he : E ∈ V) : Definable2 V (Replies P X T E R) := by
  have hp := P.P_mem
  have hv := cntSubsetsIn_mem hx
  unfold Replies
  bookdef [hr.definable, def_forces P, definable_le P]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- In each generic filter some cone admits a countable supply of old constants. -/
theorem local_replies (hr : Replacement M.carrier R) (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (ht : T ∈ M.carrier) (he : Code P T E) (hg : IsGeneric P G)
    (h : Replaces (M.extend _ hg).carrier X R (eval T E G)) :
    ∃ p ∈ G, ∃ D ∈ cntSubsetsIn M.carrier X, ∀ q ∈ P.P, P.Le q p → Replies P X T E R D q := by
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨D, hd, h⟩ := h
  obtain ⟨hd, hdx, hd'⟩ := (mem_cntSubsetsIn (hs hx)).mp hd
  obtain ⟨B, hb, hbx, hc, hdb⟩ := cover hc hg hx hd hdx hd'
  have hd : Definable1 M.carrier (Replies P X T E R B) := by
    zfdef [hr.def_replies (P := P) hx ht he.mem]
  obtain ⟨p, hp, hp'⟩ := eventually_below hg hd fun q hq t ht' hf A ha ↦ by
    have hte := he.eval_iff.mpr (hf.truth he.mem (trans ht ht') hg hq)
    obtain ⟨u, hu, hh⟩ := h t hte A (countable_mono hs hx ha)
    obtain ⟨r, hrg, hrq, hu⟩ := he.meet hg.toIsFilter hq (he.eval_iff.mp hu)
    exact ⟨_, hg.subset hrg, hrq, _, (he.parts hu).2, he.forces hu,
      hr.mono hdb (fun _ h ↦ h) hh⟩
  exact ⟨_, hp, _, (mem_cntSubsetsIn hx).mpr ⟨hb, hbx, hc⟩, hp'⟩

/-- One supply of old constants suffices at every condition. -/
theorem uniform (hr : Replacement M.carrier R) (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (ht : T ∈ M.carrier) (he : Code P T E)
    (h : ∀ G, ∀ hg : IsGeneric P G, Replaces (M.extend _ hg).carrier X R (eval T E G)) :
    ∃ D ∈ cntSubsetsIn M.carrier X, ∀ p ∈ P.P, Replies P X T E R D p := by
  have hp := P.P_mem
  have hv := cntSubsetsIn_mem hx
  let S p D := ∀ q ∈ P.P, P.Le q p → Replies P X T E R D q
  have hs : Definable2 M.carrier S := by
    unfold S
    zfdef [hr.def_replies (P := P) hx ht he.mem, definable_le P]
  have hd : Definable1 M.carrier fun p ↦ ∃ D ∈ cntSubsetsIn M.carrier X, S p D := by zfdef [hs]
  obtain ⟨I, hi, -, hc', hI, hmeet⟩ := HasCCC.exists_countable_deciding hc hd
    (fun _ _ hl ⟨_, hd, hh⟩ ↦ ⟨_, hd, fun _ hq h ↦ hh _ hq (h.trans hl)⟩)
    fun _ hg ↦ hr.local_replies hc hx ht he hg (h _ hg)
  obtain ⟨D, hd, hh⟩ := common hx hi hc' hs
    (fun _ _ _ _ hsub h _ hq hl ↦ (h _ hq hl).mono hr hsub) hI
  refine ⟨D, hd, fun p hp t ht hf A ha ↦ ?_⟩
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
  obtain ⟨q, hq, hqg⟩ := hmeet _ hg
  obtain ⟨r, hrg, hrp, hrq⟩ := hg.directed hpg hqg
  obtain ⟨s, hs, hsr, hh⟩ := hh _ hq _ (hg.subset hrg) hrq _ ht (hf.mono hrp) _ ha
  exact ⟨_, hs, hsr.trans hrp, hh⟩

/-- Uniform ground responses give replacements even for new sets of exclusions. -/
theorem of_uniform (hr : Replacement M.carrier R) (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (ht : T ∈ M.carrier) (he : Code P T E)
    (hd : D ∈ cntSubsetsIn M.carrier X) (h : ∀ p ∈ P.P, Replies P X T E R D p)
    (hg : IsGeneric P G) : Replaces (M.extend _ hg).carrier X R (eval T E G) := by
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ⟨_, countable_mono hs hx hd, fun t ht' A ha ↦ ?_⟩
  obtain ⟨ha, hax, ha'⟩ := (mem_cntSubsetsIn (hs hx)).mp ha
  obtain ⟨B, hb, hbx, hc, hab⟩ := cover hc hg hx ha hax ha'
  obtain ⟨ht', p, hp, he'⟩ := ZFSet.mem_sep.mp ht'
  have htv := trans ht ht'
  have hdv := trans (cntSubsetsIn_mem hx) hd
  have hev := he.mem
  have defn : Definable1 M.carrier fun r ↦ ∃ u ∈ T, Forces P E r u ∧ R D B t u := by
    bookdef [hr.definable, def_forces P]
  obtain ⟨r, hrG, ⟨u, hu, hf, hh⟩, -⟩ := hg.meets_definable_denseBelow hp defn
    fun q hq hqp ↦ h q hq t ht' ((he.forces he').mono hqp) _
      ((mem_cntSubsetsIn hx).mpr ⟨hb, hbx, hc⟩)
  exact ⟨u, he.eval_iff.mpr (hf.truth he.mem (trans ht hu) hg hrG),
    hr.mono (fun _ h ↦ h) hab hh⟩

end Replacement

end TopologyByExample.Forcing.CaptureEvents
