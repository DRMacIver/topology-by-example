/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.AllStages
public import TopologyByExample.Wip.EightModels.Iteration.Bookkeeping
public import TopologyByExample.Wip.EightModels.Iteration.FinalValues
import TopologyByExample.Wip.EightModels.Iteration.ClosedDiamond

/-!
# The iteration theorem

We put together the iteration of length `ω₂` over a model of CH in which all tasks are done. The
only hypothesis which is left concerns single models: `Solvable` says that the required
ultrafilters exist in the intermediate extensions.

* `AllTree.treeStage`: the stage `j` consists of trees guided by an ultrafilter with the property.
* `exists_parameter_stage`: every real is the stage parameter at cofinally many stages.
* `exists_final_model`: the iteration theorem.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting

variable {M N : CTM.{u}} {κ b j B e S f x : ZFSet.{u}} {hκ : κ ∈ M.carrier}
  {H G : Set ZFSet.{u}} {Z : ForcingPoset M.carrier} {φ : Fm} {π : ℕ → ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {D : GuideData N.carrier}
  {P : ForcingPoset N.carrier}

/-- The property which the ultrafilter at the stage `j` has in the extension by this stage. Here `K`
is the name of the ultrafilter, and `c` is the parameter of the stage. -/
@[expose] def StageProperty (D : GuideData N.carrier) (G : Set ZFSet.{u}) (B f : ZFSet.{u}) (φ : Fm)
    (π : ℕ → ZFSet.{u}) (j : ZFSet.{u}) : Prop :=
  ∃ Q K, TreeStage D j Q K ∧ ∀ hG : IsGeneric Q (cutGen G j), ∃ c, ZFSet.pair j c ∈ f ∧
    (∀ a ∈ stageNames B (Q.P ∩ B), (∃ r ∈ coreFilter (cutGen G j) B, ZFSet.pair a r ∈ K) ↔
      ev (cutGen G j) ZFSet.omega a ∈ family N Q hG K) ∧
    Fm.Holds (coreFilter (cutGen G j) B) K φ (stageEnv B (Q.P ∩ B) c π)

/-- If all tasks are done, then the ultrafilters at the stages have the required property. -/
theorem AllTree.treeStage (hall : AllTree D H B e S f φ π) (hc : Catalogue M κ hκ Z B e)
    (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ)
    (hF : Follows D (genericFrame h hκo hb Z) R) (hD : D.IsIteration) (hf : f ∈ M.carrier)
    (hπ : ∀ i, π i ∈ M.carrier) (hj : j ∈ D.κ) (hjS : j ∈ S) (hjb : j ∉ D.b) :
    StageProperty D G B f φ π j := by
  have hcut := D.cut_top.of_mem hj
  obtain ⟨Q, hQ, -⟩ := (hD.good hcut).exists_stage hcut
  obtain ⟨K, h1, h2, h3, h4⟩ := hall.holds hc h hκo hb hF hD hf hπ hj hjS hjb hQ
  exact ⟨Q, K, ⟨hQ, hj, hjb, h1, h2, h3⟩, fun hG ↦ h4 _ hG⟩

/-- **Every real is a stage parameter.** If the function `f` takes each element of the catalogue as
a value at cofinally many stages, then every real `x` of the last extension has a name which is the
parameter of cofinally many stages, and which gives `x` already there. -/
theorem exists_parameter_stage (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hb1 : b ⊆ {∅})
    (hF : Follows D (genericFrame h hκo hb Z) R) (hD : D.IsIteration)
    (hκ2 : D.κ = aleph2In N.carrier) (hP : D.IsStage D.κ P) (hG : IsGeneric P G)
    (hfc : ∀ c ∈ B, ∀ β ∈ κ, ∃ j ∈ κ, β ⊆ j ∧ ZFSet.pair j c ∈ f)
    (hx : x ∈ (N.extend P hG).carrier) (hxω : x ⊆ ZFSet.omega) :
    ∃ c ∈ B, ∃ β₀ ∈ κ, ∀ β ∈ κ, β₀ ⊆ β → ∃ j ∈ κ, β ⊆ j ∧ ZFSet.pair j c ∈ f ∧
      ev (cutGen G j) ZFSet.omega c = x := by
  have hbb : D.b = b := hF.base
  have hDκ : D.κ = κ := hF.length
  have hω2 : ZFSet.omega.{u} ⊆ D.κ := hκ2 ▸ omega_subset_alephNatIn 2
  have h1κ : ({∅} : ZFSet.{u}) ∈ D.κ := hω2 (zfNat_mem_omega 1)
  have hbκ : D.b ⊆ D.κ := (hbb ▸ hb1).trans (D.κ_ord.isTransitive _ h1κ)
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨β₁, hβ₁, h1⟩ := exists_stage_mem hD hκ2 hbκ hP hG hw
    (hasInjectionIn_of_subset hw omega_subset_aleph1In) hx hxω
  obtain ⟨β₀, hβ₀, h2, h3⟩ : ∃ β₀ ∈ D.κ, β₁ ⊆ β₀ ∧ {∅} ⊆ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (D.κ_ord.mem hβ₁) (D.κ_ord.mem h1κ) with h | h | h
    · exact ⟨_, h1κ, (D.κ_ord.mem h1κ).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, h1κ, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hβ₁, fun _ h ↦ h, (D.κ_ord.mem hβ₁).isTransitive _ h⟩
  have hbβ : D.b ⊆ β₀ := (hbb ▸ hb1).trans h3
  have hcut := D.cut_top.of_mem hβ₀
  obtain ⟨Q, hQ, -⟩ := (hD.good hcut).exists_stage hcut
  have hQG := isGeneric_cutGen D.cut_top hβ₀ hbβ (hD.good D.cut_top) hP hQ hG
  obtain ⟨c, hcn, rfl⟩ := namedIn_stage hc h hκo hb hF hD hcut hbβ hQ _ hQG x
    (h1 β₀ hβ₀ h2 Q hQ hQG) hxω
  obtain ⟨hcB, hcs⟩ := mem_stageNames.mp hcn
  refine ⟨c, hcB, β₀, hDκ ▸ hβ₀, fun β hβ hββ ↦ ?_⟩
  obtain ⟨j, hj, hβj, hjc⟩ := hfc c hcB β hβ
  refine ⟨j, hj, hβj, hjc, ?_⟩
  ext n
  rw [mem_ev, mem_ev]
  refine and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_left fun hr ↦ ?_
  have hrQ := (ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hcs hr)).2).1
  have hrd := (D.mem_conds.mp (hQ.P_eq ▸ hrQ)).2
  exact ⟨fun h ↦ ⟨h.1, hrd⟩, fun h ↦ ⟨h.1, hrd.trans (hββ.trans hβj)⟩⟩

/-- **The iteration theorem.** Let CH hold in `M`, let `Z` be a small ccc poset, and let `f` be a
function which takes each element of the catalogue as a value at cofinally many stages below `ω₂`.
If the required ultrafilters exist in all intermediate models, then there is an extension in which
the continuum is `ℵ₂`, families of `ℵ₁` functions are not unbounded, families of `ℵ₁` sets are not
splitting, the ultrafilter at each stage above the base has the required property for the parameter
of the stage, and every real is the parameter of cofinally many stages. -/
theorem exists_final_model (hCH : CHIn M.carrier) (hZ : HasCCC M.carrier Z)
    (hZs : HasInjectionIn M.carrier Z.P (aleph1In M.carrier))
    (hb : b ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hb1 : b ⊆ {∅})
    (hc : Catalogue M (aleph2In M.carrier) aleph2In_mem Z B e) (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph2In M.carrier) B f)
    (hfc : ∀ c ∈ B, ∀ β ∈ aleph2In M.carrier, ∃ j ∈ aleph2In M.carrier, β ⊆ j ∧ ZFSet.pair j c ∈ f)
    (hπ : ∀ i, π i ∈ M.carrier)
    (hsol : Solvable M (aleph2In M.carrier) Z b B e (aleph2In M.carrier) f φ π) :
    ∃ (N : CTM.{u}) (H : Set ZFSet.{u}) (h : IsPatternModel M N (aleph2In M.carrier) aleph2In_mem H)
      (D : GuideData N.carrier) (P : ForcingPoset N.carrier) (G : Set ZFSet.{u})
      (hG : IsGeneric P G),
      Follows D (genericFrame h isOrdinal_aleph2In hb Z)
        (Recipe N H B e (fmTask B (aleph2In M.carrier) f φ π)) ∧
      D.IsIteration ∧ D.IsStage D.κ P ∧ D.κ = aleph2In N.carrier ∧
      ContinuumEqAleph2In (N.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (N.extend P hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (N.extend P hG).carrier ∧
      (∀ j ∈ D.κ, j ∉ D.b → StageProperty D G B f φ π j) ∧
      ∀ x ∈ (N.extend P hG).carrier, x ⊆ ZFSet.omega → ∃ c ∈ B, ∃ β₀ ∈ D.κ, ∀ β ∈ D.κ, β₀ ⊆ β →
        ∃ j ∈ D.κ, β ⊆ j ∧ ZFSet.pair j c ∈ f ∧ ev (cutGen G j) ZFSet.omega c = x := by
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  obtain ⟨H, hH, -⟩ := exists_generic M (patternForcing M.carrier (aleph2In M.carrier) FS
    aleph2In_mem FS_mem) (ForcingPoset.one_mem_P _)
  have h : IsPatternModel M (M.extend _ hH) (aleph2In M.carrier) aleph2In_mem H := ⟨hH, rfl⟩
  obtain ⟨D, hF, hD, hall⟩ := exists_iteration_allTree h hc hκo hb hb1 hZ aleph2In_mem hf
    (fun j hj _ ↦ (hff.2 j hj).exists) hπ hsol
  have hDκ : D.κ = aleph2In M.carrier := hF.length
  have hbb : D.b = b := hF.base
  have hκ2 := hDκ.trans (h.aleph2In_eq hCH).symm
  obtain ⟨P, hP, -⟩ := (hD.good D.cut_top).exists_stage D.cut_top
  obtain ⟨G, hG, -⟩ := exists_generic _ P P.one_mem_P
  have h1κ : ({∅} : ZFSet.{u}) ∈ D.κ := hκ2 ▸ omega_subset_alephNatIn 2 (zfNat_mem_omega 1)
  have hbκ : D.b ⊆ D.κ := (hbb ▸ hb1).trans (D.κ_ord.isTransitive _ h1κ)
  have hst (j : ZFSet.{u}) (hj : j ∈ D.κ) (hjb : j ∉ D.b) : StageProperty D G B f φ π j :=
    hall.treeStage hc h hκo hb hF hD hf hπ hj (hDκ ▸ hj) hjb
  have hcof : CofinalTrees D := by
    intro i hi
    have hsucc : insert i i ∈ D.κ := hκ2 ▸ isLimitOrdinal_aleph2In.2.2 i (hκ2 ▸ hi)
    -- The successor of a stage does not belong to the base.
    obtain ⟨Q, K, ht, -⟩ := hst _ hsucc fun h1 ↦ by
      have h2 : insert i i = (∅ : ZFSet.{u}) := ZFSet.mem_singleton.mp (hb1 (hbb ▸ h1))
      exact ZFSet.notMem_empty i (h2 ▸ ZFSet.mem_insert i i)
    exact ⟨_, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, Q, K, ht⟩
  have hZN : HasInjectionIn (M.extend _ hH).carrier (genericFrame h hκo hb Z).Z.P
      (aleph1In (M.extend _ hH).carrier) := by
    rw [h.aleph1In_eq]
    obtain ⟨g, hg, hgi⟩ := hZs
    exact ⟨g, h.sub hg, hgi⟩
  refine ⟨_, H, h, D, P, G, hG, hF, hD, hP, hκ2,
    hcof.continuum hD hκ2 hbκ hP hG hF (h.chIn hCH) hZN, hcof.not_bounding hD hκ2 hbκ hP hG,
    hcof.not_splitting hD hκ2 hbκ hP hG, hst, fun x hx hxω ↦ ?_⟩
  rw [hDκ]
  exact exists_parameter_stage hc h hκo hb hb1 hF hD hκ2 hP hG hfc hx hxω

end TopologyByExample.Forcing.EightModels

end
