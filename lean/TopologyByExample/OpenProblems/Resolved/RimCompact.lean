/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

import TopologyByExample.OpenProblems.Resolved.FadingPlank

/-!
# A nowhere rim-compact space with a zero-dimensional remainder

Let `L` be a compact Hausdorff space with a subset `Y` whose complement `R` is dense,
zero-dimensional and countably compact, such that no open set that meets `Y` and whose closure
does not contain `Y` has its boundary in `Y`. In the countable power of `L` let `X` be the set of
all points with some coordinate in `Y`. The power is a compactification of `X`, and the remainder
is the countable power of `R`, which is zero-dimensional.

The space `X` is not rim-compact at any point. If `V` is a small neighbourhood of a point whose
coordinate `0` belongs to `Y`, then we may assume that the other coordinates of the point are in
`R`. We change a coordinate `m` to a point of `Y` and move the coordinate `0`. The boundary of `V`
contains a point obtained in this way with the coordinate `0` in `R`. A cluster point of these
points for `m → ∞` has all its coordinates in `R`, so the boundary of `V` is not compact. This
settles TBE-OP-4348, a question of D. Mattson.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.RimCompact

variable {L : Type} [TopologicalSpace L]

/-- The points with some coordinate in `Y`. -/
private def pts (Y : Set L) : Set (ℕ → L) := {x | ∃ n, x n ∈ Y}

private theorem zeroDimensionalSpace_compl {Y : Set L} (hY : ZeroDimensionalSpace ↥Yᶜ) :
    ZeroDimensionalSpace ↥(pts Y)ᶜ := by
  have hmem (x : ↥(pts Y)ᶜ) (n : ℕ) : x.val n ∈ Yᶜ := fun h => x.property ⟨n, h⟩
  let e (n : ℕ) (x : ↥(pts Y)ᶜ) : ↥Yᶜ := ⟨x.val n, hmem x n⟩
  have he (n : ℕ) : Continuous (e n) :=
    ((continuous_apply n).comp continuous_subtypeVal).subtype_mk _
  refine zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mpr fun x => ⟨fun T => ⟨fun hT => ?_, ?_⟩⟩
  · obtain ⟨U, hU, hUT⟩ := (mem_nhds_subtype _ _ _).mp hT
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨I, hI, W, hW, hWU⟩ := hU
    have h (n : ℕ) : ∃ C : Set ↥Yᶜ, IsClopen C ∧ e n x ∈ C ∧ C ⊆ (↑) ⁻¹' W n := by
      obtain ⟨O, hO, hOo, hxO⟩ := mem_nhds_iff.mp (hW n)
      obtain ⟨C, hC, hxC, hCO⟩ := exists_isClopen_mem_of_isOpen
        (hOo.preimage continuous_subtypeVal) (show e n x ∈ ((↑) ⁻¹' O : Set ↥Yᶜ) from hxO)
      exact ⟨C, hC, hxC, hCO.trans (preimage_mono hO)⟩
    choose C hC hxC hCW using h
    refine ⟨⋂ n ∈ I, e n ⁻¹' C n, ⟨hI.isClopen_biInter fun n _ => (hC n).preimage (he n),
      mem_iInter₂.mpr fun n _ => hxC n⟩, fun z hz => hUT (hWU fun n hn => ?_)⟩
    exact hCW n (mem_iInter₂.mp hz n hn)
  · rintro ⟨S, ⟨hS, hxS⟩, hST⟩
    exact mem_of_superset (hS.isOpen.mem_nhds hxS) hST

private theorem not_rimCompact [T2Space L] {Y : Set L} (hd : Dense Yᶜ)
    (hcc : ∀ s : ℕ → L, (∀ n, s n ∉ Y) → ∃ r ∉ Y, MapClusterPt r atTop s) (hY : Y.Nontrivial)
    (hV : ∀ V : Set L, IsOpen V → ∀ z ∈ Y, z ∈ V → ∀ y ∈ Y, y ∉ closure V →
      ∃ s ∈ frontier V, s ∉ Y) (x : pts Y) :
    ¬ ∀ U : Set (pts Y), IsOpen U → x ∈ U →
      ∃ V : Set (pts Y), IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V) := by
  classical
  intro h
  obtain ⟨n₀, hn₀⟩ := x.property
  obtain ⟨y₀, hy₀, hne⟩ := hY.exists_ne (x.val n₀)
  obtain ⟨B, B', hB, hB', hxB, hyB', hBB'⟩ := t2_separation hne.symm
  have hyB : y₀ ∉ closure B := fun h1 =>
    (hBB'.closure_left hB').notMem_of_mem_left h1 hyB'
  obtain ⟨V, hVo, hxV, hVU, hVc⟩ := h {y | y.val n₀ ∈ B}
    (hB.preimage ((continuous_apply n₀).comp continuous_subtypeVal)) hxB
  obtain ⟨V₀, hV₀, rfl⟩ := isOpen_induced_iff.mp hVo
  -- a point of `V` with all other coordinates outside `Y`
  obtain ⟨w, hwV, hw⟩ : ∃ w : ℕ → L, update w n₀ (x.val n₀) ∈ V₀ ∧ ∀ n, w n ∉ Y := by
    have h1 : IsOpen ((fun w : ℕ → L => update w n₀ (x.val n₀)) ⁻¹' V₀) :=
      hV₀.preimage (by fun_prop)
    have h2 : Dense (univ.pi fun _ : ℕ => Yᶜ) := dense_pi _ fun _ _ => hd
    obtain ⟨w, hw, hw'⟩ := h2.inter_open_nonempty _ h1 ⟨x.val, by
      rw [mem_preimage, update_eq_self]
      exact hxV⟩
    exact ⟨w, hw, fun n => hw' n (mem_univ n)⟩
  let c (m : ℕ) (s : L) : ℕ → L := update (update w m y₀) n₀ s
  have hc {m : ℕ} (hm : m ≠ n₀) (s : L) : c m s ∈ pts Y :=
    ⟨m, by simpa [c, update_of_ne hm] using hy₀⟩
  have hcc' (m : ℕ) : Continuous (c m) := by fun_prop
  have hlim : Tendsto (fun m => update w m y₀) atTop (𝓝 w) := by
    refine tendsto_pi_nhds.mpr fun n => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop n] with m hm
    rw [update_of_ne hm.ne]
  have hψ : Continuous fun p : (ℕ → L) × L => update p.1 n₀ p.2 := by fun_prop
  have hlim' : Tendsto (fun m => c m (x.val n₀)) atTop (𝓝 (update w n₀ (x.val n₀))) :=
    (hψ.tendsto (w, x.val n₀)).comp (hlim.prodMk_nhds tendsto_const_nhds)
  obtain ⟨M, hM⟩ := eventually_atTop.mp
    ((hlim'.eventually (hV₀.mem_nhds hwV)).and (eventually_gt_atTop n₀))
  have hs (m : ℕ) : ∃ s ∉ Y, ∃ h : c (M + m) s ∈ pts Y,
      (⟨_, h⟩ : pts Y) ∈ frontier ((↑) ⁻¹' V₀ : Set (pts Y)) := by
    obtain ⟨h1, h2⟩ := hM (M + m) (Nat.le_add_right _ _)
    let f (s : L) : pts Y := ⟨c (M + m) s, hc h2.ne' s⟩
    have hf : Continuous f := (hcc' _).subtype_mk _
    have hfV : IsOpen (f ⁻¹' ((↑) ⁻¹' V₀)) := (hV₀.preimage continuous_subtypeVal).preimage hf
    have hsub : f ⁻¹' ((↑) ⁻¹' V₀) ⊆ B := fun s hs => by
      have h3 : (f s).val n₀ ∈ B := hVU hs
      simpa [f, c] using h3
    obtain ⟨s, hs, hsY⟩ := hV _ hfV (x.val n₀) hn₀ h1 y₀ hy₀ fun h3 => hyB (closure_mono hsub h3)
    refine ⟨s, hsY, hc h2.ne' s, ?_⟩
    rw [hfV.frontier_eq] at hs
    rw [(hV₀.preimage continuous_subtypeVal).frontier_eq]
    exact ⟨hf.closure_preimage_subset _ hs.1, hs.2⟩
  choose s hsY hsX hsF using hs
  obtain ⟨r, hr, hr'⟩ := hcc s hsY
  have hK : IsClosed ((↑) '' frontier ((↑) ⁻¹' V₀ : Set (pts Y)) : Set (ℕ → L)) :=
    (hVc.image continuous_subtypeVal).isClosed
  have hmem : update w n₀ r ∈ ((↑) '' frontier ((↑) ⁻¹' V₀ : Set (pts Y)) : Set (ℕ → L)) := by
    refine hK.closure_subset (mem_closure_iff_nhds.mpr fun N hN => ?_)
    have h1 := hψ.continuousAt.preimage_mem_nhds (x := (w, r)) hN
    obtain ⟨N₁, hN₁, N₂, hN₂, h2⟩ := mem_nhds_prod_iff.mp h1
    have h3 : ∀ᶠ m in atTop, update w (M + m) y₀ ∈ N₁ :=
      (hlim.comp (tendsto_add_atTop_nat M |>.congr fun m => Nat.add_comm _ _)).eventually hN₁
    obtain ⟨m, hm, hm'⟩ := ((mapClusterPt_iff_frequently.mp hr' N₂ hN₂).and_eventually h3).exists
    exact ⟨c (M + m) (s m), h2 (mk_mem_prod hm' hm), _, hsF m, rfl⟩
  obtain ⟨⟨p, n, hn⟩, -, hp⟩ := hmem
  obtain rfl : p = update w n₀ r := hp
  by_cases h1 : n = n₀
  · subst h1
    exact hr (by simpa using hn)
  · exact hw n (by simpa [update_of_ne h1] using hn)

/-- **TBE-OP-4348.** There is a Tychonoff space that is not rim-compact at any point and that has a
Hausdorff compactification with a zero-dimensional remainder. -/
theorem op4348 : PearlTopologyProceedings1.PearlP42NowhereRimCompactZeroDimRemainderComp := by
  obtain ⟨L, _, Y, _, _, hd, hz, hcc, hY, hV⟩ := FadingPlank.exists_space
  obtain ⟨y, hy⟩ := hY.nonempty
  refine ⟨pts Y, ℕ → L, inferInstance, inferInstance, (↑), ⟨fun _ => y, 0, hy⟩, inferInstance,
    inferInstance, inferInstance, IsEmbedding.subtypeVal, ?_, not_rimCompact hd hcc hY hV, ?_⟩
  · rw [Subtype.range_coe]
    intro x
    have h : Tendsto (fun m => update x m y) atTop (𝓝 x) := by
      refine tendsto_pi_nhds.mpr fun n => tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop n] with m hm
      rw [update_of_ne hm.ne]
    exact mem_closure_of_tendsto h (Eventually.of_forall fun m => ⟨m, by simpa using hy⟩)
  · rw [Subtype.range_coe]
    exact zeroDimensionalSpace_compl hz

end TopologyByExample.OpenProblems.Resolved.RimCompact
