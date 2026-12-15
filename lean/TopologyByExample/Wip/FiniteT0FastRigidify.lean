/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Size
public import TopologyByExample.Wip.FiniteT0Concrete

/-!
# Making finite orders rigid by successive decorations

Start with one leaf above every point. At each subsequent stage add one leaf
above each maximal point and each original point with a given bit set in its
label. Automorphisms restrict to the previous stage preserving the selected
nonmaximal points. After a logarithmic number of stages the bits distinguish
all original points, which also determines every leaf. Alternatively we
give the same label to both points in each orbit of a free involution.
Every automorphism then acts within these pairs, so they all commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set

variable {X : Type} [PartialOrder X] {S : Set X}

theorem old (h : ∀ x, IsMax x → x ∈ S) (x : X) :
    ¬ IsMax (of x : Decoration X S) := by
  intro hm
  have mx : IsMax x := fun _ he ↦ of_le_of.mp (hm (of_le_of.mpr he))
  let t : S := ⟨x, h x mx⟩
  exact not_top_le_of t x (hm (of_le_top.mpr (le_refl x)))

private theorem maps_old (h : ∀ x, IsMax x → x ∈ S) {e : Equiv.Perm (Decoration X S)}
    (he : PreservesOrder e) (x : X) : ∃ y : X, e (of x) = of y := by
  cases hy : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t => exact (old h x ((isMax_apply_iff_of_preservesOrder he _).mp
      (hy.symm ▸ isMax_top t))).elim

/-- An automorphism preserving the original poset moves each leaf with its attachment. -/
theorem leaves {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e)
    {f : Equiv.Perm X} (hf : PreservesOrder f) (ho : ∀ x, e (of x) = of (f x))
    (t : S) : ∃ u : S, e (top t) = top u ∧ f t = u.val := by
  have hl := (he _ _).mpr (of_le_top.mpr (le_refl t.val) : (of t.val : Decoration X S) ≤ top t)
  rw [ho] at hl
  cases hu : e (top t) with
  | of y =>
    obtain ⟨x, rfl⟩ := f.surjective y
    exact (not_top_le_of t x (le_of_eq (e.injective (hu.trans (ho x).symm)))).elim
  | top u =>
    rw [hu] at hl
    refine ⟨u, rfl, le_antisymm (of_le_top.mp hl) ?_⟩
    obtain ⟨x, hx⟩ := f.surjective u.val
    rw [← hx, hf]
    apply (of_le_top (S := S) (x := t)).mp
    rw [← he, ho, hu, hx]
    exact of_le_top.mpr le_rfl

/-- Restrict an automorphism to the old points and recover the decoration set. -/
theorem restrict
    (h : ∀ {g : Equiv.Perm (Decoration X S)}, PreservesOrder g →
      ∀ x : X, ∃ y : X, g (of x) = of y)
    {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ (∀ x, e (of x) = of (f x)) ∧
      (∀ x, f x ∈ S ↔ x ∈ S) := by
  choose g hg using h he
  choose j hj using h he.symm
  let f : Equiv.Perm X := ⟨g, j,
    fun x ↦ of_injective (S := S) (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ of_injective (S := S) (by rw [← hg, ← hj, e.apply_symm_apply])⟩
  have hf : PreservesOrder f := by
    intro x y
    change g x ≤ g y ↔ x ≤ y
    rw [← of_le_of (S := S), ← hg, ← hg, he, of_le_of]
  have ht := leaves he hf hg
  refine ⟨f, hf, hg, ?_⟩
  intro x
  constructor
  · intro hx
    have hi : ∀ y, e.symm (of y) = of (f.symm y) := by
      intro y
      apply e.injective
      rw [e.apply_symm_apply, show e (of (f.symm y)) = of (f (f.symm y)) from hg _,
        f.apply_symm_apply]
    obtain ⟨u, _, hu⟩ := leaves he.symm hf.symm hi ⟨f x, hx⟩
    change f.symm (f x) = u.val at hu
    rw [f.symm_apply_apply] at hu
    exact hu.symm ▸ u.property
  intro hx
  obtain ⟨u, _, hu⟩ := ht ⟨x, hx⟩
  exact hu.symm ▸ u.property

private theorem beat {e : Equiv.Perm X} (he : PreservesOrder e) {x : X}
    (h : IsDownBeatPoint (e x)) : IsDownBeatPoint x := by
  obtain ⟨a, ha, hmax⟩ := h
  obtain ⟨y, rfl⟩ := e.surjective a
  have lt (z : X) : e z < e x ↔ z < x := by rw [lt_iff_le_not_ge, he, he, lt_iff_le_not_ge]
  exact ⟨y, (lt y).mp ha, fun z hz ↦ (he _ _).mp (hmax _ ((lt z).mpr hz))⟩

/-- If no original maximum is down-beat, the original points are invariant. -/
theorem semi_old (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    {g : Equiv.Perm (Decoration X S)} (hg : PreservesOrder g) (x : X) :
    ∃ y : X, g (of x) = of y := by
  cases hy : g (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t =>
    have mx := (isMax_apply_iff_of_preservesOrder hg _).mp (hy.symm ▸ isMax_top t)
    have h := beat hg (x := of x) (hy.symm ▸ isDownBeatPoint_top t)
    exfalso
    apply hb x (fun _ h ↦ of_le_of.mp (mx (of_le_of.mpr h)))
    obtain ⟨y, hlt, greatest⟩ := h
    cases y with
    | top u => exact (not_top_le_of _ _ hlt.le).elim
    | of y =>
      refine ⟨y, lt_of_le_not_ge (of_le_of.mp hlt.le) (fun h ↦ hlt.not_ge (of_le_of.mpr h)),
        fun z hz ↦ of_le_of.mp (greatest (of z) ?_)⟩
      exact lt_of_le_not_ge (of_le_of.mpr hz.le) (fun h ↦ hz.not_ge (of_le_of.mp h))

/-- A symmetry, either trivial or free, whose orbits are preserved by every
automorphism respecting the remaining labels. -/
structure Marking (X : Type) [PartialOrder X] (b : Bool) (s : List (Set X)) where
  /-- The involution defining the pairs. -/
  e : Equiv.Perm X
  order : PreservesOrder e
  twice : ∀ x, e (e x) = x
  fixed : ∀ x, e x = x ↔ b = true
  keeps : ∀ t ∈ s, ∀ x, e x ∈ t ↔ x ∈ t
  orbit : ∀ f : Equiv.Perm X, PreservesOrder f →
    (∀ t ∈ s, ∀ x, f x ∈ t ↔ x ∈ t) → ∀ x, f x = x ∨ f x = e x

/-- When none of the old maxima is a down beat point, the new leaves are
recognisable, so commutativity of automorphisms passes to any decoration. -/
theorem commute_decoration (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    (hc : OrderAutomorphismsCommute X) : OrderAutomorphismsCommute (Decoration X S) := by
  intro f g hf hg y
  obtain ⟨a, ha, fa, _⟩ := restrict (semi_old hb) hf
  obtain ⟨b, hb', gb, _⟩ := restrict (semi_old hb) hg
  cases y with
  | of x => rw [gb, fa, fa, gb, hc a b ha hb']
  | top t =>
    obtain ⟨u, hu, eu⟩ := leaves hf ha fa t
    obtain ⟨v, hv, ev⟩ := leaves hg hb' gb t
    obtain ⟨w, hw, ew⟩ := leaves hf ha fa v
    obtain ⟨z, hz, ez⟩ := leaves hg hb' gb u
    rw [hv, hu, hw, hz]
    exact congrArg top (Subtype.ext (by rw [← ew, ← ez, ← ev, ← eu, hc a b ha hb']))

variable {b : Bool} {s : List (Set X)}

private def Marking.add (m : Marking X b s) (t : List (Set X))
    (keep : ∀ {g : Equiv.Perm (Decoration X S)}, PreservesOrder g →
      ∀ x : X, ∃ y : X, g (of x) = of y)
    (hs : ∀ x, m.e x ∈ S ↔ x ∈ S)
    (ht : ∀ u ∈ t, u ∈ s)
    (recover : ∀ f : Equiv.Perm X, PreservesOrder f → (∀ x, f x ∈ S ↔ x ∈ S) →
      (∀ u ∈ t, ∀ x, f x ∈ u ↔ x ∈ u) → ∀ u ∈ s, ∀ x, f x ∈ u ↔ x ∈ u) :
    Marking (Decoration X S) b (t.map fun u ↦ of '' u) where
  e := extend m.e hs
  order := preservesOrder_extend _ m.order
  twice := by
    rintro (x | u)
    · exact congrArg of (m.twice x)
    · exact congrArg top (Subtype.ext (m.twice u))
  fixed := by
    rintro (x | u)
    · exact of_injective.eq_iff.trans (m.fixed x)
    · rw [← m.fixed u.val]
      exact
        ⟨fun h ↦ congrArg Subtype.val (top.inj h),
          fun h ↦ congrArg top (Subtype.ext h)⟩
  keeps := by
    intro u hu x
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hu
    cases x with
    | of x => simpa only [extend_of, of_injective.mem_set_image] using m.keeps v (ht v hv) x
    | top u => simp [Set.mem_image]
  orbit := by
    intro g hg hfix
    obtain ⟨f, hf, ho, hu⟩ := restrict keep hg
    have orbits := m.orbit f hf (recover f hf hu (by
      intro v hv x
      have h := hfix (of '' v) (List.mem_map.mpr ⟨v, hv, rfl⟩) (of x)
      rw [ho, of_injective.mem_set_image, of_injective.mem_set_image] at h
      exact h))
    rintro (x | u)
    · rw [ho]
      exact (orbits x).imp (congrArg of) (congrArg of)
    · obtain ⟨v, hv, he⟩ := leaves hg hf ho u
      rw [hv]
      exact (orbits u).imp (fun h ↦ congrArg top (Subtype.ext (he.symm.trans h)))
        (fun h ↦ congrArg top (Subtype.ext (he.symm.trans h)))

/-- Extend the symmetry to a new leaf above every point. -/
def Marking.all (m : Marking X b s) :
    Marking (Decoration X univ) b (s.map fun u ↦ of '' u) :=
  m.add s (maps_old fun _ _ ↦ trivial) (fun _ ↦ Iff.rfl) (fun _ h ↦ h) (fun _ _ _ h ↦ h)

/-- Extend the symmetry to the semiregular decoration. -/
def Marking.semi (m : Marking X b []) (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x) :
    Marking (Decoration X {x | ¬ IsMax x}) b [] :=
  m.add [] (semi_old hb) (fun x ↦ not_congr (isMax_apply_iff_of_preservesOrder m.order x))
    (fun _ h ↦ h) (fun _ _ _ h ↦ h)

/-- Reverse the order after all the labels have been encoded. -/
@[expose] def Marking.dual (m : Marking X b []) : Marking Xᵒᵈ b [] where
  e := m.e
  order := fun x y ↦ m.order y x
  twice := m.twice
  fixed := m.fixed
  keeps := by simp
  orbit := fun f hf _ ↦ m.orbit f (fun x y ↦ hf y x) (by simp)

/-- Marking one member of each pair forces the extended order to be rigid.
The hypothesis on maxima distinguishes the new leaves from old points. -/
def Marking.separate (m : Marking X false []) (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    (hs : ∀ x, m.e x ∈ S ↔ x ∉ S) : Marking (Decoration X S) true [] := by
  let marked : Marking X true [S] := {
    e := Equiv.refl _
    order := fun _ _ ↦ Iff.rfl
    twice := fun _ ↦ rfl
    fixed := fun _ ↦ iff_of_true rfl rfl
    keeps := fun _ _ _ ↦ Iff.rfl
    orbit := by
      intro f hf h x
      left
      rcases m.orbit f hf (by simp) x with eq | eq
      · exact eq
      · have hx := h S (by simp) x
        rw [eq, hs] at hx
        exact (not_iff_self hx).elim }
  exact marked.add [] (semi_old hb) (fun _ ↦ Iff.rfl) (by simp) (by
    intro f hf keep _ u hu
    obtain rfl := List.mem_singleton.mp hu
    exact keep)

theorem Marking.commutes (m : Marking X b []) : OrderAutomorphismsCommute X := by
  have eq (f : Equiv.Perm X) (hf : PreservesOrder f) (x : X) : f (m.e x) = m.e (f x) := by
    have h := m.orbit f hf (by simp)
    rcases h x with h1 | h1 <;> rw [h1]
    · rcases h (m.e x) with h2 | h2
      · exact h2
      · rw [f.injective (h2.trans ((m.twice x).trans h1.symm)), h1]
    · rcases h (m.e x) with h2 | h2
      · rw [f.injective (h2.trans h1.symm)]
        exact h1
      · exact h2
  intro f g hf hg x
  rcases m.orbit g hg (by simp) x with h | h <;>
    rcases m.orbit f hf (by simp) x with k | k <;> rw [h, k] <;>
      simp only [eq f hf, eq g hg, h, k]

/-- A finite sequence of decorations, viewed as operations on orders. -/
inductive Steps (A : Type) [PartialOrder A] : (B : Type) → [PartialOrder B] → Prop
  | refl : Steps A A
  | add {B : Type} [PartialOrder B] (h : Steps A B) (s : Set B) : Steps A (Decoration B s)

/-- A decidable subset used to encode one bit of an orbit label. -/
structure Tag (A : Type) where
  /-- Points carrying the bit. -/
  set : Set A
  /-- Compute the bit. -/
  test : DecidablePred (· ∈ set)

/-- New leaves carry none of the remaining bits. -/
@[expose] def Tag.lift {A : Type} (U : Set A) (a : Tag A) : Tag (Decoration A U) where
  set := of '' a.set
  test
    | .of x => @decidable_of_iff _ _ (of_injective.mem_set_image).symm (a.test x)
    | .top _ => isFalse (by simp [Set.mem_image])

/-- Add a leaf at every maximum and every point with the selected bit. -/
@[expose] def layer (p : Model) (a : Tag p.carrier) : Model :=
  let q := p.decorate {x | IsMax x ∨ x ∈ a.set} fun x ↦ by
    letI := p.maxDec x
    letI := a.test x
    exact inferInstanceAs (Decidable (IsMax x ∨ x ∈ a.set))
  -- Every old maximum gets a successor. Avoid recursively testing it again.
  { q with
    maxDec := fun x ↦ by
      change Decoration p.carrier {x | IsMax x ∨ x ∈ a.set} at x
      cases x with
      | of y => exact isFalse (old (fun _ h ↦ Or.inl h) y)
      | top y => exact isTrue (isMax_top y) }

/-- Successively encode the bits, carrying the original numbering through each layer. -/
@[expose] def layers : ℕ → (p : Model) → List (Tag p.carrier) → Model
  | 0, p, _ => p
  | _ + 1, p, [] => p
  | n + 1, p, a :: ts =>
    layers n (layer p a) (ts.map (Tag.lift {x | IsMax x ∨ x ∈ a.set}))

private theorem mark {A : Type} [PartialOrder A] (n : ℕ) (p : Model) (ts : List (Tag p.carrier))
    (hs : ts.length = n) (ha : Steps A p.carrier)
    (hn : ∀ t ∈ ts.map Tag.set, ∀ x ∈ t, ¬ IsMax x)
    (m : Marking p.carrier b (ts.map Tag.set)) :
    Steps A (layers n p ts).carrier ∧ Nonempty (Marking (layers n p ts).carrier b []) := by
  induction n generalizing p with
  | zero =>
    rw [List.length_eq_zero_iff.mp hs] at m
    exact ⟨ha, ⟨m⟩⟩
  | succ n ih =>
    cases ts with
    | nil => simp at hs
    | cons a ts =>
      let U := {x : p.carrier | IsMax x ∨ x ∈ a.set}
      have hm : ∀ x, IsMax x → x ∈ U := fun _ hx ↦ Or.inl hx
      have len : (ts.map (Tag.lift U)).length = n := by simpa using hs
      refine ih (layer p a) (ts.map (Tag.lift U)) len (ha.add U) ?_ ?_
      · intro t ht x hx
        change t ∈ (ts.map (Tag.lift U)).map Tag.set at ht
        rw [List.map_map] at ht
        obtain ⟨t, _, rfl⟩ := List.mem_map.mp ht
        obtain ⟨y, _, rfl⟩ := hx
        exact old hm y
      change Marking (Decoration p.carrier U) b ((ts.map (Tag.lift U)).map Tag.set)
      rw [List.map_map]
      have h := m.add (S := U) (ts.map Tag.set) (maps_old hm) (fun x ↦ or_congr
        (isMax_apply_iff_of_preservesOrder m.order x) (m.keeps a.set (by simp) x))
        (fun _ h ↦ List.mem_cons_of_mem _ h)
      simp only [List.map_map] at h
      apply h
      intro f hf hu hfix t ht x
      rcases List.mem_cons.mp ht with rfl | ht
      · have h := hu x
        change IsMax (f x) ∨ f x ∈ a.set ↔ IsMax x ∨ x ∈ a.set at h
        rw [isMax_apply_iff_of_preservesOrder hf] at h
        by_cases hx : IsMax x
        · exact iff_of_false (fun hh ↦ hn a.set (by simp) _ hh
            ((isMax_apply_iff_of_preservesOrder hf _).mpr hx)) (fun hh ↦ hn a.set (by simp) x hh hx)
        simpa [hx] using h
      · exact hfix t ht x

/-- A point and its image under the involution share the smaller of their labels. -/
@[expose] def tags (p : Model) (e : Equiv.Perm p.carrier) : List (Tag p.carrier) :=
  (List.range (Nat.size p.width)).map fun i ↦
    ⟨{x | (min (p.label x).val (p.label (e x)).val).testBit i = true}, fun x ↦
      inferInstanceAs (Decidable ((min (p.label x).val (p.label (e x)).val).testBit i = true))⟩

/-- Add a first leaf above every point, then encode all orbit labels. -/
@[expose] def marked (p : Model) (e : Equiv.Perm p.carrier) : Model :=
  layers (Nat.size p.width) (p.decorate univ fun _ ↦ isTrue trivial)
    ((tags p e).map (Tag.lift univ))

theorem marked_spec (p : Model) (e : Equiv.Perm p.carrier)
    (he : PreservesOrder e) (ht : ∀ x, e (e x) = x) (hb : ∀ x, e x = x ↔ b = true) :
    Steps p.carrier (marked p e).carrier ∧ Nonempty (Marking (marked p e).carrier b []) := by
  let label (x : p.carrier) := min (p.label x).val (p.label (e x)).val
  let n := Nat.size p.width
  let bit (i : ℕ) := {x : p.carrier | (label x).testBit i = true}
  let s := (List.range n).map bit
  have inv : ∀ u ∈ s, ∀ x, e x ∈ u ↔ x ∈ u := by
    intro u hu x
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hu
    simp [bit, label, ht, min_comm]
  have orbit : ∀ f : Equiv.Perm p.carrier, PreservesOrder f →
      (∀ t ∈ s, ∀ x, f x ∈ t ↔ x ∈ t) → ∀ x, f x = x ∨ f x = e x := by
    intro f _ hfix x
    have eq : label (f x) = label x := by
      apply Nat.eq_of_testBit_eq
      intro i
      by_cases hi : i < n
      · exact Bool.eq_iff_iff.mpr (hfix (bit i)
          (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩) x)
      have lt (y : p.carrier) : label y < 2 ^ i :=
        lt_of_le_of_lt (min_le_left _ _) ((p.label y).isLt.trans ((Nat.lt_size_self _).trans_le
          (Nat.pow_le_pow_right (by decide) (le_of_not_gt hi))))
      rw [Nat.testBit_lt_two_pow (lt _), Nat.testBit_lt_two_pow (lt _)]
    have inj {x y} (h : (p.label x).val = (p.label y).val) := p.label.injective (Fin.ext h)
    unfold label at eq
    rcases min_choice (p.label (f x)).val (p.label (e (f x))).val with h | h <;>
      rcases min_choice (p.label x).val (p.label (e x)).val with k | k <;> rw [h, k] at eq
    · exact Or.inl (inj eq)
    · exact Or.inr (inj eq)
    · exact Or.inr (e.injective ((inj eq).trans (ht x).symm))
    · exact Or.inl (e.injective (inj eq))
  let m : Marking p.carrier b s := ⟨e, he, ht, hb, inv, orbit⟩
  unfold marked
  have len : ((tags p e).map (Tag.lift univ)).length = Nat.size p.width := by simp [tags]
  refine mark _ _ _ len (Steps.refl.add univ) ?_ ?_
  · intro t ht x hx
    change t ∈ ((tags p e).map (Tag.lift univ)).map Tag.set at ht
    rw [List.map_map] at ht
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp ht
    obtain ⟨y, _, rfl⟩ := hx
    exact old (fun _ _ ↦ trivial) y
  · change Marking (Decoration p.carrier univ) b (((tags p e).map (Tag.lift univ)).map Tag.set)
    have h := m.all
    simp only [tags, s, List.map_map] at h ⊢
    exact h

theorem exists_marked (A : Type) [PartialOrder A] [Finite A] (e : Equiv.Perm A)
    (he : PreservesOrder e) (ht : ∀ x, e (e x) = x) (hb : ∀ x, e x = x ↔ b = true) :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ Nonempty (Marking Y b []) := by
  classical
  let := Fintype.ofFinite A
  let l := Fintype.equivFin A
  let : TopologicalSpace A := Topology.upperSet A
  let p : Model :=
    { carrier := A
      topology := Topology.upperSet A
      upper := ⟨rfl⟩
      width := Fintype.card A
      label := l.toEmbedding
      points := List.ofFn l.symm
      nodup := List.nodup_ofFn.mpr l.symm.injective
      complete := fun x ↦ List.mem_ofFn.mpr (l.symm.surjective x)
      compareLE := Classical.decRel _ }
  have h := marked_spec (b := b) p e he ht hb
  exact ⟨(marked p e).carrier, inferInstance, inferInstance, h⟩

theorem exists_rigid (A : Type) [PartialOrder A] [Finite A] :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ OrderRigid Y := by
  obtain ⟨Y, _, _, h, ⟨m⟩⟩ := exists_marked (b := true) A (Equiv.refl A)
    (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)
  refine ⟨Y, inferInstance, inferInstance, h, fun f hf x ↦ ?_⟩
  exact (m.orbit f hf (by simp) x).elim id (fun h ↦ h.trans ((m.fixed x).mpr rfl))

assert_standard_axioms exists_rigid

open FastCap

/-- Making the order rigid forces every homeomorphism to have a fixed point.
The final cap ensures failure of semiregularity. -/
@[expose] def rigidRow (r : Slices.Row 32) := decoratedRow r true true false true

theorem transfer {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false) (he : r 11 = false)
    (steps : Steps A X) :
    ∃ (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X) (_ : Finite X) (s : Slices.Row 32),
      (∀ i, (coordinate i).holds X ↔ s i = true) ∧ s 8 = false ∧ s 11 = false ∧
        rigidRow s = rigidRow r := by
  classical
  induction steps with
  | refl => exact ⟨inferInstance, inferInstance, inferInstance, r, h, hn, he, rfl⟩
  | @add B _ _ S ih =>
    obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := ih
    have h' := decorated (S := S) hs h8 h11 decide_eq_true_iff.symm decide_eq_true_iff.symm
      decide_eq_true_iff.symm decide_eq_true_iff.symm
    exact ⟨inferInstance, inferInstance, inferInstance, _, h', rfl, rfl, eq⟩

theorem exists_capped {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) :
    ∃ (Y : Type) (_ : PartialOrder Y) (_ : Finite Y),
      ∀ i, (coordinate i).holds (Cap Y) ↔ rigidRow r i = true := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  obtain ⟨Y, _, _, steps, hy⟩ := exists_rigid A
  obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := transfer h hn he steps
  have : Nonempty Y := by
    by_contra! hem
    exact Bool.false_ne_true (h8.symm.trans ((hs 8).mp (inferInstanceAs (NormalSpace Y))))
  have rig : OrderRigid (Cap Y) := rigid_iff.mpr hy
  have ab : OrderAutomorphismsCommute (Cap Y) := by
    intro f g hf hg x
    rw [rig f hf, rig g hg, rig g hg, rig f hf]
  have fp : OrderAutomorphismFixedPointProperty (Cap Y) := by
    intro f hf
    exact ⟨of (Classical.arbitrary Y), rig f hf _⟩
  rw [← eq]
  exact ⟨Y, inferInstance, inferInstance, decorated hs h8 h11
    (iff_of_true rig rfl) (iff_of_true ab rfl) (iff_of_false not_semiregular Bool.false_ne_true)
    (iff_of_true fp rfl)⟩

theorem rigid_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : rigidRow r ∈ realisedRows := by
  obtain ⟨Y, _, _, h⟩ := exists_capped hr hn he
  exact ⟨Cap Y, inferInstance, inferInstance, inferInstance, h⟩

assert_standard_axioms rigid_mem

/-- Set the rigidity, commutativity and homeomorphism fixed-point bits. -/
@[expose] def word (w : ℕ) := 1048768 ||| (4293406720 &&& w)

theorem word_eq (w : ℕ) (i : Fin 32) :
    rigidRow (wordRow32 w) i = wordRow32 (word w) i := by
  unfold word wordRow32
  rw [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> rfl

theorem rigid_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ word w = v) :
    wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2, ← funext (word_eq w)]
  exact rigid_mem hw hc.1 hc.2.1

assert_standard_axioms rigid_word

end TopologyByExample.FinitePoset.Rigidify
