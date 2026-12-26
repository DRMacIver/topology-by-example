/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Colours
public import TopologyByExample.Spaces.PairAction.Incidence
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The topology of the finite colours

At each vertex a basic neighbourhood allows the colours at finitely many
coordinates to get smaller. Every pair of distinct vertices lies in a bad
set, where the two singleton colours give disjoint neighbourhoods. At
all coordinates the word action permutes the tests.

At one coordinate a bad set exhibits every singleton colour. The closures
of the corresponding basic neighbourhoods cannot all meet since no colour
allows every value. A good set misses a singleton at every coordinate.
Omitting the corresponding value gives a colour meeting each of the
colours seen on the set. Independence of the finite prescriptions now
gives a point in all the prescribed closures.

The word permutations act transitively on ordered pairs. Since every
homeomorphism preserves the family detected by common closure, its values
at the six anchors determine it. This gives only countably many choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PairAction

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [Config]

/-- A basic neighbourhood at x, specified by finitely many coordinates. -/
def tube (x : X) (s : Finset Coord) : Set X :=
  {y | ∀ p ∈ s, values p y ⊆ values p x}

/-- The centre lies in the prescribed neighbourhood. -/
theorem tube_self (x : X) (s : Finset Coord) : x ∈ tube x s := fun _ _ ↦ Finset.Subset.refl _

/-- The finite-coordinate topology. -/
@[instance_reducible] def topology : TopologicalSpace X := by
  classical
  exact {
    IsOpen := fun U ↦ ∀ x ∈ U, ∃ s : Finset Coord, tube x s ⊆ U
    isOpen_univ := fun x _ ↦ ⟨∅, subset_univ _⟩
    isOpen_inter := by
      intro U V hu hv x hx
      obtain ⟨s, hs⟩ := hu x hx.1
      obtain ⟨t, ht⟩ := hv x hx.2
      exact ⟨s ∪ t, fun y hy ↦
        ⟨hs (fun _ hp ↦ hy _ (Finset.mem_union_left _ hp)),
          ht (fun _ hp ↦ hy _ (Finset.mem_union_right _ hp))⟩⟩
    isOpen_sUnion := by
      intro S hS x hx
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      obtain ⟨s, hs⟩ := hS U hu x hx
      exact ⟨s, hs.trans (subset_sUnion_of_mem hu)⟩ }

attribute [local instance] topology

/-- Every open neighbourhood contains a basic one. -/
theorem exists_tube {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ s, tube x s ⊆ U := ho x hx

/-- Basic neighbourhoods are open. -/
theorem open_tube (x : X) (s : Finset Coord) : IsOpen (tube x s) :=
  fun _ hy ↦ ⟨s, fun _ hz p hp ↦ (hz p hp).trans (hy p hp)⟩

/-- Any finite set can be extended to a bad set. -/
theorem bad_extension (s : Finset X) : ∃ b : Bad, s ⊆ b.val := by
  let t := s ∪ (Finset.range 8).image root
  have ht : 7 < t.card := by
    have hi : Function.Injective root := fun _ _ h ↦ congrArg Prod.fst h
    have hc : ((Finset.range 8).image root).card = 8 := by
      rw [Finset.card_image_of_injective _ hi, Finset.card_range]
    exact lt_of_lt_of_le (by rw [hc]; decide) (Finset.card_le_card Finset.subset_union_right)
  obtain ⟨n, hn⟩ := old_bound t
  let v := root (2 * n + 1)
  let u := insert v t
  have hu : ¬ Good u := by
    intro hg
    have hc : 7 < u.card := ht.trans_le (Finset.card_le_card (Finset.subset_insert ..))
    have hlo : ∀ w ∈ u, Low n w := by
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | h
      · simp [v, root, Low]
      · exact (hn w h).2
    have hroot : ∀ w ∈ u, w.1 < n ∨ w.1 = 2 * n + 1 := by
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | h
      · exact .inr rfl
      · exact .inl (hn w h).1
    have he : 2 * n + 1 < n := excludes_fresh hc hg hlo hroot v (Finset.mem_insert_self ..)
    omega
  exact ⟨⟨u, hu⟩, Finset.Subset.trans Finset.subset_union_left (Finset.subset_insert ..)⟩

/-- The identity translate at a member of a bad set has just one value. -/
theorem values_self {b : Bad} {v : X} (hv : v ∈ b.val) : values (b, unit) v = {v} :=
  paint_self b hv

/-- Singleton colours separate any two vertices. -/
theorem hausdorff : T2Space X := by
  classical
  constructor
  intro x y hxy
  obtain ⟨b, hb⟩ := bad_extension {x, y}
  let p : Coord := (b, unit)
  refine ⟨tube x {p}, tube y {p}, open_tube _ _, open_tube _ _, tube_self _ _, tube_self _ _,
    Set.disjoint_left.mpr fun z hzx hzy ↦ ?_⟩
  obtain ⟨a, ha⟩ := (paint_valid p.1 (p.2.val z)).1
  have hx : a ∈ values (b, unit) x := hzx p (Finset.mem_singleton_self _) ha
  have hy : a ∈ values (b, unit) y := hzy p (Finset.mem_singleton_self _) ha
  rw [values_self (hb (by simp))] at hx
  rw [values_self (hb (by simp))] at hy
  exact hxy ((Finset.mem_singleton.mp hx).symm.trans (Finset.mem_singleton.mp hy))

/-- Each word acts continuously. -/
theorem continuous_action (g : G) : Continuous g.val := by
  classical
  refine continuous_def.mpr fun U hu x hx ↦ ?_
  obtain ⟨s, hs⟩ := exists_tube hu (show g.val x ∈ U from hx)
  let q (p : Coord) : Coord := (p.1, comp p.2 g)
  refine ⟨s.image q, fun y hy ↦ hs ?_⟩
  exact fun p hp ↦ hy (q p) (Finset.mem_image_of_mem q hp)

/-- The group acts by homeomorphisms. -/
def action (g : G) : X ≃ₜ X :=
  ⟨g.val, continuous_action g, continuous_action (inv g)⟩

/-- Any choice of open neighbourhoods has closures with a common point. -/
def CommonClosure (s : Finset X) : Prop :=
  ∀ U : X → Set X, (∀ x ∈ s, IsOpen (U x)) → (∀ x ∈ s, x ∈ U x) →
    ∃ w, ∀ x ∈ s, w ∈ closure (U x)

private theorem good_of_common {s : Finset X} (h : CommonClosure s) : Good s := by
  classical
  by_contra hbad
  let b : Bad := ⟨s, hbad⟩
  let p : Coord := (b, unit)
  obtain ⟨w, hw⟩ := h (fun x ↦ tube x {p}) (fun _ _ ↦ open_tube _ _)
    (fun _ _ ↦ tube_self _ _)
  apply (paint_valid b w).2.2
  intro x hx
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hw x hx) _ (open_tube w {p})
    (tube_self _ _)
  obtain ⟨a, ha⟩ := (paint_valid b y).1
  have hh : a ∈ values (b, unit) x := hy' p (Finset.mem_singleton_self _) ha
  rw [values_self (b := b) hx] at hh
  rw [← Finset.mem_singleton.mp hh]
  exact hy p (Finset.mem_singleton_self _) ha

private theorem overlapping {s : Finset X} (hs : Good s) (p : Coord) :
    ∃ r : Colour p.1, ∀ x ∈ s, ∃ a ∈ r.val, a ∈ values p x := by
  obtain ⟨a, ha⟩ := missed_value p.1 (hs.image p.2)
  refine ⟨except p.1 a, fun x hx ↦ ?_⟩
  by_contra! h
  apply ha (p.2.val x) (Finset.mem_image_of_mem _ hx)
  obtain ⟨hn, hu, -⟩ := paint_valid p.1 (p.2.val x)
  have he (v) (hv : v ∈ values p x) : v = a.val := by
    by_contra hne
    exact h v (Finset.mem_erase.mpr ⟨hne, hu hv⟩) hv
  apply Finset.Subset.antisymm
  · exact fun v hv ↦ Finset.mem_singleton.mpr (he v hv)
  · obtain ⟨v, hv⟩ := hn
    exact Finset.singleton_subset_iff.mpr (he v hv ▸ hv)

private theorem closure_tube {w x : X} {d : Finset Coord}
    (h : ∀ p ∈ d, ∃ a ∈ values p w, a ∈ values p x) : w ∈ closure (tube x d) := by
  classical
  apply mem_closure_iff.mpr
  intro U hu hw
  obtain ⟨s, hs⟩ := exists_tube hu hw
  have hex (p : ↥(s ∪ d)) :
      ∃ r : Colour p.val.1, r.val ⊆ values p.val w ∧ (p.val ∈ d → r.val ⊆ values p.val x) := by
    by_cases hp : p.val ∈ d
    · obtain ⟨a, haw, hax⟩ := h _ hp
      have ha := (paint_valid p.val.1 (p.val.2.val w)).2.1 haw
      exact ⟨single _ ⟨a, ha⟩, Finset.singleton_subset_iff.mpr haw,
        fun _ ↦ Finset.singleton_subset_iff.mpr hax⟩
    · exact ⟨⟨_, paint_valid p.val.1 (p.val.2.val w)⟩, Finset.Subset.refl _,
        fun he ↦ (hp he).elim⟩
  choose r hr hr' using hex
  obtain ⟨y, hy⟩ := realise (s ∪ d) r
  refine ⟨y, hs ?_, ?_⟩
  · intro p hp
    let q : ↥(s ∪ d) := ⟨p, Finset.mem_union_left _ hp⟩
    exact (hy q).symm ▸ hr q
  · intro p hp
    let q : ↥(s ∪ d) := ⟨p, Finset.mem_union_right _ hp⟩
    exact (hy q).symm ▸ hr' q hp

private theorem common_of_good {s : Finset X} (hs : Good s) : CommonClosure s := by
  classical
  intro U hu hx
  choose! d hd using fun x h ↦ exists_tube (hu x h) (hx x h)
  let D := s.biUnion d
  choose r hr using fun p ↦ overlapping hs p
  obtain ⟨w, hw⟩ := realise D (fun p ↦ r p.val)
  refine ⟨w, fun x h ↦ closure_mono (hd x h) (closure_tube ?_)⟩
  intro p hp
  have he : values p w = (r p).val :=
    hw ⟨p, Finset.mem_biUnion.mpr ⟨x, h, hp⟩⟩
  rw [he]
  exact hr p x h

/-- Common closure is equivalent to membership in the specified family. -/
theorem common_iff (s : Finset X) : CommonClosure s ↔ Good s :=
  ⟨good_of_common, common_of_good⟩

/-- Continuous maps preserve goodness of finite sets. -/
theorem good_image {f : X → X} (hf : Continuous f) (s : Finset X) (h : Good s) :
    Good (s.image f) := by
  apply good_of_common
  intro U hu hx
  obtain ⟨w, hw⟩ := common_of_good h (fun x ↦ f ⁻¹' U (f x))
    (fun x h ↦ (hu _ (Finset.mem_image_of_mem _ h)).preimage hf)
    (fun x h ↦ hx _ (Finset.mem_image_of_mem _ h))
  refine ⟨f w, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
  exact map_mem_closure hf (hw x hx) fun _ h ↦ h

/-- The six anchors determine any homeomorphism. -/
theorem determined (f g : X ≃ₜ X) (h : ∀ v ∈ anchors, f v = g v) : f = g := by
  let p := f.trans g.symm
  have ha : ∀ v ∈ anchors, p v = v :=
    fun v hv ↦ g.symm_apply_eq.mpr (h v hv)
  have he := identity_of_good p.toEquiv (good_image p.continuous)
    (good_image p.symm.continuous) ha
  apply Homeomorph.ext
  intro v
  exact g.symm_apply_eq.mp (he v)

/-- The full homeomorphism group is countable. -/
theorem countable_homeomorphisms : CountableHomeomorphismGroup X := by
  let restrict (f : X ≃ₜ X) (v : anchors) := f v
  exact ⟨Injective.countable (f := restrict) fun f g h ↦
    determined f g fun v hv ↦ congrFun h ⟨v, hv⟩⟩

/-- The action on ordered pairs of distinct vertices is transitive. -/
theorem strongly_two_homogeneous : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun _ _ _ _ hab hcd ↦ ?_⟩
  obtain ⟨g, ha, hb⟩ := two_transitive hab hcd
  exact ⟨action g, ha, hb⟩

/-- Transitivity on infinitely many vertices rules out a finite group. -/
theorem not_finite_homeomorphisms : ¬ FiniteHomeomorphismGroup X := by
  rintro ⟨hf⟩
  have he : Surjective (fun f : X ≃ₜ X ↦ f (root 0)) := by
    intro x
    obtain ⟨y, hy⟩ := exists_ne x
    obtain ⟨f, h, -⟩ := strongly_two_homogeneous.out (root 0) (root 1) x y
      (by simp [root]) hy.symm
    exact ⟨f, h⟩
  exact (Finite.of_surjective _ he).false

end TopologyByExample.PairAction
