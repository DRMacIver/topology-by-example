/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Light maps and finite families of graphs

Let `g` be a map between compact metrizable spaces whose fibres contain no nondegenerate connected
sets, and let `e` be a map from the domain to a normed space. For each `ε > 0` there is a map `h`
which is `ε`-close to `e` such that the pair `(g, h)` takes its values in a finite union of graphs
of maps on the range of `g`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LightMaps

variable {Z Y E : Type} [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z]
  [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] [NormedAddCommGroup E]

/-- A finite colouring of a fibre. -/
theorem exists_colouring {G : Type} [TopologicalSpace G] [CompactSpace G] [T2Space G]
    [TotallyDisconnectedSpace G] {e : G → E} (he : Continuous e) {ε : ℝ} (hε : 0 < ε) :
    ∃ (N : ℕ) (k : G → Fin N) (c : Fin N → E), Continuous k ∧ ∀ z, ‖c (k z) - e z‖ < ε := by
  classical
  have h1 : ∀ x : G, ∃ W : Set G, IsClopen W ∧ x ∈ W ∧ ∀ z ∈ W, ‖e x - e z‖ < ε := fun x ↦ by
    have h2 : IsOpen {z | ‖e x - e z‖ < ε} := isOpen_lt (by fun_prop) continuous_const
    obtain ⟨W, hW, hxW, hWs⟩ := exists_isClopen_mem_of_isOpen h2 (x := x) (by simpa using hε)
    exact ⟨W, hW, hxW, fun z hz ↦ hWs hz⟩
  choose W hW hxW hWe using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W (fun x ↦ (hW x).isOpen)
    fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  let K : G → t → Bool := fun z x ↦ decide (z ∈ W x)
  have hK : Continuous K := continuous_pi fun x ↦ (continuous_discrete_rng.2 fun b ↦ by
    cases b
    · convert (hW x).compl.isOpen using 1
      ext z
      simp [K]
    · convert (hW x).isOpen using 1
      ext z
      simp [K])
  let c : (t → Bool) → E := fun δ ↦ if h : ∃ x, δ x = true then e h.choose else 0
  let q := Fintype.equivFin (t → Bool)
  refine ⟨_, q ∘ K, c ∘ q.symm, continuous_of_discreteTopology.comp hK, fun z ↦ ?_⟩
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (ht (mem_univ z))
  have h3 : ∃ x, K z x = true := ⟨⟨x, hx⟩, decide_eq_true hzx⟩
  have h4 : (c ∘ q.symm) ((q ∘ K) z) = e h3.choose := by
    change c (q.symm (q (K z))) = _
    rw [Equiv.symm_apply_apply]
    exact dite_eq_left h3
  rw [h4]
  exact hWe _ z (of_decide_eq_true h3.choose_spec)

omit [CompactSpace Y] in
/-- Near a fibre the map to the normed space is close to a locally constant map. -/
theorem exists_local {g : Z → Y} (hg : Continuous g)
    (hl : ∀ T : Set Z, IsPreconnected T → (∀ a ∈ T, ∀ b ∈ T, g a = g b) → T.Subsingleton)
    {e : Z → E} (he : Continuous e) {ε : ℝ} (hε : 0 < ε) (y : Y) :
    ∃ (V : Set Y) (β : Z → E), IsOpen V ∧ y ∈ V ∧ (range β).Finite ∧ ContinuousOn β (g ⁻¹' V) ∧
      ∀ z ∈ g ⁻¹' V, ‖β z - e z‖ < ε := by
  classical
  let G : Set Z := g ⁻¹' {y}
  have hG : IsClosed G := isClosed_singleton.preimage hg
  have : CompactSpace G := isCompact_iff_compactSpace.1 hG.isCompact
  have : TotallyDisconnectedSpace G := ⟨fun T _ hT a ha b hb ↦ Subtype.ext
    (hl _ (hT.image _ continuous_subtypeVal.continuousOn) (by
      rintro _ ⟨a, -, rfl⟩ _ ⟨b, -, rfl⟩
      exact (a.property : g a = y).trans (b.property : g b = y).symm)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))⟩
  obtain ⟨N, k, c, hk, hkc⟩ := exists_colouring (he.comp continuous_subtypeVal : Continuous
    fun z : G ↦ e z) hε
  obtain ⟨κ, hκ⟩ := ContinuousMap.exists_restrict_eq hG
    ⟨fun z ↦ ((k z : ℕ) : ℝ), (continuous_of_discreteTopology (f := fun m : Fin N ↦
      ((m : ℕ) : ℝ))).comp hk⟩
  have hκG : ∀ z : G, κ z = (k z : ℕ) := fun z ↦ DFunLike.congr_fun hκ z
  let O : Fin N → Set Z := fun m ↦ {z | |κ z - (m : ℕ)| < 1 / 3}
  have hO : ∀ m, IsOpen (O m) := fun m ↦ isOpen_lt (by fun_prop) continuous_const
  have hOm : ∀ m m' z, z ∈ O m → z ∈ O m' → m = m' := fun m m' z h h' ↦ by
    have h1 := abs_lt.1 (show |κ z - (m : ℕ)| < 1 / 3 from h)
    have h2 := abs_lt.1 (show |κ z - (m' : ℕ)| < 1 / 3 from h')
    have h3 : ((m : ℕ) : ℝ) < (m' : ℕ) + 1 := by linarith
    have h4 : ((m' : ℕ) : ℝ) < (m : ℕ) + 1 := by linarith
    have h5 : (m : ℕ) < m' + 1 := by exact_mod_cast h3
    have h6 : (m' : ℕ) < m + 1 := by exact_mod_cast h4
    exact Fin.ext (by omega)
  let β : Z → E := fun z ↦ if h : ∃ m, z ∈ O m then c h.choose else 0
  have hβ : ∀ m, ∀ z ∈ O m, β z = c m := fun m z hz ↦ by
    have h : ∃ m, z ∈ O m := ⟨m, hz⟩
    refine (dite_eq_left h).trans (congrArg c ?_)
    exact hOm _ _ z h.choose_spec hz
  let U : Set Z := ⋃ m, O m ∩ {z | ‖c m - e z‖ < ε}
  have hU : IsOpen U := isOpen_iUnion fun m ↦ (hO m).inter
    (isOpen_lt (by fun_prop) continuous_const)
  have hGU : G ⊆ U := fun z hz ↦ mem_iUnion.2 ⟨k ⟨z, hz⟩, by
    change |κ z - _| < _
    rw [hκG ⟨z, hz⟩]
    norm_num, hkc ⟨z, hz⟩⟩
  have hVU : g ⁻¹' (g '' Uᶜ)ᶜ ⊆ U := fun z hz ↦ not_not.1 fun h ↦ hz ⟨z, h, rfl⟩
  refine ⟨(g '' Uᶜ)ᶜ, β, (hg.isClosedMap _ hU.isClosed_compl).isOpen_compl, ?_, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, h⟩
    exact hz (hGU h)
  · refine ((finite_range c).insert 0).subset ?_
    rintro _ ⟨z, rfl⟩
    by_cases h : ∃ m, z ∈ O m
    · exact Or.inr ⟨h.choose, (show β z = c h.choose from dite_eq_left h).symm⟩
    · exact Or.inl (dite_eq_right h)
  · refine ContinuousOn.mono (fun z hz ↦ ?_) hVU
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    refine ((continuousAt_const (y := c m)).congr ?_).continuousWithinAt
    filter_upwards [(hO m).mem_nhds hm.1] with w hw using (hβ m w hw).symm
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hVU hz)
    rw [hβ m z hm.1]
    exact hm.2

/-- A light map and a map to a normed space are close to a map to a finite union of graphs. -/
public theorem exists_graphs [NormedSpace ℝ E] {g : Z → Y} (hg : Continuous g)
    (hl : ∀ T : Set Z, IsPreconnected T → (∀ a ∈ T, ∀ b ∈ T, g a = g b) → T.Subsingleton)
    {e : Z → E} (he : Continuous e) {ε : ℝ} (hε : 0 < ε) :
    ∃ (J : Type) (v : J → Y → E) (h : Z → E), Finite J ∧ (∀ a, Continuous (v a)) ∧ Continuous h ∧
      (∀ z, ‖h z - e z‖ ≤ ε) ∧ ∀ z, ∃ a, h z = v a (g z) := by
  classical
  choose V β hV hyV hβf hβ hβe using exists_local hg hl he hε
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hV fun y _ ↦ mem_iUnion.2 ⟨y, hyV y⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ (fun i : t ↦ V i)
    (fun i ↦ hV i) fun y hy ↦ by
      obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht hy)
      exact mem_iUnion.2 ⟨⟨x, hx⟩, hyx⟩
  have hsum : ∀ y, ∑ i, ρ i y = 1 := fun y ↦ by
    rw [← finsum_eq_sum_of_fintype]
    exact ρ.sum_eq_one (mem_univ y)
  have := fun i : t ↦ (hβf i).to_subtype
  refine ⟨∀ i : t, range (β i), fun a y ↦ ∑ i, ρ i y • (a i : E), fun z ↦ ∑ i, ρ i (g z) • β i z,
    inferInstance, fun a ↦ ?_, ?_, fun z ↦ ?_, fun z ↦ ⟨fun i ↦ ⟨β i z, z, rfl⟩, rfl⟩⟩
  · exact continuous_finsetSum _ fun i _ ↦ (ρ i).continuous.smul continuous_const
  · refine continuous_finsetSum _ fun i _ ↦ continuous_iff_continuousAt.2 fun z ↦ ?_
    by_cases hz : g z ∈ V i
    · exact ((ρ i).continuous.comp hg).continuousAt.smul
        ((hβ i).continuousAt (((hV i).preimage hg).mem_nhds hz))
    · have h1 : (g ⁻¹' tsupport (ρ i))ᶜ ∈ 𝓝 z :=
        ((isClosed_tsupport _).preimage hg).isOpen_compl.mem_nhds fun h ↦ hz (hρ i h)
      refine (continuousAt_const (y := (0 : E))).congr ?_
      filter_upwards [h1] with w hw
      rw [image_eq_zero_of_notMem_tsupport hw, zero_smul]
  · have h1 : ∑ i, ρ i (g z) • β i z - e z = ∑ i, ρ i (g z) • (β i z - e z) := by
      simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, hsum, one_smul]
    rw [h1]
    calc ‖∑ i, ρ i (g z) • (β i z - e z)‖ ≤ ∑ i, ρ i (g z) * ε := by
          refine norm_sum_le_of_le _ fun i _ ↦ ?_
          rw [norm_smul, Real.norm_of_nonneg (ρ.nonneg i _)]
          by_cases hz : g z ∈ V i
          · exact mul_le_mul_of_nonneg_left (hβe i z hz).le (ρ.nonneg i _)
          · rw [image_eq_zero_of_notMem_tsupport fun h ↦ hz (hρ i h), zero_mul, zero_mul]
      _ = ε := by rw [← Finset.sum_mul, hsum, one_mul]

end TopologyByExample.OpenProblems.Resolved.LightMaps
