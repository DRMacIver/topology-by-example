/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Cardinals
public import TopologyByExample.Forcing.PersistentTrees.Choice
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.HereditaryRows.UnboundedFree
import TopologyByExample.Forcing.PnRows.Kinds
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Choosing the bounding number while making the splitting number large

For a small bounding number, keep a scale unbounded through the Canjar
and free set stages. For a large bounding number intersperse Hechler
stages and use the full family of pairs in the Canjar construction.
In both cases cofinally many stages add an unsplit real and a Cohen real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PnRows CanjarIteration CanjarQSet

namespace PersistentTrees

variable {mode : FreeScope} {M : CTM.{u}} {T : ForcingPoset M.carrier} {B : Book M} {A : ZFSet.{u}}

/-- Use an ordinary Canjar stage as long as the family is still unbounded. -/
@[expose] def Canjar (M : CTM.{u}) (A : ZFSet.{u}) (V : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  Unbounded V (aleph1In M.carrier) A →
    Stage V (aleph1In M.carrier) ZFSet.omega rndBinSeqs A R

/-- A Hechler stage. -/
@[expose] def Dominating (M : CTM.{u}) (V : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  ∀ [TransitiveModel V], ∃ e ∈ V, Hechler.IsCopy V R (aleph1In M.carrier) e

theorem canjar_choice (hA : A ∈ M.carrier)
    (hd : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A) : CentredChoice M (Canjar M A) := by
  constructor
  · exact ⟨_, pair_mem omega_mem (pair_mem rndBinSeqs_mem hA), _, pure_stageProperty,
      fun _ _ hs _ ↦ stageProperty_iff rndBinSeqs_mem (hs hA)⟩
  intro V _ hs he hch
  by_cases hu : Unbounded V (aleph1In M.carrier) A
  · obtain ⟨R, hr, hr', h⟩ := CanjarIteration.exists_stage hch (hs hA) (he.symm ▸ hu) hd
    exact ⟨R, hr, he ▸ h.isCentredOrder hr hr', fun _ ↦ he ▸ h⟩
  have ho := hs (aleph1In_mem (M := M.carrier))
  exact ⟨_, prod_mem ho ho, isCentredOrder_prod ho (omega_subset_aleph1In ZFSet.omega_zero),
    fun h ↦ (hu h).elim⟩

theorem dominating_choice : CentredChoice M (Dominating M) := by
  constructor
  · obtain ⟨Φ, hΦ, he⟩ := Hechler.exists_property.{u}
    exact ⟨_, Hechler.FS_mem, Φ, hΦ, fun V _ _ R ↦
      (he V R _).trans ⟨fun h _ ↦ h, fun h ↦ h⟩⟩
  intro V _ _ he hCH
  obtain ⟨R, hr, hs, e, hm, hc⟩ := Hechler.exists_isCopy hCH
  exact ⟨R, hr, he ▸ hc.isCentredOrder hm hr hs, ⟨e, hm, he ▸ hc⟩⟩

theorem Often.large (h : Often B (Canjar M A))
    (hu : ∀ α, ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) A)
    {G} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  refine not_splitting_and_not_meagreCovering_of_cofinal M B.mem B.func (B := A)
    (fun γ hγ ↦ ?_) hG
  obtain ⟨α, hα, hγα, h⟩ := h γ hγ
  exact ⟨α, hα, (isOrdinal_aleph2In.mem hα).isTransitive _ hγα, fun K hK ↦
    h K hK (hu _ (B.index_lt hα) K hK)⟩

/-- When the second choice is also Canjar, the family stays unbounded. -/
theorem unbounded (h : PersistentBook mode B T (fun V _ ↦ Alternate (Canjar M A) (Canjar M A) V))
    (hA : A ∈ M.carrier) (hi : Increasing (aleph1In M.carrier) A)
    (hd : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A) (hu : Unbounded M.carrier (aleph1In M.carrier) A) :
    ∀ α, ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) A := by
  refine Book.unbounded_of_free_or_keep hA hi hd hu ?_
  intro α hα _ K hK hK'
  obtain ⟨S, _, hc⟩ := h.each α hα K hK
  by_cases ht : PersistentOrder mode (M.extend _ hK).carrier T.P T.le S
  · obtain ⟨D, _, _, _, hd, _, he⟩ := hc.1 ht
    exact .inl ⟨D, hd, he⟩
  obtain ⟨hp, hq⟩ := (hc.2 ht).2
  exact .inr (((eq_or_ne S ∅).elim hp hq hK').keep)

/-- The cardinal characteristics needed from the iteration before adding a branch. -/
@[expose] def Values (large : Bool) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ¬ SplittingNumberEqAleph1In V ∧ ¬ MeagreCoveringEqAleph1In V ∧
    (large ↔ ¬ BoundingNumberEqAleph1In V)

theorem exists_iteration (mode : FreeScope) (T : ForcingPoset M.carrier)
    (hg : GCHIn M.carrier) (large : Bool) :
    ∃ B : Book M, ∃ P Q, PersistentBook mode B T (fun V _ ↦ Alternate P Q V) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, Values large (M.extend _ hG).carrier := by
  have hch := gchIn_implies_chIn hg
  cases large
  case false =>
    obtain ⟨A, hA, hu, hi, hd, f, hf, hff, haf⟩ := exists_family hch
    have hc := canjar_choice hA hd
    obtain ⟨B, h⟩ := Alternate.exists_book mode T hg hc hc
    have hk := unbounded h hA hi hd hu
    refine ⟨B, _, _, h, fun G hG ↦ ?_⟩
    obtain ⟨hs, hcov⟩ := (often_left h).large hk hG
    have hb := boundingNumberEqAleph1In (N := M.carrier) (K := (M.extend _ hG).carrier)
      (subset_genericExtension _ hG.one_mem) (B.aleph1_stage B.index_top hG)
      (hk _ B.index_top G hG) hf hff haf
    exact ⟨hs, hcov, iff_of_false Bool.false_ne_true (not_not_intro hb)⟩
  case true =>
    let A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have ha : A ∈ M.carrier := prod_mem aleph1In_mem (prod_mem omega_mem omega_mem)
    have hc := canjar_choice ha fun ξ n v w hw h ↦ by
      obtain ⟨hξ, h⟩ := ZFSet.pair_mem_prod.mp h
      obtain ⟨hn, hv⟩ := ZFSet.pair_mem_prod.mp h
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr
        ⟨hn, isOrdinal_omega.isTransitive _ hv hw⟩⟩
    obtain ⟨B, h⟩ := Alternate.exists_book mode T hg hc dominating_choice
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨E, he, hE⟩ := Hechler.exists_eventuallySplits hch
    refine ⟨B, _, _, h, fun G hG ↦ ?_⟩
    obtain ⟨hs, hcov⟩ := (often_left h).large (fun _ _ _ _ _ _ ht ↦
      ⟨∅, h0, fun m hm ↦ by
        obtain ⟨v, hv, hv'⟩ := ht m hm
        exact ⟨m, hm, fun _ e ↦ e, v, hv, hv', ZFSet.pair_mem_prod.mpr
          ⟨h0, ZFSet.pair_mem_prod.mpr ⟨hm, hv⟩⟩⟩⟩) hG
    have hb := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func he hE
      (fun γ hγ ↦ by
        obtain ⟨α, hα, hγα, h⟩ := often_right h γ hγ
        exact ⟨α, hα, hγα, fun K hK ↦ h K hK⟩) hG
    exact ⟨hs, hcov, iff_of_true rfl hb.1⟩

assert_standard_axioms exists_iteration

end PersistentTrees

end TopologyByExample.Forcing
