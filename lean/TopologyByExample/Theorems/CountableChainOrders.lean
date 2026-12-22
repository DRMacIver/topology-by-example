/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainOrbits
public import Mathlib.Order.Cover
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.SuccPred.LinearLocallyFinite
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Order.SuccPred.Int
import Mathlib.Data.Rat.Encodable
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Order.WellFoundedSet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Automorphisms and gaps in linear orders

Consequences of finiteness between points of an orbit for linear orders with finitely many orbits,
with a point of trivial stabiliser, or in which every point other than a least one has an
immediate predecessor. A linear order isomorphic to its infinite subsets, a criterion for
monotone maps to have fixed points, and monotone maps without fixed points are included.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.CountableChain

universe u

variable {L : Type u} [LinearOrder L]

/-! ### Orders whose bounded intervals are finite -/

private theorem nonempty_orderIso_int [Nonempty L] [NoMinOrder L] [NoMaxOrder L]
    (h : ∀ a b : L, (Icc a b).Finite) : Nonempty (L ≃o ℤ) := by
  classical
  let _ : LocallyFiniteOrder L := LocallyFiniteOrder.ofFiniteIcc h
  let _ : SuccOrder L := LinearLocallyFiniteOrder.succOrder L
  let _ : PredOrder L := LinearLocallyFiniteOrder.predOrder L
  exact ⟨orderIsoIntOfLinearSuccPredArch⟩

private theorem int_translation (f : ℤ ≃o ℤ) (n : ℤ) : f n = f 0 + n := by
  have h (n : ℤ) : f (n + 1) = f n + 1 := by simpa using f.map_succ n
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih => rw [h, ih, add_assoc]
  | pred n ih =>
    have := h (-(n : ℤ) - 1)
    rw [sub_add_cancel, ih] at this
    linarith

private theorem commute_of_finite_Icc [NoMinOrder L] [NoMaxOrder L]
    (h : ∀ a b : L, (Icc a b).Finite) (f g : L ≃o L) (x : L) : f (g x) = g (f x) := by
  have : Nonempty L := ⟨x⟩
  obtain ⟨e⟩ := nonempty_orderIso_int h
  have key (f g : L ≃o L) : e (f (g x)) = (e.symm.trans f).trans e 0 +
      ((e.symm.trans g).trans e 0 + e x) := by
    rw [← int_translation, ← int_translation]
    simp
  apply e.injective
  rw [key, key]
  ring

/-- An infinite linear order with finite initial segments is isomorphic to the natural numbers. -/
theorem nonempty_orderIso_nat [Infinite L] (h : ∀ x : L, (Iic x).Finite) : Nonempty (L ≃o ℕ) := by
  classical
  let f (x : L) : ℕ := (Iio x).ncard
  have hf : StrictMono f := fun a b hab ↦ ncard_lt_ncard
    ⟨Iio_subset_Iio hab.le, fun h' ↦ lt_irrefl a (h' hab)⟩ ((h b).subset Iio_subset_Iic_self)
  have : Infinite (range f) := (infinite_range_of_injective hf.injective).to_subtype
  exact ⟨(hf.orderIso f).trans (Nat.Subtype.orderIsoOfNat (range f)).symm⟩

/-- An infinite linear order with finite initial segments is isomorphic to its infinite subsets. -/
theorem nonempty_orderIso_subset (h : ∀ x : L, (Iic x).Finite) (s : Set L) (hs : s.Infinite) :
    Nonempty (L ≃o s) := by
  have : Infinite s := hs.to_subtype
  have : Infinite L := Infinite.of_injective _ (Subtype.val_injective (p := (· ∈ s)))
  obtain ⟨e⟩ := nonempty_orderIso_nat h
  obtain ⟨e'⟩ := nonempty_orderIso_nat (L := s) fun x ↦
    Finite.of_finite_image ((h x).subset (by rintro _ ⟨y, hy, rfl⟩; exact hy))
      Subtype.val_injective.injOn
  exact ⟨e.trans e'.symm⟩

/-! ### Predecessors -/

theorem exists_covBy_of_finite {o x : L} (h : o < x) (hf : (Ico o x).Finite) : ∃ p, p ⋖ x := by
  obtain ⟨p, hp, hm⟩ := hf.exists_maximal ⟨o, le_rfl, h⟩
  exact ⟨p, hp.2, fun w hpw hwx ↦ (hm ⟨hp.1.trans hpw.le, hwx⟩ hpw.le).not_gt hpw⟩

/-- With immediate predecessors and finitely many orbits, a greatest element forces finiteness:
the iterated predecessors of the greatest element are fixed by all automorphisms. -/
theorem finite_of_isTop (hp : ∀ x : L, ¬IsMin x → ∃ p, p ⋖ x) {S : Set L} (hS : S.Finite)
    (hSx : ∀ x, ∃ s ∈ S, x ∈ orbit s) {m : L} (hm : IsTop m) : Finite L := by
  classical
  let p (x : L) : L := if h : IsMin x then x else (hp x h).choose
  have p_min (x : L) (h : IsMin x) : p x = x := dite_eq_left h
  have p_cov (x : L) (h : ¬IsMin x) : p x ⋖ x := by
    have : p x = (hp x h).choose := dite_eq_right h
    exact this ▸ (hp x h).choose_spec
  have fixed (n : ℕ) (g : L ≃o L) : g (p^[n] m) = p^[n] m := by
    induction n with
    | zero => exact le_antisymm (hm _) (by simpa using g.monotone (hm (g.symm m)))
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      by_cases h : IsMin (p^[n] m)
      · rw [p_min _ h, ih]
      · have h₁ := p_cov _ h
        have h₂ : g (p (p^[n] m)) ⋖ p^[n] m := by simpa [ih] using (apply_covBy_apply_iff g).2 h₁
        exact h₂.unique_left h₁
  have mem (n : ℕ) : p^[n] m ∈ S := by
    obtain ⟨s, hs, g, hg⟩ := hSx (p^[n] m)
    have := fixed n g
    rwa [g.injective (hg.trans this.symm)] at hs
  have reach : ∃ n, IsMin (p^[n] m) := by
    by_contra! h
    have : StrictAnti fun n ↦ p^[n] m := strictAnti_nat_of_succ_lt fun n ↦ by
      rw [Function.iterate_succ_apply']
      exact (p_cov _ (h n)).lt
    exact (infinite_of_injective_forall_mem this.injective mem) hS
  obtain ⟨n, hn⟩ := reach
  have all (x : L) (k : ℕ) : x ∈ S ∨ x ≤ p^[k] m := by
    induction k with
    | zero => exact .inr (hm x)
    | succ k ih =>
      refine ih.imp_right (fun h ↦ ?_) |>.elim .inl id
      by_cases hmin : IsMin (p^[k] m)
      · right
        rwa [Function.iterate_succ_apply', p_min _ hmin]
      · rcases h.eq_or_lt with h | h
        · exact .inl (h ▸ mem k)
        · right
          rw [Function.iterate_succ_apply']
          exact (p_cov _ hmin).le_of_lt h
  refine Set.finite_univ_iff.1 (hS.subset fun x _ ↦ ?_)
  rcases all x n with h | h
  · exact h
  · exact hn.eq_of_le h ▸ mem n

/-- With immediate predecessors, no least element and finitely many orbits, passing to the
predecessor is an automorphism. -/
theorem exists_fixed_point_free (hp : ∀ x : L, ∃ p, p ⋖ x) {S : Set L} (hS : S.Finite)
    (hSx : ∀ x, ∃ s ∈ S, x ∈ orbit s) : ∃ g : L ≃o L, ∀ x, g x ≠ x := by
  choose p hp using hp
  have mono : StrictMono p := fun a b hab ↦ (hp a).lt.trans_le ((hp b).le_of_lt hab)
  have comm (g : L ≃o L) (x : L) : g (p x) = p (g x) :=
    ((apply_covBy_apply_iff g).2 (hp x)).unique_left (hp _)
  have comm' (g : L ≃o L) (n : ℕ) (x : L) : g (p^[n] x) = p^[n] (g x) :=
    (Function.Semiconj.iterate_right (f := g) (ga := p) (gb := p) (comm g) n) x
  have surj : Function.Surjective p := fun x ↦ by
    choose s hs k hk using show ∀ n : ℕ, ∃ s ∈ S, ∃ g : L ≃o L, g s = p^[n] x from
      fun n ↦ hSx _
    have := hS.to_subtype
    obtain ⟨i, j, hij, h⟩ :=
      Finite.exists_ne_map_eq_of_infinite fun n : ℕ ↦ (⟨s n, hs n⟩ : S)
    wlog hlt : i < j generalizing i j
    · exact this j i hij.symm h.symm (lt_of_le_of_ne (not_lt.1 hlt) hij.symm)
    have hs' : s i = s j := congrArg Subtype.val h
    let g : L ≃o L := (k i).symm.trans (k j)
    have hg : g (p^[i] x) = p^[j] x := by
      rw [← hk i, ← hk j, hs']
      simp [g]
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    rw [comm', add_assoc, Function.iterate_add_apply] at hg
    have hg' := (mono.iterate i).injective hg
    refine ⟨p^[d] (g.symm x), ?_⟩
    have h' : p (p^[d] (g.symm x)) = p^[d + 1] (g.symm x) :=
      (Function.iterate_succ_apply' p d (g.symm x)).symm
    rw [h', ← comm', ← hg']
    simp
  exact ⟨mono.orderIsoOfSurjective p surj, fun x ↦ (hp x).lt.ne⟩

/-- A nontrivial countable linear order with one orbit has an automorphism without fixed
points. -/
theorem exists_fixed_point_free_of_transitive [Countable L] [Nontrivial L]
    (h : ∀ x y : L, y ∈ orbit x) : ∃ g : L ≃o L, ∀ x, g x ≠ x := by
  obtain ⟨a, b, hab⟩ := exists_pair_lt L
  have : NoMinOrder L := ⟨fun x ↦ by
    obtain ⟨g, rfl⟩ := h b x
    exact ⟨g a, g.strictMono hab⟩⟩
  have : NoMaxOrder L := ⟨fun x ↦ by
    obtain ⟨g, rfl⟩ := h a x
    exact ⟨g b, g.strictMono hab⟩⟩
  by_cases hd : DenselyOrdered L
  · obtain ⟨e⟩ := iso_of_countable_dense L ℚ
    refine ⟨(e.trans (OrderIso.addRight (1 : ℚ))).trans e.symm, fun x hx ↦ ?_⟩
    have := congrArg e hx
    simp at this
  · obtain ⟨c, d, hcd⟩ : ∃ c d : L, c ⋖ d := by
      by_contra! hn
      exact hd ⟨fun c d hcd ↦ (not_covBy_iff hcd).1 (hn c d)⟩
    refine exists_fixed_point_free (fun x ↦ ?_) (finite_singleton a) fun x ↦ ⟨a, rfl, h a x⟩
    obtain ⟨g, rfl⟩ := h d x
    exact ⟨g c, (apply_covBy_apply_iff g).2 hcd⟩

/-! ### Countably many automorphisms -/

private theorem exists_lt_mem_orbit {x : L} {g : L ≃o L} (h : g x ≠ x) :
    ∃ k : L ≃o L, x < k x := by
  rcases lt_or_gt_of_ne h with h | h
  · exact ⟨g.symm, by rwa [← g.lt_iff_lt, g.apply_symm_apply]⟩
  · exact ⟨g, h⟩

private theorem symm_lt {x : L} {k : L ≃o L} (h : x < k x) : k.symm x < x := by
  rwa [← k.lt_iff_lt, k.apply_symm_apply]

/-- A countable linear order with countably many automorphisms has an abelian automorphism
group. -/
theorem commute_of_countable [Countable L] [Countable (L ≃o L)] (f g : L ≃o L) (x : L) :
    f (g x) = g (f x) := by
  by_cases h : ∃ k : L ≃o L, k x ≠ x
  · obtain ⟨k, hk⟩ := h
    obtain ⟨k, hk⟩ := exists_lt_mem_orbit hk
    let res (k : L ≃o L) : orbit x ≃o orbit x :=
      { toFun := fun y ↦ ⟨k y, (apply_mem_orbit k).2 y.property⟩
        invFun := fun y ↦ ⟨k.symm y, (apply_mem_orbit k.symm).2 y.property⟩
        left_inv := fun y ↦ by simp
        right_inv := fun y ↦ by simp
        map_rel_iff' := by simp }
    have : NoMaxOrder (orbit x) := ⟨fun ⟨y, hy⟩ ↦ by
      obtain ⟨u, rfl⟩ := hy
      exact ⟨⟨u (k x), (k.trans u), rfl⟩, u.strictMono hk⟩⟩
    have : NoMinOrder (orbit x) := ⟨fun ⟨y, hy⟩ ↦ by
      obtain ⟨u, rfl⟩ := hy
      exact ⟨⟨u (k.symm x), (k.symm.trans u), rfl⟩, u.strictMono (symm_lt hk)⟩⟩
    have fin (a b : orbit x) : (Icc a b).Finite := by
      refine Finite.of_finite_image ((finite_orbit_inter_uIcc a.property b.property).subset ?_)
        Subtype.val_injective.injOn
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨y.property, Icc_subset_uIcc hy⟩
    exact congrArg Subtype.val
      (commute_of_finite_Icc fin (res f) (res g) ⟨x, mem_orbit_self x⟩)
  · push Not at h
    simp [h]

/-- With countably many automorphisms and finitely many orbits, intervals between points of one
orbit are finite. -/
theorem finite_Icc_of_mem_orbit [Countable L] [Countable (L ≃o L)] {S : Set L} (hS : S.Finite)
    (hSx : ∀ x, ∃ s ∈ S, x ∈ orbit s) {x a b : L} (ha : a ∈ orbit x) (hb : b ∈ orbit x) :
    (Icc a b).Finite := by
  obtain ⟨u, rfl⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  let k : L ≃o L := u.symm.trans v
  have hk : k (u x) = v x := by simp [k]
  refine (hS.biUnion (t := fun s ↦ orbit s ∩ Icc (u x) (v x)) fun s _ ↦ ?_).subset fun y hy ↦ ?_
  · rcases (orbit s ∩ Icc (u x) (v x)).eq_empty_or_nonempty with h | ⟨a, ha, h₁, h₂⟩
    · rw [h]
      exact finite_empty
    · refine (finite_orbit_inter_uIcc ((apply_mem_orbit k.symm).2 ha)
        ((apply_mem_orbit k).2 ha)).subset (inter_subset_inter_right _ fun y hy ↦ ?_)
      refine Icc_subset_uIcc ⟨le_trans ?_ hy.1, hy.2.trans ?_⟩
      · rw [← k.le_iff_le, k.apply_symm_apply, hk]
        exact h₂
      · rw [← hk]
        exact k.monotone h₁
  · obtain ⟨s, hs, h⟩ := hSx y
    exact mem_biUnion hs ⟨h, hy⟩

/-- With countably many automorphisms, one of them without fixed points, and finitely many orbits,
every point has an immediate predecessor. -/
theorem exists_covBy_of_fixed_point_free [Countable L] [Countable (L ≃o L)] {S : Set L}
    (hS : S.Finite) (hSx : ∀ x, ∃ s ∈ S, x ∈ orbit s) {g : L ≃o L} (hg : ∀ x, g x ≠ x) (x : L) :
    ∃ p, p ⋖ x := by
  obtain ⟨k, hk⟩ := exists_lt_mem_orbit (hg x)
  exact exists_covBy_of_finite (symm_lt hk) ((finite_Icc_of_mem_orbit hS hSx ⟨k.symm, rfl⟩
    (mem_orbit_self x)).subset Ico_subset_Icc_self)

/-! ### A point with trivial stabiliser -/

section Trivial

variable {S : Set L} (hS : S.Finite) (hSx : ∀ x, ∃ s ∈ S, x ∈ orbit s) {z : L}
  (hz : ∀ g : L ≃o L, g z = z → ∀ x, g x = x)

private def hull (z : L) : Set L := {y | (∃ a ∈ orbit z, a ≤ y) ∧ ∃ b ∈ orbit z, y ≤ b}

private theorem self_mem_hull (z : L) : z ∈ hull z :=
  ⟨⟨z, mem_orbit_self z, le_rfl⟩, z, mem_orbit_self z, le_rfl⟩

private theorem hull_ordConnected (z : L) : (hull z).OrdConnected := ⟨fun _ hu _ hv _ hw ↦
  ⟨hu.1.imp fun _ h ↦ ⟨h.1, h.2.trans hw.1⟩, hv.2.imp fun _ h ↦ ⟨h.1, hw.2.trans h.2⟩⟩⟩

include hz

/-- If one point of a countable order has trivial stabiliser, there are countably many
automorphisms. -/
theorem countable_of_trivial_stabiliser [Countable L] : Countable (L ≃o L) := by
  refine Function.Injective.countable (f := fun g : L ≃o L ↦ g z) fun f g h ↦ ?_
  ext x
  have := hz (f.trans g.symm) (by simp [show f z = g z from h]) x
  simpa using congrArg g this

private theorem fixed_of_notMem_hull {y : L} (hy : y ∉ hull z) (k : L ≃o L) : k y = y := by
  have inv (k : L ≃o L) (w : L) (h : w ∈ hull z) : k w ∈ hull z :=
    ⟨h.1.elim fun a h ↦ ⟨k a, (apply_mem_orbit k).2 h.1, k.monotone h.2⟩,
      h.2.elim fun a h ↦ ⟨k a, (apply_mem_orbit k).2 h.1, k.monotone h.2⟩⟩
  let ψ : hull z ≃o hull z :=
    { toFun := fun y ↦ ⟨k y, inv k y y.property⟩
      invFun := fun y ↦ ⟨k.symm y, inv k.symm y y.property⟩
      left_inv := fun y ↦ by simp
      right_inv := fun y ↦ by simp
      map_rel_iff' := by simp }
  obtain ⟨Ψ, hΨ, hΨ'⟩ : ∃ Ψ : L ≃o L, (∀ w : hull z, Ψ w = ψ w) ∧ ∀ w ∉ hull z, Ψ w = w :=
    exists_extension (hull_ordConnected z) ψ
  have := hz (k.trans Ψ.symm) (by
    have := hΨ ⟨z, self_mem_hull z⟩
    simp only [OrderIso.trans_apply, OrderIso.symm_apply_eq]
    exact this.symm) y
  rw [OrderIso.trans_apply, OrderIso.symm_apply_eq, hΨ' y hy] at this
  exact this

include hS hSx

private theorem finite_compl_hull : (hull z)ᶜ.Finite := hS.subset fun y hy ↦ by
  obtain ⟨s, hs, g, rfl⟩ := hSx y
  have := fixed_of_notMem_hull hz hy g
  rwa [← g.injective this] at hs

private theorem finite_Icc_hull [Countable L] {a b : L} (ha : a ∈ hull z) (hb : b ∈ hull z) :
    (Icc a b).Finite := by
  have := countable_of_trivial_stabiliser hz
  obtain ⟨u, hu, hua⟩ := ha.1
  obtain ⟨v, hv, hbv⟩ := hb.2
  exact (finite_Icc_of_mem_orbit hS hSx hu hv).subset (Icc_subset_Icc hua hbv)

private theorem finite_or_moves : Finite L ∨ ∃ g : L ≃o L, z < g z := by
  by_cases h : ∃ g : L ≃o L, g z ≠ z
  · obtain ⟨g, hg⟩ := h
    exact .inr (exists_lt_mem_orbit hg)
  · push Not at h
    refine .inl (Set.finite_univ_iff.1 (hS.subset fun x _ ↦ ?_))
    obtain ⟨s, hs, g, rfl⟩ := hSx x
    rwa [hz g (h g)]

private theorem moves_hull [Countable L] {g : L ≃o L} (hg : z < g z) {y : L} (hy : y ∈ hull z) :
    g y ≠ y := by
  intro hgy
  have hgy' (n : ℕ) : (g ^ n) y = y := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ, RelIso.mul_apply, hgy, ih]
  have mono : StrictMono fun n : ℕ ↦ (g ^ n) z := strictMono_nat_of_lt_succ fun n ↦ by
    rw [pow_succ]
    exact (g ^ n).strictMono hg
  have hgs : g.symm y = y := by rw [OrderIso.symm_apply_eq, hgy]
  have hgs' (n : ℕ) : (g.symm ^ n) y = y := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ, RelIso.mul_apply, hgs, ih]
  have anti : StrictAnti fun n : ℕ ↦ (g.symm ^ n) z := strictAnti_nat_of_succ_lt fun n ↦ by
    rw [pow_succ]
    exact (g.symm ^ n).strictMono (symm_lt hg)
  rcases le_total z y with h | h
  · refine infinite_of_injective_forall_mem mono.injective (fun n ↦ ?_)
      (finite_Icc_hull hS hSx hz (self_mem_hull z) hy)
    exact ⟨mono.monotone (Nat.zero_le n), by simpa [hgy' n] using (g ^ n).monotone h⟩
  · refine infinite_of_injective_forall_mem anti.injective (fun n ↦ ?_)
      (finite_Icc_hull hS hSx hz hy (self_mem_hull z))
    exact ⟨by simpa [hgs' n] using (g.symm ^ n).monotone h, anti.antitone (Nat.zero_le n)⟩

/-- An automorphism without fixed points and a point of trivial stabiliser leave only one orbit,
in the presence of finitely many. -/
theorem transitive_of_fixed_point_free [Countable L] {g : L ≃o L} (hg : ∀ x, g x ≠ x) (x y : L) :
    y ∈ orbit x := by
  have all (w : L) : w ∈ hull z := by
    by_contra h
    exact hg w (fixed_of_notMem_hull hz h g)
  have : NoMaxOrder L := ⟨fun x ↦ by
    obtain ⟨k, hk⟩ := exists_lt_mem_orbit (hg x)
    exact ⟨_, hk⟩⟩
  have : NoMinOrder L := ⟨fun x ↦ by
    obtain ⟨k, hk⟩ := exists_lt_mem_orbit (hg x)
    exact ⟨_, symm_lt hk⟩⟩
  have : Nonempty L := ⟨x⟩
  obtain ⟨e⟩ := nonempty_orderIso_int fun a b : L ↦ finite_Icc_hull hS hSx hz (all a) (all b)
  exact ⟨(e.trans (OrderIso.addRight (e y - e x))).trans e.symm, by simp⟩

private theorem mem_hull_of_no_top (hmax : ¬∃ m : L, IsTop m) {y : L}
    (hy : z ≤ y) : y ∈ hull z := by
  by_contra h
  have fin : {w | w ∉ hull z ∧ z ≤ w}.Finite :=
    (finite_compl_hull hS hSx hz).subset fun w hw ↦ hw.1
  obtain ⟨m, hm, hm'⟩ := fin.exists_maximal ⟨y, h, hy⟩
  refine hmax ⟨m, fun w ↦ ?_⟩
  by_contra! hw
  refine hw.not_ge (hm' ⟨fun hw' ↦ hm.1 ?_, hm.2.trans hw.le⟩ hw.le)
  exact (hull_ordConnected z).out (self_mem_hull z) hw' ⟨hm.2, hw.le⟩

/-- Finitely many orbits and a point of trivial stabiliser give immediate predecessors when there
is no greatest element. -/
theorem exists_covBy_of_trivial_stabiliser [Countable L] (hmax : ¬∃ m : L, IsTop m) {x : L}
    (hx : ¬IsMin x) : ∃ p, p ⋖ x := by
  obtain ⟨w, hw⟩ := not_isMin_iff.1 hx
  rcases finite_or_moves hS hSx hz with h | ⟨g, hg⟩
  · exact exists_covBy_of_finite hw (toFinite _)
  · by_cases h : x ∈ hull z
    · obtain ⟨_, ⟨k, rfl⟩, ha⟩ := h.1
      have hlt : k (g.symm z) < x := (k.strictMono (symm_lt hg)).trans_le ha
      refine exists_covBy_of_finite hlt ((finite_Icc_hull hS hSx hz ?_ h).subset
        Ico_subset_Icc_self)
      have : k (g.symm z) ∈ orbit z := ⟨g.symm.trans k, rfl⟩
      exact ⟨⟨_, this, le_rfl⟩, _, this, le_rfl⟩
    · have hxz : x < z := by
        by_contra! h'
        exact h (mem_hull_of_no_top hS hSx hz hmax h')
      refine exists_covBy_of_finite hw ((finite_compl_hull hS hSx hz).subset fun y hy hy' ↦ h ?_)
      exact (hull_ordConnected z).out hy' (self_mem_hull z) ⟨hy.2.le, hxz.le⟩

/-- Finitely many orbits, a point of trivial stabiliser and no endpoints give an automorphism
without fixed points, unless the order is finite. -/
theorem finite_or_fixed_point_free [Countable L] (hmax : ¬∃ m : L, IsTop m)
    (hmin : ¬∃ m : L, IsBot m) : Finite L ∨ ∃ g : L ≃o L, ∀ x, g x ≠ x := by
  refine (finite_or_moves hS hSx hz).imp_right fun ⟨g, hg⟩ ↦ ⟨g, fun x ↦ ?_⟩
  refine moves_hull hS hSx hz hg ?_
  rcases le_total z x with h | h
  · exact mem_hull_of_no_top hS hSx hz hmax h
  · by_contra hx
    have fin : {w | w ∉ hull z ∧ w ≤ z}.Finite :=
      (finite_compl_hull hS hSx hz).subset fun w hw ↦ hw.1
    obtain ⟨m, hm, hm'⟩ := fin.exists_minimal ⟨x, hx, h⟩
    refine hmin ⟨m, fun w ↦ ?_⟩
    by_contra! hw
    refine hw.not_ge (hm' ⟨fun hw' ↦ hm.1 ?_, hw.le.trans hm.2⟩ hw.le)
    exact (hull_ordConnected z).out hw' (self_mem_hull z) ⟨hw.le, hm.2⟩

/-- Finitely many orbits, a point of trivial stabiliser and a greatest element give least upper
bounds of nonempty sets. -/
theorem exists_isLUB_of_trivial_stabiliser [Countable L] {m : L} (hm : IsTop m) {A : Set L}
    (hA : A.Nonempty) : ∃ u, IsLUB A u := by
  have max_of {B : Set L} (hB : B ⊆ A) (hBf : B.Finite) (hBn : B.Nonempty)
      (h : ∀ a ∈ A, a ∈ B ∨ ∃ b ∈ B, a ≤ b) : ∃ u, IsLUB A u := by
    obtain ⟨u, hu, hu'⟩ := hBf.exists_maximal hBn
    have hle (b : L) (hb : b ∈ B) : b ≤ u := (le_total b u).elim id (hu' hb)
    refine ⟨u, fun a ha ↦ ?_, fun v hv ↦ hv (hB hu)⟩
    rcases h a ha with h | ⟨b, hb, hab⟩
    exacts [hle a h, hab.trans (hle b hb)]
  rcases finite_or_moves hS hSx hz with h | ⟨g, hg⟩
  · exact max_of subset_rfl (toFinite _) hA fun a ha ↦ .inl ha
  let U : Set L := {w | w ∉ hull z ∧ z ≤ w}
  have hU : U.Finite := (finite_compl_hull hS hSx hz).subset fun w hw ↦ hw.1
  have above {u w : L} (hu : u ∈ U) (hw : w ∉ U) : w ≤ u := by
    by_contra! h
    refine hw ⟨fun hw' ↦ hu.1 ?_, hu.2.trans h.le⟩
    exact (hull_ordConnected z).out (self_mem_hull z) hw' ⟨hu.2, h.le⟩
  have hmU : m ∈ U := ⟨fun ⟨_, _, ⟨k, rfl⟩, hb⟩ ↦
    ((k.strictMono hg).trans_le (hm _)).not_ge hb, hm z⟩
  by_cases h₁ : (A ∩ U).Nonempty
  · obtain ⟨u, hu⟩ := h₁
    exact max_of inter_subset_left (hU.subset inter_subset_right) ⟨u, hu⟩ fun a ha ↦
      (em (a ∈ U)).imp (fun h ↦ ⟨ha, h⟩) fun h ↦ ⟨u, hu, above hu.2 h⟩
  rw [not_nonempty_iff_eq_empty] at h₁
  have hAU (a : L) (ha : a ∈ A) : a ∉ U := fun h ↦ (h₁ ▸ (⟨ha, h⟩ : a ∈ A ∩ U) : a ∈ (∅ : Set L))
  by_cases h₂ : (A ∩ hull z).Nonempty
  · obtain ⟨a, ha, haz⟩ := h₂
    by_cases h₃ : ∃ b ∈ hull z, ∀ w ∈ A, w ≤ b
    · obtain ⟨b, hb, hAb⟩ := h₃
      exact max_of (B := A ∩ Icc a b) inter_subset_left
        ((finite_Icc_hull hS hSx hz haz hb).subset inter_subset_right)
        ⟨a, ha, le_rfl, hAb a ha⟩ fun w hw ↦ by
          rcases le_total a w with h | h
          · exact .inl ⟨hw, h, hAb w hw⟩
          · exact .inr ⟨a, ⟨ha, le_rfl, hAb a ha⟩, h⟩
    · obtain ⟨u, hu, hu'⟩ := hU.exists_minimal ⟨m, hmU⟩
      refine ⟨u, fun w hw ↦ above hu (hAU w hw), fun v hv ↦ ?_⟩
      have hv' : v ∈ U := by
        have hvh : v ∉ hull z := fun h ↦ h₃ ⟨v, h, hv⟩
        refine ⟨hvh, ?_⟩
        by_contra! h
        exact hvh ((hull_ordConnected z).out haz (self_mem_hull z) ⟨hv ha, h.le⟩)
      exact (le_total u v).elim id (hu' hv')
  · refine max_of subset_rfl ((finite_compl_hull hS hSx hz).subset fun a ha h ↦ h₂ ⟨a, ha, h⟩) hA
      fun a ha ↦ .inl ha

/-- A countable linear order with finitely many orbits and a point of trivial stabiliser is finite
or consists of a convex copy of the integers and finitely many further points. -/
theorem finite_or_exists_int [Countable L] :
    Finite L ∨ ∃ f : ℤ ↪o L, (range f).OrdConnected ∧ (range f)ᶜ.Finite := by
  refine (finite_or_moves hS hSx hz).imp_right fun ⟨g, hg⟩ ↦ ?_
  have : Nonempty (hull z) := ⟨⟨z, self_mem_hull z⟩⟩
  have : NoMaxOrder (hull z) := ⟨fun ⟨y, hy⟩ ↦ by
    obtain ⟨_, ⟨u, rfl⟩, h⟩ := hy.2
    have hu : u (g z) ∈ orbit z := ⟨g.trans u, rfl⟩
    exact ⟨⟨u (g z), ⟨_, hu, le_rfl⟩, _, hu, le_rfl⟩, h.trans_lt (u.strictMono hg)⟩⟩
  have : NoMinOrder (hull z) := ⟨fun ⟨y, hy⟩ ↦ by
    obtain ⟨_, ⟨u, rfl⟩, h⟩ := hy.1
    have hu : u (g.symm z) ∈ orbit z := ⟨g.symm.trans u, rfl⟩
    exact ⟨⟨u (g.symm z), ⟨_, hu, le_rfl⟩, _, hu, le_rfl⟩,
      (u.strictMono (symm_lt hg)).trans_le h⟩⟩
  obtain ⟨e⟩ := nonempty_orderIso_int (L := hull z) fun a b ↦ by
    refine Finite.of_finite_image ((finite_Icc_hull hS hSx hz a.property b.property).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨y, hy, rfl⟩
    exact hy
  have hr : range (e.symm.toOrderEmbedding.trans (OrderEmbedding.subtype (· ∈ hull z))) =
      hull z := by
    ext y
    refine ⟨?_, fun hy ↦ ⟨e ⟨y, hy⟩, by simp⟩⟩
    rintro ⟨n, rfl⟩
    exact (e.symm n).property
  refine ⟨e.symm.toOrderEmbedding.trans (OrderEmbedding.subtype (· ∈ hull z)), ?_, ?_⟩
  · rw [hr]
    exact hull_ordConnected z
  · rw [hr]
    exact finite_compl_hull hS hSx hz

end Trivial

/-! ### Fixed points of monotone maps -/

/-- A monotone self-map has a fixed point if there is a least element and nonempty sets have least
upper bounds. -/
theorem exists_fixed_point {b : L} (hb : IsBot b)
    (h : ∀ A : Set L, A.Nonempty → ∃ u, IsLUB A u) {f : L → L} (hf : Monotone f) :
    ∃ x, f x = x := by
  obtain ⟨u, hu⟩ := h {x | x ≤ f x} ⟨b, hb _⟩
  have h₁ : u ≤ f u := hu.2 fun x hx ↦ le_trans hx (hf (hu.1 hx))
  exact ⟨u, le_antisymm (hu.1 (hf h₁)) h₁⟩

/-- An order without a greatest element has a monotone self-map moving every point up. -/
theorem exists_monotone_gt [NoMaxOrder L] : ∃ f : L → L, Monotone f ∧ ∀ x, x < f x := by
  classical
  let W : Set L := {a | ∀ b, WellOrderingRel b a → b < a}
  have cof : IsCofinal W := isCofinal_setOfPred_imp_lt (WellOrderingRel (α := L))
  have wf : W.WellFoundedOn (· < ·) := by
    refine (Set.WellFoundedOn.mono' (r := WellOrderingRel) ?_
      (WellOrderingRel.isWellOrder.wf.wellFoundedOn))
    intro a ha b hb hab
    rcases trichotomous_of WellOrderingRel a b with h | h | h
    · exact h
    · exact (hab.ne h).elim
    · exact ((ha b h).not_gt hab).elim
  have ne (x : L) : ∃ w ∈ W, x < w := by
    obtain ⟨y, hy⟩ := exists_gt x
    obtain ⟨w, hw, hyw⟩ := cof y
    exact ⟨w, hw, hy.trans_le hyw⟩
  have least (x : L) : ∃ w ∈ W, x < w ∧ ∀ v ∈ W, x < v → w ≤ v := by
    obtain ⟨w, hw, hxw⟩ := ne x
    obtain ⟨⟨m, hm⟩, hxm, hmin⟩ :=
      WellFounded.has_min (r := fun a b : W ↦ a.val < b.val) wf {w : W | x < w} ⟨⟨w, hw⟩, hxw⟩
    exact ⟨m, hm, hxm, fun v hv hxv ↦ not_lt.1 (hmin ⟨v, hv⟩ hxv)⟩
  choose f hf hxf hmin using least
  exact ⟨f, fun a b hab ↦ hmin a _ (hf b) (hab.trans_lt (hxf b)), hxf⟩

end TopologyByExample.CountableChain
