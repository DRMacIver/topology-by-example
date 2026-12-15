/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Bound
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Internal.Functions
public import TopologyByExample.Forcing.Preservation

/-!
# Countable closure of the poset of initial segments, and the `ω₁`-chain builder

* the function of tops of a chain `c : ζ → P` lies in `M`;
* `sqPoset M` is `σ`-closed;
* the chain builder `exists_omega1_chain` (to be added).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `y` is the top of the function `v` with successor-ordinal domain, expressed by `∈`-bounded
quantifiers over `M`. -/
def TopRel (M : Set ZFSet.{u}) (v y : ZFSet.{u}) : Prop :=
  y ∈ dom v ∧ ∀ z ∈ M, z ∈ dom v → z ∈ y ∨ z = y

theorem topRel_iff {v y : ZFSet.{u}} (hv : IsSqCond M v) : TopRel M v y ↔ y = sqTop v := by
  constructor
  · rintro ⟨hy, hall⟩
    have hsM : sqTop v ∈ M := TransitiveModel.trans aleph2In_mem hv.top_mem
    rcases hv.mem_dom_iff.mp hy with h | h
    · exact h
    · rcases hall (sqTop v) hsM (hv.mem_dom_iff.mpr (Or.inl rfl)) with h' | h'
      · exact (ZFSet.mem_asymm h h').elim
      · exact h'.symm
  · rintro rfl
    refine ⟨hv.mem_dom_iff.mpr (Or.inl rfl), fun z _ hz => ?_⟩
    rcases hv.mem_dom_iff.mp hz with h | h
    · exact Or.inr h
    · exact Or.inl h

theorem definablePred_topRel (i j : ℕ) :
    DefinablePred M (fun ρ => TopRel M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopRel M (ρ 0) (ρ 1)) :=
    ((Delta0Pred.mem_dom hT hNe 1 0).toDefinable.and
      (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
        (((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2)).toDefinable))
        )).of_iff fun _ _ => by
      simp only [TopRel, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

/-- The function of tops of a chain of conditions lies in `M`. -/
theorem exists_top_function {ζ c : ZFSet.{u}} (hζ : ζ ∈ aleph2In M) (hcM : c ∈ M)
    (hc : ZFSet.IsFunc ζ (sqCondSet M) c) :
    ∃ t ∈ M, ZFSet.IsFunc ζ (aleph2In M) t ∧ ∀ η ∈ ζ, apply t η = sqTop (apply c η) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hζM : ζ ∈ M := hT aleph2In_mem hζ
  have hΦ : Definable1 M (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y) :=
    (DefinablePred.bex_const hT hζM (DefinablePred.bex_const hT aleph2In_mem
      (DefinablePred.bex_const hT (ran_mem hcM)
        ((Delta0Pred.isPair hT hNe 2 1 3).toDefinable.and
          ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).toDefinable.and
            (definablePred_topRel 0 1)))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  let t := ZFSet.sep (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y)
    (ZFSet.prod ζ (aleph2In M))
  have htM : t ∈ M := TransitiveModel.sep_mem_of_definable hΦ
    (TransitiveModel.prod_mem hζM aleph2In_mem)
  have hcF := isFunction_of_isFunc hc
  have hcond : ∀ η ∈ ζ, IsSqCond M (apply c η) := fun η hη =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)).2
  have hmem : ∀ η ∈ ζ, ZFSet.pair η (sqTop (apply c η)) ∈ t := by
    intro η hη
    have hcη := hcond η hη
    have hpc : ZFSet.pair η (apply c η) ∈ c := pair_apply_mem hcF
      (by rw [dom_eq_of_isFunc hc]; exact hη)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hcη.top_mem⟩, η, hη,
      sqTop (apply c η), hcη.top_mem, apply c η, mem_ran.mpr ⟨η, hpc⟩, rfl, hpc,
      (topRel_iff hcη).mpr rfl⟩
  have hpair : ∀ η y, ZFSet.pair η y ∈ t → η ∈ ζ ∧ y = sqTop (apply c η) := by
    intro η y h
    obtain ⟨_, x, hx, y', hy', v, hv, hw, hxv, hrel⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hw
    have hvv : v = apply c η := (apply_eq_of_mem hcF hxv).symm
    subst hvv
    exact ⟨hx, (topRel_iff (hcond _ hx)).mp hrel⟩
  refine ⟨t, htM, ⟨fun z hz => (ZFSet.mem_sep.mp hz).1, fun η hη => ?_⟩, fun η hη => ?_⟩
  · refine ⟨sqTop (apply c η), hmem η hη, fun y hy => ?_⟩
    exact (hpair η y hy).2
  · exact apply_eq_of_mem (isFunction_of_isFunc ⟨fun z hz => (ZFSet.mem_sep.mp hz).1,
      fun η hη => ⟨sqTop (apply c η), hmem η hη, fun y hy => (hpair η y hy).2⟩⟩) (hmem η hη)

/-- The set of values of a function on a countable subset of its domain is countable. -/
theorem isCountableIn_tImg {ζ B t η : ZFSet.{u}} (htM : t ∈ M) (ht : ZFSet.IsFunc ζ B t)
    (hBM : B ∈ M) (hηM : η ∈ M) (hηζ : η ⊆ ζ) (hc : IsCountableIn M η) :
    IsCountableIn M (tImg t η) := by
  obtain ⟨W, hWM, _, hWc, hW⟩ := exists_isCountableIn_image htM ht hBM hηM hηζ hc
  refine isCountableIn_of_subset (tImg_mem htM hηM) hWM (fun y hy => ?_) hWc
  obtain ⟨x, hx, h⟩ := mem_tImg.mp hy
  exact hW x hx y h

theorem le_sqPoset_iff' {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ M ∧ IsSqCond M q ∧ p ∈ M ∧ IsSqCond M p ∧ p ⊆ q := by
  rw [le_sqPoset_iff, mem_sqCondSet_iff, mem_sqCondSet_iff]
  tauto

/-- Two conditions with the same top, one extending the other, are equal. -/
theorem IsSqCond.eq_of_subset_of_top_eq {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) (ht : sqTop p = sqTop q) : p = q := by
  refine ZFSet.ext fun z => ⟨fun hz => hpq hz, fun hz => ?_⟩
  obtain ⟨a, b, rfl⟩ := hq.1.1 z hz
  have ha : a ∈ dom p := by
    rw [hp.dom_eq, ht, ← hq.dom_eq]
    exact mem_dom.mpr ⟨b, hz⟩
  have h1 := hpq (pair_apply_mem hp.1 ha)
  have h2 : apply p a = b := hq.1.2 a (apply p a) b h1 hz
  exact h2 ▸ pair_apply_mem hp.1 ha

/-- The poset of initial segments is `σ`-closed. -/
theorem sqPoset_isSigmaClosed : IsSigmaClosed M (sqPoset M) := by
  intro s hsM hs hstep
  have hcond : ∀ n : ℕ, IsSqCond M (apply s (zfNat n)) := fun n =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hs (zfNat_mem_omega n))).2
  have hsub1 : ∀ n : ℕ, apply s (zfNat n) ⊆ apply s (zfNat (n + 1)) := fun n =>
    (le_sqPoset_iff'.mp (hstep n)).2.2.2.2
  have hnat : ∀ n m : ℕ, n ≤ m → apply s (zfNat n) ⊆ apply s (zfNat m) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ h => h
    | succ m _ ih => exact fun z hz => hsub1 m (ih hz)
  by_cases hlargest : ∃ n : ℕ, ∀ m : ℕ, sqTop (apply s (zfNat m)) ⊆ sqTop (apply s (zfNat n))
  · obtain ⟨n, hn⟩ := hlargest
    refine ⟨apply s (zfNat n), mem_sqCondSet_iff.mpr
      ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
        hcond n⟩, fun m => ?_⟩
    rw [le_sqPoset_iff']
    refine ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
      hcond n, apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)),
      hcond m, ?_⟩
    rcases le_total m n with h | h
    · exact hnat m n h
    · have heq : apply s (zfNat n) = apply s (zfNat m) :=
        (hcond n).eq_of_subset_of_top_eq (hcond m) (hnat n m h)
          (ZFSet.ext fun _ => ⟨fun hx =>
            (hcond n).top_subset_of_subset (hcond m) (hnat n m h) hx, fun hx => hn m hx⟩)
      rw [heq]
  · push Not at hlargest
    have hωM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hωζ : ZFSet.omega.{u} ∈ aleph2In M :=
      (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In
    obtain ⟨t, htM, ht, hte⟩ := exists_top_function hωζ hsM hs
    have hdesc : ∀ η ∈ ZFSet.omega.{u}, ∀ η' ∈ ZFSet.omega.{u}, η ⊆ η' →
        apply s η ⊆ apply s η' := by
      intro η hη η' hη' h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hη'
      exact hnat n m (zfNat_subset_iff.mp h)
    have D : BoundData M ZFSet.omega s t :=
      { zeta_mem := hωζ
        zeta_limit := isLimitOrdinal_omega
        c_mem := hsM
        t_mem := htM
        c_func := hs
        t_func := ht
        t_eq := hte
        desc := hdesc
        h1 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          obtain ⟨m, hm⟩ := hlargest n
          refine ⟨zfNat m, zfNat_mem_omega m, ?_⟩
          rw [hte _ hη, hte _ (zfNat_mem_omega m)]
          rcases ZFSet.IsOrdinal.mem_trichotomous (hcond n).isOrdinal_top
            (hcond m).isOrdinal_top with h | h | h
          · exact h
          · exact (hm (fun _ hx => h ▸ hx)).elim
          · exact (hm ((hcond n).isOrdinal_top.subset_of_mem h)).elim
        h2 := by
          intro η hη hl
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          exfalso
          cases n with
          | zero => exact hl.2.1 rfl
          | succ k =>
            have := hl.2.2 (zfNat k) (by
              change zfNat k ∈ insert (zfNat k) (zfNat k)
              exact ZFSet.mem_insert _ _)
            exact ZFSet.mem_irrefl _ this
        h3 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          have hηM : zfNat n ∈ M := TransitiveModel.trans hωM hη
          refine isCountableIn_tImg htM ht aleph2In_mem hηM
            (isOrdinal_omega.subset_of_mem hη |>.trans fun _ h => h) ?_
          exact isCountableIn_of_subset hηM hωM (isOrdinal_omega.subset_of_mem hη)
            isCountableIn_omega }
    obtain ⟨q, hq, hsubq, _⟩ := D.exists_bound
    refine ⟨q, hq, fun n => ?_⟩
    rw [le_sqPoset_iff]
    exact ⟨hq, mem_sqCondSet_iff.mpr ⟨apply_mem hsM (TransitiveModel.trans hωM
      (zfNat_mem_omega n)), hcond n⟩, hsubq _ (zfNat_mem_omega n)⟩

end Chain

end TopologyByExample.Forcing
