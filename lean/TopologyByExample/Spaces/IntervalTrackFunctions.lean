/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Sequences
import Mathlib.Tactic.TypeStar

/-!
# Real functions on linked tracks

The interval is the reflection of the space in T₁ spaces. Continuity on
the roots can be tested by extending ordinary convergent sequences to
tracks. Disjoint cozeros touching at the middle of the interval cannot
be enlarged to disjoint zero sets, even after lifting them to the tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.IntervalTracks

open Space SingleUltrafilter ZeroSets

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y]

/-- A link forces its endpoints to have the same image. -/
theorem factor {g : Space → Y} (hg : Continuous g) (z : Space) :
    g z = g (root (value z)) := by
  cases z with
  | root => rfl
  | vertex t b => exact ((link_vertex t b).map hg).eq.symm.trans ((link_root t b).map hg).eq
  | link t b => exact ((link_root t b).map hg).eq

/-- A convergent sequence in the interval gives a track. -/
theorem extend {u : ℕ → I} {x : I} (hu : Tendsto u atTop (𝓝 x)) :
    ∃ t : Track, t (point (hyperfilter ℕ)) = x ∧ ∀ n, t (nat (hyperfilter ℕ) n) = u n := by
  let w (b : Branch) : I := Option.elim (equivOption _ b) x u
  have hw : Continuous w := by
    apply continuous_def.mpr
    intro U ho
    exact isOpen_iff.mpr fun h ↦ Nat.hyperfilter_le_atTop (hu (ho.mem_nhds h))
  exact ⟨⟨w, hw⟩, rfl, fun _ ↦ rfl⟩

/-- The restriction of a continuous map to the roots is continuous in the
ordinary interval parameter. -/
theorem continuous_root {g : Space → Y} (hg : Continuous g) : Continuous (g ∘ root) := by
  apply continuous_iff_isClosed.mpr
  intro S hs
  apply isSeqClosed_iff_isClosed.mp
  intro u x hu hux
  obtain ⟨t, hx, ht⟩ := extend hux
  have hc : Continuous (g ∘ root ∘ t) := by
    have he : g ∘ root ∘ t = g ∘ vertex t :=
      funext fun b ↦ (factor hg (vertex t b)).symm
    exact he ▸ hg.comp (vertex_continuous t)
  have he : Tendsto (nat (hyperfilter ℕ)) (hyperfilter ℕ : Filter ℕ)
      (𝓝 (point (hyperfilter ℕ))) := by
    rw [nhds_point]
    exact le_sup_right
  rw [← hx]
  exact hs.mem_of_tendsto ((hc.tendsto _).comp he)
    (Eventually.of_forall fun n ↦ by
      change g (root (t (nat _ n))) ∈ S
      rw [ht]
      exact hu n)

/-- The interval parametrises the continuous maps to any T₁ space. -/
theorem functions (g : Space → Y) :
    Continuous g ↔ ∃ f : I → Y, Continuous f ∧ g = f ∘ value := by
  constructor
  · intro hg
    exact ⟨g ∘ root, continuous_root hg, funext (factor hg)⟩
  · rintro ⟨f, hf, rfl⟩
    exact hf.comp continuous_value

/-- A clopen cut would give one on the interval. -/
theorem preconnected : PreconnectedSpace Space := by
  refine preconnectedSpace_of_forall_constant fun f hf a b ↦ ?_
  rw [factor hf a, factor hf b]
  exact TotallyDisconnectedSpace.eq_of_continuous _ (continuous_root hf) _ _

/-- Zero sets on the tracks pull back to closed subsets of the interval. -/
theorem closed_roots {U : Set Space} (hu : IsZeroSet U) : IsClosed (root ⁻¹' U) := by
  obtain ⟨f, hf, rfl⟩ := hu
  exact isClosed_singleton.preimage (continuous_root hf)

/-- The disjoint cozero sets below and above a fixed interior value have no
disjoint zero-set enlargements. -/
theorem not_zeroSetFSpace : ¬ZeroSetFSpace Space := by
  intro h
  obtain ⟨a, ha, ha'⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
  let U := {z | value z < a}
  let V := {z | a < value z}
  have hc := continuous_subtypeVal.comp continuous_value
  have hu : IsCozero U := by
    refine ⟨fun z ↦ max ((a : ℝ) - value z) 0,
      (continuous_const.sub hc).max continuous_const, ?_⟩
    ext z
    simp [U]
  have hv : IsCozero V := by
    refine ⟨fun z ↦ max ((value z : ℝ) - a) 0,
      (hc.sub continuous_const).max continuous_const, ?_⟩
    ext z
    simp [V]
  obtain ⟨A, B, hA, hB, hs, ht, hd⟩ :=
    h.out U V hu hv (disjoint_left.mpr fun {z} hl hr ↦ lt_asymm (show value z < a from hl) hr)
  have hx : Dense ({a}ᶜ : Set I) := by
    apply dense_compl_singleton_iff_not_open.mpr
    intro ho
    have hall := (isClopen_iff.mp ⟨isClosed_singleton, ho⟩).resolve_left
      (singleton_nonempty a).ne_empty
    exact ha.ne (show (0 : I) ∈ ({a} : Set I) from hall.symm ▸ mem_univ 0)
  have he : root ⁻¹' A ∪ root ⁻¹' B = univ := by
    refine eq_univ_of_univ_subset ?_
    rw [← hx.closure_eq]
    apply closure_minimal _ ((closed_roots hA).union (closed_roots hB))
    intro y hy
    rcases lt_or_gt_of_ne (show y ≠ a from hy) with hl | hr
    · exact Or.inl (hs (show root y ∈ U from hl))
    · exact Or.inr (ht (show root y ∈ V from hr))
  have hd' : (univ : Set I) ∩ (root ⁻¹' A ∩ root ⁻¹' B) = ∅ :=
    eq_empty_of_forall_notMem fun _ h ↦ disjoint_left.mp hd h.2.1 h.2.2
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_univ _ _
      (closed_roots hA) (closed_roots hB) he.symm.subset hd' with h | h
  · exact disjoint_left.mp hd (h (mem_univ 1)) (ht (show root 1 ∈ V from ha'))
  · exact disjoint_left.mp hd (hs (show root 0 ∈ U from ha)) (h (mem_univ 0))

end TopologyByExample.IntervalTracks
