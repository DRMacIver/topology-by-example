/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsCode
public import TopologyByExample.OpenProblems.Resolved.FilterModelsSkeleton
import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# The forcing with big families and promises

A condition is a pair `(Z, S)` of a big family and a set of nodes, as in the forcing with big
families, together with a promise for which `Z` is wide. In the order a condition may grow its
promise, and it is only required that every family refining the stronger one and wide for its
promise is wide for the weaker promise. One formula defines this order in all transitive models.

This is a variant of the forcing of O. Guzmán and D. Kalajdzievski, *The ultrafilter and almost
disjointness numbers*, Adv. Math. 386 (2021).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.TreePoset

/-- The code of a pair with a promise. -/
noncomputable def code' (p : Pre) (𝒜 : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (cd p) (ZFSet.pair con 𝒜)

/-- Different pairs with promises have different codes. -/
theorem code'_inj {p q : Pre} {𝒜 ℬ : ZFSet.{u}} :
    code' p 𝒜 = code' q ℬ ↔ p = q ∧ 𝒜 = ℬ := by
  rw [code', code', ZFSet.pair_inj, ZFSet.pair_inj]
  exact ⟨fun ⟨h, _, h'⟩ ↦ ⟨cd_injective h, h'⟩, fun ⟨h, h'⟩ ↦ ⟨h ▸ rfl, rfl, h'⟩⟩

/-- A pair with a promise is a condition. -/
structure Full (V : Set ZFSet.{u}) (p : Pre) (𝒜 : ZFSet.{u}) : Prop where
  /-- It is good. -/
  good : Good V p 𝒜
  /-- It has a stem. -/
  cond : ∃ o, Cond p o

/-- The order between pairs with promises. -/
structure Stronger (V : Set ZFSet.{u}) (q : Pre) (ℬ : ZFSet.{u}) (p : Pre) (𝒜 : ZFSet.{u}) :
    Prop where
  /-- The pairs are ordered. -/
  below : Below' q p
  /-- Families wide for the new promise are wide for the old one. -/
  keep : ∀ Y : Set (Finset ℕ), Real V Y → Refine Y q.Z → Wide (fam ℬ) Y → Wide (fam 𝒜) Y

/-! ### The formula -/

/-- The environment for the order between two pairs. -/
def ordEnv (ρ : ℕ → ZFSet.{u}) (x y : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => x
  | 1 => y
  | n + 2 => ρ (min n 8 + 2)

/-- The order, for parameters given by the environment. -/
def LeU (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ x ∈ V, ∃ ℬ ∈ V, ∃ u ∈ V, ∃ y ∈ V, ∃ 𝒜 ∈ V, ∃ v ∈ V,
    ((u = ZFSet.pair (ρ 13) ℬ ∧ ρ 0 = ZFSet.pair x u) ∧
      v = ZFSet.pair (ρ 13) 𝒜 ∧ ρ 1 = ZFSet.pair y v) ∧ OrderOn (ordEnv ρ x y) ∧
    (Rows V ℬ ∧ Rows V 𝒜) ∧ (∃ t ∈ V, TestOn (fun n ↦ ρ (n + 2)) x ℬ t) ∧
    (∃ t ∈ V, TestOn (fun n ↦ ρ (n + 2)) y 𝒜 t) ∧
    ¬ ∃ z ∈ V, RefineOn (fun n ↦ ρ (n + 2)) z x ∧
      (∃ t ∈ V, TestOn (fun n ↦ ρ (n + 2)) z ℬ t) ∧
      ¬ ∃ t ∈ V, TestOn (fun n ↦ ρ (n + 2)) z 𝒜 t

/-- **Uniform definability.** One formula defines the order in all transitive models. -/
theorem uniform_leU : Uniform.{u} fun V _ ρ ↦ LeU V ρ := by
  -- The variables are the two promises with the constant, the promises, the pairs, and `ρ`.
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 3 = ZFSet.pair (ρ 19) (ρ 4) ∧ ρ 6 = ZFSet.pair (ρ 5) (ρ 3)) ∧
        ρ 0 = ZFSet.pair (ρ 19) (ρ 1) ∧ ρ 7 = ZFSet.pair (ρ 2) (ρ 0) :=
    ((PureDelta0.isPair 19 4 3).and (PureDelta0.isPair 5 3 6)).and
      ((PureDelta0.isPair 19 1 0).and (PureDelta0.isPair 2 0 7))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      OrderOn (ordEnv (fun n ↦ ρ (n + 6)) (ρ 5) (ρ 2)) :=
    (orderOn_pure.reindex (fun | 0 => 5 | 1 => 2 | n + 2 => min n 8 + 2 + 6)).of_iff fun ρ ↦ by
      apply iff_of_eq
      congr 1
      funext i
      rcases i with _ | _ | i <;> rfl
  have ht (x A : ℕ) : Uniform.{u} fun V _ ρ ↦
      ∃ t ∈ V, TestOn (fun n ↦ ρ (n + 8)) (ρ x) (ρ A) t :=
    ((Uniform.bounded (testOn_pure (fun n ↦ n + 9) (x + 1) (A + 1) 0)).ex).of_iff
      fun _ _ _ _ ↦ Iff.rfl
  have ht' (A : ℕ) : Uniform.{u} fun V _ ρ ↦
      ∃ t ∈ V, TestOn (fun n ↦ ρ (n + 9)) (ρ 0) (ρ A) t :=
    ((Uniform.bounded (testOn_pure (fun n ↦ n + 10) 1 (A + 1) 0)).ex).of_iff
      fun _ _ _ _ ↦ Iff.rfl
  have h3 := (Uniform.bounded h1).and ((Uniform.bounded h2).and
    (((uniform_rows.reindex fun _ ↦ 4).and (uniform_rows.reindex fun _ ↦ 1)).and
      ((ht 5 4).and ((ht 2 1).and
        ((Uniform.bounded (refineOn_pure (fun n ↦ n + 9) 0 6)).and
          ((ht' 5).and (ht' 2).not)).ex.not))))
  exact h3.ex.ex.ex.ex.ex.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Uniform predicates are definable in each model. -/
theorem uniform_definable {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) (V : Set ZFSet.{u}) [TransitiveModel V] : DefinablePred V (P V) := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨φ.reindex (2 * ·), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex, show interleave ρ (fun _ ↦ ∅) ∘ (2 * ·) = ρ from
    funext fun i ↦ interleave_even ρ (fun _ ↦ ∅) i]
  exact (hφ V ρ hρ).symm

/-- All but the first `k` variables of a definable predicate can be replaced by members of the
model. -/
theorem _root_.TopologyByExample.Forcing.DefinablePred.fix {N : Set ZFSet.{u}}
    {P : (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N P) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N) (k : ℕ) :
    DefinablePred N (fun ν ↦ P (fun n ↦ if n < k then ν n else ρ (n - k))) := by
  obtain ⟨φ, σ, hσ, h⟩ := h
  refine ⟨φ.reindex fun n ↦ if n % 2 = 0 then (if n / 2 < k then n else 4 * (n / 2 - k) + 1)
    else 4 * (n / 2) + 3, interleave ρ σ, interleave_mem hρ hσ, fun ν hν ↦ ?_⟩
  have hm (i : ℕ) : (if i < k then ν i else ρ (i - k)) ∈ N := by
    split_ifs
    exacts [hν _, hρ _]
  refine (h _ hm).trans ?_
  rw [realize_reindex]
  apply Iff.of_eq
  congr 1
  funext n
  obtain ⟨m, rfl | rfl⟩ : ∃ m, n = 2 * m ∨ n = 2 * m + 1 := ⟨n / 2, by omega⟩
  · rw [interleave_even]
    simp only [Function.comp_apply, Nat.mul_mod_right, ite_true,
      Nat.mul_div_cancel_left m Nat.two_pos]
    split_ifs with hm
    · rw [interleave_even]
    · rw [show 4 * (m - k) + 1 = 2 * (2 * (m - k)) + 1 by omega, interleave_odd, interleave_even]
  · rw [interleave_odd]
    simp only [Function.comp_apply, show (2 * m + 1) % 2 = 1 by omega, one_ne_zero, ite_false,
      show (2 * m + 1) / 2 = m by omega]
    rw [show 4 * m + 3 = 2 * (2 * m + 1) + 1 by omega, interleave_odd, interleave_odd]

/-! ### The meaning of the formula -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {𝒜 ℬ 𝒞 x y : ZFSet.{u}}
  {o : Finset ℕ}

/-- The parameters belong to the model. -/
theorem prm_mem (n : ℕ) : prm.{u} n ∈ V := by
  unfold prm
  split
  · exact graph_mem (by rdef)
  · exact graph_mem (by rdef)
  · exact par_mem _

/-- The constant belongs to the model. -/
theorem con_mem : con.{u} ∈ V := by
  have h (n : ℕ) : pack.{u} n ∈ V := by
    induction n with
    | zero => exact prm_mem 0
    | succ n ih => exact pair_mem (prm_mem _) ih
  exact h 10

/-- The values of the environment belong to the model. -/
theorem env'_mem (hx : x ∈ V) (hy : y ∈ V) : ∀ n, env' x y n ∈ V
  | 0 => hx
  | 1 => hy
  | n + 2 => by
    change (if n = 11 then con else prm n) ∈ V
    split
    exacts [con_mem, prm_mem _]

/-- The code of a pair with a promise is in the model. -/
theorem code'_mem (hp : RealP V p) (h𝒜 : 𝒜 ∈ V) : code' p 𝒜 ∈ V :=
  pair_mem hp.cd (pair_mem con_mem h𝒜)

private theorem ordEnv_env' {a b : ZFSet.{u}} : ordEnv (env' a b) x y = env x y := by
  funext i
  rcases i with _ | _ | i
  · rfl
  · rfl
  · change env' a b (min i 8 + 2) = par i
    rcases le_or_gt i 8 with h | h
    · rw [min_eq_left h]
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i
      iterate 9 rfl
      omega
    · rw [min_eq_right h.le]
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt h
      rw [show 8 + j + 1 = j + 1 + 8 by omega]
      rfl

private theorem testOn_env' {a b z t : ZFSet.{u}} :
    TestOn (fun n ↦ env' a b (n + 2)) z 𝒜 t ↔ TestOn prm z 𝒜 t := Iff.rfl

/-- The meaning of the formula for the order. -/
theorem leU_iff (hx : x ∈ V) (hy : y ∈ V) : LeU V (env' x y) ↔ ∃ q ℬ p 𝒜, x = code' q ℬ ∧
    y = code' p 𝒜 ∧ Full V q ℬ ∧ Full V p 𝒜 ∧ Stronger V q ℬ p 𝒜 := by
  unfold LeU
  simp only [ordEnv_env', testOn_env', orderOn_iff]
  constructor
  · rintro ⟨a, ha, ℬ, hℬ, _, -, b, hb, 𝒜, h𝒜, _, -, ⟨⟨rfl, h1⟩, rfl, h2⟩,
      ⟨⟨⟨o, ho⟩, h3⟩, ⟨⟨o', ho'⟩, h4⟩, hle⟩, ⟨hr, hr'⟩, ht, ht', hn⟩
    refine ⟨dp a, ℬ, dp b, 𝒜, ?_, ?_, ⟨⟨.dp ha, hr, ?_, ho.nonempty⟩, o, ho⟩,
      ⟨⟨.dp hb, hr', ?_, ho'.nonempty⟩, o', ho'⟩, hle, fun Y hY hYq hw ↦ ?_⟩
    · rw [code', ← h3]
      exact h1
    · rw [code', ← h4]
      exact h2
    · exact (wide_iff_testOn hr ha ho.nonempty).mpr ht
    · exact (wide_iff_testOn hr' hb ho'.nonempty).mpr ht'
    · by_contra hn'
      have hE : RealP V ⟨Y, ∅⟩ := ⟨hY, STerm.real (T := (∅ : Set (Finset ℕ))) (.prop' _)⟩
      have hd : (dp (cd.{u} ⟨Y, ∅⟩)).Z = Y := by rw [dp_cd]
      have hne : ∀ z ∈ (dp (cd.{u} ⟨Y, ∅⟩)).Z, z.Nonempty := fun z hz ↦ by
        obtain ⟨w, hw, hwz⟩ := hYq z (hd ▸ hz)
        exact (ho.nonempty w hw).mono hwz
      refine hn ⟨cd ⟨Y, ∅⟩, hE.cd, refineOn_iff.mpr (hd.symm ▸ hYq),
        (wide_iff_testOn hr hE.cd hne).mp (hd.symm ▸ hw), fun h ↦ hn' ?_⟩
      exact hd ▸ (wide_iff_testOn hr' hE.cd hne).mpr h
  · rintro ⟨q, ℬ, p, 𝒜, rfl, rfl, ⟨hq, o, ho⟩, ⟨hp, o', ho'⟩, hle, hk⟩
    have hdq : dp (cd.{u} q) = q := dp_cd q
    have hdp : dp (cd.{u} p) = p := dp_cd p
    refine ⟨cd q, hq.real.cd, ℬ, hq.rows.mem, _, pair_mem con_mem hq.rows.mem, cd p, hp.real.cd,
      𝒜, hp.rows.mem, _, pair_mem con_mem hp.rows.mem, ⟨⟨rfl, rfl⟩, rfl, rfl⟩, ?_,
      ⟨hq.rows, hp.rows⟩, ?_, ?_, ?_⟩
    · rw [hdq, hdp]
      exact ⟨⟨⟨o, ho⟩, rfl⟩, ⟨⟨o', ho'⟩, rfl⟩, hle⟩
    · exact (wide_iff_testOn hq.rows hq.real.cd (hdq.symm ▸ hq.nonempty)).mp (hdq.symm ▸ hq.wide)
    · exact (wide_iff_testOn hp.rows hp.real.cd (hdp.symm ▸ hp.nonempty)).mp (hdp.symm ▸ hp.wide)
    · rintro ⟨z, hz, hr, ht, hn⟩
      have hr : Refine (dp z).Z (dp (cd.{u} q)).Z := refineOn_iff.mp hr
      rw [hdq] at hr
      have hne : ∀ w ∈ (dp z).Z, w.Nonempty := fun w hw ↦ by
        obtain ⟨y, hy, hyw⟩ := hr w hw
        exact (hq.nonempty y hy).mono hyw
      exact hn ((wide_iff_testOn hp.rows hz hne).mp
        (hk _ (RealP.dp hz).Z hr ((wide_iff_testOn hq.rows hz hne).mpr ht)))

/-- The order between codes is definable. -/
theorem definable_leU : Definable2 V fun x y ↦ LeU V (env' x y) := by
  refine ((uniform_definable uniform_leU V).fix (ρ := fun n ↦ env' ∅ ∅ (n + 2))
    (fun n ↦ env'_mem (empty_mem V) (empty_mem V) _) 2).of_iff fun ν _ ↦ ?_
  apply iff_of_eq
  congr 1
  funext i
  rcases i with _ | _ | i
  · rfl
  · rfl
  · rw [ite_eq_right (by omega), show i + 1 + 1 - 2 = i by omega]
    rfl

/-! ### The poset -/

variable (V) in
/-- The set of conditions. -/
noncomputable def conds : ZFSet.{u} := ZFSet.sep (fun x ↦ LeU V (env' x x))
  (ZFSet.prod (powersetIn V (finSeqs ZFSet.omega)) (ZFSet.prod {con} (promises V)))

variable (V) in
/-- The order between the conditions. -/
noncomputable def order : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ LeU V (env' x y)) (conds V) (conds V)

omit [TransitiveModel V] in
/-- The order between pairs with promises is reflexive. -/
theorem Stronger.refl (p : Pre) (𝒜 : ZFSet.{u}) : Stronger V p 𝒜 p 𝒜 :=
  ⟨.refl p, fun _ _ _ h ↦ h⟩

omit [TransitiveModel V] in
/-- The order between pairs with promises is transitive. -/
theorem Stronger.trans (h : Stronger V p 𝒜 q ℬ) (h' : Stronger V q ℬ r 𝒞) :
    Stronger V p 𝒜 r 𝒞 :=
  ⟨h.below.trans h'.below, fun Y hY hYp hw ↦
    h'.keep Y hY (hYp.trans h.below.refine) (h.keep Y hY hYp hw)⟩

omit [TransitiveModel V] in
/-- A smaller pair with a larger promise is stronger. -/
theorem stronger_of_subset (h : Below' q p) (hs : 𝒜 ⊆ ℬ) : Stronger V q ℬ p 𝒜 :=
  ⟨h, fun _ _ _ hw ↦ hw.anti (fam_mono hs)⟩

/-- The members of the set of conditions. -/
theorem mem_conds : x ∈ conds V ↔ ∃ p 𝒜, x = code' p 𝒜 ∧ Full V p 𝒜 := by
  rw [conds, ZFSet.mem_sep]
  constructor
  · rintro ⟨hx, h⟩
    have hxV : x ∈ V := by
      refine trans (prod_mem (powersetIn_mem (finSeqs_mem_of_mem omega_mem))
        (prod_mem ?_ promises_mem)) hx
      exact singleton_mem con_mem
    obtain ⟨q, ℬ, -, -, h1, -, h2, -⟩ := (leU_iff hxV hxV).mp h
    exact ⟨q, ℬ, h1, h2⟩
  · rintro ⟨p, 𝒜, rfl, h⟩
    have hV := code'_mem h.good.real h.good.rows.mem
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr
      ⟨h.good.real.cd, cd_subset p⟩, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
        h.good.rows.mem_promises⟩⟩, (leU_iff hV hV).mpr ⟨p, 𝒜, p, 𝒜, rfl, rfl, h, h, .refl p 𝒜⟩⟩

/-- The set of conditions belongs to the model. -/
theorem conds_mem : conds V ∈ V := by
  have h := definable_leU (V := V)
  have h' : Definable1 V fun x ↦ LeU V (env' x x) := h.app (.var 0) (.var 0)
  exact sep_mem_of_definable h' (prod_mem (powersetIn_mem (finSeqs_mem_of_mem omega_mem))
    (prod_mem (singleton_mem con_mem) promises_mem))

/-- The code of a pair with a promise is a condition. -/
theorem code'_mem_conds : code' p 𝒜 ∈ conds V ↔ Full V p 𝒜 := by
  rw [mem_conds]
  refine ⟨fun ⟨q, ℬ, h, h'⟩ ↦ ?_, fun h ↦ ⟨p, 𝒜, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := code'_inj.mp h
  exact h'

/-- The members of the order. -/
theorem mem_order : ZFSet.pair x y ∈ order V ↔ ∃ q ℬ p 𝒜, x = code' q ℬ ∧ y = code' p 𝒜 ∧
    Full V q ℬ ∧ Full V p 𝒜 ∧ Stronger V q ℬ p 𝒜 := by
  rw [order, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x', hx, y', hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (leU_iff (trans conds_mem hx) (trans conds_mem hy)).mp h
  · rintro ⟨q, ℬ, p, 𝒜, rfl, rfl, hq, hp, h⟩
    exact ⟨_, code'_mem_conds.mpr hq, _, code'_mem_conds.mpr hp, rfl,
      (leU_iff (code'_mem hq.good.real hq.good.rows.mem)
        (code'_mem hp.good.real hp.good.rows.mem)).mpr ⟨q, ℬ, p, 𝒜, rfl, rfl, hq, hp, h⟩⟩

/-- The order between codes. -/
theorem code'_mem_order : ZFSet.pair (code' q ℬ) (code' p 𝒜) ∈ order V ↔
    Full V q ℬ ∧ Full V p 𝒜 ∧ Stronger V q ℬ p 𝒜 := by
  rw [mem_order]
  constructor
  · rintro ⟨q', ℬ', p', 𝒜', h1, h2, h⟩
    obtain ⟨rfl, rfl⟩ := code'_inj.mp h1
    obtain ⟨rfl, rfl⟩ := code'_inj.mp h2
    exact h
  · exact fun h ↦ ⟨q, ℬ, p, 𝒜, rfl, rfl, h⟩

/-- The largest pair with the empty promise is a condition. -/
theorem full_top : Full V topPre ∅ :=
  ⟨⟨realP_top, rows_empty, fam_empty.{u} ▸ wide_empty cond_top.big, fun _ h ↦ h⟩, ∅, cond_top⟩

variable (V) in
/-- **The forcing** with big families and promises. -/
noncomputable def poset : ForcingPoset V where
  P := conds V
  le := order V
  one := code' topPre ∅
  P_mem := conds_mem
  le_mem := pairSep_mem definable_leU conds_mem conds_mem
  one_mem := code'_mem realP_top (empty_mem V)
  one_mem_P := code'_mem_conds.mpr full_top
  le_subset := fun _ h ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun x hx ↦ by
    obtain ⟨p, 𝒜, rfl, h⟩ := mem_conds.mp hx
    exact code'_mem_order.mpr ⟨h, h, .refl p 𝒜⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨q, ℬ, p, 𝒜, rfl, rfl, hq, hp, h1⟩ := mem_order.mp h
    obtain ⟨p', 𝒜', r, 𝒞, he, rfl, -, hr, h2⟩ := mem_order.mp h'
    obtain ⟨rfl, rfl⟩ := code'_inj.mp he
    exact code'_mem_order.mpr ⟨hq, hr, h1.trans h2⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, 𝒜, rfl, h⟩ := mem_conds.mp hx
    obtain ⟨o, ho⟩ := h.cond
    exact code'_mem_order.mpr ⟨h, full_top, stronger_of_subset (le_top ho) (ZFSet.empty_subset _)⟩

/-- The conditions of the forcing. -/
theorem mem_P : x ∈ (poset V).P ↔ ∃ p 𝒜, x = code' p 𝒜 ∧ Full V p 𝒜 := mem_conds

/-- The codes which are conditions of the forcing. -/
theorem code'_mem_P : code' p 𝒜 ∈ (poset V).P ↔ Full V p 𝒜 := code'_mem_conds

/-- The order of the forcing. -/
theorem le_iff : (poset V).Le (code' q ℬ) (code' p 𝒜) ↔
    Full V q ℬ ∧ Full V p 𝒜 ∧ Stronger V q ℬ p 𝒜 := code'_mem_order

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
