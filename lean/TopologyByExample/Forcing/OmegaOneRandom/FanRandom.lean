/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Fans
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.OmegaOneRandom.FanName
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Sets
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.RandomSouslin.Destroy
import TopologyByExample.Forcing.RandomSouslin.Points
import Mathlib.Algebra.Order.Field.GeomSum

/-!
# Random reals and partitions into closed sets

Let the conditions of a ccc poset in a countable transitive model `M` be represented by sets of
positive measure. If `M` has no fan for a family of closed sets, then the generic extensions of `M`
have no fan. In particular, if every positive tree of `M` meets a covering line, then the family
is still a partition of the Cantor space after adding any number of random reals.

For let the condition `p` force that `F` is a fan. In `M` we form the set `T` of the pairs of a
level `j` and a finite list `c` such that, with probability at least `1 - 2 ^ (-j)` below `p`, the
list `c` contains a list of level `j` of the fan `F`. This is a fan. For let `b` be a member of the
family. Some list of level `j` of `F` avoids `b`, and finitely many values of this list have
together probability at least `1 - 2 ^ (-j)`. Their union avoids `b`. Consider two choices of a
list from `T` for each level `j` with `3 ≤ j < n`. With positive probability all these lists contain
lists from `F`, since the sum of `2 ^ (-j)` for `j ≥ 3` is a quarter. So some string extends a
member of each list.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory PartitionTight PartitionForcing Encodable

namespace MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-! ### Approximation by finitely many conditions -/

/-- If finitely many conditions which belong to a regular set, or are incompatible with `p`, cover
almost everything, then a condition in the set almost fills `p`. -/
private theorem exists_large {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {p : ZFSet.{u}}
    (hp : p ∈ P.P) {ε : ℝ} (hε : 0 < ε) (hεp : ε < m.μ.real (m.c p)) {Q : Finset ZFSet.{u}}
    (hQ : ∀ q ∈ Q, q ∈ P.P ∧ (S q ∨ ¬ P.Compat q p)) (hQε : m.μ.real (⋃ q ∈ Q, m.c q)ᶜ < ε) :
    ∃ r, P.Le r p ∧ S r ∧ m.μ.real (m.c p) - 2 * ε ≤ m.μ.real (m.c r) := by
  classical
  have h1 : m.μ.real (m.c p \ m.event S) < ε := by
    have hn : m.μ.real (⋃ q ∈ Q.filter fun q ↦ ¬ P.Compat q p, m.c q ∩ m.c p) = 0 := by
      refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
        (Finset.sum_nonpos fun q hq ↦ ?_)) measureReal_nonneg
      obtain ⟨hq, hqp⟩ := Finset.mem_filter.mp hq
      exact (m.null_of_not_compat (hQ q hq).1 hp hqp).le
    calc _ ≤ m.μ.real ((⋃ q ∈ Q, m.c q)ᶜ ∪
          ⋃ q ∈ Q.filter fun q ↦ ¬ P.Compat q p, m.c q ∩ m.c p) := by
          refine measureReal_mono (fun x ⟨hx, hxS⟩ ↦ ?_) (measure_ne_top _ _)
          by_cases hxQ : x ∈ ⋃ q ∈ Q, m.c q
          · obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hxQ
            refine .inr (Set.mem_iUnion₂.mpr ⟨q, Finset.mem_filter.mpr ⟨hq, ?_⟩, hxq, hx⟩)
            exact (hQ q hq).2.resolve_left fun h ↦ hxS (m.subset_event (hQ q hq).1 h hxq)
          · exact .inl hxQ
      _ ≤ _ := measureReal_union_le _ _
      _ < _ := by rwa [hn, add_zero]
  have h2 := measureReal_inter_add_sdiff (μ := m.μ) (s := m.c p) (m.measurableSet_event S)
  obtain ⟨r, hrp, hr, h3⟩ := m.exists_approx hS hp (by linarith) hε
  have h4 : m.μ.real (m.c p ∩ m.event S) ≤
      m.μ.real ((m.c p ∩ m.event S) \ m.c r) + m.μ.real (m.c r) :=
    (measureReal_mono (fun x hx ↦ by
      by_cases h : x ∈ m.c r
      · exact .inr h
      · exact .inl ⟨hx, h⟩) (measure_ne_top _ _)).trans (measureReal_union_le _ _)
  exact ⟨r, hrp, hr, by linarith⟩

/-! ### The fan in the ground model -/

/-- The condition `q` is below a condition which puts a list contained in the list `x`, of the same
level, into the fan. -/
private def Puts (P : ForcingPoset M.carrier) (E R x q : ZFSet.{u}) : Prop :=
  ∃ y ∈ ZFSet.omega, ZFSet.pair x y ∈ R ∧ ∃ a ∈ P.P, ZFSet.pair y a ∈ E ∧ ZFSet.pair q a ∈ P.le

/-- The property of the preceding definition is dense below `r`. -/
private def Sure (P : ForcingPoset M.carrier) (E R x r : ZFSet.{u}) : Prop :=
  r ∈ P.P ∧ ∀ q ∈ P.P, ZFSet.pair q r ∈ P.le → ∃ q' ∈ P.P, ZFSet.pair q' q ∈ P.le ∧ Puts P E R x q'

/-- The comparison of measures. -/
private def Cmp (p r a b : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ r ∈ P.P ∧ ∃ i j : ℕ, a = zfNat i ∧ b = zfNat j ∧
    (i : ℝ) * m.μ.real (m.c p) ≤ (1 : ℕ) * j * m.μ.real (m.c r)

/-- The list `x` contains a list of the fan with large probability. -/
private def Likely (E R A B p x : ZFSet.{u}) : Prop :=
  ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧ (∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ZFSet.pair x a ∈ A ∧
    ZFSet.pair x b ∈ B ∧ m.Cmp p r a b) ∧ Sure P E R x r

private theorem definable_puts {E R : ZFSet.{u}} (hE : E ∈ M.carrier) (hR : R ∈ M.carrier) :
    Definable2 M.carrier (Puts P E R) := by
  have h1 := P.P_mem
  have h2 := P.le_mem
  unfold Puts
  zfdef

private theorem definable_sure {E R : ZFSet.{u}} (hE : E ∈ M.carrier) (hR : R ∈ M.carrier) :
    Definable2 M.carrier (Sure P E R) := by
  have h1 := P.P_mem
  have h2 := P.le_mem
  have h3 := definable_puts (P := P) hE hR
  unfold Sure
  zfdef [h3]

private theorem definable_likely {E R A B p : ZFSet.{u}} (hE : E ∈ M.carrier) (hR : R ∈ M.carrier)
    (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) (hp : p ∈ P.P) :
    Definable1 M.carrier (m.Likely E R A B p) := by
  have h1 := P.P_mem
  have h2 := P.le_mem
  have h3 := definable_sure (P := P) hE hR
  have hpM := trans h1 hp
  have h4 : Definable3 M.carrier (m.Cmp p) :=
    ((m.compare 1).spec hpM).of_iff fun _ _ ↦ Iff.rfl
  unfold Likely
  zfdef [h3, h4]

private theorem isRegularSet_sure {E R x : ZFSet.{u}} (hE : E ∈ M.carrier) (hR : R ∈ M.carrier)
    (hx : x ∈ M.carrier) : IsRegularSet P (Sure P E R x) where
  definable := by
    have h := definable_sure (P := P) hE hR
    zfdef [h]
  down p q hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (ForcingPoset.Le.trans hrq hqp)⟩
  up p hp h := ⟨hp, fun q hq hqp ↦ by
    obtain ⟨r, hrq, hr⟩ := h q hqp
    obtain ⟨s, hs, hsr, h⟩ := hr.2 r hr.1 (P.le_refl r hr.1)
    exact ⟨s, hs, ForcingPoset.Le.trans hsr hrq, h⟩⟩

private theorem Puts.down {E R x q r : ZFSet.{u}} (h : Puts P E R x q) (hr : P.Le r q) :
    Puts P E R x r :=
  let ⟨y, hy, hxy, a, ha, hya, hqa⟩ := h
  ⟨y, hy, hxy, a, ha, hya, ForcingPoset.Le.trans hr hqa⟩

private theorem Puts.sure {E R x q : ZFSet.{u}} (h : Puts P E R x q) (hq : q ∈ P.P) :
    Sure P E R x q :=
  ⟨hq, fun r hr hrq ↦ ⟨r, hr, P.le_refl r hr, h.down hrq⟩⟩

private theorem primrec_two_pow : Primrec fun n : ℕ ↦ 2 ^ n := by
  have h : Primrec (fun n : ℕ ↦ Nat.rec (motive := fun _ ↦ ℕ) 1 (fun _ x ↦ x + x) n) :=
    Primrec.nat_rec₁ 1 (Primrec.nat_add.comp Primrec.snd Primrec.snd)
  refine h.of_eq fun n ↦ ?_
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ, mul_two, ← ih]

/-- The pairs of codes of a level and a list, and of a part of the list at the same level. -/
private def partRel : ZFSet.{u} :=
  nodeRel fun x y ↦ ∃ j c d : ℕ, encode x = Nat.pair j c ∧ encode y = Nat.pair j d ∧ lst d ⊆ lst c

/-- The pairs of a code of level `j` and the number `2 ^ j - 1`. -/
private def predRel : ZFSet.{u} :=
  nodeRel fun x a ↦ ∃ j c : ℕ, encode x = Nat.pair j c ∧ encode a + 1 = 2 ^ j

/-- The pairs of a code of level `j` and the number `2 ^ j`. -/
private def powRel : ZFSet.{u} :=
  nodeRel fun x a ↦ ∃ j c : ℕ, encode x = Nat.pair j c ∧ encode a = 2 ^ j

/-- The meaning of the comparison of measures. -/
private theorem likely_iff {E p : ZFSet.{u}} (hp : p ∈ P.P) {j c : ℕ} :
    m.Likely E partRel predRel powRel p (zfNat (Nat.pair j c)) ↔
      ∃ r, P.Le r p ∧ Sure P E partRel (zfNat (Nat.pair j c)) r ∧
        (2 ^ j - 1) * m.μ.real (m.c p) ≤ 2 ^ j * m.μ.real (m.c r) := by
  obtain ⟨x, hx⟩ := exists_encode (Nat.pair j c)
  rw [← hx]
  constructor
  · rintro ⟨r, hr, hrp, ⟨a, ha, b, hb, hxa, hxb, -, -, i, k, rfl, rfl, hle⟩, h⟩
    refine ⟨r, hrp, h, ?_⟩
    obtain ⟨i, rfl⟩ := exists_encode i
    obtain ⟨k, rfl⟩ := exists_encode k
    obtain ⟨j₁, c₁, h1, hi⟩ := mem_nodeRel.mp hxa
    obtain ⟨j₂, c₂, h2, hk⟩ := mem_nodeRel.mp hxb
    obtain ⟨rfl, -⟩ := Nat.pair_eq_pair.mp (hx.symm.trans h1)
    obtain ⟨rfl, -⟩ := Nat.pair_eq_pair.mp (hx.symm.trans h2)
    have hi' : ((encode i : ℕ) : ℝ) = 2 ^ j - 1 := by
      rw [eq_sub_iff_add_eq]
      exact_mod_cast hi
    rw [hi', hk] at hle
    simpa using hle
  · rintro ⟨r, hrp, h, hle⟩
    obtain ⟨a, ha⟩ := exists_encode (2 ^ j - 1)
    obtain ⟨b, hb⟩ := exists_encode (2 ^ j)
    have h2 : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    refine ⟨r, h.1, hrp, ⟨nd a, nd_mem_omega a, nd b, nd_mem_omega b,
      mem_nodeRel.mpr ⟨j, c, hx, by omega⟩, mem_nodeRel.mpr ⟨j, c, hx, hb⟩, hp, h.1, _, _, rfl, rfl,
      ?_⟩, h⟩
    rw [ha, hb, Nat.cast_sub h2]
    simpa using hle

variable {C Ω : ZFSet.{u}}

/-- A generic filter with a condition of `Sure` puts a part of the list into the fan. -/
private theorem exists_part {E σ : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hR : partRel.{u} ∈ M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric P K)
    (hσ : ∀ n : ℕ, (∃ a ∈ P.P, ZFSet.pair (zfNat n) a ∈ E ∧ a ∈ K) → n ∈ nums (val K σ))
    {j c : ℕ} {r : ZFSet.{u}} (hr : r ∈ K) (h : Sure P E partRel (zfNat (Nat.pair j c)) r) :
    ∃ d, Nat.pair j d ∈ nums (val K σ) ∧ lst d ⊆ lst c := by
  have hxM : zfNat.{u} (Nat.pair j c) ∈ M.carrier := trans omega_mem (zfNat_mem_omega _)
  have hd := definable_puts (P := P) hE hR
  obtain ⟨q, hq, ⟨y, hy, hxy, a, ha, hya, hqa⟩, -⟩ := hK.meets_definable_denseBelow hr
    (Q := Puts P E partRel (zfNat (Nat.pair j c))) (by zfdef [hd]) h.2
  obtain ⟨x, hx⟩ := exists_encode (Nat.pair j c)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
  obtain ⟨y, rfl⟩ := exists_encode n
  rw [← hx] at hxy
  obtain ⟨j', c', d, h1, h2, h3⟩ := mem_nodeRel.mp hxy
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (hx.symm.trans h1)
  exact ⟨d, h2 ▸ hσ _ ⟨a, ha, hya, hK.upward hq ha hqa⟩, h3⟩

/-- Almost surely below `p`, up to a set of a quarter of the measure of `p`, the lists in a node
contain lists of the fan in the extension. -/
private theorem exists_small {E σ p : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hR : partRel.{u} ∈ M.carrier) (hp : p ∈ P.P)
    (hσ : ∀ K, IsGeneric P K → ∀ n : ℕ,
      (∃ a ∈ P.P, ZFSet.pair (zfNat n) a ∈ E ∧ a ∈ K) → n ∈ nums (val K σ)) {w : Node}
    (hw : Fits {n | m.Likely E partRel predRel powRel p (zfNat n)} w) :
    ∃ Z : Set m.X, m.μ.real Z ≤ m.μ.real (m.c p) / 4 ∧ ∀ x, IsGeneric P (m.pointFilter x) →
      x ∈ m.c p → x ∉ Z → ∃ v, Fits (nums (val (m.pointFilter x) σ)) v ∧
        ∀ t, Hits t v → Hits t w := by
  have hex (j : ℕ) : ∃ r, ∀ c, 3 ≤ j → w[j]? = some c → P.Le r p ∧
      Sure P E partRel (zfNat (Nat.pair j c)) r ∧
        (2 ^ j - 1) * m.μ.real (m.c p) ≤ 2 ^ j * m.μ.real (m.c r) := by
    by_cases h : ∃ c, 3 ≤ j ∧ w[j]? = some c
    · obtain ⟨c, hj, hc⟩ := h
      obtain ⟨r, hr⟩ := (m.likely_iff hp).mp (hw j c hj hc)
      exact ⟨r, fun c' _ hc' ↦ by obtain rfl := Option.some.inj (hc.symm.trans hc'); exact hr⟩
    · exact ⟨∅, fun c hj hc ↦ (h ⟨c, hj, hc⟩).elim⟩
  choose r hr using hex
  have h0 := m.pos p hp
  refine ⟨⋃ j ∈ Finset.Ico 3 w.length, m.c p \ m.c (r j), ?_, fun x hx hxp hxZ ↦ ?_⟩
  · refine (measureReal_biUnion_finset_le _ _).trans ?_
    calc _ ≤ ∑ j ∈ Finset.Ico 3 w.length, m.μ.real (m.c p) * (1 / 2 : ℝ) ^ j := by
          refine Finset.sum_le_sum fun j hj ↦ ?_
          obtain ⟨hj, hjl⟩ := Finset.mem_Ico.mp hj
          obtain ⟨h1, -, h2⟩ := hr j _ hj (List.getElem?_eq_getElem hjl)
          rw [measureReal_sdiff (m.mono _ _ h1) (m.meas _ h1.mem_left)]
          have h3 : (0 : ℝ) < 2 ^ j := by positivity
          rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ h3]
          linarith
      _ = m.μ.real (m.c p) * ∑ j ∈ Finset.Ico 3 w.length, (1 / 2 : ℝ) ^ j :=
          (Finset.mul_sum _ _ _).symm
      _ ≤ m.μ.real (m.c p) * (1 / 4) := by
          refine mul_le_mul_of_nonneg_left ?_ h0.le
          exact (geom_sum_Ico_le_of_lt_one (by norm_num) (by norm_num)).trans (by norm_num)
      _ = _ := by ring
  · have hd (j : ℕ) : ∃ d, ∀ c, 3 ≤ j → w[j]? = some c →
        Nat.pair j d ∈ nums (val (m.pointFilter x) σ) ∧ lst d ⊆ lst c := by
      by_cases h : ∃ c, 3 ≤ j ∧ w[j]? = some c
      · obtain ⟨c, hj, hc⟩ := h
        obtain ⟨h1, h2, -⟩ := hr j c hj hc
        have hxr : x ∈ m.c (r j) := by
          by_contra hxr
          exact hxZ (Set.mem_iUnion₂.mpr ⟨j, Finset.mem_Ico.mpr
            ⟨hj, (List.getElem?_eq_some_iff.mp hc).1⟩, hxp, hxr⟩)
        obtain ⟨d, hd⟩ := exists_part hE hR hx (hσ _ hx) (r := r j) ⟨h2.1, hxr⟩ h2
        exact ⟨d, fun c' _ hc' ↦ by obtain rfl := Option.some.inj (hc.symm.trans hc'); exact hd⟩
      · exact ⟨0, fun c hj hc ↦ (h ⟨c, hj, hc⟩).elim⟩
    choose d hd using hd
    refine ⟨(List.range w.length).map d, fun j c hj hc ↦ ?_, fun t ht j c hj hc ↦ ?_⟩
    · obtain ⟨i, hi, rfl⟩ := by simpa using hc
      obtain ⟨hl, rfl⟩ := List.getElem?_eq_some_iff.mp hi
      simp only [List.length_range] at hl
      simpa using (hd j _ hj (List.getElem?_eq_getElem hl)).1
    · obtain ⟨u, hu, hut⟩ := ht j (d j) hj (by simp [(List.getElem?_eq_some_iff.mp hc).1])
      exact ⟨u, (hd j c hj hc).2 hu, hut⟩

/-- Finitely many lists of a level of the fan which avoid `b` have a union in the fan of the ground
model. -/
private theorem exists_avoid {E σ p b : ZFSet.{u}} (hC : C ∈ M.carrier) (hE : E ∈ M.carrier)
    (hR : partRel.{u} ∈ M.carrier) (hp : p ∈ P.P) (hb : b ∈ M.carrier)
    (hσ : ∀ K, IsGeneric P K → ∀ n : ℕ, n ∈ nums (val K σ) ↔
      ∃ a ∈ P.P, ZFSet.pair (zfNat n) a ∈ E ∧ a ∈ K) {j : ℕ}
    (h : ∀ K, IsGeneric P K → p ∈ K → ∃ c, Nat.pair j c ∈ nums (val K σ) ∧
      ∀ s ∈ lst c, ZFSet.pair b (zfNat s) ∉ C) :
    ∃ c, m.Likely E partRel predRel powRel p (zfNat (Nat.pair j c)) ∧
      ∀ s ∈ lst c, ZFSet.pair b (zfNat s) ∉ C := by
  classical
  have hA := arithClosed_reals (V := M.carrier)
  have hP := P.P_mem
  have hle := P.le_mem
  -- The lists of level `j` which avoid `b`.
  let Y : Set ℕ := {n | ∃ c : ℕ, n = Nat.pair j c ∧ ∀ s ∈ lst c, ZFSet.pair b (zfNat s) ∉ C}
  have hY : natSet.{u} Y ∈ M.carrier := by
    have h1 : {s : ℕ | ZFSet.pair b (zfNat s) ∈ C} ∈ reals M.carrier :=
      mem_reals (P := fun x ↦ ZFSet.pair b x ∈ C) (by zfdef) fun _ ↦ Iff.rfl
    have h2 : Ar (reals M.carrier) (fun s : ℕ ↦ ZFSet.pair b (zfNat s) ∈ C) := by
      unfold Ar; simpa using h1
    obtain ⟨B, hB, hB'⟩ : ∃ B : ℕ → Prop, Ar (reals M.carrier) B ∧
        ∀ s, ZFSet.pair b (zfNat s) ∈ C ↔ B s := ⟨_, h2, fun _ ↦ Iff.rfl⟩
    have h3 : Ar (reals M.carrier) fun n : ℕ ↦ ∃ c : ℕ, n = Nat.pair j c ∧
        ∀ s : ℕ, s ∈ lst c → ¬ B s := by
      arith hA [hB, Primrec₂.natPair, primrec_lst]
    have h4 : Ar (reals M.carrier) (· ∈ Y) := h3.of_iff fun n ↦ by
      simp only [Y, hB', Set.mem_ofPred_eq]
    unfold Ar at h4
    exact (by simpa using h4 : Y ∈ reals M.carrier)
  have hpM := trans hP hp
  have hcp : Definable1 M.carrier fun q ↦ P.Compat q p :=
    ((P.delta0_compat 1 0).toDefinable.spec hpM).of_iff fun _ _ ↦ Iff.rfl
  have h0 := m.pos p hp
  have hj : (0 : ℝ) < 2 ^ j := by positivity
  let ε := m.μ.real (m.c p) / 2 ^ j / 2
  have hε : 0 < ε := by positivity
  obtain ⟨Q, hQ, -, hQε⟩ := m.exhaust_dense (D := fun q ↦ (∃ y ∈ natSet Y, ∃ a ∈ P.P,
    ZFSet.pair y a ∈ E ∧ ZFSet.pair q a ∈ P.le) ∨ ¬ P.Compat q p) (by zfdef [hcp]) (fun s hs ↦ by
      by_cases hsp : P.Compat s p
      · obtain ⟨t, ht, hts, htp⟩ := hsp
        obtain ⟨K, hK, htK⟩ := exists_generic M P ht
        obtain ⟨c, hc, hcb⟩ := h K hK (hK.upward htK hp htp)
        obtain ⟨a, ha, haE, haK⟩ := (hσ K hK _).mp hc
        obtain ⟨u, -, hut, hua⟩ := hK.directed htK haK
        exact ⟨u, hut.trans hts, .inl ⟨_, zfNat_mem_natSet.mpr ⟨c, rfl, hcb⟩, a, ha, haE, hua⟩⟩
      · exact ⟨s, .refl hs, .inr hsp⟩) hε
  have hex (q : ZFSet.{u}) : ∃ c : ℕ, (∀ s ∈ lst c, ZFSet.pair b (zfNat s) ∉ C) ∧
      ((∃ y ∈ natSet Y, ∃ a ∈ P.P, ZFSet.pair y a ∈ E ∧ ZFSet.pair q a ∈ P.le) →
        ∃ a ∈ P.P, ZFSet.pair (zfNat (Nat.pair j c)) a ∈ E ∧ ZFSet.pair q a ∈ P.le) := by
    by_cases h : ∃ y ∈ natSet Y, ∃ a ∈ P.P, ZFSet.pair y a ∈ E ∧ ZFSet.pair q a ∈ P.le
    · obtain ⟨y, hy, ha⟩ := h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
      obtain ⟨c, rfl, hc⟩ := zfNat_mem_natSet.mp hy
      exact ⟨c, hc, fun _ ↦ ha⟩
    · exact ⟨encode ([] : List ℕ), by simp only [lst_encode]; simp, fun h' ↦ (h h').elim⟩
  choose c hc hcE using hex
  -- The union of the lists.
  let L : List ℕ := Q.toList.flatMap fun q ↦ lst (c q)
  have hx : zfNat.{u} (Nat.pair j (encode L)) ∈ M.carrier := trans omega_mem (zfNat_mem_omega _)
  have h2 : 2 * ε = m.μ.real (m.c p) / 2 ^ j := by ring
  have h3 : m.μ.real (m.c p) / 2 ^ j ≤ m.μ.real (m.c p) :=
    div_le_self h0.le (one_le_pow₀ (by norm_num))
  obtain ⟨r, hrp, hr, hle⟩ := m.exists_large (isRegularSet_sure (P := P) hE hR hx) hp hε
    (by linarith) (Q := Q) (fun q hq ↦ ⟨(hQ q hq).1, (hQ q hq).2.imp_left fun h ↦ by
      obtain ⟨a, ha, haE, hqa⟩ := hcE q h
      refine Puts.sure ⟨_, zfNat_mem_omega _, ?_, a, ha, haE, hqa⟩ (hQ q hq).1
      obtain ⟨x, hx⟩ := exists_encode (Nat.pair j (encode L))
      obtain ⟨y, hy⟩ := exists_encode (Nat.pair j (c q))
      rw [← hx, ← hy]
      refine mem_nodeRel.mpr ⟨j, _, _, hx, hy, fun s hs ↦ ?_⟩
      rw [lst_encode]
      exact List.mem_flatMap.mpr ⟨q, Finset.mem_toList.mpr hq, hs⟩⟩) hQε
  refine ⟨encode L, (m.likely_iff hp).mpr ⟨r, hrp, hr, ?_⟩, fun s hs ↦ ?_⟩
  · rw [h2] at hle
    have h4 : 2 ^ j * (m.μ.real (m.c p) / 2 ^ j) = m.μ.real (m.c p) := by field_simp
    nlinarith
  · rw [lst_encode] at hs
    obtain ⟨q, -, hs⟩ := List.mem_flatMap.mp hs
    exact hc q s hs

include m in
/-- **Random reals add no fan.** Let a poset be represented by sets of positive measure. If the
ground model has no fan for the family of closed sets, then the extension has no fan. -/
theorem noFan (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier)
    (h : NoFan M.carrier C Ω) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    NoFan (M.extend P hG).carrier C Ω := by
  intro T hT hf
  obtain ⟨σ, hσ, hσn, p, hpG, hfan⟩ := exists_forces_isFan hG hC hΩ hT hf
  have hp := hG.subset hpG
  have hω := omega_mem (M := M.carrier)
  have hA := arithClosed_reals (V := M.carrier)
  have hR : partRel.{u} ∈ M.carrier := nodeRel_mem (by arith hA [Primrec₂.natPair, primrec_lst])
  have hR₁ : predRel.{u} ∈ M.carrier :=
    nodeRel_mem (by arith hA [Primrec₂.natPair, primrec_two_pow])
  have hR₂ : powRel.{u} ∈ M.carrier :=
    nodeRel_mem (by arith hA [Primrec₂.natPair, primrec_two_pow])
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P hω hσ hσn
  have hAnt := antichainsIn_mem P
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hω hAnt).mp hF
  have hP := P.P_mem
  -- The conditions which put a number into the fan.
  let E := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ a ∈ P.P, z = ZFSet.pair n a ∧
    ∃ B ∈ antichainsIn M.carrier P, ZFSet.pair n B ∈ F ∧ a ∈ B) (ZFSet.prod ZFSet.omega P.P)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hω hP)
  have hEm {n : ℕ} {a : ZFSet.{u}} (ha : a ∈ P.P) :
      ZFSet.pair (zfNat n) a ∈ E ↔ a ∈ apply F (zfNat n) := by
    have hn := zfNat_mem_omega.{u} n
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, n', -, a', -, he, B, -, hB, haB⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hB]
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩, _, hn, a, ha, rfl, _,
        apply_mem_codomain hFf hn, pair_apply_mem (isFunction_of_isFunc hFf)
          ((dom_eq_of_isFunc hFf).symm ▸ hn), h⟩
  have hσE (K : Set ZFSet.{u}) (hK : IsGeneric P K) (n : ℕ) : n ∈ nums (val K σ) ↔
      ∃ a ∈ P.P, ZFSet.pair (zfNat n) a ∈ E ∧ a ∈ K := by
    refine (hFi _ (zfNat_mem_omega n) K hK).trans ⟨fun ⟨a, ha, haK⟩ ↦ ?_, fun ⟨a, ha, h, haK⟩ ↦ ?_⟩
    · exact ⟨a, hK.subset haK, (hEm (hK.subset haK)).mpr ha, haK⟩
    · exact ⟨a, (hEm ha).mp h, haK⟩
  let T₀ : Set ℕ := {n | m.Likely E partRel predRel powRel p (zfNat n)}
  have h0 := m.pos p hp
  refine h T₀ (mem_reals (m.definable_likely hE hR hR₁ hR₂ hp) fun _ ↦ Iff.rfl)
    ⟨fun b hb j ↦ ?_, fun w w' hw hw' ↦ ?_⟩
  · exact m.exists_avoid hC hE hR hp (trans hΩ hb) hσE fun K hK hpK ↦ (hfan K hK hpK).avoid b hb j
  · obtain ⟨Z, hZ, hZ'⟩ := m.exists_small hE hR hp (fun K hK n ↦ (hσE K hK n).mpr) hw
    obtain ⟨Z₁, hZ₁, hZ₁'⟩ := m.exists_small hE hR hp (fun K hK n ↦ (hσE K hK n).mpr) hw'
    obtain ⟨x, hx, hxp, hxZ, hxZ₁⟩ : ∃ x, IsGeneric P (m.pointFilter x) ∧ x ∈ m.c p ∧ x ∉ Z ∧
        x ∉ Z₁ := by
      by_contra! hno
      have h1 : m.μ.real {x | ¬ IsGeneric P (m.pointFilter x)} = 0 :=
        (measureReal_eq_zero_iff (measure_ne_top _ _)).mpr m.ae_isGeneric
      have h2 : m.μ.real (m.c p) ≤ m.μ.real ({x | ¬ IsGeneric P (m.pointFilter x)} ∪ (Z ∪ Z₁)) :=
        measureReal_mono (fun x hx ↦ by
          by_cases h : IsGeneric P (m.pointFilter x)
          · by_cases hZ : x ∈ Z
            · exact .inr (.inl hZ)
            · exact .inr (.inr (hno x h hx hZ))
          · exact .inl h) (measure_ne_top _ _)
      have h3 := measureReal_union_le (μ := m.μ) {x | ¬ IsGeneric P (m.pointFilter x)} (Z ∪ Z₁)
      have h4 := measureReal_union_le (μ := m.μ) Z Z₁
      linarith
    obtain ⟨v, hv, h1⟩ := hZ' x hx hxp hxZ
    obtain ⟨v', hv', h2⟩ := hZ₁' x hx hxp hxZ₁
    obtain ⟨t, ht, ht'⟩ := (hfan _ hx ⟨hp, hxp⟩).meet v v' hv hv'
    exact ⟨t, h1 t ht, h2 t ht'⟩

include m in
/-- **Partitions survive.** Let a ccc poset be represented by sets of positive measure. If the
ground model has no fan for the family of disjoint closed sets, then the family is a partition of
the Cantor space of the extension. -/
theorem closedPartitionIn_of_noFan (hccc : HasCCC M.carrier P) (hC : C ∈ M.carrier)
    (hΩ : Ω ∈ M.carrier) (hd : IsDisjoint C Ω)
    (hΩ1 : HasInjectionIn M.carrier Ω (aleph1In M.carrier)) (h : NoFan M.carrier C Ω)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ClosedPartitionIn (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  refine (m.noFan hC hΩ h hG).closedPartitionIn (hsub hC) (hsub hΩ) hd ?_
  rw [ccc_aleph1In_eq M P hccc hG]
  obtain ⟨f, hf, hfi⟩ := hΩ1
  exact ⟨f, hsub hf, hfi⟩

end MeasureRep

variable {M : CTM.{u}} {κ C Ω : ZFSet.{u}}

/-- Adding any infinite number of random reals to a model without a fan gives a model without a
fan. -/
theorem randomPoset_noFan (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hC : C ∈ M.carrier)
    (hΩ : Ω ∈ M.carrier) (h : NoFan M.carrier C Ω) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) : NoFan (M.extend _ hG).carrier C Ω :=
  (randomMeasureRep hκ hω).noFan hC hΩ h hG

/-- **A partition of the Cantor space survives any number of random reals** if the ground model has
no fan for it. -/
theorem randomPoset_closedPartitionIn_of_noFan (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hd : IsDisjoint C Ω)
    (hΩ1 : HasInjectionIn M.carrier Ω (aleph1In M.carrier)) (h : NoFan M.carrier C Ω)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ClosedPartitionIn (M.extend _ hG).carrier :=
  (randomMeasureRep hκ hω).closedPartitionIn_of_noFan (randomPoset_hasCCC hκ hω) hC hΩ hd hΩ1 h hG

/-- If every positive tree of the ground model meets a covering line, then the family is a partition
of the Cantor space after adding any infinite number of random reals. -/
theorem randomPoset_closedPartitionIn_of_meets (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hd : IsDisjoint C Ω)
    (hΩ1 : HasInjectionIn M.carrier Ω (aleph1In M.carrier))
    (h : ∀ S : Set Node, Ar (reals M.carrier) (· ∈ S) → Positive C Ω S [] →
      ∃ ℓ w₀, Line.Covers C Ω ℓ ∧ Meets C ℓ S w₀) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ClosedPartitionIn (M.extend _ hG).carrier :=
  randomPoset_closedPartitionIn_of_noFan hκ hω hC hΩ hd hΩ1 (noFan_of_meets
    (M.countable.mono fun _ hb ↦ trans hΩ hb) (let ⟨b, hb, _⟩ := hd.point []; ⟨b, hb⟩) h) hG

assert_standard_axioms MeasureRep.noFan
assert_standard_axioms randomPoset_closedPartitionIn_of_meets

end TopologyByExample.Forcing
