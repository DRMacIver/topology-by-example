/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.LinkedLimits
import TopologyByExample.OpenProblems.Resolved.LinkedBounded
import TopologyByExample.OpenProblems.Resolved.CCompact

/-!
# Bounded products of `C`-compact sets, and Glicksberg's closure formula

There are Tychonoff spaces `X` and `Y` with `C`-compact subsets `A` and `B` such that `A × B` is
bounded in `X × Y` and is not `C`-compact. There are points `aₙ` in `A` and `bₙ` in `B` and a
continuous function `f` on `X × Y` with `f (aₙ, bₙ) = 1 / (n + 1)` and with value `1` at the other
points of `A × B`. Hence `f` does not extend from `A × B` to a continuous function on the product of
the closures of `A` and `B` in the Čech–Stone compactifications, and Glicksberg's closure formula
fails for `A × B`.

This answers questions of M. Sanchis (Questions 2.21, 3.3 and 3.12 in *Problems on bounded subsets*,
Questions and Answers in General Topology 28).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LinkedRows

open FilterSpace QagtPartQ1

/-- The two spaces and the function on their product. -/
private theorem exists_function : ∃ u : Phi ⊕ Seq → Ultrafilter ℕ, Adm u ∧
    ∃ f : C(Pts (fil u true) × Pts (fil u false), ℝ),
      (∀ n : ℕ, f (ptA u true (Sum.inl n), ptA u false (Sum.inl n)) = 1 / ((n : ℝ) + 1)) ∧
      ∀ a a', (¬ ∃ n, a = Sum.inl n ∧ a' = Sum.inl n) → f (ptA u true a, ptA u false a') = 1 := by
  obtain ⟨u, hu⟩ := exists_adm
  obtain ⟨f, hf⟩ := exists_extension (hu.admissible true) (hu.admissible false) f₀
    (hasLim hu (by simp))
  refine ⟨u, hu, f, fun n ↦ hf _ _ _ (tendsto_same (u := u) true false n), fun a a' h ↦ hf _ _ _ ?_⟩
  rcases a with n | φ
  · rcases a' with m | φ
    · exact tendsto_diff (u := u) true false fun h' ↦ h ⟨n, rfl, by rw [h']⟩
    · exact tendsto_swap (tendsto_phi hu (by simp) φ (ptA u true (Sum.inl n)))
  · exact tendsto_phi hu (by simp) φ (ptA u false a')

/-- The product of two `C`-compact sets can be bounded without being `C`-compact. -/
public theorem op4121 : ¬ SanchisBoundedProductOfCCompactIsCCompact := by
  intro H
  obtain ⟨u, hu, f, hf, hf1⟩ := exists_function
  have hC := H _ _ (A u true) (A u false) (hu.admissible true).t35Space
    (hu.admissible false).t35Space (hu.isCCompact true) (hu.isCCompact false) hu.isBounded_prod
  obtain ⟨⟨_, _⟩, ⟨⟨a, rfl⟩, ⟨a', rfl⟩⟩, h0⟩ := CCompact.exists_zero hC f.continuous fun ε hε ↦ by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨(ptA u true (Sum.inl n), ptA u false (Sum.inl n)), mk_mem_prod ⟨_, rfl⟩ ⟨_, rfl⟩, ?_⟩
    rw [hf, abs_of_pos (by positivity)]
    exact hn
  by_cases h : ∃ n, a = Sum.inl n ∧ a' = Sum.inl n
  · obtain ⟨n, rfl, rfl⟩ := h
    have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact h1.ne' ((hf n).symm.trans h0)
  · exact one_ne_zero ((hf1 a a' h).symm.trans h0)

/-- A continuous function on a product of compact spaces cannot tend to `0` on a diagonal sequence
and have the value `1` off the diagonal. -/
private theorem no_extension {K L : Type} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [CompactSpace L] (P : ℕ → K) (Q : ℕ → L) (G : K × L → ℝ) (hG : Continuous G)
    (h0 : ∀ n : ℕ, G (P n, Q n) = 1 / ((n : ℝ) + 1)) (h1 : ∀ n m, n ≠ m → G (P n, Q m) = 1) :
    False := by
  obtain ⟨p, -, hp⟩ := isCompact_univ.ultrafilter_le_nhds ((hyperfilter ℕ).map P) (by simp)
  obtain ⟨q, -, hq⟩ := isCompact_univ.ultrafilter_le_nhds ((hyperfilter ℕ).map Q) (by simp)
  have hP : Tendsto P (hyperfilter ℕ) (𝓝 p) := hp
  have hQ : Tendsto Q (hyperfilter ℕ) (𝓝 q) := hq
  have hle : (hyperfilter ℕ : Filter ℕ) ≤ atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hyperfilter_le_cofinite
  have h2 : G (p, q) = 0 := by
    refine tendsto_nhds_unique ((hG.tendsto _).comp (hP.prodMk_nhds hQ)) ?_
    refine (tendsto_one_div_add_atTop_nhds_zero_nat.mono_left hle).congr fun n ↦ ?_
    exact (h0 n).symm
  have h3 (n : ℕ) : G (P n, q) = 1 := by
    refine tendsto_nhds_unique ((hG.tendsto _).comp (tendsto_const_nhds.prodMk_nhds hQ))
      (tendsto_nhds_of_eventually_eq ?_)
    have h4 : ∀ᶠ m in (hyperfilter ℕ : Filter ℕ), m ≠ n :=
      hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite
    exact h4.mono fun m hm ↦ h1 n m hm.symm
  have h5 : G (p, q) = 1 := by
    refine tendsto_nhds_unique ((hG.tendsto _).comp (hP.prodMk_nhds tendsto_const_nhds)) ?_
    exact tendsto_nhds_of_eventually_eq (Eventually.of_forall h3)
  rw [h2] at h5
  exact zero_ne_one h5

private theorem isBounded_of_isCCompact {X : Type} [TopologicalSpace X] {B : Set X}
    (hB : IsCCompactSubset B) : IsBoundedSubset B := fun g ↦ by
  obtain ⟨M, hM⟩ := CCompact.exists_bound hB g.continuous
  exact ⟨M, hM⟩

/-- A point of a set as a point of the closure in the Čech–Stone compactification. -/
private noncomputable def emb {X : Type} [TopologicalSpace X] {B : Set X} (x : B) :
    ↥(closure (stoneCechUnit '' B)) :=
  ⟨stoneCechUnit x.val, subset_closure ⟨x.val, x.property, rfl⟩⟩

/-- Glicksberg's closure formula fails for bounded products of bounded sets. -/
public theorem op1401 : ¬ SanchisGlicksbergEqualityForBoundedProducts := by
  intro H
  obtain ⟨u, hu, f, hf, hf1⟩ := exists_function
  obtain ⟨G, hG⟩ := H _ _ (A u true) (A u false) (hu.admissible true).t35Space
    (hu.admissible false).t35Space (isBounded_of_isCCompact (hu.isCCompact true))
    (isBounded_of_isCCompact (hu.isCCompact false)) hu.isBounded_prod f
  have hval (n m : ℕ) : G (emb ⟨ptA u true (Sum.inl n), _, rfl⟩,
      emb ⟨ptA u false (Sum.inl m), _, rfl⟩) =
        f (ptA u true (Sum.inl n), ptA u false (Sum.inl m)) :=
    hG _ _ _ _ ⟨_, rfl⟩ ⟨_, rfl⟩ rfl rfl
  have : CompactSpace ↥(closure (stoneCechUnit '' A u true)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CompactSpace ↥(closure (stoneCechUnit '' A u false)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  refine no_extension _ _ G G.continuous (fun n ↦ (hval n n).trans (hf n)) fun n m hnm ↦
    (hval n m).trans (hf1 _ _ ?_)
  rintro ⟨k, h, h'⟩
  exact hnm ((Sum.inl.inj h).trans (Sum.inl.inj h').symm)

/-- Glicksberg's closure formula fails for bounded products of families of bounded sets. -/
public theorem op2696 : ¬ SanchisGlicksbergInfiniteBoundedProduct := by
  intro H
  obtain ⟨u, hu, f, hf, hf1⟩ := exists_function
  have hb : IsBoundedSubset {x : (b : Bool) → Pts (fil u b) | ∀ b, x b ∈ A u b} := by
    intro g
    have hc : Continuous fun p : Pts (fil u true) × Pts (fil u false) ↦
        (Bool.rec p.2 p.1 : (b : Bool) → Pts (fil u b)) := by
      refine continuous_pi fun b ↦ ?_
      cases b
      · exact continuous_snd
      · exact continuous_fst
    obtain ⟨M, hM⟩ := hu.isBounded_prod ⟨_, g.continuous.comp hc⟩
    refine ⟨M, fun x hx ↦ ?_⟩
    have h1 := hM (x true, x false) ⟨hx true, hx false⟩
    have h2 : (Bool.rec (x false) (x true) : (b : Bool) → Pts (fil u b)) = x := by
      funext b
      cases b <;> rfl
    have h3 : |g (Bool.rec (x false) (x true) : (b : Bool) → Pts (fil u b))| ≤ M := h1
    rwa [h2] at h3
  obtain ⟨G, hG⟩ := H Bool (fun b ↦ Pts (fil u b)) (A u) (fun b ↦
    ⟨(hu.admissible b).t35Space, isBounded_of_isCCompact (hu.isCCompact b)⟩) hb
    ⟨fun x ↦ f (x true, x false), by fun_prop⟩
  let j (p : ↥(closure (stoneCechUnit '' A u true)) × ↥(closure (stoneCechUnit '' A u false))) :
      (b : Bool) → ↥(closure (stoneCechUnit '' A u b)) := Bool.rec p.2 p.1
  have hj : Continuous j := by
    refine continuous_pi fun b ↦ ?_
    cases b
    · exact continuous_snd
    · exact continuous_fst
  have hval (n m : ℕ) : G (j (emb ⟨ptA u true (Sum.inl n), _, rfl⟩,
      emb ⟨ptA u false (Sum.inl m), _, rfl⟩)) =
        f (ptA u true (Sum.inl n), ptA u false (Sum.inl m)) :=
    hG _ (Bool.rec (ptA u false (Sum.inl m)) (ptA u true (Sum.inl n))) fun b ↦ by
      cases b
      · exact ⟨⟨_, rfl⟩, rfl⟩
      · exact ⟨⟨_, rfl⟩, rfl⟩
  have : CompactSpace ↥(closure (stoneCechUnit '' A u true)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CompactSpace ↥(closure (stoneCechUnit '' A u false)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  refine no_extension _ _ (G ∘ j) (G.continuous.comp hj) (fun n ↦ (hval n n).trans (hf n))
    fun n m hnm ↦ (hval n m).trans (hf1 _ _ ?_)
  rintro ⟨k, h, h'⟩
  exact hnm ((Sum.inl.inj h).trans (Sum.inl.inj h').symm)

end TopologyByExample.OpenProblems.Resolved.LinkedRows
