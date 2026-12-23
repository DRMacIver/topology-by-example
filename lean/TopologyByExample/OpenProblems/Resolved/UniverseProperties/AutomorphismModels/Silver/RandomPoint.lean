/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.PointKept.OneStep
public import TopologyByExample.Forcing.TrivialInPowerRows.Ground
public import TopologyByExample.Forcing.TrivialMiller.Generic
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.RandomGuess.Merge
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.RandomLists
import TopologyByExample.Forcing.TrivialMiller.Reading
import TopologyByExample.Forcing.TrivialMiller.RandomStep
import all TopologyByExample.Forcing.TrivialMiller.RandomStep

/-!
# Random forcing keeps points off narrow lists of strings

Let `y` be a point of the Cantor space, and let a countable elementary submodel `N` of a model `W`
be good for the system of tests of `y`, that is, `y` avoids almost all lists in each sequence in `N`
of narrow lists of strings of prescribed lengths. We show that random forcing for one real has the
one-step property for this system. This is the property which is used in the proof of Borel's
conjecture in iterations with Laver forcing at arbitrarily late stages. The proof is the one for
lists of small weight, with the version of Fubini's theorem for narrow lists.

* `mergesR_pointSystem`: narrow lists can be merged.
* `oneStepR_randomTrees`: the one-step property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open MeasureTheory TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess
open TrivialGluing OneRandom Encodable TrivialMiller PointKept MeasuredModel

/-- **Narrow lists can be merged.** -/
theorem mergesR_pointSystem {l : ℕ → ℕ} {x : ℕ → Bool} :
    Relative.MergesR (pointSystem.{u} x) (rates l) inclusions codedIndices where
  finite m := ⟨m + 1, fun i n h ↦ by have := mem_codedIndices.mp h; omega⟩
  cover j := ⟨j, fun n hn i hi ↦ ⟨n, hn, mem_codedIndices.mpr ⟨rfl, hi⟩⟩⟩
  merge ρ hρ := by
    obtain ⟨ρ', hρ', h, k, hk⟩ := merge_rate (x := x) hρ
    refine ⟨ρ', hρ', k, fun m _ ↦ h m, fun m hm g hg ↦ ?_⟩
    obtain ⟨b, hb, h1, h2⟩ := hk m hm ((fun i ↦ g i m) '' Finset.range (m + 1)) (by
      rintro _ ⟨i, hi, rfl⟩
      exact hg i m (mem_codedIndices.mpr ⟨rfl, Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)⟩)) (by
      refine (Set.encard_image_le _ _).trans ?_
      rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
      exact_mod_cast Nat.le_self_pow two_ne_zero _)
    refine ⟨b, hb, h1, fun i n h ↦ ?_⟩
    obtain ⟨rfl, hi⟩ := mem_codedIndices.mp h
    exact h2 _ ⟨i, Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega)), rfl⟩

variable {W : CTM.{u}} {y : ℕ → Bool} {k : ℕ → ℕ} {θ N z K D ρ : ZFSet.{u}}

/-- The point of a system avoids narrow sequences of the submodel. -/
private theorem avoids_of_good (hm : ArithModel W.carrier θ N)
    (hTN : (pointSystem.{u} y).Mem N) (hG : GoodR (pointSystem.{u} y) (rates k) N) (e : ℕ)
    (a : ℕ → ℕ) (ha : Ar (reals N) fun p : ℕ × ℕ ↦ a p.1 = p.2) (hT : ∀ m, IsTest k e m (a m)) :
    ∃ K, ∀ m ≥ K, ¬ Hits y (a m) := by
  have hA := hm.arithClosed
  obtain ⟨g, hg, hgf, hga⟩ := exists_double_mem hm hTN.A (natSet_subset _) (a := fun _ m ↦ a m)
    (ha.comp hA (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.2, p.2)) (by arith hA))
    fun _ m ↦ zfNat_mem_natSet.mpr (by
      obtain ⟨t, ht, -⟩ := hT m
      exact ⟨t, ht⟩)
  obtain ⟨K, hK⟩ := hG.avoid _ (mem_rates.mpr ⟨e, rfl⟩) g hg hgf fun i m ↦ by
    rw [hga]
    exact mem_rate.mpr (hT m)
  refine ⟨K, fun m hm' hb ↦ hK K le_rfl m hm' ?_⟩
  rw [hga]
  exact mem_bad.mpr hb

/-- Values of names of narrow lists are bad beyond `i` only at a small part of the branches of the
`i`-th tree of a sequence, for almost all `i`. -/
private theorem exists_small (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hTN : (pointSystem.{u} y).Mem N) (hRN : rates.{u} k ∈ N)
    (hG : GoodR (pointSystem.{u} y) (rates k) N) (hρ : ρ ∈ rates.{u} k) (hK : K ∈ N)
    (hT : Table (randomTrees W.carrier) ZFSet.omega (pointSystem.{u} y).A ρ K) :
    ∃ c v, Reading W N K c v ∧ ∀ ρ : ℕ → Set Str, (Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ ρ p.1) →
      (∀ i, Closed (ρ i)) → (∀ i, 0 < bits.real (body (ρ i))) → ∀ ε > 0, ∃ k, ∀ i ≥ k,
        bits.real (body (ρ i) ∩ Err (fun m l ↦ strs (c m l)) v y i) ≤
          ε * bits.real (body (ρ i)) := by
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  obtain ⟨c, v, hR⟩ := exists_reading hm hPN hTN.A (natSet_subset _) hK hT
  refine ⟨c, v, hR, fun ρ hρA hρ hρ0 ε hε ↦ ?_⟩
  exact exists_error_lists hm.arithClosed hρA hR.ar_tree hR.ar_value (ar_of_rates hm hRN)
    (fun m l ↦ mem_rate.mp (hT.small (hR.decides m l))) hρ hρ0
    (fun m l ↦ closed_strs (hR.mem m l)) (ae_reading hR) (avoids_of_good hm hTN hG) hε

/-- The bad branches of a condition which decides a bad value beyond `i`. -/
private theorem ae_err {c : ℕ → ℕ → ZFSet.{u}} {v : ℕ → ℕ → ℕ} (hR : Reading W N K c v)
    (hT : Table (randomTrees W.carrier) ZFSet.omega (pointSystem.{u} y).A ρ K) {w a : ZFSet.{u}}
    {i m : ℕ} (him : i ≤ m) (hw : ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K)
    (ha : a ∈ (pointSystem.{u} y).bad) :
    ∀ᵐ x ∂bits, x ∈ body (strs w) → x ∈ Err (fun m l ↦ strs (c m l)) v y i := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ha)
  filter_upwards [ae_right hR hT hw] with x hx hxw
  exact ⟨m, him, a, hx hxw, mem_bad.mp ha⟩

/-- Every condition forces that names of sequences in the submodel avoid the bad lists. -/
private theorem goodAt (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hTN : (pointSystem.{u} y).Mem N) (hI : (pointSystem.{u} y).IsIn W.carrier)
    (hRN : rates.{u} k ∈ N) (hO : inclusions.{u} ∈ N) (hJN : codedIndices.{u} ∈ N)
    (hG : GoodR (pointSystem.{u} y) (rates k) N) (q : ZFSet.{u}) :
    GoodAt (pointSystem.{u} y) (rates k) (randomTrees W.carrier) N q := by
  refine goodAt_iff.mpr (Relative.goodAt_of_rows hm.model hPN hTN hRN hO hJN mergesR_pointSystem
    (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ notMem_bad_of_inclusion h h2 h1)
    (fun _ _ _ _ h ↦ h) ?_ ?_)
  · intro ρ hρ K hK hKt p hp
    obtain ⟨c, v, hR, h⟩ := exists_small hm hPN hTN hRN hG hρ hK hKt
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
      (B := ZFSet.sep (fun w ↦ ∃ m ∈ ZFSet.omega, m ∉ zfNat k ∧ ∃ a ∈ (pointSystem.{u} y).A,
        a ∈ (pointSystem.{u} y).bad ∧ ZFSet.pair w (ZFSet.pair m a) ∈ K)
        (randomTrees W.carrier).P) hp.mem_left (sep_mem_of_definable (by zfdef) hP)
      (fun w hw ↦ by
        obtain ⟨-, m, hm', hmk, a, -, ha, hwa⟩ := ZFSet.mem_sep.mp hw
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact ae_err hR hKt (zfNat_notMem.mp hmk) hwa ha)
      (((measureReal_mono Set.inter_subset_right).trans hk').trans_lt (half_lt_self hb))
    refine ⟨u', hu', k, fun m hmk w hw a hwa ha ↦ hB w hw (ZFSet.mem_sep.mpr ⟨hw.mem_left, _,
      zfNat_mem_omega m, zfNat_notMem.mpr hmk, a, (hKt.mem hwa).2.2, ha, hwa⟩)⟩
  · intro t _ ht p hp j
    obtain ⟨p', b, -, h2⟩ := ht.dense p hp.mem_left _ (zfNat_mem_omega j)
    exact (ZFSet.notMem_empty _ (ht.small h2)).elim

/-- The rows of a table of names of double sequences. -/
private theorem table_row {T : TestSystem.{u}} {Q : ForcingPoset W.carrier} {Y : ZFSet.{u}}
    (hD : Table Q grid T.A Y D) {e : ℕ}
    (hY : ∀ m a, ZFSet.pair (ZFSet.pair (zfNat e) m) a ∈ Y → ZFSet.pair m a ∈ ρ) :
    Table Q ZFSet.omega T.A ρ (row Q.P T.A D (zfNat e)) := by
  have hm {p m a : ZFSet.{u}} := mem_row (p := p) (m := m) (a := a) (e := zfNat e) hD.sub
  refine ⟨ZFSet.sep_subset, fun {p q x} hq h ↦ ?_, fun {p x a b} h h' ↦ ?_, fun {p x a} h ↦ ?_,
    fun p hp x hx ↦ ?_⟩
  · obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
    obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp h1
    exact hm.mpr (hD.down hq (hm.mp h))
  · exact hD.unique (hm.mp h) (hm.mp h')
  · exact hY _ _ (hD.small (hm.mp h))
  · obtain ⟨q, a, h1, h2⟩ := hD.dense p hp _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, hx⟩)
    exact ⟨q, a, h1, hm.mpr h2⟩

/-- **Random forcing for one real has the one-step property** for the system of tests of a point
and narrow lists, if each submodel which contains the parameter contains the sets which describe the
merging, and the table of the primitive recursive functions. -/
theorem oneStepR_randomTrees (hy : {i | y i = true} ∈ reals W.carrier)
    (hz : ∀ θ N, Model W.carrier θ N → z ∈ N →
      inclusions.{u} ∈ N ∧ codedIndices.{u} ∈ N ∧ primSet ∈ N) :
    OneStepR W (pointSystem y) (rates k) (randomTrees W.carrier) z := by
  intro θ N Y D r g c n hθ hθr hθ1 hpow hNe hP hl hzN hTN hRN hG hDN _ hD hYR hrN hgN hint hfree
  have hI := isIn_pointSystem hy
  have hm₀ : Model W.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  obtain ⟨hO, hJN, hprim⟩ := hz θ N hm₀ hzN
  have hm : ArithModel W.carrier θ N := ⟨hm₀, hprim⟩
  have hPN : Has N (randomTrees W.carrier) := ⟨hP, hl⟩
  have hne := hm.nonempty
  have hccc := (separable_randomTrees W).sigmaLinkedIn.hasCCC
  have hAN := hTN.A
  have hω := hm.omega
  have hgr := grid_in hm₀ hPN
  have hoA := prod_in hm₀ hω hAN
  have hrow (e : ℕ) : row (randomTrees W.carrier).P (pointSystem.{u} y).A D (zfNat e) ∈ N := by
    have he := hm.nat e
    exact sep_mem_model hm₀ (prod_in hm₀ hP hoA) (by bdef hne)
  have hr (i : ℕ) : apply r (zfNat i) ∈ (randomTrees W.carrier).P := (hint.below i).mem_left
  choose σ hσ hσY using fun e : ℕ ↦ hYR _ (zfNat_mem_omega e)
  choose E v hR hE using fun e ↦
    exists_small hm hPN hTN hRN hG (hσ e) (hrow e) (table_row hD (hσY e))
  obtain ⟨Z, hZ, hZc⟩ := exists_code_mem hm hPN
  have hε : (0 : ℝ) < 1 / (c + 1) := by positivity
  choose k' hk using fun e ↦ hE e (fun i ↦ strs (apply r (zfNat i)))
    (ar_strs_seq hm hPN hZ hZc hrN hint.func) (fun i ↦ closed_strs (hr i))
    (fun i ↦ bits_body_pos (hr i)) _ hε
  let i := (Finset.range c).sup k'
  have hki {e : ℕ} (he : e < c) : k' e ≤ i := Finset.le_sup (Finset.mem_range.mpr he)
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
      ∃ a ∈ (pointSystem.{u} y).A, a ∈ (pointSystem.{u} y).bad ∧
        ZFSet.pair w (ZFSet.pair (ZFSet.pair e m) a) ∈ D)
      (randomTrees W.carrier).P) (hr i) (sep_mem_of_definable (by zfdef) hPW)
    (fun w hw ↦ by
      obtain ⟨-, e, he, m, hm', hmi, a, -, ha, hwa⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨e, he', rfl⟩ := mem_zfNat.mp he
      filter_upwards [ae_err (hR e) (table_row hD (hσY e)) (zfNat_notMem.mp hmi)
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
  refine ⟨q, hq.trans (hint.below i), hgen, fun G hGg hqG ↦ ⟨goodR_of_goodAt' hm₀ hpow hPN hTN hI
    hRN hG.trace hgen (goodAt hm hPN hTN hI hRN hO hJN hG q) hGg hqG,
      fun e he m hmn p hp a ha hab ↦ ?_⟩⟩
  obtain ⟨w, -, hwp, hwq⟩ := hGg.directed hp hqG
  have hwa := hD.down hwp ha
  rcases Nat.lt_or_ge m i with hmi | hmi
  · have h1 := hD.down (hwq.trans hq) (hint.decides i e he m hmi)
    exact hfree e he m hmn (hD.unique hwa h1 ▸ hab)
  · exact hB w hwq (ZFSet.mem_sep.mpr ⟨hwq.mem_left, _, zfNat_mem_iff.mpr he, _,
      zfNat_mem_omega m, zfNat_notMem.mpr hmi, a,
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hD.sub hwa)).2).2, hab, hwa⟩)

end TopologyByExample.Forcing.RandomPoint
