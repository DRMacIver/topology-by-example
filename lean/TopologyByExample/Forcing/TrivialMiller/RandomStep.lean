/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialMiller.Reading
public import TopologyByExample.Forcing.RandomGuess.Merge
public import TopologyByExample.Forcing.TrivialMiller.Generic
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.TrivialMiller.Fubini

/-!
# Random forcing preserves random points over submodels

Let `y` be a point of the Cantor space such that a countable elementary submodel `N` of a model `W`
is good for the system of tests of `y`, that is, `y` avoids almost all lists in each sequence in `N`
of lists of strings with small weight. We show that random forcing for one real has the one-step
property for this system: for each table of names in `N` whose first rows are interpreted by a
sequence of conditions, there is an `N`-generic condition below the first condition of the sequence
which forces that the extension of `N` is good for `y`, and that the named sequences avoid the bad
lists from the same places on as their interpretations. Hence the reals of a ground model do not
become a null set.

For the proof, let the conditions of the sequence be `r i`. By a quantitative form of Fubini's
theorem in `N`, the set of the branches `x` of `r i` at which some named value at a place beyond `i`
is bad for `y` has a small measure relative to `r i`, for almost all `i`. So some condition below
`r i` forces that there are no such values.

In the system of tests every sequence of relations is caught, since the set of strings which may be
caught consists of all strings. So the property concerns only the avoided lists.

* `exists_outside`: a set of conditions whose branches lie in a small set is avoided below some
  condition.
* `merges_univ`, `good_univ`: comparison with the systems which catch fewer strings.
* `oneStep_randomTrees`: the one-step property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open MeasureTheory TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess
open TrivialGluing FairBits Encodable

section General

variable {W : CTM.{u}} {B K C U w p q : ZFSet.{u}} {θ N : ZFSet.{u}} {c : ℕ → ℕ → ZFSet.{u}}
  {v : ℕ → ℕ → ℕ} {S : Set (ℕ → Bool)}

/-- If the branches of all members of `B` lie in a set `S` which contains only a part of the
branches of `p`, then no condition below some condition `q ≤ p` belongs to `B`. -/
theorem exists_outside (hp : p ∈ (randomTrees W.carrier).P) (hB : B ∈ W.carrier)
    (hS : ∀ w ∈ B, ∀ᵐ x ∂bits, x ∈ body (strs w) → x ∈ S)
    (hμ : bits.real (body (strs p) ∩ S) < bits.real (body (strs p))) :
    ∃ q, (randomTrees W.carrier).Le q p ∧ ∀ w, (randomTrees W.carrier).Le w q → w ∉ B := by
  by_contra! hcon
  have hP := (randomTrees W.carrier).P_mem
  have hl := (randomTrees W.carrier).le_mem
  have hpW := trans hP hp
  let D := ZFSet.sep (fun w ↦ w ∈ B ∨ ¬ ∃ r ∈ (randomTrees W.carrier).P,
    ZFSet.pair r w ∈ (randomTrees W.carrier).le ∧ ZFSet.pair r p ∈ (randomTrees W.carrier).le)
    (randomTrees W.carrier).P
  have hD : D ∈ W.carrier := sep_mem_of_definable (by zfdef) hP
  have h1 := ae_exists_mem hD fun T hT ↦ by
    by_cases h : ∃ r ∈ (randomTrees W.carrier).P, ZFSet.pair r T ∈ (randomTrees W.carrier).le ∧
        ZFSet.pair r p ∈ (randomTrees W.carrier).le
    · obtain ⟨r, -, h2, h3⟩ := h
      obtain ⟨w, hw, hwB⟩ := hcon r h3
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw.mem_left, .inl hwB⟩, hw.trans h2⟩
    · exact ⟨T, ZFSet.mem_sep.mpr ⟨hT, .inr h⟩, .refl hT⟩
  have hc : {T | T ∈ D}.Countable := W.countable.mono fun T hT ↦ trans hD hT
  have h2 : ∀ᵐ x ∂bits, ∀ T ∈ {T | T ∈ D}, x ∈ body (strs T) → x ∈ body (strs p) → x ∈ S := by
    refine (ae_ball_iff hc).mpr fun T hT ↦ ?_
    obtain ⟨hTP, h | h⟩ := ZFSet.mem_sep.mp hT
    · filter_upwards [hS T h] with x hx hxT _ using hx hxT
    · filter_upwards [ae_not_both hTP hp h] with x hx
        hxT hxp using (hx ⟨hxT, hxp⟩).elim
  refine hμ.not_ge (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
  filter_upwards [h1, h2] with x ⟨T, hT, hxT⟩ hx hxp
  exact ⟨hxp, hx T hT hxT hxp⟩

/-- Almost every point is a branch of a condition of the reading, for all places. -/
theorem ae_reading (hR : Reading W N K c v) :
    ∀ᵐ x ∂bits, ∀ m, ∃ l, x ∈ body (strs (c m l)) := by
  refine ae_all_iff.mpr fun m ↦ ?_
  obtain ⟨D, hD, h1, h2⟩ := hR.dense m
  filter_upwards [ae_exists_mem hD h2] with x
    ⟨T, hT, hx⟩
  obtain ⟨l, hl⟩ := h1 T hT
  exact ⟨l, fun n ↦ show toSet (seg x n) ∈ c m l from
    ((randomTrees_le W.carrier).mp hl).2.2 (hx n)⟩

/-- At almost all branches of a condition which decides a value, the reading gives this value. -/
theorem ae_right (hR : Reading W N K c v)
    (hT : Table (randomTrees W.carrier) ZFSet.omega C U K)
    {m a : ℕ} (hw : ZFSet.pair w (ZFSet.pair (zfNat m) (zfNat a)) ∈ K) :
    ∀ᵐ x ∂bits, x ∈ body (strs w) → Right (fun m l ↦ strs (c m l)) v m x a := by
  classical
  have h1 : ∀ᵐ x ∂bits, ∀ l, x ∈ body (strs w) → x ∈ body (strs (c m l)) → v m l = a := by
    refine ae_all_iff.mpr fun l ↦ ?_
    by_cases h : (randomTrees W.carrier).Compat w (c m l)
    · obtain ⟨r, -, h2, h3⟩ := h
      exact .of_forall fun _ _ _ ↦ zfNat_injective
        (hT.unique (hT.down h3 (hR.decides m l)) (hT.down h2 hw))
    · filter_upwards [ae_not_both (hT.mem hw).1 (hR.mem m l) h] with x hx h2 h3
      exact (hx ⟨h2, h3⟩).elim
  filter_upwards [h1, ae_reading hR] with x hx hr hxw
  have h := hr m
  exact ⟨Nat.find h, Nat.find_spec h, fun l' hl' ↦ Nat.find_min h hl', hx _ hxw (Nat.find_spec h)⟩

end General

section Tests

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : CTM.{u}} {y : ℕ → Bool}
  {d θ N O J z K D : ZFSet.{u}}

/-- Merging depends only on the tests which should be avoided. -/
theorem merges_univ {S : Set Str} (h : (tests V y S d).Merges O J) :
    (tests V y Set.univ d).Merges O J :=
  ⟨h.up, h.finite, h.cover, h.merge⟩

/-- A submodel which is good for a system of tests is good for the system in which all strings may
be caught. -/
theorem good_univ {S : Set Str} (h : (tests V y S d).Good N) : (tests V y Set.univ d).Good N := by
  refine ⟨fun g hg hd ↦ h.avoid g hg ⟨hd.func, hd.small⟩, fun t _ ht k ↦ ⟨k, le_rfl, ?_⟩, h.trace⟩
  obtain ⟨hbV, hbω⟩ := (mem_powersetIn omega_mem).mp
    (apply_mem_codomain ht.func (zfNat_mem_omega k))
  obtain ⟨B, hB⟩ := exists_natSet hbω
  rw [← hB]
  exact mem_testsHit.mpr ⟨(congrArg (· ∈ V) hB).mpr hbV, Set.subset_univ _⟩

/-- The points at which some value beyond `i` is bad. -/
@[expose] def Err (E : ℕ → ℕ → Set Str) (v : ℕ → ℕ → ℕ) (y : ℕ → Bool) (i : ℕ) : Set (ℕ → Bool) :=
  {x | ∃ m ≥ i, ∃ a, Right E v m x a ∧ ∃ t : Str, t ∈ listSet a ∧ t = seg y t.length}

/-- Values of names of small lists are bad beyond `i` only at a small part of the branches of the
`i`-th tree of a sequence, for almost all `i`. -/
private theorem exists_small (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hTN : (tests V y Set.univ d).Mem N) (hG : (tests V y Set.univ d).Good N) (hK : K ∈ N)
    (hT : Table (randomTrees W.carrier) ZFSet.omega (tests V y Set.univ d).A
      (tests V y Set.univ d).W K) :
    ∃ c v, Reading W N K c v ∧ ∀ ρ : ℕ → Set Str, (Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ ρ p.1) →
      (∀ i, Closed (ρ i)) → (∀ i, 0 < bits.real (body (ρ i))) → ∀ ε > 0, ∃ k, ∀ i ≥ k,
        bits.real (body (ρ i) ∩ Err (fun m l ↦ strs (c m l)) v y i) ≤
          ε * bits.real (body (ρ i)) := by
  obtain ⟨c, v, hR⟩ := exists_reading hm hPN hTN.A (natSet_subset _) hK hT
  refine ⟨c, v, hR, fun ρ hρA hρ hρ0 ε hε ↦ ?_⟩
  exact exists_error hm.arithClosed hρA hR.ar_tree hR.ar_value
    (fun m l ↦ (mem_testsW.mp (hT.small (hR.decides m l))).2) hρ hρ0
    (fun m l ↦ closed_strs (hR.mem m l)) (ae_reading hR)
    (fun T hTA hTw ↦ passes_of_good hm hTN hG hTA hTw) hε

/-- The bad branches of a condition which decides a bad value beyond `i`. -/
private theorem ae_err {c : ℕ → ℕ → ZFSet.{u}} {v : ℕ → ℕ → ℕ} (hR : Reading W N K c v)
    (hT : Table (randomTrees W.carrier) ZFSet.omega (tests V y Set.univ d).A
      (tests V y Set.univ d).W K) {w a : ZFSet.{u}} {i m : ℕ} (him : i ≤ m)
    (hw : ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K) (ha : a ∈ (tests V y Set.univ d).bad) :
    ∀ᵐ x ∂bits, x ∈ body (strs w) → x ∈ Err (fun m l ↦ strs (c m l)) v y i := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ha)
  filter_upwards [ae_right hR hT hw] with x hx hxw
  exact ⟨m, him, a, hx hxw, mem_testsBad.mp ha⟩

/-- Every condition forces that names of sequences in the submodel avoid the bad lists. -/
private theorem goodAt (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hTN : (tests V y Set.univ d).Mem N) (hI : (tests V y Set.univ d).IsIn W.carrier)
    (hO : O ∈ N) (hJN : J ∈ N) (hJ : (tests V y Set.univ d).Merges O J)
    (hG : (tests V y Set.univ d).Good N) (q : ZFSet.{u}) :
    GoodAt (tests V y Set.univ d) {(tests V y Set.univ d).W} (randomTrees W.carrier) N q := by
  have hRN : ({(tests V y Set.univ d).W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.model.mem hm.model.regular hm.model.omega hm.model.elem.2.2
      hTN.W hTN.W
    simpa using this
  refine goodAt_iff.mpr (Relative.goodAt_of_rows hm.model hPN hTN hRN hO hJN hJ.relative
    (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ hJ.up a b h h2 h1) (fun _ _ _ _ h ↦ h) ?_ ?_)
  · intro ρ hρ K hK hKt p hp
    obtain rfl := ZFSet.mem_singleton.mp hρ
    obtain ⟨c, v, hR, h⟩ := exists_small hm hPN hTN hG hK hKt
    have hA := hm.arithClosed
    have hb := bits_body_pos hp.mem_left
    have hu : body Set.univ = Set.univ := Set.eq_univ_of_forall fun _ _ ↦ trivial
    obtain ⟨k, hk⟩ := h (fun _ ↦ Set.univ) (by
        have : Ar (reals N) fun p : ℕ × Str ↦ p.1 = p.1 := by arith hA
        exact this.of_iff fun _ ↦ by simp) (fun _ _ _ _ _ ↦ trivial)
      (fun _ ↦ by simp [hu]) _ (half_pos hb)
    have hk' := hk k le_rfl
    rw [hu, Set.univ_inter, probReal_univ, mul_one] at hk'
    have hP := (randomTrees W.carrier).P_mem
    have hKW := hm.model.trans hK
    have hAW := hI.A
    have hbW := hI.bad
    have hkW : zfNat.{u} k ∈ W.carrier := trans omega_mem (zfNat_mem_omega k)
    obtain ⟨u', hu', hB⟩ := exists_outside (S := Err (fun m l ↦ strs (c m l)) v y k)
      (B := ZFSet.sep (fun w ↦ ∃ m ∈ ZFSet.omega, m ∉ zfNat k ∧ ∃ a ∈ (tests V y Set.univ d).A,
        a ∈ (tests V y Set.univ d).bad ∧ ZFSet.pair w (ZFSet.pair m a) ∈ K)
        (randomTrees W.carrier).P) hp.mem_left (sep_mem_of_definable (by zfdef) hP)
      (fun w hw ↦ by
        obtain ⟨-, m, hm', hmk, a, -, ha, hwa⟩ := ZFSet.mem_sep.mp hw
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact ae_err hR hKt (zfNat_notMem.mp hmk) hwa ha)
      (((measureReal_mono Set.inter_subset_right).trans hk').trans_lt (half_lt_self hb))
    refine ⟨u', hu', k, fun m hmk w hw a hwa ha ↦ hB w hw (ZFSet.mem_sep.mpr ⟨hw.mem_left, _,
      zfNat_mem_omega m, zfNat_notMem.mpr hmk, a, (hKt.mem hwa).2.2, ha, hwa⟩)⟩
  · intro t _ ht p hp k
    obtain ⟨p', b, h1, h2⟩ := ht.dense p hp.mem_left _ (zfNat_mem_omega k)
    refine ⟨p', h1, k, le_rfl, b, ?_, h2⟩
    have hb := (ht.mem h2).2.2
    obtain ⟨hbV, hbω⟩ := (mem_powersetIn omega_mem).mp hb
    obtain ⟨B, rfl⟩ := exists_natSet hbω
    exact mem_testsHit.mpr ⟨hbV, Set.subset_univ _⟩

/-- The row `e` of a table of names of a double sequence. -/
@[expose] noncomputable def row (P A D e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ P, ∃ m ∈ ZFSet.omega, ∃ a ∈ A, ∃ s ∈ ZFSet.prod ZFSet.omega A,
    ∃ x ∈ grid, s = ZFSet.pair m a ∧ x = ZFSet.pair e m ∧ z = ZFSet.pair p s ∧
      ZFSet.pair p (ZFSet.pair x a) ∈ D) (ZFSet.prod P (ZFSet.prod ZFSet.omega A))

theorem mem_row {P A e p m a : ZFSet.{u}}
    (hD : D ⊆ ZFSet.prod P (ZFSet.prod grid A)) :
    ZFSet.pair p (ZFSet.pair m a) ∈ row P A D e ↔
      ZFSet.pair p (ZFSet.pair (ZFSet.pair e m) a) ∈ D := by
  constructor
  · intro h
    obtain ⟨-, p', -, m', -, a', -, s, -, x, -, rfl, rfl, h1, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    obtain ⟨hp, h1⟩ := ZFSet.pair_mem_prod.mp (hD h)
    obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp h1
    have hm := (ZFSet.pair_mem_prod.mp hx).2
    have hs := ZFSet.pair_mem_prod.mpr ⟨hm, ha⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, p, hp, m, hm, a, ha, _, hs, _, hx,
      rfl, rfl, rfl, h⟩

private theorem table_row {T : TestSystem.{u}} {Q : ForcingPoset W.carrier}
    (hD : NameTable T Q D) (e : ℕ) : Table Q ZFSet.omega T.A T.W (row Q.P T.A D (zfNat e)) := by
  have hm {p m a : ZFSet.{u}} := mem_row (p := p) (m := m) (a := a) (e := zfNat e) hD.sub
  refine ⟨ZFSet.sep_subset, fun {p q x} hq h ↦ ?_, fun {p x a b} h h' ↦ ?_, fun {p x a} h ↦ ?_,
    fun p hp x hx ↦ ?_⟩
  · obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
    obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp h1
    exact hm.mpr (hD.down hq (hm.mp h))
  · exact hD.unique (hm.mp h) (hm.mp h')
  · obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp h1).1
    exact hD.small (hm.mp h)
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨q, a, h1, h2⟩ := hD.dense p hp e m
    exact ⟨q, a, h1, hm.mpr h2⟩

/-- **Random forcing for one real has the one-step property** for the systems of tests of a point
which can be merged, if each good submodel which contains the parameter contains the sets which
describe the merging, and the table of the primitive recursive functions. -/
theorem oneStep_randomTrees (hI : (tests V y Set.univ d).IsIn W.carrier)
    (hJ : (tests V y Set.univ d).Merges O J)
    (hz : ∀ {θ N : ZFSet.{u}}, Model W.carrier θ N → z ∈ N → O ∈ N ∧ J ∈ N ∧ primSet ∈ N) :
    OneStep W (tests V y Set.univ d) (randomTrees W.carrier) z := by
  intro θ N D r g c n hθ hθr hθ1 hpow hNe hP hl hzN hTN hG hDN hD hrN hgN hint hfree
  have hm₀ : Model W.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  obtain ⟨hO, hJN, hprim⟩ := hz hm₀ hzN
  have hm : ArithModel W.carrier θ N := ⟨hm₀, hprim⟩
  have hPN : Has N (randomTrees W.carrier) := ⟨hP, hl⟩
  have hne := hm.nonempty
  have hccc := (separable_randomTrees W).sigmaLinkedIn.hasCCC
  have hAN := hTN.A
  have hω := hm.omega
  have hgr := grid_in hm₀ hPN
  have hoA := prod_in hm₀ hω hAN
  have hrow (e : ℕ) : row (randomTrees W.carrier).P (tests V y Set.univ d).A D (zfNat e) ∈ N := by
    have he := hm.nat e
    exact sep_mem_model hm₀ (prod_in hm₀ hP hoA) (by bdef hne)
  have hr (i : ℕ) : apply r (zfNat i) ∈ (randomTrees W.carrier).P := (hint.below i).mem_left
  choose E v hR hE using fun e ↦ exists_small hm hPN hTN hG (hrow e) (table_row hD e)
  obtain ⟨Z, hZ, hZc⟩ := exists_code_mem hm hPN
  have hε : (0 : ℝ) < 1 / (c + 1) := by positivity
  choose k hk using fun e ↦ hE e (fun i ↦ strs (apply r (zfNat i)))
    (ar_strs_seq hm hPN hZ hZc hrN hint.func) (fun i ↦ closed_strs (hr i))
    (fun i ↦ bits_body_pos (hr i)) _ hε
  let i := (Finset.range c).sup k
  have hki {e : ℕ} (he : e < c) : k e ≤ i := Finset.le_sup (Finset.mem_range.mpr he)
  have hPW := (randomTrees W.carrier).P_mem
  have hDW := hm₀.trans hDN
  have hAW := hI.A
  have hbW := hI.bad
  have hiW : zfNat.{u} i ∈ W.carrier := trans omega_mem (zfNat_mem_omega i)
  have hcW : zfNat.{u} c ∈ W.carrier := trans omega_mem (zfNat_mem_omega c)
  have hb := bits_body_pos (hr i)
  obtain ⟨q, hq, hB⟩ := exists_outside
    (S := ⋃ e ∈ Finset.range c, Err (fun m l ↦ strs (E e m l)) (v e) y i)
    (B := ZFSet.sep (fun w ↦ ∃ e ∈ zfNat c, ∃ m ∈ ZFSet.omega, m ∉ zfNat i ∧
      ∃ a ∈ (tests V y Set.univ d).A, a ∈ (tests V y Set.univ d).bad ∧
        ZFSet.pair w (ZFSet.pair (ZFSet.pair e m) a) ∈ D)
      (randomTrees W.carrier).P) (hr i) (sep_mem_of_definable (by zfdef) hPW)
    (fun w hw ↦ by
      obtain ⟨-, e, he, m, hm', hmi, a, -, ha, hwa⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨e, he', rfl⟩ := mem_zfNat.mp he
      filter_upwards [ae_err (hR e) (table_row hD e) (zfNat_notMem.mp hmi)
        ((mem_row hD.sub).mpr hwa) ha] with x hx hxw
      exact Set.mem_biUnion (Finset.mem_range.mpr he') (hx hxw)) (by
      rw [Set.inter_iUnion₂]
      calc _ ≤ ∑ e ∈ Finset.range c, bits.real (body (strs (apply r (zfNat i))) ∩
              Err (fun m l ↦ strs (E e m l)) (v e) y i) := measureReal_biUnion_finset_le _ _
        _ ≤ ∑ e ∈ Finset.range c, 1 / (c + 1 : ℝ) * bits.real (body (strs (apply r (zfNat i)))) :=
            Finset.sum_le_sum fun e he ↦ hk e i (hki (Finset.mem_range.mp he))
        _ < _ := by
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_assoc]
            refine mul_lt_of_lt_one_left hb ?_
            rw [mul_one_div, div_lt_one (by positivity)]
            exact lt_add_one _)
  have hgen : IsNGenericIn W.carrier (randomTrees W.carrier) N q := by
    refine ⟨hq.mem_left, fun X hX hXs hXd s hs ↦ ?_⟩
    obtain ⟨A, hA, hAm, hAX⟩ := elemSubmodel_exists_maxAntichain_in hm₀.mem hm₀.regular
      hm₀.elem.2.2 (randomTrees W.carrier) hP hl hX hXs hXd
    have hAN := hm₀.countable_subset hA (hccc A (hm₀.trans hA) hAm.1)
    obtain ⟨a, ha, hc⟩ := hAm.2 s hs.mem_left
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hAX ha, hAN ha⟩, hc⟩
  have hone : (randomTrees W.carrier).one ∈ N := by
    have h1 := sep_mem_model hm₀ hP
      (R := fun T ↦ ∀ S ∈ (randomTrees W.carrier).P, ∀ t ∈ S, t ∈ T) (by bdef hne)
    have h2 := (randomTrees W.carrier).one_mem_P
    have h3 {S : ZFSet.{u}} (hS : S ∈ (randomTrees W.carrier).P) :
        S ⊆ (randomTrees W.carrier).one :=
      ((randomTrees_le W.carrier).mp ((randomTrees W.carrier).le_one S hS)).2.2
    obtain ⟨T, hTN, hT⟩ := hm₀.pick h1 ⟨_, ZFSet.mem_sep.mpr ⟨h2, fun S hS t ht ↦ h3 hS ht⟩⟩
    obtain ⟨hT, h⟩ := ZFSet.mem_sep.mp hT
    exact (h3 hT).antisymm (fun t ht ↦ h _ h2 t ht) ▸ hTN
  have hRN : ({(tests V y Set.univ d).W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm₀.mem hm₀.regular hm₀.omega hm₀.elem.2.2 hTN.W hTN.W
    simpa using this
  refine ⟨q, hq.trans (hint.below i), hgen, fun G hGg hqG ↦ ⟨goodR_singleton.mp
    (goodR_of_goodAt hm₀ hpow hPN hone hTN hI hRN hG.trace hgen
      (goodAt hm hPN hTN hI hO hJN hJ hG q) hGg hqG), fun e he m hmn p hp a ha hab ↦ ?_⟩⟩
  obtain ⟨w, -, hwp, hwq⟩ := hGg.directed hp hqG
  have hwa := hD.down hwp ha
  rcases Nat.lt_or_ge m i with hmi | hmi
  · have h1 := hD.down (hwq.trans hq) (hint.decides i e he m hmi)
    exact hfree e he m hmn (hD.unique hwa h1 ▸ hab)
  · exact hB w hwq (ZFSet.mem_sep.mpr ⟨hwq.mem_left, _, zfNat_mem_iff.mpr he, _,
      zfNat_mem_omega m, zfNat_notMem.mpr hmi, a,
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hD.sub hwa)).2).2, hab, hwa⟩)

end Tests

end TopologyByExample.Forcing.TrivialMiller
