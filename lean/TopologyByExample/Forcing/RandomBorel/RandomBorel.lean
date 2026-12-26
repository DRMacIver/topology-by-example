/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Forcing.RandomBorel.HitIteration
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.RandomBorel.RandomAvoid
import TopologyByExample.Forcing.RandomBorel.RandomNames
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer026
import all TopologyByExample.Forcing.RandomSouslin.QSet
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomBorel.RandomTable
import all TopologyByExample.Forcing.RandomBorel.RandomOpen
import all TopologyByExample.Forcing.RandomBorel.RandomTypes

/-!
# Borel's conjecture after adding random reals

Let the ground model avoid sparse hit relations and satisfy `𝔟 > ℵ₁`. We show that Borel's
conjecture holds after adding any number of random reals (`borelIn_randomPoset`). Given `ℵ₁`
functions in the extension, the ground model has a sequence of coordinates such that each guess is
unlikely at almost all of these coordinates for all but countably many of the functions. By the
Borel–Cantelli lemma the guess is then correct only finitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber MeasureRep LaverHits

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E p₀ ee : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem Old.mono {a b y : ZFSet.{u}} (ha : ∀ x ∈ a, x ∈ b) (h : Old ee a y) :
    Old ee b y := by
  obtain ⟨ζ, hζ, h⟩ := h
  exact ⟨ζ, ha ζ hζ, h⟩

/-- The coins of a countable set which occur in the enumerations have indices in a countable
ordinal. -/
private theorem exists_index (hee : ee ∈ M.carrier) {e : ZFSet.{u}}
    (he : e ∈ funsIn M.carrier ZFSet.omega κ) (hκ : κ ∈ M.carrier) :
    ∃ a ∈ aleph1In M.carrier, ∀ p, Within M.carrier e p →
      Avoids M.carrier ee (aleph1In M.carrier) a p := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨heM, hef⟩ := (mem_funsIn omega_mem hκ).mp he
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨F, hF, hFf, hFR⟩ := Singular.select_rel omega_mem hW
    (R := fun i ζ ↦ ∀ y ∈ M.carrier, ZFSet.pair i y ∈ e → Old ee (aleph1In M.carrier) y →
      ∃ l : ℕ, coin (apply ee ζ) l = y)
    (by tvdef [definable_old hee, defTerm_coin, defTerm_apply]) fun i hi ↦ by
      obtain ⟨y, hy, hyu⟩ := hef.2 i hi
      by_cases h : Old ee (aleph1In M.carrier) y
      · obtain ⟨ζ, hζ, h⟩ := h
        exact ⟨ζ, hζ, fun z _ hz _ ↦ hyu z hz ▸ h⟩
      · exact ⟨∅, h0, fun z _ hz h' ↦ (h (hyu z hz ▸ h')).elim⟩
  obtain ⟨a, ha, haF⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hF)
    (fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2)
    (isCountableIn_of_hasSurjectionIn (ran_mem hF) omega_mem ⟨F, hF, ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hFf.2⟩, fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1, hx⟩⟩ isCountableIn_omega)
  refine ⟨a, ha, fun p hp y hy hu ho ↦ ?_⟩
  obtain ⟨i, hi, hiy⟩ := hp y hy hu
  obtain ⟨ζ, hζ, -⟩ := hFf.2 i hi
  exact ⟨ζ, haF ζ (mem_ran.mpr ⟨i, hζ⟩), hFR i ζ hζ y hy hiy ho⟩

/-- The guess at `n` given by a table for one function, restricted to the conditions which are
supported by the range of `e`. -/
private def guess (M : CTM.{u}) (P E e : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p y ↦ ∃ j : ℕ, y = en j ∧ Within M.carrier e p ∧
    ZFSet.pair p (entry ∅ n j) ∈ E) P ZFSet.omega

private theorem pair_mem_guess {P E e p : ZFSet.{u}} {n j : ℕ} :
    ZFSet.pair p (en j) ∈ guess M P E e n ↔
      p ∈ P ∧ Within M.carrier e p ∧ ZFSet.pair p (entry ∅ n j) ∈ E := by
  rw [guess, pair_mem_pairSep, and_congr_right fun _ ↦ and_iff_right (en_mem_omega j)]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨j, rfl, h⟩⟩
  rintro ⟨j', h, h'⟩
  obtain rfl := en_injective h
  exact h'

private theorem defTerm_guess {P E e : ZFSet.{u}} (hP : P ∈ M.carrier) (hE : E ∈ M.carrier)
    (he : e ∈ M.carrier) : DefTerm M.carrier (fun ρ ↦ guess M P E e (de ℕ (ρ 0))) := by
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hm (n : ℕ) : guess M P E e n ∈ M.carrier := pairSep_mem
    (by tvdef [definable2_within, definable_entry, DefTerm.en]) hP omega_mem
  refine ⟨fun ρ _ ↦ hm _, ?_⟩
  have h : DefinablePred M.carrier (fun ρ ↦ ∀ z ∈ M.carrier, z ∈ ρ 0 ↔ ∃ p ∈ P, ∃ j : ℕ,
      z = ZFSet.pair p (en j) ∧ Within M.carrier e p ∧
        ZFSet.pair p (entry ∅ (de ℕ (ρ 1)) j) ∈ E) := by
    tvdef [definable2_within, definable_entry, DefTerm.en]
  have hz (n : ℕ) (z : ZFSet.{u}) : z ∈ guess M P E e n ↔ ∃ p ∈ P, ∃ j : ℕ,
      z = ZFSet.pair p (en j) ∧ Within M.carrier e p ∧ ZFSet.pair p (entry ∅ n j) ∈ E := by
    rw [guess, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨p, hp, _, -, rfl, j, rfl, h⟩
      exact ⟨p, hp, j, rfl, h⟩
    · rintro ⟨p, hp, j, rfl, h⟩
      exact ⟨p, hp, _, en_mem_omega j, rfl, j, rfl, h⟩
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ?_, fun h z _ ↦ ?_⟩
  · ext z
    rw [hz]
    refine ⟨fun hzρ ↦ (h z (trans (hρ 0) hzρ)).mp hzρ, fun hh ↦ ?_⟩
    exact (h z (trans (hm (de ℕ (ρ 1))) ((hz _ z).mpr hh))).mpr hh
  · rw [show ρ 0 = _ from h, hz]

/-- The guess is correct infinitely often. -/
private def Often (Γ o f Z Q E ξ Z' E' c : ZFSet.{u}) : Prop :=
  ∀ m ∈ o, ∃ n ∈ o, m ⊆ n ∧ ∃ k ∈ o, ZFSet.pair n k ∈ f ∧ ∃ j ∈ o,
    Gives Γ Z Q E ξ k j ∧ Gives Γ Z' Q E' c n j

private theorem pureDelta0_often : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Often (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9)) :=
  .ball 1 (.bex 2 (.and (.subset 1 0) (.bex 3 (.and (.pair_mem 1 0 5) (.bex 4
    (.and (pureDelta0_gives 4 7 8 9 10 1 0) (pureDelta0_gives 4 11 8 12 13 2 0)))))))

/-- **Sparse agreement for families with indices.** For `ℵ₁` functions in the random extension any
two of which differ from some coordinate on, there is a sequence of coordinates at which each
guess is correct only finitely often for all but countably many of the functions. -/
private theorem exists_sparse (hP : HitAvoidanceIn M.carrier)
    (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier) (f : ZFSet.{u} → ℕ → ℕ)
    (hf : ∀ ξ ∈ aleph1In M.carrier, ∀ k j, entry ξ k j ∈ Y ↔ f ξ k = j)
    (hd : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∃ l, ∀ k ≥ l, f ξ k ≠ f η k) :
    ∃ F ∈ omegaFunsIn M.carrier,
      ∀ g ∈ omegaFunsIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier,
        ∃ C ∈ M.carrier, C ⊆ aleph1In M.carrier ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
          ∀ ξ ∈ aleph1In M.carrier, ξ ∉ C → ∃ m, ∀ n ≥ m, f ξ (val F n) ≠ val g n := by
  let P := randomPoset M.carrier κ hκ hω
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have h1 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have h01 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hPM : P.P ∈ M.carrier := P.P_mem
  obtain ⟨E, hE, p₀, hp₀, hEt, hEf, hEd, hEG⟩ := exists_table_of_extension hG hW hY f hf hd
  obtain ⟨ee, H⟩ := exists_names hE hEt (hG.subset hp₀) hEf hEd hW
  obtain ⟨F, hF, hFu⟩ := exists_unlikely H hP hb
  refine ⟨F, hF, fun g hg ↦ ?_⟩
  -- a table for the guess
  have hgN := (mem_omegaFunsIn.mp hg).1
  let Y' := ZFSet.sep (fun z ↦ ∃ y ∈ g, z = ZFSet.pair ∅ y) (entries {∅})
  have hY' : Y' ∈ (M.extend P hG).carrier := by
    have h0' : (∅ : ZFSet.{u}) ∈ (M.extend P hG).carrier := empty_mem _
    exact sep_mem_of_definable (by zfdef)
      (subset_genericExtension P hG.one_mem (entries_mem h1))
  obtain ⟨E', hE', p₁, hp₁, hEt', hEf', -, hEG'⟩ := exists_table_of_extension hG h1 hY'
    (fun _ ↦ val g) (fun ξ hξ k j ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hξ
      rw [ZFSet.mem_sep, and_iff_right (entry_mem_entries h01 k j), ← pair_mem_iff_val hg]
      constructor
      · rintro ⟨y, hy, h⟩
        exact (ZFSet.pair_inj.mp h).2 ▸ hy
      · exact fun h ↦ ⟨_, h, rfl⟩) fun ξ hξ η hη hne ↦
        (hne ((ZFSet.mem_singleton.mp hξ).trans (ZFSet.mem_singleton.mp hη).symm)).elim
  obtain ⟨e, he, -, -, hes⟩ := exists_supported hκ hω hE' h0
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  have hp₁P : p₁ ∈ P.P := hG.subset hp₁
  obtain ⟨e₀, he₀, hw₀⟩ := exists_within hκ hω (hG.subset hp₀)
  obtain ⟨e₁, he₁, hw₁⟩ := exists_within hκ hω hp₁P
  -- an index beyond all coins of the guess
  obtain ⟨a, ha, hav, hav₀, hav₁⟩ : ∃ a ∈ aleph1In M.carrier,
      (∀ p, Within M.carrier e p → Avoids M.carrier ee (aleph1In M.carrier) a p) ∧
      Avoids M.carrier ee (aleph1In M.carrier) a p₀ ∧
      Avoids M.carrier ee (aleph1In M.carrier) a p₁ := by
    obtain ⟨a, ha, h⟩ := exists_index H.ee_mem he hκ
    obtain ⟨a₀, ha₀, h'⟩ := exists_index H.ee_mem he₀ hκ
    obtain ⟨a₁, ha₁, h''⟩ := exists_index H.ee_mem he₁ hκ
    obtain ⟨b, hb, hab, hab₀⟩ := exists_above ha ha₀
    obtain ⟨c, hc, hbc, hac₁⟩ := exists_above hb ha₁
    refine ⟨c, hc, fun p hp y hy hu ho ↦ (h p hp y hy hu ho).mono fun x hx ↦ ?_,
      fun y hy hu ho ↦ (h' _ hw₀ y hy hu ho).mono fun x hx ↦ ?_,
      fun y hy hu ho ↦ (h'' _ hw₁ y hy hu ho).mono fun x hx ↦ ?_⟩
    · exact mem_aleph1In_trans hc (mem_aleph1In_trans hb hx hab) hbc
    · exact mem_aleph1In_trans hc (mem_aleph1In_trans hb hx hab₀) hbc
    · exact mem_aleph1In_trans hc hx hac₁
  have hguess (n : ℕ) : IsGuess P ee (aleph1In M.carrier) a p₁ (guess M P.P E' e n) := by
    refine ⟨hp₁P, hav₁, fun p _ j h ↦ hav p (pair_mem_guess.mp h).2.1, ?_⟩
    intro i j p _ p' _ hi hj hij r hr hrp₁ hrp hrp'
    have hpos : coinMeasure (randomSet r) ≠ 0 := fun h ↦
      ((randomMeasureRep hκ hω).pos r hr).ne'
        ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h)
    obtain ⟨x, hxr, hx⟩ := ((frequently_ae_mem_iff.mpr hpos).and_eventually hEf').exists
    exact hij ((hx (randomSet_mono hκ hω hrp₁ hxr) ∅ h01 n).2 i j
      ⟨r, hr, hxr, hEt' _ _ _ hrp (pair_mem_guess.mp hi).2.2⟩
      ⟨r, hr, hxr, hEt' _ _ _ hrp' (pair_mem_guess.mp hj).2.2⟩)
  obtain ⟨C, hC, hCW, hCc, hCu⟩ := hFu a ha hav₀ p₁ (guess M P.P E' e)
    (defTerm_guess hPM hE' heM) hguess
  refine ⟨C, hC, hCW, hCc, fun ξ hξ hξC ↦ ?_⟩
  obtain ⟨m, hm⟩ := hCu ξ hξ hξC
  by_contra! hno
  have hFM := (mem_omegaFunsIn.mp hF).1
  -- the guess is correct infinitely often almost everywhere on a condition in the filter
  have htrue : Often (genericSet P G) ZFSet.omega F (entries (aleph1In M.carrier))
      (ZFSet.prod ZFSet.omega ZFSet.omega) E ξ (entries {∅}) E' ∅ := by
    intro m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn, h⟩ := hno m
    refine ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr hn, _, zfNat_mem_omega (val F n),
      (pair_mem_iff_val hF n _).mpr rfl, _, zfNat_mem_omega (val g n), ?_, ?_⟩
    · exact (gives_iff hG.subset hξ _ _).mpr ((hEG ξ hξ _ _).mp h)
    · exact (gives_iff hG.subset h01 _ _).mpr ((hEG' ∅ h01 _ _).mp rfl)
  obtain ⟨p₂, hp₂, hforce⟩ := exists_ae_of_pureDelta0 hG pureDelta0_often
    [ZFSet.omega, F, entries (aleph1In M.carrier), ZFSet.prod ZFSet.omega ZFSet.omega, E, ξ,
      entries {∅}, E', ∅]
    (by simp [hE, hE', hFM, h0, trans hW hξ, entries_mem hW, entries_mem h1,
      omega_mem (M := M.carrier), prod_mem (omega_mem (M := M.carrier)) omega_mem]) htrue
  obtain ⟨s, hs, hs₀, hs₁⟩ := hG.directed hp₀ hp₁
  obtain ⟨r, hr, hrs, hr₂⟩ := hG.directed hs hp₂
  have hrP : r ∈ P.P := hG.subset hr
  have hpos : coinMeasure (randomSet r) ≠ 0 := fun h ↦
    ((randomMeasureRep hκ hω).pos r hrP).ne'
      ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h)
  let A (n : ℕ) : Set (ZFSet.{u} → Bool) :=
    randomSet p₀ ∩ Correct P.P E ξ (val F n) p₁ (guess M P.P E' e n)
  have hsum : ∑' n, coinMeasure (A (n + m)) ≠ ⊤ := by
    have h2 : Summable fun n : ℕ ↦ (2 ^ (n + m) : ℝ)⁻¹ := by
      simpa only [one_div, inv_pow] using
        (summable_nat_add_iff m).mpr (summable_geometric_two)
    have h3 : Summable fun n : ℕ ↦ coinMeasure.real (A (n + m)) :=
      .of_nonneg_of_le (fun _ ↦ measureReal_nonneg)
        (fun n ↦ (hm (n + m) (Nat.le_add_left _ _)).le) h2
    have h4 := h3.tsum_ofReal_ne_top
    simpa only [ofReal_measureReal (measure_ne_top coinMeasure _)] using h4
  have hread : ∀ᵐ x ∂coinMeasure.{u}, ∀ n j : ℕ, Reads P.P E' (entry ∅ n j) x ↔
      ∃ p ∈ P.P, x ∈ randomSet p ∧ ZFSet.pair p (entry ∅ n j) ∈ E' ∧ Within M.carrier e p :=
    ae_all_iff.mpr fun n ↦ ae_all_iff.mpr fun j ↦ ae_reads_iff hκ hω hE' hEt' heM
      (entry_mem h0 n j) (hes _ (ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _, en_mem_omega _⟩))
  obtain ⟨x, hxr, hx₂, hxA, hxr'⟩ := ((frequently_ae_mem_iff.mpr hpos).and_eventually
    (hforce.and ((ae_eventually_notMem hsum).and hread))).exists
  obtain ⟨m', hm'⟩ := eventually_atTop.mp hxA
  obtain ⟨-, hO⟩ := hx₂ (randomSet_mono hκ hω hr₂ hxr)
  obtain ⟨n, hn, hmn, k, hk, hnk, j, hj, h2, h3⟩ := hO _ (zfNat_mem_omega (m' + m))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain rfl := (pair_mem_iff_val hF n k).mp hnk
  have hmn := zfNat_subset_iff.mp hmn
  have h2 := (gives_iff_reads hξ _ _).mp h2
  obtain ⟨p, hp, hxp, hpz, hpw⟩ := (hxr' n j).mp ((gives_iff_reads h01 _ _).mp h3)
  refine hm' (n - m) (by omega) ?_
  rw [Nat.sub_add_cancel (by omega)]
  exact ⟨randomSet_mono hκ hω (hrs.trans hs₀) hxr, randomSet_mono hκ hω (hrs.trans hs₁) hxr, j, h2,
    p, hp, hxp, pair_mem_guess.mpr ⟨hp, hpw, hpz⟩⟩

/-- **Borel's conjecture after adding random reals.** If the ground model avoids sparse hit
relations and satisfies `𝔟 > ℵ₁`, then Borel's conjecture holds in the random extension. -/
theorem borelIn_randomPoset (hP : HitAvoidanceIn M.carrier)
    (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    BorelIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  intro X hX hXf _ _ hn hh
  by_contra hXu
  let N := (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier
  let W := aleph1In M.carrier
  have hWe : aleph1In N = W := ccc_aleph1In_eq M _ (randomPoset_hasCCC hκ hω) hG
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hWN : W ∈ N := hs aleph1In_mem
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  change IsInjection (aleph1In N) X e at hei
  rw [hWe] at hei
  have hea {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : apply e ξ ∈ X := apply_mem_codomain hei.1 hξ
  have heN : e ∈ N := he
  let Y := ZFSet.pairSep (fun ξ y ↦ y ∈ apply e ξ) W (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hY : Y ∈ N := pairSep_mem (by tvdef [defTerm_apply]) hWN (prod_mem omega_mem omega_mem)
  have hval {x : ZFSet.{u}} (hx : x ∈ X) (n : ℕ) : apply x (zfNat n) = zfNat (val x n) :=
    apply_eq_val (hXf hx) n
  obtain ⟨F, hF, h⟩ := exists_sparse hP hb hG hY (fun ξ ↦ val (apply e ξ)) (fun ξ hξ k j ↦ by
      rw [entry, pair_mem_pairSep, and_iff_right hξ,
        and_iff_right (ZFSet.pair_mem_prod.mpr ⟨en_mem_omega k, en_mem_omega j⟩)]
      exact pair_mem_iff_val (hXf (hea hξ)) k j) fun ξ hξ η hη hne ↦ by
    by_contra! hno
    refine hne (hei.apply_inj hξ hη ?_)
    have hx := hXf (hea hξ)
    have hy := hXf (hea hη)
    refine (funGraph_apply_eq (mem_omegaFunsIn.mp hx).2).symm.trans (Eq.trans ?_
      (funGraph_apply_eq (mem_omegaFunsIn.mp hy).2))
    refine congrArg (funGraph ZFSet.omega) (funext fun ⟨i, hi⟩ ↦ ?_)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨k, hk, hkv⟩ := hno i
    refine hn _ (hea hξ) _ (hea hη) _ hi _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk) ?_
    rw [hval (hea hξ), hval (hea hη), hkv]
  have hFN : F ∈ omegaFunsIn N :=
    mem_omegaFunsIn.mpr ⟨hs (mem_omegaFunsIn.mp hF).1, (mem_omegaFunsIn.mp hF).2⟩
  obtain ⟨g, hg, k, hk, hgk⟩ := hh F hFN
  obtain ⟨C, hC, -, hCc, hCg⟩ := h g hg
  obtain ⟨D, hD, -, hDc, hDk⟩ := h k hk
  obtain ⟨ξ, hξ, hξC⟩ : ∃ ξ ∈ W, ξ ∉ C ∪ D := by
    by_contra! hall
    exact not_isCountableIn_aleph1In (M := M.carrier)
      (isCountableIn_of_subset aleph1In_mem (union_mem hC hD) hall
        (isCountableIn_union hC hD hCc hDc))
  rw [ZFSet.mem_union, not_or] at hξC
  obtain ⟨m, hm⟩ := hCg ξ hξ hξC.1
  obtain ⟨m', hm'⟩ := hDk ξ hξ hξC.2
  obtain ⟨n, hn', hmn, heq⟩ := hgk _ (hea hξ) _ (zfNat_mem_omega (max m m'))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
  have hmn := zfNat_subset_iff.mp hmn
  rw [apply_eq_val hF, hval (hea hξ), apply_eq_val hg, apply_eq_val hk, zfNat_injective.eq_iff,
    zfNat_injective.eq_iff] at heq
  exact heq.elim (hm n ((le_max_left _ _).trans hmn)) (hm' n ((le_max_right _ _).trans hmn))

end TopologyByExample.Forcing.RandomTable
