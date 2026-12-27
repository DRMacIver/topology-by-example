/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Twist
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Stage
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names for the twists of relations

In a finite support iteration of posets on `ω₁`, the names of the iterands are functions from
`ω₁ × ω₁` to sets of conditions. Each name has a name for the twist of its relation by a code of a
fixed poset `T`. A name `F` and its twist are both names for ccc preorders if and only if the
product of the poset named by `F` with `T` is ccc.

* `IsTwistName`: a name for the twist of the relation with a given name.
* `exists_isTwistName`: every name has such a name.
* `TwistGood`: a name and the name of its twist are used at a stage.
* `definable3_twistGood`: this condition is definable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `F₂` is the name for the twist of the relation named by `F`. -/
def IsTwistName (M : Set ZFSet.{u}) [TransitiveModel M] (Λ F F₂ : ZFSet.{u}) : Prop :=
  ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ u, u ∈ apply F₂ z ↔
    ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧ u ∈ apply F w

/-- Being the name for the twist is definable. -/
theorem definable2_isTwistName {Λ : ZFSet.{u}} (hΛ : Λ ∈ M) : Definable2 M (IsTwistName M Λ) := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have h : Definable2 M fun F F₂ ↦ ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ u ∈ M,
      u ∈ apply F₂ z ↔ ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
        u ∈ apply F w := by zfdef
  refine h.of_iff fun ρ hρ ↦ forall₂_congr fun z hz ↦ ⟨fun h u ↦ ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩,
    fun h u _ ↦ h u⟩
  · exact (h u (trans (apply_mem (hρ 1) (trans h1 hz)) hu)).mp hu
  · have ⟨w, hw, _, hu'⟩ := hu
    exact (h u (trans (apply_mem (hρ 0) (trans h1 hw)) hu')).mpr hu

/-- Every name for a relation has a name for its twist. -/
theorem exists_isTwistName {T : ForcingPoset M} {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}
    (hC : IsCode T θ Λ f g) {P F : ZFSet.{u}} (hP : P ∈ M) (hF : F ∈ funsIn M
      (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M P)) :
    ∃ F₂ ∈ funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M P),
      IsTwistName M Λ F F₂ := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have hc := cntSubsetsIn_mem hP
  have hΛ := hC.mem'
  obtain ⟨hFM, hFf⟩ := (mem_funsIn h1 hc).mp hF
  obtain ⟨F₂, hF₂, hf, hs⟩ := exists_selector_of_definable h1 hc (P := fun z S ↦ ∀ u ∈ P, u ∈ S ↔
      ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧ u ∈ apply F w)
    (by zfdef) fun z hz ↦ by
      obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hz
      by_cases hle : T.Le (g ξ) (g η)
      · have hw := ZFSet.pair_mem_prod.mpr ⟨hC.fst ξ hξ, hC.fst η hη⟩
        refine ⟨_, apply_mem_codomain hFf hw, fun u _ ↦ ⟨fun h ↦ ⟨_, hw,
          (hC.twist ξ hξ η hη _).mpr ⟨rfl, hle⟩, h⟩, ?_⟩⟩
        rintro ⟨w, -, h, h'⟩
        rwa [((hC.twist ξ hξ η hη _).mp h).1] at h'
      · refine ⟨∅, (mem_cntSubsetsIn hP).mpr ⟨empty_mem M, ZFSet.empty_subset _,
          isCountableIn_empty⟩, fun u _ ↦ iff_of_false (ZFSet.notMem_empty u) ?_⟩
        rintro ⟨w, -, h, -⟩
        exact hle ((hC.twist ξ hξ η hη _).mp h).2
  refine ⟨F₂, (mem_funsIn h1 hc).mpr ⟨hF₂, hf⟩, fun z hz u ↦ ?_⟩
  have hsub {F w : ZFSet.{u}} (hF : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M P) F) (hw : w ∈ ZFSet.prod (aleph1In M) (aleph1In M)) (hu : u ∈ apply F w) :
      u ∈ P := ((mem_cntSubsetsIn hP).mp (apply_mem_codomain hF hw)).2.1 hu
  by_cases hu : u ∈ P
  · exact hs z hz u hu
  · exact iff_of_false (fun h ↦ hu (hsub hf hz h)) fun ⟨w, hw, _, h⟩ ↦ hu (hsub hFf hw h)

/-- The name for the twist is evaluated to the twist. -/
theorem nameValue_isTwistName {Λ F F₂ G : ZFSet.{u}} (h : IsTwistName M Λ F F₂) :
    nameValue (ZFSet.prod (aleph1In M) (aleph1In M)) F₂ G = twistRel (aleph1In M) Λ
      (nameValue (ZFSet.prod (aleph1In M) (aleph1In M)) F G) := by
  ext z
  simp only [nameValue, twistRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, hG⟩
    obtain ⟨w, hw, hz, h'⟩ := (h z hz t).mp ht
    exact ⟨w, ⟨hw, t, h', hG⟩, hz⟩
  · rintro ⟨w, ⟨hw, t, h', hG⟩, hz'⟩
    exact ⟨t, (h z hz t).mpr ⟨w, hw, hz', h'⟩, hG⟩

/-- The name `F` and the name for its twist are used at the stage `α` with the order `l`. For the
names of preorders this says that the product with the coded poset is ccc. -/
def TwistGood (I : FSFrame M) (Λ α l F : ZFSet.{u}) : Prop :=
  I.Good α l F ∧ ∃ F₂ ∈ I.names, IsTwistName M Λ F F₂ ∧ I.Good α l F₂

/-- The condition on the names in the bookkeeping is definable. -/
theorem definable3_twistGood (I : FSFrame M) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M) :
    Definable3 M fun α l F ↦ α ∈ I.L ∧ F ∈ I.names ∧ TwistGood I Λ α l F := by
  have hg := I.good_definable
  have ht := definable2_isTwistName hΛ
  have hN := I.names_mem
  have hL := I.L_mem
  unfold TwistGood
  zfdef [hg, ht]

end TopologyByExample.Forcing.CoherentTree
