/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Subbasis
public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Fibres
public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Markers
public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Flags
import Mathlib.Tactic

/-!
# Four open maps with compact Hausdorff fibres

Starting with a point-countable base on X, the map Y → X records
labels by marks and assigns the remaining ones to levels. Over Y add
finite words of active labels. The resulting Z has a σ-point-finite
open subbasis, so the flag construction gives the first two maps
M → N → Z with M metrizable. Throughout the construction all the
intermediate spaces can be kept T₁, or Hausdorff for Hausdorff X.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin

variable {X : Type} [tX : TopologicalSpace X]

private theorem chain (P : ∀ A : Type, TopologicalSpace A → Prop)
    {M N Z Y : Type} [tM : TopologicalSpace M] [tN : TopologicalSpace N]
    [tZ : TopologicalSpace Z] [tY : TopologicalSpace Y] (hM : MetrizableSpace M)
    (hN : P N tN) (hZ : P Z tZ) (hY : P Y tY) (hX : P X tX)
    {p : M → N} {q : N → Z} {r : Z → Y} {s : Y → X}
    (hp : IsOpenBicompactMap p) (hq : IsOpenBicompactMap q)
    (hr : IsOpenBicompactMap r) (hs : IsOpenBicompactMap s) :
    InMobiGen P @AnySpaceClass @AnyFiberClass 4 X := by
  let A : Fin 5 → Type := fun j ↦ match j with
    | 0 => M
    | 1 => N
    | 2 => Z
    | 3 => Y
    | 4 => X
  let t : ∀ j, TopologicalSpace (A j) := fun j ↦ match j with
    | 0 => tM
    | 1 => tN
    | 2 => tZ
    | 3 => tY
    | 4 => tX
  refine ⟨A, t, hM, trivial, ?_, ?_, ⟨Homeomorph.refl X⟩⟩
  · intro j hj
    match j with
    | 0 => exact (hj rfl).elim
    | 1 => exact hN
    | 2 => exact hZ
    | 3 => exact hY
    | 4 => exact hX
  intro j
  match j with
  | 0 => exact ⟨p, hp, fun _ ↦ trivial⟩
  | 1 => exact ⟨q, hq, fun _ ↦ trivial⟩
  | 2 => exact ⟨r, hr, fun _ ↦ trivial⟩
  | 3 => exact ⟨s, hs, fun _ ↦ trivial⟩

private theorem four [T1Space X] (h : HasPointCountableBase X)
    (P : ∀ A : Type, TopologicalSpace A → Prop)
    (sep : ∀ (A : Type) [t : TopologicalSpace A],
      T1Space A → (T2Space X → T2Space A) → P A t) :
    InMobiGen P @AnySpaceClass @AnyFiberClass 4 X := by
  obtain ⟨Y, tY, s, J, A, D, V, O, hY, hY', hs, ha, hd, he, hf, hv, hp, hc, ho, hg⟩ :=
    markers h
  let m : Marking Y J := ⟨A, D, V, O, ha, hd, he, hf, hv, hp, hc, ho, hg⟩
  have hz (h₂ : T2Space X) : T2Space (Stage m) := by
    have := hY' h₂
    infer_instance
  obtain ⟨M, N, tM, tN, p, q, hm, hn, hn', h₁, h₂⟩ :=
    from_point_finite (level m) (generate_levels m) (finite_level m)
  exact chain P hm (sep N hn (hn' ∘ hz)) (sep (Stage m) inferInstance hz)
    (sep Y hY hY') (sep X inferInstance id) h₁ h₂ (bicompact_pt m) hs

/-- Every T₁ space with a point-countable base belongs to generation four of MOBI₁. -/
theorem four_t1 [T1Space X] (h : HasPointCountableBase X) :
    InMobiGen @IsT1Class @AnySpaceClass @AnyFiberClass 4 X :=
  four h @IsT1Class fun _ _ h₁ _ ↦ h₁

/-- For a Hausdorff target all the intermediate spaces can also be Hausdorff. -/
theorem four_t2 [T2Space X] (h : HasPointCountableBase X) :
    InMobiGen @IsT2Class @AnySpaceClass @AnyFiberClass 4 X :=
  four h @IsT2Class fun _ _ _ h₂ ↦ h₂ inferInstance

end TopologyByExample.OpenProblems.Resolved.FilteredBase
