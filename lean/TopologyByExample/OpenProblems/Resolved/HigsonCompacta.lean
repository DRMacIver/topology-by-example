/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.RemainderUniversality
import TopologyByExample.Theorems.PseudoIntersectionCompactness
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# Compacta of weight at most `ℵ₁` as Higson coronas and as 1-soft remainders

Assume `ℵ₁ < 𝔭`; this follows from Martin's axiom for `ℵ₁`. Let `K` be a nonempty compact Hausdorff
space of weight at most `ℵ₁`. By the theorem of Parovičenko there is a continuous map `q` of `ℕ*`
onto `K`.

If the disjoint sets `A` and `B` belong to free ultrafilters with the same image `k` under `q`,
then there are sequences in `A` and in `B` all of whose limits in `ℕ*` are mapped to `k`. This is
applied in two ways.

* TBE-OP-0988: `K` is the Higson corona of the finitary coarse structure formed by all finitary
  entourages which respect the functions on `ℕ` that extend continuously to `K`.
* TBE-OP-3420: in the compactification of `ℕ` with remainder `K`, exchanging the two sequences gives
  a homeomorphism which is the identity on `K` and moves infinitely many points out of `A`.

Both results are due to T. Banakh and I. Protasov, *Constructing a coarse space with a given Higson
or binary corona*. The questions ask for a proof in ZFC, so this is one direction only.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HigsonCompacta

open RemainderStars SetTheory CardinalCharacteristics

variable {K : Type} [TopologicalSpace K]

/-! ### Sequences -/

/-- A sequence of pairs tending to infinity has a subsequence with separated pairs. -/
private theorem exists_spread {u : ℕ → ℕ × ℕ} (h : ∀ j, ∀ᶠ n in atTop, j < (u n).1 ∧ j < (u n).2) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ m n, m < n →
      max (u (φ m)).1 (u (φ m)).2 < min (u (φ n)).1 (u (φ n)).2 := by
  choose N hN using fun j ↦ eventually_atTop.1 (h j)
  let s (k : ℕ) : ℕ := (Finset.range (k + 1)).sup fun i ↦ max (u i).1 (u i).2
  let φ : ℕ → ℕ := fun n ↦ Nat.rec 0 (fun _ k ↦ max (k + 1) (N (s k))) n
  have hφ (n) : φ (n + 1) = max (φ n + 1) (N (s (φ n))) := rfl
  have hmono : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hφ]
    omega
  refine ⟨φ, hmono, fun m n hmn ↦ ?_⟩
  obtain ⟨l, rfl⟩ : ∃ l, n = l + 1 := ⟨n - 1, by omega⟩
  have h1 : max (u (φ m)).1 (u (φ m)).2 ≤ s (φ l) :=
    Finset.le_sup (f := fun i ↦ max (u i).1 (u i).2)
      (Finset.mem_range.2 (Nat.lt_succ_of_le (hmono.monotone (Nat.le_of_lt_succ hmn))))
  have h2 := hN (s (φ l)) (φ (l + 1)) (by rw [hφ]; omega)
  omega

/-- If `A` and `B` belong to free ultrafilters with the same image under `q`, then
there are sequences in `A` and in `B` all of whose free limits are mapped to this image. -/
theorem exists_pairs [T2Space K] (hp : ℵ₁ < pseudoIntersectionNumber)
    (hw : topWeight K ≤ (ℵ₁ : Cardinal.{0})) {q : BetaNatRemainder → K} (hq : Continuous q)
    {A B : Set ℕ} {v w : BetaNatRemainder} (hA : A ∈ v.val) (hB : B ∈ w.val) (hvw : q v = q w) :
    ∃ a b : ℕ → ℕ, (∀ n, a n ∈ A) ∧ (∀ n, b n ∈ B) ∧
      (∀ m n, m < n → max (a m) (b m) < min (a n) (b n)) ∧
      ∀ u : BetaNatRemainder, range a ∈ u.val ∨ range b ∈ u.val → q u = q v := by
  classical
  obtain ⟨𝒰, h𝒰, h𝒰c⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight K
  let ι := {U : 𝒰 // q v ∈ U.val}
  -- traces of the neighbourhoods on `ℕ`
  have h1 (U : ι) : ∃ E : Set ℕ, q ⁻¹' {q v} ⊆ star E ∧ star E ⊆ q ⁻¹' U.val.val := by
    have hU : IsOpen (q ⁻¹' U.val.val) := (h𝒰.isOpen U.val.property).preimage hq
    choose E hE hEU using fun x : ↥(q ⁻¹' {q v}) ↦ exists_star_subset hU (u := x.val) (by
      rw [mem_preimage, show q x.val = q v from x.property]
      exact U.property)
    obtain ⟨t, ht⟩ := (isClosed_singleton.preimage hq).isCompact.elim_finite_subcover
      (fun x : ↥(q ⁻¹' {q v}) ↦ star (E x)) (fun x ↦ (isClopen_star _).isOpen)
      fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hE ⟨x, hx⟩⟩
    refine ⟨⋃ x ∈ t, E x, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_of_superset hxy (subset_biUnion_of_mem (u := E) hy)
    · obtain ⟨y, -, hy⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).1 hx
      exact hEU y hy
  choose E hE hEU using h1
  have hι : #(ι ⊕ ℕ) < pseudoIntersectionNumber := by
    refine lt_of_le_of_lt ?_ hp
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_le_of_le aleph0_lt_aleph_one.le ((mk_subtype_le _).trans (h𝒰c.le.trans hw))
      aleph0_lt_aleph_one.le
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber (D := A ×ˢ B) hι
    (fun i x ↦ Sum.elim (fun U ↦ x.val.1 ∈ E U ∧ x.val.2 ∈ E U)
      (fun j ↦ j < x.val.1 ∧ j < x.val.2) i) fun J ↦ by
      have h2 {z : BetaNatRemainder} (hz : q z = q v) {C : Set ℕ} (hC : C ∈ z.val) :
          ∃ x ∈ C, ∀ i ∈ J, Sum.elim (fun U ↦ x ∈ E U) (fun j ↦ j < x) i := by
        have h3 : ⋂ i ∈ J, {x | Sum.elim (fun U ↦ x ∈ E U) (fun j ↦ j < x) i} ∈ z.val := by
          refine (biInter_finset_mem J).2 fun i _ ↦ ?_
          rcases i with U | j
          · exact hE U hz
          · exact cofinite_mem ((finite_Iic j).subset fun x hx ↦ mem_Iic.2 (not_lt.1 hx))
        obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem hC h3)
        exact ⟨x, hx, fun i hi ↦ mem_iInter₂.1 hx' i hi⟩
      obtain ⟨x, hx, hx'⟩ := h2 rfl hA
      obtain ⟨y, hy, hy'⟩ := h2 hvw.symm hB
      refine ⟨⟨(x, y), hx, hy⟩, fun i hi ↦ ?_⟩
      have h3 := hx' i hi
      have h4 := hy' i hi
      rcases i with U | j
      exacts [⟨h3, h4⟩, ⟨h3, h4⟩]
  obtain ⟨φ, hφ, hφs⟩ := exists_spread (u := fun n ↦ (u n).val) fun j ↦ hu (.inr j)
  refine ⟨fun n ↦ (u (φ n)).val.1, fun n ↦ (u (φ n)).val.2, fun n ↦ (u (φ n)).property.1,
    fun n ↦ (u (φ n)).property.2, hφs, fun z hz ↦ ?_⟩
  by_contra hne
  obtain ⟨U, hU, hvU, hUz⟩ := h𝒰.exists_subset_of_mem_open (show q v ∈ ({q z}ᶜ : Set K) from
    fun h ↦ hne h.symm) isOpen_compl_singleton
  have h2 : E ⟨⟨U, hU⟩, hvU⟩ ∈ z.val := by
    have h3 := hφ.tendsto_atTop.eventually (hu (.inl ⟨⟨U, hU⟩, hvU⟩))
    have h4 : {n | ¬ ((u (φ n)).val.1 ∈ E ⟨⟨U, hU⟩, hvU⟩ ∧
        (u (φ n)).val.2 ∈ E ⟨⟨U, hU⟩, hvU⟩)}.Finite := by
      rw [← Nat.cofinite_eq_atTop] at h3
      exact h3
    have key {c : ℕ → ℕ} (hc : range c ∈ z.val)
        (hc' : ∀ n, c n ∉ E ⟨⟨U, hU⟩, hvU⟩ → ¬ ((u (φ n)).val.1 ∈ E ⟨⟨U, hU⟩, hvU⟩ ∧
          (u (φ n)).val.2 ∈ E ⟨⟨U, hU⟩, hvU⟩)) : E ⟨⟨U, hU⟩, hvU⟩ ∈ z.val := by
      refine star_subset_iff.2 ((h4.image c).subset ?_) hc
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, hc' n hn, rfl⟩
    rcases hz with hz | hz
    exacts [key hz fun n hn h ↦ hn h.1, key hz fun n hn h ↦ hn h.2]
  exact hUz (hEU ⟨⟨U, hU⟩, hvU⟩ h2) rfl

/-! ### Functions on `ℕ` extending to `K` -/

private theorem isClosed_free : IsClosed {u : Ultrafilter ℕ | IsFreeUltrafilter u} := by
  have h1 : range (Subtype.val : BetaNatRemainder → Ultrafilter ℕ) =
      {u : Ultrafilter ℕ | IsFreeUltrafilter u} := Subtype.range_coe_subtype
  rw [← h1]
  exact (isCompact_range continuous_subtypeVal).isClosed

/-- Every continuous function on `K` gives a function on `βℕ`. -/
theorem exists_extension {q : BetaNatRemainder → K} (hq : Continuous q) {φ : K → ℝ}
    (hφ : Continuous φ) :
    ∃ g : C(Ultrafilter ℕ, ℝ), ∀ u : BetaNatRemainder, g u.val = φ (q u) := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq isClosed_free
    (⟨fun u ↦ φ (q u), hφ.comp hq⟩ : C({u : Ultrafilter ℕ | IsFreeUltrafilter u}, ℝ))
  exact ⟨g, fun u ↦ DFunLike.congr_fun hg u⟩

private theorem tendsto_pure {g : Ultrafilter ℕ → ℝ} (hg : Continuous g) (u : Ultrafilter ℕ) :
    Tendsto (fun n ↦ g (pure n)) u (𝓝 (g u)) :=
  (hg.tendsto u).comp (Ultrafilter.tendsto_pure_self u)

/-- The functions on `ℕ` whose limits come from a continuous function on `K`. -/
private def Ext (q : BetaNatRemainder → K) (f : ℕ → ℝ) : Prop :=
  (∃ M : ℝ, ∀ n, |f n| ≤ M) ∧ ∃ φ : K → ℝ, Continuous φ ∧
    ∀ u : BetaNatRemainder, Tendsto f (u.val : Filter ℕ) (𝓝 (φ (q u)))

private theorem exists_ext {q : BetaNatRemainder → K} (hq : Continuous q) {φ : K → ℝ}
    (hφ : Continuous φ) : ∃ f, Ext q f ∧
      ∀ u : BetaNatRemainder, Tendsto f (u.val : Filter ℕ) (𝓝 (φ (q u))) := by
  obtain ⟨g, hg⟩ := exists_extension hq hφ
  have h1 (u : BetaNatRemainder) :
      Tendsto (fun n ↦ g (pure n)) (u.val : Filter ℕ) (𝓝 (φ (q u))) := by
    rw [← hg u]
    exact tendsto_pure g.continuous u.val
  obtain ⟨M, hM⟩ := (isCompact_range g.continuous).isBounded.exists_norm_le
  exact ⟨_, ⟨⟨M, fun n ↦ hM _ (mem_range_self _)⟩, φ, hφ, h1⟩, h1⟩

/-! ### The coarse structure -/

/-- The finitary entourages respecting the functions which extend to `K`. -/
private def coarse (q : BetaNatRemainder → K) : Set (Set (ℕ × ℕ)) :=
  {E | QagtPartQ3.IsFinitaryEntourage E ∧
    ∀ f, Ext q f → ∀ ε > 0, {p ∈ E | ε ≤ |f p.1 - f p.2|}.Finite}

private theorem ncard_biUnion_le {s : Set ℕ} (hs : s.Finite) {t : ℕ → Set ℕ} {m : ℕ}
    (ht : ∀ i, (t i).Finite ∧ (t i).ncard ≤ m) :
    (⋃ i ∈ s, t i).Finite ∧ (⋃ i ∈ s, t i).ncard ≤ s.ncard * m := by
  classical
  refine ⟨hs.biUnion fun i _ ↦ (ht i).1, ?_⟩
  have h1 : (⋃ i ∈ s, t i) = (hs.toFinset.biUnion fun i ↦ (ht i).1.toFinset : Finset ℕ) := by
    ext x
    simp
  rw [h1, ncard_coe_finset, ncard_eq_toFinset_card s hs]
  refine Finset.card_biUnion_le_card_mul _ _ _ fun i _ ↦ ?_
  rw [← ncard_eq_toFinset_card _ (ht i).1]
  exact (ht i).2

private theorem isFinitary_coarse (q : BetaNatRemainder → K) :
    QagtPartQ3.IsFinitaryCoarseNat (coarse q) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, fun E hE ↦ hE.1⟩
  · refine ⟨⟨1, fun x ↦ ?_⟩, fun f _ ε hε ↦ finite_empty.subset ?_⟩
    · have h1 : {y | (x, y) ∈ {p : ℕ × ℕ | p.1 = p.2}} = {x} := by
        ext y
        exact eq_comm
      have h2 : {y | (y, x) ∈ {p : ℕ × ℕ | p.1 = p.2}} = {x} := rfl
      rw [h1, h2]
      simp
    · rintro ⟨x, y⟩ ⟨h1, h2⟩
      obtain rfl : x = y := h1
      rw [sub_self, abs_zero] at h2
      exact absurd h2 (not_le.2 hε)
  · rintro E ⟨⟨n, hn⟩, hE⟩ F hFE
    refine ⟨⟨n, fun x ↦ ?_⟩, fun f hf ε hε ↦ (hE f hf ε hε).subset fun p hp ↦ ⟨hFE hp.1, hp.2⟩⟩
    obtain ⟨h1, h2, h3, h4⟩ := hn x
    have h5 : {y | (x, y) ∈ F} ⊆ {y | (x, y) ∈ E} := fun y hy ↦ hFE hy
    have h6 : {y | (y, x) ∈ F} ⊆ {y | (y, x) ∈ E} := fun y hy ↦ hFE hy
    exact ⟨h1.subset h5, (ncard_le_ncard h5 h1).trans h2, h3.subset h6,
      (ncard_le_ncard h6 h3).trans h4⟩
  · rintro E ⟨⟨n, hn⟩, hE⟩ F ⟨⟨m, hm⟩, hF⟩
    refine ⟨⟨n + m, fun x ↦ ?_⟩, fun f hf ε hε ↦ ((hE f hf ε hε).union (hF f hf ε hε)).subset ?_⟩
    · obtain ⟨h1, h2, h3, h4⟩ := hn x
      obtain ⟨h1', h2', h3', h4'⟩ := hm x
      exact ⟨h1.union h1', (ncard_union_le _ _).trans (add_le_add h2 h2'), h3.union h3',
        (ncard_union_le _ _).trans (add_le_add h4 h4')⟩
    · rintro p ⟨h1 | h1, h2⟩
      exacts [Or.inl ⟨h1, h2⟩, Or.inr ⟨h1, h2⟩]
  · rintro E ⟨⟨n, hn⟩, hE⟩
    refine ⟨⟨n, fun x ↦ ?_⟩, fun f hf ε hε ↦ ((hE f hf ε hε).image Prod.swap).subset ?_⟩
    · obtain ⟨h1, h2, h3, h4⟩ := hn x
      exact ⟨h3, h4, h1, h2⟩
    · rintro ⟨x, y⟩ ⟨h1, h2⟩
      exact ⟨(y, x), ⟨h1, by rwa [abs_sub_comm]⟩, rfl⟩
  · rintro E ⟨⟨n, hn⟩, hE⟩ F ⟨⟨m, hm⟩, hF⟩
    refine ⟨⟨n * m, fun x ↦ ?_⟩, fun f hf ε hε ↦ ?_⟩
    · have h1 := ncard_biUnion_le (hn x).1 fun z ↦ ⟨(hm z).1, (hm z).2.1⟩
      have h2 := ncard_biUnion_le (hm x).2.2.1 fun z ↦ ⟨(hn z).2.2.1, (hn z).2.2.2⟩
      have e1 : {y | (x, y) ∈ {p : ℕ × ℕ | ∃ z, (p.1, z) ∈ E ∧ (z, p.2) ∈ F}} =
          ⋃ z ∈ {z | (x, z) ∈ E}, {y | (z, y) ∈ F} := by
        ext y
        simp
      have e2 : {y | (y, x) ∈ {p : ℕ × ℕ | ∃ z, (p.1, z) ∈ E ∧ (z, p.2) ∈ F}} =
          ⋃ z ∈ {z | (z, x) ∈ F}, {y | (y, z) ∈ E} := by
        ext y
        simp [and_comm]
      rw [e1, e2]
      refine ⟨h1.1, h1.2.trans (Nat.mul_le_mul_right _ (hn x).2.1), h2.1, h2.2.trans ?_⟩
      rw [mul_comm n]
      exact Nat.mul_le_mul_right _ (hm x).2.2.2
    · have h1 := (hE f hf (ε / 2) (half_pos hε)).biUnion fun p _ ↦
        (finite_singleton p.1).prod (hm p.2).1
      have h2 := (hF f hf (ε / 2) (half_pos hε)).biUnion fun p _ ↦
        (hn p.1).2.2.1.prod (finite_singleton p.2)
      refine (h1.union h2).subset ?_
      rintro ⟨x, y⟩ ⟨⟨z, hxz, hzy⟩, h3⟩
      by_cases h4 : ε / 2 ≤ |f x - f z|
      · exact Or.inl (mem_iUnion₂.2 ⟨(x, z), ⟨hxz, h4⟩, rfl, hzy⟩)
      · refine Or.inr (mem_iUnion₂.2 ⟨(z, y), ⟨hzy, ?_⟩, hxz, rfl⟩)
        have h5 := abs_sub_le (f x) (f z) (f y)
        have h6 : ε ≤ |f x - f y| := h3
        change ε / 2 ≤ |f z - f y|
        linarith [not_le.1 h4]
  · intro x y
    refine ⟨⟨1, fun z ↦ ?_⟩, fun f _ ε _ ↦ (finite_singleton (x, y)).subset fun p hp ↦ hp.1⟩
    have h1 : {w | (z, w) ∈ ({(x, y)} : Set (ℕ × ℕ))} ⊆ {y} := fun w hw ↦ congrArg Prod.snd hw
    have h2 : {w | (w, z) ∈ ({(x, y)} : Set (ℕ × ℕ))} ⊆ {x} := fun w hw ↦ congrArg Prod.fst hw
    exact ⟨(finite_singleton y).subset h1, (ncard_le_ncard h1).trans (ncard_singleton y).le,
      (finite_singleton x).subset h2, (ncard_le_ncard h2).trans (ncard_singleton x).le⟩

/-- Parovičenko's theorem for the remainder of `βℕ`, for compacta of weight at most `ℵ₁`. -/
theorem exists_surjection [CompactSpace K] [T2Space K] [Nonempty K]
    (hw : topWeight K ≤ (ℵ₁ : Cardinal.{0})) :
    ∃ q : BetaNatRemainder → K, Continuous q ∧ Function.Surjective q := by
  obtain ⟨g, hg, hs⟩ := RemainderUniversality.image hw
  exact ⟨g ∘ Solutions.TbeOp2653.remainderHomeomorph,
    hg.comp Solutions.TbeOp2653.remainderHomeomorph.continuous,
    hs.comp Solutions.TbeOp2653.remainderHomeomorph.surjective⟩

/-- **TBE-OP-0988**, the positive half, if `ℵ₁ < 𝔭`. -/
theorem op0988_of_lt (hp : (ℵ₁ : Cardinal.{0}) < pseudoIntersectionNumber) :
    QagtPartQ3.BanakhProtasovCompactWeightAlephOneHigsonCorona := by
  intro K _ _ _ _ hw
  obtain ⟨q, hq, hqs⟩ := exists_surjection hw
  refine ⟨coarse q, q, isFinitary_coarse q, inferInstance, inferInstance, hq, hqs, fun v w ↦
    ⟨fun hvw f hf r₁ r₂ h₁ h₂ ↦ ?_, fun h ↦ ?_⟩⟩
  · have key {v w : BetaNatRemainder} (hvw : q v = q w) {r₁ r₂ : ℝ}
        (h₁ : Tendsto f (v.val : Filter ℕ) (𝓝 r₁)) (h₂ : Tendsto f (w.val : Filter ℕ) (𝓝 r₂)) :
        ¬ r₁ < r₂ := by
      intro hlt
      obtain ⟨s, hs₁, hs₂⟩ := exists_between hlt
      obtain ⟨t, ht₁, ht₂⟩ := exists_between hs₂
      obtain ⟨a, b, ha, hb, hab, hlim⟩ := exists_pairs hp hw hq
        (h₁ (isOpen_Iio.mem_nhds hs₁)) (h₂ (isOpen_Ioi.mem_nhds ht₂)) hvw
      have hai : StrictMono a := fun m n hmn ↦ by
        have := hab m n hmn
        omega
      have hbi : StrictMono b := fun m n hmn ↦ by
        have := hab m n hmn
        omega
      have hE : range (fun n ↦ (a n, b n)) ∈ coarse q := by
        refine ⟨⟨1, fun x ↦ ?_⟩, fun g ⟨_, φ, hφ, hg⟩ ε hε ↦ ?_⟩
        · have h1 : {y | (x, y) ∈ range fun n ↦ (a n, b n)}.Subsingleton := by
            rintro _ ⟨m, hm⟩ _ ⟨n, hn⟩
            obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hm
            obtain ⟨h1, rfl⟩ := Prod.ext_iff.1 hn
            rw [hai.injective h1]
          have h2 : {y | (y, x) ∈ range fun n ↦ (a n, b n)}.Subsingleton := by
            rintro _ ⟨m, hm⟩ _ ⟨n, hn⟩
            obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hm
            obtain ⟨rfl, h1⟩ := Prod.ext_iff.1 hn
            rw [hbi.injective h1]
          have := h1.finite.to_subtype
          have := h2.finite.to_subtype
          exact ⟨h1.finite, ncard_le_one_iff_subsingleton.2 h1, h2.finite,
            ncard_le_one_iff_subsingleton.2 h2⟩
        · -- the values along each of the two sequences converge to `φ (q v)`
          have hconv {c : ℕ → ℕ} (hc : Function.Injective c)
              (hc' : ∀ u : BetaNatRemainder, range c ∈ u.val → q u = q v) :
              {n | ε / 2 ≤ |g (c n) - φ (q v)|}.Finite := by
            by_contra hinf
            obtain ⟨u, hu⟩ := star_nonempty (Set.Infinite.image hc.injOn hinf)
            have h1 := hg u
            rw [hc' u (mem_of_superset hu (image_subset_range _ _))] at h1
            have h2 := h1 (Metric.ball_mem_nhds _ (half_pos hε))
            obtain ⟨_, ⟨n, hn, rfl⟩, hn'⟩ := Filter.nonempty_of_mem (inter_mem hu h2)
            have h3 : dist (g (c n)) (φ (q v)) < ε / 2 := hn'
            rw [Real.dist_eq] at h3
            exact absurd h3 (not_lt.2 hn)
          refine (((hconv hai.injective fun u hu ↦ hlim u (Or.inl hu)).union
            (hconv hbi.injective fun u hu ↦ hlim u (Or.inr hu))).image
              fun n ↦ (a n, b n)).subset ?_
          rintro _ ⟨⟨n, rfl⟩, h1⟩
          refine ⟨n, ?_, rfl⟩
          have h1 : ε ≤ |g (a n) - g (b n)| := h1
          by_contra h2
          rw [mem_union, not_or] at h2
          have h3 : |g (a n) - φ (q v)| < ε / 2 := not_le.1 h2.1
          have h4 : |g (b n) - φ (q v)| < ε / 2 := not_le.1 h2.2
          have h5 := abs_sub_le (g (a n)) (φ (q v)) (g (b n))
          rw [abs_sub_comm (φ (q v))] at h5
          linarith
      obtain ⟨hC, -⟩ := isFinitary_coarse q
      obtain ⟨F, hF⟩ := hf.2 (t - s) (sub_pos.2 ht₁) _ (hC.2.2.1 _ hC.1 _ hE)
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
        ((infinite_range_of_injective hai.injective).sdiff F.finite_toSet).nonempty
      have h1 := hF (a n) hn (a n) (b n) (Or.inl rfl) (Or.inr ⟨n, rfl⟩)
      have h2 : f (a n) < s := ha n
      have h3 : t < f (b n) := hb n
      have h4 := (abs_lt.1 h1).1
      linarith
    exact le_antisymm (not_lt.1 (key hvw.symm h₂ h₁)) (not_lt.1 (key hvw h₁ h₂))
  · by_contra hne
    obtain ⟨φ, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := q v)) (isClosed_singleton (x := q w))
      (disjoint_singleton.2 hne)
    obtain ⟨f, hf, hlim⟩ := exists_ext hq φ.continuous
    have h2 := h f ⟨hf.1, fun ε hε E hE ↦ ?_⟩ _ _ (hlim v) (hlim w)
    · rw [h0 rfl, h1 rfl] at h2
      exact zero_ne_one h2
    · have h3 := (hE.2 f hf (ε / 2) (half_pos hε)).image Prod.fst
      refine ⟨h3.toFinset, fun x hx y z hy hz ↦ ?_⟩
      have h4 {y} (hy : (x, y) ∈ E) : |f x - f y| < ε / 2 := by
        by_contra h5
        exact hx (h3.mem_toFinset.2 ⟨(x, y), ⟨hy, not_lt.1 h5⟩, rfl⟩)
      have h5 := abs_sub_le (f y) (f x) (f z)
      rw [abs_sub_comm (f y) (f x)] at h5
      linarith [h4 hy, h4 hz]

/-- **TBE-OP-0988**, the positive half, under Martin's axiom for `ℵ₁`. -/
theorem op0988_of_ma (h : MartinsAxiomKappa (ℵ₁ : Cardinal.{0})) :
    QagtPartQ3.BanakhProtasovCompactWeightAlephOneHigsonCorona :=
  op0988_of_lt (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h)

end TopologyByExample.OpenProblems.Resolved.HigsonCompacta

end
