/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Union

/-!
# Reading a word on countably many cuts of a limit

Take one sequence of cuts covering a support for all the letters
simultaneously. Every letter seen at the limit is seen in the
projected word at some cut, for the actual prefix generic.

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

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- The countable family of letters has a common support. -/
theorem word_support (J : C.Iter f j) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) :
    ∃ U ∈ M.carrier, U ⊆ j ∧ IsCountableIn M.carrier U ∧ ∀ a ∈ H,
      CaptureBorel.Depends J (tuples M.carrier X m)
        (cylinder J (tuples M.carrier X m) (apply E a)) U := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hE := he.mem
  have hd : Definable2 M.carrier fun a U ↦ CaptureBorel.Depends J (tuples M.carrier X m)
      (cylinder J (tuples M.carrier X m) (apply E a)) U := by
    zfdef [CaptureBorel.def_depends J hT, def_cylinder J hT, cylinder_mem J hT, def_app, app_mem]
  obtain ⟨U, hu, hs, hcnt, h⟩ := witness_union ha.mem (alphabet_countable ha) J.mem hd
    (fun _ ha' ↦ CaptureBorel.supported hc (cylinders_basis hx (trans omega_mem hm))
      (cylinder_borel hc hx hm (he.borel _ ha')))
  refine ⟨U, hu, hs, hcnt, fun a ha' ↦ ?_⟩
  obtain ⟨_, -, hsub, hd⟩ := h a ha'
  exact fun _ hj h ↦ hd _ hj fun _ hk ↦ h (hsub hk)

/-- Projected words with a witness for each positive answer at the limit. -/
structure Scan (J : C.Iter f j) (h : Cuts M.carrier i j x) (s X m H E W : ZFSet.{u}) : Prop where
  /-- The sequence is old. -/
  mem : W ∈ M.carrier
  /-- Its entries are correct readings of the final word. -/
  reads : ∀ n, ∀ hn : n ∈ ZFSet.omega,
    Projects (J.stage _ (h.inside _ hn)) J s X m H E (apply W n)
  /-- A true letter has a witness at some cut. -/
  seen : ∀ G, IsGeneric J.poset G → ∀ t ∈ tuples M.carrier X m, ∀ a ∈ H,
    Happens (apply E a) G t → ∃ n ∈ ZFSet.omega,
      Happens (apply (apply W n) a) (C.project (apply x n) G) t

/-- Construct the sequence of readings. No assumption on the
cofinality of the limit is needed. -/
theorem scan (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ∈ j)
    (hj : ∀ k ∈ j, insert k k ∈ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hn : FixedCounts M.carrier N) (hs : s ∈ N) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hb : CaptureBorel.Below B.iter X)
    (ha : Alphabet M.carrier Y H) (he : Names B.iter.poset X m H E) :
    ∃ x, ∃ h : Cuts M.carrier i j x, ∃ W, Scan B.iter h s X m H E W := by
  obtain ⟨U, hu, hsub, hcnt, hd⟩ := word_support B.iter hc hx hm ha he
  obtain ⟨x, h, hu'⟩ := exists_cuts B.iter.mem B.iter.ord hj hi hu hsub hcnt
  obtain ⟨W, hw, hv⟩ := sequence B I hc h hn hs hp hx hm hb ha he
  refine ⟨x, h, W, hw, hv, fun G hg t ht a ha' hh ↦ ?_⟩
  obtain ⟨p, hp', hat⟩ := hh
  have hE := (he.borel _ ha').toCode
  obtain ⟨n, hₙ, hw'⟩ := CaptureBorel.later_witness h hp hu' (hd _ ha') ht hg
    ⟨p, hp', (supported_cylinder hE).mpr (hE.forces hat)⟩
  have hg' := B.iter.project_generic (B.iter.stage _ (h.inside _ hₙ))
    (B.iter.ord.isTransitive _ (h.inside _ hₙ)) hg
  exact ⟨_, hₙ, ((hv _ hₙ).iff _ hg' _ ht _ ha').mpr ((answer_iff hE).mpr hw')⟩

end TopologyByExample.Forcing.CaptureWords
