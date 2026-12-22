/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SheetStrata
public import TopologyByExample.Theorems.TailStrata
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.NumberTheory.Real.Irrational

/-!
# A stratified product of the Cantor set and the unit interval

We refine the product of the Cantor set and the unit interval by a dense stratification with five
strata. The least one is the graph of a function with dense graph. The other strata only depend on
the second coordinate, and two disjoint open unions of strata cover each segment `{c} × I` apart
from one point. The refinement is totally disconnected. It has the same clopen sets as the product,
so it is not totally separated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.StratifiedStrip

/-- The five strata. -/
inductive Level
  /-- The least element. -/
  | bot
  /-- A maximal element. -/
  | left
  /-- An element with two upper covers. -/
  | right
  /-- The first of these covers. -/
  | rightFst
  /-- The second of these covers. -/
  | rightSnd
  deriving DecidableEq, Fintype

namespace Level

/-- The order relation as a table. -/
def ble : Level → Level → Bool
  | bot, _ => true
  | right, rightFst => true
  | right, rightSnd => true
  | p, q => decide (p = q)

instance : PartialOrder Level where
  le p q := ble p q
  le_refl := by decide
  le_trans := by decide
  le_antisymm := by decide

instance : DecidableLE Level := fun p q ↦ inferInstanceAs (Decidable (ble p q = true))

instance : OrderBot Level where
  bot := bot
  bot_le _ := rfl

instance : Nontrivial Level := ⟨bot, left, nofun⟩

end Level

/-- The translates of the rationals by a real number, as a subset of the unit interval. -/
def coset (r : ℝ) : Set I := {u | ∃ q : ℚ, (u : ℝ) = q + r}

theorem countable_coset (r : ℝ) : (coset r).Countable :=
  ((countable_range fun q : ℚ ↦ (q : ℝ) + r).preimage Subtype.val_injective).mono (by
    rintro _ ⟨q, hq⟩
    exact ⟨q, hq.symm⟩)

/-- A dense set of reals has a dense trace on the unit interval. -/
theorem dense_preimage {S : Set ℝ} (hS : Dense S) : Dense ((↑) ⁻¹' S : Set I) := by
  refine dense_iff_inter_open.2 fun V hV ⟨u, hu⟩ ↦ ?_
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
  have hu' : (u : ℝ) ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact u.property
  obtain ⟨t, ht, htS⟩ := hS.inter_open_nonempty _ (hO.inter isOpen_Ioo)
    (mem_closure_iff.1 hu' O hO hu)
  exact ⟨⟨t, Ioo_subset_Icc_self ht.2⟩, ht.1, htS⟩

theorem dense_coset (r : ℝ) : Dense (coset r) := by
  have h : Dense {t : ℝ | ∃ q : ℚ, t = q + r} := by
    refine dense_of_exists_between fun x y hxy ↦ ?_
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (sub_lt_sub_right hxy r)
    exact ⟨q + r, ⟨q, rfl⟩, by linarith, by linarith⟩
  exact dense_preimage h

theorem disjoint_coset {r s : ℝ} (h : Irrational (r - s)) : Disjoint (coset r) (coset s) := by
  refine disjoint_left.2 fun u ⟨q, hq⟩ ⟨q', hq'⟩ ↦ h ⟨q' - q, ?_⟩
  push_cast
  linarith

open scoped Classical in
/-- The stratum given by the second coordinate. -/
noncomputable def level (u : I) : Level :=
  if u ∈ coset 0 then .left else if u ∈ coset (√2) then .rightFst else
    if u ∈ coset (2 * √2) then .rightSnd else .right

theorem irrational_two_mul : Irrational (2 * √2) := by
  exact_mod_cast irrational_sqrt_two.natCast_mul (m := 2) two_ne_zero

theorem dense_level {p : Level} (hp : p ≠ .bot) : Dense {u | level u = p} := by
  have h₁ : Disjoint (coset (√2)) (coset 0) :=
    disjoint_coset (by simpa using irrational_sqrt_two)
  have h₂ : Disjoint (coset (2 * √2)) (coset 0) :=
    disjoint_coset (by simpa using irrational_two_mul)
  have h₃ : Disjoint (coset (2 * √2)) (coset (√2)) :=
    disjoint_coset (by simpa [two_mul] using irrational_sqrt_two)
  cases p with
  | bot => exact (hp rfl).elim
  | left => exact (dense_coset 0).mono fun u hu ↦ ite_eq_left hu
  | rightFst =>
    exact (dense_coset (√2)).mono fun u hu ↦
      (ite_eq_right (disjoint_left.1 h₁ hu)).trans (ite_eq_left hu)
  | rightSnd =>
    exact (dense_coset (2 * √2)).mono fun u hu ↦
      (ite_eq_right (disjoint_left.1 h₂ hu)).trans
        ((ite_eq_right (disjoint_left.1 h₃ hu)).trans (ite_eq_left hu))
  | right =>
    have hc : ((↑) '' (coset 0 ∪ coset (√2) ∪ coset (2 * √2)) : Set ℝ).Countable :=
      (((countable_coset _).union (countable_coset _)).union (countable_coset _)).image _
    refine (dense_preimage (hc.dense_compl ℝ)).mono fun u hu ↦ ?_
    have hu' : u ∉ coset 0 ∪ coset (√2) ∪ coset (2 * √2) := fun h ↦ hu ⟨u, h, rfl⟩
    simp only [mem_union, not_or] at hu'
    exact (ite_eq_right hu'.1.1).trans ((ite_eq_right hu'.1.2).trans (ite_eq_right hu'.2))

theorem level_ne_bot (u : I) : level u ≠ .bot := by
  unfold level
  split_ifs <;> exact nofun

/-- An integer attached to a binary sequence, with dense fibres. -/
noncomputable def index : DenseStrata (ℕ → Bool) ℕ :=
  TailStrata.data (a := true) (b := false) (z := fun p k ↦ decide (k = p.val)) (by simp)
    fun p q h ↦ Subtype.ext (by simpa using congrFun h p.val)

/-- A function with dense graph. -/
noncomputable def height (c : ℕ → Bool) : I := denseSeq I (index.rank c)

open scoped Classical in
/-- The stratum of a point. -/
noncomputable def rank (x : (ℕ → Bool) × I) : Level :=
  if x.2 = height x.1 then .bot else level x.2

theorem rank_eq_level {c : ℕ → Bool} {u : I} (h : u ≠ height c) : rank (c, u) = level u :=
  ite_eq_right h

/-- Each stratum is dense, even if a value of the second coordinate is excluded. -/
theorem dense_rank_diff (p : Level) (s : I) : Dense (rank ⁻¹' {p} \ {x | x.2 = s}) := by
  refine dense_iff_inter_open.2 fun O hO ⟨⟨c, u⟩, hx⟩ ↦ ?_
  obtain ⟨U, V, hU, hV, hc, hu, hUV⟩ := isOpen_prod_iff.1 hO c u hx
  by_cases hp : p = .bot
  · subst hp
    obtain ⟨_, ⟨hv, hvs⟩, n, rfl⟩ := (denseRange_denseSeq I).inter_open_nonempty (V \ {s})
      (hV.sdiff isClosed_singleton)
      (((dense_compl_singleton s).inter_open_nonempty V hV ⟨u, hu⟩).mono fun _ h ↦ h)
    obtain ⟨d, hd, hdn⟩ := (index.dense_fibre n).inter_open_nonempty U hU ⟨c, hc⟩
    have hdn : height d = denseSeq I n := congrArg _ hdn
    exact ⟨(d, denseSeq I n), hUV ⟨hd, hv⟩, ite_eq_left hdn.symm, hvs⟩
  · obtain ⟨v, hv, ⟨hvp, hvc⟩, hvs⟩ := (((dense_level hp).sdiff_singleton
      (height c)).sdiff_singleton s).inter_open_nonempty V hV ⟨u, hu⟩
    exact ⟨(c, v), hUV ⟨hc, hv⟩, (rank_eq_level hvc).trans hvp, hvs⟩

/-- The stratification. -/
noncomputable def data : DenseStrata ((ℕ → Bool) × I) Level where
  rank := rank
  dense_fibre p := (dense_rank_diff p 0).mono sdiff_subset

/-- The stratified strip. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm (fun _ ↦ false, 0)⟩

instance : MetacompactSpace Space := data.metacompactSpace fun _ ↦ toFinite _

instance : SemiregularSpace Space :=
  have : SemiregularSpace ((ℕ → Bool) × I) := semiregularSpace_of_regularSpace
  data.semiregularSpace (by decide)

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := data.not_sigmaCompactSpace

theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  let K : Set I := coset 0 ∪ coset (√2) ∪ coset (2 * √2)
  have hK : K.Countable :=
    ((countable_coset _).union (countable_coset _)).union (countable_coset _)
  have hs : ∀ s : I, IsNowhereDense (data.forget ⁻¹' {x | x.2 = s}) := fun s ↦ by
    have hc : IsClosed {x : (ℕ → Bool) × I | x.2 = s} :=
      isClosed_singleton.preimage continuous_snd
    exact (hc.preimage data.continuous_forget).isNowhereDense_iff.2
      (data.interior_eq_empty fun p ↦ dense_rank_diff p s)
  have := hK.to_subtype
  refine (((data.isNowhereDense_bot.isMeagre).union
    (data.isNowhereDense_fibre (p := .right)
      ⟨.rightFst, lt_of_le_of_ne (by decide) (by decide)⟩).isMeagre).union
      (isMeagre_iUnion fun s : K ↦ (hs s).isMeagre)).mono fun y _ ↦ ?_
  by_cases hy : (data.forget y).2 ∈ K
  · exact .inr (mem_iUnion.2 ⟨⟨_, hy⟩, rfl⟩)
  · refine .inl ?_
    by_cases hb : (data.forget y).2 = height (data.forget y).1
    · exact .inl (ite_eq_left hb)
    · refine .inr ((rank_eq_level hb).trans ?_)
      simp only [K, mem_union, not_or] at hy
      exact (ite_eq_right hy.1.1).trans ((ite_eq_right hy.1.2).trans (ite_eq_right hy.2))

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

/-- The two ends of a segment are not separated by a clopen set. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace Space := by
  intro _
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨C, hC, h₀, h₁⟩ := exists_isClopen_of_totally_separated
    (show data.forget.symm (c, 0) ≠ data.forget.symm (c, 1) from
      data.forget.symm.injective.ne fun h ↦ zero_ne_one (congrArg Prod.snd h))
  have hf : Continuous (C.boolIndicator ∘ data.forget.symm) :=
    data.continuous_iff.1 ((continuous_boolIndicator_iff_isClopen C).2 hC)
  have he : C.boolIndicator (data.forget.symm (c, 0)) = C.boolIndicator (data.forget.symm (c, 1)) :=
    isPreconnected_univ.constant (hf.comp (Continuous.prodMk_right c)).continuousOn
      (mem_univ (0 : I)) (mem_univ 1)
  have h₀' := (mem_iff_boolIndicator C _).1 h₀
  have h₁' := (notMem_iff_boolIndicator C _).1 h₁
  exact Bool.false_ne_true (h₁'.symm.trans (he.symm.trans h₀'))

/-- A set that contains a point `(c, t)` with rational `t` and a point `(c, v)` in a stratum above
`right`, on a side of `t` that does not contain the height of `c`, is not preconnected. -/
private theorem not_isPreconnected {S : Set Space} {c : ℕ → Bool}
    (hSc : ∀ y ∈ S, (data.forget y).1 = c) {W W' : Set I} (hW : IsOpen W) (hW' : IsOpen W')
    (hWW : Disjoint W W') {t v : I} (htW : ∀ u, u ∈ W ∨ u ∈ W' ∨ u = t) (ht : level t = .left)
    (hct : t ≠ height c) (hcW : height c ∉ W) (hvW : v ∈ W) (hv : level v = .right)
    (htS : data.forget.symm (c, t) ∈ S) (hvS : data.forget.symm (c, v) ∈ S) :
    ¬IsPreconnected S := by
  intro hS
  have hr : ∀ u, u ≠ height c → rank (c, u) = level u := fun _ ↦ rank_eq_level
  obtain ⟨y, hyS, hy, hy'⟩ := hS
    {y | data.forget y ∈ Prod.snd ⁻¹' W ∧ .right ≤ data.rank (data.forget y)}
    ({y | data.forget y ∈ Prod.snd ⁻¹' W' ∧ .bot ≤ data.rank (data.forget y)} ∪
      {y | data.forget y ∈ univ ∧ .left ≤ data.rank (data.forget y)})
    (data.isOpen_basic (hW.preimage continuous_snd) .right)
    ((data.isOpen_basic (hW'.preimage continuous_snd) .bot).union
      (data.isOpen_basic isOpen_univ .left)) (fun y hy ↦ by
        have hyc : data.forget y = (c, (data.forget y).2) := Prod.ext (hSc y hy) rfl
        rcases htW (data.forget y).2 with h | h | h
        · have hne : (data.forget y).2 ≠ height c := fun h' ↦ hcW (h' ▸ h)
          have hrk : data.rank (data.forget y) = level (data.forget y).2 := by
            rw [hyc]
            exact hr _ hne
          have := level_ne_bot (data.forget y).2
          cases hl : level (data.forget y).2 with
          | bot => exact (this hl).elim
          | left => exact .inr (.inr ⟨mem_univ _, (hrk.trans hl).ge⟩)
          | right => exact .inl ⟨h, (hrk.trans hl).ge⟩
          | rightFst =>
            exact .inl ⟨h, (by decide : Level.right ≤ .rightFst).trans (hrk.trans hl).ge⟩
          | rightSnd =>
            exact .inl ⟨h, (by decide : Level.right ≤ .rightSnd).trans (hrk.trans hl).ge⟩
        · exact .inr (.inl ⟨h, bot_le⟩)
        · refine .inr (.inr ⟨mem_univ _, ?_⟩)
          rw [hyc, h]
          exact ((hr t hct).trans ht).ge)
    ⟨_, hvS, hvW, ((hr v fun h ↦ hcW (h ▸ hvW)).trans hv).ge⟩
    ⟨_, htS, .inr ⟨mem_univ _, ((hr t hct).trans ht).ge⟩⟩
  rcases hy' with hy' | hy'
  · exact disjoint_left.1 hWW hy.1 hy'.1
  · exact (by decide : ∀ p : Level, .right ≤ p → ¬.left ≤ p) _ hy.2 hy'.2

instance : TotallyDisconnectedSpace Space := by
  refine ⟨fun S _ hS ↦ ?_⟩
  have h₁ : ((fun y ↦ (data.forget y).1) '' S).Subsingleton :=
    (hS.image _ (continuous_fst.comp data.continuous_forget).continuousOn).subsingleton
  have h₂ : OrdConnected ((fun y ↦ (data.forget y).2) '' S) :=
    (hS.image _ (continuous_snd.comp data.continuous_forget).continuousOn).ordConnected
  by_contra hne
  rw [not_subsingleton_iff] at hne
  obtain ⟨y, hy, w, hw, hyw⟩ : ∃ y ∈ S, ∃ w ∈ S, (data.forget y).2 < (data.forget w).2 := by
    obtain ⟨y, hy, w, hw, hyw⟩ := hne
    have hne' : (data.forget y).2 ≠ (data.forget w).2 := fun h ↦
      hyw (data.forget.injective (Prod.ext (h₁ ⟨y, hy, rfl⟩ ⟨w, hw, rfl⟩) h))
    rcases hne'.lt_or_gt with h | h
    exacts [⟨y, hy, w, hw, h⟩, ⟨w, hw, y, hy, h⟩]
  let c := (data.forget y).1
  have hSc : ∀ z ∈ S, (data.forget z).1 = c := fun z hz ↦ h₁ ⟨z, hz, rfl⟩ ⟨y, hy, rfl⟩
  have hseg : ∀ u ∈ Icc (data.forget y).2 (data.forget w).2, data.forget.symm (c, u) ∈ S :=
    fun u hu ↦ by
      obtain ⟨z, hz, rfl⟩ := h₂.out ⟨y, hy, rfl⟩ ⟨w, hw, rfl⟩ hu
      have : (c, (data.forget z).2) = data.forget z := Prod.ext (hSc z hz).symm rfl
      rw [this]
      exact hz
  obtain ⟨t, ht, htl, htc⟩ := ((dense_level (p := .left) nofun).sdiff_singleton
    (height c)).inter_open_nonempty _ isOpen_Ioo (nonempty_Ioo.2 hyw)
  have htc : t ≠ height c := htc
  rcases htc.lt_or_gt with h | h
  · obtain ⟨v, hv, hvl⟩ := (dense_level (p := .right) nofun).inter_open_nonempty _ isOpen_Ioo
      (nonempty_Ioo.2 ht.1)
    refine not_isPreconnected hSc (isOpen_Iio (a := t)) (isOpen_Ioi (a := t))
      (disjoint_left.2 fun _ h h' ↦ lt_asymm h h') (fun u ↦ ?_) htl htc h.not_gt hv.2 hvl
      (hseg _ ⟨ht.1.le, ht.2.le⟩) (hseg _ ⟨hv.1.le, (hv.2.trans ht.2).le⟩) hS
    rcases lt_trichotomy u t with h | h | h
    exacts [.inl h, .inr (.inr h), .inr (.inl h)]
  · obtain ⟨v, hv, hvl⟩ := (dense_level (p := .right) nofun).inter_open_nonempty _ isOpen_Ioo
      (nonempty_Ioo.2 ht.2)
    refine not_isPreconnected hSc (isOpen_Ioi (a := t)) (isOpen_Iio (a := t))
      (disjoint_left.2 fun _ h h' ↦ lt_asymm h h') (fun u ↦ ?_) htl htc h.not_gt hv.1 hvl
      (hseg _ ⟨ht.1.le, ht.2.le⟩) (hseg _ ⟨(ht.1.trans hv.1).le, hv.2.le⟩) hS
    rcases lt_trichotomy u t with h | h | h
    exacts [.inr (.inl h), .inr (.inr h), .inl h]

end TopologyByExample.StratifiedStrip
