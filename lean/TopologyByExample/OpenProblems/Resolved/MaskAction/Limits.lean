/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Values
import Mathlib.Tactic

/-!
# Convergence of masks

Local uniform stabilization at every argument is sufficient for preserving
real values. This criterion also shows that small erasures change the
value by arbitrarily little.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]


/-- On a neighborhood of any group element, each given bit eventually stabilizes. -/
def Stabilizes (p : ℕ → State G) (q : State G) : Prop :=
  ∀ i t, ∃ U ∈ 𝓝 t, ∀ᶠ n in atTop, ∀ s ∈ U, p n i s = q i t

theorem Stabilizes.at {p : ℕ → State G} {q : State G} (h : Stabilizes p q)
    (i : Node G) (t : G) : ∀ᶠ n in atTop, p n i t = q i t := by
  obtain ⟨U, hu, he⟩ := h i t
  exact he.mono fun _ hh => hh t (mem_of_mem_nhds hu)

theorem Stabilizes.valid {p : ℕ → State G} {q : State G} (h : Stabilizes p q)
    (hp : ∀ n, Valid (p n)) : Valid q := by
  constructor
  · intro i _
    apply continuous_iff_continuousAt.mpr
    intro t
    obtain ⟨U, hu, he⟩ := h i t
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [hu] with s hs
    obtain ⟨n, hn, hn'⟩ := (he.and (h.at i s)).exists
    exact hn'.symm.trans (hn s hs)
  · intro i j _ t ht v hv
    obtain ⟨n, hn, hn'⟩ := ((h.at (j :: i) t).and (h.at i (v * t))).exists
    exact hn'.symm.trans ((hp n).2 i j (mem_univ _) t (hn.trans ht) v hv)

/-- Under local uniform stabilization the extension preserves limits. -/
theorem Stabilizes.tendsto [IsTopologicalGroup G] [ZeroDimensionalSpace G]
    {p : ℕ → State G} {q : State G} (h : Stabilizes p q)
    (hp : ∀ n, Valid (p n)) {f : Board G → ℝ} (hf : Continuous f) :
    Tendsto (fun n => readValue hf (p n)) atTop (𝓝 (readValue hf q)) := by
  let r : Z → State G := fun z => Option.elim z q p
  have hv (z : Z) : Valid (r z) := OnePoint.rec (h.valid hp) hp z
  refine (OnePoint.continuous_iff_from_nat (fun z => readValue hf (r z))).mp
    (readValue_continuous hf hv fun i => continuous_iff_continuousAt.mpr ?_)
  rintro ⟨t, z⟩
  apply tendsto_nhds_of_eventually_eq
  induction z using OnePoint.rec with
  | infty =>
    obtain ⟨U, hu, he⟩ := h i t
    have hh : {s | q i s = q i t} ∈ 𝓝 t :=
      ((h.valid hp).1 i (mem_univ _)).continuousAt.preimage_mem_nhds
        ((isOpen_discrete _).mem_nhds (mem_singleton _))
    let V := {z : Z | ∀ s ∈ U ∩ {s | q i s = q i t}, r z i s = q i t}
    have hv : V ∈ 𝓝 (OnePoint.infty : Z) := by
      rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
        Nat.cofinite_eq_atTop]
      exact ⟨he.mono fun n hn s hs => hn s hs.1, fun s hs => hs.2⟩
    exact mem_of_superset (prod_mem_nhds_iff.mpr ⟨inter_mem hu hh, hv⟩)
      fun a ha => ha.2 a.1 ha.1
  | coe n =>
    have hu : {(n : Z)} ∈ 𝓝 (n : Z) := by
      rw [OnePoint.nhds_coe_eq]
      exact mem_map.mpr ((isOpen_discrete _).mem_nhds (mem_singleton _))
    have hv : {s | p n i s = p n i t} ∈ 𝓝 t :=
      ((hp n).1 i (mem_univ _)).continuousAt.preimage_mem_nhds
        ((isOpen_discrete _).mem_nhds (mem_singleton _))
    apply mem_of_superset (prod_mem_nhds_iff.mpr ⟨hv, hu⟩)
    rintro ⟨s, _⟩ ⟨hs, rfl⟩
    exact hs

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
