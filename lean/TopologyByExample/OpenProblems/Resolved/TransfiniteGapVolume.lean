/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapArea
import Mathlib.Tactic

/-!
# The suspended obstruction on all finite graph stages

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A primitive vanishing on a given subspace. -/
def Relative (a : Q X) (K : Set X) :=
  ∃ b : Q X, D b = a ∧ P (show Continuous (Subtype.val : K → X) from continuous_subtypeVal) b = 0

/-- Pull back a restriction equal to zero along any map into the subspace. -/
theorem restrict_zero {K : Set X} {b : Q X}
    (h : P (show Continuous (Subtype.val : K → X) from continuous_subtypeVal) b = 0)
    {f : Y → X} (hf : Continuous f) (hm : ∀ y, f y ∈ K) : P hf b = 0 := by
  have e := congrArg (P (hf.subtype_mk hm)) h
  rw [PP,map_zero] at e
  exact e

/-- The two time faces. -/
def endsSet (X : Type) : Set (X × I) := {x | x.2 = 0 ∨ x.2 = 1}

private theorem vol_stage [CompactSpace X] {f : X → Z} (hf : Continuous f) (hk : Keeps f)
    {b : Q (X × I)} (hd : D b = P (cc hf) (germ volume))
    (hb : ∀ i, P (time (endAt i)) b = 0) : False := by
  obtain ⟨t,ht,h₀⟩ := integrate' volume_closed (volume_end false)
  let u := N 3 t
  have hu : D u = germ volume := by unfold u; rw [DN,ht]; exact volume_degree
  have hz : P (time 0) u = 0 := by unfold u; rw [PN,h₀,map_zero]
  obtain ⟨a,ha⟩ := grab₂ (P (time 1) t)
  rw [← PN] at ha
  change q₂ a = P (time 1) u at ha
  have hclosed : D (q₂ a) = 0 := by rw [ha,DP,hu]; exact volume_end true
  have hw : D (P (cc hf) u - b) = 0 := by rw [map_sub,DP,hu,hd,sub_self]
  obtain ⟨l,hl⟩ := ends' hw
  have hev (i : Bool) :
      P (time (endAt i)) (P (cc hf) u - b) = P hf (P (time (endAt i)) u) := by
    rw [map_sub,hb,sub_zero,PP,PP]
    rfl
  have h₁ : P (time 1) (P (cc hf) u - b) = P hf (q₂ a) := by rw [ha]; exact hev true
  have h₂ : P (time 0) (P (cc hf) u - b) = 0 :=
    (hev false).trans (by change P hf (P (time 0) u) = 0; rw [hz,map_zero])
  rw [h₁,h₂,sub_zero,P₂] at hl
  apply volume_detects hu hz
  rw [← ha]
  exact hk _ hclosed (exact_of hl)

private theorem interpolate [CompactSpace X] {f : X → Z} (hf : Continuous f)
    {q : Fin 3 → X × I → F} (h : Fits (cyl f) q) :
    ∃ b : Q (X × I), D b = P (cc hf) (germ volume) - germ (pulse (cyl f) q) ∧
      ∀ i, P (time (endAt i)) b = 0 := by
  let r (k : Fin 3) (x : (X × I) × I) :=
    if x.2 = 0 then q k x.1 else fixed k (cyl f x.1)
  let g : (X × I) × I → Z × I := cyl f ∘ Prod.fst
  have hr : Fits g r := by
    intro k i x hx
    filter_upwards [continuous_fst.continuousAt.eventually (h k i x.1 hx),
      ((cc hf).comp continuous_fst).continuousAt.eventually (fixed_fits k i (g x) hx)]
      with y hy hy'
    unfold r
    split
    · exact hy
    · exact hy'
  have hzero (i : Bool) :
      P (cc (time (X := X) (endAt i))) (germ (pulse g r)) = 0 := by
    rw [P_germ,back_pulse,pulse_out (f := g ∘ cyl (atT (endAt i)))
      (fun y ↦ disk_end i (f y.1)),map_zero]
  obtain ⟨b,hb,hs⟩ := ends (fun i ↦ time (X := X) (endAt i))
    (pulse_closed ((cc hf).comp continuous_fst) hr) hzero
  refine ⟨b,?_,hs⟩
  rw [hb,P_germ,P_germ,P_germ,back_pulse,back_pulse,volume,back_pulse]
  have e₀ : (fun k ↦ r k ∘ atT 0) = q := by funext k x; simp [r,atT]
  have e₁ : (fun k ↦ r k ∘ atT 1) = fun k ↦ fixed k ∘ cyl f := by funext k x; simp [r,atT]
  rw [e₀,e₁]
  rfl

/-- Any choice of bits on the stage has the same nonzero relative class. -/
theorem volume_stage [CompactSpace X] {f : X → Z} (hf : Continuous f) (hk : Keeps f)
    {q : Fin 3 → X × I → F} (h : Fits (cyl f) q) :
    ¬ Relative (germ (pulse (cyl f) q)) (endsSet X) := by
  rintro ⟨b,hb,hs⟩
  obtain ⟨c,hc,hz⟩ := interpolate hf h
  refine vol_stage hf hk (b := c+b) (by rw [map_add,hc,hb,sub_add_cancel]) (fun i ↦ ?_)
  rw [map_add,hz,zero_add]
  apply restrict_zero hs
  intro x
  cases i
  · exact .inl rfl
  · exact .inr rfl

end TopologyByExample.OpenProblems.Resolved.GapProduct
