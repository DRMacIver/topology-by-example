/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Extend
public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Pairs
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Tactic

/-!
# Weak P-points at singular cardinals under GCH

Baker and Kunen (*Limits in the uniform ultrafilters*, 2001) construct a
weak P-point of order κ⁺ in the space of uniform ultrafilters on a
regular κ. Their construction needs regularity only for the independent
matrix. Under the generalized continuum hypothesis the matrix of prefix
constraints replaces it at every infinite singular cardinal. Smaller
initial segments then serve as tests, and the first-difference bound
gives the required avoidance property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}} {X : Type}

theorem avoids (hG : Cardinals.GCH.{0}) {p : Uniform X κ} (hp : HatPoint (colors κ) p)
    (S : Set (Uniform X κ)) (hs : #S ≤ κ) (hn : p ∉ S) : Avoids p S := by
  suffices h : ∀ θ : Cardinal.{0}, θ ≤ κ → ∀ T : Set (Uniform X κ),
      #T ≤ θ → p ∉ T → Avoids p T from h _ hs S le_rfl hn
  intro θ
  induction θ using (wellFounded_lt : WellFounded ((· < ·) : Cardinal.{0} → Cardinal.{0} →
      Prop)).induction with
  | h θ ih =>
    intro ht T hT hnot
    rcases lt_or_ge θ ℵ₀ with h | h
    · exact avoids_finite (lt_aleph0_iff_set_finite.mp (hT.trans_lt h)) hnot
    exact separate hp hG h ht hT hnot fun U hu ↦ ih _ hu (hu.le.trans ht) U le_rfl

open OpenProblems.PearlTopologyProceedings1

/-- Under GCH every infinite singular κ has a weak P-point of order κ⁺ in its
space of uniform ultrafilters. This is the consistent half of TBE-OP-0563. -/
theorem op0563 (hG : Cardinals.GCH.{0}) : PearlNewClassicDowSingularKappaWeakPPoint := by
  intro X hx hc
  obtain ⟨p, hp⟩ := exists_point hG (show IsSingular #X from ⟨hx, hc.ne⟩) rfl
  let r : SubuniformUltrafilterSpace X #X := ⟨p.val, fun A hA ↦ (p.property A hA).ge⟩
  let e (q : SubuniformUltrafilterSpace X #X) : Uniform X #X :=
    ⟨q.val, fun A hA ↦ (mk_set_le A).antisymm (q.property A hA)⟩
  refine ⟨r, fun S hs hn hcl ↦ ?_⟩
  have h : p ∉ e '' S := by
    rintro ⟨q, hq, he⟩
    have heq : q = r := Subtype.ext (congrArg (fun z : Uniform X #X ↦ z.val) he)
    exact hn (heq ▸ hq)
  obtain ⟨B, hb, hh⟩ := avoids hG hp _ (mk_image_le.trans hs) h
  have ho : IsOpen {q : SubuniformUltrafilterSpace X #X | B ∈ q.val} :=
    (ultrafilter_isOpen_basic B).preimage continuous_subtypeVal
  obtain ⟨q, hq, hqs⟩ := mem_closure_iff_nhds.mp hcl _ (ho.mem_nhds hb)
  exact hh _ (mem_image_of_mem e hqs) hq

end TopologyByExample.WeakPPoints.Singular
