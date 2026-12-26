/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Step

/-!
# Interpreting a comparison book

Each row describes a valid iterand at its prefix, and gives all
the local laws for continuing the iteration. The order need only be
constructed through the previous stage when checking this fact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

section

variable {wide : Bool} {C : Plan M.carrier wide}

/-- A table of conditions ordered by inclusion with exact intersections
at a fixed guide satisfies the local order laws. -/
theorem Iter.law_of_table (J : C.Iter f j) (he : apply f j =
    row M.carrier J.poset.P J.poset.le X wide)
    (hnames : ∀ ⦃e⦄, e ∈ entries M.carrier wide → Name J.poset (apply X e))
    (hmeet : ∀ ⦃n ξ η⦄, n ∈ C.indices → ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric J.poset G →
        val G (apply X (ZFSet.pair n ζ)) =
          val G (apply X (ZFSet.pair n ξ)) ∩ val G (apply X (ZFSet.pair n η))) :
    C.Law f j := by
  have htest {u a b} (hu : C.Valid j u) (ha : a ∈ entries M.carrier wide)
      (hb : b ∈ entries M.carrier wide) :
      Test f j u a b ↔ ∀ G, IsGeneric J.poset G → u ∈ G →
        val G (apply X a) ⊆ val G (apply X b) := by
    rw [Test, he]
    exact (pair_mem_row (J.mem_iff.mpr hu) ha hb).trans
      (sub_iff (hnames ha) (hnames hb) (J.mem_iff.mpr hu))
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact fun _ _ hu h ↦ (htest hu h h).mpr fun _ _ _ _ hx ↦ hx
  · intro u a b c hu ha hb hc hab hbc
    exact (htest hu ha hc).mpr fun G hG hg _ hx ↦ (htest hu hb hc).mp hbc G hG hg
      ((htest hu ha hb).mp hab G hG hg hx)
  · intro u v a b hu hv huv ha hb h
    have hl := (J.le_iff_extends hu hv).mpr huv
    exact (htest hu ha hb).mpr fun G hG hg ↦ (htest hv ha hb).mp h G hG
      (hG.upward hg hl.mem_right hl)
  intro n ξ η hn hξ hη
  obtain ⟨ζ, hζ, h⟩ := hmeet hn hξ hη
  have hz := mem_entries.mpr ⟨hn, hζ⟩
  refine ⟨ζ, hζ, fun u hu ↦ ⟨(htest (mem_pool.mp hu) hz (mem_entries.mpr ⟨hn, hξ⟩)).mpr ?_,
    (htest (mem_pool.mp hu) hz (mem_entries.mpr ⟨hn, hη⟩)).mpr ?_⟩⟩
  · intro G hG _
    rw [h G hG]
    exact fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  intro G hG _
  rw [h G hG]
  exact fun _ hx ↦ (ZFSet.mem_inter.mp hx).2

/-- The table of tree names in a fan supplies such a row. -/
theorem Iter.law_of_row (J : C.Iter f j) (L : Table J.poset m U X wide)
    (he : apply f j = row M.carrier J.poset.P J.poset.le X wide) : C.Law f j :=
  J.law_of_table he (fun _ ha ↦ L.name ha) (fun _ _ _ hn hξ hη ↦ L.meet hn hξ hη)

end

variable {C : Plan M.carrier}

/-- A semantic step legitimises the row at the next coordinate. -/
theorem Iter.Next.law {J : C.Iter f j} (h : J.Next R Z d m (apply f j)) : C.Law f j := by
  obtain ⟨_, _, -, L, he⟩ := h
  exact J.law_of_row L he

/-- All the stages up to a cut are presented using the fixed numbering of stems. -/
def Iter.Realizes (I : C.Iter f i) (R : Requirement.{u}) (Z d m : ZFSet.{u}) : Prop :=
  ∀ j, ∀ hj : j ∈ i, (I.stage j hj).Next R Z d m (apply f j)

/-- The iteration satisfies the scheduled requirements at every stage below the cut. -/
structure Built (C : Plan M.carrier) (R : Requirement.{u}) (Z d f i : ZFSet.{u}) : Prop where
  iter : C.Iter f i
  stages : ∃ m, Numbering M.carrier m ∧ iter.Realizes R Z d m

namespace Built

variable (B : C.Built R Z d f i)
include B

/-- The specified requirements hold on any shorter initial segment. -/
theorem initial (hj : j ∈ M.carrier) (ho : j.IsOrdinal) (h : j ⊆ i) : C.Built R Z d f j := by
  obtain ⟨m, hm, h'⟩ := B.stages
  exact ⟨B.iter.initial hj ho h, m, hm, fun k hk ↦ h' k (h hk)⟩

/-- The built prefix at a coordinate. -/
theorem stage (j : ZFSet.{u}) (hj : j ∈ i) : C.Built R Z d f j :=
  B.initial (trans B.iter.mem hj) (B.iter.ord.mem hj) (B.iter.ord.isTransitive j hj)

/-- Extract the ultrafilter and table at any coordinate. -/
theorem next (j : ZFSet.{u}) (hj : j ∈ i) :
    ∃ m, (B.iter.stage j hj).Next R Z d m (apply f j) := by
  obtain ⟨m, -, h⟩ := B.stages
  exact ⟨m, h j hj⟩

end Built

/-- Every completed prefix satisfying the internal steps presents a valid iteration
with the required semantic properties. -/
theorem Schedule.realizes (S : C.Schedule Z d) (R : Requirement.{u})
    (hm : Numbering M.carrier m) (hi : i ∈ M.carrier) (ho : i.IsOrdinal) (hsub : i ⊆ C.κ)
    (hf : f ∈ M.carrier) (hfn : IsFunction f) (hdom : i ⊆ dom f)
    (hs : ∀ j ∈ i, C.Step R Z d m j (restrict f j) (apply f j)) :
    ∃ I : C.Iter f i, I.Realizes R Z d m := by
  have hs' (j) (hj : j ∈ i) : C.Step R Z d m j f (apply f j) :=
    (C.step_congr fun k hk ↦ apply_restrict hfn (hdom (ho.isTransitive j hj hk)) hk).mp (hs j hj)
  have hl (j) (hj : j ∈ i) : C.Law f j := by
    induction j using ZFSet.inductionOn with
    | h j ih =>
      have hj' := ho.isTransitive j hj
      have J : C.Iter f j := ⟨trans hi hj, ho.mem hj, fun _ h ↦ hsub (hj' h), hf, hfn,
        fun _ h ↦ hdom (hj' h), fun k hk ↦ ih k hk (hj' hk)⟩
      exact ((J.step_iff S hm (hsub hj)).mp (hs' j hj)).law
  have I : C.Iter f i := ⟨hi, ho, hsub, hf, hfn, hdom, hl⟩
  exact ⟨I, fun j hj ↦ ((I.stage j hj).step_iff S hm (hsub hj)).mp (hs' j hj)⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
