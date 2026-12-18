/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin008

/-!
# `TopologyByExample.Spaces.SparseTwin034`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.GolombSpace
section _Consolidated_001

/-!
# The Golomb space

The *Golomb space* (the relatively prime integer topology) is the set of positive integers with
the topology whose basic open sets are the progressions `{y | y ≡ b [MOD a]}` with `a` positive
and coprime to `b`. It is `TopologyByExample.ArithProgSpace` for the moduli `golombModuli`, all
positive integers; so it is countable, second countable, Hausdorff, preconnected and not Urysohn,
and has no isolated point (`TopologyByExample.Spaces.ArithmeticProgression`).

## Main statements

* `TopologyByExample.GolombSpace.isRegularOpen_prog`: a basic progression whose modulus is not
  `2` modulo `4` is regular open.
* `TopologyByExample.GolombSpace.instSemiregularSpace`: the space is semiregular.
* `TopologyByExample.GolombSpace.subsingleton_of_isPreconnected`: a preconnected set of odd
  numbers has at most one point.
* `TopologyByExample.GolombSpace.not_locallyConnectedSpace`: the space is not locally connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The moduli of the Golomb space: all positive integers. -/
def golombModuli : ModulusSet where
  Mem a := 0 < a
  pos h := h
  one_mem := one_pos
  lcm_mem ha hb := Nat.lcm_pos ha hb
  prime_mem hp := hp.pos

/-- The Golomb space: the positive integers, with the progressions `{y | y ≡ b [MOD a]}`, `a`
positive and coprime to `b`, as a base. -/
abbrev GolombSpace : Type := ArithProgSpace golombModuli

namespace GolombSpace

open ArithProgSpace

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : GolombSpace) {x : GolombSpace}
    (hx : a ∣ x.val) : x ∈ closure (prog a b) :=
  ArithProgSpace.mem_closure_prog_of_dvd ha b hx

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set GolombSpace) (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty :=
  ArithProgSpace.closure_inter_closure_nonempty U V hU hV hU' hV'

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space GolombSpace := ArithProgSpace.not_t25Space

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint GolombSpace :=
  ArithProgSpace.not_hasIsolatedPoint

/-! ### Semiregularity -/

/-- If a prime `p` divides both `a` and `x`, then `a` has a divisor `q ≥ 3` coprime to every
number coprime to `x`, provided `a` is not `2` modulo `4`: namely `p` if `p` is odd, and `4` if
`p = 2`. -/
theorem exists_dvd_of_prime_dvd {a x p : ℕ} (h4 : a % 4 ≠ 2) (hp : p.Prime) (hpa : p ∣ a)
    (hpx : p ∣ x) : ∃ q, 3 ≤ q ∧ q ∣ a ∧ ∀ c, Nat.Coprime c x → Nat.Coprime c q := by
  have hcp : ∀ c, Nat.Coprime c x → Nat.Coprime c p := fun c hc ↦
    Nat.Coprime.coprime_dvd_right hpx hc
  by_cases h2 : p = 2
  · subst h2
    refine ⟨4, le_refl _ |>.trans' (by norm_num), ?_, fun c hc ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hpa
      have : k % 2 = 0 := by omega
      obtain ⟨j, rfl⟩ := Nat.dvd_of_mod_eq_zero this
      exact ⟨j, by ring⟩
    · simpa using (hcp c hc).pow_right 2
  · exact ⟨p, by have := hp.two_le; omega, hpa, hcp⟩

/-- A basic progression whose modulus `a` is not `2` modulo `4` is regular open. -/
theorem isRegularOpen_prog {a : ℕ} (ha : 0 < a) {b : GolombSpace} (hb : Nat.Coprime a b.val)
    (h4 : a % 4 ≠ 2) : IsRegularOpen (prog a b) := by
  have hopen : IsOpen (prog a b) := isOpen_prog (M := golombModuli) ha hb
  refine (interior_maximal subset_closure hopen).antisymm' fun x hx ↦ ?_
  obtain ⟨c, ⟨hc, hcx⟩, hcs⟩ := (hasBasis_nhds x).mem_iff.1 (mem_interior_iff_mem_nhds.1 hx)
  -- First, `x` is coprime to `a`.
  have hax : Nat.Coprime a x.val := by
    by_contra hnot
    obtain ⟨p, hp, hpa, hpx⟩ := Nat.Prime.not_coprime_iff_dvd.1 hnot
    obtain ⟨q, hq3, hqa, hq⟩ := exists_dvd_of_prime_dvd h4 hp hpa hpx
    have hcq := hq c hcx
    -- A residue modulo `q` coprime to `q` and different from that of `b`.
    obtain ⟨r, hrq, hrb⟩ : ∃ r, Nat.Coprime q r ∧ ¬r ≡ b.val [MOD q] := by
      by_cases h1 : 1 ≡ b.val [MOD q]
      · refine ⟨q - 1, ?_, fun h ↦ ?_⟩
        · exact (Nat.coprime_self_sub_right (by omega)).2 (Nat.coprime_one_right _)
        · have h' := h.trans h1.symm
          rw [Nat.ModEq, Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h'
          omega
      · exact ⟨1, Nat.coprime_one_right _, h1⟩
    obtain ⟨z, hz, hzc, hzq⟩ := exists_pos_modEq_modEq (u := x.val) (v := r) hc
      (by omega : 0 < q) (by rw [hcq.gcd_eq_one]; exact Nat.modEq_one)
    have hzcl : mk z hz ∈ closure (prog a b) := hcs hzc
    have hqz : Nat.Coprime q z := (coprime_iff_of_modEq hzq).2 hrq
    obtain ⟨w, hwq, hwa⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).1 hzcl q
      ⟨(by omega : 0 < q), hqz⟩
    exact hrb ((Nat.ModEq.symm hzq).trans (hwq.symm.trans (hwa.of_dvd hqa)))
  -- Then the neighbourhood `prog a x` meets `prog a b`, so `x ≡ b [MOD a]`.
  obtain ⟨w, hwx, hwb⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).1
    (interior_subset hx) a ⟨ha, hax⟩
  exact (Nat.ModEq.symm hwx).trans hwb

/-- The Golomb space is semiregular: every basic progression contains one with the same point
whose modulus is not `2` modulo `4`, and such progressions are regular open. -/
instance instSemiregularSpace : SemiregularSpace GolombSpace := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_
  intro x u hxu hu
  obtain ⟨a, ⟨ha, hax⟩, hau⟩ := (hasBasis_nhds x).mem_iff.1 (hu.mem_nhds hxu)
  by_cases h4 : a % 4 = 2
  · have h2a : 2 ∣ a := by omega
    have h2x : Nat.Coprime 2 x.val := Nat.Coprime.coprime_dvd_left h2a hax
    have ha' : 0 < 2 * a := by have : 0 < a := ha; omega
    exact ⟨prog (2 * a) x, isRegularOpen_prog ha' (Nat.Coprime.mul_left h2x hax) (by omega),
      mem_prog_self _ _, (prog_subset_prog (dvd_mul_left a 2) x).trans hau⟩
  · exact ⟨prog a x, isRegularOpen_prog ha hax h4, mem_prog_self _ _, hau⟩

/-! ### Local connectedness -/

/-- The point `1`. -/
def one : GolombSpace := mk 1 one_pos

/-- The odd numbers, the basic progression `{y | y ≡ 1 [MOD 2]}`. -/
def odds : Set GolombSpace := prog 2 one

theorem mem_odds {y : GolombSpace} : y ∈ odds ↔ y.val % 2 = 1 := by
  simp [odds, one, Nat.ModEq]

theorem isOpen_odds : IsOpen odds :=
  isOpen_prog (M := golombModuli) two_pos (Nat.coprime_one_right _)

/-- An odd number is coprime to every power of `2`. -/
theorem coprime_two_pow_of_mem_odds {y : GolombSpace} (hy : y ∈ odds) (k : ℕ) :
    Nat.Coprime (2 ^ k) y.val :=
  Nat.Coprime.pow_left k ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 (by
    rw [mem_odds] at hy; omega))

/-- A preconnected set of odd numbers containing `x` lies in each residue class of `x` modulo a
power of `2`. -/
theorem subset_prog_two_pow {s : Set GolombSpace} (hs : IsPreconnected s) (hso : s ⊆ odds)
    {x : GolombSpace} (hx : x ∈ s) (k : ℕ) : s ⊆ prog (2 ^ k) x := by
  have hxo := hso hx
  refine hs.subset_left_of_subset_union (v := odds \ prog (2 ^ k) x)
    (isOpen_prog (M := golombModuli) (Nat.two_pow_pos k) (coprime_two_pow_of_mem_odds hxo k)) ?_
    disjoint_sdiff_right ?_ ⟨x, hx, mem_prog_self _ _⟩
  · intro y ⟨hyo, hyx⟩
    refine ⟨2 ^ (k + 1), Nat.two_pow_pos _, coprime_two_pow_of_mem_odds hyo _, fun z hz ↦ ⟨?_, ?_⟩⟩
    · have hz2 : z.val ≡ y.val [MOD 2] := hz.of_dvd (dvd_pow_self 2 (by omega))
      rw [mem_odds] at hyo ⊢
      rw [Nat.ModEq] at hz2
      omega
    · exact fun hzx ↦ hyx ((hz.of_dvd (pow_dvd_pow 2 (Nat.le_succ k))).symm.trans hzx)
  · intro y hy
    by_cases hyx : y ∈ prog (2 ^ k) x
    · exact Or.inl hyx
    · exact Or.inr ⟨hso hy, hyx⟩

/-- A preconnected set of odd numbers has at most one point: two odd numbers in it are congruent
modulo every power of `2`. -/
theorem subsingleton_of_isPreconnected {s : Set GolombSpace} (hs : IsPreconnected s)
    (hso : s ⊆ odds) : s.Subsingleton := by
  intro x hx y hy
  rw [← val_inj]
  have h := subset_prog_two_pow hs hso hx (x.val + y.val) hy
  rw [mem_prog, Nat.ModEq] at h
  have hx' : x.val < 2 ^ (x.val + y.val) :=
    (Nat.lt_two_pow_self).trans_le (Nat.pow_le_pow_right two_pos (by omega))
  have hy' : y.val < 2 ^ (x.val + y.val) :=
    (Nat.lt_two_pow_self).trans_le (Nat.pow_le_pow_right two_pos (by omega))
  rw [Nat.mod_eq_of_lt hx', Nat.mod_eq_of_lt hy'] at h
  exact h.symm

/-- The Golomb space is not locally connected: the open set of odd numbers contains no connected
open neighbourhood of `1`, since such a neighbourhood would have at least two points. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace GolombSpace := by
  intro h
  obtain ⟨V, hVo, hV, h1V, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h) one odds
      (isOpen_odds.mem_nhds (mem_prog_self _ _))
  obtain ⟨a, ⟨ha, -⟩, haV⟩ := (hasBasis_nhds one).mem_iff.1 (hV.mem_nhds h1V)
  obtain ⟨y, hy, hy1⟩ := exists_ne_mem_prog (M := golombModuli) ha one
  exact hy1 (subsingleton_of_isPreconnected hVc.isPreconnected hVo (haV hy) h1V)

end GolombSpace

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.KirchSpace
section _Consolidated_002

/-!
# The Kirch space

The *Kirch space* (the prime integer topology) is the set of positive integers with the topology
generated by the progressions `{y | y ≡ b [MOD p]}` with `p` prime not dividing `b`. Its basic open
sets are the progressions `{y | y ≡ b [MOD a]}` with `a` squarefree and coprime to `b`. It is
`TopologyByExample.ArithProgSpace` for the moduli `kirchModuli`, the squarefree positive integers;
so it is countable, second countable, Hausdorff, preconnected and not Urysohn, and has no isolated
point (`TopologyByExample.Spaces.ArithmeticProgression`).

## Main statements

* `TopologyByExample.KirchSpace.topology_eq_generateFrom`: the topology is generated by the
  progressions modulo primes.
* `TopologyByExample.KirchSpace.isPreconnected_prog`: every progression with a squarefree
  modulus, in particular every basic one, is preconnected (Kirch's theorem).
* `TopologyByExample.KirchSpace.instLocallyConnectedSpace`: the space is locally connected.
* `TopologyByExample.KirchSpace.not_semiregularSpace`: the space is not semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The least common multiple of two squarefree numbers is squarefree. -/
theorem squarefree_lcm {a b : ℕ} (ha : Squarefree a) (hb : Squarefree b) :
    Squarefree (Nat.lcm a b) := by
  rw [Nat.squarefree_iff_factorization_le_one (Nat.lcm_ne_zero ha.ne_zero hb.ne_zero),
    Nat.factorization_lcm ha.ne_zero hb.ne_zero]
  intro p
  simp only [Finsupp.sup_apply, sup_le_iff]
  exact ⟨(Nat.squarefree_iff_factorization_le_one ha.ne_zero).1 ha p,
    (Nat.squarefree_iff_factorization_le_one hb.ne_zero).1 hb p⟩

/-- For squarefree `m`, the part `m / gcd m a` of `m` is coprime to `a`. -/
theorem coprime_div_gcd_of_squarefree {m : ℕ} (hm : Squarefree m) (a : ℕ) :
    Nat.Coprime (m / Nat.gcd m a) a := by
  refine Nat.coprime_of_dvd fun p hp hpc hpa ↦ ?_
  have hg : Nat.gcd m a ∣ m := Nat.gcd_dvd_left m a
  have hpm : p ∣ m := hpc.trans (Nat.div_dvd_of_dvd hg)
  have hpg : p ∣ Nat.gcd m a := Nat.dvd_gcd hpm hpa
  have : p * p ∣ m := by
    have h := Nat.mul_dvd_mul hpg hpc
    rwa [Nat.mul_div_cancel' hg] at h
  exact (Nat.squarefree_iff_prime_squarefree.1 hm p hp) this

/-- The moduli of the Kirch space: the squarefree positive integers. -/
def kirchModuli : ModulusSet where
  Mem := Squarefree
  pos h := Nat.pos_of_ne_zero h.ne_zero
  one_mem := squarefree_one
  lcm_mem := squarefree_lcm
  prime_mem hp := hp.prime.squarefree

/-- The Kirch space: the positive integers, with the progressions `{y | y ≡ b [MOD a]}`, `a`
squarefree and coprime to `b`, as a base. -/
abbrev KirchSpace : Type := ArithProgSpace kirchModuli

namespace KirchSpace

open ArithProgSpace

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : KirchSpace) {x : KirchSpace}
    (hx : a ∣ x.val) : x ∈ closure (prog a b) :=
  ArithProgSpace.mem_closure_prog_of_dvd ha b hx

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set KirchSpace) (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty :=
  ArithProgSpace.closure_inter_closure_nonempty U V hU hV hU' hV'

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space KirchSpace := ArithProgSpace.not_t25Space

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint KirchSpace :=
  ArithProgSpace.not_hasIsolatedPoint

/-! ### The prime subbasis -/

/-- For squarefree `a`, two numbers are congruent modulo `a` if and only if they are congruent
modulo every prime factor of `a`. -/
theorem modEq_iff_forall_primeFactors {a y x : ℕ} (ha : Squarefree a) :
    y ≡ x [MOD a] ↔ ∀ p ∈ a.primeFactors, y ≡ x [MOD p] := by
  refine ⟨fun h p hp ↦ h.of_dvd (Nat.dvd_of_mem_primeFactors hp), fun h ↦ ?_⟩
  simp only [Nat.modEq_iff_dvd] at h ⊢
  have hprod : ((∏ p ∈ a.primeFactors, p : ℕ) : ℤ) ∣ (x : ℤ) - y := by
    push_cast
    refine Finset.prod_dvd_of_coprime (fun p hp q hq hpq ↦ ?_) h
    exact Nat.isCoprime_iff_coprime.2 ((Nat.coprime_primes (Nat.prime_of_mem_primeFactors hp)
      (Nat.prime_of_mem_primeFactors hq)).2 hpq)
  rwa [Nat.prod_primeFactors_of_squarefree ha] at hprod

/-- A basic progression is the intersection of the progressions modulo the prime factors of its
modulus. -/
theorem prog_eq_biInter {a : ℕ} (ha : Squarefree a) (x : KirchSpace) :
    prog a x = ⋂ p ∈ a.primeFactors, prog p x := by
  ext y
  simp only [mem_prog, mem_iInter]
  exact modEq_iff_forall_primeFactors ha

/-- The topology of the Kirch space is generated by the progressions `prog p b` with `p` a prime
not dividing `b`. -/
theorem topology_eq_generateFrom :
    (inferInstance : TopologicalSpace KirchSpace) =
      generateFrom {s | ∃ p, ∃ b : KirchSpace, p.Prime ∧ ¬p ∣ b.val ∧ s = prog p b} := by
  refine le_antisymm (le_generateFrom ?_) ?_
  · rintro _ ⟨p, b, hp, hpb, rfl⟩
    exact isOpen_prog (M := kirchModuli) hp.prime.squarefree
      ((Nat.Prime.coprime_iff_not_dvd hp).2 hpb)
  · rw [TopologicalSpace.le_def]
    intro U hU
    obtain hU : ∀ x ∈ U, ∃ a, Squarefree a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U := hU
    let _ : TopologicalSpace KirchSpace :=
      generateFrom {s | ∃ p, ∃ b : KirchSpace, p.Prime ∧ ¬p ∣ b.val ∧ s = prog p b}
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    obtain ⟨a, ha, hax, haU⟩ := hU x hx
    refine ⟨prog a x, haU, ?_, mem_prog_self _ _⟩
    rw [prog_eq_biInter ha]
    refine isOpen_biInter_finset fun p hp ↦ isOpen_generateFrom_of_mem
      ⟨p, x, Nat.prime_of_mem_primeFactors hp, ?_, rfl⟩
    exact (Nat.Prime.coprime_iff_not_dvd (Nat.prime_of_mem_primeFactors hp)).1
      (hax.coprime_dvd_left (Nat.dvd_of_mem_primeFactors hp))

/-! ### Local connectedness -/

/-- The key step of Kirch's theorem. Let `s'` be a point of the progression `prog a b` with a
neighbourhood `prog n s' ⊆ v`, and let `r` be a point of `prog a b` lying in an open set `u` and
divisible by `n / gcd n a`. Then `prog a b` meets `u ∩ v`. -/
theorem prog_inter_nonempty {a : ℕ} (ha : Squarefree a) {b : KirchSpace} {u v : Set KirchSpace}
    (hu : IsOpen u) {s' r : KirchSpace} {n : ℕ} (hn : Squarefree n) (hs' : s' ∈ prog a b)
    (hnv : prog n s' ⊆ v) (hr : r ∈ prog a b) (hru : r ∈ u) (hdr : n / Nat.gcd n a ∣ r.val) :
    (prog a b ∩ (u ∩ v)).Nonempty := by
  obtain ⟨k, hk, hkr, hku⟩ := hu r hru
  set d := n / Nat.gcd n a
  have hlcm : Nat.lcm a n = a * d := by
    rw [Nat.lcm, Nat.mul_div_assoc a (Nat.gcd_dvd_right a n), Nat.gcd_comm]
  have hdk : Nat.Coprime d k := (Nat.Coprime.coprime_dvd_right hdr hkr).symm
  have hgcd : Nat.gcd (Nat.lcm a n) k = Nat.gcd a k := by
    rw [hlcm]
    exact Nat.Coprime.gcd_mul_right_cancel a hdk
  have hpos : 0 < Nat.lcm a n := Nat.lcm_pos (kirchModuli.pos ha) (kirchModuli.pos hn)
  obtain ⟨z, hz, hzl, hzk⟩ := exists_pos_modEq_modEq (u := s'.val) (v := r.val) hpos
    (kirchModuli.pos hk) (by
      rw [hgcd]
      exact (hs'.trans hr.symm).of_dvd (Nat.gcd_dvd_left a k))
  have hza : z ≡ s'.val [MOD a] := hzl.of_dvd (Nat.dvd_lcm_left a n)
  have hzn : z ≡ s'.val [MOD n] := hzl.of_dvd (Nat.dvd_lcm_right a n)
  exact ⟨mk z hz, hza.trans hs', hku hzk, hnv hzn⟩

/-- **Kirch's theorem.** Every progression `prog a b` with `a` squarefree is preconnected; in
particular every basic progression of the Kirch space is preconnected. -/
theorem isPreconnected_prog {a : ℕ} (ha : Squarefree a) (b : KirchSpace) :
    IsPreconnected (prog a b) := by
  intro u v hu hv hsub ⟨t, hts, htu⟩ ⟨s', hss, hsv⟩
  obtain ⟨m, hm, -, hmu⟩ := hu t htu
  obtain ⟨n, hn, -, hnv⟩ := hv s' hsv
  set c := m / Nat.gcd m a
  set d := n / Nat.gcd n a
  have hca : Nat.Coprime (c * d) a :=
    Nat.Coprime.mul_left (coprime_div_gcd_of_squarefree hm a) (coprime_div_gcd_of_squarefree hn a)
  have hcpos : 0 < c :=
    Nat.div_pos (Nat.gcd_le_left a (kirchModuli.pos hm)) (Nat.gcd_pos_of_pos_left a
      (kirchModuli.pos hm))
  have hdpos : 0 < d :=
    Nat.div_pos (Nat.gcd_le_left a (kirchModuli.pos hn)) (Nat.gcd_pos_of_pos_left a
      (kirchModuli.pos hn))
  obtain ⟨r, hr, hrcd, hra⟩ := exists_pos_modEq_modEq (u := 0) (v := b.val)
    (Nat.mul_pos hcpos hdpos) (kirchModuli.pos ha) (by rw [hca.gcd_eq_one]; exact Nat.modEq_one)
  have hcd : c * d ∣ r := (Nat.modEq_zero_iff_dvd.1 hrcd)
  set R : KirchSpace := mk r hr
  have hR : R ∈ prog a b := hra
  rcases hsub hR with hRu | hRv
  · exact prog_inter_nonempty ha hu hn hss hnv hR hRu ((dvd_mul_left d c).trans hcd)
  · obtain ⟨w, hw, hwv, hwu⟩ :=
      prog_inter_nonempty ha hv hm hts hmu hR hRv ((dvd_mul_right c d).trans hcd)
    exact ⟨w, hw, hwu, hwv⟩

/-- The Kirch space is locally connected: its basic progressions are connected. -/
instance instLocallyConnectedSpace : LocallyConnectedSpace KirchSpace :=
  locallyConnectedSpace_of_connected_bases (fun x a ↦ prog a x)
    (fun x a ↦ Squarefree a ∧ Nat.Coprime a x.val) hasBasis_nhds
    fun x _ h ↦ isPreconnected_prog h.1 x

/-! ### Semiregularity -/

/-- The point `1`. -/
def one : KirchSpace := mk 1 one_pos

/-- If `t` is odd, every point of `prog t 1` lies in the closure of `prog (2 * t) 1`. -/
theorem prog_subset_closure_prog_two_mul {t : ℕ} (ht : 0 < t) (hodd : Nat.Coprime t 2) :
    prog t one ⊆ closure (prog (2 * t) one) := by
  intro y hy
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds y)).2 fun k ⟨hk, hky⟩ ↦ ?_
  have hcompat : y.val ≡ 1 [MOD Nat.gcd k (2 * t)] := by
    by_cases hy2 : y.val % 2 = 1
    · have h2t : y.val ≡ 1 [MOD 2 * t] :=
        (Nat.modEq_and_modEq_iff_modEq_mul hodd.symm).1 ⟨hy2, hy⟩
      exact h2t.of_dvd (Nat.gcd_dvd_right _ _)
    · have hk2 : Nat.Coprime k 2 :=
        (Nat.Coprime.coprime_dvd_right (Nat.dvd_of_mod_eq_zero (by omega)) hky)
      rw [Nat.Coprime.gcd_mul_left_cancel_right t hk2.symm]
      exact hy.of_dvd (Nat.gcd_dvd_right _ _)
  obtain ⟨z, hz, hzk, hzt⟩ := exists_pos_modEq_modEq (u := y.val) (v := 1) (kirchModuli.pos hk)
    (by omega) hcompat
  exact ⟨mk z hz, hzk, hzt⟩

/-- The Kirch space is not semiregular: no regular open set `V` satisfies
`1 ∈ V ⊆ prog 2 1`. Such a `V` contains some `prog (2 * t) 1` with `t` odd, so the interior of
its closure contains the open set `prog t 1`, which has an even point `1 + t`. -/
theorem not_semiregularSpace : ¬SemiregularSpace KirchSpace := by
  intro h
  rw [semiregularSpace_iff_isRegularOpen] at h
  obtain ⟨V, hV, h1V, hV2⟩ := h.exists_subset_of_mem_open (mem_prog_self 2 one)
    (isOpen_prog (M := kirchModuli) (Nat.prime_two.prime.squarefree) (Nat.coprime_one_right _))
  obtain ⟨s, ⟨hs, -⟩, hsV⟩ := (hasBasis_nhds one).mem_iff.1 (hV.isOpen.mem_nhds h1V)
  set t := s / Nat.gcd s 2
  have hodd : Nat.Coprime t 2 := coprime_div_gcd_of_squarefree hs 2
  have htpos : 0 < t := Nat.div_pos (Nat.gcd_le_left 2 (kirchModuli.pos hs))
    (Nat.gcd_pos_of_pos_left 2 (kirchModuli.pos hs))
  have hst : s ∣ 2 * t := by
    have h' : s = Nat.gcd s 2 * t := (Nat.mul_div_cancel' (Nat.gcd_dvd_left s 2)).symm
    rw [h']
    exact Nat.mul_dvd_mul_right (Nat.gcd_dvd_right s 2) t
  have htsq : Squarefree t := hs.squarefree_of_dvd (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left s 2))
  have hsub : prog t one ⊆ V := by
    rw [← isRegularOpen_iff.1 hV]
    refine interior_maximal ?_ (isOpen_prog (M := kirchModuli) htsq (Nat.coprime_one_right _))
    exact (prog_subset_closure_prog_two_mul htpos hodd).trans
      (closure_mono ((prog_subset_prog hst one).trans hsV))
  have hmem : (mk (1 + t) (by omega) : KirchSpace) ∈ prog t one := by
    simp [one, Nat.ModEq]
  have h2 := hV2 (hsub hmem)
  have ht2 : t % 2 = 1 := Nat.odd_iff.1 (Nat.coprime_two_right.1 hodd)
  simp [one, Nat.ModEq] at h2
  omega

end KirchSpace

end TopologyByExample

end
end _Consolidated_002
