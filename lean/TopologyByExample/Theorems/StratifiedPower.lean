/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.TwinCantor
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A stratification of countable powers which destroys countable metacompactness

Let `e : Bool → A` be an injection into a Hausdorff space, let `N` be the closed set of binary
sequences vanishing at every even index, viewed in `ℕ → A`, and let `Q ⊆ N` be the countable dense
subset of eventually zero sequences. The strata are a least one, one for each `q ∈ Q` containing
`q`, a stratum above all of these containing `N \ Q`, and one more maximal stratum above each
stratum of a point of `Q`. Each stratum contains all sequences eventually equal to a given one.
The set `Q` is closed and discrete in the refinement, but the Baire category theorem in `N` shows
that it has no point-finite expansion by open sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StratifiedPower

/-- The binary sequences vanishing at every even index. -/
def thin : Set (ℕ → Bool) := {x | ∀ k, x (2 * k) = false}

/-- The eventually zero sequences vanishing at every even index. -/
def core : Set (ℕ → Bool) := thin ∩ TwinCantor.tail fun _ ↦ false

instance : Countable core := ((TwinCantor.countable_tail _).mono inter_subset_right).to_subtype

/-- The strata. -/
inductive Stratum
  /-- The least stratum. -/
  | least
  /-- The stratum of a point of the countable set. -/
  | point (q : core)
  /-- The stratum above those of all points. -/
  | common
  /-- A maximal stratum above that of one point. -/
  | own (q : core)

namespace Stratum

/-- An injective code for the strata. -/
def code : Stratum → Option (Option (core ⊕ core))
  | least => none
  | common => some none
  | point q => some (some (.inl q))
  | own q => some (some (.inr q))

theorem code_injective : Function.Injective code := by
  rintro (_ | _ | _ | _) (_ | _ | _ | _) h <;> simp_all [code]

instance : Countable Stratum := code_injective.countable

/-- The order of the strata. -/
protected def le : Stratum → Stratum → Prop
  | least, _ => True
  | point p, point q => p = q
  | point _, common => True
  | point p, own q => p = q
  | common, common => True
  | own p, own q => p = q
  | _, _ => False

instance : PartialOrder Stratum where
  le := Stratum.le
  le_refl a := by cases a <;> simp [Stratum.le]
  le_trans a b c := by cases a <;> cases b <;> cases c <;> simp [Stratum.le] <;> grind
  le_antisymm a b := by cases a <;> cases b <;> simp [Stratum.le] <;> grind

instance : OrderBot Stratum where
  bot := least
  bot_le _ := trivial

theorem bot_eq : (⊥ : Stratum) = least := rfl

theorem point_le_point {p q : core} : point p ≤ point q ↔ p = q := Iff.rfl

theorem point_le_common (p : core) : point p ≤ common := trivial

end Stratum

/-- A nonzero point of the countable set. -/
def corePoint (n : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  fun k ↦ if k < 2 * n then x k else decide (k = 2 * n + 1)

theorem corePoint_mem {x : ℕ → Bool} (hx : x ∈ thin) (n : ℕ) : corePoint n x ∈ core := by
  refine ⟨fun k ↦ ?_, 2 * n + 2, fun k hk ↦ ?_⟩
  · unfold corePoint
    split_ifs
    · exact hx k
    · exact decide_eq_false (by lia)
  · simp only [corePoint, show ¬k < 2 * n by lia, ite_false]
    exact decide_eq_false (by lia)

theorem corePoint_self (n : ℕ) (x : ℕ → Bool) : corePoint n x (2 * n + 1) = true := by
  simp [corePoint]

/-- The countable set stays dense in the thin set after removing finitely many points. -/
theorem mem_closure_core {x : ℕ → Bool} (hx : x ∈ thin) (F : Finset core) :
    x ∈ closure {y | ∃ h : y ∈ core, (⟨y, h⟩ : core) ∉ F} := by
  have ht : Tendsto (fun n ↦ corePoint n x) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [corePoint, show k < 2 * n by lia]
  refine mem_closure_of_tendsto ht ?_
  have hF : ∀ q ∈ F, ∀ᶠ n in atTop, corePoint n x ≠ q := fun q _ ↦ by
    obtain ⟨m, hm⟩ := q.property.2
    filter_upwards [eventually_ge_atTop m] with n hn h
    have := hm (2 * n + 1) (by lia)
    rw [← h, corePoint_self] at this
    exact Bool.false_ne_true this.symm
  filter_upwards [(Filter.eventually_all_finset F).2 hF] with n hn
  exact ⟨corePoint_mem hx n, fun h ↦ hn _ h rfl⟩

theorem zero_mem_core : (fun _ ↦ false) ∈ core := ⟨fun _ ↦ rfl, 0, fun _ _ ↦ rfl⟩

instance : Nontrivial core :=
  ⟨⟨⟨_, zero_mem_core⟩, ⟨_, corePoint_mem zero_mem_core.1 0⟩, fun h ↦ Bool.false_ne_true
    ((congrFun (congrArg Subtype.val h) 1).trans (corePoint_self 0 fun _ ↦ false))⟩⟩

namespace Stratum

theorem separative (p q : Stratum) (h : ∀ s, q ≤ s → ∃ t, s ≤ t ∧ p ≤ t) : p ≤ q := by
  have hown : ∀ {a : core} {t : Stratum}, own a ≤ t → t = own a := by
    rintro a (_ | _ | _ | b) hb
    exacts [hb.elim, hb.elim, hb.elim, congrArg own (Eq.symm hb)]
  have hcom : ∀ {t : Stratum}, common ≤ t → t = common := by
    rintro (_ | _ | _ | b) hb
    exacts [hb.elim, hb.elim, rfl, hb.elim]
  have key : ∀ b, q ≤ own b → p ≤ own b := fun b hb ↦ by
    obtain ⟨t, ht, hpt⟩ := h _ hb
    exact hown ht ▸ hpt
  have key' : q ≤ common → p ≤ common := fun hq ↦ by
    obtain ⟨t, ht, hpt⟩ := h _ hq
    exact hcom ht ▸ hpt
  cases q with
  | least =>
    cases p with
    | least => exact le_rfl
    | point a =>
      obtain ⟨b, hb⟩ := exists_ne a
      exact (hb.symm (key b trivial)).elim
    | common => exact (key ⟨_, zero_mem_core⟩ trivial).elim
    | own a => exact (key' trivial).elim
  | point b =>
    cases p with
    | least => trivial
    | point a => exact key b rfl
    | common => exact (key b rfl).elim
    | own a => exact (key' trivial).elim
  | common => exact key' le_rfl
  | own b => exact key b le_rfl

end Stratum

/-- Sequences any two of which differ at arbitrarily large indices, each nonzero at arbitrarily
large even indices. -/
def marker (n k : ℕ) : Bool := decide (k % 2 = 0 ∧ (Nat.unpair (k / 2)).1 = n)

theorem exists_marker (n m : ℕ) : ∃ j, m ≤ 2 * j ∧ (Nat.unpair j).1 = n :=
  ⟨Nat.pair n m, (Nat.right_le_pair n m).trans (by lia), by simp⟩

theorem marker_even (n j : ℕ) : marker n (2 * j) = true ↔ (Nat.unpair j).1 = n := by
  simp [marker]

/-- The coordinatewise image of a binary sequence under a map to `A`. -/
def lift {A : Type*} (e : Bool → A) (x : ℕ → Bool) : ℕ → A := fun k ↦ e (x k)

/-- An injective numbering of the strata. -/
noncomputable def index : Stratum → ℕ := (Countable.exists_injective_nat Stratum).choose

theorem index_injective : Function.Injective index :=
  (Countable.exists_injective_nat Stratum).choose_spec

section Data

variable {A : Type*} {e : Bool → A}

theorem lift_injective (he : Function.Injective e) : Function.Injective (lift e) :=
  fun _ _ h ↦ funext fun k ↦ he (congrFun h k)

theorem disjoint_marker (he : Function.Injective e) {m n : ℕ} (h : m ≠ n) :
    Disjoint (powerTail (lift e (marker m))) (powerTail (lift e (marker n))) :=
  disjoint_powerTail fun k ↦ by
    obtain ⟨j, hj, hjm⟩ := exists_marker m k
    refine ⟨2 * j, hj, fun h' ↦ h ?_⟩
    exact hjm.symm.trans ((marker_even n j).1 (he h' ▸ (marker_even m j).2 hjm))

theorem disjoint_thin (he : Function.Injective e) (n : ℕ) :
    Disjoint (powerTail (lift e (marker n))) (lift e '' thin) := by
  refine disjoint_left.2 ?_
  rintro _ ⟨m, hm⟩ ⟨x, hx, rfl⟩
  obtain ⟨j, hj, hjn⟩ := exists_marker n m
  exact Bool.false_ne_true ((hx j).symm.trans ((he (hm _ hj)).trans ((marker_even n j).2 hjn)))

open Classical in
/-- The stratum of a sequence. -/
noncomputable def rank (e : Bool → A) (x : ℕ → A) : Stratum :=
  if h : ∃ q : core, lift e q = x then .point h.choose
  else if x ∈ lift e '' thin then .common
  else if h : ∃ p, x ∈ powerTail (lift e (marker (index p))) then h.choose
  else .least

theorem rank_core (he : Function.Injective e) (q : core) : rank e (lift e q) = .point q := by
  have h : ∃ r : core, lift e r = lift e q := ⟨q, rfl⟩
  rw [rank, dite_eq_left h]
  exact congrArg _ (Subtype.ext (lift_injective he h.choose_spec))

theorem rank_thin {x : ℕ → A} (hx : x ∈ lift e '' thin) (h : ∀ q : core, lift e q ≠ x) :
    rank e x = .common := by
  rw [rank, dite_eq_right (not_exists.2 h), ite_eq_left hx]

theorem not_core_of_not_thin {x : ℕ → A} (hx : x ∉ lift e '' thin) :
    ¬∃ q : core, lift e q = x := fun ⟨q, hq⟩ ↦ hx ⟨q, q.property.1, hq⟩

theorem rank_marker (he : Function.Injective e) {p : Stratum} {x : ℕ → A}
    (hx : x ∈ powerTail (lift e (marker (index p)))) : rank e x = p := by
  have ht : x ∉ lift e '' thin := disjoint_left.1 (disjoint_thin he _) hx
  have h : ∃ p, x ∈ powerTail (lift e (marker (index p))) := ⟨p, hx⟩
  rw [rank, dite_eq_right (not_core_of_not_thin ht), ite_eq_right ht, dite_eq_left h]
  by_contra hne
  exact disjoint_left.1 (disjoint_marker he (index_injective.ne hne)) h.choose_spec hx

variable [TopologicalSpace A]

/-- The stratification of the power of `A`. -/
noncomputable def data (he : Function.Injective e) : DenseStrata (ℕ → A) Stratum where
  rank := rank e
  dense_fibre _ := (dense_powerTail _).mono fun _ hx ↦ rank_marker he hx

variable (he : Function.Injective e)

theorem dense_fibre_diff_thin (p : Stratum) : Dense ((data he).rank ⁻¹' {p} \ lift e '' thin) :=
  (dense_powerTail _).mono fun _ hx ↦
    ⟨rank_marker he hx, disjoint_left.1 (disjoint_thin he _) hx⟩

theorem powerTail_subset (p : Stratum) :
    powerTail (lift e (marker (index p))) ⊆ (data he).rank ⁻¹' {p} := fun _ hx ↦ rank_marker he hx

instance : Nontrivial Stratum := ⟨.least, .common, Stratum.noConfusion⟩

theorem semiregularSpace [SemiregularSpace (ℕ → A)] : SemiregularSpace (data he).Space :=
  (data he).semiregularSpace Stratum.separative

theorem not_regularSpace : ¬RegularSpace (data he).Space :=
  (data he).not_regularSpace (x := lift e fun _ ↦ false) fun h ↦
    Stratum.noConfusion ((rank_core he ⟨_, zero_mem_core⟩).symm.trans h)

theorem continuous_lift : Continuous (lift e) :=
  continuous_pi fun k ↦ (continuous_of_discreteTopology (f := e)).comp (continuous_apply k)

theorem isClosed_thin : IsClosed thin := by
  rw [show thin = ⋂ k, {x | x (2 * k) = false} by ext; simp [thin]]
  exact isClosed_iInter fun k ↦ isClosed_eq (continuous_apply _) continuous_const

variable [T2Space A]

theorem isClosed_lift_thin : IsClosed (lift e '' thin) :=
  (isClosed_thin.isCompact.image continuous_lift).isClosed

theorem isMeagre_univ : IsMeagre (univ : Set (data he).Space) := by
  have : Nontrivial A := ⟨⟨_, _, he.ne Bool.false_ne_true⟩⟩
  have hthin : IsNowhereDense ((data he).forget ⁻¹' (lift e '' thin)) :=
    (isClosed_lift_thin.preimage (data he).continuous_forget).isNowhereDense_iff.2
      ((data he).interior_eq_empty (dense_fibre_diff_thin he))
  have hs : ∀ (p : Stratum) (m : ℕ), IsNowhereDense
      ((data he).forget ⁻¹' {x | ∀ k ≥ m, x k = lift e (marker (index p)) k}) := fun p m ↦ by
    refine (IsClosed.preimage (data he).continuous_forget ?_).isNowhereDense_iff.2
      ((data he).interior_eq_empty fun q ↦ (dense_powerTail_diff _ _ m).mono
        (sdiff_subset_sdiff_left (powerTail_subset he q)))
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply k) continuous_const
  refine (((data he).isNowhereDense_bot.isMeagre.union hthin.isMeagre).union
    (isMeagre_iUnion fun p ↦ isMeagre_iUnion fun m ↦ (hs p m).isMeagre)).mono fun x _ ↦ ?_
  by_cases ht : (data he).forget x ∈ lift e '' thin
  · exact .inl (.inr ht)
  by_cases h : ∃ p, (data he).forget x ∈ powerTail (lift e (marker (index p)))
  · obtain ⟨p, m, hm⟩ := h
    exact .inr (mem_iUnion₂.2 ⟨p, m, hm⟩)
  · refine .inl (.inl ?_)
    change rank e ((data he).forget x) = .least
    rw [rank, dite_eq_right (not_core_of_not_thin ht), ite_eq_right ht, dite_eq_right h]

/-- Every subset of the countable set is closed. -/
theorem isClosed_of_subset_core (S : Set core) :
    IsClosed ((data he).forget ⁻¹' ((fun q : core ↦ lift e q) '' S)) := by
  refine isOpen_compl_iff.1 ((data he).isOpen_iff.2 fun x hx ↦ ?_)
  by_cases ht : (data he).forget x ∈ lift e '' thin
  · refine ⟨univ, isOpen_univ, mem_univ _, fun y _ hxy ⟨q, hq, hqy⟩ ↦ ?_⟩
    have hy' : (data he).rank ((data he).forget y) = .point q := hqy ▸ rank_core he q
    rw [hy'] at hxy
    by_cases hc : ∃ r : core, lift e r = (data he).forget x
    · obtain ⟨r, hr⟩ := hc
      have hx' : (data he).rank ((data he).forget x) = .point r := hr ▸ rank_core he r
      rw [hx'] at hxy
      exact hx ⟨r, (Stratum.point_le_point.1 hxy) ▸ hq, hr⟩
    · have hx' : (data he).rank ((data he).forget x) = .common :=
        rank_thin ht (not_exists.1 hc)
      rw [hx'] at hxy
      exact hxy
  · exact ⟨_, isClosed_lift_thin.isOpen_compl, ht,
      fun y hy _ ⟨q, _, hq⟩ ↦ hy ⟨q, q.property.1, hq⟩⟩

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (data he).Space := by
  intro _
  let U : core → Set (data he).Space := fun q ↦
    ((data he).forget ⁻¹' ((fun q : core ↦ lift e q) '' {q}ᶜ))ᶜ
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement (range U)
    (countable_range U)
    (by rintro _ ⟨q, rfl⟩; exact (isClosed_of_subset_core he _).isOpen_compl)
    (eq_univ_of_forall fun x ↦ by
      by_cases hx : ∃ q : core, lift e q = (data he).forget x
      · obtain ⟨q, hq⟩ := hx
        exact ⟨U q, ⟨_, rfl⟩, fun ⟨r, hr, hrx⟩ ↦
          hr (Subtype.ext (lift_injective he (hrx.trans hq.symm)))⟩
      · exact ⟨U ⟨_, zero_mem_core⟩, ⟨_, rfl⟩, fun ⟨r, _, hrx⟩ ↦ hx ⟨r, hrx⟩⟩)
  have hv : ∀ q : core, ∃ v : V,
      (data he).forget.symm (lift e q) ∈ (v : Set (data he).Space) := fun q ↦ by
    obtain ⟨v, hv, hqv⟩ := mem_sUnion.1 (hV ▸ mem_univ ((data he).forget.symm (lift e q)))
    exact ⟨⟨v, hv⟩, hqv⟩
  choose v hqv using hv
  have hinj : Function.Injective v := fun p q hpq ↦ by
    obtain ⟨_, ⟨r, rfl⟩, hr⟩ := hVU _ (v p).property
    have hr' : ∀ s : core, v s = v p → s = r := fun s hs ↦ by
      by_contra hne
      exact hr (hs ▸ hqv s) ⟨s, hne, rfl⟩
    exact (hr' p rfl).trans (hr' q hpq.symm).symm
  have hO : ∀ q : core, ∃ O : Set (ℕ → A), IsOpen O ∧ lift e q ∈ O ∧
      ∀ y ∈ O, Stratum.point q ≤ rank e y →
        (data he).forget.symm y ∈ (v q : Set (data he).Space) := fun q ↦ by
    obtain ⟨O, hO, hqO, hOv⟩ := (data he).mem_nhds_iff.1 ((hVo _ (v q).property).mem_nhds (hqv q))
    exact ⟨O, hO, hqO, fun y hy h ↦ hOv ((data he).forget.symm y) hy
      ((rank_core he q).trans_le h)⟩
  choose O hO hqO hOv using hO
  have : CompactSpace thin := isCompact_iff_compactSpace.1 isClosed_thin.isCompact
  have : Nonempty thin := ⟨⟨_, zero_mem_core.1⟩⟩
  -- By the Baire category theorem some thin point outside the core lies in infinitely many `O q`.
  let G : Finset core → Set thin := fun F ↦
    (⋃ q ∉ F, (fun x : thin ↦ lift e x) ⁻¹' O q) ∩ ⋂ q ∈ F, {x | x.val ≠ q.val}
  have hGo : ∀ F, IsOpen (G F) := fun F ↦ by
    refine IsOpen.inter (isOpen_iUnion fun q ↦ isOpen_iUnion fun _ ↦ ?_)
      (isOpen_biInter_finset fun q _ ↦ ?_)
    · exact (hO q).preimage (continuous_lift.comp continuous_subtypeVal)
    · exact isOpen_ne_fun continuous_subtypeVal continuous_const
  have hGd : ∀ F, Dense (G F) := fun F ↦ by
    refine dense_iff_inter_open.2 fun W hW ⟨x, hx⟩ ↦ ?_
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨y, hyW, hy, hyF⟩ := mem_closure_iff.1 (mem_closure_core x.property F) W' hW' hx
    refine ⟨⟨y, hy.1⟩, hyW, mem_iUnion₂.2 ⟨⟨y, hy⟩, hyF, hqO ⟨y, hy⟩⟩, ?_⟩
    exact mem_iInter₂.2 fun q hq h ↦ hyF ((Subtype.ext h : (⟨y, hy⟩ : core) = q) ▸ hq)
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hGo hGd).nonempty
  have hxG : ∀ F, x ∈ G F := mem_iInter.1 hx
  have hxc : x.val ∉ core := fun h ↦
    mem_iInter₂.1 (hxG {⟨x, h⟩}).2 ⟨x, h⟩ (Finset.mem_singleton_self _) rfl
  have hinf : {q : core | lift e x ∈ O q}.Infinite := fun hf ↦ by
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.1 (hxG hf.toFinset).1
    exact hq (hf.mem_toFinset.2 hxq)
  refine (hinf.image hinj.injOn) ((hVf ((data he).forget.symm (lift e x))).subset ?_)
  rintro _ ⟨q, hq, rfl⟩
  have hx : rank e (lift e x) = .common := rank_thin ⟨x, x.property, rfl⟩ fun r hr ↦
    hxc (lift_injective he hr ▸ r.property)
  exact hOv q _ hq (hx ▸ Stratum.point_le_common q)

end Data

end TopologyByExample.StratifiedPower
