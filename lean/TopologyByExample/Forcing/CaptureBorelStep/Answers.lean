/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Pull
public import TopologyByExample.Forcing.CaptureLocate.Projects

/-!
# Pure answers and Borel projection across a Case 2 `C_l ↾ B` step

Mirroring `CaptureBranch/Answers.lean` and `CaptureLocate/Successors.lean`,
we connect forced answers on `C_l ↾ B` back to matching successor witnesses
in `I : C.Iter f (insert j j)` and deduce `Projects I.prev I X m` whenever
the `C_l ↾ B` decision predicate is Borel in the prefix extension (as
established by `extensions.md` lines 302–310 via the Quotient Lemma).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureEvents
open CaptureIteration CaptureIteration.Plan CapturePatterns CaptureLocate

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
  {i j k f p q r e e' n ξ η l X B T E F Y t s D y m : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I X l B T)
include L

/-- A pure answer on `C_l ↾ B` at a guide `n ∈ C.indices`: some entry
`(n, ξ)` forces event `E` at `t` in the prefix extension. -/
def Value (hg : IsGeneric I.prev.poset G) (n E t : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M.carrier,
    CaptureEvents.Forces (L.table.cone.poset hg) E (val G (apply T (ZFSet.pair n ξ))) t

/-- A pure answer at guide `n` is equivalent to a matching successor condition
in `I` with prefix in `G` forcing the event at `t`. -/
theorem value_iff (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hD : D ∈ M.carrier) (ht : t ∈ D) (hE : Code I.poset D E) :
    L.Value hg n (L.pull hg D E) t ↔
      ∃ p ∈ I.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
        CaptureEvents.Forces I.poset E p t := by
  constructor
  · rintro ⟨ξ, hξ, hf⟩
    have he : ZFSet.pair n ξ ∈ entries M.carrier true :=
      (mem_entries (wide := true)).mpr ⟨hn, hξ⟩
    obtain ⟨u, hu, hf'⟩ := (L.forces_pull hg he hD ht hE).mp hf
    have hp := I.prev.mem_iff.mp (hg.subset hu)
    exact ⟨_, I.mem_iff.mpr (hp.push I.last_mem he), by rw [push_cut hp]; exact hu,
      push_matches hp I.last_mem hn hξ hsn, hf'⟩
  rintro ⟨p, hp, hu, hm, hf⟩
  obtain ⟨ξ, hξ, hl⟩ := I.push_matching (I.mem_iff.mp hp) hs hn hsn hm
  exact ⟨ξ, hξ, (L.forces_pull hg (mem_entries.mpr ⟨hn, hξ⟩) hD ht hE).mpr
    ⟨_, hu, hf.mono hl⟩⟩

/-- A pure answer for a sliced event produces a matching witness in `I.augmented`. -/
theorem witness_of_value (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hD : D ∈ M.carrier) (ht : t ∈ D) (hE : Code I.augmented D E)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s)
    (hv : L.Value hg n (L.pull hg D (I.slice y D E)) t) :
    I.Witness j G s E t := by
  obtain ⟨p, hp, hu, hm, hf⟩ :=
    (L.value_iff hg hs hn hsn hD ht (I.slice_code hy hD hE)).mp hv
  exact ⟨p, hp, hu, hm, y, hy, hys, I.forces_of_slice hE hf⟩

/-- Borel projection across a Case 2 `C_l ↾ B` step (`extensions.md` lines
302–310): once the pure `Value` predicate for every pulled Borel event is
Borel in the prefix extension, `Projects I.prev I X m` follows via
`CaptureLocate.of_witness`. -/
theorem borel_projects (h : CaptureWide.Safe I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega)
    (hborel : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric I.prev.poset G)
      (n : ZFSet.{u}), n ∈ C.indices → ∀ (F : ZFSet.{u}),
      Borel I.poset X m F →
      CaptureTraces.Test (M.extend _ hg).carrier X m
        (L.Value hg n (L.pull hg (tuples M.carrier X m) F))) :
    Projects I.prev I X m := by
  refine CaptureLocate.of_witness (sub_succ _) hx hm ?_
  intro E he G hg s hs
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨y, hy, hys, F, hf, hr⟩ :=
    CaptureLocate.read_pattern h hx hm he (hs.tail I.prev.mem I.mem (sub_succ _))
  obtain ⟨n, hn, hsn⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  refine (hborel G hg n hn F hf).of_iff fun t ht' ↦ ?_
  rw [tuples_ext hv hx hm] at ht'
  exact (L.value_iff hg hs.fn hn hsn (tuples_mem _ hx _ (trans omega_mem hm)) ht' hf.toCode).trans
    (hr.witness hy hs.fn hys ht').symm

end Link

end TopologyByExample.Forcing.CaptureBorelStep
