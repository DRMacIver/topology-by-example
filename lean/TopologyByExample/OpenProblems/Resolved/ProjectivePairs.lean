/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectiveProfile
public import TopologyByExample.OpenProblems.Resolved.TorsionAction
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Algebra.Group.Action.Prod

/-!
# Adjoining a projective factor to a permutation action

A product of permutation actions need not have finite fixed point sets for
nonidentity elements. On the graph of an injection, however, fixed points can
be counted in either factor. This lets us use a transitive action on one
factor to prescribe whether points can be interchanged, and the projective
action on the other to prescribe periodicity.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section
open Set

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

open ProjectiveAction

variable {G X K : Type} [Group G] [MulAction G X] [Field K]

/-- Independent coordinate actions, used only locally to avoid instance diamonds. -/
@[instance_reducible] def coord {H Y : Type} [Group H] [MulAction H Y] :
    MulAction (G × H) (X × Y) where
  smul a x := (a.1 • x.1, a.2 • x.2)
  one_smul x := Prod.ext (one_smul G x.1) (one_smul H x.2)
  mul_smul a b x := Prod.ext (mul_smul a.1 b.1 x.1) (mul_smul a.2 b.2 x.2)

attribute [local instance] coord

/-- Projective transitivity. -/
theorem line_trans (x y : Option K) : ∃ g : projective K, g • x = y := by
  obtain ⟨u, hu⟩ := exists_ne x
  obtain ⟨v, hv⟩ := exists_ne y
  obtain ⟨g, h, _⟩ := two x u y v hu.symm hv.symm
  exact ⟨g, h⟩

/-- Transitivity of the independent coordinate actions. -/
theorem transitive (trans : ∀ x y : X, ∃ g : G, g • x = y) (x y : X × Option K) :
    ∃ g : G × projective K, g • x = y := by
  obtain ⟨g, hg⟩ := trans x.1 y.1
  obtain ⟨a, ha⟩ := line_trans x.2 y.2
  exact ⟨(g, a), Prod.ext hg ha⟩

/-- An infinite set on which every nonidentity element has just finitely many fixed points. -/
theorem graph_set [Countable X] [IsAlgClosed K] [NeZero (2 : K)] {D : Set X}
    (hd : D.Infinite) (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ E : Set (X × Option K), E.Infinite ∧
      ∀ g : G × projective K, g ≠ 1 → {x ∈ E | g • x = x}.Finite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat X
  let j := _root_.Infinite.natEmbedding (Option K)
  let f (x : X) := (x, j (e x))
  refine ⟨f '' D, ?_, fun g hg ↦ ?_⟩
  · intro h
    exact hd ((h.image Prod.fst).subset fun x hx ↦ ⟨f x, mem_image_of_mem f hx, rfl⟩)
  by_cases h : g.1 = 1
  · have h' : g.2 ≠ 1 := fun h' ↦ hg (Prod.ext h h')
    apply (finite_fixed g.2 h').of_injOn (f := Prod.snd)
    · exact fun _ hz ↦ congrArg Prod.snd hz.2
    · rintro _ ⟨⟨x, hx, rfl⟩, _⟩ _ ⟨⟨y, hy, rfl⟩, _⟩ hxy
      exact congrArg f (he (j.injective hxy))
  · refine ((fin g.1 h).image f).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ⟨hx, congrArg Prod.fst h⟩, rfl⟩

section
variable [TopologicalSpace (X × Option K)]
variable (hc : ∀ g : G × projective K, Continuous (fun x : X × Option K ↦ g • x))
variable (all : ∀ e : (X × Option K) ≃ₜ (X × Option K),
  ∃ g : G × projective K, ∀ x, e x = g • x)

private def act (g : G × projective K) : (X × Option K) ≃ₜ (X × Option K) where
  toFun := fun x ↦ g • x
  invFun := fun y ↦ g⁻¹ • y
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

include hc all in
/-- Common consequences of realizing exactly the desired coordinate permutations. -/
theorem basic [Countable G] [Countable K] [Nonempty X] [IsAlgClosed K] [NeZero (2 : K)]
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fix : ∀ g : G, ∃ x : X, g • x = x) :
    CountableHomeomorphismGroup (X × Option K) ∧ FinitelyManyOrbitsSpace (X × Option K) ∧
    ¬ AbelianHomeomorphismGroup (X × Option K) ∧ HomeomorphismFixedPointProperty (X × Option K) ∧
    HomogeneousSpace (X × Option K) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hsurj : Function.Surjective (act hc) := by
    intro e
    obtain ⟨g, hg⟩ := all e
    exact ⟨g, Homeomorph.ext fun y ↦ (hg y).symm⟩
  have hom : HomogeneousSpace (X × Option K) := by
    constructor
    intro a b
    obtain ⟨g, hg⟩ := transitive trans a b
    exact ⟨act hc g, hg⟩
  refine ⟨⟨hsurj.countable⟩, ?_, ?_, ⟨?_⟩, hom⟩
  · refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨{(x, none)}, finite_singleton _, fun y ↦ ⟨(x, none), rfl, hom.out _ _⟩⟩
  · intro h
    have he := DFunLike.congr_fun (h.out (act hc (1, lin 1 1 one_ne_zero))
      (act hc (1, invLine K))) (x, none)
    have h' := congrArg Prod.snd he
    change invLine K • (none : Option K) =
      lin 1 1 one_ne_zero • (invLine K • (none : Option K)) at h'
    rw [flip_inf] at h'
    change some (0 : K) = some (1 * 0 + 1) at h'
    simp at h'
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨a, ha⟩ := fix g.1
    obtain ⟨b, hb⟩ := fixed g.2
    exact ⟨(a, b), (hg _).trans (Prod.ext ha hb)⟩

include all in
/-- Interchange of points in the product requires interchange in the first factor. -/
theorem nonbi (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    ¬ BihomogeneousSpace (X × Option K) := by
  obtain ⟨x, y, hn⟩ := no
  intro h
  obtain ⟨e, hx, hy⟩ := h.out (x, none) (y, none)
  obtain ⟨g, hg⟩ := all e
  exact hn g.1 (congrArg Prod.fst ((hg _).symm.trans hx))
    (congrArg Prod.fst ((hg _).symm.trans hy))

include hc in
/-- A shift in the projective coordinate has infinite order in characteristic zero. -/
theorem nontorsion [Nonempty X] [CharZero K] : ¬ TorsionHomeomorphismGroup (X × Option K) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  let tr := act hc (1, lin 1 1 one_ne_zero)
  have ht (y : K) : tr (x, some y) = (x, some (y + 1)) := by
    change ((1 : G) • x, some (1 * y + 1)) = _
    rw [one_smul, one_mul]
  intro h
  obtain ⟨n, hn, he⟩ := h.out tr
  have hi (m : ℕ) : ((tr : _ → _)^[m]) (x, some 0) = (x, some (m : K)) := by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ih, ht, Nat.cast_succ]
  have hz := hi n
  rw [he, id_eq] at hz
  exact (Nat.ne_of_gt hn) (Nat.cast_eq_zero.mp (Option.some.inj (congrArg Prod.snd hz.symm)))

include all in
/-- Coordinatewise periodicity suffices when there are only two factors. -/
theorem torsion (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)
    (per' : ∀ g : projective K, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (X × Option K) := by
  constructor
  intro e
  obtain ⟨g, hg⟩ := all e
  obtain ⟨m, hm, h⟩ := per g.1
  obtain ⟨n, hn, h'⟩ := per' g.2
  have he : g ^ (m * n) = 1 := by
    apply Prod.ext
    · change g.1 ^ (m * n) = 1
      rw [pow_mul, h, one_pow]
    · change g.2 ^ (m * n) = 1
      rw [Nat.mul_comm, pow_mul, h', one_pow]
  refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
  rw [show (e : _ → _) = (g • ·) from funext hg, smul_iterate, he, one_smul_eq_id]

include hc all in
/-- A square allows interchange but preserves equality of the first coordinates. -/
theorem bi (sw : ∀ x y : X, ∃ g : G, g • x = y ∧ g • y = x) [Nontrivial X] :
    BihomogeneousSpace (X × Option K) ∧ ¬ StronglyTwoHomogeneousSpace (X × Option K) := by
  constructor
  · constructor
    intro x y
    obtain ⟨g, hg, hg'⟩ := sw x.1 y.1
    obtain ⟨a, ha, ha'⟩ : ∃ a : projective K, a • x.2 = y.2 ∧ a • y.2 = x.2 := by
      by_cases h : x.2 = y.2
      · exact ⟨1, (one_smul _ _).trans h, (one_smul _ _).trans h.symm⟩
      · exact two _ _ _ _ h (Ne.symm h)
    exact ⟨act hc (g, a), Prod.ext hg ha, Prod.ext hg' ha'⟩
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨e, hx, hy⟩ := h.out (x, none) (x, some 0) (x, none) (y, none)
    (by simp) (fun he ↦ hxy (congrArg Prod.fst he))
  obtain ⟨g, hg⟩ := all e
  have he : g.1 • x = x := congrArg Prod.fst ((hg _).symm.trans hx)
  have he' : g.1 • x = y := congrArg Prod.fst ((hg _).symm.trans hy)
  exact hxy (he.symm.trans he')

end
end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
