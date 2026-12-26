/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.LightMaps
import TopologyByExample.OpenProblems.Resolved.CountableSum
import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# Light maps and absolute extensors

Let `g` be a map between compact metrizable spaces whose fibres contain no nondegenerate connected
sets. A neighbourhood extensor which is an absolute extensor for the range is an absolute extensor
for the domain. A map from a closed subset is homotopic to one which factors through a map to a
finite union of copies of the range, and the countable closed sum theorem applies to that union.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LightMaps

open QagtPartQ1 NbhdExtensor

variable {Z Y P : Type} [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z]
  [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] [TopologicalSpace P]

/-- A finite union of graphs. -/
def graphs {J E : Type} (v : J → Y → E) : Set (Y × E) := ⋃ a, range fun y ↦ (y, v a y)

omit [MetrizableSpace Y] in
theorem isCompact_graphs {J E : Type} [Finite J] [TopologicalSpace E] {v : J → Y → E}
    (hv : ∀ a, Continuous (v a)) : IsCompact (graphs v) :=
  isCompact_iUnion fun a ↦ isCompact_range (continuous_id.prodMk (hv a))

theorem isAbsExtensor_graphs {J E : Type} [Finite J] [Nonempty J] [TopologicalSpace E]
    [MetrizableSpace E] [Nonempty P] (hP : NbhdExt P) (hY : IsAbsExtensor Y P) {v : J → Y → E}
    (hv : ∀ a, Continuous (v a)) : IsAbsExtensor (graphs v) P := by
  have := isCompact_iff_compactSpace.1 (isCompact_graphs hv)
  obtain ⟨n, hn⟩ := exists_surjective_nat J
  have hA : ∀ i, IsClosed {p : graphs v | p.val.2 = v (n i) p.val.1} := fun i ↦
    isClosed_eq (by fun_prop) ((hv _).comp (by fun_prop))
  refine CountableSum.isAbsExtensor_of_iUnion hP (A := fun i ↦ {p | p.val.2 = v (n i) p.val.1})
    hA (fun i ↦ ?_) ?_
  · have := isCompact_iff_compactSpace.1 (hA i).isCompact
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (Continuous.isClosedEmbedding
      (f := fun p : {p : graphs v | p.val.2 = v (n i) p.val.1} ↦ p.val.val.1) (by fun_prop)
      fun p q h ↦ ?_) hY
    refine Subtype.ext (Subtype.ext (Prod.ext h ?_))
    exact (p.property : _ = _).trans ((congrArg (v (n i)) h).trans (q.property : _ = _).symm)
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨a, y, h⟩ := mem_iUnion.1 p.property
    obtain ⟨i, rfl⟩ := hn a
    exact mem_iUnion.2 ⟨i, by rw [mem_ofPred_eq, ← h]⟩

/-- Light maps of compact metrizable spaces do not raise the extension dimension. -/
public theorem isAbsExtensor_of_light [Nonempty P] (hP : NbhdExt P) (hY : IsAbsExtensor Y P)
    {g : Z → Y} (hg : Continuous g)
    (hl : ∀ T : Set Z, IsPreconnected T → (∀ a ∈ T, ∀ b ∈ T, g a = g b) → T.Subsingleton) :
    IsAbsExtensor Z P := by
  classical
  intro C hC f hf
  rcases isEmpty_or_nonempty Z with hZ | ⟨⟨z₀⟩⟩
  · exact ⟨isEmptyElim, continuous_of_const isEmptyElim, fun x ↦ isEmptyElim x.val⟩
  have : Nonempty Z := ⟨z₀⟩
  let _ := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := exists_embedding_l_infty Z
  let j : Z → Y × BoundedContinuousFunction ℕ ℝ := fun z ↦ (g z, e z)
  have hj : Continuous j := hg.prodMk he.continuous
  have hji : Function.Injective j := fun a b h ↦ he.injective (congrArg Prod.snd h)
  have hje : IsClosedEmbedding j := hj.isClosedEmbedding hji
  let φ : Z → P := fun z ↦ if hz : z ∈ C then f ⟨z, hz⟩ else Classical.arbitrary P
  have hφ : ∀ z : C, φ z = f z := fun z ↦ dite_eq_left z.property
  have hφC : ContinuousOn φ C := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ
  have h1 : ContinuousOn (φ ∘ Function.invFun j) (j '' C) := by
    refine hφC.comp ?_ ?_
    · rw [continuousOn_iff_continuous_domRestrict]
      refine hje.isEmbedding.continuous_iff.2 (continuous_subtypeVal.congr fun p ↦ ?_)
      obtain ⟨z, -, hz⟩ := p.property
      exact (Function.invFun_eq ⟨z, hz⟩).symm
    · rintro _ ⟨z, hz, rfl⟩
      rwa [Function.leftInverse_invFun hji]
  obtain ⟨O, ψ, hO, hCO, hψ, hψφ⟩ := hP _ _ _ (hje.isClosedMap _ hC) h1
  have hψj : ∀ z ∈ C, ψ (j z) = φ z := fun z hz ↦ (hψφ (mem_image_of_mem _ hz)).trans
    (congrArg φ (Function.leftInverse_invFun hji z))
  obtain ⟨δ, hδ, hδO⟩ := (hC.isCompact.image hj).exists_thickening_subset_open hO hCO
  obtain ⟨J, v, h, _, hv, hh, hhe, hhv⟩ := exists_graphs hg hl he.continuous (half_pos hδ)
  have : Nonempty J := ⟨(hhv z₀).choose⟩
  let k : Z → graphs v := fun z ↦ ⟨(g z, h z), mem_iUnion.2 ⟨(hhv z).choose, g z,
    Prod.ext rfl (hhv z).choose_spec.symm⟩⟩
  have hk : Continuous k := (hg.prodMk hh).subtype_mk _
  -- the segments from `e z` to `h z`
  let s : Z × I → Y × BoundedContinuousFunction ℕ ℝ := fun p ↦
    (g p.1, e p.1 + (p.2 : ℝ) • (h p.1 - e p.1))
  have hs : Continuous s := by
    have := he.continuous
    fun_prop
  have hsO : ∀ z ∈ C, ∀ t, s (z, t) ∈ O := fun z hz t ↦ hδO <| by
    refine Metric.mem_thickening_iff.2 ⟨j z, mem_image_of_mem _ hz, ?_⟩
    refine lt_of_le_of_lt ?_ (half_lt_self hδ)
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, dist_eq_norm, add_sub_cancel_left,
      norm_smul, Real.norm_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans (hhe z)
  have hs1 : ∀ z, s (z, 1) = (k z).val := fun z ↦ by simp [s, k]
  have hs0 : ∀ z, s (z, 0) = j z := fun z ↦ by simp [s, j]
  have hkO : ∀ q : k '' C, q.val.val ∈ O := by
    rintro ⟨_, z, hz, rfl⟩
    rw [← hs1]
    exact hsO z hz 1
  have := isCompact_iff_compactSpace.1 (isCompact_graphs hv)
  obtain ⟨Φ, hΦ, hΦψ⟩ := isAbsExtensor_graphs hP hY hv (k '' C) (hk.isClosedMap _ hC)
    (fun q ↦ ψ q.val.val) (hψ.comp_continuous (by fun_prop) hkO)
  obtain ⟨G, hG, hGφ⟩ := JoinRaise.exists_extension_of_homotopy hP hC (H := ψ ∘ s)
    (hψ.comp hs.continuousOn fun p hp ↦ hsO p.1 hp.1 p.2) (hΦ.comp hk) fun z hz ↦ by
      change ψ (s (z, 1)) = Φ (k z)
      rw [hs1]
      exact (hΦψ ⟨k z, mem_image_of_mem _ hz⟩).symm
  refine ⟨G, hG, fun z ↦ (hGφ z z.property).trans ?_⟩
  change ψ (s (z.val, 0)) = _
  rw [hs0, hψj z z.property, hφ]

end TopologyByExample.OpenProblems.Resolved.LightMaps
