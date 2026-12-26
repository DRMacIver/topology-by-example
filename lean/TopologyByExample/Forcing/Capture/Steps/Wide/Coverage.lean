/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.CutFamily
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction

/-!
# Covering all patterns at a limit by countably many suffixes

Force a pattern on the whole iteration and project it onto each suffix.
For any given dense requirements at the cuts, the projected filters
provide coherent choices. The countable family selected from them
belongs to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {i j k f g p q r s t A X Y B E D Z : ZFSet.{u}}

open CaptureIteration CaptureStart

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D' B' : ZFSet.{u}}
  {wide : Bool} {L : System V D' B' wide}

/-- The generic total pattern is coherent with every old pattern. -/
theorem coherent_total (hH : IsGeneric (L.tail (empty_mem V)) H)
    (hp : p ∈ patterns V D' B' wide) : Coherent p (System.total hH) := by
  have hs := L.dom_subset hp
  obtain ⟨t, ht, h⟩ := System.covers hH (dom_mem (L.internal hp)) hs
    (fun k hk ↦ ZFSet.mem_sdiff.mpr ⟨hs hk, ZFSet.notMem_empty _⟩) (L.countable hp)
  refine (L.coherent hp (System.mem_poset.mp (hH.subset ht)).1).subset ?_
  rintro k ⟨a, b, ha, hb, hn⟩
  obtain ⟨c, hc⟩ := mem_dom.mp (h (mem_dom.mpr ⟨a, ha⟩))
  have he := (System.total_function hH).2 k c b (System.sub_total hH ht hc) hb
  exact ⟨a, b, ha, he ▸ hc, hn⟩

/-- A ground-model family of suffix patterns satisfying the requirements,
such that every pattern agrees with one of them. -/
structure Coverage (C : Plan M.carrier true) (i : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (X F : ZFSet.{u}) : Prop where
  cuts : X ∈ M.carrier
  sub : X ⊆ i
  count : IsCountableIn M.carrier X
  mem : F ∈ M.carrier
  func : ZFSet.IsFunc X (patterns M.carrier C.κ C.B true) F
  tail : ∀ j ∈ X, dom (apply F j) ⊆ C.κ \ j
  good : ∀ j ∈ X, R j (apply F j)
  cover : ∀ p ∈ patterns M.carrier C.κ C.B true, dom p ⊆ i → ∃ j ∈ X, Agree p (apply F j)

/-- Obtain the family for any requirements met by all generic suffixes. -/
theorem coverage (I : C.Iter f i) (h0 : ∅ ∈ i) (hl : ∀ k ∈ i, insert k k ∈ i)
    (hprep : Prepared (I.stage _ h0))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M.carrier R)
    (he : ∀ j, ∀ hj : j ∈ i, ∀ H, IsGeneric (C.sys.tail (trans I.mem hj)) H →
      ∃ t ∈ H, R j t) :
    ∃ X F, Coverage C i R X F := by
  obtain ⟨G, hG, -⟩ := exists_generic M _ (C.sys.tail (empty_mem M.carrier)).one_mem_P
  let D (j t : ZFSet.{u}) := (∀ k ∈ dom t, k ∈ C.κ ∧ k ∉ j) ∧ R j t
  have hκ := C.sys.coords
  have hd : Definable2 M.carrier D := by unfold D; zfdef [hr]
  have ht := patterns_mem C.sys.coords C.sys.mem true
  have hc : ∀ t ∈ patterns M.carrier C.κ C.B true, IsCountableIn M.carrier t :=
    fun _ h ↦ assignment_countable C.sys.coords (C.sys.mem_patterns.mp h).1
  have hf := hprep.fixed hG
  obtain ⟨X, F, h⟩ := cut_family hf I.mem I.ord h0 hl ht hc (System.total_mem hG) hd
    (fun _ _ _ _ h _ hk ↦ (h.1 _ hk).2)
    fun j hj ↦ by
      have hH := System.project_generic hG (sdiff_mem C.sys.coords (trans I.mem hj))
        (interval_sub (ZFSet.empty_subset _) (fun _ h ↦ h))
      obtain ⟨t, ht, hr⟩ := he j hj _ hH
      obtain ⟨hpt, hdt⟩ := System.mem_poset.mp ht.1
      exact ⟨t, hpt, System.sub_total hG ht.2, fun _ h ↦ ZFSet.mem_sdiff.mp (hdt h), hr⟩
  exact ⟨X, F, h.cuts, h.sub, h.count, h.mem, h.func,
    fun j hj _ hk ↦ ZFSet.mem_sdiff.mpr ((h.good j hj).1 _ hk),
    fun j hj ↦ (h.good j hj).2, fun p hp hb ↦ h.cover p hb (coherent_total hG hp)⟩

end TopologyByExample.Forcing.CaptureWide
