/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.Connected.PathConnected

/-!
# Extension of maps to polyhedra

Let `K` be a finite simplicial complex. A map of a closed subset of a normal space to the
realization of `K` extends to a neighbourhood. If all vertices of `K` can be joined by paths in the
realization, then the realization is an absolute extensor for every normal space of covering
dimension at most one. Otherwise the vertices split into two nonempty sets such that no simplex
meets both.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open QagtPartQ1

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- The realization is closed under passing to points with smaller support. -/
theorem mem_of_support {x y : Fin m → ℝ} (hx : x ∈ GeomRealization K) (h0 : ∀ i, 0 ≤ y i)
    (h1 : ∑ i, y i = 1) (h : ∀ i, y i ≠ 0 → x i ≠ 0) : y ∈ GeomRealization K := by
  obtain ⟨-, -, s, hs, hxs⟩ := hx
  exact ⟨h0, h1, s, hs, fun i hi ↦ hxs i (h i hi)⟩

/-- The vertices of the realization. -/
noncomputable def vert (hK : IsSimplicialComplex m K) (v : Fin m) : GeomRealization K :=
  ⟨Pi.single v 1, fun i ↦ by rw [Pi.single_apply]; split_ifs <;> norm_num, by simp, {v}, hK.2.1 v,
    fun i hi ↦ by
      rw [Pi.single_apply] at hi
      simpa using hi⟩

theorem vert_apply (hK : IsSimplicialComplex m K) (v l : Fin m) :
    (vert hK v).val l = if l = v then 1 else 0 := Pi.single_apply v 1 l

/-- An edge of the complex, as a path in the realization. -/
theorem exists_segment (hK : IsSimplicialComplex m K) {v w : Fin m} (h : {v, w} ∈ K) :
    ∃ γ : Path (vert hK v) (vert hK w), ∀ t l, (γ t).val l ≠ 0 → l = v ∨ l = w := by
  let q : unitInterval → Fin m → ℝ := fun t l ↦
    (1 - (t : ℝ)) * (vert hK v).val l + t * (vert hK w).val l
  have hq : ∀ t l, q t l ≠ 0 → l = v ∨ l = w := by
    intro t l hl
    by_contra! hcon
    exact hl (by simp [q, vert_apply, hcon.1, hcon.2])
  have hmem : ∀ t, q t ∈ GeomRealization K := by
    refine fun t ↦ ⟨fun l ↦ ?_, ?_, {v, w}, h, fun l hl ↦ by simpa using hq t l hl⟩
    · exact add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) ((vert hK v).property.1 l))
        (mul_nonneg t.property.1 ((vert hK w).property.1 l))
    · simp only [q, Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [(vert hK v).property.2.1, (vert hK w).property.2.1]
      ring
  refine ⟨⟨⟨fun t ↦ ⟨q t, hmem t⟩, ?_⟩, ?_, ?_⟩, hq⟩
  · exact (continuous_pi fun l ↦ by fun_prop).subtype_mk _
  · exact Subtype.ext (funext fun l ↦ by simp [q])
  · exact Subtype.ext (funext fun l ↦ by simp [q])

/-- Either all vertices are joined by paths, or the complex splits. -/
theorem joined_or_split (hK : IsSimplicialComplex m K) :
    (∀ v w, Joined (vert hK v) (vert hK w)) ∨
      ∃ V : Set (Fin m), V.Nonempty ∧ Vᶜ.Nonempty ∧ ∀ s ∈ K, (s : Set (Fin m)) ⊆ V ∨ ↑s ⊆ Vᶜ := by
  by_cases h : ∀ v w, Joined (vert hK v) (vert hK w)
  · exact Or.inl h
  push Not at h
  obtain ⟨v, w, hvw⟩ := h
  refine Or.inr ⟨{u | Joined (vert hK v) (vert hK u)}, ⟨v, .refl _⟩, ⟨w, hvw⟩, fun s hs ↦ ?_⟩
  by_contra! hcon
  obtain ⟨a, has, ha⟩ := not_subset.1 hcon.1
  obtain ⟨b, hbs, hb⟩ := not_subset.1 hcon.2
  have hb' : Joined (vert hK v) (vert hK b) := not_not.1 hb
  obtain ⟨γ, -⟩ := exists_segment hK (v := b) (w := a) (hK.2.2 s hs _ (by
    intro x hx
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact hbs
    · rw [Finset.mem_singleton.1 hx]
      exact has))
  exact ha (hb'.trans ⟨γ⟩)

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

/-- A map of a closed set to the realization extends to a neighbourhood. -/
theorem exists_nhds_extension (hK : IsSimplicialComplex m K) {F : Set X} (hF : IsClosed F)
    {f : F → GeomRealization K} (hf : Continuous f) :
    ∃ (φ : X → Fin m → ℝ) (O : Set X), Continuous φ ∧ IsOpen O ∧ F ⊆ O ∧
      (∀ x ∈ O, φ x ∈ GeomRealization K) ∧ ∀ x : F, φ x = (f x).val := by
  classical
  obtain ⟨a, ha⟩ := ContinuousMap.exists_restrict_eq hF
    ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp hf⟩
  have haf : ∀ x : F, a x = (f x).val := fun x ↦ DFunLike.congr_fun ha x
  let p : X → Fin m → ℝ := fun x v ↦ min (max (a x v) 0) 1
  have hp : ∀ v, Continuous fun x ↦ p x v := fun v ↦ by fun_prop
  have hp0 : ∀ x v, 0 ≤ p x v := fun x v ↦ le_min (le_max_right _ _) zero_le_one
  have hp1 : ∀ x v, p x v ≤ 1 := fun x v ↦ min_le_right _ _
  have hne : (Finset.univ : Finset (Fin m)).Nonempty := ⟨⟨0, hK.1⟩, Finset.mem_univ _⟩
  let q : Finset (Fin m) → X → ℝ := fun s x ↦
    Finset.univ.inf' hne fun v ↦ if v ∈ s then p x v else 1
  have hq : ∀ s, Continuous (q s) := fun s ↦ by
    refine Continuous.finset_inf'_apply hne fun v _ ↦ ?_
    by_cases h : v ∈ s
    · simpa only [h, ite_true] using hp v
    · simpa only [h, ite_false] using continuous_const
  have hq0 : ∀ s x, 0 ≤ q s x := fun s x ↦ Finset.le_inf' _ _ fun v _ ↦ by
    split_ifs
    exacts [hp0 x v, zero_le_one]
  have hK0 : ∅ ∈ K := hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (Finset.empty_subset _)
  have hqs : ∀ s ∉ K, ∀ x, ∃ v ∈ s, p x v ≤ q s x := by
    intro s hs x
    obtain ⟨v, -, hv⟩ := Finset.exists_mem_eq_inf' hne fun v ↦ if v ∈ s then p x v else 1
    by_cases h : v ∈ s
    · exact ⟨v, h, by simp only [q, hv, h, ite_true, le_refl]⟩
    · obtain ⟨w, hw⟩ := Finset.ne_empty_iff_nonempty.1 fun h : s = ∅ ↦ hs (h ▸ hK0)
      exact ⟨w, hw, by simpa only [q, hv, h, ite_false] using hp1 x w⟩
  let ε : X → ℝ := fun x ↦ ∑ s with s ∉ K, q s x
  have hε : Continuous ε := continuous_finsetSum _ fun s _ ↦ hq s
  have hqε : ∀ s ∉ K, ∀ x, q s x ≤ ε x := fun s hs x ↦
    Finset.single_le_sum (f := fun s ↦ q s x) (fun s _ ↦ hq0 s x) (by simpa using hs)
  let ψ : X → Fin m → ℝ := fun x v ↦ max (p x v - ε x) 0
  have hψ : ∀ v, Continuous fun x ↦ ψ x v := fun v ↦ ((hp v).sub hε).max continuous_const
  have hψK : ∀ x, ∃ s ∈ K, ∀ v, ψ x v ≠ 0 → v ∈ s := by
    intro x
    refine ⟨Finset.univ.filter fun v ↦ ψ x v ≠ 0, by_contra fun hs ↦ ?_, fun v hv ↦ by simpa⟩
    obtain ⟨v, hv, h⟩ := hqs _ hs x
    refine (Finset.mem_filter.1 hv).2 (max_eq_right ?_)
    linarith [hqε _ hs x]
  let S : X → ℝ := fun x ↦ ∑ v, ψ x v
  have hS : Continuous S := continuous_finsetSum _ fun v _ ↦ hψ v
  have hψF : ∀ x : F, ψ x = (f x).val := by
    intro x
    obtain ⟨h0, h1, s₀, hs₀, hxs⟩ := (f x).property
    have hpf : ∀ v, p x v = (f x).val v := fun v ↦ by
      have h2 : (f x).val v ≤ 1 := h1 ▸ Finset.single_le_sum (fun i _ ↦ h0 i) (Finset.mem_univ v)
      simp only [p, haf, max_eq_left (h0 v), min_eq_left h2]
    have hεx : ε x = 0 := by
      refine Finset.sum_eq_zero fun s hs ↦ le_antisymm ?_ (hq0 s x)
      have hs' : s ∉ K := by simpa using hs
      obtain ⟨v, hv, hv'⟩ := Finset.not_subset.1 fun h ↦ hs' (hK.2.2 s₀ hs₀ s h)
      refine (Finset.inf'_le _ (Finset.mem_univ v)).trans ?_
      simp only [hv, ite_true, hpf]
      exact (not_not.1 fun h ↦ hv' (hxs v h)).le
    funext v
    simp only [ψ, hεx, hpf, sub_zero, max_eq_left (h0 v)]
  have hSF : ∀ x : F, S x = 1 := fun x ↦ by
    simp only [S, hψF]
    exact (f x).property.2.1
  refine ⟨fun x v ↦ ψ x v / max (S x) (1 / 2), {x | 1 / 2 < S x}, continuous_pi fun v ↦ ?_,
    isOpen_lt continuous_const hS, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · exact (hψ v).div (hS.max continuous_const) fun x ↦
      (lt_max_of_lt_right one_half_pos).ne'
  · change 1 / 2 < S x
    rw [hSF ⟨x, hx⟩]
    norm_num
  · have hx' : 1 / 2 < S x := hx
    have hSx : 0 < S x := one_half_pos.trans hx'
    obtain ⟨s, hs, hsx⟩ := hψK x
    refine ⟨fun v ↦ div_nonneg (le_max_right _ _) (hSx.le.trans (le_max_left _ _)), ?_, s, hs,
      fun v hv ↦ hsx v fun h ↦ hv (by dsimp only; rw [h, zero_div])⟩
    rw [← Finset.sum_div, max_eq_left hx'.le]
    exact div_self hSx.ne'
  · funext v
    dsimp only
    rw [hSF, hψF, max_eq_left (by norm_num), div_one]

end TopologyByExample.OpenProblems.Resolved.Polyhedron
