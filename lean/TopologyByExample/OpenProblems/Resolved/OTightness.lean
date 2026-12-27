/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.OpenProblems.Resolved.FreeTight

/-!
# A metrizable space whose free topological group has uncountable o-tightness

Let `X` be the product of a discrete space with `ℵ₁` points and the Cantor set. The points
`(α, 0)` are limits of the points `a α i = (α, 1_{i})`. Let `U α i` be the clopen set of all
`(α, y)` such that `i` is the first coordinate with `y i = 1`, and let `c α i` be the continuous
homomorphism of the free topological group to the real line that extends the characteristic function
of `U α i`.

For countable ordinals `α < β` and `i ≤ e α β`, where `e · β` is an injection of the predecessors of
`β` into the natural numbers, consider the open set of all `z` for which `c α i z` is close to `1`
and `c β i z` is close to `2`. The identity is in the closure of the union of these open sets, but
not in the closure of the union of countably many of them.

This proves TBE-OP-2811, Open Problem 7.6.2 of *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Resolved.FreeTight

namespace TopologyByExample.OpenProblems.Resolved.OTightness

/-- The discrete space of the countable ordinals. -/
private def D : Type := OmegaOne

private instance : TopologicalSpace D := ⊥

private instance : DiscreteTopology D := ⟨rfl⟩

/-- The product of a discrete space and the Cantor set. -/
private abbrev X : Type := D × (ℕ → Bool)

private abbrev G : Type := FreeTopGroup X

private def pt (α : OmegaOne) : X := (α, fun _ ↦ false)

private def a (α : OmegaOne) (i : ℕ) : X := (α, fun k ↦ decide (k = i))

/-- The clopen set of the points of the summand `α` with the first nonzero coordinate `i`. -/
private def U (α : OmegaOne) (i : ℕ) : Set X :=
  {x | x.1 = α ∧ x.2 i = true ∧ ∀ k < i, x.2 k = false}

private noncomputable def χ (α : OmegaOne) (i : ℕ) : X → ℝ := (U α i).indicator 1

private theorem χ_a (α β : OmegaOne) (i j : ℕ) [Decidable (α = β ∧ i = j)] :
    χ α i (a β j) = if α = β ∧ i = j then 1 else 0 := by
  have : a β j ∈ U α i ↔ α = β ∧ i = j := by
    simp only [U, a, mem_ofPred_eq, decide_eq_true_eq, decide_eq_false_iff_not]
    constructor
    · rintro ⟨h, h', -⟩
      exact ⟨h.symm, h'⟩
    · rintro ⟨rfl, rfl⟩
      exact ⟨rfl, rfl, fun k hk ↦ hk.ne⟩
  by_cases h : α = β ∧ i = j
  · rw [χ, indicator_of_mem (this.2 h), ite_eq_left h]
    rfl
  · rw [χ, indicator_of_notMem fun h' ↦ h (this.1 h'), ite_eq_right h]

private theorem χ_pt (α β : OmegaOne) (i : ℕ) : χ α i (pt β) = 0 :=
  indicator_of_notMem (fun h : pt β ∈ U α i ↦ Bool.false_ne_true h.2.1) _

private theorem χ_le (α : OmegaOne) (i : ℕ) (x : X) : |χ α i x| ≤ 1 := by
  by_cases h : x ∈ U α i
  · simp [χ, h]
  · simp [χ, h]

private theorem χ_equicontinuous (g : OmegaOne → ℕ) (x : X) :
    ∀ᶠ y in 𝓝 x, ∀ α, ∀ i < g α, χ α i y = χ α i x := by
  have h1 : ∀ᶠ y : X in 𝓝 x, y.1 = x.1 :=
    continuous_fst.continuousAt.eventually_mem (s := {x.1}) (by simp)
  have h2 : ∀ᶠ y : X in 𝓝 x, ∀ k ∈ Finset.range (g x.1), y.2 k = x.2 k := by
    refine (eventually_all_finset _).2 fun k _ ↦ ?_
    have : Continuous fun y : X ↦ y.2 k := by fun_prop
    exact this.continuousAt.eventually_mem (s := {x.2 k}) (by simp)
  filter_upwards [h1, h2] with y hy1 hy2 α i hi
  have : y ∈ U α i ↔ x ∈ U α i := by
    simp only [U, mem_ofPred_eq, hy1]
    refine and_congr_right fun h ↦ ?_
    subst h
    rw [hy2 i (Finset.mem_range.2 hi)]
    exact and_congr_right fun _ ↦ forall₂_congr fun k hk ↦ by
      rw [hy2 k (Finset.mem_range.2 (hk.trans hi))]
  by_cases h : x ∈ U α i
  · rw [χ, indicator_of_mem h, indicator_of_mem (this.2 h)]
    rfl
  · rw [χ, indicator_of_notMem h, indicator_of_notMem (this.not.2 h)]

private theorem extends_ι : Extends (FreeTopGroup.ι : X → G) := fun H _ _ _ _ f hf ↦
  ((FreeTopGroup.markov (X := X)).2.2.2 H f hf).exists

private theorem exists_hom (α : OmegaOne) (i : ℕ) :
    ∃ c : G →* Multiplicative ℝ, Continuous c ∧ ∀ x, (c (FreeTopGroup.ι x)).toAdd = χ α i x := by
  classical
  have hχ : Continuous (χ α i) := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    refine (continuousAt_const (y := χ α i x)).congr ?_
    filter_upwards [χ_equicontinuous (fun _ ↦ i + 1) x] with y hy
    exact (hy α i i.lt_succ_self).symm
  obtain ⟨c, hc, h⟩ := extends_ι (Multiplicative ℝ) inferInstance inferInstance
    (fun x ↦ .ofAdd (χ α i x)) (continuous_ofAdd.comp hχ)
  exact ⟨c, hc, fun x ↦ by rw [h]; rfl⟩

private noncomputable def c (α : OmegaOne) (i : ℕ) : G →* Multiplicative ℝ :=
    (exists_hom α i).choose

private theorem continuous_c (α : OmegaOne) (i : ℕ) : Continuous fun z ↦ (c α i z).toAdd :=
  continuous_toAdd.comp (exists_hom α i).choose_spec.1

private theorem c_ι (α : OmegaOne) (i : ℕ) (x : X) : (c α i (FreeTopGroup.ι x)).toAdd = χ α i x :=
  (exists_hom α i).choose_spec.2 x

/-- An open set of the family. -/
private def O (α β : OmegaOne) (i : ℕ) : Set G :=
  {z | 1 / 2 < (c α i z).toAdd ∧ 1 / 2 < (c β i z).toAdd}

private theorem isOpen_O (α β : OmegaOne) (i : ℕ) : IsOpen (O α β i) :=
  (isOpen_lt continuous_const (continuous_c α i)).inter
    (isOpen_lt continuous_const (continuous_c β i))

private noncomputable def d (α : OmegaOne) (i : ℕ) : G :=
  FreeTopGroup.ι (a α i) * (FreeTopGroup.ι (pt α))⁻¹

private theorem mem_O {α β : OmegaOne} (h : α ≠ β) (i : ℕ) : d α i * d β i ^ 2 ∈ O α β i := by
  classical
  constructor
  · simp only [d, map_mul, map_pow, map_inv, toAdd_mul, toAdd_pow, toAdd_inv, c_ι, χ_a, χ_pt]
    norm_num [h]
  · simp only [d, map_mul, map_pow, map_inv, toAdd_mul, toAdd_pow, toAdd_inv, c_ι, χ_a, χ_pt]
    norm_num [h.symm]

private theorem exists_mem (α : OmegaOne) {W : Set G} (hW : W ∈ 𝓝 1) : ∃ i, d α i ∈ W := by
  have h1 : Tendsto (a α) atTop (𝓝 (pt α)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun k ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with i hi
    simp [hi.ne]
  have h2 : Continuous fun x ↦ (FreeTopGroup.ι x : G) * (FreeTopGroup.ι (pt α))⁻¹ :=
    FreeTopGroup.isClosedEmbedding_ι.continuous.mul continuous_const
  have h3 := (h2.tendsto (pt α)).comp h1
  rw [mul_inv_cancel] at h3
  exact (h3.eventually hW).exists

private theorem not_hasCountableOTightness : ¬ HasCountableOTightness G := by
  intro h
  obtain ⟨e, he⟩ := exists_injections
  let 𝒰 : Set (Set G) := {V | ∃ α β i, α < β ∧ i ≤ e α β ∧ V = O α β i}
  obtain ⟨𝒱, h𝒱, hc, h1⟩ := h 𝒰 1 (by rintro _ ⟨α, β, i, -, -, rfl⟩; exact isOpen_O _ _ _) (by
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨α, β, i, hαβ, hi, hd⟩ := exists_close he d (fun α W hW ↦ exists_mem α hW) hV
    exact ⟨_, hd, _, ⟨α, β, i, hαβ, hi, rfl⟩, mem_O hαβ.ne i⟩)
  have h𝒱' : ∀ V ∈ 𝒱, ∃ α β i, α < β ∧ i ≤ e α β ∧ V = O α β i := fun V hV ↦ h𝒱 hV
  choose! A B I hAB hI hO using h𝒱'
  obtain ⟨g, hg⟩ := exists_dominating e ((hc.image A).union (hc.image B))
  let J : Type := {p : OmegaOne × ℕ // p.2 < g p.1}
  obtain ⟨F, hF, hF'⟩ := extends_ι.exists_family (fun j : J ↦ χ j.val.1 j.val.2) 1
    (fun j x ↦ χ_le _ _ x) fun x ε hε ↦ by
      filter_upwards [χ_equicontinuous g x] with y hy j
      rw [hy _ _ j.property, sub_self, abs_zero]
      exact hε.le
  have hFc (j : J) : F j = c j.val.1 j.val.2 := FreeTopGroup.hom_ext fun x ↦
    Multiplicative.toAdd.injective ((hF j x).trans (c_ι _ _ x).symm)
  obtain ⟨z, hz, V, hV, hzV⟩ := mem_closure_iff_nhds.1 h1 _ (hF' 1 (1 / 2) (by norm_num))
  have hz' (j : J) : (c j.val.1 j.val.2 z).toAdd < 1 / 2 := by
    have := hz j
    rw [map_one, toAdd_one, sub_zero, hFc] at this
    exact (abs_lt.1 this).2
  rw [hO V hV] at hzV
  rcases hg _ (.inl ⟨V, hV, rfl⟩) _ (.inr ⟨V, hV, rfl⟩) (hAB V hV).ne with h2 | h2
  · exact lt_asymm hzV.1 (hz' ⟨(A V, I V), (hI V hV).trans_lt h2⟩)
  · exact lt_asymm hzV.2 (hz' ⟨(B V, I V), (hI V hV).trans_lt h2⟩)

/-- TBE-OP-2811: there is a metrizable space such that the free topological group on it has
uncountable o-tightness. -/
public theorem op2811 : MetrizableSpaceFreeGroupUncountableOTightness := by
  obtain ⟨h1, h2, h3, h4⟩ := FreeTopGroup.markov (X := X)
  exact ⟨X, G, inferInstance, inferInstance, inferInstance, FreeTopGroup.ι, inferInstance,
    ⟨h1, h2, h3.isEmbedding, fun H _ _ _ _ f hf ↦ h4 H f hf⟩, not_hasCountableOTightness⟩

end TopologyByExample.OpenProblems.Resolved.OTightness
