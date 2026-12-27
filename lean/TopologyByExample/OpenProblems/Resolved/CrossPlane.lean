/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# The plane with the topology of separate openness

Call a subset of the plane open if with each point it contains a horizontal and a vertical segment
with that point in the interior. The crosses with arms of length `1 / (n + 1)` form a countable
weak base. Two points are joined by an arc made of at most two segments. If `U₀, U₁, …` are
nonempty open sets, there are points `pₖ ∈ Uₖ` with different first and different second
coordinates, and also different from those of a given point. Their complement is open, so the sets
`Uₖ` do not form a local π-base at the given point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CrossPlane

private structure Plane : Type where
  fst : ℝ
  snd : ℝ

/-- The points on the two axes through `p` at a distance less than `1 / (n + 1)`. -/
private def cross (p : Plane) (n : ℕ) : Set Plane :=
  {q | (q.snd = p.snd ∧ |q.fst - p.fst| < 1 / (n + 1)) ∨
    (q.fst = p.fst ∧ |q.snd - p.snd| < 1 / (n + 1))}

private theorem cross_anti (p : Plane) : Antitone (cross p) := by
  intro m n h q hq
  have : (1 : ℝ) / (n + 1) ≤ 1 / (m + 1) := one_div_le_one_div_of_le (by positivity) (by gcongr)
  exact hq.imp (fun h ↦ ⟨h.1, h.2.trans_le this⟩) fun h ↦ ⟨h.1, h.2.trans_le this⟩

private instance : TopologicalSpace Plane where
  IsOpen U := ∀ p ∈ U, ∃ n, cross p n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := fun p hp ↦ by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((cross_anti p (le_max_left _ _)).trans hn)
      ((cross_anti p (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS := fun p ⟨U, hU, hp⟩ ↦ by
    obtain ⟨n, hn⟩ := hS U hU p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set Plane} : IsOpen U ↔ ∀ p ∈ U, ∃ n, cross p n ⊆ U := Iff.rfl

private instance : RadialMore.Weak Plane :=
  ⟨cross, fun p n ↦ Or.inl ⟨rfl, by rw [sub_self, abs_zero]; positivity⟩, cross_anti,
    fun _ ↦ isOpen_iff⟩

/-! ### Lines -/

/-- A set is open if its traces on horizontal and vertical lines are. -/
private theorem isOpen_of_lines {U : Set Plane} (h₁ : ∀ b, IsOpen {a | (⟨a, b⟩ : Plane) ∈ U})
    (h₂ : ∀ a, IsOpen {b | (⟨a, b⟩ : Plane) ∈ U}) : IsOpen U := by
  refine isOpen_iff.2 fun p hp ↦ ?_
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 (h₁ p.snd) p.fst hp
  obtain ⟨δ, hδ, h'⟩ := Metric.isOpen_iff.1 (h₂ p.fst) p.snd hp
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε hδ)
  refine ⟨n, ?_⟩
  rintro ⟨a, b⟩ (⟨hb, ha⟩ | ⟨ha, hb⟩)
  · obtain rfl : b = p.snd := hb
    exact h (show a ∈ Metric.ball _ _ from (ha.trans hn).trans_le (min_le_left _ _))
  · obtain rfl : a = p.fst := ha
    exact h' (show b ∈ Metric.ball _ _ from (hb.trans hn).trans_le (min_le_right _ _))

private theorem continuous_row (b : ℝ) : Continuous fun a ↦ (⟨a, b⟩ : Plane) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun a ha ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_iff.1 hU _ ha
  exact ⟨1 / (n + 1), by positivity, fun x hx ↦ hn (Or.inl ⟨rfl, hx⟩)⟩

private theorem continuous_column (a : ℝ) : Continuous fun b ↦ (⟨a, b⟩ : Plane) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun b hb ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_iff.1 hU _ hb
  exact ⟨1 / (n + 1), by positivity, fun x hx ↦ hn (Or.inr ⟨rfl, hx⟩)⟩

private theorem continuous_fst : Continuous Plane.fst := continuous_def.2 fun U hU ↦
  isOpen_of_lines (fun _ ↦ hU) fun a ↦ by
    by_cases h : a ∈ U <;> simp [h]

private theorem continuous_snd : Continuous Plane.snd := continuous_def.2 fun U hU ↦
  isOpen_of_lines (fun a ↦ by by_cases h : a ∈ U <;> simp [h]) fun _ ↦ hU

private instance : T2Space Plane := by
  refine T2Space.of_injective_continuous (f := fun p : Plane ↦ (p.fst, p.snd)) ?_
    (continuous_fst.prodMk continuous_snd)
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  simpa using h

/-! ### Arcs -/

private theorem arc {x y : Plane} {f : unitInterval → Plane} (hf : Continuous f) (h₀ : f 0 = x)
    (h₁ : f 1 = y) (hi : Function.Injective f) : ∃ p : Path x y, IsEmbedding p :=
  ⟨⟨⟨f, hf⟩, h₀, h₁⟩, (hf.isClosedEmbedding hi).isEmbedding⟩

private instance : ArcConnectedSpace Plane := by
  constructor
  rintro ⟨a, b⟩ ⟨c, d⟩ hne
  by_cases hac : a = c
  · subst hac
    have hbd : d - b ≠ 0 := fun h ↦ hne (by rw [sub_eq_zero.1 h])
    refine arc (f := fun t ↦ ⟨a, b + t * (d - b)⟩) ((continuous_column a).comp (by fun_prop))
      (by simp) (by simp) fun s t h ↦ ?_
    simp only [Plane.mk.injEq, add_right_inj, true_and] at h
    exact Subtype.ext (mul_right_cancel₀ hbd h)
  have hac' : c - a ≠ 0 := sub_ne_zero.2 (Ne.symm hac)
  by_cases hbd : b = d
  · subst hbd
    refine arc (f := fun t ↦ ⟨a + t * (c - a), b⟩) ((continuous_row b).comp (by fun_prop))
      (by simp) (by simp) fun s t h ↦ ?_
    simp only [Plane.mk.injEq, add_right_inj, and_true] at h
    exact Subtype.ext (mul_right_cancel₀ hac' h)
  have hbd' : d - b ≠ 0 := sub_ne_zero.2 (Ne.symm hbd)
  refine arc (f := fun t ↦ if (t : ℝ) ≤ 1 / 2 then ⟨a + 2 * t * (c - a), b⟩ else
    ⟨c, b + (2 * t - 1) * (d - b)⟩) ?_ (by norm_num) (by norm_num) fun s t h ↦ ?_
  · refine Continuous.if_le ((continuous_row b).comp (by fun_prop))
      ((continuous_column c).comp (by fun_prop)) continuous_subtypeVal continuous_const
      fun t ht ↦ ?_
    simp [ht]
  · dsimp only at h
    refine Subtype.ext ?_
    split_ifs at h with hs ht ht <;> simp only [Plane.mk.injEq, add_right_inj, and_true,
      true_and] at h
    · linarith [mul_right_cancel₀ hac' h]
    · have h₂ : (2 * (t : ℝ) - 1) * (d - b) = 0 := by linarith [h.2]
      have := (mul_eq_zero.1 h₂).resolve_right hbd'
      linarith
    · have h₂ : (2 * (s : ℝ) - 1) * (d - b) = 0 := by linarith [h.2]
      have := (mul_eq_zero.1 h₂).resolve_right hbd'
      linarith
    · linarith [mul_right_cancel₀ hbd' h]

/-! ### Local π-bases -/

/-- A nonempty open set has a point whose coordinates avoid given finite sets. -/
private theorem exists_avoid {U : Set Plane} (hU : IsOpen U) (hne : U.Nonempty) (F : Finset ℝ) :
    ∃ p ∈ U, p.fst ∉ F ∧ p.snd ∉ F := by
  have key {V : Set ℝ} (hV : IsOpen V) {a : ℝ} (ha : a ∈ V) : ∃ x ∈ V, x ∉ F := by
    obtain ⟨x, hx, hxF⟩ := ((infinite_of_mem_nhds a (hV.mem_nhds ha)).sdiff
      F.finite_toSet).nonempty
    exact ⟨x, hx, hxF⟩
  obtain ⟨⟨a, b⟩, hab⟩ := hne
  obtain ⟨x, hx, hxF⟩ := key (hU.preimage (continuous_row b)) hab
  obtain ⟨y, hy, hyF⟩ := key (hU.preimage (continuous_column x)) hx
  exact ⟨⟨x, y⟩, hy, hxF, hyF⟩

private theorem not_countablePiCharacter : ¬ CountablePiCharacter Plane := by
  classical
  intro h
  obtain ⟨B, hB, hBc⟩ := h.out ⟨0, 0⟩
  obtain ⟨V₀, hV₀, -⟩ := hB.2 univ isOpen_univ (mem_univ _)
  obtain ⟨U, rfl⟩ := hBc.exists_eq_range ⟨V₀, hV₀⟩
  choose f hf hf₁ hf₂ using fun k ↦ exists_avoid (hB.1 (U k) ⟨k, rfl⟩).1 (hB.1 (U k) ⟨k, rfl⟩).2
  obtain ⟨D, hD₀, hD⟩ : ∃ D : ℕ → Finset ℝ, D 0 = {0} ∧
      ∀ k, D (k + 1) = insert (f k (D k)).fst (insert (f k (D k)).snd (D k)) :=
    ⟨fun k ↦ Nat.rec {0} (fun k D ↦ insert (f k D).fst (insert (f k D).snd D)) k, rfl,
      fun _ ↦ rfl⟩
  have hDm : Monotone D := monotone_nat_of_le_succ fun k ↦ by
    rw [hD]
    exact (Finset.subset_insert _ _).trans (Finset.subset_insert _ _)
  set p : ℕ → Plane := fun k ↦ f k (D k)
  have h0 (k : ℕ) : (0 : ℝ) ∈ D k := hDm (Nat.zero_le k) (by simp [hD₀])
  have h₁ {i k : ℕ} (hik : i < k) : (p i).fst ∈ D k ∧ (p i).snd ∈ D k := by
    constructor <;> refine hDm (Nat.succ_le_of_lt hik) ?_ <;> rw [Nat.succ_eq_add_one, hD]
    · exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have hfst {i k : ℕ} (h : (p i).fst = (p k).fst) : i = k := by
    rcases lt_trichotomy i k with hik | hik | hik
    · exact (hf₁ k (D k) (h ▸ (h₁ hik).1)).elim
    · exact hik
    · exact (hf₁ i (D i) (h ▸ (h₁ hik).1)).elim
  have hsnd {i k : ℕ} (h : (p i).snd = (p k).snd) : i = k := by
    rcases lt_trichotomy i k with hik | hik | hik
    · exact (hf₂ k (D k) (h ▸ (h₁ hik).2)).elim
    · exact hik
    · exact (hf₂ i (D i) (h ▸ (h₁ hik).2)).elim
  have hW : IsOpen (range p)ᶜ := by
    refine isOpen_of_lines (fun b ↦ ?_) fun a ↦ ?_
    · refine (Set.Subsingleton.isClosed (s := {a | (⟨a, b⟩ : Plane) ∈ range p}) ?_).isOpen_compl
      rintro a ⟨i, hi⟩ a' ⟨k, hk⟩
      obtain rfl : i = k := hsnd (by rw [hi, hk])
      exact congrArg Plane.fst (hi.symm.trans hk)
    · refine (Set.Subsingleton.isClosed (s := {b | (⟨a, b⟩ : Plane) ∈ range p}) ?_).isOpen_compl
      rintro b ⟨i, hi⟩ b' ⟨k, hk⟩
      obtain rfl : i = k := hfst (by rw [hi, hk])
      exact congrArg Plane.snd (hi.symm.trans hk)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hB.2 _ hW (by
    rintro ⟨k, hk⟩
    refine hf₁ k (D k) ?_
    rw [show f k (D k) = ⟨0, 0⟩ from hk]
    exact h0 k)
  exact hk (hf k (D k)) ⟨k, rfl⟩

open FrontierMined in
/-- An arc connected space with a countable weak base at each point need not have countable
π-character. -/
theorem op11403 : RankedTriple0628 :=
  ⟨Plane, inferInstance, inferInstance, not_countablePiCharacter, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CrossPlane
