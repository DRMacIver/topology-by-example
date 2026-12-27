/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBlocks
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Separation.GDelta
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# No closed selection on the full space of blocks

Shrink positive values at the apex to zero, and force the values at the
first n block limits to tend to zero as well. Every pointwise cluster
function of a selection is continuous. Indeed, on each block, each selected
function agrees with its value at the block limit outside a countable set.
The cluster function is zero outside the union of those exceptions.
Its value at the apex prevents it from belonging to the selection.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpBlocks

private theorem exceptions (f : CpUnitInterval X) (i : ℕ) :
    {r | f.val (X.d i r) ≠ f.val (X.q i)}.Countable := by
  obtain ⟨V, hv, he⟩ := (isClosed_singleton (x := f.val (X.q i))).isGδ.eq_iInter_nat
  have hm : f.val (X.q i) ∈ ⋂ n, V n := he ▸ mem_singleton _
  have hc (n : ℕ) : {r | X.d i r ∉ f.val ⁻¹' V n}.Countable :=
    ((open_iff _).mp ((hv n).preimage f.property)).2 i (mem_iInter.mp hm n)
  refine (countable_iUnion hc).mono fun r hr ↦ ?_
  by_contra hn
  apply hr
  change f.val (X.d i r) ∈ ({f.val (X.q i)} : Set unitInterval)
  rw [he]
  exact mem_iInter.mpr fun n ↦ by
    by_contra h
    exact hn (mem_iUnion.mpr ⟨n, h⟩)

private theorem cluster_closed {f : ℕ → CpUnitInterval X} {g : X → unitInterval}
    (hg : MapClusterPt g atTop (fun n ↦ (f n).val)) {A : Set (X → unitInterval)}
    (hc : IsClosed A) (he : ∀ᶠ n in atTop, (f n).val ∈ A) : g ∈ A :=
  isClosed_iff_clusterPt.mp hc g (hg.clusterPt.mono (tendsto_principal.mpr he))

private theorem continuous_cluster {f : ℕ → CpUnitInterval X} {g : X → unitInterval}
    (hg : MapClusterPt g atTop (fun n ↦ (f n).val))
    (hp : g X.p = 0) (hq : ∀ i, g (X.q i) = 0) : Continuous g := by
  refine continuous_def.mpr fun U _ ↦ (open_iff _).mpr ⟨fun h ↦ ?_, fun i h ↦ ?_⟩
  · exact Eventually.of_forall fun i ↦ show g (X.q i) ∈ U by rwa [hq i, ← hp]
  refine (countable_iUnion fun n ↦ exceptions (f n) i).mono fun r hr ↦ ?_
  by_contra hn
  have he : g (X.d i r) = g (X.q i) := by
    refine cluster_closed hg (A := {w | w (X.d i r) = w (X.q i)})
      (isClosed_eq (continuous_apply _) (continuous_apply _)) (Eventually.of_forall fun n ↦ ?_)
    exact of_not_not fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)
  exact hr (show g (X.d i r) ∈ U from he.symm ▸ (show g (X.q i) ∈ U from h))

private noncomputable def eps (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem small {f : ℕ → CpUnitInterval X} {g : X → unitInterval}
    (hg : MapClusterPt g atTop (fun n ↦ (f n).val)) (x : X)
    (he : ∀ᶠ n in atTop, ((f n).val x).val < eps n) : g x = 0 := by
  apply Subtype.ext
  change (g x).val = 0
  by_contra hn
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (lt_of_le_of_ne (g x).property.1 (Ne.symm hn))
  suffices h : (g x).val ≤ eps k from hk.not_ge h
  refine cluster_closed hg (A := {w | (w x).val ≤ eps k})
    (isClosed_le (continuous_subtypeVal.comp (continuous_apply x)) continuous_const) ?_
  filter_upwards [eventually_ge_atTop k, he] with n hn he'
  exact he'.le.trans (one_div_le_one_div_of_le (by positivity)
    (add_le_add_left (Nat.cast_le.mpr hn) _))

/-- On X the shrinking constraints admit no selection with closed range. -/
public theorem negative : ¬ IsDiscretelySelective (CpUnitInterval X) := by
  let V (x : X) (n : ℕ) := {f : CpUnitInterval X | (f.val x).val < eps n}
  let U (n : ℕ) := {f : CpUnitInterval X | 0 < (f.val X.p).val} ∩
    V X.p n ∩ ⋂ i ∈ Iic n, V (X.q i) n
  have ev (x : X) : Continuous (fun f : CpUnitInterval X ↦ (f.val x).val) :=
    continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)
  have hv (x : X) (n : ℕ) : IsOpen (V x n) := isOpen_lt (ev x) continuous_const
  have hu (n : ℕ) : IsOpen (U n) ∧ (U n).Nonempty := by
    refine ⟨((isOpen_lt continuous_const (ev X.p)).inter (hv X.p n)).inter
      ((finite_Iic n).isOpen_biInter fun _ _ ↦ hv _ _), ?_⟩
    have hp : 0 < eps n := by unfold eps; positivity
    have hl : eps n ≤ 1 := div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _))
    let a : unitInterval := ⟨eps n / 2, by linarith, by linarith⟩
    refine ⟨⟨fun _ ↦ a, continuous_const⟩, ⟨half_pos hp, half_lt_self hp⟩, ?_⟩
    exact mem_iInter₂.mpr fun _ _ ↦ half_lt_self hp
  intro h
  obtain ⟨f, hf, hclosed, -⟩ := h U hu
  obtain ⟨g, -, hg⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ (f n).val) (Eventually.of_forall fun _ ↦ mem_univ _)
  have hp := small hg X.p (Eventually.of_forall fun n ↦ (hf n).1.2)
  have hq (i : ℕ) := small hg (X.q i) ((eventually_ge_atTop i).mono fun n hn ↦
    mem_iInter₂.mp (hf n).2 i hn)
  let w : CpUnitInterval X := ⟨g, continuous_cluster hg hp hq⟩
  have hi : IsInducing (Subtype.val : CpUnitInterval X → X → unitInterval) := ⟨rfl⟩
  have hw : w ∈ closure (range f) := by
    rw [hi.closure_eq_preimage_closure_image]
    refine hg.clusterPt.mem_closure_of_mem (Subtype.val '' range f) ?_
    rw [Filter.mem_map]
    exact Eventually.of_forall fun n ↦ mem_image_of_mem Subtype.val (mem_range_self (f := f) n)
  rw [hclosed.closure_eq] at hw
  obtain ⟨n, hn⟩ := hw
  have hpos : 0 < (w.val X.p).val := hn ▸ (hf n).1.1
  exact hpos.ne (congrArg Subtype.val hp.symm)

end TopologyByExample.OpenProblems.Resolved.CpBlocks
