/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Avoidance
public import TopologyByExample.Theorems.HausdorffKMenger.Samples
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.TypeStar

/-!
# Choosing the labels of one binary tree level

Each position has a nonempty open set of possible parameters. Handle
one position at a time. The earlier coordinates of a tuple are read
from distinct other positions, so after extending the tuple we can
change the parameter at the new position independently of them.
Finitely many refinements cover all prior labels under the given bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

variable {X Z J : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- Countably many copies of a space of countable π-weight still have
countable π-weight. -/
theorem countable_pi_copies [hp : CountablePiWeight Z] : CountablePiWeight (ℕ × Z) := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  have : Countable B := hc.to_subtype
  let A (p : ℕ × B) := ({p.1} : Set ℕ) ×ˢ p.2.val
  refine ⟨range A, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨⟨k, b⟩, rfl⟩
    exact ⟨(isOpen_discrete _).prod (ho _ b.property).1,
      (singleton_nonempty k).prod (ho _ b.property).2⟩
  rintro U hu ⟨⟨k, z⟩, hz⟩
  obtain ⟨b, hb, hs⟩ := hr _ (hu.preimage (continuous_const.prodMk continuous_id :
    Continuous (fun y : Z ↦ (k, y)))) ⟨z, hz⟩
  refine ⟨_, mem_range_self (k, ⟨b, hb⟩), ?_⟩
  rintro ⟨i, y⟩ ⟨hi, hy⟩
  change i = k at hi
  subst i
  exact hs hy

/-- The total image over every nonempty open region has no compact bound. -/
@[expose] def Varies (f : ℕ × Z → X) : Prop :=
  ∀ U : Set Z, IsOpen U → U.Nonempty → ∀ K : Set X, IsCompact K →
    ∃ n, ∃ z ∈ U, f (n, z) ∉ K

namespace Tests

variable {f : ℕ × Z → X} (T : Tests f)

/-- At position t, appending the point with label m forces a decrease for
the first d + 1 tests, on tuples read at other positions with labels below b. -/
@[expose] def AtPosition (d b : ℕ) (t : J) (m : ℕ) (a : J → Z) : Prop :=
  ∀ r ≤ d, ∀ h ≤ d, ∀ k : Fin r → ℕ, (∀ i, k i < b) →
    ∀ e : Fin r → J, Function.Injective e → (∀ i, e i ≠ t) →
      T.Drops h (coords e k a) (m, a t)

private abbrev Query (d b : ℕ) (t : J) :=
  {q : (r : Fin (d + 1)) × Fin (d + 1) × (Fin r.val → Fin b) × (Fin r.val → J) //
    Function.Injective q.2.2.2 ∧ ∀ i, q.2.2.2 i ≠ t}

variable [T2Space X] [T2Space Z] [CompactSpace Z] [CountablePiWeight Z] [Finite J]

private theorem one_position (hf : Continuous f) (ht : T.Pruned) (hvar : Varies f)
    (d b : ℕ) (t : J) {U : Set (J → Z)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ (m : ℕ) (V : Set (J → Z)), V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧
      ∀ a ∈ V, T.AtPosition d b t m a := by
  classical
  have : CountablePiWeight (ℕ × Z) := countable_pi_copies
  obtain ⟨a, ha⟩ := hne
  obtain ⟨O, ho, hs⟩ := isOpen_pi_iff'.mp hu a ha
  let Y := (univ : Set J).pi O
  let P := (Prod.snd : ℕ × Z → Z) ⁻¹' O t
  have hy : IsOpen Y := isOpen_set_pi finite_univ fun j _ ↦ (ho j).1
  have hp : ∀ K : Set X, IsCompact K → ¬ f '' P ⊆ K := by
    intro K hK h
    obtain ⟨n, z, hz, hm⟩ := hvar _ (ho t).1 ⟨_, (ho t).2⟩ K hK
    exact hm (h (mem_image_of_mem f (show (n, z) ∈ P from hz)))
  let h (q : Query d b t) := q.val.2.1.val
  let r (q : Query d b t) := q.val.1.val
  let k (q : Query d b t) (i : Fin (r q)) := (q.val.2.2.1 i).val
  let e (q : Query d b t) : Fin (r q) → J := q.val.2.2.2
  obtain ⟨W, hw, how, ⟨w, hww⟩, V, hv, hov, ⟨⟨m, z⟩, hmz⟩, hdrop⟩ :=
    T.refine_extensions hf ht h r (fun q ↦ coords (e q) (k q))
      (fun _ ↦ continuous_coords _ _) (fun q ↦ isOpenMap_coords q.property.1 _) hy
      ⟨a, fun j _ ↦ (ho j).2⟩ ((ho t).1.preimage continuous_snd) hp
  let old (y : J → Z) := Function.update y t (w t)
  let new (y : J → Z) := (m, y t)
  have hold : Continuous old := continuous_id.update t continuous_const
  have hnew : Continuous new := continuous_const.prodMk (continuous_apply t)
  refine ⟨m, old ⁻¹' W ∩ new ⁻¹' V, ?_, (how.preimage hold).inter (hov.preimage hnew),
    ⟨Function.update w t z, ?_, ?_⟩, ?_⟩
  · rintro y ⟨hw', hv'⟩
    refine hs fun j _ ↦ ?_
    by_cases hj : j = t
    · subst j
      exact hv hv'
    have hi := hw hw' j trivial
    change Function.update y t (w t) j ∈ O j at hi
    rwa [Function.update_of_ne hj] at hi
  · simpa only [mem_preimage, old, Function.update_idem, Function.update_eq_self] using hww
  · simpa only [mem_preimage, new, Function.update_self] using hmz
  rintro y ⟨hy, hy'⟩ l hl i hi g hg u hu hn
  let q : Query d b t := ⟨⟨⟨l, Nat.lt_succ_of_le hl⟩, ⟨i, Nat.lt_succ_of_le hi⟩,
    (fun j ↦ ⟨g j, hg j⟩), u⟩, hu, hn⟩
  have heq : coords (e q) (k q) (old y) = coords u g y := by
    funext j
    exact Prod.ext rfl (Function.update_of_ne (hn j) _ _)
  rw [← heq]
  exact hdrop q (old y) hy (new y) hy'

private theorem positions (hf : Continuous f) (ht : T.Pruned) (hvar : Varies f)
    (d b : ℕ) {S : Set J} (hs : S.Finite) {U : Set (J → Z)} (hu : IsOpen U)
    (hne : U.Nonempty) :
    ∃ (m : J → ℕ) (V : Set (J → Z)), V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧
      ∀ t ∈ S, ∀ a ∈ V, T.AtPosition d b t (m t) a := by
  classical
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨fun _ ↦ 0, U, subset_rfl, hu, hne, fun _ h ↦ h.elim⟩
  | @insert t S hnot _ ih =>
    obtain ⟨m, V, hv, hov, hnv, hstep⟩ := ih
    obtain ⟨k, W, hw, how, hnw, ht⟩ := T.one_position hf ht hvar d b t hov hnv
    refine ⟨Function.update m t k, W, hw.trans hv, how, hnw, ?_⟩
    rintro s (rfl | hs) a ha
    · rw [Function.update_self]
      exact ht a ha
    rw [Function.update_of_ne (show s ≠ t by rintro rfl; exact hnot hs)]
    exact hstep s hs a (hw ha)

/-- Label all positions and shrink their open sets so the required decreases
hold for arbitrary points chosen from the resulting closures. -/
theorem level (hf : Continuous f) (ht : T.Pruned) (hvar : Varies f) (d b : ℕ)
    (A : J → Set Z) (ha : ∀ j, IsOpen (A j) ∧ (A j).Nonempty) :
    ∃ (m : J → ℕ) (O : J → Set Z),
      (∀ j, IsOpen (O j) ∧ (O j).Nonempty ∧ closure (O j) ⊆ A j) ∧
      ∀ t (a : J → Z), (∀ j, a j ∈ closure (O j)) → T.AtPosition d b t (m t) a := by
  choose x hx using fun j ↦ (ha j).2
  obtain ⟨m, V, hv, hov, ⟨y, hy⟩, hstep⟩ := T.positions hf ht hvar d b
    (finite_univ (α := J)) (isOpen_set_pi finite_univ fun j _ ↦ (ha j).1)
    ⟨x, fun j _ ↦ hx j⟩
  obtain ⟨W, hw, hs⟩ := isOpen_pi_iff'.mp hov y hy
  choose K hk hy' hsub using fun j ↦ exists_compact_subset ((hw j).1.inter (ha j).1)
    (show y j ∈ W j ∩ A j from ⟨(hw j).2, hv hy j trivial⟩)
  have hcl (j) : closure (interior (K j)) ⊆ W j ∩ A j :=
    (closure_minimal interior_subset (hk j).isClosed).trans (hsub j)
  refine ⟨m, fun j ↦ interior (K j), fun j ↦
    ⟨isOpen_interior, ⟨y j, hy' j⟩, (hcl j).trans inter_subset_right⟩, ?_⟩
  exact fun t a ha ↦ hstep t trivial a (hs fun j _ ↦ (hcl j (ha j)).1)

end Tests

end TopologyByExample.CoverGames.Hausdorff
