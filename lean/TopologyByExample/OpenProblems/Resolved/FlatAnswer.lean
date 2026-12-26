/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FlatSpace
public import TopologyByExample.OpenProblems.Resolved.FlatPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
import Mathlib.Tactic

/-!
# A homogeneous aspherical complex with vanishing first homology

The alternating group on five points acts on the cycles of length three, four and five in the
complete graph on these points, hence on the product of the corresponding circles. Every
nontrivial element rotates one of the circles, so the action is free. Lift the action to the
product of the universal covers of the circles. The lifts form a group of automorphisms of an
integer grid which acts freely, and which is an extension of the alternating group by a group
of translations. Its commutator subgroup is perfect. It still contains translations in every
coordinate direction, since every cycle is reflected by an even permutation. The quotient by
the commutator subgroup is a closed flat manifold with perfect fundamental group.

Flat manifolds whose holonomy group is the alternating group on five points are classical. Their
least dimension is 15, by W. Plesken, *Minimal dimensions for flat manifolds with prescribed
holonomy*, Math. Ann. 284 (1989). The manifold here has larger dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Equiv

open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.FlatGrid

/-- Periodic parametrizations of cycles in the complete graph on five points. -/
abbrev Frame : Type := {p : ℤ → Fin 5 // ∃ m, IsPeriod p m}

instance : Finite Frame := by
  let f (p : Frame) (k : Fin 60) : Fin 5 := p.val (k.val : ℤ)
  refine Finite.of_injective f fun p q h ↦ Subtype.ext (funext fun n ↦ ?_)
  have key (p : Frame) : p.val n = f p ⟨(n % 60).toNat, by omega⟩ := by
    obtain ⟨m, hm⟩ := p.property
    change p.val n = p.val (((n % 60).toNat : ℕ) : ℤ)
    rw [Int.toNat_of_nonneg (by omega)]
    refine (hm.2 _ _).mpr ?_
    have h1 := hm.le
    have h2 := hm.1
    refine dvd_trans ?_ (Int.dvd_self_sub_emod : (60 : ℤ) ∣ n - n % 60)
    interval_cases m <;> norm_num
  rw [key p, key q, h]

theorem inv_self {A : Type} (f : Perm A) (a : A) : f⁻¹ (f a) = a := f.symm_apply_apply a

theorem self_inv {A : Type} (f : Perm A) (a : A) : f (f⁻¹ a) = a := f.apply_symm_apply a

/-- Reparametrization of a line by an automorphism of the integers. -/
def turn (e : ℤˣ) (t n : ℤ) : ℤ := e * n + t

theorem unit_cases (e : ℤˣ) : (e : ℤ) = 1 ∨ (e : ℤ) = -1 := by
  rcases Int.units_eq_one_or e with rfl | rfl <;> simp

theorem unit_mul_self (e : ℤˣ) (n : ℤ) : (e : ℤ) * (e * n) = n := by
  rcases unit_cases e with h | h <;> rw [h] <;> ring

/-- Frames with the same cycle. -/
def frameSetoid : Setoid Frame where
  r p q := ∃ e t, ∀ n, p.val n = q.val (turn e t n)
  iseqv := by
    refine ⟨fun p ↦ ⟨1, 0, fun n ↦ by simp [turn]⟩, ?_, ?_⟩
    · rintro p q ⟨e, t, h⟩
      refine ⟨e, -(e * t), fun n ↦ ?_⟩
      rw [h]
      unfold turn
      rw [mul_add, mul_neg, unit_mul_self, unit_mul_self]
      ring
    · rintro p q r ⟨e, t, h⟩ ⟨e', t', h'⟩
      refine ⟨e' * e, e' * t + t', fun n ↦ ?_⟩
      rw [h, h']
      unfold turn
      push_cast
      ring

/-- Cycles in the complete graph on five points. -/
abbrev Cyc : Type := Quotient frameSetoid

/-- The chosen parametrization of a cycle. -/
def rep (i : Cyc) : ℤ → Fin 5 := i.out.val

/-- The length of a cycle. -/
def per (i : Cyc) : ℕ := i.out.property.choose

theorem rep_period (i : Cyc) : IsPeriod (rep i) (per i) := i.out.property.choose_spec

/-- The chosen parametrizations have no coincidences other than periodicity. -/
theorem rep_unique {i j : Cyc} {e e' : ℤˣ} {t t' : ℤ}
    (h : ∀ n, rep i (turn e t n) = rep j (turn e' t' n)) :
    i = j ∧ e = e' ∧ (per i : ℤ) ∣ t - t' := by
  have h1 : i = j := by
    refine Quotient.out_equiv_out.mp ⟨e' * e, t' - e' * e * t, fun n ↦ ?_⟩
    have := h (e * n - e * t)
    have e1 : turn e t (e * n - e * t) = n := by
      unfold turn
      rw [mul_sub, unit_mul_self, unit_mul_self]
      ring
    rw [e1] at this
    refine this.trans ?_
    change rep j _ = rep j _
    congr 1
    unfold turn
    push_cast
    ring
  subst h1
  have hp := (rep_period i).2
  have h0 := (hp _ _).mp (h 0)
  have h1 := (hp _ _).mp (h 1)
  unfold turn at h0 h1
  rw [mul_zero, mul_zero, zero_add, zero_add] at h0
  refine ⟨rfl, ?_, h0⟩
  have h2 := dvd_sub h1 h0
  have h3 := (rep_period i).1
  rcases Int.units_eq_one_or e with rfl | rfl <;> rcases Int.units_eq_one_or e' with rfl | rfl
  · rfl
  · have h4 : (per i : ℤ) ∣ 2 := by
      have h5 : ((1 : ℤˣ) : ℤ) * 1 + t - (((-1 : ℤˣ) : ℤ) * 1 + t') - (t - t') = 2 := by
        push_cast
        ring
      rwa [h5] at h2
    have := Int.le_of_dvd (by norm_num) h4
    omega
  · have h4 : (per i : ℤ) ∣ 2 := by
      have h5 : ((-1 : ℤˣ) : ℤ) * 1 + t - (((1 : ℤˣ) : ℤ) * 1 + t') - (t - t') = -2 := by
        push_cast
        ring
      rwa [h5, dvd_neg] at h2
    have := Int.le_of_dvd (by norm_num) h4
    omega
  · rfl

theorem exists_rep {p : ℤ → Fin 5} {m : ℕ} (h : IsPeriod p m) :
    ∃ (i : Cyc) (e : ℤˣ) (t : ℤ), ∀ n, p n = rep i (turn e t n) := by
  let q : Frame := ⟨p, m, h⟩
  exact ⟨Quotient.mk frameSetoid q,
    frameSetoid.iseqv.symm (Quotient.mk_out (s := frameSetoid) q)⟩

/-- A permutation of the points together with a lift to the universal covers of the cycles. -/
structure Lift (g : Perm (Fin 5)) (w : Perm (Cyc → ℝ)) (σ : Perm Cyc) (e : Cyc → ℤˣ)
    (t : Cyc → ℤ) : Prop where
  /-- The permutation acts on the cycles. -/
  points : ∀ i n, g (rep i n) = rep (σ i) (turn (e i) (t i) n)
  /-- The lift acts by the same formula. -/
  line : ∀ (v : Cyc → ℝ) (i : Cyc), w v (σ i) = ((e i : ℤ) : ℝ) * v i + t i

theorem exists_lift (g : Perm (Fin 5)) : ∃ w σ e t, Lift g w σ e t := by
  have h (i : Cyc) : ∃ (j : Cyc) (e : ℤˣ) (t : ℤ), ∀ n, g (rep i n) = rep j (turn e t n) :=
    exists_rep (p := fun n ↦ g (rep i n)) (m := per i)
      ⟨(rep_period i).1, fun a b ↦ g.injective.eq_iff.trans ((rep_period i).2 a b)⟩
  choose s e t hs using h
  have hi : Function.Injective s := by
    intro i j hij
    refine (rep_unique (e := e i) (e' := e j) (t := -(e i * t i)) (t' := -(e j * t j))
      fun n ↦ g.injective ?_).1
    rw [hs, hs, hij]
    congr 1
    unfold turn
    rw [mul_add, mul_add, unit_mul_self, unit_mul_self, mul_neg, mul_neg, unit_mul_self,
      unit_mul_self]
    ring
  let σ : Perm Cyc := Equiv.ofBijective s (Finite.injective_iff_bijective.mp hi)
  have hu (e : ℤˣ) (x : ℝ) : ((e : ℤ) : ℝ) * (((e : ℤ) : ℝ) * x) = x := by
    rcases unit_cases e with h | h <;> rw [h] <;> push_cast <;> ring
  let w : Perm (Cyc → ℝ) :=
    { toFun v j := ((e (σ.symm j) : ℤ) : ℝ) * v (σ.symm j) + t (σ.symm j)
      invFun v i := ((e i : ℤ) : ℝ) * (v (σ i) - t i)
      left_inv v := by
        funext i
        simp only [symm_apply_apply, add_sub_cancel_right, hu]
      right_inv v := by
        funext j
        simp only [apply_symm_apply, hu, sub_add_cancel] }
  exact ⟨w, σ, e, t, hs, fun v i ↦ by simp [w]⟩

theorem Lift.mul {g g' w w' σ σ' e e' t t'} (h : Lift g w σ e t) (h' : Lift g' w' σ' e' t') :
    Lift (g * g') (w * w') (σ * σ') (fun i ↦ e (σ' i) * e' i)
      fun i ↦ e (σ' i) * t' i + t (σ' i) := by
  refine ⟨fun i n ↦ ?_, fun v i ↦ ?_⟩
  · rw [Perm.mul_apply, h'.points, h.points, Perm.mul_apply]
    congr 1
    unfold turn
    push_cast
    ring
  · rw [Perm.mul_apply, Perm.mul_apply, h.line, h'.line]
    push_cast
    ring

theorem Lift.inv {g w σ e t} (h : Lift g w σ e t) :
    Lift g⁻¹ w⁻¹ σ⁻¹ (fun i ↦ e (σ⁻¹ i)) fun i ↦ -(e (σ⁻¹ i) * t (σ⁻¹ i)) := by
  refine ⟨fun i n ↦ ?_, fun v i ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := σ.surjective i
    rw [Perm.inv_eq_iff_eq, h.points, inv_self]
    congr 1
    unfold turn
    rw [mul_add, unit_mul_self, mul_neg, unit_mul_self]
    ring
  · obtain ⟨i, rfl⟩ := σ.surjective i
    rw [inv_self]
    have h1 := h.line (w⁻¹ v) i
    rw [self_inv] at h1
    rw [h1]
    push_cast
    rcases unit_cases (e i) with h | h <;> rw [h] <;> push_cast <;> ring

/-- Lifts of even permutations. -/
def lifts : Subgroup (alternatingGroup (Fin 5) × Perm (Cyc → ℝ)) where
  carrier := {x | ∃ σ e t, Lift x.1.val x.2 σ e t}
  mul_mem' := fun ⟨_, _, _, h⟩ ⟨_, _, _, h'⟩ ↦ ⟨_, _, _, h.mul h'⟩
  one_mem' := ⟨1, 1, 0, fun i n ↦ by simp [turn], fun v i ↦ by simp⟩
  inv_mem' := fun ⟨_, _, _, h⟩ ↦ ⟨_, _, _, h.inv⟩

/-- The permutation under a lift. -/
def base : lifts →* alternatingGroup (Fin 5) := (MonoidHom.fst _ _).comp lifts.subtype

/-- The action of a lift. -/
def act : lifts →* Perm (Cyc → ℝ) := (MonoidHom.snd _ _).comp lifts.subtype

theorem base_surjective : Function.Surjective base := by
  intro g
  obtain ⟨w, σ, e, t, h⟩ := exists_lift g.val
  exact ⟨⟨(g, w), σ, e, t, h⟩, rfl⟩

/-- Lifts of the identity are translations. -/
theorem translation {x : lifts} (hx : base x = 1) :
    ∃ t : Cyc → ℤ, ∀ v i, act x v i = v i + t i := by
  obtain ⟨σ, e, t, h⟩ := x.property
  have hg : x.val.1.val = 1 := congrArg Subtype.val hx
  have key (i : Cyc) : σ i = i ∧ e i = 1 := by
    have h1 := rep_unique (i := i) (j := σ i) (e := 1) (t := 0) (e' := e i) (t' := t i)
      fun n ↦ by
        have := h.points i n
        rw [hg, Perm.one_apply] at this
        simpa [turn] using this
    exact ⟨h1.1.symm, h1.2.1.symm⟩
  refine ⟨t, fun v i ↦ ?_⟩
  have := h.line v i
  rw [(key i).1, (key i).2] at this
  change x.val.2 v i = _
  simpa using this

theorem ext_act {x y : lifts} (h : base x = base y) (h' : act x = act y) : x = y :=
  Subtype.ext (Prod.ext h h')

theorem kernel_commutes (a : lifts) (ha : a ∈ base.ker) (b : lifts) (hb : b ∈ base.ker) :
    a * b = b * a := by
  rw [MonoidHom.mem_ker] at ha hb
  obtain ⟨t, ht⟩ := translation ha
  obtain ⟨s, hs⟩ := translation hb
  refine ext_act (by rw [map_mul, map_mul, ha, hb]) (Equiv.ext fun v ↦ funext fun i ↦ ?_)
  rw [map_mul, map_mul, Perm.mul_apply, Perm.mul_apply, ht, hs, hs, ht]
  ring

/-- The lifts act freely. -/
theorem lifts_free {x : lifts} {v : Cyc → ℝ} (hv : act x v = v) : x = 1 := by
  by_cases hx : base x = 1
  · obtain ⟨t, ht⟩ := translation hx
    refine ext_act (by rw [hx, map_one]) (Equiv.ext fun u ↦ funext fun i ↦ ?_)
    have h1 := ht v i
    rw [hv] at h1
    rw [ht, map_one, Perm.one_apply, add_eq_left.mp h1.symm, add_zero]
  · exfalso
    obtain ⟨σ, e, t, h⟩ := x.property
    obtain ⟨p, m, s, hp, hs, hr⟩ := exists_rotated x.val.1.val
      (Perm.mem_alternatingGroup.mp x.val.1.property) fun h ↦ hx (Subtype.ext h)
    obtain ⟨i, a, b, hi⟩ := exists_rep hp
    have h1 := rep_unique (i := i) (j := σ i) (e := a) (t := a * s + b) (e' := e i * a)
      (t' := e i * b + t i) fun n ↦ by
        have h2 := hr n
        rw [hi, hi, h.points] at h2
        refine Eq.trans ?_ (h2.symm.trans ?_)
        · congr 1
          unfold turn
          ring
        · congr 1
          unfold turn
          push_cast
          ring
    obtain ⟨h2, h3, h4⟩ := h1
    have h5 : e i = 1 := by
      rw [eq_comm, mul_eq_right] at h3
      exact h3
    have h6 := h.line v i
    change act x v (σ i) = _ at h6
    rw [hv, ← h2, h5] at h6
    have h7 : t i = 0 := by
      have : ((t i : ℤ) : ℝ) = 0 := by simpa using h6
      exact_mod_cast this
    rw [h5, h7] at h4
    have h8 : (per i : ℤ) ∣ a * s := by simpa using h4
    have h9 : p s = p 0 := by
      rw [hi, hi]
      refine ((rep_period i).2 _ _).mpr ?_
      simpa [turn] using h8
    exact hs (by simpa using (hp.2 _ _).mp h9)

/-- The group of the flat manifold. -/
abbrev Deck : Type := commutator lifts

instance : MulAction Deck (Cyc → ℝ) :=
  MulAction.compHom (Cyc → ℝ) (act.comp (commutator lifts).subtype)

theorem deck_smul (x : Deck) (v : Cyc → ℝ) : x • v = act x.val v := rfl

/-- Translations by multiples of the period of a cycle. -/
theorem exists_translation (i : Cyc) (m : ℤ) : ∃ x : lifts, base x = 1 ∧ ∀ v,
    act x v i = v i + ((m * per i : ℤ) : ℝ) ∧ ∀ j ≠ i, act x v j = v j := by
  classical
  let t : Cyc → ℤ := Pi.single i (m * per i)
  let w : Perm (Cyc → ℝ) := Equiv.addRight fun j ↦ (t j : ℝ)
  have h : Lift 1 w 1 1 t := by
    refine ⟨fun j n ↦ ?_, fun v j ↦ by simp [w]⟩
    refine ((rep_period j).2 _ _).mpr ?_
    by_cases hj : j = i
    · subst hj
      simp [t, turn]
    · simp [t, turn, hj]
  refine ⟨⟨(1, w), 1, 1, t, h⟩, rfl, fun v ↦ ⟨?_, fun j hj ↦ ?_⟩⟩
  · change v i + (t i : ℝ) = _
    simp [t]
  · change v j + (t j : ℝ) = _
    simp [t, hj]

/-- Every coordinate is reflected by some lift. -/
theorem exists_reflection (i : Cyc) : ∃ (y : lifts) (σ : Perm Cyc) (e : Cyc → ℤˣ) (t : Cyc → ℤ),
    Lift y.val.1.val y.val.2 σ e t ∧ σ i = i ∧ e i = -1 := by
  obtain ⟨g, hg, h⟩ := exists_reflected (rep_period i)
  obtain ⟨w, σ, e, t, H⟩ := exists_lift g
  have h1 := rep_unique (i := i) (j := σ i) (e := -1) (t := 1) (e' := e i) (t' := t i) fun n ↦ by
    rw [← H.points, h]
    congr 1
    simp [turn]
  exact ⟨⟨(⟨g, Perm.mem_alternatingGroup.mpr hg⟩, w), σ, e, t, H⟩, σ, e, t, H, h1.1.symm,
    h1.2.1.symm⟩

/-- The commutator subgroup contains translations in every direction. -/
theorem deck_translation (i : Cyc) (m : ℤ) : ∃ x : Deck, ∀ v : Cyc → ℝ,
    (x • v) i = v i + ((m * (2 * per i) : ℤ) : ℝ) ∧ ∀ j ≠ i, (x • v) j = v j := by
  obtain ⟨a, -, ha⟩ := exists_translation i m
  obtain ⟨a', ha0, ha'⟩ := exists_translation i (-m)
  have hinv : a⁻¹ = a' := by
    refine inv_eq_of_mul_eq_one_right (lifts_free (v := 0) ?_)
    funext j
    rw [map_mul, Perm.mul_apply]
    by_cases hj : j = i
    · subst hj
      rw [(ha _).1, (ha' _).1]
      push_cast
      ring
    · rw [(ha _).2 j hj, (ha' _).2 j hj]
  obtain ⟨y, σ, e, t, H, h1, h2⟩ := exists_reflection i
  have line (v : Cyc → ℝ) (j : Cyc) : act y v (σ j) = ((e j : ℤ) : ℝ) * v j + t j := H.line v j
  refine ⟨⟨⁅a, y⁆, Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)⟩,
    fun v ↦ ?_⟩
  have h3 : act (⁅a, y⁆) v = act a (act y (act a' (act y⁻¹ v))) := by
    rw [commutatorElement_def, hinv]
    simp only [map_mul, Perm.mul_apply]
  have h4 : act y (act y⁻¹ v) = v := by
    rw [map_inv, self_inv]
  rw [deck_smul]
  change act ⁅a, y⁆ v i = _ ∧ ∀ j ≠ i, act ⁅a, y⁆ v j = _
  rw [h3]
  constructor
  · rw [(ha _).1]
    have h5 := line (act a' (act y⁻¹ v)) i
    have h6 := line (act y⁻¹ v) i
    rw [h1, h2] at h5 h6
    rw [h4] at h6
    rw [h5, (ha' _).1, h6]
    push_cast
    ring
  · intro j hj
    rw [(ha _).2 j hj]
    obtain ⟨k, rfl⟩ := σ.surjective j
    have hk : k ≠ i := fun h ↦ hj (by rw [h, h1])
    have h6 := line (act y⁻¹ v) k
    rw [h4] at h6
    rw [line, (ha' _).2 k hk, h6]

instance : Grid Cyc Deck where
  form x := by
    obtain ⟨σ, e, t, h⟩ := x.val.property
    exact ⟨σ, e, t, h.line⟩
  free x v h := Subtype.ext (lifts_free h)
  shift i := ⟨2 * per i, by
    have := (rep_period i).1
    omega, deck_translation i⟩

theorem deck_perfect : commutator Deck = ⊤ :=
  perfect_commutator base base_surjective
    (commutator_alternatingGroup_eq_top (by simp)) kernel_commutes

instance : Nonempty Cyc := by
  refine ⟨Quotient.mk _ ⟨fun n ↦ ![0, 1, 2] ⟨(n % 3).toNat, by omega⟩, 3, le_rfl, fun a b ↦ ?_⟩⟩
  have key : Function.Injective (![0, 1, 2] : Fin 3 → Fin 5) := by decide
  rw [key.eq_iff, Fin.mk.injEq]
  push_cast
  omega

/-- There is a homogeneous finite cell complex which is aspherical, has more than one point,
and has vanishing first homology. -/
theorem op11641 : FrontierMined.CWObstructionRowMUA11641 := exists_space Cyc Deck deck_perfect

end TopologyByExample.OpenProblems.Resolved.FlatGrid
