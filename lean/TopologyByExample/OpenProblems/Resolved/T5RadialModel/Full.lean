/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.IdealStep
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Dichotomy

/-!
# A single proper forcing for all increasing ladders

Enumerate the increasing ladders by ordinals. The simultaneous forcing
of Eisworth, Nyikos and Shelah has a positive generic set at every tall
coordinate and supplies the ideal step used for the column dichotomy.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection ProperIteration CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ : ZFSet.{u}}

/-- Definability of increasing ladders. -/
theorem definable_increasing (hk : κ ∈ V) : Definable1 V (Increasing κ) := by
  have hd : Definable1 V fun R ↦
      (∀ α ∈ κ, ∀ x ∈ κ, ZFSet.pair α x ∈ R → x ∈ α) ∧ ∀ α ∈ κ, ∀ β ∈ κ, α ∈ β →
        ∃ E ∈ V, IsFiniteIn V E ∧ ∀ x ∈ κ, ZFSet.pair α x ∈ R → ZFSet.pair β x ∉ R → x ∈ E := by
    zfdef [definable1_isFiniteIn (M := V)]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ⟨fun h a ha b hb hab ↦ ?_,
    fun h a ha b hb hab ↦ ?_⟩
  · obtain ⟨E, -, he, hsub⟩ := h a ha b hb hab
    exact (IsFiniteIn.finite he).subset fun _ hx ↦ hsub _ hx.1 hx.2.1 hx.2.2
  obtain ⟨E, hE, he, hs⟩ := exists_isFiniteIn_of_finite (M := V) (h a ha b hb hab)
    fun _ hx ↦ trans hk hx.1
  exact ⟨E, hE, he, fun x hx hax hbx ↦ (hs x).mpr ⟨hx, hax, hbx⟩⟩

/-- All increasing ladders can be included in a single simultaneous forcing. -/
theorem exists_full (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ D : ENS.Ladder V, Full D := by
  have hk : aleph1In V ∈ V := aleph1In_mem
  let B := ZFSet.prod (aleph1In V) (aleph1In V)
  let L := ZFSet.sep (Increasing (aleph1In V)) (powersetIn V B)
  have hb : B ∈ V := prod_mem hk hk
  have hl : L ∈ V := sep_mem_of_definable (definable_increasing hk) (powersetIn_mem hb)
  obtain ⟨I, hi, ho, f, hf, hff, hs⟩ := TransitiveModel.choice hl
  let G := ZFSet.pairSep (fun i z ↦ ∃ R ∈ L, ZFSet.pair i R ∈ f ∧ z ∈ R) I B
  have hg : G ∈ V := pairSep_mem (by zfdef) hi hb
  have he {i z} (hi' : i ∈ I) (hz : z ∈ B) :
      ZFSet.pair i z ∈ G ↔ z ∈ apply f i := by
    constructor
    · intro h
      obtain ⟨j, _, y, _, eq, R, _, hr, hy⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hr]
    exact fun h ↦ ZFSet.mem_pairSep.mpr
      ⟨_, hi', _, hz, rfl, _, apply_mem_codomain hff hi', edge hff hi', h⟩
  have hinc {i} (hi' : i ∈ I) : Increasing (aleph1In V) (apply f i) :=
    (ZFSet.mem_sep.mp (apply_mem_codomain hff hi')).2
  refine ⟨⟨I, hi, fun _ h ↦ ho.mem h, G, hg, ?_, ?_⟩, ?_⟩
  · exact fun _ h _ ha _ hx hz ↦ (hinc h).1 _ ha _ hx
      ((he h (ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩)).mp hz)
  · intro i h α ha β hβ hab
    refine ((hinc h).2 α ha β hβ hab).subset fun x hx ↦ ⟨hx.1, ?_, ?_⟩
    · exact (he h (ZFSet.pair_mem_prod.mpr ⟨ha, hx.1⟩)).mp hx.2.1
    exact fun hx' ↦ hx.2.2 ((he h (ZFSet.pair_mem_prod.mpr ⟨hβ, hx.1⟩)).mpr hx')
  intro R hr hsub hi'
  obtain ⟨i, hii, hie⟩ := hs R (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hb).mpr ⟨hr, hsub⟩, hi'⟩)
  refine ⟨i, hii, fun α ha x hx ↦ ?_⟩
  exact (he hii (ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩)).trans
    (by rw [apply_eq_of_mem (isFunction_of_isFunc hff) hie])

/-- The simultaneous generic set at the required coordinate works for every tall ladder. -/
theorem Full.idealStep {M : CTM.{u}} {D : ENS.Ladder M.carrier} (h : Full D) :
    IdealStep M D.poset := by
  intro R hr hs hi hh G hg
  obtain ⟨i, hii, he⟩ := h R hr hs hi
  obtain ⟨B, hb, hb', hu, ht⟩ := D.positive hg hii (hh.tall D he)
  refine ⟨B, hb, ⟨hb', hu⟩, fun γ hγ ↦ ?_⟩
  have hM : M.carrier ⊆ (M.extend D.poset hg).carrier := subset_genericExtension _ hg.one_mem
  have hγ' := hM (trans aleph1In_mem hγ)
  obtain ⟨f, hf, hfi⟩ := isCountableIn_of_mem_aleph1In hγ
  have hB := inter_mem hb hγ'
  obtain ⟨α, ha, E, hE, hcov⟩ := ht _ hB (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    (isCountableIn_of_subset hB hγ' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) ⟨f, hM hf, hfi⟩)
  refine ⟨_, ha, (IsFiniteIn.finite ((mem_finSubsetsIn aleph1In_mem).mp hE).2.2).subset fun x hx ↦ ?_⟩
  exact (hcov x (ZFSet.mem_inter.mpr ⟨hx.1, hx.2.1⟩)).resolve_right
    (fun h ↦ hx.2.2 ((he _ ha x (hb' hx.1)).mp h))

/-- At each single stage the ideal step can be supplied by a totally proper
poset satisfying the isomorphism condition for a ground set of labels. -/
theorem exists_idealStep (M : CTM.{u}) :
    ∃ (L : ZFSet.{u}) (Q : ForcingPoset M.carrier), L ∈ M.carrier ∧ IsPicOn L Q ∧
      RowHitting.TotallyProper M.carrier Q ∧ IdealStep M Q := by
  obtain ⟨D, h⟩ := exists_full M.carrier
  exact ⟨D.I, D.poset, D.labels, D.pic (fun _ h ↦ h), D.total, h.idealStep⟩

end TopologyByExample.Forcing.Columns
