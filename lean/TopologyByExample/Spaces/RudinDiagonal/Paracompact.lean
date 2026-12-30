/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RudinDiagonal.Projected
public import TopologyByExample.Theorems.RudinDiagonal.Transversal
public import TopologyByExample.Spaces.RudinDiagonal.Normal
public import TopologyByExample.Theorems.NormalCountablyMetacompact
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Countable paracompactness of the translated surface

One lower point from each closed set suffices to capture the common
trace. A prescribed convergent sequence then witnesses that the closed
sets have nonempty intersection if the common trace is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Req TopologicalSpace

/-- A decreasing sequence of closed sets with empty intersection
has only countably many common lower trace points. -/
theorem countable_trace {F : ℕ → Set Surface} (hc : ∀ n, IsClosed (F n))
    (hm : Antitone F) (he : ⋂ n, F n = ∅) :
    (⋂ n, lowerTrace (point true) (F n)).Countable := by
  by_contra h
  obtain ⟨x, hx⟩ := (show (⋂ n, lowerTrace (point true) (F n)).Nonempty from
    ne_empty_iff_nonempty.mp fun heq ↦ h (heq.symm ▸ countable_empty))
  obtain ⟨d, hd, hd'⟩ := transversal (p := place true) (F := fun n ↦ point true ⁻¹' F n)
    ⟨axis x, mem_iInter.mpr fun n ↦ mem_iInter.mp hx n⟩
  have hs : (⋂ n, lowerTrace (point true) (F n)) ⊆ trace true (range d) :=
    fun _ hz ↦ hd' (mem_iInter.mpr fun n ↦ mem_iInter.mp hz n)
  let r : Req := ⟨(true, d, d), by simp, fun ht ↦ h (ht.mono (subset_inter hs hs))⟩
  obtain ⟨w, hw⟩ := realizes r
  have ht : Tendsto (fun n ↦ point true (w.d n)) atTop (𝓝 (point true (r.tag, mid))) := by
    have hg : Tendsto (fun n ↦ param (some r.tag) ((w.d n).1, mid)) atTop
        (𝓝 (point true (r.tag, mid))) := by
      rw [← anchor]
      exact ((continuous_param _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
    refine hg.congr fun n ↦ ?_
    simp only [param, run, face, (hw n).1, (hw n).2, Prod.mk.eta]
    rfl
  suffices point true (r.tag, mid) ∈ ⋂ n, F n by rw [he] at this; exact this
  refine mem_iInter.mpr fun m ↦ (hc m).mem_of_tendsto ht ?_
  have hfin : {n | (w.d n).1 ∈ (Prod.fst ∘ d) '' Iio m}.Finite :=
    ((finite_Iio m).image _).preimage w.inc.injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hfin.compl_mem_cofinite] with n hn
  have hmem : w.d n ∈ range d := by
    have hl : r.left = d := rfl
    have hr : r.right = d := rfl
    simpa only [mem_range, side, hl, hr, ite_self] using w.mem n
  obtain ⟨i, hi⟩ := hmem
  rw [← hi]
  exact hm (le_of_not_gt fun h ↦ hn ⟨i, h, congrArg Prod.fst hi⟩) (hd i)

/-- The translated surface is countably paracompact. -/
theorem countably_paracompact : CountablyParacompactSpace Surface := by
  suffices CountablyMetacompactSpace Surface from
    countablyParacompactSpace_of_normal_countablyMetacompact
  refine countably_metacompact continuous_projection fun F hc hm he ↦ ?_
  let T := (⋂ n, lowerTrace (point true) (F n)) ∪
    ⋃ n, trace false (point false ⁻¹' F n) \ lowerTrace (point true) (F n)
  have ht : T.Countable := (countable_trace hc hm he).union (countable_iUnion fun n ↦
    missing (hc n))
  let : Countable T := ht.to_subtype
  let L := range (param none) ∪ ⋃ x : T, range (param (some x.val))
  have hL : IsLindelof L :=
    (lindelof_chart _).union (isLindelof_iUnion fun _ ↦ lindelof_chart _)
  have hs : projection ⁻¹' (⋂ n, closure (projection '' F n)) ⊆ L := by
    rintro ⟨_ | _, x, y⟩ h
    · exact Or.inl ⟨(x, y), rfl⟩
    have hx : x ∈ T := by
      refine or_iff_not_imp_left.mpr fun hn ↦ ?_
      obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
      exact mem_iUnion.mpr ⟨n, (axis_mem (x := x) (S := F n)
        (mem_iInter.mp h n)).resolve_right hn, hn⟩
    exact Or.inr (mem_iUnion.mpr ⟨⟨x, hx⟩, (x, y), anchor x y⟩)
  rw [← inter_eq_self_of_subset_right hs]
  exact hL.inter_right ((isClosed_iInter fun _ ↦ isClosed_closure).preimage continuous_projection)

end TopologyByExample.RudinDiagonal
