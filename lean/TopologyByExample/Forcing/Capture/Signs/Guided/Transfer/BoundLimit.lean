/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BoundCode
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.TransferLimit

/-!
# Propagation of an error with a fixed margin

If a bound at the upper cut fails by more than a given margin after
projection, the same discrepancy is possible at all the chosen cuts.
At each final generic it therefore suffices to find one cut where the
bound passes back up to the given margin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j δ f s x : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f δ}
  {b c : ℝ} {v : Values C f}

/-- Prefix of an ordinary generic, as a point. -/
def Segment.prefixPoint (a : Segment I J s) (y : J.poset.Generics) : I.poset.Generics :=
  ⟨_, J.project_generic I a.sub y.property⟩

/-- An upper bound on the pure filter gives the proposed estimate at this prefix. -/
def Segment.Estimate (a : Segment I J s) (v : Values C f) (b c : ℝ)
    (y : J.poset.Generics) :=
  (∀ᶠ z in a.filter (a.prefixPoint y), v J z ≤ b) → v I (a.point (a.prefixPoint y)) ≤ c

namespace BoundCode

variable (D : BoundCode K v b) (E : BoundCode K v c)
include D E

/-- At arbitrary limits an estimate at one cut per final generic suffices. -/
theorem limit (a : Segment I J s) (hj : j ⊆ δ) (B : Mixing J) (hi : i ∈ j)
    (H : Cuts M.carrier i j x)
    (step : ∀ n, ∀ hn : n ∈ ZFSet.omega, Segment (J.stage _ (H.inside n hn))
      (J.stage _ (H.inside _ (next_nat hn))) s)
    (tail : ∀ n, ∀ hn : n ∈ ZFSet.omega, Segment (J.stage _ (H.inside n hn)) J s)
    (hr : ∀ n, ∀ hn : n ∈ ZFSet.omega,
      (step n hn).Upper (v (J.stage _ (H.inside n hn)))
        (v (J.stage _ (H.inside _ (next_nat hn)))) c)
    (stop : ∀ y, ∃ n, ∃ hn : n ∈ ZFSet.omega, (tail n hn).Estimate v b c y)
    (u : I.poset.Generics) (hw : ∀ᶠ y in a.filter u, v J y ≤ b) :
    v I (a.point u) ≤ c := by
  let R := E.below J hj
  have hm := singleton_mem (empty_mem M.carrier)
  have ht : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  refine (E.seen_iff a.pattern (a.sound.cut a.sub) (fun _ h ↦ hj (a.sub h)) u).mp ?_
  refine R.transfer B a.sound H hi a.pattern hm ht (D.code J hj).mem
    (fun n hn ↦ (step n hn).answers) ?_ ?_ _ u.property
    ((D.eventually_iff a hj u).mp hw)
  · intro n hn
    exact (E.upper_iff (step n hn) (fun _ h ↦ hj ((tail _ (next_nat hn)).sub h))).mp (hr n hn)
  intro G hg
  obtain ⟨n, hn, he⟩ := stop ⟨G, hg⟩
  let w := tail n hn
  let z := w.prefixPoint ⟨G, hg⟩
  refine ⟨_, hn, fun hh ↦ ?_⟩
  obtain ⟨hw', hf⟩ := (R.seen_conflict (H.inside n hn) z.property w.pattern
    (a.sound.cut w.sub) hm ht (D.code J hj).mem).mp hh
  exact hf ((E.seen_iff w.pattern (a.sound.cut w.sub) (fun _ h ↦ hj (w.sub h)) z).mpr
    (he ((D.eventually_iff w hj z).mpr hw')))

end BoundCode

end TopologyByExample.Forcing.CaptureIteration.Plan
