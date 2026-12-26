/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Topology.Algebra.Monoid
import TopologyByExample.Theorems.FreeLindelofWords
import TopologyByExample.OpenProblems.Resolved.InvariantLength
import TopologyByExample.OpenProblems.Resolved.SigmaCompactSeparation

/-!
# Zero-dimensional subgroups of countable unions of locally compact subgroups

Let a Hausdorff topological group `G` be the union of countably many locally compact subgroups
`L n`, and let `H` be a subgroup of `G` with a base of clopen sets. We show that `H` is strongly
zero-dimensional. This answers a question of Arhangel'skii and Tkachenko (*Topological Groups and
Related Structures*, Open Problem 8.8.7).

We construct a clopen set between two disjoint zero sets of `H` in countably many steps. In step
`n` we decide the points of `H ∩ L n`. There is a length function `ρ` on `G` such that every `L n`
contains a compact set `K` with all short elements of `L n`. The elements of length zero form a
σ-compact subgroup, and with `K` they generate a σ-compact subgroup `Q`. The set `L n` is covered by
cosets of `Q` that belong to a uniformly discrete family of subsets of `L n`. In each coset we use
the separation theorem for subgroups of σ-compact groups.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.LocallyCompactUnion

open InvariantLength

section Gluing

variable {X ι : Type*} [TopologicalSpace X]

/-- Union of a discrete family of zero sets. -/
private theorem exists_glue {δ : ℝ} (hδ : 0 < δ) (t p : ι → X → ℝ) (ht : ∀ c, Continuous (t c))
    (hp : ∀ c, Continuous (p c)) (ht0 : ∀ c y, 0 ≤ t c y) (hp0 : ∀ c y, 0 ≤ p c y)
    (hloc : ∀ y, ∃ V ∈ 𝓝 y, ∀ c c', ∀ z ∈ V, ∀ z' ∈ V, t c z < δ → t c' z' < δ → c = c') :
    ∃ P : X → ℝ, Continuous P ∧ (∀ y, 0 ≤ P y) ∧ ∀ y, P y = 0 ↔ ∃ c, t c y = 0 ∧ p c y = 0 := by
  let u (c : ι) (y : X) : ℝ := max 0 (1 - t c y / δ - p c y)
  have hu1 (c y) : u c y ≤ 1 := by
    have h1 := hp0 c y
    have h2 := div_nonneg (ht0 c y) hδ.le
    exact max_le zero_le_one (by linarith)
  have hut (c y) (h : u c y ≠ 0) : t c y < δ := by
    by_contra h1
    have h2 : 1 ≤ t c y / δ := (one_le_div hδ).2 (not_lt.1 h1)
    exact h (max_eq_left (by linarith [hp0 c y]))
  have hu1' (c y) : u c y = 1 ↔ t c y = 0 ∧ p c y = 0 := by
    have h1 := hp0 c y
    have h2 := div_nonneg (ht0 c y) hδ.le
    refine ⟨fun h ↦ ?_, fun ⟨h3, h4⟩ ↦ by simp [u, h3, h4]⟩
    have h3 : 1 - t c y / δ - p c y = 1 := by
      rcases max_choice 0 (1 - t c y / δ - p c y) with h4 | h4
      · exact absurd (h.symm.trans h4) one_ne_zero
      · exact h4.symm.trans h
    have h4 : t c y / δ = 0 := by linarith
    exact ⟨(div_eq_zero_iff.1 h4).resolve_right hδ.ne', by linarith⟩
  have huc (c) : Continuous (u c) :=
    continuous_const.max ((continuous_const.sub ((ht c).div_const δ)).sub (hp c))
  have hlf : LocallyFinite fun c ↦ support (u c) := fun y ↦ by
    obtain ⟨V, hV, h⟩ := hloc y
    exact ⟨V, hV, Subsingleton.finite fun c ⟨z, hz, hzV⟩ c' ⟨z', hz', hzV'⟩ ↦
      h c c' z hzV z' hzV' (hut c z hz) (hut c' z' hz')⟩
  have hsum (c y) (h : u c y ≠ 0) : ∑ᶠ c, u c y = u c y := finsum_eq_single _ _ fun c' hc' ↦ by
    by_contra h'
    obtain ⟨V, hV, h1⟩ := hloc y
    exact hc' (h1 c' c y (mem_of_mem_nhds hV) y (mem_of_mem_nhds hV) (hut c' y h') (hut c y h))
  refine ⟨fun y ↦ 1 - ∑ᶠ c, u c y, continuous_const.sub (continuous_finsum huc hlf), fun y ↦ ?_,
    fun y ↦ ⟨fun h ↦ ?_, fun ⟨c, hc⟩ ↦ ?_⟩⟩
  · by_cases h : ∃ c, u c y ≠ 0
    · obtain ⟨c, hc⟩ := h
      change 0 ≤ 1 - ∑ᶠ c, u c y
      rw [hsum c y hc]
      exact sub_nonneg.2 (hu1 c y)
    · push Not at h
      simp [h]
  · by_cases h1 : ∃ c, u c y ≠ 0
    · obtain ⟨c, hc⟩ := h1
      change 1 - ∑ᶠ c, u c y = 0 at h
      rw [hsum c y hc] at h
      exact ⟨c, (hu1' c y).1 (by linarith)⟩
    · push Not at h1
      simp [h1] at h
  · have h1 := (hu1' c y).2 hc
    change 1 - ∑ᶠ c, u c y = 0
    rw [hsum c y (by rw [h1]; exact one_ne_zero), h1, sub_self]

end Gluing

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- The distance from a subset. -/
private theorem exists_dist {μ : G → ℝ} (hμ : IsLength μ) [IsTopologicalGroup G] (A : Set G) :
    ∃ φ : G → ℝ, Continuous φ ∧ (∀ y, 0 ≤ φ y) ∧ (∀ y ∈ A, φ y = 0) ∧
      (∀ y z, φ y ≤ φ z + μ (y⁻¹ * z)) ∧ ∀ y ε, φ y < ε → ε ≤ 1 → ∃ z ∈ A, μ (y⁻¹ * z) < ε := by
  have key (φ : G → ℝ) (h : ∀ y z, φ y ≤ φ z + μ (y⁻¹ * z)) : Continuous φ := by
    refine continuous_iff_continuousAt.2 fun y ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    have h1 : Continuous fun z ↦ μ (y⁻¹ * z) := hμ.continuous.comp (continuous_const_mul _)
    filter_upwards [(isOpen_lt h1 (continuous_const (y := ε))).mem_nhds (by
      change μ (y⁻¹ * y) < ε
      rwa [inv_mul_cancel, hμ.one])] with z hz
    have h2 := h z y
    rw [hμ.comm] at h2
    change μ _ < ε at hz
    rw [Real.dist_eq]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith [h y z]⟩
  rcases A.eq_empty_or_nonempty with rfl | hA
  · have h (y z : G) : (1 : ℝ) ≤ 1 + μ (y⁻¹ * z) := by linarith [hμ.nonneg (y⁻¹ * z)]
    exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, fun _ h ↦ h.elim, h,
      fun y ε h h' ↦ (not_lt.2 h' h).elim⟩
  · have := hA.to_subtype
    have hb (y : G) : BddBelow (range fun z : A ↦ μ (y⁻¹ * z)) :=
      ⟨0, forall_mem_range.2 fun z ↦ hμ.nonneg _⟩
    have h (y z : G) : ⨅ w : A, μ (y⁻¹ * w) ≤ (⨅ w : A, μ (z⁻¹ * w)) + μ (y⁻¹ * z) := by
      rw [← sub_le_iff_le_add]
      refine le_ciInf fun w ↦ ?_
      have h1 := ciInf_le (hb y) w
      have h2 := hμ.triangle y z w
      linarith
    refine ⟨fun y ↦ ⨅ w : A, μ (y⁻¹ * w), key _ h, fun y ↦ Real.iInf_nonneg fun w ↦ hμ.nonneg _,
      fun y hy ↦ le_antisymm ?_ (Real.iInf_nonneg fun w ↦ hμ.nonneg _), h, fun y ε hlt _ ↦ ?_⟩
    · refine (ciInf_le (hb y) ⟨y, hy⟩).trans_eq ?_
      change μ (y⁻¹ * y) = 0
      rw [inv_mul_cancel, hμ.one]
    · obtain ⟨z, hz⟩ := exists_lt_of_ciInf_lt hlt
      exact ⟨z.val, z.property, hz⟩

variable [IsTopologicalGroup G]

/-- The subgroup generated by a σ-compact set is σ-compact. -/
private theorem isSigmaCompact_closure {A : Set G} (hA : IsSigmaCompact A) :
    IsSigmaCompact (Subgroup.closure A : Set G) := by
  let ι (a : A) : Subgroup.closure A := ⟨a, Subgroup.subset_closure a.property⟩
  have h1 : range ι = ((↑) : Subgroup.closure A → G) ⁻¹' A := by
    ext g
    exact ⟨by rintro ⟨a, rfl⟩; exact a.property, fun hg ↦ ⟨⟨g, hg⟩, rfl⟩⟩
  refine isSigmaCompact_iff_sigmaCompactSpace.2
    (MarkovFree.sigmaCompact_of_sigmaCompact (ι := ι) ?_ (by fun_prop)
      (isSigmaCompact_iff_sigmaCompactSpace.1 hA))
  rw [h1]
  exact Subgroup.closure_closure_coe_preimage

section Extension

variable {H : Subgroup G}

open Classical in
/-- Extension of a function by zero. -/
private noncomputable def ext (g : H → ℝ) (y : G) : ℝ := if h : y ∈ H then g ⟨y, h⟩ else 0

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem ext_apply (g : H → ℝ) {y : G} (hy : y ∈ H) : ext g y = g ⟨y, hy⟩ := dite_eq_left hy

omit [IsTopologicalGroup G] in
private theorem continuousOn_ext {g : H → ℝ} (hg : Continuous g) : ContinuousOn (ext g) H := by
  rw [continuousOn_iff_continuous_domRestrict]
  exact hg.congr fun y ↦ (ext_apply g y.property).symm

omit [IsTopologicalGroup G] in
/-- Clopen neighbourhoods of the identity give characteristic functions. -/
private theorem exists_char (hH : SmallInductiveDimLe 0 H) (S : Subgroup G) (hS : S ≤ H) :
    ∀ U ∈ 𝓝 (1 : G), ∃ χ : G → ℝ, ContinuousOn χ S ∧ χ 1 = 1 ∧
      ∀ g ∈ S, (χ g = 0 ∨ χ g = 1) ∧ (χ g = 1 → g ∈ U) := by
  classical
  intro U hU
  obtain ⟨V, hV, h1, hVU, hVf⟩ := hH 1 (Subtype.val ⁻¹' interior U)
    (isOpen_interior.preimage continuous_subtypeVal) (mem_interior_iff_mem_nhds.2 hU)
  have hc : Continuous fun h : H ↦ if h ∈ V then (1 : ℝ) else 0 :=
    continuous_if (by simp [hVf]) continuous_const.continuousOn continuous_const.continuousOn
  refine ⟨ext fun h ↦ if h ∈ V then 1 else 0, (continuousOn_ext hc).mono hS, ?_, fun g hg ↦ ?_⟩
  · rw [ext_apply _ H.one_mem]
    exact ite_eq_left h1
  · rw [ext_apply _ (hS hg)]
    by_cases h : (⟨g, hS hg⟩ : H) ∈ V
    · rw [ite_eq_left h]
      exact ⟨.inr rfl, fun _ ↦ interior_subset (hVU h)⟩
    · rw [ite_eq_right h]
      exact ⟨.inl rfl, fun h ↦ (zero_ne_one h).elim⟩

/-- Separation of the values of a function in one coset of a σ-compact subgroup. -/
private theorem exists_coset (hH : SmallInductiveDimLe 0 H) {Q : Subgroup G}
    (hQ : IsSigmaCompact (Q : Set G)) (x : G) {g : H → ℝ} (hg : Continuous g) {a b : ℝ}
    (hab : a < b) : ∃ p q : G → ℝ, Continuous p ∧ Continuous q ∧ (∀ y, 0 ≤ p y) ∧
      (∀ y, 0 ≤ q y) ∧ ∀ y : H, x⁻¹ * y ∈ Q → (p y = 0 ∨ q y = 0) ∧ (p y = 0 → g y < b) ∧
        (q y = 0 → a < g y) ∧ ¬(p y = 0 ∧ q y = 0) := by
  by_cases hx : ∃ h : H, x⁻¹ * h ∈ Q
  swap
  · exact ⟨fun _ ↦ 1, fun _ ↦ 1, continuous_const, continuous_const, fun _ ↦ zero_le_one,
      fun _ ↦ zero_le_one, fun y hy ↦ (hx ⟨y, hy⟩).elim⟩
  obtain ⟨h, hh⟩ := hx
  have hf : ContinuousOn (fun s ↦ ext g (h * s)) (H ⊓ Q : Subgroup G) :=
    (continuousOn_ext hg).comp (continuous_const_mul h.val).continuousOn
      fun s hs ↦ H.mul_mem h.property hs.1
  obtain ⟨μ, hμ, P, hP, hPg⟩ := exists_separation hQ inf_le_right (exists_char hH _ inf_le_left)
    hf hab
  obtain ⟨φ, hφ, hφ0, hφP, -, hφ1⟩ := exists_dist hμ (P ∩ (H ⊓ Q : Subgroup G))
  obtain ⟨ψ, hψ, hψ0, hψP, -, hψ1⟩ := exists_dist hμ (Pᶜ ∩ (H ⊓ Q : Subgroup G))
  refine ⟨fun y ↦ φ (h.val⁻¹ * y), fun y ↦ ψ (h.val⁻¹ * y), hφ.comp (continuous_const_mul _),
    hψ.comp (continuous_const_mul _), fun y ↦ hφ0 _, fun y ↦ hψ0 _, fun y hy ↦ ?_⟩
  have hyS : h.val⁻¹ * y ∈ H ⊓ Q := by
    refine ⟨H.mul_mem (H.inv_mem h.property) y.property, ?_⟩
    have h1 := Q.mul_mem (Q.inv_mem hh) hy
    rwa [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] at h1
  have hgy : ext g (h * (h.val⁻¹ * y)) = g y := by
    rw [mul_inv_cancel_left, ext_apply g y.property]
  have h2 := hPg _ hyS
  rw [hgy] at h2
  obtain ⟨δ, hδ, h3⟩ := hP _ hyS
  have hφ2 : φ (h.val⁻¹ * y) = 0 ↔ h.val⁻¹ * y ∈ P := by
    refine ⟨fun h4 ↦ ?_, fun h4 ↦ hφP _ ⟨h4, hyS⟩⟩
    obtain ⟨z, ⟨hz, hzS⟩, hlt⟩ := hφ1 (h.val⁻¹ * y) (min δ 1) (h4 ▸ lt_min hδ one_pos)
      (min_le_right _ _)
    exact (h3 z hzS (hlt.trans_le (min_le_left _ _))).1 hz
  have hψ2 : ψ (h.val⁻¹ * y) = 0 ↔ h.val⁻¹ * y ∉ P := by
    refine ⟨fun h4 ↦ ?_, fun h4 ↦ hψP _ ⟨h4, hyS⟩⟩
    obtain ⟨z, ⟨hz, hzS⟩, hlt⟩ := hψ1 (h.val⁻¹ * y) (min δ 1) (h4 ▸ lt_min hδ one_pos)
      (min_le_right _ _)
    exact fun h5 ↦ hz ((h3 z hzS (hlt.trans_le (min_le_left _ _))).2 h5)
  dsimp only
  rw [hφ2, hψ2]
  exact ⟨em _, h2.1, h2.2, fun h4 ↦ h4.2 h4.1⟩

end Extension

/-- Separation of the values of a function in one locally compact subgroup. -/
private theorem exists_layer {H L : Subgroup G} (hH : SmallInductiveDimLe 0 H) {ρ : G → ℝ}
    (hρ : IsLength ρ) (hker : IsSigmaCompact (hρ.ker : Set G)) {K : Set G} (hK : IsCompact K)
    (hKL : K ⊆ L) {δ : ℝ} (hδ : 0 < δ) (hδK : ∀ g ∈ L, ρ g < δ → g ∈ K) {g : H → ℝ}
    (hg : Continuous g) {a b : ℝ} (hab : a < b) :
    ∃ p q : G → ℝ, Continuous p ∧ Continuous q ∧ (∀ y, 0 ≤ p y) ∧ (∀ y, 0 ≤ q y) ∧
      ∀ y : H, (y.val ∈ L → p y = 0 ∨ q y = 0) ∧ (p y = 0 → g y < b) ∧ (q y = 0 → a < g y) ∧
        ¬(p y = 0 ∧ q y = 0) := by
  wlog hδ1 : δ ≤ 1 generalizing δ
  · exact this one_pos (fun g hg h ↦ hδK g hg (h.trans (not_le.1 hδ1))) le_rfl
  let O := Subgroup.closure K
  have hOL : O ≤ L := (Subgroup.closure_le L).2 hKL
  have hKO : K ⊆ O := Subgroup.subset_closure
  let Q := Subgroup.closure (K ∪ hρ.ker)
  have hQ : IsSigmaCompact (Q : Set G) := isSigmaCompact_closure (by
    have h1 := isSigmaCompact_iUnion (fun b : Bool ↦ cond b K (hρ.ker : Set G))
      (by rintro (_ | _); exacts [hker, hK.isSigmaCompact])
    rwa [← union_eq_iUnion] at h1)
  have hOQ : O ≤ Q := Subgroup.closure_mono subset_union_left
  have hNQ : hρ.ker ≤ Q := fun n hn ↦ Subgroup.subset_closure (.inr hn)
  let ι := L ⧸ O.subgroupOf L
  let x (c : ι) : L := c.out
  have hx (c : ι) (l : L) : (x c).val⁻¹ * l ∈ O ↔ c = l := by
    rw [← QuotientGroup.out_eq' c, QuotientGroup.eq]
    simp [x, Subgroup.mem_subgroupOf]
  choose t ht ht0 htO htri ht1 using fun c : ι ↦ exists_dist hρ {l | l ∈ L ∧ (x c).val⁻¹ * l ∈ O}
  choose p q hp hq hp0 hq0 hpq using fun c : ι ↦ exists_coset hH hQ (x c).val hg hab
  have hmem (c : ι) (y : G) (hy : t c y = 0) : (x c).val⁻¹ * y ∈ Q := by
    obtain ⟨l₀, ⟨hl₀, hxl₀⟩, hlt⟩ := ht1 c y (δ / 2) (by rw [hy]; exact half_pos hδ) (by linarith)
    have hcont : Continuous fun k ↦ ρ (y⁻¹ * (l₀ * k)) := hρ.continuous.comp (by fun_prop)
    have happ (ε : ℝ) (hε : 0 < ε) (hε' : ε ≤ δ / 2) : ∃ k ∈ K, ρ (y⁻¹ * (l₀ * k)) < ε := by
      obtain ⟨l, ⟨hl, hxl⟩, hlt'⟩ := ht1 c y ε (by rwa [hy]) (by linarith)
      refine ⟨l₀⁻¹ * l, hδK _ (L.mul_mem (L.inv_mem hl₀) hl) ?_, by rwa [mul_inv_cancel_left]⟩
      have h1 := hρ.triangle l₀ y l
      rw [hρ.comm l₀ y] at h1
      linarith
    obtain ⟨k₀, hk₀, -⟩ := happ (δ / 2) (half_pos hδ) le_rfl
    obtain ⟨k, hk, hmin⟩ := hK.exists_isMinOn ⟨k₀, hk₀⟩ hcont.continuousOn
    have hzero : ρ (y⁻¹ * (l₀ * k)) = 0 := by
      by_contra h0
      have h1 := (hρ.nonneg _).lt_of_ne' h0
      obtain ⟨k', hk', hlt'⟩ := happ (min (ρ (y⁻¹ * (l₀ * k))) (δ / 2)) (lt_min h1 (half_pos hδ))
        (min_le_right _ _)
      exact absurd (hmin hk') (not_le.2 (hlt'.trans_le (min_le_left _ _)))
    have h2 := Q.mul_mem (Q.mul_mem (hOQ hxl₀) (hOQ (hKO hk)))
      (Q.inv_mem (hNQ (hρ.mem_ker.2 hzero)))
    convert! h2 using 1
    group
  have hloc (y : G) : ∃ V ∈ 𝓝 y, ∀ c c', ∀ z ∈ V, ∀ z' ∈ V, t c z < δ / 4 → t c' z' < δ / 4 →
      c = c' := by
    have h1 : Continuous fun z ↦ ρ (y⁻¹ * z) := hρ.continuous.comp (continuous_const_mul _)
    refine ⟨{z | ρ (y⁻¹ * z) < δ / 4}, (isOpen_lt h1 continuous_const).mem_nhds (by
      change ρ (y⁻¹ * y) < _
      rw [inv_mul_cancel, hρ.one]
      positivity), fun c c' z hz z' hz' h2 h3 ↦ ?_⟩
    obtain ⟨l, ⟨hl, hxl⟩, h4⟩ := ht1 c z _ h2 (by linarith)
    obtain ⟨l', ⟨hl', hxl'⟩, h5⟩ := ht1 c' z' _ h3 (by linarith)
    change ρ _ < _ at hz hz'
    have h6 := hρ.triangle l z l'
    have h7 := hρ.triangle z z' l'
    have h8 := hρ.triangle z y z'
    rw [hρ.comm l z] at h6
    rw [hρ.comm z y] at h8
    have h9 := hKO (hδK _ (L.mul_mem (L.inv_mem hl) hl') (by linarith))
    have h10 := O.mul_mem hxl h9
    rw [mul_assoc, mul_inv_cancel_left] at h10
    exact ((hx c ⟨l', hl'⟩).1 h10).trans ((hx c' ⟨l', hl'⟩).1 hxl').symm
  have hδ4 : 0 < δ / 4 := by positivity
  obtain ⟨P, hP, hP0, hP1⟩ := exists_glue hδ4 t p ht hp ht0 hp0 hloc
  obtain ⟨P', hP', hP'0, hP'1⟩ := exists_glue hδ4 t q ht hq ht0 hq0 hloc
  refine ⟨P, P', hP, hP', hP0, hP'0, fun y ↦ ⟨fun hy ↦ ?_, fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · let c : ι := ((⟨y, hy⟩ : L) : ι)
    have h1 : t c y = 0 := htO c y ⟨hy, (hx c ⟨y, hy⟩).2 rfl⟩
    rw [hP1, hP'1]
    exact (hpq c y (hmem c y h1)).1.imp (fun h ↦ ⟨c, h1, h⟩) fun h ↦ ⟨c, h1, h⟩
  · obtain ⟨c, h1, h2⟩ := (hP1 y).1 h
    exact (hpq c y (hmem c y h1)).2.1 h2
  · obtain ⟨c, h1, h2⟩ := (hP'1 y).1 h
    exact (hpq c y (hmem c y h1)).2.2.1 h2
  · obtain ⟨c, h1, h2⟩ := (hP1 y).1 h.1
    obtain ⟨c', h3, h4⟩ := (hP'1 y).1 h.2
    obtain ⟨V, hV, h5⟩ := hloc y
    obtain rfl := h5 c c' y (mem_of_mem_nhds hV) y (mem_of_mem_nhds hV) (h1 ▸ hδ4) (h3 ▸ hδ4)
    exact (hpq c y (hmem c y h1)).2.2.2 ⟨h2, h4⟩

/-- Clopen sets between disjoint zero sets, from a sequence of separations in layers. -/
private theorem exists_clopen {X : Type*} [TopologicalSpace X] (F : ℕ → Set X)
    (hF : ⋃ n, F n = univ)
    (hstep : ∀ n, ∀ g : X → ℝ, Continuous g → ∃ p q : X → ℝ, Continuous p ∧ Continuous q ∧
      (∀ y, 0 ≤ p y) ∧ (∀ y, 0 ≤ q y) ∧ ∀ y, (y ∈ F n → p y = 0 ∨ q y = 0) ∧
        (p y = 0 → g y < 2 / 3) ∧ (q y = 0 → 1 / 3 < g y) ∧ ¬(p y = 0 ∧ q y = 0))
    (g : X → ℝ) (hg : Continuous g) :
    ∃ C : Set X, IsClopen C ∧ (∀ y, g y ≤ 0 → y ∈ C) ∧ ∀ y, 1 ≤ g y → y ∉ C := by
  have hnext (n : ℕ) (g : C(X, ℝ)) : ∃ g' : C(X, ℝ), ∀ y, (g y ≤ 1 / 3 → g' y = 0) ∧
      (2 / 3 ≤ g y → g' y = 1) ∧ (y ∈ F n → g' y = 0 ∨ g' y = 1) := by
    obtain ⟨p, q, hp, hq, hp0, hq0, h⟩ := hstep n g g.continuous
    let A (y : X) : ℝ := max (g y - 1 / 3) 0 * p y
    let B (y : X) : ℝ := max (2 / 3 - g y) 0 * q y
    have hA0 (y) : 0 ≤ A y := mul_nonneg (le_max_right _ _) (hp0 y)
    have hB0 (y) : 0 ≤ B y := mul_nonneg (le_max_right _ _) (hq0 y)
    have hA1 (y) (h1 : A y = 0) : g y < 2 / 3 := by
      rcases mul_eq_zero.1 h1 with h2 | h2
      · linarith [max_eq_right_iff.1 h2]
      · exact (h y).2.1 h2
    have hB1 (y) (h1 : B y = 0) : 1 / 3 < g y := by
      rcases mul_eq_zero.1 h1 with h2 | h2
      · linarith [max_eq_right_iff.1 h2]
      · exact (h y).2.2.1 h2
    have hAB (y) : A y + B y ≠ 0 := fun h0 ↦ by
      have h1 : A y = 0 := by linarith [hA0 y, hB0 y]
      have h2 : B y = 0 := by linarith [hA0 y, hB0 y]
      have h3 := hA1 y h1
      have h4 := hB1 y h2
      refine (h y).2.2.2 ⟨(mul_eq_zero.1 h1).resolve_left fun h5 ↦ ?_,
        (mul_eq_zero.1 h2).resolve_left fun h5 ↦ ?_⟩
      · linarith [max_eq_right_iff.1 h5]
      · linarith [max_eq_right_iff.1 h5]
    have hAc : Continuous A := by fun_prop
    have hBc : Continuous B := by fun_prop
    have h0 (y) (h1 : A y = 0) : A y / (A y + B y) = 0 := by rw [h1, zero_div]
    have h1 (y) (h1 : B y = 0) : A y / (A y + B y) = 1 := by
      have h2 := hAB y
      rw [h1, add_zero] at h2 ⊢
      exact div_self h2
    refine ⟨⟨fun y ↦ A y / (A y + B y), hAc.div (hAc.add hBc) hAB⟩, fun y ↦
      ⟨fun hy ↦ h0 y ?_, fun hy ↦ h1 y ?_, fun hy ↦ ?_⟩⟩
    · change max (g y - 1 / 3) 0 * p y = 0
      rw [max_eq_right (by linarith), zero_mul]
    · change max (2 / 3 - g y) 0 * q y = 0
      rw [max_eq_right (by linarith), zero_mul]
    · exact ((h y).1 hy).imp (fun h2 ↦ h0 y (by change _ * p y = 0; rw [h2, mul_zero]))
        fun h2 ↦ h1 y (by change _ * q y = 0; rw [h2, mul_zero])
  choose next h1 using hnext
  let u : ℕ → C(X, ℝ) := fun n ↦ n.rec ⟨g, hg⟩ fun n v ↦ next n v
  have hu (n y) : (u n y ≤ 1 / 3 → u (n + 1) y = 0) ∧ (2 / 3 ≤ u n y → u (n + 1) y = 1) ∧
      (y ∈ F n → u (n + 1) y = 0 ∨ u (n + 1) y = 1) := h1 n (u n) y
  have hlow {m n : ℕ} (hmn : m ≤ n) (y) (h : u m y ≤ 1 / 3) : u n y ≤ 1 / 3 := by
    induction n, hmn using Nat.le_induction with
    | base => exact h
    | succ n _ ih => rw [(hu n y).1 ih]; norm_num
  have hhigh {m n : ℕ} (hmn : m ≤ n) (y) (h : 2 / 3 ≤ u m y) : 2 / 3 ≤ u n y := by
    induction n, hmn using Nat.le_induction with
    | base => exact h
    | succ n _ ih => rw [(hu n y).2.1 ih]; norm_num
  have hdis {m n : ℕ} (y) (h : u m y ≤ 1 / 3) (h' : 2 / 3 ≤ u n y) : False := by
    have h2 := hlow (le_max_left m n) y h
    have h3 := hhigh (le_max_right m n) y h'
    linarith
  have hcompl : (⋃ n, {y | u n y < 1 / 3})ᶜ = ⋃ n, {y | 2 / 3 < u n y} := by
    ext y
    simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq]
    refine ⟨fun h ↦ ?_, fun ⟨n, hn⟩ ⟨m, hm⟩ ↦ hdis y hm.le hn.le⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hF ▸ mem_univ y)
    rcases (hu n y).2.2 hn with h2 | h2
    · exact (h ⟨n + 1, by rw [h2]; norm_num⟩).elim
    · exact ⟨n + 1, by rw [h2]; norm_num⟩
  refine ⟨⋃ n, {y | u n y < 1 / 3}, ⟨⟨?_⟩, isOpen_iUnion fun n ↦
    isOpen_lt (u n).continuous continuous_const⟩, fun y hy ↦ mem_iUnion.2 ⟨0, ?_⟩, fun y hy h ↦ ?_⟩
  · rw [hcompl]
    exact isOpen_iUnion fun n ↦ isOpen_lt continuous_const (u n).continuous
  · change g y < 1 / 3
    linarith
  · obtain ⟨n, hn⟩ := mem_iUnion.1 h
    exact hdis (m := n) (n := 0) y (le_of_lt hn) (by change 2 / 3 ≤ g y; linarith)

private theorem stronglyZeroDimensional {X : Type*} [TopologicalSpace X]
    (h : ∀ g : X → ℝ, Continuous g →
      ∃ C : Set X, IsClopen C ∧ (∀ y, g y ≤ 0 → y ∈ C) ∧ ∀ y, 1 ≤ g y → y ∉ C) :
    StronglyZeroDimensional X := by
  intro k f hf
  let s (y : X) : ℝ := ∑ i, |f i y|
  have hs : Continuous s := by fun_prop
  have hle (i y) : |f i y| ≤ s y :=
    Finset.single_le_sum (f := fun i ↦ |f i y|) (fun i _ ↦ abs_nonneg _) (Finset.mem_univ i)
  have hs0 (y) : 0 < s y := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ y)
    exact (abs_pos.2 hi).trans_le (hle i y)
  choose C hC hC0 hC1 using fun i ↦ h (fun y ↦ 1 - k * |f i y| / s y)
    (continuous_const.sub ((continuous_const.mul (f i).continuous.abs).div hs fun y ↦ (hs0 y).ne'))
  refine ⟨k, C, fun i ↦ ⟨hC i, i, fun y hy h0 ↦ hC1 i y ?_ hy⟩, eq_univ_of_forall fun y ↦ ?_⟩
  · simp [h0]
  · have h1 : ∃ i, s y ≤ k * |f i y| := by
      by_contra! h1
      have hk : (Finset.univ : Finset (Fin k)).Nonempty := by
        obtain ⟨i, -⟩ := mem_iUnion.1 (hf ▸ mem_univ y)
        exact ⟨i, Finset.mem_univ i⟩
      have h2 := Finset.sum_lt_sum_of_nonempty hk fun i _ ↦ h1 i
      rw [← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul] at h2
      exact lt_irrefl _ h2
    obtain ⟨i, hi⟩ := h1
    refine mem_iUnion.2 ⟨i, hC0 i y (sub_nonpos.2 ((one_le_div (hs0 y)).2 hi))⟩

/-- TBE-OP-3256: a zero-dimensional subgroup of a Hausdorff group that is the union of countably
many locally compact subgroups is strongly zero-dimensional. -/
public theorem op3256 :
    ZeroDimSubgroupCountableUnionLocallyCompactSubgroupsStronglyZeroDim := by
  intro G _ _ L H _ _ hL hlc hH
  have hK (n : ℕ) : ∃ K : Set G, IsCompact K ∧ K ⊆ L n ∧ ∃ U ∈ 𝓝 (1 : G), ∀ g ∈ L n, g ∈ U →
      g ∈ K := by
    have : LocallyCompactSpace (L n) := hlc n
    obtain ⟨K, hK, hK1⟩ := exists_compact_mem_nhds (1 : L n)
    rw [nhds_subtype_eq_comap, mem_comap] at hK1
    obtain ⟨U, hU, hUK⟩ := hK1
    exact ⟨Subtype.val '' K, hK.image continuous_subtypeVal, Subtype.coe_image_subset _ K,
      U, hU, fun g hg hgU ↦ ⟨⟨g, hg⟩, hUK hgU, rfl⟩⟩
  choose K hK hKL U hU hUK using hK
  obtain ⟨ρ, hρ, hρU⟩ := exists_isLength U hU
  choose δ hδ hδU using hρU
  have hker : IsSigmaCompact (hρ.ker : Set G) := by
    refine ⟨fun n ↦ hρ.ker ∩ K n, fun n ↦ (hK n).inter_left hρ.isClosed_ker, Subset.antisymm
      (iUnion_subset fun n ↦ inter_subset_left) fun g hg ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hL ▸ mem_univ g)
    exact mem_iUnion.2 ⟨n, hg, hUK n g hn (hδU n g (by rw [hρ.mem_ker.1 hg]; exact hδ n))⟩
  refine stronglyZeroDimensional (X := H) (exists_clopen (fun n ↦ {y : H | y.val ∈ L n})
    (eq_univ_of_forall fun y ↦ ?_) fun n g hg ↦ ?_)
  · obtain ⟨n, hn⟩ := mem_iUnion.1 (hL ▸ mem_univ y.val)
    exact mem_iUnion.2 ⟨n, hn⟩
  · obtain ⟨p, q, hp, hq, hp0, hq0, h⟩ := exists_layer hH hρ hker (hK n) (hKL n) (hδ n)
      (fun g hg h ↦ hUK n g hg (hδU n g h)) hg (a := 1 / 3) (b := 2 / 3) (by norm_num)
    exact ⟨fun y ↦ p y, fun y ↦ q y, hp.comp continuous_subtypeVal,
      hq.comp continuous_subtypeVal, fun y ↦ hp0 y, fun y ↦ hq0 y, h⟩

end TopologyByExample.OpenProblems.Resolved.LocallyCompactUnion
