/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.CantorBendixson
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Cantor–Bendixson derivatives and thin families of sets

* `mem_iteratedDerivedSet_iff`: a point lies in the `α`-th iterated derived set of `K` (Mathlib's
  `iteratedDerivedSet`) iff it lies in `K` and accumulates at every earlier iterated derived set.
* `CtblOrd α`: the ordinal `α` has only countably many predecessors.
* `IsThin 𝒦`: some countable ordinal kills every member of the family `𝒦`.

The facts proved are: thin families are closed under countable unions (`isThin_iUnion`); a family
is thin when removing ever smaller closed neighbourhoods of a point makes it thin
(`isThin_of_forall_diff`); a family of subsets of a countable compact set is thin
(`isThin_of_subset_compact`); and the compact subsets of any ball of `ℚ` do not form a thin
family (`not_isThin_compacts_ball`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

section CB

variable {X : Type} [TopologicalSpace X]

/-- A point lies in the `α`-th iterated derived set of `K` iff it lies in `K` and is an
accumulation point of every earlier iterated derived set. -/
theorem mem_iteratedDerivedSet_iff {K : Set X} {α : Ordinal.{0}} {x : X} :
    x ∈ iteratedDerivedSet K α ↔ x ∈ K ∧ ∀ β < α, AccPt x (𝓟 (iteratedDerivedSet K β)) := by
  induction α using Ordinal.limitRecOn with
  | zero => simp
  | add_one a ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, ih, mem_derivedSet]
    have ha : a < a + 1 := Order.lt_add_one_iff.2 le_rfl
    constructor
    · rintro ⟨hacc, hK, hlt⟩
      refine ⟨hK, fun β hβ ↦ ?_⟩
      rcases (Order.lt_add_one_iff.1 hβ).lt_or_eq with h | rfl
      · exact hlt β h
      · exact hacc
    · rintro ⟨hK, h⟩
      exact ⟨h a ha, hK, fun β hβ ↦ h β (hβ.trans ha)⟩
  | limit a ha ih =>
    rw [iteratedDerivedSet_limit ha]
    simp only [mem_iInter₂]
    constructor
    · intro h
      have h0 : x ∈ iteratedDerivedSet K 0 := h 0 (Ordinal.bot_eq_zero ▸ ha.bot_lt)
      refine ⟨by simpa using h0, fun β hβ ↦ ?_⟩
      have hs : β + 1 < a := Order.succ_eq_add_one β ▸ ha.succ_lt hβ
      exact ((ih (β + 1) hs).1 (h _ hs)).2 β (Order.lt_add_one_iff.2 le_rfl)
    · rintro ⟨hK, h⟩ b hb
      exact (ih b hb).2 ⟨hK, fun β hβ ↦ h β (hβ.trans hb)⟩

/-- Every iterated derived set of `K` is contained in `K`. -/
theorem iteratedDerivedSet_subset_self (K : Set X) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ⊆ K :=
  fun _ hx ↦ (mem_iteratedDerivedSet_iff.1 hx).1

/-- Derivatives are local: inside an open set `O`, the derivatives of `K` and of `K ∩ O` agree. -/
theorem iteratedDerivedSet_inter_subset {K O : Set X} (hO : IsOpen O) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ∩ O ⊆ iteratedDerivedSet (K ∩ O) α := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rintro x ⟨hx, hxO⟩
    rw [mem_iteratedDerivedSet_iff] at hx ⊢
    refine ⟨⟨hx.1, hxO⟩, fun β hβ ↦ ?_⟩
    have h1 := hx.2 β hβ
    rw [accPt_iff_nhds] at h1 ⊢
    intro U hU
    obtain ⟨y, ⟨⟨hyU, hyO⟩, hyC⟩, hyx⟩ := h1 (U ∩ O) (inter_mem hU (hO.mem_nhds hxO))
    exact ⟨y, ⟨hyU, ih β hβ ⟨hyC, hyO⟩⟩, hyx⟩

/-- In a `T₁` space no point is an accumulation point of a subset of a singleton. -/
theorem not_accPt_of_subset_singleton [T1Space X] {A : Set X} {q x : X} (h : A ⊆ {q}) :
    ¬ AccPt x (𝓟 A) := by
  intro hx
  rw [accPt_iff_nhds] at hx
  by_cases hxq : x = q
  · obtain ⟨y, ⟨-, hy⟩, hyx⟩ := hx univ univ_mem
    exact hyx ((h hy).trans hxq.symm)
  · obtain ⟨y, ⟨hyU, hy⟩, -⟩ :=
      hx {q}ᶜ (isOpen_compl_singleton.mem_nhds (mem_compl_singleton_iff.2 hxq))
    exact hyU (h hy)

/-- If a derivative is contained in a singleton, the next derivative is empty. -/
theorem iteratedDerivedSet_succ_eq_empty [T1Space X] {K : Set X} {α : Ordinal.{0}} {q : X}
    (h : iteratedDerivedSet K α ⊆ {q}) : iteratedDerivedSet K (Order.succ α) = ∅ :=
  eq_empty_of_forall_notMem fun _ hx ↦
    not_accPt_of_subset_singleton h ((mem_iteratedDerivedSet_iff.1 hx).2 α (Order.lt_succ α))

/-- A nonempty countable compact set has a point that is not an accumulation point of it. -/
theorem exists_not_accPt_of_countable [T2Space X] {A : Set X} (hA : IsCompact A)
    (hc : A.Countable) (hne : A.Nonempty) : ∃ x ∈ A, ¬ AccPt x (𝓟 A) := by
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA
  have : Countable A := hc.to_subtype
  have : Nonempty A := hne.to_subtype
  obtain ⟨a, b, hb⟩ := nonempty_interior_of_iUnion_of_closed (f := fun a : A ↦ ({a} : Set A))
    (fun _ ↦ isClosed_singleton) (by ext x; simp)
  have hba : b = a := interior_subset hb
  subst hba
  have hopen : IsOpen ({b} : Set A) := by
    have : interior ({b} : Set A) = {b} :=
      Subset.antisymm interior_subset (singleton_subset_iff.2 hb)
    rw [← this]
    exact isOpen_interior
  obtain ⟨t, ht, htb⟩ := isOpen_induced_iff.1 hopen
  refine ⟨b, b.property, fun hacc ↦ ?_⟩
  rw [accPt_iff_nhds] at hacc
  have hbt : (b : X) ∈ t := by
    have : b ∈ ((↑) : A → X) ⁻¹' t := by rw [htb]; rfl
    exact this
  obtain ⟨y, ⟨hyt, hyA⟩, hyb⟩ := hacc t (ht.mem_nhds hbt)
  have : (⟨y, hyA⟩ : A) ∈ ((↑) : A → X) ⁻¹' t := hyt
  rw [htb] at this
  exact hyb (congrArg Subtype.val this)

end CB

/-! ### Countable ordinals -/

/-- An ordinal is *countable* when it has only countably many predecessors. -/
def CtblOrd (α : Ordinal.{0}) : Prop := (Iio α).Countable

/-- Ordinals below a countable ordinal are countable. -/
theorem CtblOrd.mono {α β : Ordinal.{0}} (h : β ≤ α) (hα : CtblOrd α) : CtblOrd β :=
  Countable.mono (Iio_subset_Iio h) hα

/-- The successor of a countable ordinal is countable. -/
theorem CtblOrd.succ {α : Ordinal.{0}} (hα : CtblOrd α) : CtblOrd (Order.succ α) := by
  unfold CtblOrd
  rw [Order.Iio_succ, ← insert_Iio]
  exact Countable.insert α hα

/-- The supremum of a sequence of countable ordinals is countable. -/
theorem ctblOrd_iSup {f : ℕ → Ordinal.{0}} (h : ∀ n, CtblOrd (f n)) : CtblOrd (⨆ n, f n) := by
  refine (countable_iUnion h).mono fun β hβ ↦ ?_
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.1 (show β < ⨆ n, f n from hβ)
  exact mem_iUnion.2 ⟨n, hn⟩

/-- There are uncountably many countable ordinals. -/
theorem not_countable_ctblOrd : ¬ {α : Ordinal.{0} | CtblOrd α}.Countable := by
  intro hS
  set S := {α : Ordinal.{0} | CtblOrd α} with hSdef
  have : Countable S := hS.to_subtype
  have hbdd : BddAbove S := Ordinal.bddAbove_of_small
  have h0 : (0 : Ordinal.{0}) ∈ S := by
    change (Iio (0 : Ordinal.{0})).Countable
    simp
  have hσ : sSup S ∈ S := by
    refine (hS.biUnion fun α hα ↦ hα).mono fun β hβ ↦ ?_
    obtain ⟨α, hα, hβα⟩ := (lt_csSup_iff hbdd ⟨0, h0⟩).1 (show β < sSup S from hβ)
    exact mem_biUnion hα hβα
  exact (Order.lt_succ (sSup S)).not_ge (le_csSup hbdd (CtblOrd.succ hσ))

/-- A countable compact set is killed by some countable derivative. -/
theorem exists_iteratedDerivedSet_eq_empty {X : Type} [TopologicalSpace X] [T2Space X] {K : Set X}
    (hK : IsCompact K) (hc : K.Countable) : ∃ α, CtblOrd α ∧ iteratedDerivedSet K α = ∅ := by
  by_contra! h
  have hpt : ∀ α, CtblOrd α →
      ∃ x ∈ iteratedDerivedSet K α, x ∉ iteratedDerivedSet K (Order.succ α) := by
    intro α hα
    obtain ⟨x, hx, hna⟩ := exists_not_accPt_of_countable
      (hK.of_isClosed_subset (isClosed_iteratedDerivedSet hK.isClosed α)
        (iteratedDerivedSet_subset_self K α))
      (hc.mono (iteratedDerivedSet_subset_self K α)) (h α hα)
    exact ⟨x, hx, fun hx' ↦ hna ((mem_iteratedDerivedSet_iff.1 hx').2 α (Order.lt_succ α))⟩
  choose x hx hxs using hpt
  apply not_countable_ctblOrd
  have hinj : Function.Injective fun α : {α : Ordinal.{0} | CtblOrd α} ↦
      (⟨x α α.property, iteratedDerivedSet_subset_self K α (hx α α.property)⟩ : K) := by
    rintro ⟨α, hα⟩ ⟨β, hβ⟩ hxy
    have hxy' : x α hα = x β hβ := congrArg Subtype.val hxy
    by_contra hne
    have hne' : α ≠ β := fun h ↦ hne (Subtype.ext h)
    rcases lt_or_gt_of_ne hne' with hlt | hlt
    · exact hxs α hα
        (hxy' ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx β hβ))
    · exact hxs β hβ
        (hxy'.symm ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx α hα))
  have : Countable K := hc.to_subtype
  exact Set.countable_coe_iff.1 hinj.countable

/-! ### Thin families -/

section Thin

variable {X : Type} [TopologicalSpace X]

/-- A family of sets is *thin* when a single countable ordinal kills all its members. -/
def IsThin (𝒦 : Set (Set X)) : Prop := ∃ α, CtblOrd α ∧ ∀ K ∈ 𝒦, iteratedDerivedSet K α = ∅

/-- A subfamily of a thin family is thin. -/
theorem IsThin.mono {𝒦 𝒦' : Set (Set X)} (h : 𝒦 ⊆ 𝒦') (h' : IsThin 𝒦') : IsThin 𝒦 :=
  let ⟨α, hα, hK⟩ := h'
  ⟨α, hα, fun K hK' ↦ hK K (h hK')⟩

/-- A countable union of thin families is thin. -/
theorem isThin_iUnion {𝒦 : ℕ → Set (Set X)} (h : ∀ n, IsThin (𝒦 n)) : IsThin (⋃ n, 𝒦 n) := by
  choose α hα hK using h
  refine ⟨⨆ n, α n, ctblOrd_iSup hα, fun K hK' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hK'
  exact subset_empty_iff.1 ((hK n K hn) ▸ iteratedDerivedSet_antitone K (Ordinal.le_iSup α n))

/-- If removing each of a sequence of closed sets shrinking to a point makes a family thin, the
family is thin. -/
theorem isThin_of_forall_diff [T1Space X] {𝒦 : Set (Set X)} {q : X} {V : ℕ → Set X}
    (hV : ∀ n, IsClosed (V n)) (hq : ⋂ n, V n ⊆ {q})
    (h : ∀ n, IsThin ((fun K ↦ K \ V n) '' 𝒦)) : IsThin 𝒦 := by
  choose α hα hK using h
  refine ⟨Order.succ (⨆ n, α n), (ctblOrd_iSup hα).succ, fun K hK' ↦
    iteratedDerivedSet_succ_eq_empty fun x hx ↦ hq (mem_iInter.2 fun n ↦ ?_)⟩
  by_contra hxn
  have h1 := iteratedDerivedSet_inter_subset (hV n).isOpen_compl _ ⟨hx, hxn⟩
  have h2 := iteratedDerivedSet_antitone _ (Ordinal.le_iSup α n) h1
  rw [show K ∩ (V n)ᶜ = K \ V n from rfl, hK n _ (mem_image_of_mem _ hK')] at h2
  exact h2

/-- A family of subsets of a countable compact set is thin. -/
theorem isThin_of_subset_compact [T2Space X] {𝒦 : Set (Set X)} {M : Set X} (hM : IsCompact M)
    (hc : M.Countable) (h : ∀ K ∈ 𝒦, K ⊆ M) : IsThin 𝒦 := by
  obtain ⟨α, hα, hMα⟩ := exists_iteratedDerivedSet_eq_empty hM hc
  exact ⟨α, hα, fun K hK ↦ subset_empty_iff.1 (hMα ▸ iteratedDerivedSet_mono (h K hK) α)⟩

end Thin

/-! ### Compact sets of large rank in `ℚ` -/

/-- A point together with a sequence of compact sets shrinking to it is compact. -/
theorem isCompact_insert_iUnion {X : Type*} [PseudoMetricSpace X] {p : X} {K : ℕ → Set X}
    {r : ℕ → ℝ} (hK : ∀ n, IsCompact (K n)) (hsub : ∀ n, K n ⊆ Metric.ball p (r n))
    (hr : Tendsto r atTop (𝓝 0)) : IsCompact (insert p (⋃ n, K n)) := by
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro f hf
  by_cases hex : ∃ n, K n ∈ f
  · obtain ⟨n, hn⟩ := hex
    obtain ⟨x, hx, hfx⟩ := (hK n).ultrafilter_le_nhds f (le_principal_iff.2 hn)
    exact ⟨x, mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hx⟩), hfx⟩
  simp only [not_exists] at hex
  refine ⟨p, mem_insert _ _, fun s hs ↦ ?_⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hr) δ hδ
  have hcompl : ∀ n, (K n)ᶜ ∈ f := fun n ↦ (Ultrafilter.compl_mem_iff_notMem).2 (hex n)
  have hfin : (⋂ n ∈ Finset.range N, (K n)ᶜ) ∈ f :=
    (Finset.range N).iInter_mem_sets.2 fun n _ ↦ hcompl n
  filter_upwards [le_principal_iff.1 hf, hfin] with x hx hxN
  apply hball
  rcases hx with rfl | hx
  · exact Metric.mem_ball_self hδ
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  have hnN : N ≤ n := by
    by_contra hlt
    exact (mem_iInter₂.1 hxN n (Finset.mem_range.2 (not_le.1 hlt))) hn
  have := hsub n hn
  have hr' := hN n hnN
  rw [Real.dist_eq, sub_zero] at hr'
  exact Metric.ball_subset_ball ((le_abs_self _).trans hr'.le) this

/-- In `ℚ`, for every countable ordinal `α`, every point `p` is the centre of compact sets in
arbitrarily small balls around `p` whose `α`-th derivative contains `p`. -/
theorem exists_compact_mem_iteratedDerivedSet (α : Ordinal.{0}) (hα : CtblOrd α) (p ε : ℚ)
    (hε : 0 < ε) :
    ∃ K : Set ℚ, IsCompact K ∧ K ⊆ Metric.ball p ε ∧ p ∈ iteratedDerivedSet K α := by
  induction α using WellFoundedLT.induction generalizing p ε with
  | _ α ih =>
  rcases (Iio α).eq_empty_or_nonempty with h0 | hne
  · refine ⟨{p}, isCompact_singleton, singleton_subset_iff.2 (Metric.mem_ball_self ?_), ?_⟩
    · exact_mod_cast hε
    refine mem_iteratedDerivedSet_iff.2 ⟨rfl, fun β hβ ↦ ?_⟩
    exact absurd (show β ∈ Iio α from hβ) (h0 ▸ notMem_empty β)
  obtain ⟨e₀, he₀⟩ := Countable.exists_eq_range hα hne
  set e : ℕ → Ordinal.{0} := fun n ↦ e₀ n.unpair.1 with he
  have helt : ∀ n, e n < α := fun n ↦ by
    have : e n ∈ range e₀ := ⟨_, rfl⟩
    rw [← he₀] at this
    exact this
  set c : ℕ → ℚ := fun n ↦ ε / (2 * (n + 2)) with hc
  have hcpos : ∀ n, 0 < c n := fun n ↦ by positivity
  have hK := fun n ↦ ih (e n) (helt n) (hα.mono (helt n).le) (p + c n) (c n) (hcpos n)
  choose K hKc hKb hKp using hK
  have hsub : ∀ n, K n ⊆ Metric.ball p (2 * c n) := by
    intro n x hx
    have h1 := hKb n hx
    rw [Metric.mem_ball, Rat.dist_eq] at h1 ⊢
    have hc' : (0 : ℝ) < c n := by exact_mod_cast hcpos n
    push_cast at h1 ⊢
    rw [abs_lt] at h1 ⊢
    constructor <;> linarith [h1.1, h1.2]
  have hr : Tendsto (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) atTop (𝓝 0) := by
    have : (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) = fun n : ℕ ↦ (ε : ℝ) / ((n : ℝ) + 2) := by
      funext n
      simp only [hc]
      push_cast
      field_simp
    rw [this]
    have h2 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
      tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop
    simpa [div_eq_mul_inv] using h2.inv_tendsto_atTop.const_mul (ε : ℝ)
  refine ⟨insert p (⋃ n, K n), isCompact_insert_iUnion hKc hsub hr, ?_, ?_⟩
  · rintro x (rfl | hx)
    · exact Metric.mem_ball_self (by exact_mod_cast hε)
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    refine Metric.ball_subset_ball ?_ (hsub n hn)
    have : 2 * c n ≤ ε := by
      simp only [hc]
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      nlinarith [hε, (Nat.cast_nonneg n : (0 : ℚ) ≤ n)]
    exact_mod_cast this
  refine mem_iteratedDerivedSet_iff.2 ⟨mem_insert _ _, fun β hβ ↦ ?_⟩
  obtain ⟨m, hm⟩ : β ∈ range e₀ := he₀ ▸ hβ
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨k, hk⟩ := exists_nat_gt (ε / δ)
  set n := Nat.pair m k
  have hen : e n = β := by simp [he, n, hm]
  have hmem : p + c n ∈ iteratedDerivedSet (insert p (⋃ n, K n)) β :=
    hen ▸ iteratedDerivedSet_mono ((subset_iUnion K n).trans (subset_insert _ _)) _ (hKp n)
  refine ⟨p + c n, ⟨hball ?_, hmem⟩, ?_⟩
  · rw [Metric.mem_ball, Rat.dist_eq]
    push_cast
    rw [add_sub_cancel_left, abs_of_pos (by exact_mod_cast hcpos n)]
    have hkn : (k : ℝ) ≤ n := by exact_mod_cast Nat.right_le_pair m k
    have hεδ : (ε : ℝ) < k * δ := by
      have := (div_lt_iff₀ hδ).1 hk
      linarith
    simp only [hc]
    push_cast
    rw [div_lt_iff₀ (by positivity)]
    nlinarith
  · intro h
    have := hcpos n
    linarith [show (p + c n : ℚ) = p from h]

/-- The compact subsets of a ball of `ℚ` do not form a thin family. -/
theorem not_isThin_compacts_ball (p ε : ℚ) (hε : 0 < ε) :
    ¬ IsThin {K : Set ℚ | IsCompact K ∧ K ⊆ Metric.ball p ε} := by
  rintro ⟨α, hα, hK⟩
  obtain ⟨K, hKc, hKb, hp⟩ := exists_compact_mem_iteratedDerivedSet α hα p ε hε
  rw [hK K ⟨hKc, hKb⟩] at hp
  exact hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1443
