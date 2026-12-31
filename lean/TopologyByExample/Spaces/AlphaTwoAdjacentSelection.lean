/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoAdjacentPlan
public import TopologyByExample.Spaces.AlphaTwoCompact
import TopologyByExample.Theorems.AlphaTwoPointwise
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.FrechetAlpha

/-!
# The α₂ and α₁.₅ selections for the diagonal plan

The stage for a null array supplies a diagonal that lifts to the full group.
No null sequence can almost contain infinitely many of the disjoint basis
rows, by the surviving tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)


namespace System

variable (s : System diagonalPlan)

private theorem diagonal {a : Matrix} (ha : ∀ i, a i ∈ s.G)
    (ht : ∀ i, Tendsto (fun j ↦ a (i, j)) atTop (𝓝 0)) :
    ∃ f : ℕ → ℕ, Tendsto (fun i ↦ a (i, f i)) atTop (𝓝 0) := by
  obtain ⟨α, -, he⟩ := s.hit a ha ∅ countable_empty
  have hv (i) : Tendsto (fun j ↦ view (fun l : Iio α ↦ s.χ l.val) (s.b α (i, j))) atTop
      (𝓝 0) := by
    simp_rw [he.visible]
    exact ((continuous_proj α).tendsto' 0 0 rfl).comp (ht i)
  have hd : Diagonal (fun l : Iio α ↦ s.χ l.val) (s.b α) (s.q α).tri :=
    (s.accepted α).extra
  obtain ⟨b, hb, ht', hh⟩ := hd hv
  let f (i) := b (i + 1)
  have hf : Tendsto (fun i ↦ proj α (a (i, f i))) atTop (𝓝 0) :=
    (ht'.comp (strip_diag hb)).congr fun i ↦ he.visible _
  simp_rw [he.first] at hh
  refine ⟨f, ?_⟩
  rw [← s.lift_zero α]
  refine s.lift_tendsto (fun i ↦ he.exact_graph (i, f i)) hf
    (P := (s.q α).tri) (.inr (.inl rfl)) (Eventually.of_forall fun i ↦ ?_)
  rw [← hh]
  exact ⟨(i, f i), ⟨i, hb.id_le i, rfl⟩, (sub_zero _).symm⟩

theorem alpha_two : Space .two s.G := by
  apply two_of_diagonal
  intro z a ha
  let x : D → s.G := fun p ↦ a p.1 p.2 - z
  have hx (i) : Tendsto (fun j ↦ x (i, j)) atTop (𝓝 0) := by
    simpa [x] using (ha i).sub_const z
  obtain ⟨f, hf⟩ := s.diagonal (fun p ↦ (x p).property)
    (fun i ↦ tendsto_subtype_rng.mp (hx i))
  have ht : Tendsto (fun i ↦ x (i, f i)) atTop (𝓝 0) := tendsto_subtype_rng.mpr hf
  exact ⟨f, by simpa [x] using ht.add_const z⟩

private theorem leaves_units {v : ℕ → s.G} (hv : Tendsto v atTop (𝓝 0)) :
    ∀ᶠ i in atTop, ∀ m : ℕ, ∃ j ≥ m, s.spike i j ∉ range v := by
  obtain ⟨α, hc⟩ := s.control (fun j ↦ (v j).property) (tendsto_subtype_rng.mp hv)
  filter_upwards [(Tall.controlled (s.accepted α).good hc).misses] with i hi
  intro m
  obtain ⟨j, hj, hn⟩ := hi m
  refine ⟨j, hj, ?_⟩
  rintro ⟨k, hk⟩
  exact hn ⟨k, congrArg (fun p : s.G ↦ p.val.1) hk⟩

theorem not_alpha_half : ¬Space .half s.G := by
  intro h
  have hd : Pairwise (Disjoint on fun i ↦ range (s.spike i)) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨k, rfl⟩ ⟨l, he⟩
    exact hij (Prod.mk.inj (unit_injective (congrArg (fun p : s.G ↦ p.val.1) he))).1.symm
  obtain ⟨A, -, ha, hi, hc, hh⟩ := h.out 0 (fun n ↦ range (s.spike n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (s.spike_injective n),
      converges_range (s.spike_tends n)⟩) (fun _ ↦ hd)
  have := ha.to_subtype
  have := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ A) := nonempty_equiv_of_countable
  let v (i) : s.G := e i
  have hinj : Injective v := Subtype.val_injective.comp e.injective
  have hv : Tendsto v atTop (𝓝 0) := by
    rw [← Nat.cofinite_eq_atTop]
    exact fun U hu ↦ mem_cofinite.mpr <|
      ((hc U hu).preimage hinj.injOn).subset fun n hn ↦ ⟨(e n).property, hn⟩
  change {i | (range (s.spike i) \ A).Finite}.Infinite at hh
  obtain ⟨k, hk⟩ := eventually_atTop.mp (s.leaves_units hv)
  obtain ⟨i, hi, hki⟩ := hh.exists_gt k
  obtain ⟨m, hm⟩ := (hi.preimage (s.spike_injective i).injOn).bddAbove
  obtain ⟨j, hj, hn⟩ := hk i hki.le (m + 1)
  have hA : s.spike i j ∉ A := by
    intro hmem
    obtain ⟨n, he⟩ := e.surjective ⟨_, hmem⟩
    exact hn ⟨n, congrArg Subtype.val he⟩
  exact (Nat.not_succ_le_self m) (hj.trans (hm (show s.spike i j ∈ range (s.spike i) \ A from
    ⟨mem_range_self _, hA⟩)))

end System

end TopologyByExample.Alpha.CompactRamsey
