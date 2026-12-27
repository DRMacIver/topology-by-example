/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Cuts
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pattern

/-!
# Union along disjoint intervals

Conditions supported on consecutive disjoint intervals can be
united literally when they follow the same pattern. The sequence
belongs to the ground model, so the countable union of the supports
is covered by a single old piece of the pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Empty prefix bounds the support from below. -/
theorem within (hp : C.Valid j p) (he : restrict p i = ∅) : dom p ⊆ j \ i := by
  intro k hk
  refine ZFSet.mem_sdiff.mpr ⟨hp.bound hk, fun hi ↦ ?_⟩
  obtain ⟨a, ha⟩ := mem_dom.mp hk
  have hh := pair_mem_restrict.mpr ⟨ha, hi⟩
  rw [he] at hh
  exact ZFSet.notMem_empty _ hh

/-- A guide following the pattern on an interval containing its
support is a subfunction of the pattern. -/
theorem guide_sub (hd : dom p ⊆ j \ i) (hm : Matches i j s p A) : guide p A ⊆ s := by
  intro z hz
  obtain ⟨a, ha, n, hn, rfl, ξ, hξ⟩ := ZFSet.mem_pairSep.mp hz
  exact hm (pair_mem_restrict.mpr ⟨pair_mem_guide.mpr ⟨hn, ξ, hξ⟩, hd ha⟩)

/-- The covering property of the pattern supplies the last field of
validity for an internal condition with countable support. -/
theorem old_guide (hs : C.Pattern i s) (hp : p ∈ M.carrier) (hd : dom p ⊆ C.κ \ i)
    (hc : IsCountableIn M.carrier (dom p)) (hg : guide p C.indices ⊆ s)
    (he : dom (guide p C.indices) = dom p) :
    guide p C.indices ∈ patterns M.carrier C.κ C.B wide := by
  obtain ⟨y, hy, hys, hdy⟩ := hs.covers _ (dom_mem hp) hd hc
  have hsub := sub_of_cover hs.fn hg hys (by rw [he]; exact hdy)
  have h : guide p C.indices = restrict y (dom p) := by
    ext z
    constructor
    · intro hz
      obtain ⟨k, a, rfl⟩ := hs.fn.1 z (hg hz)
      exact pair_mem_restrict.mpr ⟨hsub hz, he ▸ mem_dom.mpr ⟨_, hz⟩⟩
    intro hz
    obtain ⟨h, k, hk, a, rfl⟩ := mem_restrict.mp hz
    rw [← he] at hk
    obtain ⟨b, hb⟩ := mem_dom.mp hk
    exact hs.fn.2 k b a (hg hb) (hys h) ▸ hb
  rw [h]
  exact C.sys.cut (dom_mem hp) (mem_onSet.mp hy).1

/-- An internal sequence of matching pieces has a common extension
with no coordinates before the initial cut. -/
theorem unite (J : C.Iter f j) (h : Cuts M.carrier i j x) (hs : C.Pattern i s)
    (hu : U ∈ M.carrier) (hf : ZFSet.IsFunc ZFSet.omega C.reservoir U)
    (hv : ∀ n ∈ ZFSet.omega, C.Valid (apply x (insert n n)) (apply U n) ∧
      restrict (apply U n) (apply x n) = ∅ ∧
      Matches (apply x n) (apply x (insert n n)) s (apply U n) C.indices) :
    ∃ p ∈ J.poset.P, restrict p i = ∅ ∧ Matches i j s p C.indices ∧
      ∀ n ∈ ZFSet.omega, J.poset.Le p (apply U n) := by
  let p := ZFSet.sUnion (ran U)
  have hp := sUnion_mem (ran_mem hu)
  have hmem {q} (hq : q ∈ ran U) : ∃ n ∈ ZFSet.omega, q = apply U n := by
    obtain ⟨n, hn⟩ := mem_ran.mp hq
    exact ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 hn)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hf) hn).symm⟩
  have part {z} (hz : z ∈ p) : ∃ n ∈ ZFSet.omega, z ∈ apply U n := by
    obtain ⟨q, hq, he⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨n, hn, rfl⟩ := hmem hq
    exact ⟨n, hn, he⟩
  have hsb : p ⊆ ZFSet.prod C.κ (entries M.carrier wide) := by
    intro z hz
    obtain ⟨n, hn, he⟩ := part hz
    exact (hv _ hn).1.sub he
  have hc : IsCountableIn M.carrier (dom p) := by
    refine hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (ran_mem hu) (countable_range omega_mem isCountableIn_omega hu hf) ?_
    intro q hq
    obtain ⟨n, hn, rfl⟩ := hmem hq
    exact (hv _ hn).1.countable
  have hseg {n} (hn : n ∈ ZFSet.omega) := within (hv _ hn).1 (hv _ hn).2.1
  have hfn : IsFunction p := by
    refine ⟨fun z hz ↦ ?_, fun k a b ha hb ↦ ?_⟩
    · obtain ⟨n, hn, he⟩ := part hz
      exact (hv _ hn).1.fn.1 _ he
    obtain ⟨n, hn, ha⟩ := part ha
    obtain ⟨m, hm, hb⟩ := part hb
    obtain rfl := h.apart hn hm (hseg hn (mem_dom.mpr ⟨_, ha⟩)) (hseg hm (mem_dom.mpr ⟨_, hb⟩))
    exact (hv _ hn).1.fn.2 _ _ _ ha hb
  have hd : dom p ⊆ j \ i := by
    intro k hk
    obtain ⟨a, ha⟩ := mem_dom.mp hk
    obtain ⟨n, hn, he⟩ := part ha
    exact interval_sub (h.lower hn) (J.ord.isTransitive _ (h.inside _ (next_nat hn)))
      (hseg hn (mem_dom.mpr ⟨_, he⟩))
  have hg : guide p C.indices ⊆ s := by
    intro z hz
    obtain ⟨k, -, a, ha, rfl, ξ, he⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨n, hn, he⟩ := part he
    exact guide_sub (hseg hn) (hv _ hn).2.2 (pair_mem_guide.mpr ⟨ha, ξ, he⟩)
  have he : dom (guide p C.indices) = dom p := by
    ext k
    constructor
    · intro hk
      obtain ⟨a, ha⟩ := mem_dom.mp hk
      obtain ⟨-, ξ, hξ⟩ := pair_mem_guide.mp ha
      exact mem_dom.mpr ⟨_, hξ⟩
    intro hk
    obtain ⟨a, ha⟩ := mem_dom.mp hk
    obtain ⟨n, hn, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hsb ha)).2
    exact mem_dom.mpr ⟨n, pair_mem_guide.mpr ⟨hn, ξ, ha⟩⟩
  have hv' : C.Valid j p := ⟨hp, hsb, hfn, fun _ h ↦ (ZFSet.mem_sdiff.mp (hd h)).1,
    old_guide hs hp (fun _ h ↦ interval_sub (fun _ h ↦ h : i ⊆ i) J.sub (hd h)) hc hg he⟩
  refine ⟨p, J.mem_iff.mpr hv', ?_, fun _ h ↦ hg (mem_restrict.mp h).1, fun n hn ↦ ?_⟩
  · ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
    obtain ⟨ha, k, hk, a, rfl⟩ := mem_restrict.mp hz
    exact ((ZFSet.mem_sdiff.mp (hd (mem_dom.mpr ⟨_, ha⟩))).2 hk).elim
  exact J.le_of_subset hv' ((hv _ hn).1.mono (J.ord.isTransitive _ (h.inside _ (next_nat hn))))
    fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, graph hf hn⟩, hz⟩

end TopologyByExample.Forcing.CaptureWords
