/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Flexible
public import TopologyByExample.Forcing.SplittingLimit.Frame.Approximation

/-!
# Words attainable by close moves

On a fixed row, consider the projections to the model height which can be
approximated by decisions within a fixed row neighbourhood. Every valid row
has such a word. The set of words is closed, and shrinks under a close move.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PartitionTight PointProduct PointProduct.Single
open SplittingLimit.Frame
open FarRelationRows (fst fst_pair snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p q r y t m i k s x U : ZFSet.{u}}

/-- Each cylinder about the word, up to the model height, can be forced on this row. -/
def words (A : Diagram Q) (H R K t m q i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∀ U ∈ basic V (Model.height V K), Hits x U →
    ∃ r ∈ K, Close A t m q r ∧ Fixes Q R r i U) (apply H (Model.height V K))

theorem words_subset (hc : Close A t m q r) :
    words A H R K t m r i ⊆ words A H R K t m q i := by
  intro x hx
  obtain ⟨hx, hh⟩ := ZFSet.mem_sep.mp hx
  refine ZFSet.mem_sep.mpr ⟨hx, fun U hU hxu ↦ ?_⟩
  obtain ⟨s, hs, hr, hf⟩ := hh U hU hxu
  exact ⟨s, hs, hc.trans hr, hf⟩

theorem words_matches (ha : Model.height V K ∈ aleph1In V)
    (hx : x ∈ words A H R K t m q i) (hk : k ∈ Model.height V K) :
    (Frame.On Q R q i k → k ∈ x) ∧ (Off Q R q i k → k ∉ x) := by
  have hav := trans aleph1In_mem ha
  have hb := hood_mem (x := x) hav (singleton_mem_finSubsetsIn hav hk)
  obtain ⟨r, -, hc, hf⟩ := (ZFSet.mem_sep.mp hx).2 _ hb hits_self
  obtain ⟨h₁, h₂⟩ := (fixes_iff (basic_of_level ha hb)).mp hf k (by rw [hood, fst_pair]; simp)
  rw [hood, snd_pair] at h₁ h₂
  exact ⟨fun h ↦ Classical.byContradiction fun hn ↦
    (h.mono hc.1).not_off hc.1.mem_left (h₂ fun h ↦ hn (ZFSet.mem_inter.mp h).1),
    fun h hy ↦ (h₁ (ZFSet.mem_inter.mpr ⟨hy, ZFSet.mem_singleton.mpr rfl⟩)).not_off
      hc.1.mem_left (h.mono hc.1)⟩

theorem words_hits (ha : Model.height V K ∈ aleph1In V)
    (hx : x ∈ words A H R K t m q i) (hu : U ∈ basic V (Model.height V K))
    (hf : Fixes Q R q i U) : Hits x U := by
  refine (hits_iff_bit hu).mpr fun k hk ↦ ?_
  obtain ⟨h₁, h₂⟩ := (fixes_iff (basic_of_level ha hu)).mp hf k hk
  obtain ⟨h₃, h₄⟩ := words_matches ha hx (basic_support (trans aleph1In_mem ha) hu hk)
  exact ⟨fun h ↦ Classical.byContradiction fun hn ↦ h₄ (h₂ hn) h, fun h ↦ h₃ (h₁ h)⟩

namespace RowModel

variable (h : RowModel A H J R θ K B p y t)
include h

theorem words_mem (hm : m ∈ ZFSet.omega) (hq : q ∈ K) (hi : i ∈ K) :
    words A H R K t m q i ∈ V := by
  have hc := close_definable A h.point_mem
  have hqV := h.model.trans hq
  have hiV := h.model.trans hi
  have hmV := trans (omega_mem (M := V)) hm
  have hu := basic_mem (trans aleph1In_mem h.model.height_mem)
  have hk := h.model.elem.1
  have hf := h.toFrame.definable_fixes
  exact sep_mem_of_definable (by zfdef [definable_hits, hc, hf])
    (h.system.level h.model.height_mem)

theorem closed_words : Closed V (Model.height V K) (words A H R K t m q i) := by
  have hh := h.system.closed _ h.model.height_mem
  refine ⟨fun _ hx ↦ hh.1 (ZFSet.mem_sep.mp hx).1, fun x hx ha ↦
    ZFSet.mem_sep.mpr ⟨hh.2 x hx fun U hu hh ↦ ?_, fun U hu hh ↦ ?_⟩⟩
  · obtain ⟨z, hz, hh⟩ := ha U hu hh
    exact ⟨z, (ZFSet.mem_sep.mp hz).1, hh⟩
  obtain ⟨z, hz, hh⟩ := ha U hu hh
  exact (ZFSet.mem_sep.mp hz).2 U hu hh

theorem decide_finite (hm : m ∈ ZFSet.omega) (hq : q ∈ Q.P) (hqK : q ∈ K) (hi : i ∈ K)
    (hs : s ∈ finSubsetsIn V (Model.height V K)) :
    ∃ r ∈ K, Close A t m q r ∧ ∃ d ∈ finSubsetsIn V (aleph1In V), d ⊆ s ∧
      Fixes Q R r i (ZFSet.pair s d) := by
  have ha := trans aleph1In_mem h.model.height_mem
  obtain ⟨hs', hf⟩ := (mem_finSubsetsIn_iff ha).mp hs
  have hsK := h.model.finite_mem h.plates hf fun _ hk ↦ (ZFSet.mem_inter.mp (hs' hk)).1
  have hso := mem_finSubsetsIn_of_finite aleph1In_mem hf
    (fun _ hk ↦ (ZFSet.mem_inter.mp (hs' hk)).2)
  let F (r : ZFSet.{u}) := ∃ d ∈ finSubsetsIn V (aleph1In V), ∃ U ∈ basic V (aleph1In V),
    U = ZFSet.pair s d ∧ Fixes Q R r i U
  have h₀ := BTerm.var h.toFrame.nonempty 0
  have hd : ZFSet.sep F Q.P ∈ K := sep_mem_model h.model h.conditions
    (.bex (.const h.domains) (.bex (.const h.opens)
      (.and (.isPair h₀ (.const hsK) (.var h.toFrame.nonempty 1))
        (h.toFrame.fixes (.var h.toFrame.nonempty 2) (.const hi) h₀))))
  obtain ⟨r, hr, hc, d, hd, U, hu, rfl, hf⟩ := h.enter_dense hq hqK hd (fun r hr _ ↦ by
    obtain ⟨w, hw, hl, d, hd, hs, hf⟩ := fixes_extension hr R i hso
    exact ⟨w, hw, hl, d, hd, _, pair_mem_basic.mpr ⟨hso, hd, hs⟩, rfl, hf⟩) hm
  exact ⟨r, hr, hc, d, hd, (pair_mem_basic.mp hu).2.2, hf⟩

theorem exists_word (hm : m ∈ ZFSet.omega) (hq : q ∈ Q.P) (hqK : q ∈ K)
    (hi : i ∈ aleph1In V) (hiK : i ∈ K) (hv : Valid Q H J R q i) :
    ∃ x, x ∈ words A H R K t m q i := by
  let D := ZFSet.sep (Close A t m q) K
  have hd : D ∈ V := by
    have hq := h.model.trans hqK
    have hm := trans (omega_mem (M := V)) hm
    have hc := close_definable A h.point_mem
    exact sep_mem_of_definable (by zfdef [hc]) h.model.elem.1
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqK, .refl hq, fun _ _ hx hn ↦ (hn hx).elim⟩
  have ha := h.model.height_mem
  have hav := trans aleph1In_mem ha
  obtain ⟨x, hx, hh⟩ := h.toFrame.approx_at hav (isOrdinal_aleph1In.isTransitive _ ha)
    hd hqD hi hv fun s hs ↦ by
      obtain ⟨r, hr, hc, he⟩ := h.decide_finite hm hq hqK hiK hs
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, hc⟩, hc.1, he⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨branch_at hx ha, fun U hu hxU ↦ ?_⟩⟩
  obtain ⟨r, hr, -, hf⟩ := hh _ hu ((inter_hits (basic_support hav hu)).mp hxU)
  exact ⟨r, (ZFSet.mem_sep.mp hr).1, (ZFSet.mem_sep.mp hr).2, hf⟩

end RowModel

end TopologyByExample.Forcing.SplittingLimit.AtPoint
