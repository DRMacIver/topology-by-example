/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalChoices
public import TopologyByExample.Spaces.DirectionalIntervalVertical

/-!
# The square of a directional interval

The two-coordinate construction covers all pairs, including distinct
labels over the same real point and the one-sided endpoints of blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*} {B : ι → Block} {x y : ι → Point} {j k : ι}

/-- With two coordinates of equal real projections, keep the initial
directional label fixed on the first leg and return on its opposite side. -/
theorem arc_same_levels (hx : x ∈ box B) (hy : y ∈ box B) (hjk : j ≠ k)
    (hej : coord (x j) = coord (y j)) (hek : coord (x k) = coord (y k))
    (hn : x j ≠ y j) (hdir : x j ≠ ordinary (coord (x j))) :
    ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  obtain ⟨b, d, hb, hd, hbd, hsector⟩ := choose_opposite (hx j) (hy j) hej hn hdir
  obtain ⟨a, c, e, ha, hc, he, hac, hec⟩ := choose_levels (hx k) (hy k) hek
  have hca : c ≠ a := hac.elim (fun h ↦ h.2.ne') (fun h ↦ h.1.ne)
  have hce : c ≠ e := hec.elim (fun h ↦ h.1.ne') (fun h ↦ h.1.ne)
  obtain ⟨A, p, hAj, hAk, hp, hp', hp₀⟩ := vertical_leg hjk hx ha
  have hA : A ∈ box B := by simpa using hp 1
  obtain ⟨L, q, hLj, hLk, hq, hq', -⟩ := outer_leg (a := (b, c)) hjk hA
    ⟨by rwa [hAj], by rw [hAk]; exact ⟨hc, hca⟩⟩
  obtain ⟨D, w, hDj, hDk, hw, hw', -⟩ := outer_leg (a := (d, e)) hjk hy ⟨hd, he⟩
  have hD : D ∈ box B := by simpa using hw 1
  obtain ⟨R, s, hRj, hRk, hs, hs', -⟩ := vertical_leg hjk hD
    (show c ∈ accessible (B k) (D k) by rw [hDk]; exact ⟨hc, hce⟩)
  have hL : L ∈ box B := by simpa using hq 1
  have hR : R ∈ box B := by simpa using hs 1
  obtain ⟨r, hr, hr'⟩ := middle_leg (a := (b, c)) (b := (d, c)) hjk hL hR hLj hLk
    (hRj.trans hDj) hRk ⟨hb.1, hc⟩ ⟨hd.1, hc⟩
  have h₂ : plane j k A = (coord (x j), a) := by rw [plane, hAj, hAk]; rfl
  have h₄ : plane j k D = (d, e) := by rw [plane, hDj, hDk]; rfl
  have h₅ : plane j k y = (coord (x j), coord (x k)) := Prod.ext hej.symm hek.symm
  rw [h₂] at hq'
  rw [h₄, hDj] at hs'
  have hw'' := reverse_line hw'
  rw [h₅] at hw''
  refine ⟨(p.trans ((q.trans r).trans s.symm)).trans w.symm,
    embedding_polygon (continuous_plane j k) (continuous_apply j) hbd hac hec hp' hq' hr'
      (reverse_line hs') hw'' (show IsClosed ({x j} : Set Point) from isClosed_singleton)
      (isOpen_sector (x j)).isClosed_compl hp₀ ?_ ?_, ?_⟩
  · intro t
    apply hsector _ (unitInterval.symm t) (congrArg Prod.fst (hw' _))
    intro ht
    rw [ht, w.source]
  · exact disjoint_left.mpr fun z hz h ↦ h ((show z = x j from hz).symm ▸ mem_sector _)
  exact trans_mem (trans_mem hp (trans_mem (trans_mem hq hr) (fun _ ↦ hs _))) (fun _ ↦ hw _)

/-- Any two distinct points of a product of two or more blocks can be
joined by an arc, even when every real coordinate agrees. -/
theorem arc_two_coordinates (hx : x ∈ box B) (hy : y ∈ box B) (hjk : j ≠ k)
    (hn : x j ≠ y j) : ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  by_cases hej : coord (x j) = coord (y j)
  · by_cases hek : coord (x k) = coord (y k)
    · by_cases hd : x j = ordinary (coord (x j))
      · exact reverse_arc (arc_same_levels hy hx hjk hej.symm hek.symm hn.symm
          (fun e ↦ hn (hd.trans ((congrArg ordinary hej).trans e.symm))))
      exact arc_same_levels hx hy hjk hej hek hn hd
    exact arc_of_ne hx hy hjk.symm hek
  exact arc_of_ne hx hy hjk hej

end TopologyByExample.DirectionalInterval
