/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Extending maps via continuous pseudometrics

A single entourage of a uniform space can be tested by a continuous map into a metric
space. Applying this separately to each entourage converts the pseudometric extension
property to extension of maps to arbitrary complete separated uniform spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3567

open ArhangelskiiTkachenkoGroups2

/-- Shrink an entourage repeatedly, leaving room for one further step at each stage. -/
theorem exists_shrinking_entourages {Y : Type} [UniformSpace Y] {V : SetRel Y Y} (hV : V ∈ 𝓤 Y) :
    ∃ U : ℕ → SetRel Y Y, U 0 = V ∧ (∀ n, U n ∈ 𝓤 Y) ∧
      ∀ n, (U (n+1)).comp (U (n+1)) ⊆ U n := by
  choose g hg using fun s : {s : SetRel Y Y // s ∈ 𝓤 Y} =>
    comp_mem_uniformity_sets s.property
  let step := fun s => (⟨g s, (hg s).1⟩ : {s : SetRel Y Y // s ∈ 𝓤 Y})
  let U (n : ℕ) := step^[n] ⟨V, hV⟩
  refine ⟨fun n => (U n).val, rfl, fun n => (U n).property, fun n => ?_⟩
  have hs : U (n+1) = step (U n) := Function.iterate_succ_apply' _ _ _
  simp only [hs]
  exact (hg (U n)).2

/-- Every entourage remains an entourage for some coarser countably based uniformity. -/
theorem exists_countably_generated_uniformity {Y : Type} [u : UniformSpace Y] {V : SetRel Y Y}
    (hv : V ∈ 𝓤 Y) :
    ∃ v : UniformSpace Y, u ≤ v ∧ V ∈ 𝓤[v] ∧ (𝓤[v]).IsCountablyGenerated := by
  obtain ⟨U, h₀, hu, hstep⟩ := exists_shrinking_entourages hv
  let T (n : ℕ) := (U n).symmetrize
  have ht : Antitone T := antitone_nat_of_succ_le fun n => SetRel.symmetrize_mono
    ((subset_comp_self_of_mem_uniformity (hu (n+1))).trans (hstep n))
  let l := ⨅ n, 𝓟 (T n)
  have hb : l.HasBasis (fun _ : ℕ => True) T := hasBasis_iInf_principal ht.directed_ge
  have hl : 𝓤 Y ≤ l := le_iInf fun n => le_principal_iff.mpr (symmetrize_mem_uniformity (hu n))
  let c := UniformSpace.Core.mk' l
    (fun _ hr _ => refl_mem_uniformity (hl hr))
    (fun _ hr => by
      obtain ⟨n, _, hn⟩ := hb.mem_iff.mp hr
      exact hb.mem_iff.mpr ⟨n, trivial, fun p hp => hn ⟨hp.2, hp.1⟩⟩)
    (fun _ hr => by
      obtain ⟨n, _, hn⟩ := hb.mem_iff.mp hr
      refine ⟨T (n+1), hb.mem_iff.mpr ⟨n+1, trivial, Subset.rfl⟩, ?_⟩
      rintro ⟨a, b⟩ ⟨c, hc, hc'⟩
      exact hn ⟨hstep n ⟨c, hc.1, hc'.1⟩, hstep n ⟨c, hc'.2, hc.2⟩⟩)
  refine ⟨UniformSpace.ofCore c, hl, hb.mem_iff.mpr ⟨0, trivial, ?_⟩, hb.isCountablyGenerated⟩
  exact SetRel.symmetrize_subset_self.trans h₀.subset

/-- A continuous map into a metric space testing one entourage. -/
theorem exists_metric_test {Y : Type} [u : UniformSpace Y] {V : SetRel Y Y} (hv : V ∈ 𝓤 Y) :
    ∃ (Z : Type) (_ : MetricSpace Z) (j : Y → Z), Continuous j ∧
      ∃ ε > 0, ∀ a b, dist (j a) (j b) < ε → (a, b) ∈ V := by
  obtain ⟨v, hle, hV, hc⟩ := exists_countably_generated_uniformity hv
  obtain ⟨d, hd⟩ := @UniformSpace.metrizable_uniformity Y v hc
  subst v
  have aux {A : Type} [PseudoMetricSpace A] {W : SetRel A A} (hw : W ∈ 𝓤 A) :
      ∃ (Z : Type) (_ : MetricSpace Z) (j : A → Z), Continuous j ∧
        ∃ ε > 0, ∀ a b, dist (j a) (j b) < ε → (a, b) ∈ W := by
    obtain ⟨ε, he, hε⟩ := Metric.mem_uniformity_dist.mp hw
    refine ⟨UniformSpace.Completion A, inferInstance, fun x => x,
      UniformSpace.Completion.continuous_coe A, ε, he, ?_⟩
    exact fun a b hab => hε (by rwa [← UniformSpace.Completion.dist_eq])
  obtain ⟨Z, z, j, hj, hε⟩ := @aux Y d V hV
  exact ⟨Z, z, j, continuous_iff_le_induced.mpr ((UniformSpace.toTopologicalSpace_mono hle).trans
    (continuous_iff_le_induced.mp hj)), hε⟩

/-- It suffices to test Cauchyness after every continuous map to a metric space. -/
theorem cauchy_by_metric {Y : Type} [UniformSpace Y] {l : Filter Y} [l.NeBot]
    (h : ∀ (Z : Type) [MetricSpace Z] (j : Y → Z), Continuous j → Cauchy (l.map j)) :
    Cauchy l := by
  refine ⟨inferInstance, fun V hv => ?_⟩
  obtain ⟨Z, _, j, hj, ε, he, hε⟩ := exists_metric_test hv
  have ht := (cauchy_map_iff.mp (h Z j hj)).2
  exact mem_of_superset (mem_map.mp (ht (Metric.dist_mem_uniformity he)))
    (fun _ hab => hε _ _ hab)

/-- Extension via the pseudometric characterization of the Dieudonné completion. -/
theorem extend_complete {G M Y : Type} [TopologicalSpace G] [TopologicalSpace M]
    [UniformSpace Y] [T2Space Y] [CompleteSpace Y]
    {e : G → M} (he : IsDieudonneCompletion G M e)
    {f : G → Y} (hf : Continuous f) :
    ∃ g : M → Y, Continuous g ∧ ∀ a, g (e a) = f a := by
  obtain ⟨_, _, he, hd, hext⟩ := he
  have di : IsDenseInducing e := ⟨he.isInducing, hd⟩
  refine ⟨di.extend f, di.continuous_extend_of_cauchy ?_, di.extend_eq hf⟩
  intro p
  let l := comap e (𝓝 p)
  have hn : l.NeBot := di.comap_nhds_neBot p
  apply cauchy_by_metric
  intro Z _ j hj
  let v := j ∘ f
  have hv : Continuous v := hj.comp hf
  obtain ⟨d, hc, hz, _, _, hd⟩ := hext (fun a b => dist (v a) (v b))
    ((hv.comp continuous_fst).dist (hv.comp continuous_snd)) (fun _ => dist_self _)
    (fun _ _ => dist_comm _ _) (fun _ _ _ => dist_triangle _ _ _)
  rw [map_map, cauchy_map_iff]
  refine ⟨inferInstance, ?_⟩
  have hp : Tendsto e l (𝓝 p) := tendsto_comap
  have ht := (hc.tendsto (p, p)).comp
    ((hp.comp (tendsto_fst (g := l))).prodMk_nhds (hp.comp (tendsto_snd (f := l))))
  intro V hV
  obtain ⟨ε, hε, hs⟩ := Metric.mem_uniformity_dist.mp hV
  change Tendsto (fun q : G × G => d (e q.1) (e q.2)) (l ×ˢ l) (𝓝 (d p p)) at ht
  simp only [hz, hd] at ht
  rw [mem_map]
  exact mem_of_superset (mem_map.mp (ht (gt_mem_nhds hε))) (fun _ h => hs h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3567
