/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.RandomSouslin.Random
public import TopologyByExample.Forcing.Universe.Rows
public import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Adding random reals removes the uncountable `Q`-sets

Let `X = {x_ξ : ξ < ω₁}` be a set of reals in the extension of `M` by random reals `r_γ`,
`γ < κ`, where `κ ≥ ω₁`. In `M` choose `g : ω₁ → ω₁` such that `ξ < g(ξ)` and `x_ξ` is decided by
conditions whose supports omit `g(ξ)`. Let `A` be the set of the `x_ξ` for which the coin at
`g(ξ)` is `1`. If `X` were a `Q`-set, a countable union of closed sets with code `c` would have
the trace `A` on `X`. The code is decided by conditions with supports in a countable set. So for
some `ξ` neither `x_ξ` nor `c` depends on the coin at `g(ξ)`, although this coin decides whether
`x_ξ` belongs to the union, a contradiction.

The independence is expressed by a change of one coin. Changing the coin at a coordinate `γ`
preserves the measure and the sets of all conditions whose support does not contain `γ`. Let the
conditions decide countably many statements. For all but countably many `γ < ω₁` the conditions
deciding any one of the statements whose support omits `γ` are predense. So the truth of these
statements at almost every point does not change with the coin at `γ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter

/-! ### The change of one coin -/

/-- The point `x` with the coin at `γ` changed. -/
private noncomputable def flip (γ : ZFSet.{u}) (x : ZFSet.{u} → Bool) : ZFSet.{u} → Bool :=
  open Classical in fun z ↦ (if z = γ then Bool.not else id) (x z)

private theorem flip_self (γ : ZFSet.{u}) (x : ZFSet.{u} → Bool) : flip γ x γ = !x γ := by
  simp [flip]

private theorem flip_of_ne {γ z : ZFSet.{u}} (h : z ≠ γ) (x : ZFSet.{u} → Bool) :
    flip γ x z = x z := by
  simp [flip, h]

private theorem measurePreserving_flip (γ : ZFSet.{u}) :
    MeasurePreserving (flip γ) coinMeasure coinMeasure := by
  classical
  have hm (z : ZFSet.{u}) : Measurable (if z = γ then Bool.not else id) := .of_discrete
  refine ⟨Measurable.of_eval fun z ↦ (hm z).comp (measurable_pi_apply z), ?_⟩
  have hc : fairCoin.map Bool.not = fairCoin := by
    refine Measure.ext_of_singleton fun b ↦ ?_
    rw [Measure.map_apply .of_discrete (measurableSet_singleton b)]
    have : Bool.not ⁻¹' {b} = {!b} := by
      ext a
      cases a <;> cases b <;> simp
    rw [this, fairCoin_singleton, fairCoin_singleton]
  have := Measure.infinitePi_map_pi (μ := fun _ : ZFSet.{u} ↦ fairCoin) hm
  refine this.trans (congrArg Measure.infinitePi (funext fun z ↦ ?_))
  split_ifs
  · exact hc
  · exact Measure.map_id

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The coordinate `γ` belongs to the support of the condition `p`. -/
private def Supp (M : Set ZFSet.{u}) (γ p : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, ∃ T ∈ M, p = ZFSet.pair e T ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair n γ ∈ e

private theorem definable2_supp : Definable2 M (Supp M) :=
  DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 3).toDefinablePred.and
    (DefinablePred.bex_const trans omega_mem (PureDelta0.pair_mem 0 3 2).toDefinablePred)))

private theorem flip_mem_randomSet (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ p : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (h : ¬ Supp M γ p) (x : ZFSet.{u} → Bool) :
    flip γ x ∈ randomSet p ↔ x ∈ randomSet p := by
  obtain ⟨e, he, T, hT, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  have hne (i : ℕ) : place e i ≠ γ := fun hγ ↦ h ⟨e, ((mem_funsIn omega_mem hκ).mp he).1, T,
    ((mem_powersetIn rndBinSeqs_mem).mp hT).1, rfl, _, zfNat_mem_omega i, hγ ▸ pair_place hi i⟩
  rw [randomSet_pair]
  simp only [branches, Set.mem_ofPred, flip_of_ne (hne _)]

/-! ### Deciding conditions -/

/-- The condition `p` decides whether `z` belongs to the set named by `E`. -/
private def Dec (P le E z p : ZFSet.{u}) : Prop :=
  ZFSet.pair p z ∈ E ∨ ∀ r ∈ P, ZFSet.pair r p ∈ le → ¬ ZFSet.pair r z ∈ E

/-- The conditions which decide `z` and whose support omits `γ` are predense. -/
private def Omits (M : Set ZFSet.{u}) (P le E z γ : ZFSet.{u}) : Prop :=
  ∀ q ∈ P, ∃ p ∈ P, Dec P le E z p ∧ ¬ Supp M γ p ∧
    ∃ r ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair r p ∈ le

private theorem pureDelta0_dec : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Dec (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  (PureDelta0.pair_mem 4 3 2).or (PureDelta0.ball 0
    ((PureDelta0.pair_mem 0 5 2).imp (PureDelta0.pair_mem 0 4 3).not))

private theorem definable_omits {P le E : ZFSet.{u}} (hP : P ∈ M) (hle : le ∈ M) (hE : E ∈ M) :
    Definable2 M (Omits M P le E) := by
  have h : DefinablePred M (fun ρ ↦ ∀ q ∈ ρ 0, ∃ p ∈ ρ 0, Dec (ρ 0) (ρ 1) (ρ 2) (ρ 3) p ∧
      ¬ Supp M (ρ 4) p ∧ ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair r p ∈ ρ 1) :=
    DefinablePred.ball trans 0 (DefinablePred.bex trans 1
      ((pureDelta0_dec.toDefinablePred.reindex
        fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0).and
      ((definable2_supp.reindex fun | 0 => 6 | _ => 0).not.and
        (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and
          (PureDelta0.pair_mem 0 1 4))).toDefinablePred)))
  exact ((h.spec hP).spec hle |>.spec hE).of_iff fun _ _ ↦ Iff.rfl

/-- The support of a condition is bounded in `ω₁`. -/
private theorem not_cofinal_supp (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {p J : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (hJM : J ∈ M) (hJs : J ⊆ aleph1In M)
    (h : ∀ γ ∈ J, Supp M γ p) : ¬ IsCofinalAleph1In M J := fun hJ ↦ by
  obtain ⟨e, he, T, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  obtain ⟨n, -, hJn⟩ := hJ.exists_fibre hJM hJs omega_mem
    isCountableIn_omega (K := fun γ n ↦ ZFSet.pair n γ ∈ e)
    (((PureDelta0.pair_mem 2 1 0).toDefinablePred.spec heM).of_iff fun _ _ ↦ Iff.rfl)
    fun γ hγ ↦ by
      obtain ⟨e', -, T', -, h, h'⟩ := h γ hγ
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
      exact h'
  obtain ⟨γ, hγ, -⟩ := hJn _ omega_mem_aleph1In
  obtain ⟨hγ, hnγ⟩ := ZFSet.mem_sep.mp hγ
  obtain ⟨δ, hδ, hγδ⟩ := hJn γ (hJs hγ)
  have := (isFunction_of_isFunc hi.1).2 n γ δ hnγ (ZFSet.mem_sep.mp hδ).2
  exact ZFSet.mem_irrefl γ (this ▸ hγδ)

/-- All but countably many countable ordinals can be omitted by the conditions deciding any of
countably many statements. -/
private theorem exists_omits_bound (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {E I : ZFSet.{u}}
    (hE : E ∈ M) (hI : I ∈ M) (hIc : IsCountableIn M I) :
    ∃ β ∈ aleph1In M, ∀ γ ∈ aleph1In M, β ∈ γ → ∀ z ∈ I,
      Omits M (randomPoset M κ hκ hω).P (randomPoset M κ hκ hω).le E z γ := by
  set P := randomPoset M κ hκ hω
  by_contra hno
  push Not at hno
  have hO := definable_omits P.P_mem P.le_mem hE
  have h1 : aleph1In M ∈ M := aleph1In_mem
  let J := ZFSet.sep (fun γ ↦ ∃ z ∈ I, ¬ Omits M P.P P.le E z γ) (aleph1In M)
  have hJM : J ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans hI
    (hO.reindex fun | 0 => 0 | _ => 1).not).of_iff fun _ _ ↦ Iff.rfl) h1
  have hJ : IsCofinalAleph1In M J := fun β hβ ↦ by
    obtain ⟨γ, hγ, hβγ, z, hz, h⟩ := hno β hβ
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, z, hz, h⟩, hβγ⟩
  obtain ⟨z, hz, hJz⟩ := hJ.exists_fibre hJM ZFSet.sep_subset hI hIc
    (K := fun γ z ↦ ¬ Omits M P.P P.le E z γ) ((hO.reindex fun | 0 => 1 | _ => 0).not)
    fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2
  have hzM := trans hI hz
  have hJzM : ZFSet.sep (fun γ ↦ ¬ Omits M P.P P.le E z γ) J ∈ M :=
    sep_mem_of_definable ((hO.spec hzM).not.of_iff fun _ _ ↦ Iff.rfl) hJM
  -- a maximal antichain of deciding conditions
  have hD : Definable1 M (Dec P.P P.le E z) :=
    (pureDelta0_dec.toDefinablePred.spec P.P_mem |>.spec P.le_mem |>.spec hE |>.spec hzM).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P
    (sep_mem_of_definable hD P.P_mem) ZFSet.sep_subset
  obtain ⟨hAM, ha⟩ := (mem_antichainsIn P).mp hA
  have hpre (q : ZFSet.{u}) (hq : q ∈ P.P) : ∃ p ∈ A, P.Compat q p := by
    have : ∃ q' ∈ P.P, P.Le q' q ∧ Dec P.P P.le E z q' := by
      by_cases h : ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r z ∈ E
      · obtain ⟨r, hr, hrq, h⟩ := h
        exact ⟨r, hr, hrq, .inl h⟩
      · push Not at h
        exact ⟨q, hq, .refl hq, .inr h⟩
    obtain ⟨q', hq', hle, hd⟩ := this
    obtain ⟨p, hp, r, hr, h1, h2⟩ := hmax q' (ZFSet.mem_sep.mpr ⟨hq', hd⟩)
    exact ⟨p, hp, r, hr, h1.trans hle, h2⟩
  obtain ⟨p, hp, hJp⟩ := hJz.exists_fibre hJzM (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h))
    hAM (randomPoset_hasCCC hκ hω A hAM ha) definable2_supp fun γ hγ ↦ by
      by_contra hs
      push Not at hs
      refine (ZFSet.mem_sep.mp hγ).2 fun q hq ↦ ?_
      obtain ⟨p, hp, r, hr, h1, h2⟩ := hpre q hq
      obtain ⟨hpP, hpd⟩ := ZFSet.mem_sep.mp (hAD hp)
      exact ⟨p, hpP, hpd, hs p hp, r, hr, h1, h2⟩
  have hpP := (ZFSet.mem_sep.mp (hAD hp)).1
  have hpM := trans P.P_mem hpP
  have hJpM : ZFSet.sep (fun γ ↦ Supp M γ p)
      (ZFSet.sep (fun γ ↦ ¬ Omits M P.P P.le E z γ) J) ∈ M :=
    sep_mem_of_definable ((definable2_supp.reindex fun | 0 => 1 | _ => 0).spec hpM |>.of_iff
      fun _ _ ↦ Iff.rfl) hJzM
  exact not_cofinal_supp hκ hω hpP hJpM
    (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset (ZFSet.sep_subset h)))
    (fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2) hJp

/-- The truth at almost every point of a statement decided by conditions omitting `γ` does not
change with the coin at `γ`. -/
private theorem ae_flip_iff (M : CTM.{u}) (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    {E z γ : ZFSet.{u}} (hE : E ∈ M.carrier) (hz : z ∈ M.carrier) (hγ : γ ∈ M.carrier)
    (hmono : ∀ p q, (randomPoset M.carrier κ hκ hω).Le q p → ZFSet.pair p z ∈ E →
      ZFSet.pair q z ∈ E)
    (h : Omits M.carrier (randomPoset M.carrier κ hκ hω).P (randomPoset M.carrier κ hκ hω).le
      E z γ) :
    ∀ᵐ x ∂coinMeasure.{u},
      ((∃ p ∈ (randomMeasureRep hκ hω).pointFilter x, ZFSet.pair p z ∈ E) ↔
        ∃ p ∈ (randomMeasureRep hκ hω).pointFilter (flip γ x), ZFSet.pair p z ∈ E) := by
  set P := randomPoset M.carrier κ hκ hω
  set m := randomMeasureRep hκ hω
  have hD : Definable1 M.carrier (fun p ↦ Dec P.P P.le E z p ∧ ¬ Supp M.carrier γ p) :=
    ((pureDelta0_dec.toDefinablePred.spec P.P_mem |>.spec P.le_mem |>.spec hE |>.spec hz).and
      (definable2_supp.spec hγ).not).of_iff fun _ _ ↦ Iff.rfl
  have h1 := m.ae_exists_mem (sep_mem_of_definable hD P.P_mem) ZFSet.sep_subset fun q hq ↦ by
    obtain ⟨p, hp, hd, hs, hr⟩ := h q hq
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, hd, hs⟩, hr⟩
  have h2 := m.ae_isGeneric
  have h3 := (measurePreserving_flip γ).quasiMeasurePreserving.ae h2
  filter_upwards [h1, h2, h3] with x h1 h2 h3
  obtain ⟨p, hp, hpx⟩ := h1
  obtain ⟨hpP, hd, hs⟩ := ZFSet.mem_sep.mp hp
  have hpx' : p ∈ m.pointFilter (flip γ x) :=
    ⟨hpP, (flip_mem_randomSet hκ hω hpP hs x).mpr hpx.2⟩
  rcases hd with hd | hd
  · exact iff_of_true ⟨p, hpx, hd⟩ ⟨p, hpx', hd⟩
  · have hF {F : Set ZFSet.{u}} (hF : IsGeneric P F) (hp : p ∈ F) :
        ¬ ∃ q ∈ F, ZFSet.pair q z ∈ E := fun ⟨q, hq, h⟩ ↦ by
      obtain ⟨r, hr, hrp, hrq⟩ := hF.directed hp hq
      exact hd r (hF.subset hr) hrp (hmono q r hrq h)
    exact iff_of_false (hF h2 hpx) (hF h3 hpx')

/-! ### The condition for one coin -/

/-- The condition `p` says that the coin at `γ` is `1`. -/
private def IsCoin (M : Set ZFSet.{u}) (γ p : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, ∃ T ∈ M, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair i γ ∈ e ∧
    ∀ t ∈ rndBinSeqs, t ∈ T ↔ (i ∈ dom t → ZFSet.pair i (zfNat 1) ∈ t)

private theorem definable2_isCoin : Definable2 M (IsCoin M) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 5 ∧
      ∀ t ∈ ρ 1, t ∈ ρ 4 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (ρ 2) ∈ t)) :=
    (PureDelta0.pair_mem 0 6 5).and (PureDelta0.ball 1 ((PureDelta0.mem 0 5).iff
      ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 3 0))))
  have h' : DefinablePred M (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧
      ∀ t ∈ rndBinSeqs, t ∈ ρ 1 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (zfNat 1) ∈ t)) := by
    have h2 := (h.toDefinablePred (M := M)).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 1 | 3 => 0 | 4 => 3 | 5 => 4 | _ => 5)
    exact ((h2.spec rndBinSeqs_mem).spec
      (trans omega_mem (zfNat_mem_omega 1))).of_iff fun _ _ ↦ Iff.rfl
  exact DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 3).toDefinablePred.and
    (DefinablePred.bex_const trans omega_mem h')))

private theorem zfNat_one_ne_empty : zfNat.{u} 1 ≠ ∅ := fun h ↦
  one_ne_zero (zfNat_injective (show zfNat.{u} 1 = zfNat 0 from h))

private theorem branches_coin {e T γ : ZFSet.{u}} {k : ℕ} (hk : place e k = γ)
    (h : ∀ t ∈ rndBinSeqs, t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (zfNat 1) ∈ t)) :
    branches (place e) T = {x | x γ = true} := by
  have hw (x : ZFSet.{u} → Bool) (n : ℕ) :
      rndOfFinBool (fun i : Fin n ↦ x (place e i)) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc _⟩
  ext x
  constructor
  · intro hx
    have h1 := (h _ (hw x _)).mp (hx (k + 1)) (by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
      exact zfNat_mem_iff.mpr (Nat.lt_succ_self k))
    obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h1
    rw [← zfNat_injective hj, hk] at hb
    by_contra h0
    exact zfNat_one_ne_empty (hb.trans (ite_eq_right h0))
  · intro hx n
    refine (h _ (hw x n)).mpr fun hd ↦ ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)] at hd
    refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨k, zfNat_mem_iff.mp hd⟩, rfl, ?_⟩
    simp only [hk]
    exact (ite_eq_left hx).symm

private theorem IsCoin.randomSet (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ p : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (h : IsCoin M γ p) :
    randomSet p = {x | x γ = true} := by
  obtain ⟨_, -, _, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  obtain ⟨e, -, T, -, he, i, hiω, hiγ, h⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  exact (randomSet_pair _ _).trans
    (branches_coin (apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ) h)

private theorem exists_isCoin (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ : ZFSet.{u}} (hγ : γ ∈ κ) :
    ∃ p ∈ (randomPoset M κ hκ hω).P, IsCoin M γ p := by
  have hγM := trans hκ hγ
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e, he, hi, hr⟩ := rnd_exists_enum_of_isCountableIn hκ (insert_mem hγM omega_mem)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hγ) fun h ↦ hω h)
    (isCountableIn_insert hγM omega_mem isCountableIn_omega)
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  obtain ⟨i, hiγ⟩ := mem_ran.mp (hr.symm ▸ ZFSet.mem_insert γ _)
  have hiω := (ZFSet.pair_mem_prod.mp (hi.1.1 hiγ)).1
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  have h1M : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  let T := ZFSet.sep (fun t ↦ zfNat k ∈ dom t → ZFSet.pair (zfNat k) (zfNat 1) ∈ t) rndBinSeqs
  have hT : T ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ dom (ρ 0) →
        ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) := (PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 2 0)
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [zfNat k, zfNat 1]
      (by simp [h1M, trans omega_mem hiω])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hTi (t : ZFSet.{u}) (ht : t ∈ rndBinSeqs) :
      t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (zfNat 1) ∈ t) := by
    rw [ZFSet.mem_sep, and_iff_right ht]
  have hTt : rndIsTree T := by
    refine ⟨ZFSet.sep_subset, fun s hs l hl hd ↦ ?_⟩
    obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 s hs l hl hd, fun hk ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hk
    obtain ⟨hbs, j, hj, y, hjy⟩ := mem_restrict.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hjy
    exact mem_restrict.mpr ⟨h (mem_dom.mpr ⟨_, hbs⟩), _, hj, _, rfl⟩
  have hTp : rndIsPrunedTree T := by
    refine ⟨hTt, ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, fun h ↦ ?_⟩, fun s hs ↦ ?_⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp h
      exact (ZFSet.notMem_empty _ hb).elim
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
      have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
      rw [dom_eq_of_isFunc hf] at h ⊢
      have hf' := insert_bin_isFunc (isOrdinal_omega.mem hn) hf h12
      refine ⟨_, h12, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, hf'⟩,
        fun hk ↦ ?_⟩⟩
      rw [dom_eq_of_isFunc hf'] at hk
      rcases ZFSet.mem_insert_iff.mp hk with hk | hk
      · exact ZFSet.mem_insert_iff.mpr (.inl (hk ▸ rfl))
      · exact ZFSet.mem_insert_iff.mpr (.inr (h hk))
  have hpos : 0 < rndMeas T := by
    have hk : place e k = γ := apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ
    rw [← coinMeasure_branches (place_injective hi) hTt, branches_coin hk hTi]
    have he : {x : ZFSet.{u} → Bool | x γ = true} =
        {x | (fun _ : Fin 1 ↦ x γ) = fun _ ↦ true} := by
      ext x
      simp [funext_iff]
    rw [he, measureReal_def, coinMeasure_word (a := fun _ : Fin 1 ↦ γ)
      (Function.injective_of_subsingleton _)]
    norm_num
  exact ⟨ZFSet.pair e T, (mem_randomPoset_P hκ hω).mpr ⟨e, he, T, (mem_powersetIn hB).mpr
    ⟨hT, ZFSet.sep_subset⟩, rfl, hi, fun x hx ↦ hr ▸ ZFSet.mem_insert_of_mem _ hx, hTp, hpos⟩,
    e, heM, T, hT, rfl, _, hiω, hiγ, hTi⟩

/-! ### `Q`-sets -/

/-- A bounded statement about the generic filter and parameters of the model which is true in one
generic extension is forced by a condition. -/
private theorem exists_forces_delta0 {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {φ : (ℕ → ZFSet.{u}) → Prop} (hφ : PureDelta0 φ)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier)
    (h : φ (envCons (genericSet P G) fun i ↦ l.getD i ∅)) :
    ∃ p ∈ G, ∀ G', IsGeneric P G' → p ∈ G' →
      φ (envCons (genericSet P G') fun i ↦ l.getD i ∅) := by
  obtain ⟨ψ, hψ⟩ := hφ.toPureFormula
  have hl' (i : ℕ) : l.getD i ∅ ∈ M.carrier := by
    rw [List.getD_eq_getElem?_getD]
    cases h : l[i]? with
    | none => exact empty_mem _
    | some x => exact hl x (List.mem_of_getElem? h)
  let ρ : ℕ → ZFSet.{u} := envCons (gDot P.P P.one) fun i ↦ check P.one (l.getD i ∅)
  have hρ : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | i)
    · exact gDot_mem P
    · exact check_mem P.one_mem (hl' i)
  have hρn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | i)
    · exact isName_gDot P.one_mem_P
    · exact isName_check P.one_mem_P _
  have hreal (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') :
      Realize (genericExtension M.carrier P.P G') ψ (val G' ∘ ρ) ↔
        φ (envCons (genericSet P G') fun i ↦ l.getD i ∅) := by
    refine (hψ _ (M.extend P hG').model.trans _ fun i ↦ ⟨_, hρ i, hρn i, rfl⟩).trans ?_
    have : val G' ∘ ρ = envCons (genericSet P G') fun i ↦ l.getD i ∅ := by
      funext i
      cases i with
      | zero => exact val_gDot hG'.toIsFilter
      | succ i => exact val_check hG'.one_mem _
    exact this ▸ Iff.rfl
  obtain ⟨p, hp, hpf⟩ := (truth_lemma hG ψ hρ hρn).mp ((hreal G hG).mpr h)
  exact ⟨p, hp, fun G' hG' hp' ↦ (hreal G' hG').mp ((truth_lemma hG' ψ hρ hρn).mpr ⟨p, hp', hpf⟩)⟩

private theorem exists_above {α β : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    ∃ γ ∈ aleph1In M, α ∈ γ ∧ β ∈ γ := by
  have ho := isOrdinal_aleph1In (M := M)
  have hl := (isLimitOrdinal_aleph1In (M := M)).2.2
  rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | h | h
  · exact ⟨_, hl β hβ, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hl β hβ, h ▸ ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hl α hα, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

/-- For all `ξ`, the coin at `g(ξ)` is `1` if and only if the point named at `ξ` by `E₁` lies in
the union with the code named by `E₂`. Here `D` is the set of conditions for single coins. -/
private def Agrees (Γ w g D n B Z₁ E₁ Z₂ E₂ : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ w, ∀ γ ∈ w, ZFSet.pair ξ γ ∈ g → ((∃ p ∈ Γ, ZFSet.pair γ p ∈ D) ↔
    ∃ k ∈ n, ∀ s ∈ B, (∃ p ∈ Γ, ∃ z ∈ Z₁, z = ZFSet.pair ξ s ∧ ZFSet.pair p z ∈ E₁) →
      ∃ p ∈ Γ, ∃ z ∈ Z₂, z = ZFSet.pair k s ∧ ZFSet.pair p z ∈ E₂)

private theorem pureDelta0_agrees : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Agrees (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9)) :=
  PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
    ((PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 6)).iff
      (PureDelta0.bex 6 (PureDelta0.ball 8
        ((PureDelta0.bex 4 (PureDelta0.bex 11 ((PureDelta0.isPair 5 2 0).and
          (PureDelta0.pair_mem 1 0 13)))).imp
        (PureDelta0.bex 4 (PureDelta0.bex 13 ((PureDelta0.isPair 3 2 0).and
          (PureDelta0.pair_mem 1 0 15))))))))))

/-- After adding at least `ℵ₁` random reals every `Q`-set of reals is countable. -/
theorem randomPoset_not_existsQSetIn (M : CTM.{u}) (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (h1κ : aleph1In M.carrier ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ¬ ExistsQSetIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  rintro ⟨X, hX, hXu, hXC, hQ⟩
  let P := randomPoset M.carrier κ hκ hω
  let N := (M.extend P hG).carrier
  let W := aleph1In M.carrier
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hWe : aleph1In N = W := ccc_aleph1In_eq M P (randomPoset_hasCCC hκ hω) hG
  have hW : W ∈ M.carrier := aleph1In_mem
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  change IsInjection (aleph1In N) X e at hei
  rw [hWe] at hei
  have hef := isFunction_of_isFunc hei.1
  -- the initial segments of the points
  let Z₁ := ZFSet.prod W rndBinSeqs
  have hZ₁ : Z₁ ∈ M.carrier := prod_mem hW hB
  let Y₁ := ZFSet.pairSep (fun ξ s ↦ ∃ x ∈ X, ZFSet.pair ξ x ∈ e ∧ s ⊆ x) W rndBinSeqs
  have hY₁ : Y₁ ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ρ 2, ZFSet.pair (ρ 0) x ∈ ρ 3 ∧ ρ 1 ⊆ x) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.subset 2 0))
    exact pairSep_mem ((h.toDefinable2 (M := N) [X, e] (by simp [N, P, hX, he])).of_iff
      fun _ _ ↦ Iff.rfl) (hs hW) (hs hB)
  obtain ⟨E₁, hE₁, hm₁, hE₁'⟩ := exists_decisions M P hG hY₁ hZ₁
  -- the function `g`
  have hO := definable_omits (M := M.carrier) P.P_mem P.le_mem hE₁
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hW hW (R := fun ξ γ ↦ ξ ∈ γ ∧
      ∀ s ∈ rndBinSeqs, ∀ z ∈ Z₁, z = ZFSet.pair ξ s → Omits M.carrier P.P P.le E₁ z γ)
    (((PureDelta0.mem 0 1).toDefinablePred.and (DefinablePred.ball_const trans hB
      (DefinablePred.ball_const trans hZ₁ ((PureDelta0.isPair 2 1 0).toDefinablePred.imp
        (hO.reindex fun | 0 => 0 | _ => 3))))).of_iff fun _ _ ↦ Iff.rfl) fun ξ hξ ↦ by
    let I := ZFSet.prod {ξ} rndBinSeqs.{u}
    have hξM := trans hW hξ
    have hI : I ∈ M.carrier := prod_mem (singleton_mem hξM) hB
    obtain ⟨β, hβ, h⟩ := exists_omits_bound hκ hω hE₁ hI
      (isCountableIn_prod (singleton_mem hξM) hB (isCountableIn_singleton hξM)
        isCountableIn_rndBinSeqs)
    obtain ⟨γ, hγ, hβγ, hξγ⟩ := exists_above hβ hξ
    exact ⟨γ, hγ, hξγ, fun s hs z _ hz ↦ h γ hγ hβγ z
      (hz ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hs⟩)⟩
  -- the subset of `X` given by the coins
  let D := ZFSet.pairSep (IsCoin M.carrier) κ P.P
  have hD : D ∈ M.carrier := pairSep_mem definable2_isCoin hκ P.P_mem
  have hDm (γ p : ZFSet.{u}) : ZFSet.pair γ p ∈ D ↔ γ ∈ κ ∧ p ∈ P.P ∧ IsCoin M.carrier γ p :=
    pair_mem_pairSep
  have hΓ : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  let A := ZFSet.sep (fun x ↦ ∃ ξ ∈ W, ZFSet.pair ξ x ∈ e ∧ ∃ γ ∈ W, ZFSet.pair ξ γ ∈ g ∧
    ∃ p ∈ genericSet P G, ZFSet.pair γ p ∈ D) X
  have hA : A ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 0) ∈ ρ 2 ∧
        ∃ γ ∈ ρ 1, ZFSet.pair ξ γ ∈ ρ 3 ∧ ∃ p ∈ ρ 4, ZFSet.pair γ p ∈ ρ 5) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 2
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 6 (PureDelta0.pair_mem 1 0 8)))))
    exact sep_mem_of_definable ((h.toDefinable1 (M := N) [W, e, g, genericSet P G, D]
      (by simp [hs hW, show e ∈ N from he, hs hg, hΓ, hs hD])).of_iff fun _ _ ↦ Iff.rfl) hX
  obtain ⟨ℱ, hℱ, hℱc, hAℱ⟩ := hQ A hA ZFSet.sep_subset
  obtain ⟨c, hc, -, hrow⟩ := exists_rows hℱ hℱc
  let Z₂ := ZFSet.prod ZFSet.omega rndBinSeqs.{u}
  have hZ₂ : Z₂ ∈ M.carrier := prod_mem omega_mem hB
  have hZ₂c : IsCountableIn M.carrier Z₂ :=
    isCountableIn_prod omega_mem hB isCountableIn_omega isCountableIn_rndBinSeqs
  obtain ⟨E₂, hE₂, hm₂, hE₂'⟩ := exists_decisions M P hG hc hZ₂
  -- the equation for `A` is forced
  have hagree : Agrees (genericSet P G) W g D ZFSet.omega rndBinSeqs Z₁ E₁ Z₂ E₂ := by
    intro ξ hξ γ hγ hξγ
    obtain ⟨x, hx, -⟩ := hei.1.2 ξ hξ
    have hxX := (ZFSet.pair_mem_prod.mp (hei.1.1 hx)).2
    have h1 (s : ZFSet.{u}) (hs : s ∈ rndBinSeqs) :
        (∃ p ∈ genericSet P G, ∃ z ∈ Z₁, z = ZFSet.pair ξ s ∧ ZFSet.pair p z ∈ E₁) ↔ s ⊆ x := by
      have hz : ZFSet.pair ξ s ∈ Z₁ := ZFSet.pair_mem_prod.mpr ⟨hξ, hs⟩
      have h2 : ZFSet.pair ξ s ∈ Y₁ ↔ s ⊆ x := by
        rw [pair_mem_pairSep]
        exact ⟨fun ⟨_, _, y, _, hy, h⟩ ↦ hef.2 ξ x y hx hy ▸ h,
          fun h ↦ ⟨hξ, hs, x, hxX, hx, h⟩⟩
      rw [← h2, hE₁' _ hz]
      constructor
      · rintro ⟨p, hp, _, _, rfl, h⟩
        exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩
      · rintro ⟨p, hp, h⟩
        exact ⟨p, (mem_genericSet hG.subset).mpr hp, _, hz, rfl, h⟩
    have h2 (k s : ZFSet.{u}) (hk : k ∈ ZFSet.omega) (hs : s ∈ rndBinSeqs) :
        (∃ p ∈ genericSet P G, ∃ z ∈ Z₂, z = ZFSet.pair k s ∧ ZFSet.pair p z ∈ E₂) ↔
          ZFSet.pair k s ∈ c := by
      have hz : ZFSet.pair k s ∈ Z₂ := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
      rw [hE₂' _ hz]
      constructor
      · rintro ⟨p, hp, _, _, rfl, h⟩
        exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩
      · rintro ⟨p, hp, h⟩
        exact ⟨p, (mem_genericSet hG.subset).mpr hp, _, hz, rfl, h⟩
    have h3 : (∃ p ∈ genericSet P G, ZFSet.pair γ p ∈ D) ↔ x ∈ A := by
      rw [ZFSet.mem_sep]
      refine ⟨fun h ↦ ⟨hxX, ξ, hξ, hx, γ, hγ, hξγ, h⟩, ?_⟩
      rintro ⟨-, ξ', hξ', hx', γ', -, hγ', h⟩
      obtain rfl := hei.2 ξ hξ ξ' hξ' x hxX hx hx'
      exact (isFunction_of_isFunc hgf).2 ξ γ γ' hξγ hγ' ▸ h
    refine h3.trans ((hAℱ x hxX).trans ((hrow x).trans ?_))
    exact exists_congr fun k ↦ and_congr_right fun hk ↦ forall₂_congr fun s hs ↦
      imp_congr (h1 s hs).symm (h2 k s hk hs).symm
  obtain ⟨p₀, hp₀, hforce⟩ := exists_forces_delta0 hG pureDelta0_agrees
    [W, g, D, ZFSet.omega, rndBinSeqs, Z₁, E₁, Z₂, E₂]
    (by simp [hW, hg, hD, omega_mem (M := M.carrier), hB, hZ₁, hE₁, hZ₂, hE₂]) hagree
  have hp₀P : p₀ ∈ P.P := hG.subset hp₀
  -- an index `β` beyond the supports of the code and of the condition
  obtain ⟨β₁, hβ₁, hb₁⟩ := exists_omits_bound hκ hω hE₂ hZ₂ hZ₂c
  obtain ⟨β₂, hβ₂, hb₂⟩ : ∃ β ∈ W, ∀ γ ∈ W, β ∈ γ → ¬ Supp M.carrier γ p₀ := by
    by_contra hno
    push Not at hno
    refine not_cofinal_supp hκ hω hp₀P (J := ZFSet.sep (fun γ ↦ Supp M.carrier γ p₀) W)
      (sep_mem_of_definable (((definable2_supp (M := M.carrier)).reindex
        fun | 0 => 1 | _ => 0).spec (trans P.P_mem hp₀P) |>.of_iff fun _ _ ↦ Iff.rfl) hW)
      ZFSet.sep_subset (fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2) fun β hβ ↦ ?_
    obtain ⟨γ, hγ, hβγ, h⟩ := hno β hβ
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩, hβγ⟩
  obtain ⟨ξ, hξ, hβξ₁, hβξ₂⟩ := exists_above hβ₁ hβ₂
  obtain ⟨γ, hξγ, -⟩ := hgf.2 ξ hξ
  have hγ : γ ∈ W := (ZFSet.pair_mem_prod.mp (hgf.1 hξγ)).2
  have hγM := trans hW hγ
  obtain ⟨hξγ', hO₁⟩ := hgs ξ γ hξγ
  have hO₂ := hb₂ γ hγ (mem_aleph1In_trans hγ hβξ₂ hξγ')
  -- a point such that it and its change at `γ` are generic, with the same `x_ξ` and `c`
  let m := randomMeasureRep hκ hω
  have hcount (z : ZFSet.{u}) (hz : z ∈ M.carrier) : {y | y ∈ z}.Countable :=
    M.countable.mono fun _ hy ↦ trans hz hy
  have h1 : ∀ᵐ x ∂coinMeasure.{u}, ∀ s ∈ {s | s ∈ rndBinSeqs.{u}},
      ((∃ p ∈ m.pointFilter x, ZFSet.pair p (ZFSet.pair ξ s) ∈ E₁) ↔
        ∃ p ∈ m.pointFilter (flip γ x), ZFSet.pair p (ZFSet.pair ξ s) ∈ E₁) :=
    (ae_ball_iff (hcount _ hB)).mpr fun s hs ↦ by
      have hz : ZFSet.pair ξ s ∈ Z₁ := ZFSet.pair_mem_prod.mpr ⟨hξ, hs⟩
      exact ae_flip_iff M hκ hω hE₁ (trans hZ₁ hz) hγM (fun p q ↦ hm₁ p q _)
        (hO₁ s hs _ hz rfl)
  have h2 : ∀ᵐ x ∂coinMeasure.{u}, ∀ z ∈ {z | z ∈ Z₂},
      ((∃ p ∈ m.pointFilter x, ZFSet.pair p z ∈ E₂) ↔
        ∃ p ∈ m.pointFilter (flip γ x), ZFSet.pair p z ∈ E₂) :=
    (ae_ball_iff (hcount _ hZ₂)).mpr fun z hz ↦
      ae_flip_iff M hκ hω hE₂ (trans hZ₂ hz) hγM (fun p q ↦ hm₂ p q z)
        (hb₁ γ hγ (mem_aleph1In_trans hγ hβξ₁ hξγ') z hz)
  have h3 : ∀ᵐ x ∂coinMeasure.{u}, IsGeneric P (m.pointFilter x) := m.ae_isGeneric
  have h4 := (measurePreserving_flip γ).quasiMeasurePreserving.ae h3
  have hpos : coinMeasure (randomSet p₀) ≠ 0 := fun h ↦
    (m.pos p₀ hp₀P).ne' ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h)
  obtain ⟨x, hx₀, h1, h2, h3, h4⟩ :=
    ((frequently_ae_mem_iff.mpr hpos).and_eventually (h1.and (h2.and (h3.and h4)))).exists
  -- compare the forced equation at both points
  have hcoin (y : ZFSet.{u} → Bool) (hy : IsGeneric P (m.pointFilter y)) :
      (∃ p ∈ genericSet P (m.pointFilter y), ZFSet.pair γ p ∈ D) ↔ y γ = true := by
    constructor
    · rintro ⟨p, hp, h⟩
      obtain ⟨hpP, hpy⟩ := (mem_genericSet hy.subset).mp hp
      have : y ∈ randomSet p := hpy
      rwa [((hDm γ p).mp h).2.2.randomSet hκ hω hpP] at this
    · intro h
      obtain ⟨p, hp, hpc⟩ := exists_isCoin hκ hω (h1κ hγ)
      have hy' : y ∈ randomSet p := by
        rw [hpc.randomSet hκ hω hp]
        exact h
      exact ⟨p, (mem_genericSet hy.subset).mpr ⟨hp, hy'⟩, (hDm γ p).mpr ⟨h1κ hγ, hp, hpc⟩⟩
  have hread (y : ZFSet.{u} → Bool) (hy : IsGeneric P (m.pointFilter y))
      {E Z a s : ZFSet.{u}} (hz : ZFSet.pair a s ∈ Z) :
      (∃ p ∈ genericSet P (m.pointFilter y), ∃ z ∈ Z, z = ZFSet.pair a s ∧ ZFSet.pair p z ∈ E) ↔
        ∃ p ∈ m.pointFilter y, ZFSet.pair p (ZFSet.pair a s) ∈ E := by
    constructor
    · rintro ⟨p, hp, _, _, rfl, h⟩
      exact ⟨p, (mem_genericSet hy.subset).mp hp, h⟩
    · rintro ⟨p, hp, h⟩
      exact ⟨p, (mem_genericSet hy.subset).mpr hp, _, hz, rfl, h⟩
  have hx := hforce _ h3 ⟨hp₀P, hx₀⟩ ξ hξ γ hγ hξγ
  have hx' := hforce _ h4 ⟨hp₀P, (flip_mem_randomSet hκ hω hp₀P hO₂ x).mpr hx₀⟩ ξ hξ γ hγ hξγ
  rw [envCons_zero] at hx hx'
  have hsame := hx.trans ((exists_congr fun k ↦ and_congr_right fun hk ↦
    forall₂_congr fun s hs ↦ imp_congr
      ((hread x h3 (ZFSet.pair_mem_prod.mpr ⟨hξ, hs⟩)).trans ((h1 s hs).trans
        (hread _ h4 (ZFSet.pair_mem_prod.mpr ⟨hξ, hs⟩)).symm))
      ((hread x h3 (ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩)).trans
        ((h2 _ (ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩)).trans
          (hread _ h4 (ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩)).symm))).trans hx'.symm)
  have := (hcoin x h3).symm.trans (hsame.trans (hcoin _ h4))
  rw [flip_self] at this
  cases h : x γ <;> simp [h] at this

/-- After adding `ℵ₂` random reals every `Q`-set of reals is countable. -/
theorem randomAleph2_not_existsQSetIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomAleph2 M) G) :
    ¬ ExistsQSetIn (M.extend (randomAleph2 M) hG).carrier :=
  randomPoset_not_existsQSetIn M _ _
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG

end TopologyByExample.Forcing
