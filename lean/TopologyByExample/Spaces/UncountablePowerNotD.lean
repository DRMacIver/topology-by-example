/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscretePadding
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.Katowice

/-!
# Uncountable powers of the discrete naturals are not D-spaces

Consider the sequences of length `ω₁` which are injective and nonzero on an initial segment
and zero afterwards. They form a closed set. Assign to each of them the set of sequences
vanishing at its first zero. A kernel must contain sequences with arbitrarily late first
zeros, and a closing-off argument gives it an accumulation point.

The result is due to Y. Hirata and Y. Yajima, *On the D-property of certain products*,
Topology Appl. 195 (2015), 297–311. The proof adapts Proposition 17 of H. A. Barriga-Acosta
and P. M. Gartside, *Box and nabla products that are D-spaces*, arXiv:2111.10482.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

section Order

variable {W : Type} [LinearOrder W] [WellFoundedLT W]

/-- Sequences which are injective and nonzero on an initial segment and zero afterwards. -/
def Initial (W : Type) [LinearOrder W] : Set (W → ℕ) :=
  {x | (∀ a b, a < b → x a = 0 → x b = 0) ∧ ∀ a b, a ≠ b → x a = x b → x a = 0}

omit [WellFoundedLT W] in
/-- The initial sequences form a closed set. -/
theorem isClosed_initial : IsClosed (Initial W) := by
  have h (a b : W) (p : ℕ → ℕ → Prop) : IsClosed {x : W → ℕ | p (x a) (x b)} :=
    (isClosed_discrete {q : ℕ × ℕ | p q.1 q.2}).preimage
      (f := fun x : W → ℕ ↦ (x a, x b)) ((continuous_apply a).prodMk (continuous_apply b))
  simp only [Initial, ofPred_and, ofPred_forall]
  exact (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
    h a b fun m n ↦ m = 0 → n = 0).inter (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
      isClosed_iInter fun _ ↦ h a b fun m n ↦ m = n → m = 0)

omit [WellFoundedLT W] in
/-- An initial sequence has a zero, since the index set is uncountable. -/
theorem exists_zero [Uncountable W] (x : Initial W) : ∃ a, x.val a = 0 := by
  by_contra! h
  have hi : Injective x.val := fun a b hab ↦ by
    by_contra hne
    exact h a (x.property.2 a b hne hab)
  exact not_countable (α := W) hi.countable

/-- The first zero of an initial sequence. -/
def rank [Uncountable W] (x : Initial W) : W :=
  wellFounded_lt.min {a | x.val a = 0} (exists_zero x)

theorem rank_zero [Uncountable W] (x : Initial W) {a : W} (h : rank x ≤ a) :
    x.val a = 0 := by
  have h0 : x.val (rank x) = 0 := wellFounded_lt.min_mem {a | x.val a = 0} (exists_zero x)
  rcases h.eq_or_lt with rfl | h
  · exact h0
  exact x.property.1 _ _ h h0

theorem rank_ne [Uncountable W] (x : Initial W) {a : W} (h : a < rank x) :
    x.val a ≠ 0 :=
  fun h0 ↦ wellFounded_lt.not_lt_min {a | x.val a = 0} h0 h

/-- Cut an initial sequence off at a smaller index. -/
def cut (x : Initial W) (d : W) : Initial W :=
  ⟨fun a ↦ if a < d then x.val a else 0, by
    refine ⟨fun a b hab h ↦ ?_, fun a b hab h ↦ ?_⟩
    · by_cases hb : b < d
      · simp only [hab.trans hb, hb, ite_true] at h ⊢
        exact x.property.1 a b hab h
      simp [hb]
    · by_cases ha : a < d
      · by_cases hb : b < d
        · simp only [ha, hb, ite_true] at h ⊢
          exact x.property.2 a b hab h
        simpa [hb] using h
      simp [ha]⟩

variable (hc : ∀ a : W, (Iio a).Countable) (hb : ∀ s : Set W, s.Countable → ∃ b, ∀ a ∈ s, a < b)

include hc in
/-- Every index is the first zero of some initial sequence. -/
theorem exists_rank [Uncountable W] (a : W) : ∃ x : Initial W, rank x = a := by
  classical
  have : Countable (Iio a) := (hc a).to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat (Iio a)
  let x : Initial W := ⟨fun b ↦ if h : b < a then e ⟨b, h⟩ + 1 else 0, by
    refine ⟨fun b c hbc h ↦ ?_, fun b c hbc h ↦ ?_⟩
    · by_cases hb : b < a
      · simp [hb] at h
      exact dite_eq_right fun hc ↦ hb (hbc.trans hc)
    · by_cases hb : b < a
      · by_cases hc : c < a
        · simp only [hb, hc, dite_true, Nat.add_right_cancel_iff] at h
          exact absurd (congrArg Subtype.val (he h)) hbc
        simp [hb, hc] at h
      simp [hb]⟩
  refine ⟨x, le_antisymm (le_of_not_gt fun h ↦ ?_) (le_of_not_gt fun h ↦ ?_)⟩
  · exact rank_ne x h (by simp [x])
  · have := rank_zero x le_rfl
    simp [x, h] at this

include hc hb in
/-- A function on finite sets of prescriptions has a closure point. -/
theorem exists_closed_point [Nonempty W] (f : Finset (W × ℕ) → W) :
    ∃ d, ∀ p : Finset (W × ℕ), (∀ q ∈ p, q.1 < d) → f p < d := by
  classical
  have h (a : W) : ∃ b, a < b ∧ ∀ p : Finset (W × ℕ), (∀ q ∈ p, q.1 < a) → f p < b := by
    have hs : {p : Finset (W × ℕ) | (p : Set (W × ℕ)) ⊆ Iio a ×ˢ Set.univ}.Countable :=
      by
      have := countable_ofPred_finite_subset ((hc a).prod (countable_univ (α := ℕ)))
      refine (this.preimage Finset.coe_injective).mono fun p hp ↦ ?_
      exact mem_preimage.mpr (mem_ofPred.mpr ⟨p.finite_toSet, hp⟩)
    obtain ⟨b, hb⟩ := hb _ ((hs.image f).insert a)
    exact ⟨b, hb a (mem_insert _ _), fun p hp ↦ hb _ (mem_insert_of_mem _
      (mem_image_of_mem f fun q hq ↦ ⟨hp q hq, mem_univ _⟩))⟩
  choose g hg hf using h
  let s : ℕ → W := fun n ↦ g^[n] (Classical.arbitrary W)
  have hs (n : ℕ) : s (n + 1) = g (s n) := iterate_succ_apply' _ _ _
  have hm : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ (hg _).trans_eq (hs n).symm
  have hu : {d | ∀ n, s n < d}.Nonempty := by
    obtain ⟨b, hb⟩ := hb _ (countable_range s)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  refine ⟨wellFounded_lt.min _ hu, fun p hp ↦ ?_⟩
  have hl {a : W} (ha : a < wellFounded_lt.min _ hu) : ∃ n, a ≤ s n := by
    by_contra! h
    exact wellFounded_lt.not_lt_min _ h ha
  have hn : ∃ n, ∀ q ∈ p, q.1 < s n := by
    induction p using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert q p _ ih =>
      obtain ⟨m, hm'⟩ := ih fun r hr ↦ hp r (Finset.mem_insert_of_mem hr)
      obtain ⟨n, hn⟩ := hl (hp q (Finset.mem_insert_self _ _))
      refine ⟨max m n + 1, fun r hr ↦ ?_⟩
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact hn.trans_lt (hm (by omega))
      · exact (hm' r hr).trans (hm (by omega))
  obtain ⟨n, hn⟩ := hn
  exact (hf (s n) p hn).trans ((hs n).symm.trans_lt
    (wellFounded_lt.min_mem {d | ∀ n, s n < d} hu (n + 1)))

include hc hb in
/-- The power of the discrete naturals by an order of type `ω₁` is not a D-space. -/
theorem not_d_of_order [Uncountable W] : ¬VanDouwenDSpace (W → ℕ) := by
  classical
  intro hd
  have hF : VanDouwenDSpace (Initial W) := hd.of_closedEmbedding
    isClosed_initial.isClosedEmbedding_subtypeVal
  obtain ⟨D, hDc, hDd, hD⟩ := hF (fun x ↦ {y | y.val (rank x) = 0}) fun x ↦
    ⟨rank_zero x le_rfl, (isOpen_discrete {0}).preimage
      ((continuous_apply (rank x)).comp continuous_subtypeVal)⟩
  have hlate (a : W) : ∃ x ∈ D, a ≤ rank x := by
    obtain ⟨y, hy⟩ := exists_rank hc a
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hD.symm ▸ mem_univ y)
    exact ⟨x, hx, hy ▸ le_of_not_gt fun h ↦ rank_ne y h hxy⟩
  let P (p : Finset (W × ℕ)) := ∃ x ∈ D, ∀ q ∈ p, x.val q.1 = q.2
  have : Nonempty W := inferInstance
  obtain ⟨d, hdc⟩ := exists_closed_point hc hb fun p ↦
    if h : P p then rank h.choose else Classical.arbitrary W
  obtain ⟨x, hxD, hx⟩ := hlate d
  let z := cut x d
  have hz : rank z = d := le_antisymm (le_of_not_gt fun h ↦ rank_ne z h (by simp [z, cut]))
    (le_of_not_gt fun h ↦ rank_ne x (h.trans_le hx) (by
      have := rank_zero z le_rfl
      change (if rank z < d then x.val (rank z) else 0) = 0 at this
      rwa [ite_eq_left h] at this))
  -- every neighbourhood of `z` contains a member of `D` of smaller rank
  have hacc (U : Set (Initial W)) (hU : U ∈ 𝓝 z) : ∃ y ∈ D, y ∈ U ∧ y ≠ z := by
    rw [nhds_subtype_eq_comap, nhds_pi] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨C, hC, t, ht, hCV⟩ := Filter.mem_pi.mp hV
    let p := (hC.toFinset.filter (· < d)).image fun a ↦ (a, x.val a)
    have hp : P p := ⟨x, hxD, by simp [p]⟩
    have hr := hdc p (by simp +contextual [p])
    simp only [hp, dite_true] at hr
    refine ⟨hp.choose, hp.choose_spec.1, hVU (hCV fun a ha ↦ ?_), fun h ↦ ?_⟩
    · have : hp.choose.val a = z.val a := by
        by_cases had : a < d
        · have := hp.choose_spec.2 (a, x.val a) (by simp [p, ha, had])
          simpa [z, cut, had] using this
        · rw [rank_zero hp.choose (hr.le.trans (not_lt.mp had)),
            rank_zero z (hz.trans_le (not_lt.mp had))]
      rw [this]
      exact mem_of_mem_nhds (ht a)
    · exact (h ▸ hr).ne hz
  by_cases hzD : z ∈ D
  · obtain ⟨U, hU, hUD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hDd z hzD
    obtain ⟨y, hy, hyU, hne⟩ := hacc U (hU.mem_nhds (hUD.symm ▸ mem_singleton z :
      z ∈ U ∩ D).1)
    exact hne (hUD ▸ ⟨hyU, hy⟩ : y ∈ ({z} : Set (Initial W)))
  · obtain ⟨y, hy, hyU, -⟩ := hacc Dᶜ (hDc.isOpen_compl.mem_nhds hzD)
    exact hyU hy

end Order

/-- No uncountable power of the discrete naturals is a D-space. -/
theorem naturals {I : Type} [Uncountable I] : ¬VanDouwenDSpace (I → ℕ) := by
  have h : #PaperOmegaStar.OmegaOne ≤ #I := by
    rw [mk_ord_toType]
    exact aleph_one_le_iff.mpr aleph0_lt_mk
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp h
  obtain ⟨g, hg⟩ := pad e
  have : Uncountable PaperOmegaStar.OmegaOne :=
    not_countable_iff.mp PaperOmegaStar.omegaOne_uncountable
  exact fun hd ↦ not_d_of_order PaperOmegaStar.omegaOne_iio_countable
    (fun s hs ↦ PaperOmegaStar.omegaOne_countable_bdd s hs) (hd.of_closedEmbedding hg)

end TopologyByExample.WideDiscrete
