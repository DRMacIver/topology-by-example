/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.MengerProductReal
public import TopologyByExample.Theorems.SparseTwin036
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CohenAndRandomTopology
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Menger spaces with a product that is not Menger

If `𝔡 ≤ 𝔯` then there are two Menger sets of reals whose product is not Menger. In particular
this holds if any of `𝔟`, `cov(ℳ)` or `𝔯` is equal to `𝔡`.

Take a dominating family `(d_α)` of length `𝔡`. For each `α` cut `ω` into intervals so long that,
for each `β ≤ α`, infinitely many of them contain an interval `[m, d_β(m)]`. As fewer than `𝔯`
infinite sets are split by one set, there is a union `s_α` of these intervals such that both `s_α`
and its complement miss infinitely many intervals `[m, d_β(m)]`, for all `β ≤ α`. So a compact set
of infinite sets contains fewer than `𝔡` of the `s_α`, and fewer than `𝔡` of their complements.
Hence the `s_α` with the finite sets form a Menger space, and so do the complements with the
finite sets. The pairs `(s_α, ω ∖ s_α)` form a closed set in the product, and the places at which
`s_α` changes give a dominating family.

The file also proves `cov(ℳ) ≤ 𝔯`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics CoverGames SetTheory

/-- The sets that do not split a given infinite set form a meagre set. -/
private theorem isMeagre_not_splits {y : Set ℕ} (hy : y.Infinite) :
    IsMeagre {x : ℕ → Bool | ¬Splits (support x) y} := by
  have key (i : Bool) (N : ℕ) : IsNowhereDense {x : ℕ → Bool | ∀ n ∈ y, N ≤ n → x n = i} := by
    have hc : IsClosed {x : ℕ → Bool | ∀ n ∈ y, N ≤ n → x n = i} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply n) continuous_const
    rw [hc.isNowhereDense_iff, ← not_nonempty_iff_eq_empty]
    rintro ⟨x, hx⟩
    have hlim : Tendsto (fun n ↦ Function.update x n !i) atTop (𝓝 x) :=
      tendsto_pi_nhds.mpr fun k ↦ tendsto_const_nhds.congr' <| by
        filter_upwards [eventually_gt_atTop k] with n hn
        exact (Function.update_of_ne hn.ne _ _).symm
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hlim.eventually (mem_interior_iff_mem_nhds.mp hx))
    obtain ⟨n, hn, hle⟩ := hy.exists_gt (max M N)
    have := hM n ((le_max_left _ _).trans hle.le) n hn ((le_max_right _ _).trans hle.le)
    simp at this
  refine (isMeagre_iUnion fun p : Bool × ℕ ↦ (key p.1 p.2).isMeagre).mono fun x hx ↦ ?_
  have hfin {s : Set ℕ} (h : ¬s.Infinite) : ∃ N, ∀ n ∈ s, n < N := by
    obtain ⟨N, hN⟩ := (not_infinite.mp h).bddAbove
    exact ⟨N + 1, fun n hn ↦ Nat.lt_succ_of_le (hN hn)⟩
  rcases not_and_or.mp hx with h | h <;> obtain ⟨N, hN⟩ := hfin h
  · refine mem_iUnion.mpr ⟨(false, N), fun n hn hle ↦ ?_⟩
    by_contra hx
    exact (hN n ⟨hn, (Bool.not_eq_false _).mp hx⟩).not_ge hle
  · refine mem_iUnion.mpr ⟨(true, N), fun n hn hle ↦ ?_⟩
    by_contra hx
    exact (hN n ⟨hn, fun h ↦ hx h⟩).not_ge hle

/-- The covering number of the meagre ideal is at most the reaping number. -/
theorem meagreCoveringNumber_le_reapingNumber : meagreCoveringNumber ≤ reapingNumber := by
  obtain ⟨R, hR, hc⟩ := reapingNumber_exists_witness
  by_contra! hlt
  have : PolishSpace (ℕ → Bool) := by
    have : PolishSpace Bool := {}
    infer_instance
  have h := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish (P := ℕ → Bool)
    PolishSpaces.piNat_not_hasIsolatedPoint
    (ℱ := (fun y ↦ {x : ℕ → Bool | ¬Splits (support x) y}) '' R)
    (by rintro _ ⟨y, hy, rfl⟩; exact isMeagre_not_splits (hR.1 y hy))
    (mk_image_le.trans_lt (hc ▸ hlt))
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp h
  have hs (y : Set ℕ) (hy : y ∈ R) : Splits (support x) y := by
    by_contra hn
    exact hx ⟨_, ⟨y, hy, rfl⟩, hn⟩
  rcases R.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact hR.2 ⟨univ, infinite_univ, by simp⟩
  · exact hR.2 ⟨support x, (hs y hy).1.mono inter_subset_right, hs⟩

/-- A set of binary sequences that is `𝔡`-concentrated on a countable subset is Menger. -/
private theorem ConcentratedOn.menger {A Q : Set (ℕ → Bool)}
    (hA : ConcentratedOn A Q dominatingNumber) (hQ : Q.Countable) (hQn : Q.Nonempty)
    (hQA : Q ⊆ A) : Wins .point .fin .sequence A := by
  classical
  have main (U : ℕ → Set (Set A)) (hU : ∀ n, Legal .point (U n)) :
      ∃ F : ℕ → Set (Set A), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧ Covers .point (⋃ n, F n) := by
    obtain ⟨q, hq⟩ := hQ.exists_eq_range hQn
    have hqA (n : ℕ) : q n ∈ A := hQA (hq ▸ mem_range_self n)
    choose V hVU hqV using fun n ↦ (hU (2 * n)).2.2.2 {⟨q n, hqA n⟩} ⟨_, rfl⟩
    choose W hW hWV using fun n ↦ isOpen_induced_iff.mp ((hU (2 * n)).2.1 _ (hVU n))
    let R := A \ ⋃ n, W n
    have hR : #R < dominatingNumber := hA _ (isOpen_iUnion hW) (by
      rw [hq]
      rintro _ ⟨n, rfl⟩
      have h := singleton_subset_iff.mp (hqV n)
      rw [← hWV n] at h
      exact mem_iUnion.mpr ⟨n, h⟩)
    let j : R → A := inclusion sdiff_subset
    have hj : Continuous j := continuous_inclusion sdiff_subset
    have hRW : Wins .point .fin .sequence R :=
      CohenAndRandomTopology.lindelof_menger_of_mk_lt_dominatingNumber (by simpa using hR)
    obtain ⟨F, -, hF⟩ := hRW.out
    obtain ⟨h1, h2⟩ := hF (fun n ↦ preimage j '' U (2 * n + 1)) fun n ↦ by
      refine ⟨(hU _).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact ((hU _).2.1 u hu).preimage hj
      · rintro _ ⟨x, rfl⟩
        obtain ⟨u, hu, hx⟩ := (hU (2 * n + 1)).2.2.2 {j x} ⟨_, rfl⟩
        exact ⟨_, ⟨u, hu, rfl⟩, singleton_subset_iff.mpr (hx rfl)⟩
    choose G hGU hG using fun n ↦ (h1 n).2.exists_finset_coe.elim fun s hs ↦
      Finset.subset_set_image_iff.mp (show (s : Set (Set R)) ⊆ _ from hs ▸ (h1 n).1)
        |>.elim fun t ht ↦ (⟨t, ht.1, by rw [← hs, ← ht.2, Finset.coe_image]⟩ :
          ∃ t : Finset (Set A), (t : Set (Set A)) ⊆ U (2 * n + 1) ∧
            preimage j '' t = F (fun n ↦ preimage j '' U (2 * n + 1)) n)
    refine ⟨fun n ↦ if n % 2 = 0 then {V (n / 2)} else G (n / 2), fun n ↦ ?_, ?_⟩
    · rcases Nat.mod_two_eq_zero_or_one n with h | h
      · have hn : 2 * (n / 2) = n := by omega
        simp only [h, ite_true]
        have h2 := hVU (n / 2)
        rw [hn] at h2
        exact ⟨singleton_subset_iff.mpr h2, finite_singleton _⟩
      · have hn : 2 * (n / 2) + 1 = n := by omega
        simp only [h, one_ne_zero, ite_false]
        have h2 := hGU (n / 2)
        rw [hn] at h2
        exact ⟨h2, (G _).finite_toSet⟩
    · rintro _ ⟨x, rfl⟩
      by_cases hx : x.val ∈ ⋃ n, W n
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
        refine ⟨V n, mem_iUnion.mpr ⟨2 * n, by simp⟩, singleton_subset_iff.mpr ?_⟩
        rw [← hWV n]
        exact hn
      · obtain ⟨u, hu, hxu⟩ := h2 {⟨x.val, x.property, hx⟩} ⟨_, rfl⟩
        obtain ⟨n, hn⟩ := mem_iUnion.mp hu
        rw [← hG n] at hn
        obtain ⟨v, hv, rfl⟩ := hn
        refine ⟨v, mem_iUnion.mpr ⟨2 * n + 1, ?_⟩, singleton_subset_iff.mpr (hxu rfl)⟩
        have h1 : (2 * n + 1) % 2 = 1 := by omega
        have h2 : (2 * n + 1) / 2 = n := by omega
        simpa [h1, h2] using hv
  choose! F hF hc using main
  refine ⟨F, fun U V n h ↦ ?_, fun U hU ↦ ⟨hF U hU, hc U hU⟩⟩
  rw [show U = V from funext fun i ↦ h i trivial]

/-- The set `s` changes between `a` and `a + 1`. -/
private def Change (s : ℕ → Bool) (a : ℕ) : Prop := s a ≠ s (a + 1)

private theorem exists_change {s : ℕ → Bool} (h1 : ∀ n, ∃ k ≥ n, s k = true)
    (h2 : ∀ n, ∃ k ≥ n, s k = false) (n : ℕ) : ∃ a ≥ n, Change s a := by
  by_contra! h
  have hc (k : ℕ) (hk : n ≤ k) : s k = s n := by
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (not_not.mp (h k hk)).symm.trans ih
  obtain ⟨a, ha, hsa⟩ := h1 n
  obtain ⟨b, hb, hsb⟩ := h2 n
  rw [hc a ha] at hsa
  rw [hc b hb, hsa] at hsb
  contradiction

/-- A union of long intervals which, with its complement, misses many given intervals, and changes
slowly. -/
private theorem exists_slow_set (hdr : dominatingNumber ≤ reapingNumber) {ι : Type}
    (hι : #ι < dominatingNumber) (D : ι → ℕ → ℕ) (hD : ∀ b, Monotone (D b))
    (t : ℕ → ℕ) :
    ∃ s : ℕ → Bool, (∀ i b N, ∃ m ≥ N, ∀ k, m ≤ k → k ≤ max m (D b m) → s k = i) ∧
      ∀ n a b, n ≤ a → a < b → Change s a → Change s b → t n ≤ b + 1 := by
  classical
  obtain ⟨h₀, hh₀⟩ : ∃ h₀ : ℕ → ℕ, ∀ b, ¬h₀ ≤ᶠ[atTop] D b ∘ D b := by
    have hn : ¬IsDominating (range fun b ↦ D b ∘ D b) := fun h ↦
      ((csInf_le' ⟨_, h, rfl⟩ : dominatingNumber ≤ _).trans mk_range_le).not_gt hι
    simpa only [IsDominating, mem_range, exists_exists_eq_and, not_forall, not_exists] using hn
  let h (n : ℕ) : ℕ := ∑ k ∈ Finset.range (n + 1), (h₀ k + t k + 1)
  have hle (n : ℕ) : h₀ n + t n + 1 ≤ h n :=
    Finset.single_le_sum (f := fun k ↦ h₀ k + t k + 1) (fun _ _ ↦ Nat.zero_le _)
      (Finset.self_mem_range_succ n)
  have hh : StrictMono h := strictMono_nat_of_lt_succ fun n ↦ by
    change h n < ∑ k ∈ Finset.range (n + 1 + 1), _
    rw [Finset.sum_range_succ]
    change h n < h n + _
    omega
  have hlt (n : ℕ) : n < h n := by
    induction n with
    | zero => have := hle 0; omega
    | succ n ih => have := hh (Nat.lt_add_one n); omega
  let p (i : ℕ) : ℕ := h^[i] 0
  have hps (i : ℕ) : p (i + 1) = h (p i) := Function.iterate_succ_apply' h i 0
  have hp : StrictMono p := strictMono_nat_of_lt_succ fun i ↦ (hps i).symm ▸ hlt _
  have hblock (n : ℕ) : ∃ i, p i ≤ n ∧ n < p (i + 1) := by
    induction n with
    | zero => exact ⟨0, le_rfl, (hps 0).symm ▸ hlt _⟩
    | succ n ih =>
      obtain ⟨i, h1, h2⟩ := ih
      rcases Nat.lt_or_ge (n + 1) (p (i + 1)) with h3 | h3
      · exact ⟨i, by omega, h3⟩
      · exact ⟨i + 1, h3, by have := hp (Nat.lt_add_one (i + 1)); omega⟩
  have huniq {n i j : ℕ} (hi : p i ≤ n ∧ n < p (i + 1)) (hj : p j ≤ n ∧ n < p (j + 1)) :
      i = j := by
    have h1 := hp.lt_iff_lt.mp (hi.1.trans_lt hj.2)
    have h2 := hp.lt_iff_lt.mp (hj.1.trans_lt hi.2)
    omega
  let A (b : ι) : Set ℕ := {i | D b (p i) < p (i + 1)}
  have hA (b : ι) : (A b).Infinite := by
    intro hfin
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine hh₀ b (eventually_atTop.mpr ⟨p (N + 1), fun n hn ↦ ?_⟩)
    obtain ⟨i, h1, h2⟩ := hblock n
    have hi : N + 1 < i + 1 := hp.lt_iff_lt.mp (hn.trans_lt h2)
    have hstep (j : ℕ) (hj : N < j) : p (j + 1) ≤ D b (p j) := by
      by_contra! hlt
      exact (hN (show j ∈ A b from hlt)).not_gt hj
    calc h₀ n ≤ h n := by have := hle n; omega
      _ ≤ h (p (i + 1)) := hh.monotone h2.le
      _ = p (i + 1 + 1) := (hps _).symm
      _ ≤ D b (p (i + 1)) := hstep _ (by omega)
      _ ≤ D b (D b (p i)) := hD b (hstep _ (by omega))
      _ ≤ D b (D b n) := hD b (hD b h1)
  obtain ⟨Z, hZ⟩ : ∃ Z : Set ℕ, ∀ b, Splits Z (A b) := by
    have hn : ¬IsReapingFamily (range A) := fun h ↦
      ((reapingNumber_le_of_witness h).trans mk_range_le).not_gt (hι.trans_le hdr)
    by_contra! hc
    refine hn ⟨by rintro _ ⟨b, rfl⟩; exact hA b, ?_⟩
    rintro ⟨Z, -, hZ⟩
    obtain ⟨b, hb⟩ := hc Z
    exact hb (hZ _ ⟨b, rfl⟩)
  choose J hJ using hblock
  let s (n : ℕ) : Bool := decide (J n ∈ Z)
  have hs {n i : ℕ} (hi : p i ≤ n ∧ n < p (i + 1)) : s n = decide (i ∈ Z) := by
    change decide _ = _
    rw [huniq (hJ n) hi]
  refine ⟨s, fun i b N ↦ ?_, fun n a b hna hab ha hb ↦ ?_⟩
  · have : ∃ j ∈ A b, N ≤ j ∧ decide (j ∈ Z) = i := by
      cases i
      · obtain ⟨j, hj, hjN⟩ := (hZ b).2.exists_gt N
        exact ⟨j, hj.1, hjN.le, decide_eq_false hj.2⟩
      · obtain ⟨j, hj, hjN⟩ := (hZ b).1.exists_gt N
        exact ⟨j, hj.1, hjN.le, decide_eq_true hj.2⟩
    obtain ⟨j, hj, hjN, hji⟩ := this
    refine ⟨p j, hjN.trans hp.le_apply, fun k h1 h2 ↦ ?_⟩
    rw [hs ⟨h1, h2.trans_lt (max_lt (hp (Nat.lt_add_one j)) hj)⟩, hji]
  · have hend {a : ℕ} (ha : Change s a) : a + 1 = p (J a + 1) := by
      by_contra hne
      have h1 := hJ a
      exact ha ((hs h1).trans (hs ⟨by omega, by omega⟩).symm)
    have h1 := hend ha
    have h2 := hend hb
    have h3 : J a + 1 < J b + 1 := hp.lt_iff_lt.mp (by omega)
    have h4 : p (J a + 1 + 1) ≤ p (J b + 1) := hp.monotone (by omega)
    rw [hps, ← h1, ← h2] at h4
    have h5 := hh.monotone (show n ≤ a + 1 by omega)
    have h6 := hle n
    omega

/-- There is a family of `𝔡` monotone functions which dominates everywhere. -/
private theorem exists_total_dominating : ∃ D : DominatingIndex → ℕ → ℕ,
    (∀ a, Monotone (D a)) ∧ ∀ g : ℕ → ℕ, ∃ a, ∀ n, g n ≤ D a n := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  have hω : ℵ₀ ≤ dominatingNumber := aleph0_lt_aleph_one.le.trans aleph_one_le_dominatingNumber
  obtain ⟨e⟩ : Nonempty (DominatingIndex ≃ F × ℕ) := Cardinal.eq.mp (by
    rw [cardinal_dominatingIndex, mk_prod, lift_id, lift_id, hc, mk_nat, mul_aleph0_eq hω])
  refine ⟨fun a n ↦ (e a).2 + ∑ k ∈ Finset.range (n + 1), (e a).1.val k, fun a m n h ↦ ?_,
    fun g ↦ ?_⟩
  · exact Nat.add_le_add_left (Finset.sum_le_sum_of_subset (Finset.range_mono (by omega))) _
  · obtain ⟨f, hf, hgf⟩ := hF g
    obtain ⟨N, hN⟩ := eventually_atTop.mp hgf
    refine ⟨e.symm (⟨f, hf⟩, ∑ k ∈ Finset.range N, g k), fun n ↦ ?_⟩
    simp only [Equiv.apply_symm_apply]
    rcases Nat.lt_or_ge n N with h | h
    · exact (Finset.single_le_sum (f := g) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr h)).trans (Nat.le_add_right _ _)
    · exact (hN n h).trans ((Finset.single_le_sum (f := f) (fun _ _ ↦ Nat.zero_le _)
        (Finset.self_mem_range_succ n)).trans (Nat.le_add_left _ _))

/-- A family which misses long intervals is `𝔡`-concentrated on the finite sets. -/
private theorem concentrated_of_misses {D : DominatingIndex → ℕ → ℕ}
    (hD : ∀ g : ℕ → ℕ, ∃ a, ∀ n, g n ≤ D a n) {x : DominatingIndex → ℕ → Bool}
    (hx : ∀ b, ∀ a ≤ b, ∃ m, ∀ k, m ≤ k → k ≤ max m (D a m) → x b k = false) :
    ConcentratedOn (range x ∪ finiteSupport) finiteSupport dominatingNumber := by
  intro U hU hQ
  have hex (n : ℕ) : ∃ N, ∀ y ∈ Uᶜ, ∃ k, n ≤ k ∧ k ≤ N ∧ y k = true := by
    let T (N : ℕ) : Set (ℕ → Bool) := {y | ∃ k, n ≤ k ∧ k ≤ N ∧ y k = true}
    have hT (N : ℕ) : IsOpen (T N) := by
      have : T N = ⋃ k, ⋃ (_ : n ≤ k ∧ k ≤ N), (fun y : ℕ → Bool ↦ y k) ⁻¹' {true} := by
        ext y
        simp [T, and_assoc]
      rw [this]
      exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
        (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply k)
    refine hU.isClosed_compl.isCompact.elim_directed_cover T hT (fun y hy ↦ ?_)
      (Monotone.directed_le fun M N h y ⟨k, h1, h2, h3⟩ ↦ ⟨k, h1, h2.trans h, h3⟩)
    have hinf : (support y).Infinite := fun h ↦ hy (hQ h)
    obtain ⟨k, hk, hlt⟩ := hinf.exists_gt n
    exact mem_iUnion.mpr ⟨k, k, hlt.le, le_rfl, hk⟩
  choose g hg using hex
  obtain ⟨a, ha⟩ := hD g
  have hsub : (range x ∪ finiteSupport) \ U ⊆ x '' Iio a := by
    rintro y ⟨⟨b, rfl⟩ | hy, hyU⟩
    · refine ⟨b, ?_, rfl⟩
      by_contra hab
      obtain ⟨m, hm⟩ := hx b a (not_lt.mp hab)
      obtain ⟨k, h1, h2, h3⟩ := hg m _ hyU
      rw [hm k h1 (h2.trans ((ha m).trans (le_max_right _ _)))] at h3
      contradiction
    · exact (hyU (hQ hy)).elim
  exact ((mk_le_mk_of_subset hsub).trans mk_image_le).trans_lt (cardinal_initial_dominatingIndex a)

/-- If `𝔡 ≤ 𝔯` then the Menger property is not productive. -/
theorem not_mengerProductive_of_dominatingNumber_le_reapingNumber
    (hdr : dominatingNumber ≤ reapingNumber) : ¬MengerProductive := by
  classical
  intro hprod
  obtain ⟨D, hDm, hD⟩ := exists_total_dominating
  choose x hx hslow using fun a : DominatingIndex ↦ exists_slow_set hdr (ι := Iic a)
    (cardinal_closed_initial_dominatingIndex a) (fun b ↦ D b) (fun b ↦ hDm b) (D a)
  let y (a : DominatingIndex) (n : ℕ) : Bool := !x a n
  let X := range x ∪ finiteSupport
  let Y := range y ∪ finiteSupport
  have h0 : finiteSupport.Nonempty := ⟨fun _ ↦ false, by simp [finiteSupport, support]⟩
  have hX : Wins .point .fin .sequence X := (concentrated_of_misses hD fun b a hab ↦ by
    obtain ⟨m, -, hm⟩ := hx b false ⟨a, hab⟩ 0
    exact ⟨m, hm⟩).menger countable_finiteSupport h0 subset_union_right
  have hY : Wins .point .fin .sequence Y := (concentrated_of_misses hD fun b a hab ↦ by
    obtain ⟨m, -, hm⟩ := hx b true ⟨a, hab⟩ 0
    exact ⟨m, fun k h1 h2 ↦ by simp [y, hm k h1 h2]⟩).menger countable_finiteSupport h0
      subset_union_right
  let E : Set (X × Y) := {z | ∀ n, z.2.val n = !z.1.val n}
  have hE : IsClosed E := by
    simp only [E, ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_eq ?_ ?_
    · exact (continuous_apply n).comp (continuous_subtypeVal.comp continuous_snd)
    · exact continuous_of_discreteTopology.comp
        ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_fst))
  have hEx (z : E) : ∃ a, z.val.1.val = x a := by
    rcases z.val.1.property with ⟨a, ha⟩ | hf
    · exact ⟨a, ha.symm⟩
    rcases z.val.2.property with ⟨a, ha⟩ | hf'
    · refine ⟨a, funext fun n ↦ ?_⟩
      have h1 := z.property n
      rw [← ha] at h1
      simpa [y] using h1.symm
    · refine (infinite_univ (α := ℕ) ((hf.union hf').subset fun n _ ↦ ?_)).elim
      have h1 := z.property n
      cases h2 : z.val.1.val n
      · exact Or.inr (h1.trans (by rw [h2, Bool.not_false]))
      · exact Or.inl h2
  let V (n k : ℕ) : Set E := {z | ∃ a b, n ≤ a ∧ a < b ∧ b < k ∧ Change z.val.1.val a ∧
    Change z.val.1.val b}
  have hVo (n k : ℕ) : IsOpen (V n k) := by
    have hval (a : ℕ) : Continuous fun z : E ↦ z.val.1.val a := (continuous_apply a).comp
      (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
    have hc (a : ℕ) : IsOpen {z : E | Change z.val.1.val a} :=
      isOpen_ne_fun (hval a) (hval (a + 1))
    simp only [V, ofPred_exists]
    refine isOpen_iUnion fun a ↦ isOpen_iUnion fun b ↦ ?_
    simp only [ofPred_and]
    exact isOpen_const.inter (isOpen_const.inter (isOpen_const.inter ((hc a).inter (hc b))))
  have hVm (n : ℕ) : Monotone (V n) := fun j k h z ⟨a, b, h1, h2, h3, h4⟩ ↦
    ⟨a, b, h1, h2, h3.trans_le h, h4⟩
  obtain ⟨F, -, hF⟩ := ((hprod X Y hX hY).closed_subspace hE).out
  obtain ⟨h1, h2⟩ := hF (fun n ↦ range (V n)) fun n ↦ by
    refine ⟨range_nonempty _, by rintro _ ⟨k, rfl⟩; exact hVo n k, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨z, rfl⟩
    obtain ⟨c, hc⟩ := hEx z
    have hch := exists_change (s := x c)
      (fun n ↦ by
        obtain ⟨m, hm, h⟩ := hx c true ⟨c, self_mem_Iic⟩ n
        exact ⟨m, hm, h m le_rfl (le_max_left _ _)⟩)
      (fun n ↦ by
        obtain ⟨m, hm, h⟩ := hx c false ⟨c, self_mem_Iic⟩ n
        exact ⟨m, hm, h m le_rfl (le_max_left _ _)⟩)
    obtain ⟨a, ha, hac⟩ := hch n
    obtain ⟨b, hb, hbc⟩ := hch (a + 1)
    exact ⟨_, ⟨b + 1, rfl⟩, singleton_subset_iff.mpr
      ⟨a, b, ha, hb, Nat.lt_succ_self b, hc ▸ hac, hc ▸ hbc⟩⟩
  have hbd (n : ℕ) : ∃ k, ∀ u ∈ F (fun n ↦ range (V n)) n, u ⊆ V n k := by
    choose! k hk using (h1 n).1
    obtain ⟨N, hN⟩ := ((h1 n).2.image k).bddAbove
    exact ⟨N, fun u hu ↦ hk hu ▸ hVm n (hN (mem_image_of_mem k hu))⟩
  choose g hg using hbd
  obtain ⟨a, ha⟩ := hD fun n ↦ g n + 1
  let z : E := ⟨(⟨x a, Or.inl ⟨a, rfl⟩⟩, ⟨y a, Or.inl ⟨a, rfl⟩⟩), fun n ↦ rfl⟩
  obtain ⟨u, hu, hz⟩ := h2 {z} ⟨z, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  obtain ⟨i, j, h3, h4, h5, h6, h7⟩ := hg n u hn (hz rfl)
  have h8 := hslow a n i j h3 h4 h6 h7
  have h9 := ha n
  omega

end TopologyByExample.ScaleSets
