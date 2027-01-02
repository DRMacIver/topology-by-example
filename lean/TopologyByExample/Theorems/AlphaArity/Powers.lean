/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Family
public import TopologyByExample.Theorems.AlphaArity.Order

/-!
# The first failure of α₄ in arbitrary powers

Every non-indiscrete α₄ space has a first bad power, of size between two
and the bounding number. Under 𝔭 = 𝔠 this is exact even for countable Hausdorff
almost discrete spaces in the fourth gap. Use all proper subsets of a set
of the desired cardinality as faces. An incompatible choice of branches
is then a surjection onto that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

/-- In any non-indiscrete α₄ space there is a first failure of α₄ in the
powers, at a cardinal strictly above one and at most the bounding number. -/
theorem first_failure {X : Type*} [TopologicalSpace X] [Nonempty X] [NontrivialTopology X]
    (hx : Space .four X) :
    ∃ κ : Cardinal.{0}, 1 < κ ∧ κ ≤ boundingNumber ∧
      ∀ J : Type, Space .four (J → X) ↔ #J < κ := by
  let B := {μ : Cardinal.{0} | ¬Space .four (μ.out → X)}
  have hb : boundingNumber ∈ B := fun h ↦ (small_of_four h).not_ge (mk_out _).ge
  have hk : sInf B ∈ B := csInf_mem ⟨_, hb⟩
  refine ⟨sInf B, lt_of_not_ge ?_, csInf_le (OrderBot.bddBelow B) hb, fun J ↦ ?_⟩
  · intro he
    have h1 := (space_iff (Homeomorph.piUnique fun _ : Fin 1 ↦ X)).mpr hx
    exact hk (of_larger_power (by rw [mk_out, mk_fin, Nat.cast_one]; exact he) h1)
  refine ⟨fun h ↦ lt_of_not_ge fun he ↦ hk (of_larger_power ((mk_out _).le.trans he) h), ?_⟩
  exact fun he ↦ by_contra fun hn ↦ he.not_ge (csInf_le (OrderBot.bddBelow B)
    (show #J ∈ B from fun h ↦ hn (of_larger_power (mk_out _).ge h)))

private theorem proper_faces (V J : Type) [Nonempty V] :
    Compatible {A : Set V | A ≠ univ} (fun _ : J ↦ univ) ↔ #J < #V := by
  constructor
  · intro h
    by_contra! he
    obtain ⟨e⟩ := he
    exact h (invFun e) (fun _ ↦ trivial) (range_eq_univ.mpr (invFun_surjective e.injective))
  exact fun h _ _ he ↦ h.not_ge (mk_le_of_surjective (range_eq_univ.mp he))

/-- Realize every possible first failure of α₄ by a countable Hausdorff
almost discrete strongly Fréchet space failing α₃. The other three
convergence properties agree with α₄ in the countable powers. -/
theorem realize_cutoff (h : pseudoIntersectionNumber = 𝔠)
    {κ : Cardinal.{0}} (hk : 1 < κ) (hu : κ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∀ J : Type,
      Outcome J (J → X) (#J < κ) := by
  have : Nontrivial κ.out := one_lt_iff_nontrivial.mp (by rwa [mk_out])
  let K := {A : Set κ.out | A ≠ univ}
  have hd : IsLowerSet K := by
    intro B A hAB hB he
    exact hB (eq_univ_of_univ_subset (he ▸ hAB))
  obtain ⟨X, t, hw, hp⟩ := realize_family h ((mk_out _).le.trans hu)
    (show ∅ ∈ K from empty_ne_univ) hd singleton_ne_univ
  refine ⟨X univ, t _, hw _ univ_nonempty, fun J ↦
    (hp J (fun _ ↦ univ) (fun _ ↦ univ_nonempty)).congr ?_⟩
  rw [proper_faces, mk_out]
  exact and_iff_right_of_imp fun hJ ↦ hJ.trans_le hu

/-- For any prescribed integer k ≥ 2 all smaller powers can be strongly
Fréchet–Urysohn with failure of α₄ and sequentiality from k onwards.
Countable strong fan tightness persists through the countable power. -/
theorem finite_cutoff (h : pseudoIntersectionNumber = 𝔠) (k : ℕ) (hk : 2 ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧
      (∀ m : ℕ, m < k → StronglyFrechetUrysohn (Fin m → X)) ∧
      (∀ m : ℕ, k ≤ m → ¬Space .four (Fin m → X) ∧ ¬SequentialSpace (Fin m → X)) ∧
      FanTightness .one (ℕ → X) := by
  have h1 : 1 < (k : Cardinal.{0}) := by exact_mod_cast (show 1 < k from hk)
  obtain ⟨X, t, hw, hp⟩ := realize_cutoff h h1 (nat_lt_continuum k).le
  refine ⟨X, t, hw, fun m hm ↦ (hp _).strong.mpr ⟨inferInstance, ?_⟩, ?_,
    (hp _).fan.mpr inferInstance⟩
  · rw [mk_fin]
    exact_mod_cast hm
  intro m hm
  have hn : ¬#(Fin m) < k := by rw [mk_fin, not_lt]; exact_mod_cast hm
  exact ⟨fun ht ↦ hn ((hp _).four.mp ht), fun ht ↦ hn ((hp _).sequential.mp ht).2⟩

/-- All finite powers can have α₄ with the countable power the first failure. -/
theorem countable_cutoff (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∀ J : Type,
      Outcome J (J → X) (Finite J) := by
  simpa only [mk_lt_aleph0_iff] using realize_cutoff h one_lt_aleph0 aleph0_le_continuum

/-! ## Restriction to countable powers -/

/-- The countable power can be strongly Fréchet in the fourth gap.
In fact α₄ can persist right up to the continuum. -/
theorem all_countable (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∀ J : Type,
      Outcome J (J → X) (#J < 𝔠) :=
  realize_cutoff h (one_lt_aleph0.trans aleph0_lt_continuum) le_rfl

/-- Exact classification on the countable cardinals, with the same
pattern for all four convergence properties. The necessity for α₄ alone
holds without extra hypotheses, by `initial_of_powers`. -/
theorem spectrum (h : pseudoIntersectionNumber = 𝔠) (p : Cardinal.{0} → Prop) :
    (∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∀ (J : Type) [Countable J],
      Outcome J (J → X) (p (#J))) ↔ Initial p := by
  constructor
  · rintro ⟨X, t, hw, hp⟩
    exact initial_of_powers hw.gap.1 fun J _ ↦ (hp J).four
  intro hp
  rcases hp.cases with hall | ⟨κ, hk, hω, hκ⟩
  · obtain ⟨X, t, hw, hs⟩ := all_countable h
    exact ⟨X, t, hw, fun J _ ↦ (hs J).congr
      (iff_of_true (mk_le_aleph0.trans_lt aleph0_lt_continuum) (hall _ mk_le_aleph0))⟩
  obtain ⟨X, t, hw, hs⟩ := realize_cutoff h hk (hω.trans aleph0_le_continuum)
  exact ⟨X, t, hw, fun J _ ↦ (hs J).congr (hκ _ mk_le_aleph0).symm⟩

end TopologyByExample.Alpha.Arity
