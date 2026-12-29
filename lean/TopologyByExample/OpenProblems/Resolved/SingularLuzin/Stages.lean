/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularLuzin.Frame
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen and dominating reals in the long iteration

The binary real added at a stage avoids the body of every earlier nowhere dense tree.
It appears at the following stage, so these reals are distinct. On a cofinal sequence
of stages of length ω₁ the Hechler functions give a dominating family.

The argument for domination adapts the proof in `PaddedMartin.Dominating` to a smaller
cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SingularLuzin

open TransitiveModel

variable {M : CTM.{u}} {κ : ZFSet.{u}} (d : Length M.carrier κ)
  {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hf : ZFSet.IsFunc κ d.frame.names book}
  {G : Set ZFSet.{u}} (hg : IsGeneric (d.frame.poset book hb hf κ (ZFSet.mem_insert _ _)) G)

/-- Restricting the same generic filter twice has the effect of the smaller restriction. -/
private theorem restricted {α β : ZFSet.{u}} (ha : α ∈ κ) (hb' : β ∈ κ) (hle : α ⊆ β) :
    d.frame.res (d.frame.res G β) α = d.frame.res G α := by
  ext p
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦
    ⟨⟨h.1, d.frame.conds_mono (trans d.mem ha) (trans d.mem hb') hle h.2⟩, h.2⟩⟩

include hg

/-- The intermediate extensions are increasing. -/
theorem level_mono {α β : ZFSet.{u}} (ha : α ∈ κ) (hb' : β ∈ κ) (hle : α ⊆ β) :
    d.frame.level G α ⊆ d.frame.level G β :=
  d.frame.extend_subset hb hf (ZFSet.mem_insert_of_mem _ hb') (ZFSet.mem_insert_of_mem _ ha)
    hle (d.frame.isGeneric_stage hb hf ha hg) (d.frame.isGeneric_stage hb hf hb' hg)
    (restricted d ha hb' hle)

variable (hh : d.frame.IsHechlerBook hb hf)
include hh

/-- Countable codes in the extension appear at a bounded stage. -/
theorem capture {A x : ZFSet.{u}} (ha : A ∈ M.carrier) (hc : IsCountableIn M.carrier A)
    (hx : x ∈ (M.extend _ hg).carrier) (hs : x ⊆ A) :
    ∃ β ∈ κ, x ∈ d.frame.level G β := by
  obtain ⟨β, hβ, _, h⟩ := d.frame.no_new_limit (hb := hb) (hbf := hf) (ZFSet.mem_insert _ _)
    (hh.ccc _) d.limit.2.1 d.limit.2.2 omega_mem subset_rfl d.bounded hg ha hc hx hs
  exact ⟨β, hβ, h⟩

/-- A real new at this stage avoids all the earlier nowhere dense trees. -/
theorem fresh {β : ZFSet.{u}} (hβ : β ∈ κ) :
    ∃ c ∈ cantorRealsIn (M.extend _ hg).carrier, c ∉ d.frame.level G β ∧
      (∀ γ ∈ κ, β ∈ γ → c ∈ d.frame.level G γ) ∧
      ∀ T ∈ d.frame.level G β, IsNowhereDenseTree T → ¬ InTreeBody c T := by
  have hs := d.limit.2.2 β hβ
  have he := restricted (G := G) d hβ hs fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hK := d.frame.isGeneric_stage hb hf hs hg
  have hK' : IsGeneric (d.frame.before hb hf hβ)
      (d.frame.res (d.frame.res G (insert β β)) β) :=
    he ▸ d.frame.isGeneric_stage hb hf hβ hg
  obtain ⟨c, hc, h⟩ := (hh.exists_reals hβ (ZFSet.mem_insert_of_mem _ hs) hK hK').2
  have hlev : (M.extend _ hK').carrier = d.frame.level G β := by
    change genericExtension _ _ _ = genericExtension _ _ _
    rw [he]
    rfl
  obtain ⟨hc', hcf⟩ := mem_cantorRealsIn.mp hc
  refine ⟨c, mem_cantorRealsIn.mpr ⟨d.frame.stage_subset_final hb hf hs hg hc', hcf⟩,
    fun hold ↦ ?_, fun γ hγ hbγ ↦ ?_, fun T ht ↦ h T (hlev ▸ ht)⟩
  · apply h (singletonTree c) (singletonTree_mem (hlev ▸ hold))
      (singletonTree_isNowhereDense hcf)
    exact fun s hs hsc ↦ ZFSet.mem_sep.mpr ⟨hs, hsc⟩
  · refine level_mono d hg hs hγ (fun x hx ↦ ?_) hc'
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hbγ
    exact (d.card.1.mem hγ).isTransitive _ hbγ hx

/-- A cofinal set of ω₁ stages suffices for domination. -/
theorem dominates {D : ZFSet.{u}} (hD : D ∈ M.carrier) (hs : D ⊆ κ)
    (hi : HasInjectionIn M.carrier D (aleph1In M.carrier))
    (hcof : ∀ β ∈ κ, ∃ α ∈ D, β ∈ α) :
    DominatingNumberEqAleph1In (M.extend _ hg).carrier := by
  let N := (M.extend _ hg).carrier
  have : TransitiveModel N := (M.extend _ hg).model
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hg.one_mem
  have hD' := hsub hD
  have hi' : HasInjectionIn N D (aleph1In N) := by
    rw [ccc_aleph1In_eq M _ (hh.ccc _) hg]
    exact hi.in_larger_model hsub
  have hw := omega_mem (M := M.carrier)
  have hww := prod_mem hw hw
  obtain ⟨S, hS, hSV⟩ := d.frame.exists_level hb hf hg hww
  have hO := omegaFunsIn_mem (M := N)
  change S ∈ N at hS
  have hle : Definable2 N EventuallyLe := CompactnessFails.definable_eventuallyLe
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) (P := fun β g ↦
    ∀ f ∈ omegaFunsIn N, ZFSet.pair β f ∈ S → EventuallyLe f g) hD' hO (by zfdef [hle])
    fun β hβ ↦ by
      have hstage : d.frame.IsHechlerStage hb hf (hs hβ) :=
        ⟨(hh β (hs hβ)).1, (hh β (hs hβ)).2.2⟩
      obtain ⟨g, hg, h⟩ := PaddedMartin.dominates_level d.limit hg hstage
      refine ⟨g, hg, fun f hf hfS ↦ ?_⟩
      have hff := (mem_omegaFunsIn.mp hf).2
      exact h f ((hSV β (hs hβ) f hff.1).mp hfS) hff
  refine ⟨ran F, ran_mem hF, hasInjectionIn_trans (ran_mem hF) hD' aleph1In_mem
    (hasInjectionIn_ran_of_func hD' hF hFf) hi', fun g hg ↦ ?_, fun f hfn ↦ ?_⟩
  · obtain ⟨β, h⟩ := mem_ran.mp hg
    exact (ZFSet.pair_mem_prod.mp (hFf.1 h)).2
  obtain ⟨hfN, hff⟩ := mem_omegaFunsIn.mp hfn
  obtain ⟨β, hβ, hfβ⟩ := capture d hg hh hww CompactnessFails.isCountableIn_prod_omega hfN hff.1
  obtain ⟨α, ha, hβα⟩ := hcof _ hβ
  have hα := hs ha
  refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFf)
    (dom_eq_of_isFunc hFf ▸ ha)⟩, h α ha f hfn ((hSV α hα f hff.1).mpr ?_)⟩
  exact level_mono d hg hβ hα ((d.card.1.mem hα).isTransitive _ hβα) hfβ

end TopologyByExample.Forcing.SingularLuzin
