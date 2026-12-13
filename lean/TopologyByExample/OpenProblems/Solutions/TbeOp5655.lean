/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import Mathlib.Order.Filter.Curry

/-!
# Discontinuous inversion on the homeomorphism group of the metric fan

Cycle three isolated points: `(0, n)`, `(m + 1, 0)`, `(m + 1, n + 1)`. Fix a compact-open
neighbourhood `[K, U]` of the identity. For each `m`, taking `n` sufficiently large puts the
first and third points outside `K` because compact sets meet each spine in a finite set. The
middle point converges to the vertex as `m` grows. If the vertex belongs to `K`, the high
spines are contained in `U`. Otherwise the middle point eventually misses `K`. Thus, for all
sufficiently large `m` and then all sufficiently large `n`, the cycle belongs to `[K, U]`.

The middle points and the vertex form a compact set disjoint from the closed zeroth spine.
Every inverse takes a middle point to that spine, so the inverses fail one fixed test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5655

open MetricFan

private noncomputable abbrev far (n : ℕ) := pt 0 n
private noncomputable abbrev middle (m : ℕ) := pt (m + 1) 0
private noncomputable abbrev near (m n : ℕ) := pt (m + 1) (n + 1)

private noncomputable def rotate (m n : ℕ) : Equiv.Perm MetricFan := by
  classical
  exact (Equiv.swap (far n) (middle m)).trans (Equiv.swap (far n) (near m n))

private theorem rotate_far (m n : ℕ) : rotate m n (far n) = middle m := by
  classical
  simp [rotate, Equiv.swap_apply_def, far, middle, near, pt_inj]

private theorem rotate_middle (m n : ℕ) : rotate m n (middle m) = near m n := by
  classical
  simp [rotate, far, middle, near]

private theorem rotate_other {m n : ℕ} {x : MetricFan}
    (h₁ : x ≠ far n) (h₂ : x ≠ middle m) (h₃ : x ≠ near m n) : rotate m n x = x := by
  classical
  simp [rotate, Equiv.swap_apply_of_ne_of_ne, h₁, h₂, h₃]

private theorem continuous_of_fixes_tail {f : MetricFan → MetricFan} (M : ℕ)
    (hv : f vertex = vertex) (hf : ∀ m n, M ≤ m → f (pt m n) = pt m n) : Continuous f := by
  apply continuous_def.2
  intro U hU
  apply isOpen_iff.2
  intro hvU
  have := mem_preimage.mp hvU
  rw [hv] at this
  obtain ⟨N, hN⟩ := isOpen_iff.1 hU this
  refine ⟨max M N, fun m n hm ↦ ?_⟩
  change f (pt m n) ∈ U
  rw [hf m n (le_of_max_le_left hm)]
  exact hN m n (le_of_max_le_right hm)

private theorem rotate_vertex (m n : ℕ) : rotate m n vertex = vertex :=
  rotate_other (pt_ne_vertex _ _).symm (pt_ne_vertex _ _).symm (pt_ne_vertex _ _).symm

private theorem rotate_tail (m n i j : ℕ) (hi : m + 2 ≤ i) : rotate m n (pt i j) = pt i j := by
  apply rotate_other <;> intro eq <;> have := (pt_inj.mp eq).1 <;> omega

private noncomputable def cycle (m n : ℕ) : MetricFan ≃ₜ MetricFan where
  toEquiv := rotate m n
  continuous_toFun := continuous_of_fixes_tail (m + 2) (rotate_vertex m n) (rotate_tail m n)
  continuous_invFun := continuous_of_fixes_tail (m + 2)
    ((rotate m n).symm_apply_eq.2 (rotate_vertex m n).symm)
    fun i j hi ↦ (rotate m n).symm_apply_eq.2 (rotate_tail m n i j hi).symm

private theorem tendsto_middle : Tendsto middle atTop (𝓝 vertex) :=
  tendsto_pt_vertex.comp (tendsto_add_atTop_nat 1)

private theorem leaves_spine {K : Set MetricFan} (hK : IsCompact K) (m : ℕ) :
    ∀ᶠ n in atTop, pt m n ∉ K := by
  rw [← Nat.cofinite_eq_atTop]
  exact (finite_spine_of_isCompact hK m).compl_mem_cofinite

private abbrev indices : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private theorem forward {K U : Set MetricFan} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ᶠ mn in indices, MapsTo (cycle mn.1 mn.2) K U := by
  have hy : ∀ᶠ m in atTop, middle m ∈ K → ∀ n, near m n ∈ U := by
    by_cases hv : vertex ∈ K
    · obtain ⟨N, hN⟩ := isOpen_iff.1 hU (hKU hv)
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun _ n ↦ hN _ _ (by omega)
    · filter_upwards [tendsto_middle (hK.isClosed.isOpen_compl.mem_nhds hv)] with m hm
      exact fun h ↦ (hm h).elim
  apply eventually_curry_iff.2
  filter_upwards [hy] with m hm
  filter_upwards [leaves_spine hK 0, (tendsto_add_atTop_nat 1).eventually
    (leaves_spine hK (m + 1))] with n hx hz
  intro w hw
  change rotate m n w ∈ U
  by_cases he : w = middle m
  · subst w
    rw [rotate_middle]
    exact hm hw n
  · have hfar : w ≠ far n := by
      rintro rfl
      exact hx hw
    have hnear : w ≠ near m n := by
      rintro rfl
      exact hz hw
    rw [rotate_other hfar he hnear]
    exact hKU hw

private abbrev target : Set MetricFan := {x | ∃ n, x = pt 0 n}ᶜ

private theorem vertex_in_target : vertex ∈ target := by
  rintro ⟨n, h⟩
  exact pt_ne_vertex _ _ h.symm

private theorem middle_in_target (m : ℕ) : middle m ∈ target := by
  rintro ⟨n, h⟩
  have := (pt_inj.mp h).1
  omega

/-- Equip the homeomorphisms of the fan with the compact-open topology. -/
local instance compactOpenTopology : TopologicalSpace (MetricFan ≃ₜ MetricFan) :=
  compactOpenHomeoTopology MetricFan

/-- Inversion on the compact-open homeomorphism group of the metric fan is discontinuous at the
identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : MetricFan ≃ₜ MetricFan ↦ f.symm) (Homeomorph.refl MetricFan) := by
  intro hinv
  have inducing : IsInducing (Homeomorph.toContinuousMap :
      (MetricFan ≃ₜ MetricFan) → C(MetricFan, MetricFan)) := ⟨rfl⟩
  have hc : Tendsto (fun mn : ℕ × ℕ ↦ cycle mn.1 mn.2) indices
      (𝓝 (Homeomorph.refl MetricFan)) := by
    apply inducing.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hi := hinv.tendsto.comp hc
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (inducing.tendsto_nhds_iff.1 hi)
  have he := htests _ tendsto_middle.isCompact_insert_range target (isClosed_spine 0).isOpen_compl
    (fun x hx ↦ by
      rcases hx with rfl | ⟨m, rfl⟩
      · exact vertex_in_target
      · exact middle_in_target m)
  obtain ⟨m, hm⟩ := (eventually_curry_iff.1 he).exists
  obtain ⟨n, hn⟩ := hm.exists
  have hbad := hn (x := middle m) (mem_insert_of_mem _ (mem_range_self m))
  change (rotate m n).symm (middle m) ∈ target at hbad
  rw [(rotate m n).symm_apply_eq.2 (rotate_far m n).symm] at hbad
  exact hbad ⟨n, rfl⟩

/-- The metric fan does not have a compact-open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchMetricFanHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5655
