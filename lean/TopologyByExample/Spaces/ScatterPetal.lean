/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterBase

/-!
# Eliminating outside tests from a neighbourhood

Given a point at a countable limit rank, retain the tests from a specified set of tags.
At each other tag a single command suffices to handle all tests using that tag. For a
function vanishing at the point, allow one common positive perturbation tending to zero.
This lets finite intersections combine the commands even when the tags overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Scatter

noncomputable section

private def prescribe (b : X) (ε : ℝ) (i : Tag) : Cmd := by
  classical
  exact (decide (test i b = 1), ContinuousMap.const ℝ (if test i b = 0 then ε else test i b))

private def Reduces (ξ : Stage) (A : Set X) (b : X) (M : Set Tag)
    (f : Tag → C(ℝ, ℝ)) (ε : ℝ) : Prop :=
  ∃ (K : Set Tag) (U : Set ℝ) (D : Set Tag) (E : Set Rank),
    K.Finite ∧ (∀ i ∈ K, i ∈ M ∧ i.stage < ξ ∧ Valid i) ∧ IsOpen U ∧ h b ∈ U ∧
    D.Finite ∧ (∀ i ∈ D, i ∉ M ∧ i.stage < ξ ∧ Valid i) ∧ E.Finite ∧
    ∀ x : X, r x < r b → r x ∉ E → (∀ i ∈ D, read x i = prescribe b ε i) →
      h x ∈ U → (∀ i ∈ K, test i x = f i (h x)) → x ∈ A

variable {ξ : Stage} {A B : Set X} {b : X} {M : Set Tag} {f : Tag → C(ℝ, ℝ)} {ε : ℝ}

private theorem Reduces.mono (ha : Reduces ξ A b M f ε) (hsub : A ⊆ B) :
    Reduces ξ B b M f ε := by
  obtain ⟨K, U, D, E, hk, hi, hu, ht, hd, hj, he, hp⟩ := ha
  exact ⟨K, U, D, E, hk, hi, hu, ht, hd, hj, he, fun x hx hy hz hw hv ↦
    hsub (hp x hx hy hz hw hv)⟩

private theorem Reduces.inter (ha : Reduces ξ A b M f ε) (hb : Reduces ξ B b M f ε) :
    Reduces ξ (A ∩ B) b M f ε := by
  obtain ⟨K, U, D, E, hk, hi, hu, ht, hd, hj, he, hp⟩ := ha
  obtain ⟨L, V, F, G, hl, hm, hv, hs, hf, hn, hg, hq⟩ := hb
  refine ⟨K ∪ L, U ∩ V, D ∪ F, E ∪ G, hk.union hl, ?_, hu.inter hv, ⟨ht, hs⟩,
    hd.union hf, ?_, he.union hg, ?_⟩
  · exact fun i h ↦ Or.elim h (hi i) (hm i)
  · exact fun i h ↦ Or.elim h (hj i) (hn i)
  · intro x hx hy hz hw ht'
    exact ⟨hp x hx (fun h ↦ hy (.inl h)) (fun i h ↦ hz i (.inl h)) hw.1
        (fun i h ↦ ht' i (.inl h)),
      hq x hx (fun h ↦ hy (.inr h)) (fun i h ↦ hz i (.inr h)) hw.2
        (fun i h ↦ ht' i (.inr h))⟩

private theorem Reduces.stage {η : Stage} (ha : Reduces η A b M f ε) (hlt : η < ξ) :
    Reduces ξ A b M f ε := by
  obtain ⟨K, U, D, E, hk, hi, hu, ht, hd, hj, he, hp⟩ := ha
  refine ⟨K, U, D, E, hk, ?_, hu, ht, hd, ?_, he, hp⟩
  · exact fun i h ↦ ⟨(hi i h).1, lt_trans (hi i h).2.1 hlt, (hi i h).2.2⟩
  · exact fun i h ↦ ⟨(hj i h).1, lt_trans (hj i h).2.1 hlt, (hj i h).2.2⟩

private theorem Reduces.outside {i : Tag} (hi : i ∉ M) (hlt : i.stage < ξ) (ha : Valid i)
    (E : Set Rank) (he : E.Finite)
    (hs : ∀ x, r x < r b → r x ∉ E → read x i = prescribe b ε i → x ∈ A) :
    Reduces ξ A b M f ε := by
  refine ⟨∅, univ, {i}, E, finite_empty, by simp, isOpen_univ, mem_univ _,
    finite_singleton i, ?_, he, fun x hx hy hz _ _ ↦ hs x hx hy (hz i rfl)⟩
  simpa using And.intro hi (And.intro hlt ha)

private theorem Reduces.inside {i : Tag} (hi : i ∈ M) (hlt : i.stage < ξ) (ha : Valid i)
    {U : Set ℝ} (hu : IsOpen U) (ht : f i (h b) ∈ U) :
    Reduces ξ (test i ⁻¹' U) b M f ε := by
  refine ⟨{i}, f i ⁻¹' U, ∅, ∅, finite_singleton i, ?_, hu.preimage (f i).continuous, ht,
    finite_empty, by simp, finite_empty, ?_⟩
  · simpa using And.intro hi (And.intro hlt ha)
  · intro x _ _ _ hx hg
    exact mem_preimage.mpr ((hg i rfl).symm ▸ (show f i (h x) ∈ U from hx))

private theorem eventually_outside {i : Tag} (hi : i ∉ M) (hlt : i.stage < ξ) (ha : Valid i)
    {U : Set ℝ} (hu : IsOpen U) (hb : test i b ∈ U)
    (ih : b ∈ i.input → ∀ᶠ ε in 𝓝[>] (0 : ℝ), Reduces i.stage i.input b M f ε) :
    ∀ᶠ ε in 𝓝[>] (0 : ℝ), Reduces ξ (test i ⁻¹' U) b M f ε := by
  classical
  cases hc : i.center with
  | some a =>
    by_cases ht : test i b = 1
    · have hb' : b ∈ i.input ∧ (b = a ∨ r b < r a ∧ (read b i).1 = true) := by
        by_contra h
        simp [test, hc, h] at ht
      have hle : r b ≤ r a := hb'.2.elim (fun e ↦ e ▸ le_rfl) fun h ↦ h.1.le
      filter_upwards [ih hb'.1] with ε he
      have aux : Reduces ξ {x | r x < r a ∧ (read x i).1 = true} b M f ε := by
        refine Reduces.outside hi hlt ha ∅ finite_empty ?_
        intro x hx _ hr
        exact ⟨lt_of_lt_of_le hx hle, by simp [hr, prescribe, ht]⟩
      refine ((he.stage hlt).inter aux).mono ?_
      rintro x ⟨hx, hr, hv⟩
      simpa [test, hc, hx, hr, hv] using (show (1 : ℝ) ∈ U from ht ▸ hb)
    · have hz : test i b = 0 := by
        simp only [test, hc] at ht ⊢
        split <;> rename_i e
        · exact (ht (ite_eq_left e)).elim
        · rfl
      refine Eventually.of_forall fun ε ↦ Reduces.outside hi hlt ha {r a} (finite_singleton _) ?_
      intro x _ hx hr
      have hxa : x ≠ a := fun e ↦ hx (by rw [e]; exact mem_singleton _)
      have hv : (read x i).1 = false := by simp [hr, prescribe, ht]
      simpa [test, hc, hxa, hv] using (show (0 : ℝ) ∈ U from hz ▸ hb)
  | none =>
    by_cases ht : test i b = 0
    · have hz : (0 : ℝ) ∈ U := ht ▸ hb
      filter_upwards [mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hz), self_mem_nhdsWithin]
        with ε he hp
      have hn : ε ≠ 0 := ne_of_gt hp
      refine Reduces.outside hi hlt ha ∅ finite_empty ?_
      intro x _ _ hr
      by_cases hx : x ∈ i.input
      · have hv : (read x i).2 (h x) = ε := by simp [hr, prescribe, ht]
        change test i x ∈ U
        rw [test, hc]
        simpa only [ite_eq_left hx, hv, ite_eq_right hn] using he
      · simpa [test, hc, hx] using hz
    · have hm : b ∈ i.input := by
        by_contra h
        simp [test, hc, h] at ht
      filter_upwards [ih hm] with ε he
      have aux : Reduces ξ {x | read x i = prescribe b ε i} b M f ε :=
        Reduces.outside hi hlt ha ∅ finite_empty fun _ _ _ hr ↦ hr
      refine ((he.stage hlt).inter aux).mono ?_
      rintro x ⟨hx, hr⟩
      change read x i = _ at hr
      change test i x ∈ U
      have hv : (read x i).2 (h x) = test i b := by simp [hr, prescribe, ht]
      rw [test, hc]
      simpa only [ite_eq_left hx, hv, ite_eq_right ht] using hb

private theorem eventually_reduces (ho : Open ξ A) (hb : b ∈ A)
    (hf : ∀ i ∈ M, i.stage < ξ → Valid i → test i b = f i (h b)) :
    ∀ᶠ ε in 𝓝[>] (0 : ℝ), Reduces ξ A b M f ε := by
  induction ho with
  | base ξ U hu =>
    exact Eventually.of_forall fun _ ↦ ⟨∅, U, ∅, ∅, finite_empty, by simp, hu, hb,
      finite_empty, by simp, finite_empty, fun _ _ _ _ hx _ ↦ hx⟩
  | inter _ _ ih₁ ih₂ =>
    exact ((ih₁ hb.1 hf).and (ih₂ hb.2 hf)).mono fun _ h ↦ h.1.inter h.2
  | sUnion _ ih =>
    obtain ⟨A, ha, hb⟩ := mem_sUnion.mp hb
    exact (ih A ha hb hf).mono fun _ h ↦ h.mono (subset_sUnion_of_mem ha)
  | gen i hlt ha U hu ih =>
    by_cases hi : i ∈ M
    · exact Eventually.of_forall fun _ ↦ Reduces.inside hi hlt ha hu
        ((hf i hi hlt ha) ▸ (show test i b ∈ U from hb))
    · exact eventually_outside hi hlt ha hu hb fun h ↦
        ih h (fun j hj hlt' ↦ hf j hj (lt_trans hlt' hlt))

/-- A neighbourhood test at a point above the exceptional ranks can be reduced to
finitely many retained tests and a coherent assignment outside the retained tags. -/
public theorem petal (ho : Open ξ A) (hb : b ∈ A) (M : Set Tag) (f : Tag → C(ℝ, ℝ))
    (hf : ∀ i ∈ M, i.stage < ξ → Valid i → test i b = f i (h b)) :
    ∃ (K : Set Tag) (U : Set ℝ) (s : Set (Tag × Cmd)) (E : Set Rank),
      K.Finite ∧ (∀ i ∈ K, i ∈ M ∧ i.stage < ξ ∧ Valid i) ∧ IsOpen U ∧ h b ∈ U ∧
      s.Finite ∧ (∀ z ∈ s, z.1 ∉ M ∧ z.1.stage < ξ ∧ Valid z.1) ∧
      s.InjOn Prod.fst ∧ E.Finite ∧
      ∀ x : X, r x < r b → r x ∉ E → (∀ z ∈ s, read x z.1 = z.2) →
        h x ∈ U → (∀ i ∈ K, test i x = f i (h x)) → x ∈ A := by
  obtain ⟨ε, K, U, D, E, hk, hi, hu, ht, hd, hj, he, hp⟩ := (eventually_reduces ho hb hf).exists
  refine ⟨K, U, (fun i ↦ (i, prescribe b ε i)) '' D, E, hk, hi, hu, ht, hd.image _, ?_, ?_, he,
    fun x hx hy hz ↦ hp x hx hy (fun i h ↦ hz _ (mem_image_of_mem _ h))⟩
  · rintro _ ⟨i, h, rfl⟩
    exact hj i h
  · rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ h
    exact congrArg (fun i ↦ (i, prescribe b ε i)) h

end

end TopologyByExample.Scatter
