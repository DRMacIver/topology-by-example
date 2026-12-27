/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Decision

/-!
# Remaining patterns on the interval after a cut

On each old countable set of remaining coordinates the assignment is
covered by one old pattern. With uncountably many indices we also use
genericity of the remaining assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d A X y : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H : Set ZFSet.{u}}

/-- Ground-model patterns included in the assignment. -/
def follows (C : Plan V wide) (i s : ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ C.tails i ∧ p ⊆ s}

/-- A generic filter consists of exactly the patterns contained in its union. -/
theorem follows_total {hi : i ∈ V} (hH : IsGeneric (C.sys.tail hi) H) :
    C.follows i (System.total hH) = H :=
  Set.ext fun _ ↦ ⟨fun h ↦ (System.mem_iff_sub_total hH h.1).mpr h.2,
    fun hp ↦ ⟨hH.subset hp, System.sub_total hH hp⟩⟩

/-- The assignment is a function and can be followed on any old countable support. -/
structure Pattern (C : Plan V wide) (i s : ZFSet.{u}) : Prop where
  fn : IsFunction s
  covers : ∀ X ∈ V, X ⊆ C.κ \ i → IsCountableIn V X → ∃ y ∈ C.tails i, y ⊆ s ∧ X ⊆ dom y
  generic : wide = true → ∀ hi : i ∈ V, IsGeneric (C.sys.tail hi) (C.follows i s)

/-- A generic total assignment has the required covering property. -/
theorem pattern_of_generic {hi : i ∈ V} (hH : IsGeneric (C.sys.tail hi) H) :
    C.Pattern i (System.total hH) := by
  refine ⟨System.total_function hH, (fun X hx hs hc ↦ ?_), fun _ _ ↦ ?_⟩
  swap
  · rw [follows_total hH]
    exact hH
  obtain ⟨y, hy, hd⟩ := System.covers hH hx (fun _ h ↦ (ZFSet.mem_sdiff.mp (hs h)).1) hs hc
  exact ⟨y, hH.subset hy, System.sub_total hH hy, hd⟩

/-- Later cuts have the same covering property. -/
theorem Pattern.tail (hs : C.Pattern i s) (hi : i ∈ V) (hj : j ∈ V) (hij : i ⊆ j) :
    C.Pattern j s := by
  refine ⟨hs.fn, (fun X hx hX hc ↦ ?_), fun hw _ ↦ ?_⟩
  swap
  · have h := interval_sub hij (fun _ h ↦ h : C.κ ⊆ C.κ)
    have h' := System.project_generic (hs.generic hw hi) (sdiff_mem C.sys.coords hj) h
    have he : C.follows j s = C.sys.project (sdiff_mem C.sys.coords hj) (C.follows i s) :=
      Set.ext fun _ ↦ ⟨fun hp ↦ ⟨hp.1, System.mono (sdiff_mem C.sys.coords hi) h
        (show _ ∈ (C.sys.tail hj).P from hp.1), hp.2⟩,
        fun hp ↦ ⟨hp.1, hp.2.2⟩⟩
    rw [he]
    exact h'
  have h := interval_sub hij (fun _ h ↦ h : C.κ ⊆ C.κ)
  obtain ⟨y, hy, hys, hd⟩ := hs.covers X hx (fun _ h' ↦ h (hX h')) hc
  have hy' : y ∈ (C.sys.tail hi).P := hy
  refine ⟨_, System.restriction (sdiff_mem C.sys.coords hj) hy',
    fun _ h ↦ hys (mem_restrict.mp h).1, ?_⟩
  rw [dom_restrict]
  exact fun _ h ↦ ZFSet.mem_inter.mpr ⟨hd h, hX h⟩

/-- All compatible witnesses to a pattern are contained in a covering member. -/
theorem sub_of_cover (hs : IsFunction s) (hw : w ⊆ s) (hy : y ⊆ s) (hd : dom w ⊆ dom y) :
    w ⊆ y := by
  intro z hz
  obtain ⟨k, n, rfl⟩ := hs.1 z (hw hz)
  obtain ⟨m, hm⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨_, hz⟩))
  rw [hs.2 k n m (hw hz) (hy hm)]
  exact hm

/-- A pattern on the current suffix admits a restriction covering any deciding antichain. -/
theorem Pattern.decisions {C : Plan V} (hs : C.Pattern i s) {I : C.Iter f i}
    (D : I.Decision E t A) (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    ∃ y ∈ (C.sys.tail I.mem).P, y ⊆ s ∧ support (ran A) ⊆ dom y :=
  hs.covers _ (support_mem (ran_mem D.mem)) D.tail_sub (D.tail_countable hc)

/-- Every single coordinate after the cut has a value in the assignment. -/
theorem Pattern.value (hs : C.Pattern i s) (h : j ∈ C.κ) (hj : j ∉ i) :
    ∃ n ∈ C.indices, ZFSet.pair j n ∈ s := by
  have hV := trans C.sys.coords h
  obtain ⟨y, hy, hys, hd⟩ := hs.covers _ (singleton_mem hV)
    (fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ ZFSet.mem_sdiff.mpr ⟨h, hj⟩)
    (isCountableIn_singleton hV)
  obtain ⟨n, hn⟩ := mem_dom.mp (hd (ZFSet.mem_singleton.mpr rfl))
  exact ⟨n, C.sys.value (mem_onSet.mp hy).1 hn, hys hn⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
