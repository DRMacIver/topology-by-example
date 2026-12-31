/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Tactic

/-!
# Closed product embeddings and ultrafilter limits

If a sequence in a group has a free ultrafilter limit outside the group
but differences with all other free limits lie in the group, then the
group cannot embed as a closed subgroup of any product of countably
compact groups.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UltraWords


variable {G K : Type} [Group G] [TopologicalSpace G]
    [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

theorem one_coord {H : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [CountablyCompactSpace H]
    (j : G →* K) (hj : IsEmbedding j) (s : ℕ → G) (p : Ultrafilter ℕ)
    (k : K) (hk : Tendsto (j ∘ s) p (𝓝 k))
    (hlim : ∀ q : Ultrafilter ℕ, (q : Filter ℕ) ≤ atTop →
      ∃ y, Tendsto (j ∘ s) q (𝓝 y) ∧ k * y⁻¹ ∈ range j)
    (φ : G →* H) (hφ : Continuous φ) :
    ∃ a : H, Tendsto (φ ∘ s) p (𝓝 a) := by
  obtain ⟨a, _, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (φ ∘ s) (by simp)
  obtain ⟨q, hq, hqa⟩ := mapClusterPt_iff_ultrafilter.mp ha
  obtain ⟨y, hy, t, ht⟩ := hlim q hq
  let w : ℕ × ℕ → G := fun v => s v.1 * (s v.2)⁻¹
  let L := (p : Filter ℕ) ×ˢ (q : Filter ℕ)
  have hw : Tendsto w L (𝓝 t) := by
    apply hj.tendsto_nhds_iff.mpr
    simpa only [w, Function.comp_def, map_mul, map_inv, ht] using
      (hk.comp (tendsto_fst (g := (q : Filter ℕ)))).mul
        (hy.comp (tendsto_snd (f := (p : Filter ℕ)))).inv
  have h : Tendsto ((φ ∘ s) ∘ Prod.fst) L (𝓝 (φ t * a)) := by
    simpa only [w, Function.comp_def, map_mul, map_inv, inv_mul_cancel_right,
      mul_assoc, inv_mul_cancel, mul_one] using
      ((hφ.tendsto _).comp hw).mul (hqa.comp (tendsto_snd (f := (p : Filter ℕ))))
  refine ⟨φ t * a, ?_⟩
  rw [Tendsto, ← map_map, show L = _ from rfl, map_fst_prod] at h
  exact h

/-- The free limits of a sequence cannot form one omitted coset in any
ambient Hausdorff group if a closed product embedding exists. -/
public theorem obstruction [T2Space K]
    (j : G →* K) (hj : IsEmbedding j) (s : ℕ → G) (p : Ultrafilter ℕ)
    (k : K) (hk : Tendsto (j ∘ s) p (𝓝 k)) (hout : k ∉ range j)
    (hlim : ∀ q : Ultrafilter ℕ, (q : Filter ℕ) ≤ atTop →
      ∃ y, Tendsto (j ∘ s) q (𝓝 y) ∧ k * y⁻¹ ∈ range j)
    {ι : Type} (H : ι → Type) [∀ i, Group (H i)] [∀ i, TopologicalSpace (H i)]
    (φ : G →* (∀ i, H i))
    (hH : ∀ i, IsTopologicalGroup (H i) ∧ T2Space (H i) ∧ CountablyCompactSpace (H i))
    (hφ : IsClosedEmbedding φ) : False := by
  have he (i) : ∃ a : H i, Tendsto (fun n => φ (s n) i) p (𝓝 a) := by
    have := (hH i).1
    have := (hH i).2.2
    exact one_coord j hj s p k hk hlim ((Pi.evalMonoidHom H i).comp φ)
      ((continuous_apply _).comp hφ.continuous)
  choose z hz using he
  have hz' : Tendsto (φ ∘ s) p (𝓝 z) := tendsto_pi_nhds.mpr hz
  obtain ⟨t, rfl⟩ := hφ.isClosed_range.mem_of_tendsto hz'
    (Eventually.of_forall fun _ => mem_range_self _)
  have hs : Tendsto s p (𝓝 t) := hφ.tendsto_nhds_iff.mpr hz'
  exact hout ⟨t, tendsto_nhds_unique ((hj.continuous.tendsto _).comp hs) hk⟩

/-- Every subgroup of a compact topological group is precompact. -/
public theorem precompact [CompactSpace K] (S : Subgroup K) : IsPrecompactGroup S := by
  classical
  refine ⟨inferInstance, fun U hu hU => ?_⟩
  obtain ⟨W, hw, hwu⟩ := isOpen_induced_iff.mp hu
  have hW : 1 ∈ W := by
    rw [← hwu] at hU
    exact hU
  have aux (z : K) : ∃ V : Set K, IsOpen V ∧ z ∈ V ∧
      ∀ x ∈ V, ∀ y ∈ V, x⁻¹ * y ∈ W := by
    have h : {p : K × K | p.1⁻¹ * p.2 ∈ W} ∈ 𝓝 (z,z) :=
      ((continuous_fst.inv.mul continuous_snd).tendsto _)
        (hw.mem_nhds (by simpa using hW))
    rw [nhds_prod_eq] at h
    obtain ⟨A, ha, B, hb, hsub⟩ := Filter.mem_prod_iff.mp h
    obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp (inter_mem ha hb)
    exact ⟨V, ho, hz, fun x hx y hy => hsub (a := (x,y)) ⟨(hv hx).1, (hv hy).2⟩⟩
  choose V ho hz hs using aux
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun z _ => mem_iUnion.mpr ⟨z, hz z⟩)
  have ha (z : K) : ∃ x : S, (∃ y : S, y.val ∈ V z) → x.val ∈ V z := by
    by_cases h : ∃ y : S, y.val ∈ V z
    · exact ⟨_, fun _ => h.choose_spec⟩
    exact ⟨1, fun h' => (h h').elim⟩
  choose a ha using ha
  refine ⟨F.image a, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hf (mem_univ x.val))
  refine mem_iUnion₂.mpr ⟨a z, Finset.mem_image_of_mem _ hz, (a z)⁻¹ * x, ?_,
    mul_inv_cancel_left _ _⟩
  rw [← hwu]
  exact hs z _ (ha z ⟨x, hx⟩) _ hx

/-- If all null sequences are eventually trivial, the group is
sequentially closed in every Hausdorff topological group. -/
public theorem complete [IsTopologicalGroup G] [T2Space G]
    (hn : ∀ s : ℕ → G, Tendsto s atTop (𝓝 1) → ∀ᶠ n in atTop, s n = 1) :
    ArhangelskiiTkachenkoGroups2.IsSeqCompleteGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H j t φ ht h₂ he s y hs
  have stable : ∃ b, ∀ n ≥ b, s n = s b := by
    by_contra! h
    choose m hm hd using h
    have hm' : Tendsto m atTop atTop := tendsto_atTop_mono hm tendsto_id
    have hw : Tendsto (fun n => s (m n) * (s n)⁻¹) atTop (𝓝 1) := by
      apply he.tendsto_nhds_iff.mpr
      simpa only [Function.comp_def, map_mul, map_inv, map_one, mul_inv_cancel] using
        (hs.comp hm').mul hs.inv
    obtain ⟨n, heq⟩ := (hn _ hw).exists
    exact hd n (mul_inv_eq_one.mp heq)
  obtain ⟨b, hb⟩ := stable
  exact ⟨s b, tendsto_nhds_unique (tendsto_nhds_of_eventually_eq
    (eventually_atTop.mpr ⟨b, fun n h => congrArg φ (hb n h)⟩)) hs⟩

end TopologyByExample.OpenProblems.Resolved.UltraWords
