/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitExtensions
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import Mathlib.Tactic.TypeStar

/-!
# Encoding a finite list of colours in an order

A colour is a subset to be preserved by all automorphisms. Encode each
colour by adjoining leaves over its members and all current maxima.
An initial layer ensures the two sets are disjoint. Restriction to the
old points and extension to the leaves are inverse, so the action on the
coloured order has the same commutativity, fixed-point and stabilizer
signs as the action on the final order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Colours

open Set FastCap Decoration Rigidify

variable {X : Type}

/-- A permutation respects each specified colour. -/
def Keeps (l : List (Set X)) (f : Equiv.Perm X) : Prop :=
  ∀ s ∈ l, ∀ x, f x ∈ s ↔ x ∈ s

/-- The colour-preserving automorphisms commute, act with a trivial point
stabilizer and include one without fixed points. -/
structure Action [PartialOrder X] (l : List (Set X)) : Prop where
  comm : ∀ f g : Equiv.Perm X, PreservesOrder f → PreservesOrder g →
    Keeps l f → Keeps l g → ∀ x, f (g x) = g (f x)
  free : ∃ f : Equiv.Perm X, PreservesOrder f ∧ Keeps l f ∧ ∀ x, f x ≠ x
  base : ∃ x : X, ∀ f : Equiv.Perm X, PreservesOrder f → Keeps l f → f x = x → ∀ y, f y = y

variable {l m : List (Set X)} {S : Set X}

private theorem keeps_iff {f : Equiv.Perm X} {g : Equiv.Perm (Decoration X S)}
    (h : ∀ x, g (of x) = of (f x)) :
    Keeps (m.map fun t ↦ of '' t) g ↔ Keeps m f := by
  constructor
  · intro hg t ht x
    have hh := hg (of '' t) (List.mem_map.mpr ⟨t, ht, rfl⟩) (of x)
    rw [h, of_injective.mem_set_image, of_injective.mem_set_image] at hh
    exact hh
  intro hf s hs y
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hs
  cases y with
  | of x =>
    rw [h, of_injective.mem_set_image, of_injective.mem_set_image]
    exact hf t ht x
  | top u =>
    refine iff_of_false ?_ ?_
    · rintro ⟨x, _, hx⟩
      obtain ⟨z, rfl⟩ := f.surjective x
      have := g.injective ((h z).trans hx)
      cases this
    · rintro ⟨_, _, h⟩
      cases h

variable [PartialOrder X]

private theorem restrict
    (hm : ∀ x, IsMax x → x ∈ S)
    (hr : ∀ f : Equiv.Perm X, PreservesOrder f →
      (Keeps l f ↔ (∀ x, f x ∈ S ↔ x ∈ S) ∧ Keeps m f))
    {g : Equiv.Perm (Decoration X S)} (hg : PreservesOrder g)
    (hk : Keeps (m.map fun t ↦ of '' t) g) :
    ∃ (f : Equiv.Perm X) (_ : PreservesOrder f) (_ : Keeps l f)
      (hf : ∀ x, f x ∈ S ↔ x ∈ S), g = extend f hf := by
  obtain ⟨f, hf, ho, hs⟩ := Rigidify.restrict (maps_old hm) hg
  refine ⟨f, hf, (hr f hf).mpr ⟨hs, (keeps_iff ho).mp hk⟩, hs, Equiv.ext ?_⟩
  rintro (x | t)
  · exact ho x
  obtain ⟨u, hu, hu'⟩ := leaves hg hf ho t
  exact hu.trans (congrArg top (Subtype.ext hu'.symm))

/-- Encode one colour by a layer of leaves. -/
theorem Action.attach (ha : Action l) (hm : ∀ x, IsMax x → x ∈ S)
    (hr : ∀ f : Equiv.Perm X, PreservesOrder f →
      (Keeps l f ↔ (∀ x, f x ∈ S ↔ x ∈ S) ∧ Keeps m f)) :
    Action (m.map fun t ↦ (of : X → Decoration X S) '' t) := by
  constructor
  · intro u v hu hv ku kv z
    obtain ⟨f, hf, kf, sf, rfl⟩ := restrict hm hr hu ku
    obtain ⟨g, hg, kg, sg, rfl⟩ := restrict hm hr hv kv
    cases z with
    | of x => exact congrArg of (ha.comm f g hf hg kf kg x)
    | top t => exact congrArg top (Subtype.ext (ha.comm f g hf hg kf kg t))
  · obtain ⟨f, hf, kf, hfree⟩ := ha.free
    obtain ⟨hs, hk⟩ := (hr f hf).mp kf
    refine ⟨extend f hs, preservesOrder_extend _ hf,
      (keeps_iff (extend_of f hs)).mpr hk, ?_⟩
    rintro (x | t) h
    · exact hfree x (of_injective h)
    exact hfree t (congrArg Subtype.val (top.inj h))
  obtain ⟨x, hx⟩ := ha.base
  refine ⟨of x, ?_⟩
  intro g hg hk he
  obtain ⟨f, hf, kf, sf, rfl⟩ := restrict hm hr hg hk
  have h := hx f hf kf (of_injective he)
  rintro (y | t)
  · exact congrArg of (h y)
  exact congrArg top (Subtype.ext (h t))

private theorem lifted (hm : ∀ x, IsMax x → x ∈ S) (l : List (Set X)) :
    ∀ t ∈ l.map (fun t ↦ (of : X → Decoration X S) '' t), ∀ x ∈ t, ¬ IsMax x := by
  intro t ht
  obtain ⟨u, _, rfl⟩ := List.mem_map.mp ht
  rintro _ ⟨x, _, rfl⟩
  exact old hm x

private theorem strip {A : Type} [PartialOrder A] (n : ℕ) (h : Steps A X)
    (ha : Action l) (hl : l.length = n) (hn : ∀ t ∈ l, ∀ x ∈ t, ¬ IsMax x) :
    ∃ (Y : Type) (_ : PartialOrder Y), Steps A Y ∧ Action ([] : List (Set Y)) := by
  induction n generalizing X with
  | zero =>
    obtain rfl := List.length_eq_zero_iff.mp hl
    exact ⟨X, inferInstance, h, ha⟩
  | succ n ih =>
    cases l with
    | nil => simp at hl
    | cons t m =>
      let U := {x : X | IsMax x ∨ x ∈ t}
      have hm : ∀ x, IsMax x → x ∈ U := fun _ hx ↦ Or.inl hx
      have hc : ∀ f : Equiv.Perm X, PreservesOrder f →
          (Keeps (t :: m) f ↔ (∀ x, f x ∈ U ↔ x ∈ U) ∧ Keeps m f) := by
        intro f hf
        constructor
        · intro hk
          exact ⟨fun x ↦ or_congr (isMax_apply_iff_of_preservesOrder hf x)
            (hk t (List.mem_cons_self ..) x), fun u hu ↦ hk u (List.mem_cons_of_mem _ hu)⟩
        rintro ⟨hU, hk⟩ u hu x
        rcases List.mem_cons.mp hu with rfl | hu
        · have he := hU x
          change IsMax (f x) ∨ f x ∈ u ↔ IsMax x ∨ x ∈ u at he
          rw [isMax_apply_iff_of_preservesOrder hf] at he
          by_cases hx : IsMax x
          · exact iff_of_false (fun h' ↦ hn u (List.mem_cons_self ..) _ h'
              ((isMax_apply_iff_of_preservesOrder hf _).mpr hx))
              (fun h' ↦ hn u (List.mem_cons_self ..) x h' hx)
          simpa only [hx, false_or] using he
        exact hk u hu x
      exact ih (h.add U) (ha.attach hm hc) (by simpa using hl) (lifted hm m)

/-- Encode all colours without changing the three properties of the action. -/
theorem Action.erase (ha : Action l) :
    ∃ (Y : Type) (_ : PartialOrder Y), Steps X Y ∧ Action ([] : List (Set Y)) := by
  have hm : ∀ x : X, IsMax x → x ∈ (univ : Set X) := fun _ _ ↦ trivial
  have hc : ∀ f : Equiv.Perm X, PreservesOrder f →
      (Keeps l f ↔ (∀ x, f x ∈ (univ : Set X) ↔ x ∈ univ) ∧ Keeps l f) :=
    fun _ _ ↦ ⟨fun h ↦ ⟨fun _ ↦ Iff.rfl, h⟩, And.right⟩
  exact strip _ (Steps.refl.add univ) (ha.attach hm hc) rfl (lifted hm l)

omit [PartialOrder X] in
private theorem keeps_nil (f : Equiv.Perm X) : Keeps [] f := by simp [Keeps]

/-- Realise a commutative group with a trivial stabilizer and no fixed-point
property. The rigid-row equality records all coordinates outside the four
that can change under decoration. -/
theorem Action.realise [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    {r : Slices.Row 32} (ha : Action l) (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) :
    ∃ (t : Slices.Row 32) (c : Bool), Realises t c false ∧
      t 8 = false ∧ t 11 = false ∧ t 7 = true ∧ t 20 = false ∧ rigidRow t = rigidRow r := by
  classical
  obtain ⟨Y, _, steps, hy⟩ := ha.erase
  obtain ⟨_, _, _, t, ht, h8, h11, eq⟩ := transfer h hn he steps
  have hab : AbelianHomeomorphismGroup Y :=
    abelianHomeomorphismGroup_iff.mpr fun f g hf hg ↦
      hy.comm _ _ hf hg (keeps_nil f) (keeps_nil g)
  have hs : ¬ Stabilizers Y := by
    obtain ⟨x, hx⟩ := hy.base
    intro h
    obtain ⟨e, he, hn⟩ := h x
    exact hn (Homeomorph.ext (hx _ (preservesOrder_toEquiv e) (keeps_nil _) he))
  have h20 : t 20 = false := by
    apply Bool.eq_false_iff.mpr
    intro hh
    obtain ⟨f, hf, _, hne⟩ := hy.free
    obtain ⟨x, hx⟩ := homeomorphismFixedPointProperty_iff.mp ((ht 20).mpr hh) f hf
    exact hne x hx
  exact ⟨t, decide (HasCutPoint Y), ⟨Y, inferInstance, inferInstance, t0Space_of_isUpperSet,
    ht, decide_eq_true_iff.symm, iff_of_false hs Bool.false_ne_true⟩,
    h8, h11, (ht 7).mp hab, h20, eq⟩

end TopologyByExample.FinitePoset.Extended.Colours
