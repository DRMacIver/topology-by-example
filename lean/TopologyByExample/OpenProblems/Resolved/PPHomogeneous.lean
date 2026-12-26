/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPUltralimit

/-!
# Homogeneity of two Dieudonné completions

This answers both parts of Arhangel'skii and Tkachenko, *Topological
Groups and Related Structures* (2008), Problem 6.9.2, p. 395.

Each point of the completion belongs to the closure of a double coset
HxH. A translation brings the identity to x. An ultralimit of two-sided
translations by elements of H then carries x to the prescribed point.
Both transformations are homeomorphisms of the completion.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp3567

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

variable {G M : Type} [Group G] [TopologicalSpace G] [ContinuousMul G]
  [UniformSpace M] [T2Space M] [CompleteSpace M] {e : G → M}

private theorem shift (he : IsDieudonneCompletion G M e) (x : G) :
    ∃ L : M ≃ₜ M, L (e 1) = e x := by
  have hc := he.2.2.1.continuous
  obtain ⟨f, hf, hf'⟩ := extend_complete he
    (hc.comp (continuous_const (y := x) |>.mul continuous_id))
  obtain ⟨g, hg, hg'⟩ := extend_complete he
    (hc.comp (continuous_const (y := x⁻¹) |>.mul continuous_id))
  have hd : DenseRange e := he.2.2.2.1
  have eq₁ : g ∘ f = id := by
    apply hd.equalizer (hg.comp hf) continuous_id
    funext a
    simp [hf', hg']
  have eq₂ : f ∘ g = id := by
    apply hd.equalizer (hf.comp hg) continuous_id
    funext a
    simp [hf', hg']
  refine ⟨⟨⟨f, g, fun m ↦ congrFun eq₁ m, fun m ↦ congrFun eq₂ m⟩, hf, hg⟩, ?_⟩
  change f (e 1) = e x
  simp [hf']

private theorem move [RegularSpace G] (A : Tower G)
    (he : IsDieudonneCompletion G M e) (m : M) : ∃ L : M ≃ₜ M, L (e 1) = m := by
  obtain ⟨x, hx⟩ := orbit A he m
  let R := range (fun p : A.H × A.H ↦ e (p.1.val * x * p.2.val))
  let l := comap (Subtype.val : R → M) (𝓝 m)
  have : l.NeBot := mem_closure_iff_comap_neBot.mp hx
  let p := Ultrafilter.of l
  have ht : Tendsto (Subtype.val : R → M) p.toFilter (𝓝 m) :=
    tendsto_comap.mono_left (Ultrafilter.of_le l)
  have pick (r : R) : ∃ a b : A.H, e (a.val * x * b.val) = r.val := by
    obtain ⟨⟨a, b⟩, h⟩ := r.property
    exact ⟨a, b, h⟩
  choose a b h using pick
  obtain ⟨L, hL⟩ := translate A he p a b
  obtain ⟨K, hK⟩ := shift he x
  refine ⟨K.trans L, ?_⟩
  change L (K (e 1)) = m
  rw [hK]
  exact tendsto_nhds_unique (hL x)
    (ht.congr' (Eventually.of_forall fun r ↦ (h r).symm))

/-- TBE-OP-4415, affirmative in ZFC. -/
public theorem op4415 : PointwisePseudocompactParatopologicalGroupDieudonneHomogeneous := by
  intro X _ _ hg ht hp Y _ i hi
  have : ContinuousMul X := ⟨hg⟩
  have := hi.1
  obtain ⟨u, hu, hcomp⟩ := hi.2.1
  subst_vars
  obtain ⟨A⟩ := exists_tower hp
  intro x y
  obtain ⟨K, hK⟩ := move A hi x
  obtain ⟨L, hL⟩ := move A hi y
  exact ⟨K.symm.trans L, by simp [← hK, hL]⟩

/-- TBE-OP-4574 follows since every q-space is pointwise pseudocompact. -/
public theorem op4574 : QSpaceParatopologicalGroupDieudonneHomogeneous := by
  intro X _ _ hg ht hq
  apply op4415 X hg ht
  intro x
  obtain ⟨U, hU, h⟩ := hq x
  refine ⟨U, hU, ?_⟩
  intro V hV
  choose f hf using fun n ↦ (hV n).2.1
  obtain ⟨z, hz⟩ := h f fun n ↦ (hV n).2.2 (hf n)
  refine ⟨z, ?_⟩
  intro W hw hw' hn
  obtain ⟨k, hk⟩ := hn.bddAbove
  obtain ⟨n, hn', hnk⟩ :=
    ((hz.frequently (hw.mem_nhds hw')).and_eventually (eventually_gt_atTop k)).exists
  exact hnk.not_ge (hk (show n ∈ {j | (W ∩ V j).Nonempty} from ⟨_, hn', hf n⟩))

end TopologyByExample.OpenProblems.Resolved.PPCompletion
