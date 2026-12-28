/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.GchNoUniverse
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.OpenProblems.Resolved.IWeightDensity
import TopologyByExample.OpenProblems.Resolved.MarkedFunctions

/-!
# The `i`-weight, the spread and `d`-separable function spaces

Let `X` be a Tychonoff space whose `i`-weight `κ` is at most its spread. If `X` has a discrete
subspace of size `κ`, or if `κ` is singular, then `C_p(X)` is `d`-separable. Hence `C_p(X)` is
`d`-separable in each case if there are no weakly inaccessible cardinals, and in particular if the
generalized continuum hypothesis holds and there are no inaccessible cardinals.

That `C_p(X)` is `d`-separable if `X` has a discrete subspace of size `κ` is due to V. V. Tkachuk.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

public section

namespace TopologyByExample.OpenProblems.Resolved.SpreadDSeparable

open LeastUniverse (IsUniverseIn)

variable {X : Type} [TopologicalSpace X]

/-- Distinct representatives of large sets indexed by a well-ordered set. -/
private theorem exists_representatives {W : Type} [LinearOrder W] [WellFoundedLT W] {Y : Type}
    (D : W → Set Y) (hD : ∀ w, #(Iio w) < #(D w)) : ∃ q : W → Y, Injective q ∧ ∀ w, q w ∈ D w := by
  have hex (w : W) (r : Iio w → Y) : ∃ y ∈ D w, y ∉ range r := by
    by_contra! hn
    exact ((mk_le_mk_of_subset hn).trans mk_range_le).not_gt (hD w)
  choose c hcD hcr using hex
  let q : W → Y := WellFounded.fix (wellFounded_lt (α := W)) fun w rec ↦
    c w fun v ↦ rec v.val v.property
  have hq (w : W) : q w = c w fun v ↦ q v.val := WellFounded.fix_eq _ _ _
  have hne {v w : W} (h : v < w) : q v ≠ q w := fun he ↦
    hcr w (fun v ↦ q v.val) ⟨⟨v, h⟩, he.trans (hq w)⟩
  refine ⟨q, fun v w h ↦ ?_, fun w ↦ hq w ▸ hcD w _⟩
  rcases lt_trichotomy v w with h' | h' | h'
  · exact (hne h' h).elim
  · exact h'
  · exact (hne h' h.symm).elim

/-- Initial segments of the initial ordinal of a cardinal are small. -/
private theorem mk_Iic_lt {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (e : κ.ord.ToType) : #(Iic e) < κ := by
  have h1 : #(Iio e) < κ :=
    (mk_Iio_lt e (by rw [mk_ord_toType, Ordinal.type_toType])).trans_eq (mk_ord_toType κ)
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_lt_of_lt hκ h1 (one_lt_aleph0.trans_le hκ))

/-- **Many discrete sets.** Let `κ` be the size of a dense set of bounded functions. The space
`C_p(X)` is `d`-separable if there are discrete sets of sizes `σ a`, such that for each cardinal
`c < κ` infinitely many of the numbers `σ a` are greater than `c`, and a discrete set of twice as
many points as there are indices `a`. -/
private theorem isDSeparable_of_sizes [T35Space X] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {g : κ.ord.ToType → CpSpace X} (hg : DenseRange g) (hb : ∀ e, ∃ n : ℕ, ∀ x, |(g e).val x| ≤ n)
    {S : Type} (σ : S → Cardinal.{0}) (hA : ∃ A : Set X, IsDiscrete A ∧ #(S × Bool) ≤ #A)
    (hD : ∀ a, ∃ D : Set X, IsDiscrete D ∧ σ a ≤ #D)
    (hinf : ∀ c < κ, {a | max c ℵ₀ < σ a}.Infinite) : QagtPartQ2.IsDSeparable (CpSpace X) := by
  obtain ⟨A, hA, hSA⟩ := hA
  obtain ⟨j⟩ := (le_def _ _).mp hSA
  choose D hD hσ using hD
  choose O hO hOA using isDiscrete_iff_forall_mem_exists_isOpen.mp hA
  have key (a : S) : ∃ (p : X) (U : Set X) (E : Set X), (∃ i, p = j (a, i)) ∧ IsOpen U ∧ p ∈ U ∧
      (∀ x ∈ A, x ∈ U → x = p) ∧ E ⊆ D a ∧ Disjoint U E ∧ (ℵ₀ ≤ σ a → σ a ≤ #E) := by
    have hne : (j (a, true)).val ≠ (j (a, false)).val := fun h ↦ by
      have h1 := j.injective (Subtype.ext h)
      simp at h1
    obtain ⟨V, V', hV, hV', hp, hp', hVV⟩ := t2_separation hne
    let U (i : Bool) (V : Set X) : Set X := O _ (j (a, i)).property ∩ V
    have hU (i : Bool) (V : Set X) (hp : (j (a, i)).val ∈ V) : (j (a, i)).val ∈ U i V ∧
        ∀ x ∈ A, x ∈ U i V → x = j (a, i) := by
      have h1 := hOA _ (j (a, i)).property
      refine ⟨⟨(h1 ▸ mem_singleton _ : _ ∈ O _ (j (a, i)).property ∩ A).1, hp⟩, fun x hx h ↦ ?_⟩
      have h2 : x ∈ O _ (j (a, i)).property ∩ A := ⟨h.1, hx⟩
      rwa [h1] at h2
    by_cases h : ℵ₀ ≤ σ a → σ a ≤ #(D a \ V : Set X)
    · exact ⟨j (a, true), U true V, D a \ V, ⟨_, rfl⟩, (hO _ _).inter hV, (hU true V hp).1,
        (hU true V hp).2, sdiff_subset, disjoint_left.mpr fun x h h' ↦ h'.2 h.2, h⟩
    · push Not at h
      refine ⟨j (a, false), U false V', D a \ V', ⟨_, rfl⟩, (hO _ _).inter hV',
        (hU false V' hp').1, (hU false V' hp').2, sdiff_subset,
        disjoint_left.mpr fun x h h' ↦ h'.2 h.2, fun h0 ↦ ?_⟩
      by_contra! hlt
      have hsub : D a ⊆ (D a \ V : Set X) ∪ (D a \ V' : Set X) := fun x hx ↦ by
        by_cases hxV : x ∈ V
        · exact .inr ⟨hx, disjoint_left.mp hVV hxV⟩
        · exact .inl ⟨hx, hxV⟩
      exact (((hσ a).trans (mk_le_mk_of_subset hsub)).trans (mk_union_le _ _)).not_gt
        (add_lt_of_lt h0 h.2 hlt)
  choose p U E hp hU hpU hUA hED hUE hσE using key
  have hUp (a b) (h : p b ∈ U a) : b = a := by
    obtain ⟨i, hi⟩ := hp a
    obtain ⟨i', hi'⟩ := hp b
    have h1 := hUA a (p b) (hi' ▸ (j (b, i')).property) h
    rw [hi, hi'] at h1
    exact congrArg Prod.fst (j.injective (Subtype.ext h1))
  have hIic (e : κ.ord.ToType) : #(Iic e) < κ := mk_Iic_lt hκ e
  let s (c : κ.ord.ToType × ℕ) : S := (hinf _ (hIic c.1)).natEmbedding _ c.2
  have hs (c) : max #(Iic c.1) ℵ₀ < σ (s c) :=
    ((hinf _ (hIic c.1)).natEmbedding _ c.2).property
  obtain ⟨q, hq, hqE⟩ := exists_representatives (W := κ.ord.ToType ×ₗ ℕ)
    (fun w ↦ E (s (ofLex w))) fun w ↦ by
      have h1 := hs (ofLex w)
      refine lt_of_le_of_lt ?_ (h1.trans_le (hσE _ ((le_max_right _ _).trans h1.le)))
      have h2 : MapsTo ofLex (Iio w) (Iic (ofLex w).1 ×ˢ (univ : Set ℕ)) := fun v hv ↦
        ⟨(Prod.Lex.lt_iff.mp hv).elim (fun h ↦ h.le) fun h ↦ h.1.le, mem_univ _⟩
      calc #(Iio w) ≤ #(Iic (ofLex w).1 ×ˢ (univ : Set ℕ) : Set (κ.ord.ToType × ℕ)) :=
            mk_le_of_injective (f := h2.restrict) (h2.restrict_inj.mpr ofLex.injective.injOn)
        _ ≤ max #(Iic (ofLex w).1) ℵ₀ := by
            rw [mk_setProd, mk_univ, mk_nat]
            exact mul_le_max_of_aleph0_le_right le_rfl
  exact isDSeparable_of_marks hg hb hU hpU hUp (fun a ↦ (hD a).mono (hED a)) hUE (s := s)
    (fun e i i' h ↦ ((hinf _ (hIic e)).natEmbedding _).injective (Subtype.ext h))
    (q := fun c ↦ q (toLex c)) (hq.comp toLex.injective) fun c ↦ hqE (toLex c)

/-- **The `i`-weight and the spread.** If the `i`-weight of `X` is at most the spread and there is
no uncountable regular limit cardinal, then `C_p(X)` is `d`-separable. -/
theorem isDSeparable_of_no_regular_limit [T35Space X]
    (hreg : ∀ κ : Cardinal.{0}, ℵ₀ < κ → Order.IsSuccLimit κ → ¬ κ.IsRegular)
    (h : QagtPartQ2.topIWeight X ≤ topSpread X) : QagtPartQ2.IsDSeparable (CpSpace X) := by
  rcases le_or_gt (QagtPartQ2.topIWeight X) ℵ₀ with h0 | h0
  · obtain ⟨ι, g, _, hι, hg, -⟩ := exists_dense_family le_rfl h0
    have : Countable ι := mk_le_aleph0_iff.mp hι
    obtain ⟨e, he⟩ := exists_surjective_nat ι
    refine ⟨fun n ↦ {g (e n)}, fun n ↦ subsingleton_singleton.isDiscrete, hg.mono ?_⟩
    rintro _ ⟨i, rfl⟩
    obtain ⟨n, rfl⟩ := he i
    exact mem_iUnion.mpr ⟨n, rfl⟩
  set κ := QagtPartQ2.topIWeight X with hκ
  obtain ⟨ι, g₀, hne, hι, hg₀, hb₀⟩ := exists_dense_family h0.le hκ.ge
  obtain ⟨u, hu⟩ : ∃ u : κ.ord.ToType → ι, Surjective u := by
    obtain ⟨i⟩ := (le_def _ _).mp (hι.trans_eq (mk_ord_toType κ).symm)
    exact ⟨invFun i, invFun_surjective i.injective⟩
  have hg : DenseRange (g₀ ∘ u) := by rwa [DenseRange, hu.range_comp]
  by_cases hex : ∃ D : Set X, IsDiscrete D ∧ κ ≤ #D
  · obtain ⟨D, hD, hκD⟩ := hex
    refine isDSeparable_of_sizes h0.le hg (fun e ↦ hb₀ (u e)) (S := ℕ) (fun _ ↦ κ)
      ⟨D, hD, mk_le_aleph0.trans (h0.le.trans hκD)⟩ (fun _ ↦ ⟨D, hD, hκD⟩) fun c hc ↦ ?_
    rw [show {_a : ℕ | max c ℵ₀ < κ} = univ from eq_univ_of_forall fun _ ↦ max_lt hc h0]
    exact infinite_univ
  push Not at hex
  have hlt {c : Cardinal.{0}} (hc : c < κ) : ∃ D : Set X, IsDiscrete D ∧ c < #D := by
    obtain ⟨_, ⟨D, hD, rfl⟩, hcD⟩ := exists_lt_of_lt_csSup' (hc.trans_le h)
    exact ⟨D, hD, hcD⟩
  have hsucc {c : Cardinal.{0}} (hc : c < κ) : Order.succ c < κ := by
    obtain ⟨D, hD, hcD⟩ := hlt hc
    exact (Order.succ_le_of_lt hcD).trans_lt (hex D hD)
  have hlim : Order.IsSuccLimit κ :=
    ⟨fun hm ↦ (hm.not_lt h0).elim, fun c hc ↦ (hsucc hc.lt).ne hc.succ_eq⟩
  have hcof : κ.ord.cof < κ := by
    by_contra! hc
    exact hreg κ h0 hlim ⟨h0.le, hc⟩
  obtain ⟨S, f, hS, hf⟩ : ∃ (S : Type) (f : S → Cardinal.{0}), #S < κ ∧
      (∀ a, f a < κ) ∧ ∀ c < κ, ∃ a, c < f a := by
    obtain ⟨S, hS, hSc⟩ := Order.exists_cof_eq κ.ord.ToType
    have hSκ : #S < κ := by rwa [hSc, Ordinal.cof_toType]
    refine ⟨S, fun a ↦ #(Iic a.val), hSκ, fun a ↦ mk_Iic_lt h0.le _, fun c hc ↦ ?_⟩
    by_contra! hn
    have h1 : (univ : Set κ.ord.ToType) ⊆ ⋃ a : S, Iic a.val := fun x _ ↦ by
      obtain ⟨a, ha, hxa⟩ := hS x
      exact mem_iUnion.mpr ⟨⟨a, ha⟩, hxa⟩
    have h2 := ((mk_le_mk_of_subset h1).trans (mk_iUnion_le _)).trans
      (mul_le_mul_right (ciSup_le' hn) #S)
    rw [mk_univ, mk_ord_toType] at h2
    exact h2.not_gt (mul_lt_of_lt h0.le hSκ hc)
  have hSB : #(S × Bool) < κ := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt h0.le hS (mk_lt_aleph0.trans h0)
  refine isDSeparable_of_sizes h0.le hg (fun e ↦ hb₀ (u e)) f ?_ (fun a ↦ ?_) fun c hc hfin ↦ ?_
  · obtain ⟨A, hA, hSA⟩ := hlt hSB
    exact ⟨A, hA, hSA.le⟩
  · obtain ⟨D, hD, hfD⟩ := hlt (hf.1 a)
    exact ⟨D, hD, hfD.le⟩
  · have hb : ∃ b < κ, ∀ a ∈ {a | max c ℵ₀ < f a}, f a ≤ b := by
      refine ⟨hfin.toFinset.sup f, (Finset.sup_lt_iff (bot_lt_iff_ne_bot.mpr fun h ↦ ?_)).mpr
        fun a _ ↦ hf.1 a, fun a ha ↦ Finset.le_sup (hfin.mem_toFinset.mpr ha)⟩
      exact not_lt_bot (h ▸ h0)
    obtain ⟨b, hb, hfb⟩ := hb
    obtain ⟨a, ha⟩ := hf.2 _ (max_lt (max_lt hc h0) hb)
    exact ((hfb a ((le_max_left _ _).trans_lt ha)).trans_lt
      ((le_max_right _ _).trans_lt ha)).false

/-- **TBE-OP-3512, the positive side.** If the generalized continuum hypothesis holds and there are
no inaccessible cardinals, then `C_p(X)` is `d`-separable for each Tychonoff space `X` whose
`i`-weight is at most its spread. -/
theorem op3512 : (Cardinals.GCH.{0} ∧ ¬∃ U : ZFSet.{0}, IsUniverseIn univ U) →
    QagtPartQ2.TkachukIWeightLeSpreadImpliesCpDSeparable := by
  rintro ⟨hG, hU⟩ X _ hX h
  refine isDSeparable_of_no_regular_limit (fun κ h0 hlim hreg ↦ hU ?_) h
  refine ⟨_, MeasurableUniverse.isUniverse ⟨h0, hreg.le_cof_ord, fun c hc ↦ ?_⟩⟩
  exact ((power_le_power_left two_ne_zero (le_max_left c ℵ₀)).trans_eq
    (hG _ (le_max_right _ _))).trans_lt (hlim.succ_lt (max_lt hc h0))

end TopologyByExample.OpenProblems.Resolved.SpreadDSeparable
