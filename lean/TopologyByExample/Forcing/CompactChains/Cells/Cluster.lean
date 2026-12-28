/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Definable
public import TopologyByExample.Forcing.CompactPoints.DescendStage

/-!
# A cluster point of the cells

The indices of the cells form a countable directed set. By choosing
a point in each successive finite intersection and taking a cluster
point we obtain a point of all the levels below the height with each
of its neighbourhoods represented in every cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit

namespace Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A : ZFSet.{u}}

/-- In each cell there is a point containing the given set. -/
def Hits (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K A W : ZFSet.{u}) : Prop :=
  ∀ t ∈ labels V K, ∃ y ∈ Model.height V K, Cell V R k I K A t y ∧ In k y W

theorem Params.exists_cluster (S : PointSetting V R k I) (P : PointList V R k)
    (hL : LevelClosed V R k I) (h : Params V θ K R k I) (hAV : A ∈ V)
    (hA : Usable V R k I K A) :
    ∃ x ∈ aleph1In V, (∀ β ∈ Model.height V K, At I x β) ∧
      ∀ W ∈ realsIn V, Inside V R k x W → Hits V R k I K A W := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have hK := h.elem.1
  obtain ⟨t₀, ht₀⟩ := h.one
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn (labels_mem hK) hω ht₀
    (labels_countable hK h.elem.2.1)
  have hfin (m : ℕ) : ∃ t ∈ labels V K, ∀ i ∈ zfNat m, IndexLe (apply s i) t := by
    induction m with
    | zero => exact ⟨t₀, ht₀, fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
    | succ m ih =>
      obtain ⟨t, ht, hi⟩ := ih
      obtain ⟨u, hu, h1, h2⟩ := h.above ht (apply_mem_codomain hsf (zfNat_mem_omega m))
      refine ⟨u, hu, fun i hi' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi' with rfl | hi'
      · exact h2
      · obtain ⟨a, b, c⟩ := hi i hi'
        exact ⟨fun _ h ↦ h1.1 (a h), fun _ h ↦ h1.2.1 (b h), fun _ h ↦ h1.2.2 (c h)⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hω h1
    (P := fun n ξ ↦ ∀ i ∈ n, Cell V R k I K A (apply s i) ξ)
    (.ball' (.var 0) ((definable_cell S hK).app (.const hAV) (.apply (.const hs) (.var 0))
      (.var 2))) fun n hn ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨t, ht, hi⟩ := hfin m
        obtain ⟨ξ, hξ, hc⟩ := hA t ht
        exact ⟨ξ, (ZFSet.mem_inter.mp hξ).2,
          fun i him ↦ hc.mono (fun _ h ↦ h) (hi i him)⟩
  obtain ⟨x, hx, hcl⟩ := P.cluster f hf hff
  have hh {t} (ht : t ∈ labels V K) {B a} (hB : B ∈ realsIn V) (ha : a ∈ realsIn V)
      (hxa : In k x a) (hfar : Far R B a) :
      ∃ y, Cell V R k I K A t y ∧ ¬ In k y B := by
    obtain ⟨i, hi, hi'⟩ := hss t ht
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hsf) hi'
    obtain ⟨n, hn, hin, hno⟩ := hcl B hB a ha hfar hxa i hi
    exact ⟨_, hfs n hn i hin, hno⟩
  refine ⟨x, hx, fun β hβ ↦ hL β (ZFSet.mem_inter.mp hβ).2 x hx ?_, fun W hW hi t ht ↦ ?_⟩
  · intro B hB hAll a ha hxa hfar
    obtain ⟨t, ht, hat⟩ := h.exists_label hβ
    obtain ⟨y, hc, hno⟩ := hh ht hB ha hxa hfar
    exact hno (hAll y (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp hc.1).2, hat A y hc⟩))
  · obtain ⟨a, ha, hxa, hfar⟩ := hi
    obtain ⟨y, hc, hno⟩ := hh ht (co_mem hW) ha hxa hfar
    exact ⟨y, hc.1, hc, (S.ultra (ZFSet.mem_inter.mp hc.1).2 hW).resolve_right hno⟩

end Cells
end TopologyByExample.Forcing.CompactPoints
