/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Approximation
public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Thin

/-!
# Simultaneous null limits with selective ultrafilters

A countable list of equations may use the same ultrafilter many times.
Approximate finitely many equations for that ultrafilter at once and
reserve all these entries at later steps. Gaps in the selected sets keep
the list of previously reserved entries within a known finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Wallace Wallace.FusionSchedule Wallace.LocalFusion PowerSpectrum

variable {I J G : Type} [AddCommGroup G]

theorem solve_blocks {x : G} (hx : x ≠ 0)
    (A C : ℕ → Set G) (hA : ∀ l, (A l).Finite) (hC : ∀ l, (C l).Finite)
    (hxA : ∀ l, x ∈ A l) (hkeep : ∀ l j, l < j → C l ⊆ A j)
    (he : ∀ g, ∀ᶠ l in atTop, g ∈ A l)
    (hs : ∀ l, ∀ φ : G →+ UnitAddCircle, ∃ ψ : G →+ UnitAddCircle,
      (∀ y ∈ A l, dist (φ y) (ψ y) ≤ stageError l) ∧ ∀ y ∈ C l, ‖ψ y‖ ≤ stageError l) :
    ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧ ∀ l, ∀ y ∈ C l, ‖φ y‖ ≤ 2 * stageError l := by
  classical
  obtain ⟨ψ, hψ⟩ := MixedGroups.initial_character hx
  choose f ho hn using hs
  let φ : ℕ → G →+ UnitAddCircle := Nat.rec ψ f
  let R : FusionRun G := {
    character := φ
    guardSet := fun l ↦ (hA l).toFinset
    retained := fun l ↦ (hC l).toFinset
    eventually_protected := fun g ↦ by simpa only [Finite.mem_toFinset] using he g
    protected_step := fun l g hg ↦ ho l (φ l) g ((hA l).mem_toFinset.mp hg)
    retained_at_stage := fun l g hg ↦ hn l (φ l) g ((hC l).mem_toFinset.mp hg)
    retained_protected := fun l _ hg j hj ↦ (hA j).mem_toFinset.mpr
      (hkeep l j hj ((hC l).mem_toFinset.mp hg)) }
  refine ⟨R.limitCharacter, ?_, fun l y hy ↦
    R.norm_limitCharacter_le_of_mem_retained l ((hC l).mem_toFinset.mpr hy)⟩
  intro hz
  have h := R.dist_limitCharacter_le_initial x fun l ↦ (hA l).mem_toFinset.mpr (hxA l)
  rw [hz, dist_zero_right, tsum_stageError] at h
  exact hψ.not_ge h

theorem solve [Countable J] [Countable G] {x : G} (hx : x ≠ 0)
    (P : Labels I) (d : J → I) (s : J → ℕ → G)
    (S : I → AddSubgroup (ℕ → G)) (hm : ∀ j, s j ∈ S (d j))
    (h : ∀ i, Escapes (P.p i) (S i)) :
    ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧
      ∀ j, Tendsto (φ ∘ s j) (P.p (d j)) (𝓝 0) := by
  classical
  let D := range d
  have : Countable D := (countable_range _).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  obtain ⟨g, hg⟩ := exists_surjective_nat G
  let initial (k : ℕ) := {j | e j ≤ k}
  have hf k : (initial k).Finite := (finite_Iic k).preimage he.injOn
  let rows (i : D) (k : ℕ) := s '' {j | j ∈ initial k ∧ d j = i.val}
  have hfin i k : (rows i k).Finite := Set.Finite.image _ ((hf k).subset fun _ hz ↦ hz.1)
  let base (l : ℕ) := insert x (g '' Set.Iic l)
  have hb l : (base l).Finite := ((finite_Iic l).image g).insert _
  let past (l : ℕ) := base l ∪ ⋃ n < l, (fun j ↦ s j n) '' initial l
  have hp l : (past l).Finite :=
    (hb l).union ((finite_Iio l).biUnion fun n _ ↦ (hf l).image _)
  let R (i : D) (l n : ℕ) := ∀ φ : G →+ UnitAddCircle, ∃ ψ : G →+ UnitAddCircle,
    (∀ y ∈ past l, dist (φ y) (ψ y) ≤ stageError l) ∧
      ∀ t ∈ rows i l, ‖ψ (t n)‖ ≤ stageError l
  have hr (i : D) (l : ℕ) : ∀ᶠ n in ((P.restrict D).p i : Filter ℕ), R i l n := by
    refine (h i.val).approx (hp l) (hfin i l) ?_ (stageError_pos l)
    rintro _ ⟨j, ⟨_, hd⟩, rfl⟩
    rw [← hd]
    exact hm j
  obtain ⟨W, k, hw, hkt, hk, htest, hu, hgap⟩ := (P.restrict D).thin R hr
  let C (l : ℕ) := {v : G | ∃ i : D, ∃ n ∈ W i, k n = l ∧ ∃ t ∈ rows i l, t n = v}
  have hsub (i : D) (n : ℕ) (hn : n ∈ W i) :
      C (k n) ⊆ (fun t ↦ t n) '' rows i (k n) := by
    rintro _ ⟨j, m, hm, he, t, ht, rfl⟩
    have hmn : m = n := by
      rcases lt_trichotomy m n with h | h | h
      · have := hgap j i m n hm hn h
        have := hk m
        omega
      · exact h
      have := hgap i j n m hn hm h
      have := hk n
      omega
    subst m
    obtain rfl := hu _ _ _ hm hn
    exact ⟨t, ht, rfl⟩
  have hc l : (C l).Finite := by
    rcases (C l).eq_empty_or_nonempty with he | ⟨v, i, n, hn, rfl, _⟩
    · rw [he]
      exact finite_empty
    exact ((hfin _ _).image _).subset (hsub i n hn)
  let A l := base l ∪ ⋃ j < l, C j
  have hA l : (A l).Finite :=
    (hb l).union ((finite_Iio l).biUnion fun j _ ↦ hc j)
  have he' (y : G) : ∀ᶠ l in atTop, y ∈ A l := by
    obtain ⟨n, rfl⟩ := hg y
    filter_upwards [eventually_ge_atTop n] with l hl
    exact Or.inl (mem_insert_of_mem _ (mem_image_of_mem _ hl))
  have hstep l (φ : G →+ UnitAddCircle) : ∃ ψ : G →+ UnitAddCircle,
      (∀ y ∈ A l, dist (φ y) (ψ y) ≤ stageError l) ∧ ∀ y ∈ C l, ‖ψ y‖ ≤ stageError l := by
    rcases (C l).eq_empty_or_nonempty with h0 | ⟨v, i, n, hn, rfl, _⟩
    · exact ⟨φ, by simp [h0, (stageError_pos l).le]⟩
    obtain ⟨ψ, ho, hz⟩ := htest i n hn φ
    refine ⟨ψ, fun y hy ↦ ho _ ?_, fun y hy ↦ ?_⟩
    · rcases hy with hb | hc
      · exact Or.inl hb
      obtain ⟨j, hj, b, m, hm, heq, t, ⟨z, ⟨hz, _⟩, rfl⟩, rfl⟩ := mem_iUnion₂.mp hc
      have hmn : m < n := by
        rcases lt_trichotomy m n with h | h | h
        · exact h
        · subst m; omega
        have := hgap i b n m hn hm h
        have := hk n
        omega
      exact Or.inr (mem_iUnion₂.mpr ⟨m, hgap _ _ _ _ hm hn hmn, z,
        (show e z ≤ j from hz).trans hj.le, rfl⟩)
    obtain ⟨t, ht, rfl⟩ := hsub i n hn hy
    exact hz _ ht
  obtain ⟨φ, hφ, hlim⟩ := solve_blocks hx A C hA hc (fun _ ↦ Or.inl (mem_insert _ _))
    (fun l j h _ hy ↦ Or.inr (mem_iUnion₂.mpr ⟨l, h, hy⟩)) he' hstep
  refine ⟨φ, hφ, fun j ↦ ?_⟩
  let i : D := ⟨d j, mem_range_self _⟩
  have hW : W i ∈ P.p (d j) := hw i
  have ht : Tendsto (fun n ↦ 2 * stageError (k n)) (P.p (d j)) (𝓝 0) := by
    simpa using ((tendsto_stageError.comp hkt).mono_left (P.tails (d j))).const_mul 2
  refine tendsto_zero_iff_norm_tendsto_zero.mpr
    (squeeze_zero' (.of_forall fun _ ↦ norm_nonneg _) ?_ ht)
  filter_upwards [hW, (P.tails (d j)) (hkt (eventually_ge_atTop (e j)))] with n hn hge
  exact hlim _ _ ⟨i, n, hn, rfl, s j, ⟨j, ⟨hge, rfl⟩, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
