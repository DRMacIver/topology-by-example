/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Bounded
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ProjectedRules
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ProjectedUnion

/-!
# Borel projection at a wide limit

Induct on the Borel event on the ordinary iteration, simultaneously at
all earlier cuts. The only infinitary operation uses the recurrence
along a sequence of proper cuts covering a common countable support.
At the end freeze the remaining assignment in an augmented event to
reduce to the ordinary case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureWide CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {δ f X m D E : ZFSet.{u}} {K : C.Iter f δ}

/-- The information required at a limit, independently of arity. -/
structure ProjectionLimit (K : C.Iter f δ) (X : ZFSet.{u}) : Prop where
  /-- No final step. -/
  limit : ∀ i ∈ δ, insert i i ∈ δ
  /-- Ground set of vertices. -/
  vertices : X ∈ M.carrier
  /-- Stability along the iteration. -/
  sound : C.Sound f δ
  /-- Realization of assignments. -/
  mixing : Mixing K
  /-- Pure decisions on individual steps. -/
  answers : ∀ j, ∀ J : C.Iter f (insert j j), insert j j ⊆ δ → Answers J.prev J
  /-- Chain condition and closed presentations at the limit. -/
  safe : Safe K
  /-- Chain condition and closed presentations at earlier cuts. -/
  earlier : ∀ i, ∀ hi : i ∈ δ, Safe (K.stage _ hi)
  /-- Trace chain condition in the presence of the disjoint suffix. -/
  trace : ∀ i, ∀ hi : i ∈ δ, TraceStable (K.stage _ hi) X
  /-- Inductive hypothesis on Borel projections. -/
  below : ∀ i, ∀ hi : i ∈ δ, Below (K.stage _ hi) X

/-- The ordinary event has Borel projections at all proper cuts. -/
def ProjectsDown (K : C.Iter f δ) (X m E : ZFSet.{u}) : Prop :=
  ∀ j, ∀ hj : j ∈ δ, Borel (K.stage _ hj).augmented X m
    (projected K j (tuples M.carrier X m) E)

namespace ProjectionLimit

variable (h : ProjectionLimit K X)
include h

/-- A single sequence of cuts suffices for the whole countable union. -/
theorem join (hm : m ∈ ZFSet.omega) (hd : D ∈ M.carrier) (hc : IsCountableIn M.carrier D)
    (he : ∀ F ∈ D, Borel K.poset X m F) (hp : ∀ F ∈ D, ProjectsDown K X m F) :
    ProjectsDown K X m (ZFSet.sUnion D) := by
  intro i hi
  have hx := h.vertices
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨U, hu, hs, hcnt, hsup⟩ := common_support ht hd hc fun F hF ↦
    bounded h.safe.ccc (cylinders_basis hx (trans omega_mem hm)) (he F hF)
  obtain ⟨x, c, hu⟩ := exists_cuts K.mem K.ord h.limit hi hu hs hcnt
  obtain ⟨H, ha⟩ := approximate (orders K c) ht (step K c ht hd)
  have hr : Regular (orders K c) X m (step K c ht hd) H :=
    ⟨ha, hx, hm, CaptureBorel.preserves K c (plain_internal K ht) hx hm hd hc
      (fun _ hj _ hk hsub ↦ h.below _ hj _ (K.stage _ hk) hsub _ hm) hp⟩
  refine hr.projected_union (K.stage _ hi) hi h.sound h.mixing h.earlier h.trace ?_
    (fun _ hF ↦ (he _ hF).toCode) hu hsup
  intro n hn
  have hj := c.inside _ (next_nat hn)
  have hs := K.ord.isTransitive _ hj
  have b : Mixing (K.stage _ hj) := fun _ hk ↦ h.mixing _ (hs hk)
  exact b.answers (K.stage _ (c.inside _ hn)) (c.step n hn) (h.sound.cut hs)
    fun _ J hJ ↦ h.answers _ J (fun _ hk ↦ hs (hJ hk))

/-- Every ordinary Borel name has Borel projections. -/
theorem ordinary (hm : m ∈ ZFSet.omega) (he : Borel K.poset X m E) :
    ProjectsDown K X m E := by
  have hx := h.vertices
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  have hb := cylinders_basis hx hv
  refine he.induction h.safe.ccc hb ?_ ?_ ?_ (fun _ hd ↦ h.join hm hd) ?_
  · intro A ha j hj
    have I := K.stage _ hj
    have ha' := trans hb.mem ha
    refine Borel.of_happens (projected_code I K ht (prod_mem K.poset.P_mem ha'))
      hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have ha'' : A ∈ cylinders (M.extend _ hg).carrier X m := by
      rwa [cylinders_ext hs hx hm]
    have hm' := hs hv
    refine (Test.of_borel (hs hx) hm' (cylinder_borel (hs hx) hm' ha'')).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (projected_const (K := K) (K.ord.isTransitive _ hj) hg ht ht' ha' (hb.sub _ ha)).symm
  · intro D hd F hf ih j hj
    have I := K.stage _ hj
    refine Borel.of_happens (projected_code I K ht (mask_code ht hd hf.toCode).mem) hx hm
      fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    let hd' := Happens (projected K j {∅} (ZFSet.prod D {∅})) G ∅
    refine ((Test.const (hs hx) (hs hv) hd').and
      ((ih j hj).happens hx hm hg) (hs hx) (hs hv)).of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (projected_mask (K.ord.isTransitive _ hj) hg ht ht' hd hf.toCode).symm
  · intro F hf ih j hj
    have I := K.stage _ hj
    have hi := K.ord.isTransitive _ hj
    have ha := h.mixing.answers I hi h.sound h.answers
    refine Borel.of_happens (projected_code I K ht (opposite_code K.poset ht hf.mem).mem)
      hx hm fun G hg ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    refine ((ih j hj).happens hx hm hg).not (hs hx) (hs hv) |>.of_iff fun t ht' ↦ ?_
    rw [tuples_ext hs hx hm] at ht'
    exact (projected_opposite ha hi hg ht ht' hf.toCode).symm
  intro F hf hh ih j hj
  refine CaptureBorel.borel_congr hx hm (ih j hj) (projected_code (K.stage _ hj) K ht he.mem)
    fun G hg t ht' ↦ ?_
  symm
  refine projected_iff (K.ord.isTransitive _ hj) hg ht ht' he.toCode hf.toCode ?_
  intro L hl
  rw [← he.toCode.eval_iff, ← hf.toCode.eval_iff, hh.eq ht he.toCode hf.toCode hl hl.one_mem]

/-- Projection at a limit, including parameters on the unconsumed suffix. -/
theorem projects : Below K X := by
  intro i I hi m hm
  rcases I.ord.eq_or_mem_of_subset K.ord hi with rfl | hi'
  · exact CaptureLocate.self K h.vertices hm
  exact of_plain hi h.safe h.vertices hm fun _ he ↦ h.ordinary hm he _ hi'

end ProjectionLimit

end TopologyByExample.Forcing.CaptureProjection
