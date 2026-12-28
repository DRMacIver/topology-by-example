/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRoute
import all TopologyByExample.OpenProblems.Resolved.TowerPathsModel
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.Preservation.SigmaCentred
import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.NSVTower.CentredModel

/-!
# The growth extension on finite paths

Use codes of walks as the growth sets for Dow's forcing. The original
NSV intervals still have separators in the extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Walk

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {T W B e : ZFSet.{u}}

private theorem realize (hG : IsGeneric P G) (hc : IsCopy (blocks N P.P B) P.le P.P e)
    (he : e ∈ N) (hB : B ∈ N) (hP : P.P = aleph2In N)
    (ht : T ∈ N) (hw : W ∈ N) (hl : Lists W) (h : IntervalOrder.Strict ZFSet.omega (aleph1In N) T)
    (hb : ∀ i k, ZFSet.pair i k ∈ B → i ∈ aleph1In N)
    (hr : ∀ i ∈ aleph1In N, ∃ D ∈ powersetIn N ZFSet.omega,
        Row T W i D ∧ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ B ↔ k ∈ D)
    [TransitiveModel (genericExtension N P.P G)] :
    Crossing.Wide (blocks N P.P B) e G ∧
      Routes (genericExtension N P.P G) ZFSet.omega (aleph1In N) T := by
  obtain ⟨A, -, Z, hz, ha, hZ⟩ := levels ht hw
  have ho (i) (hi : i ∈ aleph1In N) : Often fun k ↦ ZFSet.pair i k ∈ B := by
    obtain ⟨_, -, hd, he⟩ := hr i hi
    exact hd.1.mono fun k hk ↦ (he k hk).mpr
  have hx (i k) (hk : k ∈ ZFSet.omega.{u}) (hb' : ZFSet.pair i k ∈ B) : k ∉ apply A i := by
    have hi := hb i k hb'
    obtain ⟨_, -, hd, he⟩ := hr i hi
    exact fun hl ↦ (hd.2.1 _ ((he k hk).mp hb')).2 ((ha _ hi k hk).mp hl)
  have htr : Traces (aleph1In N) B Z := by
    intro i hi x hx hix hn
    obtain ⟨_, -, hd, he⟩ := hr i hi
    obtain ⟨m, hm, hu⟩ := hd.low h hi hx hix
    obtain ⟨k, hk, hmk, hbk, hn⟩ := hn m hm
    exact hn ((hZ x hx k hk).mpr ((ha x hx k hk).mpr (hu k ((he k hk).mp hbk) hmk)))
  obtain ⟨hwide, C, hC, hs, h₁, h₂, htest⟩ :=
    Crossing.create_range hG hc he hB hz hP hb ho hx hZ htr
  refine ⟨hwide, W, subset_genericExtension P hG.one_mem hw, C, hC, hs, ?_, ?_, ?_, ?_, ?_⟩
  · intro k hk
    obtain ⟨m, hm, h⟩ := bound (hl.finite k hk) fun _ h ↦ h.1
    exact ⟨_, hm, fun n hn h' ↦ h n ⟨hn, h'⟩⟩
  · intro m hm
    have hmm := trans (M := N) omega_mem hm
    refine htest (fun k ↦ High ZFSet.omega W k m) (by unfold High; zfdef) ?_
    intro i _ hf
    obtain ⟨k, -, -, hk, -⟩ := hf _ ZFSet.omega_zero
    obtain ⟨D, -, hd, he⟩ := hr i (hb i k hk)
    obtain ⟨b, hb, hu⟩ := hd.2.2.1 m hm
    obtain ⟨j, hj, hbj, hbj', hn⟩ := hf b hb
    exact hn (hu _ ((he j hj).mp hbj') hbj)
  · rintro x hx _ _ rfl
    have hxm := trans aleph1In_mem hx
    refine htest (fun k ↦ Good ZFSet.omega T W k x (insert x x))
      (by unfold Good Low Pass; zfdef) ?_
    intro i _ hf
    obtain ⟨k, -, -, hk, -⟩ := hf _ ZFSet.omega_zero
    have hi := hb i k hk
    obtain ⟨D, hD, hd, he⟩ := hr i hi
    obtain ⟨b, hb, hu⟩ := hd.good h hi hx ((mem_powersetIn omega_mem).mp hD).2
    obtain ⟨j, hj, hbj, hbj', hn⟩ := hf b hb
    exact hn (hu _ ((he j hj).mp hbj') hbj)
  · exact fun i hi ↦ (h₁ i hi).mono fun k hk h ↦ ⟨h.1, fun hl ↦ h.2 ((ha i hi k hk).mpr hl)⟩
  intro X hX hXC ho
  obtain ⟨i, hi, hh⟩ := h₂ X hX hXC ho
  exact ⟨_, hi, hh.mono fun k hk h ↦ ⟨h.1, (ha i hi k hk).mp h.2⟩⟩

/-- The tower with paths and the Souslin tree coexist in a single model. -/
theorem model : ∃ V : CTM.{u}, Routed V.carrier ∧ ExistsBinarySouslinTreeIn V.carrier := by
  obtain ⟨M, ⟨S, hs, hst⟩, hma, hch, hsize, -, A, ha, hA, hsc⟩ :=
    exists_ctm_st_ma_sigma_centred_nsv.{u}
  obtain ⟨_, -, T, ht, -, -, -, hm, -⟩ := Crossing.differences ha hA
  have h := IntervalOrder.strict hA hm
  obtain ⟨W, hw, hl⟩ := lists M.carrier
  obtain ⟨B, hb, hrow, hr⟩ := rows h ht hl hw
  obtain ⟨P, hp, hσ, e, he, hc⟩ := Crossing.growth hsize hb
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc := isSigmaCentredIn_implies_hasCCC P hσ
  let V := M.extend P hG
  let : TransitiveModel (genericExtension M.carrier P.P G) := V.model
  have h1 : aleph1In V.carrier = _ := ccc_aleph1In_eq M P hccc hG
  obtain ⟨hwide, hwalk⟩ := realize hG hc he hb hp ht hw hl h hrow hr
  have hst' := prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hs hst
    (prod_hasCCC_of_sigmaCentred P _ hσ (souslinTreePoset_hasCCC S hs hst)) hG
  refine ⟨V, ⟨T, subset_genericExtension P hG.one_mem ht, ?_,
    IntervalOrder.split hG hccc hc he hb hwide hma hch ha hA ht hsc hm, ?_⟩, S,
    subset_genericExtension P hG.one_mem hs, hst'⟩
  · rw [h1]
    exact h
  rw [h1]
  exact hwalk

/-- A single tower with walks, interval separation and a binary Souslin tree. -/
@[expose] def Hypothesis : Prop :=
  Routed (Set.univ : Set ZFSet.{0}) ∧ SuslinLine.ExistsBinarySouslinTree

/-- The joint certificate with walks. -/
noncomputable def certificate : ConsistentWithZFC Hypothesis where
  sentence := .and (Classical.choose sentence) existsBinarySouslinTreeSentence
  isSentence := by
    change max _ _ = 0
    rw [(Classical.choose_spec sentence).1, isSentence_existsBinarySouslinTreeSentence]
    rfl
  faithful := and_congr ((Classical.choose_spec sentence).2 Set.univ)
    satisfies_existsBinarySouslinTreeSentence_univ_iff
  model := by
    obtain ⟨V, hj, hs⟩ := model.{0}
    exact ⟨V, ((Classical.choose_spec sentence).2 V.carrier).mpr hj,
      satisfies_existsBinarySouslinTreeSentence_iff.mpr hs⟩

end Walk

end TopologyByExample.Forcing.Dow
