/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectBranch
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectRun
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The compact sets given by a branch

The points along a branch of approximations form countable closed sets in the model. They avoid
the forbidden nodes and meet all requirements. Each point is an allowed point of the model, or it
is a new real between two smaller models.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame Forcing.FilterMiller Filter
  TrivialAutomorphisms SplitModel.TraceFamily

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Data V} {W : ZFSet.{u} → Prop}
  {S σ t j x y z w s : ZFSet.{u}} {m n : ℕ}

/-- Countable closed sets in the model which fit the data. Their points are allowed points of the
model, or they satisfy the property in the second place. -/
structure Small (D : Data V) (W : ZFSet.{u} → Prop) (F : ZFSet.{u} → ZFSet.{u}) : Prop where
  mem : ∀ j ∈ D.J, F j ∈ V
  real : ∀ j ∈ D.J, F j ⊆ cantorRealsIn V
  countable : ∀ j ∈ D.J, IsCountableIn V (F j)
  closed : ∀ j ∈ D.J, Closed V (F j)
  point : ∀ j ∈ D.J, ∀ x ∈ F j, ZFSet.pair j x ∈ D.O ∨ W x
  safe : ∀ j ∈ D.J, ∀ x ∈ F j, ∀ s ∈ rndBinSeqs, ZFSet.pair j s ∈ D.U → ¬ s ⊆ x
  meets : ∀ n ∈ D.N, ∃ j ∈ D.J, ∃ x ∈ F j, ∃ s ∈ rndBinSeqs,
    ZFSet.pair n (ZFSet.pair j s) ∈ D.W ∧ s ⊆ x

/-- The level of a member of a sequence. -/
def lev (t : ZFSet.{u}) (n : ℕ) : ZFSet.{u} := pairFst (apply t (zfNat n))

/-- The entries of a member of a sequence. -/
def ents (t : ZFSet.{u}) (n : ℕ) : ZFSet.{u} := pairSnd (apply t (zfNat n))

/-- The set of points at a coordinate along a sequence of approximations. -/
def points (D : Data V) (t j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ∃ z ∈ pairSnd (apply t n), crd z = j ∧
    ∀ p ∈ ZFSet.prod ZFSet.omega (zfNat 2), p ∈ x ↔
      ∃ m ∈ ZFSet.omega, D.attempts.Ev (apply t m) (ent z) p) (cantorRealsIn V)

namespace Path

variable (hp : Path D.attempts W S σ t) (hS : S ⊆ D.attempts.T)
include hp hS

theorem cond (n : ℕ) : ZFSet.pair (lev t n) (ents t n) ∈ D.conditions := by
  have h : apply t (zfNat n) ∈ D.conditions := hS (apply_mem_codomain hp.func (zfNat_mem_omega n))
  obtain ⟨k, f, he⟩ := Data.mem_shape h
  rw [lev, ents, he, pairFst_pair, pairSnd_pair, ← he]
  exact h

theorem legal (n : ℕ) : D.Legal (lev t n) (ents t n) :=
  (D.mem_conditions.1 (hp.cond hS n)).2.2

theorem exists_lev (n : ℕ) : ∃ k : ℕ, lev t n = zfNat k :=
  mem_omega_iff.1 (D.mem_conditions.1 (hp.cond hS n)).1

omit hS in
theorem stronger (h : m ≤ n) : Data.Stronger (apply t (zfNat n)) (apply t (zfNat m)) :=
  hp.anti m n h

omit hS in
theorem large (k : ℕ) : ∀ᶠ n in atTop, zfNat k ⊆ lev t n := by
  obtain ⟨n, hn, -⟩ := hp.meets _ (zfNat_mem_omega k)
  exact eventually_atTop.2 ⟨n, fun m hm ↦ hn.trans (hp.stronger hm).1⟩

omit hS in
theorem extend (h : m ≤ n) (hz : z ∈ ents t m) : ∃ w ∈ ents t n, Data.Extends w z :=
  (hp.stronger h).2.1 z hz

/-- Entries with the same name have comparable points and the same coordinates. -/
theorem same (h : m ≤ n) (hz : z ∈ ents t m) (hw : w ∈ ents t n) (he : ent z = ent w) :
    Data.Extends w z := by
  obtain ⟨w', hw', h'⟩ := hp.extend h hz
  obtain rfl := (hp.legal hS n).apart _ hw' _ hw (Or.inl (h'.1.trans he))
  exact h'

omit hp hS in
theorem mem_value {e p : ZFSet.{u}} : p ∈ valueAlong D.attempts t e ↔
    p ∈ ZFSet.prod ZFSet.omega (zfNat 2) ∧ ∃ n, ∃ w ∈ ents t n, ent w = e ∧ p ∈ pnt w := by
  rw [valueAlong, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨n, hn, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    exact ⟨n, h⟩
  rintro ⟨n, h⟩
  exact ⟨_, zfNat_mem_omega n, h⟩

theorem pnt_subset (hz : z ∈ ents t n) : pnt z ⊆ valueAlong D.attempts t (ent z) := by
  intro p h
  refine mem_value.2 ⟨?_, n, z, hz, rfl, h⟩
  obtain ⟨d, -, hf⟩ := Data.pnt_func (hp.cond hS n) hz
  rcases (hp.legal hS n).node z hz with ⟨h1, -⟩ | h1
  · obtain ⟨k, hk, v, hv, rfl⟩ := BinarySequence.seq_pair h1 h
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.1 h1
    exact ZFSet.pair_mem_prod.2
      ⟨isOrdinal_omega.isTransitive _ hm (dom_eq_of_isFunc hf ▸ hk), hv⟩
  exact (mem_cantorRealsIn.1 (D.real _ _ h1)).2.1 h

/-- The value of an entry is a real. -/
theorem value_func (hz : z ∈ ents t n) :
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (valueAlong D.attempts t (ent z)) := by
  refine ⟨fun p h ↦ (mem_value.1 h).1, fun k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hk
  obtain ⟨m, hm, hmn⟩ := ((hp.large (k + 1)).and (eventually_ge_atTop n)).exists
  obtain ⟨w, hw, hwz⟩ := hp.extend hmn hz
  obtain ⟨d, hd, hf⟩ := Data.pnt_func (hp.cond hS m) hw
  have hkd := hd (hm (zfNat_mem_iff.2 (Nat.lt_succ_self k)))
  have h1 := pair_apply_mem_of_isFunc hf hkd
  refine ⟨_, hwz.1 ▸ hp.pnt_subset hS hw h1, fun c hc ↦ ?_⟩
  obtain ⟨-, i, v, hv, hve, hcv⟩ := mem_value.1 hc
  obtain ⟨q, hq, hqv⟩ := hp.extend (le_max_left i m) hv
  have h2 := hp.same hS (le_max_right i m) hw hq (hwz.1.trans (hve.symm.trans hqv.1.symm))
  obtain ⟨d', -, hf'⟩ := Data.pnt_func (hp.cond hS _) hq
  exact (apply_eq_of_mem (isFunction_of_isFunc hf') (hqv.2.2.2.1 hcv)).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hf') (h2.2.2.2.1 h1))

theorem agree_value (hz : z ∈ ents t n) :
    Agree (lev t n) (pnt z) (valueAlong D.attempts t (ent z)) := by
  obtain ⟨d, hd, hf⟩ := Data.pnt_func (hp.cond hS n) hz
  exact Data.agree_of_subset hf (hp.value_func hS hz) hd (hp.pnt_subset hS hz)

theorem mem_points (ht : t ∈ V) : x ∈ points D t j ↔
    ∃ n, ∃ z ∈ ents t n, crd z = j ∧ x = valueAlong D.attempts t (ent z) := by
  rw [points, ZFSet.mem_sep]
  have hv {e p : ZFSet.{u}} (h : p ∈ ZFSet.prod ZFSet.omega (zfNat 2)) :
      p ∈ valueAlong D.attempts t e ↔ ∃ m ∈ ZFSet.omega, D.attempts.Ev (apply t m) e p := by
    rw [valueAlong, ZFSet.mem_sep, and_iff_right h]
  constructor
  · rintro ⟨hx, n, hn, z, hz, hj, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    refine ⟨n, z, hz, hj, ZFSet.ext fun p ↦ ⟨fun hpx ↦ ?_, fun hpv ↦ ?_⟩⟩
    · have h' := (mem_cantorRealsIn.1 hx).2.1 hpx
      exact (hv h').2 ((h p h').1 hpx)
    have h' := (mem_value.1 hpv).1
    exact (h p h').2 ((hv h').1 hpv)
  rintro ⟨n, z, hz, hj, rfl⟩
  refine ⟨mem_cantorRealsIn.2 ⟨?_, hp.value_func hS hz⟩, _, zfNat_mem_omega n, z, hz, hj,
    fun p h ↦ hv h⟩
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have h3 : ent z ∈ V :=
    TransitiveModel.trans omega_mem (Data.entry_shape (hp.cond hS n) hz).1
  exact sep_mem_of_definable (by zfdef [D.attempts.def_ev]) (prod_mem omega_mem h2)

/-- The point of an entry is an allowed point, or it is new. -/
theorem value_cases (hz : z ∈ ents t n) :
    ZFSet.pair (crd z) (valueAlong D.attempts t (ent z)) ∈ D.O ∨
      W (valueAlong D.attempts t (ent z)) := by
  have hf := hp.value_func hS hz
  rcases (hp.legal hS n).node z hz with ⟨h1, -⟩ | h1
  · exact Or.inr (hp.fresh _ (Data.entry_shape (hp.cond hS n) hz).1 n ⟨z, hz, rfl, h1⟩ hf)
  refine Or.inl ?_
  have h2 := (mem_cantorRealsIn.1 (D.real _ _ h1)).2
  rwa [← isFunc_ext h2 hf fun k hk ↦ (apply_eq_of_mem (isFunction_of_isFunc hf)
    (hp.pnt_subset hS hz (pair_apply_mem_of_isFunc h2 hk))).symm]

/-- The nodes below the value of an entry are known at some level. -/
theorem node_known (hz : z ∈ ents t n) (hs : s ∈ rndBinSeqs)
    (h : s ⊆ valueAlong D.attempts t (ent z)) :
    ∃ m, ∃ w ∈ ents t m, Data.Extends w z ∧ s ⊆ pnt w := by
  obtain ⟨k, hk⟩ := (extend_prefix hs h).exists
  obtain ⟨m, hm, hmn⟩ := ((hp.large k).and (eventually_ge_atTop n)).exists
  obtain ⟨w, hw, hwz⟩ := hp.extend hmn hz
  refine ⟨m, w, hw, hwz, fun p h' ↦ ?_⟩
  obtain ⟨hpv, i, hi, b, rfl⟩ := mem_restrict.1 (hk h')
  obtain ⟨d, hd, hf⟩ := Data.pnt_func (hp.cond hS m) hw
  have h1 := pair_apply_mem_of_isFunc hf (hd (hm hi))
  have hv := isFunction_of_isFunc (hp.value_func hS hz)
  have h2 := hp.pnt_subset hS hw h1
  rw [hwz.1] at h2
  rwa [← (apply_eq_of_mem hv h2).symm.trans (apply_eq_of_mem hv hpv)]

/-- A real which cannot be separated from the points at a coordinate is one of them. -/
theorem closed_aux (ht : t ∈ V) (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (h : ∀ k : ℕ, ∃ y ∈ points D t j, Agree (zfNat k) x y) : x ∈ points D t j := by
  have h1 (m : ℕ) : ∃ z ∈ ents t m, crd z = j ∧ Agree (lev t m) (pnt z) x := by
    obtain ⟨k, hk⟩ := hp.exists_lev hS m
    obtain ⟨y, hy, hxy⟩ := h k
    rw [← hk] at hxy
    obtain ⟨n, z, hz, hzj, rfl⟩ := (hp.mem_points hS ht).1 hy
    obtain ⟨z', hz', hzz⟩ := hp.extend (le_max_left n m) hz
    obtain ⟨w, hw, hwj, hw'⟩ := (hp.stronger (le_max_right n m)).2.2 z' hz'
    refine ⟨w, hw, hwj.trans (hzz.2.1.trans hzj), ?_⟩
    have h2 := hp.agree_value hS hz'
    rw [hzz.1] at h2
    have h3 := h2.mono (hp.stronger (le_max_right n m)).1
    rcases hw' with he | ⟨-, ha⟩
    · have h4 := hp.agree_value hS hw
      rw [he, hzz.1] at h4
      exact h4.trans hxy.symm
    exact ha.trans (h3.trans hxy.symm)
  choose z hz hzj hzx using h1
  obtain ⟨m, hm⟩ := eventually_const (t := fun n ↦ ent (z n)) (r := fun n ↦ rnk (z n)) fun n ↦ by
    obtain ⟨w, hw, hwj, hw'⟩ := (hp.stronger (Nat.le_succ n)).2.2 _ (hz (n + 1))
    have hx' := (hzx (n + 1)).mono (hp.stronger (Nat.le_succ n)).1
    have hwx : Agree (lev t n) (pnt w) x := by
      rcases hw' with he | ⟨-, ha⟩
      · have h1 := hp.agree_value hS hw
        have h2 := (hp.agree_value hS (hz (n + 1))).mono (hp.stronger (Nat.le_succ n)).1
        rw [he] at h1
        exact h1.trans (h2.symm.trans hx')
      exact ha.trans hx'
    obtain rfl := (hp.legal hS n).apart _ hw _ (hz n)
      (Or.inr ⟨hwj.trans ((hzj (n + 1)).trans (hzj n).symm), hwx.trans (hzx n).symm⟩)
    rcases hw' with he | ⟨hr, -⟩
    · exact Or.inl ⟨he.symm, (hp.same hS (Nat.le_succ n) hw (hz (n + 1)) he).2.2.1⟩
    exact Or.inr hr
  refine (hp.mem_points hS ht).2 ⟨m, z m, hz m, hzj m, ?_⟩
  refine real_ext hx (hp.value_func hS (hz m)) fun k ↦ ?_
  obtain ⟨n, hn, hnm⟩ := ((hp.large k).and (eventually_ge_atTop m)).exists
  have h2 := hp.agree_value hS (hz n)
  rw [hm n hnm] at h2
  exact ((hzx n).symm.trans h2).mono hn

/-- **The compact sets given by a branch.** -/
theorem small (ht : t ∈ V) : Small D W (points D t) := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hP := prod_mem (M := V) omega_mem h2
  have hω := omega_mem (M := V)
  have hmem (j) (hj : j ∈ D.J) : points D t j ∈ V := by
    have hj' := TransitiveModel.trans D.memJ hj
    exact sep_mem_of_definable (by zfdef [D.attempts.def_ev]) cantorRealsIn_mem
  have hreal (j) : points D t j ⊆ cantorRealsIn V := ZFSet.sep_subset
  refine ⟨hmem, fun j _ ↦ hreal j, fun j hj ↦ ?_, fun j hj ↦ ?_, fun j hj x hx ↦ ?_,
    fun j hj x hx s hs hU hsx ↦ ?_, fun n hn ↦ ?_⟩
  · let g := ZFSet.pairSep (fun e x ↦ ∀ p ∈ ZFSet.prod ZFSet.omega (zfNat 2), p ∈ x ↔
      ∃ m ∈ ZFSet.omega, D.attempts.Ev (apply t m) e p) ZFSet.omega
      (powersetIn V (ZFSet.prod ZFSet.omega (zfNat 2)))
    have hv {e p : ZFSet.{u}} (h : p ∈ ZFSet.prod ZFSet.omega (zfNat 2)) :
        p ∈ valueAlong D.attempts t e ↔ ∃ m ∈ ZFSet.omega, D.attempts.Ev (apply t m) e p := by
      rw [valueAlong, ZFSet.mem_sep, and_iff_right h]
    have hg : g ∈ V := pairSep_mem (by zfdef [D.attempts.def_ev]) hω (powersetIn_mem hP)
    have hgf : ZFSet.IsFunc ZFSet.omega (powersetIn V (ZFSet.prod ZFSet.omega (zfNat 2))) g := by
      refine ⟨fun z hz ↦ ?_, fun e he ↦ ⟨valueAlong D.attempts t e, pair_mem_pairSep.2
        ⟨he, (mem_powersetIn hP).2 ⟨?_, ZFSet.sep_subset⟩, fun p h ↦ hv h⟩, fun x hx ↦ ?_⟩⟩
      · obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
        exact ZFSet.pair_mem_prod.2 ⟨ha, hb⟩
      · have he' := TransitiveModel.trans hω he
        exact sep_mem_of_definable (by zfdef [D.attempts.def_ev]) hP
      obtain ⟨-, hx, h⟩ := pair_mem_pairSep.1 hx
      have hxs := ((mem_powersetIn hP).1 hx).2
      refine ZFSet.ext fun p ↦ ⟨fun h' ↦ (hv (hxs h')).2 ((h p (hxs h')).1 h'), fun h' ↦ ?_⟩
      have h'' := (mem_value.1 h').1
      exact (h p h'').2 ((hv h'').1 h')
    refine isCountableIn_of_subset (hmem j hj) (ran_mem hg) (fun x hx ↦ ?_)
      (isCountableIn_ran_of_isFunc_omega hg hgf)
    obtain ⟨n, z, hz, -, rfl⟩ := (hp.mem_points hS ht).1 hx
    have he := (Data.entry_shape (hp.cond hS n) hz).1
    refine mem_ran.2 ⟨ent z, pair_mem_pairSep.2 ⟨he, (mem_powersetIn hP).2
      ⟨(mem_cantorRealsIn.1 (hreal j hx)).1, ZFSet.sep_subset⟩, fun p h ↦ hv h⟩⟩
  · refine (closed_iff (hreal j)).2 fun x hx hxn ↦ ?_
    by_contra! h
    exact hxn (hp.closed_aux hS ht (mem_cantorRealsIn.1 hx).2 h)
  · obtain ⟨n, z, hz, rfl, rfl⟩ := (hp.mem_points hS ht).1 hx
    exact hp.value_cases hS hz
  · obtain ⟨n, z, hz, rfl, rfl⟩ := (hp.mem_points hS ht).1 hx
    obtain ⟨m, w, hw, hwz, hsw⟩ := hp.node_known hS hz hs hsx
    exact (hp.legal hS m).safe w hw s hs (hwz.2.1 ▸ hU) hsw
  obtain ⟨m, -, h⟩ := hp.meets n (D.subN hn)
  obtain ⟨z, hz, s, hs, hW, hsz⟩ := h hn
  exact ⟨crd z, (Data.entry_shape (hp.cond hS m) hz).2.1, _,
    (hp.mem_points hS ht).2 ⟨m, z, hz, rfl, rfl⟩, s, hs, hW,
    fun _ h ↦ hp.pnt_subset hS hz (hsz h)⟩

end Path

/-- **Reflection of finitely many compact sets.** Let finitely many ranked sets of reals, not
assumed to belong to the model, fit the data. Then there is a code in the model such that every
set of natural numbers in the model gives countable closed sets in the model which fit the data.
Their points are allowed points of the model or new for the code and the given set. -/
theorem Fits.exists_small {K : ZFSet.{u} → ZFSet.{u}} {idx : ZFSet.{u} → ZFSet.{u} → ℕ}
    {ρ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} (h : Fits D K idx ρ) :
    ∃ z ∈ V, z ⊆ tuples ∧ ∀ x : Set ℕ, Real V x → ∃ F, Small D (New V z x) F := by
  obtain ⟨g, hg⟩ := h.exists_run
  obtain ⟨σ, hσ, -⟩ := hg.meets _ ZFSet.omega_zero
  obtain ⟨S, hS, hST, hc, hσS, hgood⟩ := hg.countable hσ
  obtain ⟨z, hz, hzt, h⟩ := exists_path Data.attempts_refl hS hST hc hgood hσS
  refine ⟨z, hz, hzt, fun x hx ↦ ?_⟩
  obtain ⟨t, ht, hp⟩ := h x hx
  exact ⟨_, hp.small hST ht⟩

assert_standard_axioms Fits.exists_small

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
