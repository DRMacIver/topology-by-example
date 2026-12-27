/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PointLabels
import TopologyByExample.Forcing.CohenSymmetry.Sequence

/-!
# Sequential compactness and countable spread on nonunique labels

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

namespace Pulled

variable (d : Pulled κ X B q C)
include d

/-- Pull back a convergent subsequence of the sequence of images. -/
theorem sequential (hk : κ ∈ V) (hx : X ∈ V) (hq : q ∈ V)
    (h : SequentialAt V ZFSet.omega X B) : SequentialAt V ZFSet.omega κ C := by
  intro f hf hF
  obtain ⟨x, hX, r, hr, hr', hi, hc⟩ := h _
    (compFunc_mem omega_mem hk hx hf hq) (isFunc_compFunc hF d.onto.1)
  obtain ⟨a, ha, hax⟩ := d.onto.2 _ hX
  refine ⟨_, ha, _, hr, hr', hi, fun U hu hau ↦ ?_⟩
  obtain ⟨A, hA, he⟩ := d.source _ hu
  have hxa := (he _ ha).mp hau
  rw [apply_eq_of_mem (isFunction_of_isFunc d.onto.1) hax] at hxa
  obtain ⟨m, hm, hd⟩ := hc _ hA hxa
  refine ⟨_, hm, fun n hn hmn j hj hnj b hb hjb ↦ (he _ hb).mpr ?_⟩
  have hy := apply_mem_codomain d.onto.1 hb
  exact hd n hn hmn j hj hnj _ hy (pair_mem_compFunc.mpr ⟨hj, hy, b, hb,
    hjb, edge d.onto.1 hb⟩)

/-- Any finite subcover on the labels would give one on the space. -/
theorem uncovered (hb : B ∈ V) (h : Uncovered V X B) : Uncovered V κ C := by
  intro D _ hs hf hc
  obtain ⟨F, hm, hfb, hfin, hF⟩ := finite_select hb (IsFiniteIn.finite hf)
    (R := fun U A ↦ ∀ a ∈ κ, a ∈ U ↔ apply q a ∈ A) (fun _ h ↦ d.source _ (hs h))
  apply h F hm hfb hfin
  intro x hx
  obtain ⟨a, ha, hax⟩ := d.onto.2 x hx
  obtain ⟨U, hu, hau⟩ := hc _ ha
  obtain ⟨A, ha', he⟩ := hF _ hu
  exact ⟨_, ha', apply_eq_of_mem (isFunction_of_isFunc d.onto.1) hax ▸ (he _ ha).mp hau⟩

/-- All the positive branch requirements survive relabelling. -/
theorem good (hk : κ ∈ V) (hx : X ∈ V) (hb : B ∈ V) (hq : q ∈ V)
    (h : Good V X B) : Good V κ C :=
  ⟨⟨d.base h.1.1, d.regular h.1.2⟩, d.sequential hk hx hq h.2.1, d.uncovered hb h.2.2⟩

/-- No two points of a relatively discrete set have the same image.
The image is relatively discrete as well. -/
theorem thin (hq : q ∈ V) (h : ThinAt V ZFSet.omega X B) :
    ThinAt V ZFSet.omega κ C := by
  intro D hd hs hD
  have hr := restrict_mem hq hd
  have hf := restrict_func d.onto.1 hs
  have hm := ran_mem hr
  have hsub : ran (restrict q D) ⊆ X := by
    intro y hy
    obtain ⟨i, hi, rfl⟩ := value hf hy
    exact apply_mem_codomain hf hi
  have hmem {a y : ZFSet.{u}} (h : ZFSet.pair a y ∈ restrict q D) :
      a ∈ D ∧ apply q a = y := by
    obtain ⟨hy, ha⟩ := pair_mem_restrict.mp h
    exact ⟨ha, apply_eq_of_mem (isFunction_of_isFunc d.onto.1) hy⟩
  have hi : HasInjectionIn V D (ran (restrict q D)) := by
    refine ⟨_, hr, retarget hf (fun _ h ↦ h), fun a _ b hb y _ hay hby ↦ ?_⟩
    obtain ⟨U, hu, hbu, he⟩ := hD b hb
    obtain ⟨A, _, hA⟩ := d.source _ hu
    apply he _ (hmem hay).1
    apply (hA _ (hs (hmem hay).1)).mpr
    rw [(hmem hay).2, ← (hmem hby).2]
    exact (hA _ (hs hb)).mp hbu
  refine hasInjectionIn_trans hd hm omega_mem hi (h _ hm hsub ?_)
  intro x hx
  obtain ⟨a, ha⟩ := mem_ran.mp hx
  obtain ⟨U, hu, hau, he⟩ := hD a (hmem ha).1
  obtain ⟨A, hA, hU⟩ := d.source _ hu
  refine ⟨_, hA, (hmem ha).2 ▸ (hU _ (hs (hmem ha).1)).mp hau, fun y hy hya ↦ ?_⟩
  obtain ⟨b, hb⟩ := mem_ran.mp hy
  have heq := he b (hmem hb).1 ((hU _ (hs (hmem hb).1)).mpr ((hmem hb).2.symm ▸ hya))
  exact (hmem hb).2.symm.trans ((congrArg (apply q) heq).trans (hmem ha).2)

end Pulled

end SpaceCase

end TopologyByExample.Forcing.TightIteration
