/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Separable
public import TopologyByExample.Forcing.CompactPoints.Adherence
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Countable witnesses for adherence to arbitrary sets of points

The point-family lemma for sets closed under countable limits gives
countable tightness for arbitrary subsets. First enlarge a set by all limits
of countable subsets and then collect countably many original witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I z D : ZFSet.{u}}

/-- Any ultrafilter adhering to an arbitrary subset of the listed points
adheres to a countable part of that subset. -/
theorem tight_points (S : PointFamily V I R k) (hF : NoFree V R) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) (hD : D ∈ V) (hs : D ⊆ I) (ha : Adh V R k D (· ∈ z)) :
    ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ Adh V R k d (· ∈ z) := by
  let E := ZFSet.sep (fun ξ ↦ ∃ d ∈ cntSubsetsIn V D, Adh V R k d (In k ξ)) I
  have hc := cntSubsetsIn_mem hD
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [S.definable_adh]) S.idx_mem
  have hd : D ⊆ E := by
    intro ξ hξ
    have hξV := trans hD hξ
    exact ZFSet.mem_sep.mpr ⟨hs hξ, {ξ}, (mem_cntSubsetsIn hD).mpr ⟨singleton_mem hξV,
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hξ, isCountableIn_singleton hξV⟩,
      S.adh_self (hs hξ) (ZFSet.mem_singleton.mpr rfl)⟩
  have flatten {P : ZFSet.{u} → Prop} {c : ZFSet.{u}} (hc : c ∈ V)
      (hs : c ⊆ E) (hcc : IsCountableIn V c) (had : Adh V R k c P) :
      ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ Adh V R k d P := by
    obtain ⟨d, hd, hdD, hdc, hh⟩ := Space.collect hc hcc hD
      (P := fun ξ d ↦ Adh V R k d (In k ξ)) (by zfdef [S.definable_adh])
      fun ξ hξ ↦ (ZFSet.mem_sep.mp (hs hξ)).2
    refine ⟨d, hd, hdD, hdc, S.adh_trans (fun _ hx ↦ ZFSet.sep_subset (hs hx)) ?_ had⟩
    intro ξ hξ
    obtain ⟨e, he, had⟩ := hh ξ hξ
    exact had.mono he
  obtain ⟨c, hc, hs, hcc, had⟩ := S.exists_countable hF hz hzu hE ZFSet.sep_subset
    (fun c hc hs hcc ξ hξ had ↦ by
      obtain ⟨d, hd, hds, hdc, ha⟩ := flatten hc hs hcc had
      exact ZFSet.mem_sep.mpr ⟨hξ, d, (mem_cntSubsetsIn hD).mpr ⟨hd, hds, hdc⟩, ha⟩)
    (ha.mono hd)
  exact flatten hc hs hcc had

/-- The closure test can be expressed by hitting every neighbourhood of `z`. -/
theorem adh_iff (S : PointFamily V I R k) (hs : D ⊆ I) :
    Adh V R k D (· ∈ z) ↔ ∀ W ∈ realsIn V, Around V R z W → ∃ ξ ∈ D, In k ξ W := by
  refine ⟨fun h W hW ↦ S.exists_in_of_adh hs h hW, fun h A hA hall a ha haz hfar ↦ ?_⟩
  have hu : Around V R z (co A) :=
    ⟨a, ha, haz, (co_co (sub_omega hA)).symm ▸ hfar⟩
  obtain ⟨ξ, hξ, hx⟩ := h _ (co_mem hA) hu
  obtain ⟨n, hn⟩ := (S.isUltra (hs hξ)).nonempty ((S.isUltra (hs hξ)).inter (hall ξ hξ) hx)
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact (mem_co.mp h2).2 h1

end TopologyByExample.Forcing.Tracked
