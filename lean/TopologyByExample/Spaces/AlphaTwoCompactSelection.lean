/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactGraph
public import Mathlib.Topology.Sequences

/-!
# Converging subsequences and converging triangles in the graph

The stage deciding a row above its exceptions must have found it controlled
if the row converges to zero. Handle an array above all these row stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

theorem Controlled.mono {A B : Set (Set K)} {T : Set K} (h : Controlled A T) (hs : A ⊆ B) :
    Controlled B T := by
  obtain ⟨H, hh, hH⟩ := h
  exact ⟨H, hh.trans hs, hH⟩

namespace System

variable {r : Plan} (s : System r)

/-- Every sequence has a convergent subsequence. -/
theorem seq_compact : SeqCompactSpace s.G := by
  rw [seqCompactSpace_iff]
  intro v _
  let a : Matrix := fun p ↦ (v p.2).val
  obtain ⟨α, -, ha⟩ := s.hit a (fun p ↦ (v p.2).property) ∅ countable_empty
  obtain ⟨f, p, hf, ht, he⟩ := (s.accepted α).capture
  change Tendsto (fun j ↦ view (fun i : Iio α ↦ s.χ i.val) (s.b α (0, f j))) atTop (𝓝 p) at ht
  simp_rw [ha.visible] at ht
  simp_rw [ha.first] at he
  refine ⟨⟨s.lift p, s.lift_mem p⟩, trivial, f, hf, tendsto_subtype_rng.mpr ?_⟩
  refine s.lift_tendsto (x := fun j ↦ a (0, f j))
    (fun j ↦ ha.exact_graph (0, f j)) ht (P := (s.q α).seq) (.inl rfl) ?_
  rw [← he]
  exact Eventually.of_forall fun j ↦ mem_range_self j

/-- Each null sequence projects to a controlled range. -/
theorem control {v : ℕ → Ambient} (hv : ∀ j, v j ∈ s.G) (ht : Tendsto v atTop (𝓝 0)) :
    ∃ α, Controlled (through s.q α) (range fun j ↦ (v j).1) := by
  let a : Matrix := fun p ↦ v p.2
  obtain ⟨α, -, ha⟩ := s.hit a (fun p ↦ hv p.2) ∅ countable_empty
  have hc := (s.accepted α).detect
  unfold target at hc
  simp_rw [ha.first] at hc
  refine ⟨α, hc.resolve_right fun hn ↦ hn (null_range ?_)⟩
  exact (tendsto_pi_nhds.mp ht.snd_nhds α).congr fun j ↦ ha.exact_graph (0, j) α le_rfl

private theorem triangle_aux {a : Matrix} (ha : ∀ i, a i ∈ s.G)
    (ht : ∀ i, Tendsto (fun j ↦ a (i, j)) atTop (𝓝 0)) :
    ∃ M : Set ℕ, M.Infinite ∧ Tendsto a (corners M) (𝓝 0) := by
  choose β hb using fun i ↦ s.control (fun j ↦ ha (i, j)) (ht i)
  obtain ⟨α, hα, he⟩ := s.hit a ha (range β) (countable_range _)
  have hv (i) : Tendsto (fun j ↦ view (fun l : Iio α ↦ s.χ l.val) (s.b α (i, j))) atTop
      (𝓝 0) := by
    simp_rw [he.visible]
    exact ((continuous_proj α).tendsto' 0 0 rfl).comp (ht i)
  have hc (i) : Controlled (beforeAt s.q α) (range fun j ↦ (s.b α (i, j)).1) := by
    simp_rw [he.first]
    exact (hb i).mono (earlier s.q (hα (β i) (mem_range_self i)))
  obtain ⟨P, hp, ht⟩ := (s.accepted α).triangle
  obtain ⟨M, hi, hu, hm⟩ := ht hv hc
  have hv' : Tendsto (proj α ∘ a) (corners M) (𝓝 0) := by
    exact hu.congr fun i ↦ he.visible i
  simp_rw [he.first] at hm
  refine ⟨M, hi, ?_⟩
  rw [← s.lift_zero α]
  refine s.lift_tendsto he.exact_graph hv' (P := (s.q α).tri) (.inr (.inl rfl)) ?_
  rw [← hm] at hp
  have hmem : pairs M ∈ corners M := mem_inf_of_right (mem_principal_self _)
  filter_upwards [hmem] with i hi
  exact hp ⟨i, hi, (sub_zero _).symm⟩

/-- A triangle of a row-null array converges cofinitely on the selected pairs. -/
theorem triangle {x : D → s.G} (h : ∀ i, Tendsto (fun j ↦ x (i, j)) atTop (𝓝 0)) :
    ∃ M : Set ℕ, M.Infinite ∧ Tendsto x (corners M) (𝓝 0) := by
  obtain ⟨M, hi, ht⟩ := s.triangle_aux (fun i ↦ (x i).property)
    fun i ↦ tendsto_subtype_rng.mp (h i)
  exact ⟨M, hi, tendsto_subtype_rng.mpr ht⟩

end System

end TopologyByExample.Alpha.CompactRamsey
