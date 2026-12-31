/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondRecursion
public import TopologyByExample.Spaces.AlphaTwoDiamondPoints

/-!
# Countable parts of compact sets are bounded by finite blocks

The fresh projections of an unbounded sequence would accumulate at
the all-one vector. The registered zero cylinders exclude that vector
from the image of the entire group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {G : Agenda} {s : State} {v : ℕ → Code} {a : I}

theorem Complete.listed (h : Complete G s) {o : ℕ → Cyl} (ho : o ∈ s.req)
    (x : Points s) : ∃ i, holds (o i) x.val := by
  obtain ⟨c,_,hx⟩ := x.property
  obtain ⟨i,hi⟩ := h.good.cover o ho (tags c) (by rw [h.rows]; exact subset_univ _)
  exact ⟨i,hi _ ⟨c,lives_iff.mpr Subset.rfl,hx⟩⟩

theorem Complete.not_obstructed (h : Complete G s) (K : Set (Points s)) (hk : IsCompact K)
    (hv : ∀ n, point s (v n) ∈ K) (a : I) : ¬ Obstructs s a v := by
  intro ho
  obtain ⟨b,hb⟩ := ho.marked
  let f (x : Points s) (j : ℕ) := x.val (fresh a j)
  have hf : Continuous f := continuous_pi fun j ↦
    (continuous_apply _).comp continuous_subtypeVal
  let y (i : ℕ) := point s (v (b i))
  have ht : Tendsto (fun i ↦ f (y i)) atTop (𝓝 (1 : P)) := by
    rw [tendsto_pi_nhds]
    intro j
    rw [nhds_discrete,tendsto_pure]
    exact (eventually_ge_atTop j).mono fun i hi ↦ hb i j hi
  obtain ⟨x,_,hx⟩ := (hk.image hf).isClosed.mem_of_tendsto ht
    (Eventually.of_forall fun i ↦ mem_image_of_mem _ (hv (b i)))
  obtain ⟨j,hj⟩ := h.listed ho.listed x
  exact one_ne_zero ((congrFun hx j).symm.trans (show x.val (fresh a j) = 0 from hj))

theorem Complete.capture (h : Complete G s) (K : Set (Points s)) (hk : IsCompact K)
    (hv : ∀ n, point s (v n) ∈ K) : Bounded s v := by
  obtain ⟨a,ha,hl⟩ := G.tests v
  obtain ⟨t,u,ht,hu,he⟩ := h.step a
  have ho : Old t.rows v := by rw [ht.rows]; exact hl
  have hr := hu.test
  rw [ha] at hr
  exact (he.tested (fun i ↦ (ho i).mono hu.ext.rows) (hr ho)).resolve_right
    (h.not_obstructed K hk hv a)

theorem Complete.sequence (h : Complete G s) (K : Set (Points s)) (hk : IsCompact K)
    (f : ℕ → Points s) (hf : ∀ n, f n ∈ K) :
    ∃ d : Finset R, ∀ n, f n ∈ part s d := by
  choose v _ hv using fun n ↦ (mem_block.mp (f n).property)
  have hfv (n) : point s (v n) = f n := Subtype.ext (hv n)
  obtain ⟨d,_,hd⟩ := h.capture (v := v) K hk (fun n ↦ (hfv n).symm ▸ hf n)
  exact ⟨d,fun n ↦ by rw [← hfv n]; exact hd n⟩

end TopologyByExample.Alpha.DiamondGroup
