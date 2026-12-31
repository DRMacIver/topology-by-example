/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeCodes
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.Regular
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Counting branches by cluster points or traces

Suppose that a countable family has the property that disjoint parts have disjoint
closures. Each sequence of labels gives a sequence in the family. Choose one cluster
point per sequence and colour the points on each branch by the successive bits.

A common point of the closures of the two colours determines the entire branch.
When the closures are disjoint, normality gives a separating open set whose trace on
the countable family determines the branch instead.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type} [LinearOrder I]

/-- The closures of disjoint parts of an indexed family are disjoint. -/
def Separates {D : Type} (x : D → X) : Prop :=
  ∀ S T : Set D, Disjoint S T → Disjoint (closure (x '' S)) (closure (x '' T))

/-- Taking a subfamily preserves separation of disjoint parts by their closures. -/
theorem Separates.comp {D E : Type} {a : D → X} (ha : Separates a)
    {e : E → D} (he : Function.Injective e) : Separates (a ∘ e) := by
  intro S T h
  rw [Set.image_comp, Set.image_comp]
  exact ha _ _ (disjoint_image_of_injective he h)

private def side (x : Label → X) (b : Label → Bool) (v : Bool) : Set X :=
  closure (x '' {t | b t = v})

variable {x : Label → X} {p : (ℕ → Label) → X}

private theorem side_unique (hx : Separates x) {y : X} {b : Label → Bool} {v w : Bool}
    (h : y ∈ side x b v) (h' : y ∈ side x b w) : v = w := by
  by_contra hne
  have hd : Disjoint {t | b t = v} {t | b t = w} :=
    disjoint_left.mpr fun _ hv hw ↦ hne (Eq.trans (Eq.symm hv) hw)
  exact disjoint_left.mp (hx _ _ hd) h h'

private theorem mem_side (hp : ∀ z, MapClusterPt (p z) atTop (x ∘ z))
    {z : ℕ → Label} {b : Label → Bool} {v : Bool}
    (h : ∀ᶠ n in atTop, b (z n) = v) : p z ∈ side x b v :=
  isClosed_closure.mem_of_mapClusterPt (hp z)
    (h.mono fun _ he ↦ subset_closure (mem_image_of_mem _ he))

private theorem continuum_le (hx : Separates x)
    (hp : ∀ z, MapClusterPt (p z) atTop (x ∘ z)) : 𝔠 ≤ #X := by
  let z (a : ℕ → Bool) (n : ℕ) : Label := ⟨n, initial a n, fun _ ↦ false⟩
  let b (i : ℕ) (t : Label) := if h : i < t.1 then t.2.1 ⟨i, h⟩ else false
  have ht (a : ℕ → Bool) (i : ℕ) : p (z a) ∈ side x (b i) (a i) := by
    apply mem_side hp
    filter_upwards [eventually_gt_atTop i] with n hn
    exact dite_eq_left hn
  have hi : Function.Injective (p ∘ z) := by
    intro a a' he
    funext i
    exact side_unique hx (ht a i) ((show p (z a) = p (z a') from he).symm ▸ ht a' i)
  simpa only [mk_arrow, mk_bool, lift_uzero, mk_nat, two_power_aleph0, lift_continuum] using
    lift_mk_le_lift_mk_of_injective hi

private theorem trace_or_point [NormalSpace X] (c : Coding I) (hx : Separates x)
    (hp : ∀ z, MapClusterPt (p z) atTop (x ∘ z)) (f : I → Bool) :
    (∃ S : Set Label, ∀ i, p (c.node f i) ∈ closure (x '' S) ↔ f i = true) ∨
      ∃ y : X, ∀ i, y ∈ side x (c.after i) (f i) := by
  let F (v : Bool) := closure ((p ∘ c.node f) '' {i | f i = v})
  have hit (i : I) : p (c.node f i) ∈ F (f i) :=
    subset_closure (mem_image_of_mem _ (show i ∈ {j | f j = f i} from rfl))
  by_cases hd : Disjoint (F true) (F false)
  · obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation isClosed_closure isClosed_closure hd
    left
    refine ⟨x ⁻¹' U, fun i ↦ ?_⟩
    have hi := hit i
    cases he : f i with
    | false =>
      rw [he] at hi
      refine ⟨fun hs ↦ ?_, Bool.noConfusion⟩
      obtain ⟨_, hy, t, ht, rfl⟩ := mem_closure_iff.mp hs _ hv (hV hi)
      exact (disjoint_left.mp h ht hy).elim
    | true =>
      rw [he] at hi
      refine ⟨fun _ ↦ rfl, fun _ ↦ ?_⟩
      rw [image_preimage_eq_inter_range]
      exact hu.inter_closure ⟨hU hi, isClosed_closure.mem_of_mapClusterPt (hp _)
        (Eventually.of_forall fun _ ↦ subset_closure (mem_range_self _))⟩
  obtain ⟨y, hy, hy'⟩ := not_disjoint_iff.mp hd
  right
  refine ⟨y, fun i ↦ ?_⟩
  have sub (v : Bool) : F v ⊆ side x (c.before f i) v ∪ side x (c.after i) (f i) := by
    refine closure_minimal (image_subset_iff.mpr fun j hj ↦ ?_)
      (isClosed_closure.union isClosed_closure)
    change f j = v at hj
    obtain h | h := le_or_gt j i
    · exact Or.inl (hj ▸ mem_side hp (c.before_eq f i j h))
    · exact Or.inr (mem_side hp (c.after_eq f i j h))
  by_contra hn
  exact Bool.noConfusion (side_unique hx ((sub _ hy).resolve_right hn)
    ((sub _ hy').resolve_right hn))

private theorem count_branches [WellFoundedLT I] [NormalSpace X]
    (c : Coding I) (hx : Separates x) (hp : ∀ z, MapClusterPt (p z) atTop (x ∘ z)) :
    Nonempty ((I → Bool) ↪ (Set Label ⊕ X)) := by
  let P (f : I → Bool) : Set Label ⊕ X → Prop
    | .inl S => ∀ i, p (c.node f i) ∈ closure (x '' S) ↔ f i = true
    | .inr y => ∀ i, y ∈ side x (c.after i) (f i)
  have exists_witness (f : I → Bool) : ∃ w, P f w := by
    rcases trace_or_point c hx hp f with ⟨S, h⟩ | ⟨y, h⟩
    · exact ⟨.inl S, h⟩
    · exact ⟨.inr y, h⟩
  choose w hw using exists_witness
  refine ⟨⟨w, fun f g he ↦ ?_⟩⟩
  have hf := hw f
  have hg := hw g
  rw [← he] at hg
  cases h : w f <;> rw [h] at hf hg
  · by_contra hne
    obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min {j | f j ≠ g j}
      (not_forall.mp (mt funext hne))
    have heq := c.agree f g i fun j hj ↦ by_contra fun hfg ↦ hm j hfg hj
    have hh := hf i
    rw [heq] at hh
    exact hi (Bool.eq_iff_iff.mpr (hh.symm.trans (hg i)))
  · exact funext fun i ↦ side_unique hx (hf i) (hg i)

/-- A well-ordered coding gives a cardinal lower bound in any countably compact normal space
with a sequence whose disjoint parts have disjoint closures. -/
theorem power_le_of_sequence [WellFoundedLT I] [NormalSpace X] [CountablyCompactSpace X]
    (c : Coding I) {a : ℕ → X} (ha : Separates a) : lift.{u} (2 ^ #I) ≤ #X := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Label
  let x := a ∘ e
  have hx : Separates x := ha.comp he
  choose p _ hp using fun z : ℕ → Label ↦ isClosed_univ.isCountablyCompact.seq_clusterPt
    (x ∘ z) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨w⟩ := count_branches c hx hp
  have hb := lift_mk_le_lift_mk_of_injective w.injective
  rw [mk_arrow, mk_bool, lift_uzero, lift_uzero, mk_sum, mk_set, lift_uzero, lift_uzero] at hb
  have hc := continuum_le hx hp
  refine hb.trans (add_le_of_le (aleph0_le_continuum.trans hc) (le_trans ?_ hc) le_rfl)
  rw [lift_power, lift_ofNat, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (lift_le_aleph0.mpr mk_le_aleph0)

end TopologyByExample.ExtremalTree
