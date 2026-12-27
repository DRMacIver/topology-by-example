/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchClipping
public import TopologyByExample.Spaces.RankedPCountable

/-!
# A locally constant choice of centres for every branch group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem alphabet_nhds {x : Space B} {U : Set (Space B)} (h : U ∈ 𝓝 x) :
    ∃ S : Set I, S.Countable ∧ box x (over S) ⊆ U := by
  obtain ⟨T, ht, hs⟩ := basic h
  refine ⟨⋃ t ∈ T, range t.2, ht.biUnion fun t _ ↦ countable_range _, fun _ hy ↦
    hs (Agree.mono hy ?_)⟩
  exact fun t h j ↦ mem_biUnion h (mem_range_self j)

theorem inspected_eq {J : Type} (K : Set J → Set J) (x : Set J) :
    output K x = x ∩ inspected K x := by
  have h : output K x ⊆ inspected K x := by
    apply iUnion_subset
    intro r
    induction r using WellFoundedLT.induction with
    | ind r ih =>
      rw [stage_eq]
      exact union_subset (iUnion_subset fun s ↦ ih s.val s.property)
        (fun _ h ↦ mem_iUnion.mpr ⟨r, h.2⟩)
  exact Subset.antisymm (subset_inter (output_subset _ _) h)
    (fun i hi ↦ (output_agree _ _ _ hi.2).mpr hi.1)

theorem centres : Centres (Space B) := by
  classical
  intro U hu
  choose S hc hs using fun x ↦ alphabet_nhds ((hu x).2.mem_nhds (hu x).1)
  let K (A : Set (Node I)) := if h : A ∈ span (chains B) then over (S ⟨A, h⟩) else ∅
  have hk (A) : (K A).Countable := by
    unfold K
    split
    · exact over_countable (hc _)
    exact countable_empty
  have hL (A) : Lower (K A) := by
    unfold K
    split
    · exact lower_over _
    exact fun _ _ _ _ h ↦ h.elim
  have hm (x : Space B) : output K x.val ∈ span (chains B) := by
    rw [inspected_eq]
    exact (lower_iUnion fun _ ↦ hL _).clip x
  let r (x : Space B) : Space B := ⟨output K x.val, hm x⟩
  refine ⟨r, fun x ↦ ?_, fun x ↦ Row.ext (output_eq K (output_agree K x.val)),
    fun x ↦ isOpen_iff.mpr ?_⟩
  · apply hs (r x)
    have he : K (r x).val = over (S (r x)) := dite_eq_left (r x).mem
    rw [← he]
    exact (output_agree K x.val).symm.mono (inspected_output K (countable_support x))
  intro y hy
  refine ⟨inspected K y.val, inspected_countable K hk (countable_support y), fun z hz ↦ ?_⟩
  exact (show r z = r y from Row.ext (output_eq K hz)).trans hy

theorem isD : VanDouwenDSpace (Space B) := centres.isD

theorem ultra : UltraparacompactSpace (Space B) := centres.ultra

end TopologyByExample.ThinBranch
