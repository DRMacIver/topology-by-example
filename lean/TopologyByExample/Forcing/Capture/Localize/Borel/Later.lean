/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Pure.CoverCuts
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Seen
public import TopologyByExample.Forcing.Capture.Localize.Borel.Dependence

/-!
# Finding a later witness to a Borel event

The cuts need only cover a support of the event. First restrict a
witness to the supremum of the cuts. On the remaining domain the
guide can disagree with the pattern only finitely often, so from
some cut onwards the witness is a pure one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

section

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- The supremum of the cuts, described by the first uncovered coordinate. -/
theorem coverage (h : Cuts M.carrier i δ x) (ho : δ.IsOrdinal) :
    (∀ k ∈ δ, ∃ n ∈ ZFSet.omega, k ∈ apply x n) ∨
    ∃ j ∈ δ, (∀ n ∈ ZFSet.omega, apply x n ⊆ j) ∧
      ∀ k ∈ j, ∃ n ∈ ZFSet.omega, k ∈ apply x n := by
  by_cases hc : ∀ k ∈ δ, ∃ n ∈ ZFSet.omega, k ∈ apply x n
  · exact .inl hc
  right
  push Not at hc
  obtain ⟨j, hj, hn⟩ := hc
  induction j using ZFSet.inductionOn with
  | h j ih =>
    by_cases hv : ∀ k ∈ j, ∃ n ∈ ZFSet.omega, k ∈ apply x n
    · exact ⟨_, hj, fun n ha ↦ ((ho.mem hj).mem_or_subset (ho.mem
        (h.inside _ ha))).resolve_left (hn n ha), hv⟩
    push Not at hv
    obtain ⟨k, hk, hn⟩ := hv
    exact ih _ hk (ho.isTransitive _ hj hk) hn

/-- Every condition with covered domain matches from some cut onwards. -/
theorem later_match (h : Cuts M.carrier i δ x) (hs : C.Pattern i s)
    (hp : C.Valid δ p) (hi : i ∈ M.carrier)
    (hc : ∀ k ∈ dom p, ∃ n ∈ ZFSet.omega, k ∈ apply x n) :
    ∃ n ∈ ZFSet.omega, Matches (apply x n) δ s p C.indices := by
  have hu := dom_mem hp.mem
  have hv := sdiff_mem hu hi
  have hsub : dom p ⊆ C.κ := hp.dom_eq ▸ C.sys.dom_subset hp.pattern
  obtain ⟨y, hy, hys, hd⟩ := hs.covers _ hv (interval_sub (fun _ h ↦ h) hsub)
    (isCountableIn_of_subset hv hu (fun _ hk ↦ (ZFSet.mem_sdiff.mp hk).1) hp.countable)
  obtain ⟨n, hn, he⟩ := h.finite (C.sys.coherent hp.pattern (mem_onSet.mp hy).1) (by
    rintro k ⟨m, -, hk, -⟩
    exact hc _ (hp.dom_eq ▸ mem_dom.mpr ⟨_, hk⟩))
  refine ⟨n, hn, ?_⟩
  intro z hz
  obtain ⟨hv, k, hk, a, rfl⟩ := mem_restrict.mp hz
  have hk' := (ZFSet.mem_sdiff.mp hk).2
  have hkp : k ∈ dom p := hp.dom_eq ▸ mem_dom.mpr ⟨_, hv⟩
  obtain ⟨b, hb⟩ := mem_dom.mp (hd (ZFSet.mem_sdiff.mpr ⟨hkp, fun hki ↦ hk' (h.lower hn hki)⟩))
  have hab : a = b := by
    by_contra hne
    exact hk' (he k ⟨a, b, hv, hb, hne⟩)
  rw [hab]
  exact hys hb

end

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- A seen event has a witness with domain covered by the chosen cuts. -/
theorem covered_witness (h : Cuts M.carrier i δ x)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hd : Depends K T E U) (ht : t ∈ T) (hg : IsGeneric K.poset G)
    (he : K.Seen s E G t) :
    ∃ p ∈ G, K.Supported s E p t ∧ ∀ k ∈ dom p, ∃ n ∈ ZFSet.omega, k ∈ apply x n := by
  obtain ⟨p, hp, hf⟩ := he
  have hv := K.mem_iff.mp (hg.subset hp)
  rcases coverage h K.ord with hc | ⟨j, hj, hs, hc⟩
  · exact ⟨p, hp, hf, fun _ hk ↦ hc _ (hv.bound hk)⟩
  have hu' : U ⊆ j := by
    intro k hk
    obtain ⟨n, hn, hx⟩ := hu k hk
    exact hs n hn hx
  obtain ⟨b, hb, hbs, hfb⟩ := hf
  have hl := K.le_cut (K.stage _ hj) (K.ord.isTransitive _ hj) hv
  exact ⟨_, hg.upward hp hl.mem_right hl,
    ⟨_, hb, hbs, hd _ hj hu' _ (hg.subset hp) _ hb _ ht hfb⟩,
    fun _ hk ↦ hc _ ((hv.cut (trans K.mem hj)).bound hk)⟩

/-- If the generic sees this event, then at some earlier cut it has
a matching witness to the event. -/
theorem later_witness (h : Cuts M.carrier i δ x) (hs : C.Pattern i s)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hd : Depends K T E U) (ht : t ∈ T) (hg : IsGeneric K.poset G)
    (he : K.Seen s E G t) :
    ∃ n ∈ ZFSet.omega, K.Witness (apply x n) (C.project (apply x n) G) s E t := by
  obtain ⟨p, hp, hf, hc⟩ := covered_witness h hu hd ht hg he
  have hi : i ∈ M.carrier := h.first ▸ trans K.mem (h.inside _ (zfNat_mem_omega 0))
  obtain ⟨n, hn, hm⟩ := later_match h hs (K.mem_iff.mp (hg.subset hp)) hi hc
  have hv := h.inside n hn
  exact ⟨_, hn, p, hg.subset hp, K.cut_mem_project (K.stage _ hv)
    (K.ord.isTransitive _ hv) hg hp, hm, hf⟩

end TopologyByExample.Forcing.CaptureBorel
