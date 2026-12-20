/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Puncture
public import TopologyByExample.Spaces.EarringTorus.Equiv
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.HomotopyMoreCross

/-!
# No simply connected neighbourhood at the pinch point

Any neighbourhood contains a full small circle. If one point of the rim
is missing, the translated projection retracts the neighbourhood onto the
small circle. If the whole rim is present, it projects to the original loop.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Function Topology unitInterval
open scoped OnePoint

namespace TopologyByExample.EarringTorus

open HomeoGroups

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

private theorem line_continuous (n : ℕ) :
    Continuous (OnePoint.map (Prod.mk n : ℝ → ℕ × ℝ)) := by
  have h : IsClosedEmbedding (Prod.mk n : ℝ → ℕ × ℝ) := by
    refine ⟨isEmbedding_prodMkRight n, ?_⟩
    have he : range (Prod.mk n : ℝ → ℕ × ℝ) = Prod.fst ⁻¹' {n} := by
      ext ⟨k, t⟩
      simp [eq_comm]
    rw [he]
    exact isClosed_singleton.preimage continuous_fst
  apply OnePoint.continuous_map h.continuous
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
  exact h.tendsto_cocompact

private def initial : C(Lines, Space a) :=
  ⟨fun e ↦ sheet a 0 (earringHomeomorph e), (continuous_sheet a).comp
    (continuous_const.prodMk earringHomeomorph.continuous)⟩

variable {a} {S : Set (Space a)}

private theorem contains_line (h : S ∈ 𝓝 (rim a 0)) :
    ∃ n : ℕ, ∀ u : OnePoint ℝ, initial a (OnePoint.map (Prod.mk n) u) ∈ S := by
  have h₀ : initial a ∞ = rim a 0 := by
    change sheet a 0 (earringHomeomorph ∞) = _
    rw [earring_infty, sheet_origin]
  rw [← h₀] at h
  obtain ⟨C, ⟨-, hc⟩, hC⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
    ((initial a).continuous.continuousAt.preimage_mem_nhds h)
  obtain ⟨n, hn⟩ := (hc.image continuous_fst).finite_of_discrete.exists_notMem
  refine ⟨n, fun u ↦ hC ?_⟩
  induction u using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe y => exact Or.inl ⟨(n,y), fun hy ↦ hn ⟨(n,y), hy, rfl⟩, rfl⟩

private theorem cut_initial (n : ℕ) {s : I} (hs : 0 < s) (u : OnePoint ℝ) :
    (cut n s a).lift (initial a (OnePoint.map (Prod.mk n) u)) = u := by
  let e := OnePoint.map (Prod.mk n) u
  change (cut n s a).lift (sheet a 0 (earringHomeomorph e)) = _
  rw [Data.lift_sheet]
  change branch n s (0, earringHomeomorph.symm (earringHomeomorph e)) = _
  rw [Homeomorph.symm_apply_apply]
  unfold e
  induction u using OnePoint.rec with
  | infty => rfl
  | coe y =>
    change (if n = n ∧ (0 : I) < s then
      ((y + (0 : I).val / (s.val - (0 : I).val) : ℝ) : OnePoint ℝ) else ∞) = _
    simp [hs]

variable [CompactSpace K] [T2Space K]

private theorem contains_rim (h : S ∈ 𝓝 (rim a 0)) (hS : SimplyConnectedSpace S) :
    ∀ t : I, rim a t ∈ S := by
  intro s
  by_contra hmiss
  have hs : 0 < s := lt_of_le_of_ne (bot_le : (0 : I) ≤ s)
    (fun he ↦ hmiss (he ▸ mem_of_mem_nhds h))
  obtain ⟨n, hn⟩ := contains_line h
  let i : C(OnePoint ℝ, S) := ⟨fun u ↦ ⟨_, hn u⟩,
    ((initial a).continuous.comp (line_continuous n)).subtype_mk _⟩
  let r : C(S, OnePoint ℝ) := ⟨fun p ↦ (cut n s a).lift p.val,
    (continuousOn_cut n s a hs).comp_continuous continuous_subtypeVal
      (fun p he ↦ hmiss ((show p.val = rim a s from he) ▸ p.property))⟩
  obtain ⟨g⟩ := Circle.nonempty_onePoint_real_homeomorph
  refine HomotopyMore.retractCircle (i.comp g.symm.toContinuousMap)
    (g.toContinuousMap.comp r) ?_ hS
  intro u
  exact (congrArg g (cut_initial (a := a) n hs (g.symm u))).trans (g.apply_symm_apply _)

/-- Attaching the pinched earring along an essential loop destroys weak local
simple connectedness. -/
theorem not_weak (a : Path x x) (ha : ¬a.Homotopic (Path.refl x)) :
    ¬LocalHomotopy.WeakLocalSimple (Space a) := by
  intro hw
  obtain ⟨S, h, hS⟩ := hw (rim a 0)
  have hr := contains_rim h hS
  let y : S := ⟨_, hr 0⟩
  let p : Path y y := ⟨⟨fun t ↦ ⟨_, hr t⟩, (continuous_rim a).subtype_mk _⟩,
    rfl, Subtype.ext (rim_ends a)⟩
  let f : C(S, K) := (proj a).comp ⟨Subtype.val, continuous_subtypeVal⟩
  exact ha (LocalHomotopy.loop_map p a f a.source.symm
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl))

end TopologyByExample.EarringTorus
