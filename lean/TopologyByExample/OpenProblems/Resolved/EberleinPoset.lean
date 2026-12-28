/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.Theorems.TinyBundle004

/-!
# Thinning a family of functions vanishing at infinity under Martin's axiom

Let `f α`, for `α < ω₁`, be real functions on a set `Γ` such that every set `{γ | ε ≤ |f α γ|}` with
`ε > 0` is finite. A condition consists of a finite set of indices `α` and a finite set of promises
"`f α γ` does not belong to the rational interval `J`", where the closure of `J` does not contain
zero. The finiteness assumption makes this poset ccc. Under `MA(ℵ₁)` a sufficiently generic filter
gives an uncountable set `S` of indices such that, for each `γ` in a prescribed set of size at most
`ℵ₁`, the values `f α γ` with `α ∈ S` form a nowhere dense set of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EberleinMartin

open SetTheory

variable {Γ : Type}

/-- The open interval with the given rational end points. -/
def box (t : Γ × ℚ × ℚ) : Set ℝ := Ioo (t.2.1 : ℝ) t.2.2

/-- A finite set of indices together with finitely many promises that values are avoided. -/
structure Cond (f : OmegaOne → Γ → ℝ) where
  /-- The indices. -/
  s : Finset OmegaOne
  /-- The promises: a coordinate and a rational interval. -/
  h : Finset (Γ × ℚ × ℚ)
  /-- The two end points of a promised interval have the same sign. -/
  pos : ∀ t ∈ h, 0 < t.2.1 * t.2.2
  /-- The promises are kept. -/
  avoid : ∀ α ∈ s, ∀ t ∈ h, f α t.1 ∉ box t

namespace Cond

variable {f : OmegaOne → Γ → ℝ}

instance : Preorder (Cond f) where
  le p q := p.s ⊆ q.s ∧ p.h ⊆ q.h
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, h.2.trans h'.2⟩

/-- The condition with one index and no promise. -/
def point (α : OmegaOne) : Cond f := ⟨{α}, ∅, by simp, by simp⟩

theorem compatible {p q : Cond f} (h : ∀ α ∈ p.s, ∀ t ∈ q.h, f α t.1 ∉ box t)
    (h' : ∀ α ∈ q.s, ∀ t ∈ p.h, f α t.1 ∉ box t) : Compatible p q := by
  classical
  refine ⟨⟨p.s ∪ q.s, p.h ∪ q.h, fun t ht ↦ ?_, fun α hα t ht ↦ ?_⟩,
    ⟨Finset.subset_union_left, Finset.subset_union_left⟩,
    ⟨Finset.subset_union_right, Finset.subset_union_right⟩⟩
  · exact (Finset.mem_union.1 ht).elim (p.pos t) (q.pos t)
  · rcases Finset.mem_union.1 hα with hα | hα <;> rcases Finset.mem_union.1 ht with ht | ht
    · exact p.avoid α hα t ht
    · exact h α hα t ht
    · exact h' α hα t ht
    · exact q.avoid α hα t ht

/-- The promised intervals of a condition keep a positive distance from zero. -/
theorem exists_gap (p : Cond f) :
    ∃ n : ℕ, ∀ t ∈ p.h, ∀ y ∈ box t, 1 / ((n : ℝ) + 1) ≤ |y| := by
  have hone : ∀ t ∈ p.h, ∃ n : ℕ, ∀ y ∈ box t, 1 / ((n : ℝ) + 1) ≤ |y| := by
    intro t ht
    have hp := p.pos t ht
    rcases mul_pos_iff.1 hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < t.2.1 by exact_mod_cast h1)
      exact ⟨n, fun y hy ↦ (hn.trans hy.1).le.trans (le_abs_self y)⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < -(t.2.2 : ℝ) by
        have : (t.2.2 : ℝ) < 0 := by exact_mod_cast h2
        linarith)
      exact ⟨n, fun y hy ↦ (hn.trans (neg_lt_neg hy.2)).le.trans (neg_le_abs y)⟩
  choose! n hn using hone
  refine ⟨p.h.sup n, fun t ht y hy ↦ le_trans ?_ (hn t ht y hy)⟩
  have : n t ≤ p.h.sup n := Finset.le_sup ht
  exact one_div_le_one_div_of_le (by positivity) (by gcongr)

theorem countable_finsets {R : Finset Γ} :
    {h : Finset (Γ × ℚ × ℚ) | ∀ t ∈ h, t.1 ∈ R}.Countable := by
  have h0 : ((R : Set Γ) ×ˢ (univ : Set (ℚ × ℚ))).Countable :=
    R.countable_toSet.prod countable_univ
  refine ((countable_ofPred_finite_subset h0).preimage_of_injOn
    (f := fun h : Finset (Γ × ℚ × ℚ) ↦ (h : Set (Γ × ℚ × ℚ)))
    Finset.coe_injective.injOn).mono fun h hh ↦ ?_
  exact ⟨h.finite_toSet, fun t ht ↦ ⟨hh t ht, mem_univ _⟩⟩

/-- The poset satisfies the countable chain condition. -/
theorem ccc (hf : ∀ (α : OmegaOne) (ε : ℝ), 0 < ε → {γ | ε ≤ |f α γ|}.Finite) :
    CCC (Cond f) := by
  classical
  intro A hA
  by_contra hc
  let F : Cond f → Finset Γ := fun p ↦ p.h.image Prod.fst
  have hS : ℵ₁ ≤ #A := by
    rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hc
  obtain ⟨T, hTA, hT, R, -, hdis⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hS F
  have hTc : ¬ T.Countable := by
    rw [← le_aleph0_iff_set_countable, not_le]
    exact aleph0_lt_aleph_one.trans_le hT
  choose n hn using exists_gap (f := f)
  -- thin the family so that the promises over the root agree
  let φ : Cond f → Finset (Γ × ℚ × ℚ) × ℕ := fun p ↦ (p.h.filter fun t ↦ t.1 ∈ R, n p)
  obtain ⟨y, hy⟩ : ∃ y, ¬ {p ∈ T | φ p = y}.Countable := by
    by_contra hall
    push Not at hall
    have hY : ({h : Finset (Γ × ℚ × ℚ) | ∀ t ∈ h, t.1 ∈ R} ×ˢ (univ : Set ℕ)).Countable :=
      countable_finsets.prod countable_univ
    refine hTc ((hY.biUnion (t := fun y _ ↦ {p ∈ T | φ p = y}) fun y _ ↦ hall y).mono fun p hp ↦ ?_)
    exact mem_iUnion₂.2 ⟨φ p, ⟨fun t ht ↦ (Finset.mem_filter.1 ht).2, mem_univ _⟩, hp, rfl⟩
  let T' := {p ∈ T | φ p = y}
  let H : Cond f → Set Γ := fun p ↦ ⋃ α ∈ p.s, {γ | 1 / ((y.2 : ℝ) + 1) ≤ |f α γ|}
  have hH (p : Cond f) : (H p).Finite :=
    p.s.finite_toSet.biUnion fun α _ ↦ hf α _ (by positivity)
  let bad : Cond f → Set (Cond f) := fun p ↦ ⋃ γ ∈ H p, {q ∈ T' | γ ∈ F q \ R}
  have hbad (p : Cond f) : (bad p).Finite := by
    refine (hH p).biUnion fun γ _ ↦ Set.Subsingleton.finite ?_
    intro q hq q' hq'
    by_contra hne
    exact Finset.disjoint_left.1 (hdis hq.1.1 hq'.1.1 hne) hq.2 hq'.2
  have hhalf {p q : Cond f} (hp : p ∈ T') (hq : q ∈ T') (hpq : q ∉ bad p) :
      ∀ α ∈ p.s, ∀ t ∈ q.h, f α t.1 ∉ box t := by
    intro α hα t ht hmem
    by_cases hR : t.1 ∈ R
    · have h1 : t ∈ (φ q).1 := Finset.mem_filter.2 ⟨ht, hR⟩
      rw [hq.2, ← hp.2] at h1
      exact p.avoid α hα t (Finset.mem_filter.1 h1).1 hmem
    · refine hpq (mem_biUnion (x := t.1) (mem_biUnion hα ?_)
        ⟨hq, Finset.mem_sdiff.2 ⟨Finset.mem_image_of_mem _ ht, hR⟩⟩)
      have h2 : n q = y.2 := congrArg Prod.snd hq.2
      have := hn q t ht _ hmem
      rwa [h2] at this
  have hinf : T'.Infinite := fun h ↦ hy h.countable
  let u := hinf.natEmbedding
  obtain ⟨q, hq, hqu⟩ : ∃ q ∈ T', q ∉ ⋃ i : ℕ, insert (u i : Cond f) (bad (u i)) := by
    by_contra hall
    push Not at hall
    exact hy ((countable_iUnion fun i ↦ ((hbad (u i)).insert _).countable).mono hall)
  simp only [mem_iUnion, not_exists, mem_insert_iff, not_or] at hqu
  obtain ⟨i, hi⟩ : ∃ i : ℕ, (u i : Cond f) ∉ bad q := by
    by_contra hall
    push Not at hall
    refine infinite_univ (((hbad q).preimage (f := fun i : ℕ ↦ (u i : Cond f)) ?_).subset
      fun i _ ↦ hall i)
    exact (Subtype.val_injective.comp u.injective).injOn
  have hui : (u i : Cond f) ∈ T' := (u i).property
  exact hA _ (hTA hui.1) _ (hTA hq.1) (Ne.symm (hqu i).1)
    (compatible (hhalf hui hq (hqu i).2) (hhalf hq hui hi))

/-- Promises about a given coordinate and inside a given interval are dense. -/
theorem exists_le_promise (p : Cond f) (γ : Γ) {a b : ℚ} (hab : a < b) :
    ∃ q : Cond f, p ≤ q ∧ ∃ c d : ℚ, a ≤ c ∧ c < d ∧ d ≤ b ∧ (γ, c, d) ∈ q.h := by
  classical
  let V : Finset ℝ := insert 0 (p.s.image fun α ↦ f α γ)
  have hinf : (Ioo (a : ℝ) b \ V).Nonempty :=
    ((Ioo_infinite (show (a : ℝ) < b by exact_mod_cast hab)).sdiff V.finite_toSet).nonempty
  obtain ⟨y, hy⟩ := hinf
  have ho : IsOpen (Ioo (a : ℝ) b \ V) := isOpen_Ioo.sdiff V.finite_toSet.isClosed
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ho y hy
  rw [Real.ball_eq_Ioo] at hball
  obtain ⟨c, hc1, hc2⟩ := exists_rat_btwn (show y - ε < y by linarith)
  obtain ⟨d, hd1, hd2⟩ := exists_rat_btwn (show y < y + ε by linarith)
  have hcd : c < d := by exact_mod_cast hc2.trans hd1
  have hsub : Icc (c : ℝ) d ⊆ Ioo (a : ℝ) b \ V := fun z hz ↦
    hball ⟨hc1.trans_le hz.1, hz.2.trans_lt hd2⟩
  have hc := hsub (left_mem_Icc.2 (hc2.trans hd1).le)
  have hd := hsub (right_mem_Icc.2 (hc2.trans hd1).le)
  have hpos : 0 < c * d := by
    by_contra hn
    refine (hsub (a := (0 : ℝ)) ?_).2 (by simp [V])
    push Not at hn
    rcases mul_nonpos_iff.1 hn with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact absurd (hcd.trans_le h2) (not_lt.2 h1)
    · exact ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩
  refine ⟨⟨p.s, insert (γ, c, d) p.h, fun t ht ↦ ?_, fun α hα t ht ↦ ?_⟩,
    ⟨subset_rfl, Finset.subset_insert _ _⟩, c, d, by exact_mod_cast hc.1.1.le, hcd,
    by exact_mod_cast hd.1.2.le, Finset.mem_insert_self _ _⟩
  · rcases Finset.mem_insert.1 ht with rfl | ht
    · exact hpos
    · exact p.pos t ht
  · rcases Finset.mem_insert.1 ht with rfl | ht
    · intro hmem
      exact (hsub (Ioo_subset_Icc_self hmem)).2 (by
        simp only [V, Finset.coe_insert, Finset.coe_image]
        exact Or.inr ⟨α, hα, rfl⟩)
    · exact p.avoid α hα t ht

end Cond

/-- Under `MA(ℵ₁)`, an uncountable set of indices for which all the coordinate sets are nowhere
dense. -/
theorem exists_thin (hMA : MartinsAxiomKappa ℵ₁) {f : OmegaOne → Γ → ℝ}
    (hf : ∀ (α : OmegaOne) (ε : ℝ), 0 < ε → {γ | ε ≤ |f α γ|}.Finite) {Γ₀ : Set Γ}
    (hΓ₀ : #Γ₀ ≤ ℵ₁) :
    ∃ S : Set OmegaOne, ¬ S.Countable ∧ ∀ γ ∈ Γ₀, ∀ a b : ℝ, a < b →
      ∃ c d : ℝ, a ≤ c ∧ c < d ∧ d ≤ b ∧ ∀ α ∈ S, f α γ ∉ Ioo c d := by
  have hccc := Cond.ccc hf
  obtain ⟨q, hq⟩ := exists_forall_ge_uncountable_compatible hccc (Cond.point (f := f))
  have : Nonempty (Ici q) := ⟨⟨q, le_refl q⟩⟩
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  let D₁ : OmegaOne → Set (Ici q) := fun β ↦ {r | ∃ α, β ≤ α ∧ α ∈ r.val.s}
  let D₂ : Γ₀ × {p : ℚ × ℚ // p.1 < p.2} → Set (Ici q) := fun t ↦
    {r | ∃ c d : ℚ, t.2.val.1 ≤ c ∧ c < d ∧ d ≤ t.2.val.2 ∧ ((t.1 : Γ), c, d) ∈ r.val.h}
  have hcof : ∀ d ∈ range D₁ ∪ range D₂, IsCofinal d := by
    rintro _ (⟨β, rfl⟩ | ⟨⟨γ, ⟨⟨a, b⟩, hab⟩⟩, rfl⟩) r
    · obtain ⟨α, hα, hrα⟩ : ∃ α, Compatible r.val (Cond.point α) ∧ β ≤ α := by
        by_contra h
        push Not at h
        exact hq r.val r.property ((OmegaOne.countable_Iio β).mono fun α hα ↦ h α hα)
      obtain ⟨u, hru, hsu⟩ := hα
      exact ⟨⟨u, r.property.trans hru⟩, ⟨α, hrα, hsu.1 (Finset.mem_singleton_self α)⟩, hru⟩
    · obtain ⟨u, hru, hu⟩ := r.val.exists_le_promise γ hab
      exact ⟨⟨u, r.property.trans hru⟩, hu, hru⟩
  have hcard : #(range D₁ ∪ range D₂ : Set (Set (Ici q))) ≤ ℵ₁ := by
    have h2 : #(Γ₀ × {p : ℚ × ℚ // p.1 < p.2}) ≤ ℵ₁ := by
      rw [mk_prod, lift_id, lift_id]
      calc #Γ₀ * #{p : ℚ × ℚ // p.1 < p.2} ≤ ℵ₁ * ℵ₁ :=
            mul_le_mul' hΓ₀ (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
        _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
    refine (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hO.le)
      (mk_range_le.trans h2)).trans ?_)
    rw [add_eq_self aleph0_lt_aleph_one.le]
  obtain ⟨G, ⟨-, hGdir, -⟩, hGD⟩ :=
    (martinsAxiomKappa_iff_cofinal _).1 hMA (Ici q) (ccc_Ici hccc q) _ hcof hcard
  refine ⟨{α | ∃ r ∈ G, α ∈ r.val.s}, fun hc ↦ ?_, fun γ hγ a b hab ↦ ?_⟩
  · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨β, hβ⟩ := exists_gt b
    obtain ⟨r, hrG, α, hα, hr⟩ := hGD _ (Or.inl ⟨β, rfl⟩)
    exact absurd (hb ⟨r, hrG, hr⟩) (not_le_of_gt (hβ.trans_le hα))
  · obtain ⟨a', ha1, ha2⟩ := exists_rat_btwn hab
    obtain ⟨b', hb1, hb2⟩ := exists_rat_btwn ha2
    obtain ⟨r, hrG, c, d, hac, hcd, hdb, hr⟩ :=
      hGD _ (Or.inr ⟨(⟨γ, hγ⟩, ⟨(a', b'), by exact_mod_cast hb1⟩), rfl⟩)
    refine ⟨c, d, ha1.le.trans (by exact_mod_cast hac), by exact_mod_cast hcd,
      le_trans (by exact_mod_cast hdb) hb2.le, ?_⟩
    rintro α ⟨r', hr'G, hα⟩
    obtain ⟨u, -, hru, hr'u⟩ := hGdir r hrG r' hr'G
    exact u.val.avoid α (hr'u.1 hα) _ (hru.2 hr)

end TopologyByExample.OpenProblems.Resolved.EberleinMartin
