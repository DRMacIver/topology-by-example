/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Bounded

/-!
# Eventually matching witnesses along a sequence of cuts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureLocate CaptureRecurrence
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

/-- A condition supported on the union of the cuts matches the given
pattern above one of them, by coherence. -/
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

/-- Truth of a supported event is witnessed by a condition supported on
the union of the cuts. -/
theorem covered (h : Cuts M.carrier i δ x)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hd : Depends K T E U) (ht : t ∈ T) (hg : IsGeneric K.poset G)
    (he : Code K.poset T E) (ha : Happens E G t) :
    ∃ p ∈ G, CaptureEvents.Forces K.poset E p t ∧
      ∀ k ∈ dom p, ∃ n ∈ ZFSet.omega, k ∈ apply x n := by
  obtain ⟨p, hp, ha⟩ := ha
  have hv := K.mem_iff.mp (hg.subset hp)
  rcases CaptureBorel.coverage h K.ord with hc | ⟨j, hj, hs, hc⟩
  · exact ⟨p, hp, he.forces ha, fun _ hk ↦ hc _ (hv.bound hk)⟩
  have hu' : U ⊆ j := by
    intro k hk
    obtain ⟨n, hn, hx⟩ := hu k hk
    exact hs n hn hx
  have hl := K.le_cut (K.stage _ hj) (K.ord.isTransitive _ hj) hv
  exact ⟨_, hg.upward hp hl.mem_right hl, hd _ hj hu' _ (hg.subset hp) _ ht (he.forces ha),
    fun _ hk ↦ hc _ ((hv.cut (trans K.mem hj)).bound hk)⟩

/-- Every true event supported on the union of the cuts eventually has a
matching witness. -/
theorem later (h : Cuts M.carrier i δ x) (hs : C.Pattern i s)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hd : Depends K T E U) (ht : t ∈ T) (hg : IsGeneric K.poset G)
    (he : Code K.poset T E) (ha : Happens E G t) :
    ∃ n ∈ ZFSet.omega, K.Witness (apply x n) (C.project (apply x n) G) s
      (plain K.poset (C.sys.tail K.mem) T E) t := by
  obtain ⟨p, hp, hf, hc⟩ := covered h hu hd ht hg he ha
  have hi : i ∈ M.carrier := h.first ▸ trans K.mem (h.inside _ (zfNat_mem_omega 0))
  obtain ⟨n, hn, hm⟩ := later_match h hs (K.mem_iff.mp (hg.subset hp)) hi hc
  have hv := h.inside n hn
  have h₀ : ∅ ∈ (C.sys.tail K.mem).P := (C.sys.tail K.mem).one_mem_P
  exact ⟨_, hn, p, hg.subset hp, K.cut_mem_project (K.stage _ hv)
    (K.ord.isTransitive _ hv) hg hp, hm,
    ((plain_reads _ he).support h₀ hs.fn (ZFSet.empty_subset _) (hg.subset hp) ht).mpr hf⟩

end TopologyByExample.Forcing.CaptureProjection
