/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.SplitDominating
import TopologyByExample.OpenProblems.Resolved.BlockReals
import TopologyByExample.OpenProblems.Resolved.SelGroupable
import TopologyByExample.OpenProblems.Resolved.SplitTau
import TopologyByExample.Theorems.TsabanSelection.LargeCovers

/-!
# Large covers of products with a compact set

Let `Y` be a set of sequences of natural numbers such that, for every infinite set `A`, almost all
intervals of the partition given by some member of `Y` meet `A`. For a subset `x` of the natural
numbers and `y` in `Y` select from each interval of `y` the first element of `x`, or the left end
if there is none. The sets of all pairs `(x, y)` for which `k` is selected form a clopen large
cover of the product of the Cantor space and `Y` that is not the disjoint union of two families
that contain large covers. Under the continuum hypothesis such a set `Y` can be chosen so that
every open large cover of `Y` is a union of this kind. So the property `Split(Λ, Λ)` is not
preserved by products with compact sets of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal PiNat

namespace TopologyByExample.OpenProblems.Resolved.CofiniteTrees

open SelectionPrinciples

/-- The number `k` is the first element of `x` in `[p, q)`, or `k = p` and there is no such
element. -/
def First (x : ℕ → Bool) (p q k : ℕ) : Prop :=
  (p ≤ k ∧ k < q) ∧ ((x k = true ∧ ∀ j ∈ Finset.Ico p k, x j = false) ∨
    k = p ∧ ∀ j ∈ Finset.Ico p q, x j = false)

theorem exists_first (x : ℕ → Bool) {p q : ℕ} (h : p < q) : ∃ k, First x p q k := by
  classical
  by_cases hx : ∃ k, p ≤ k ∧ k < q ∧ x k = true
  · obtain ⟨h1, h2, h3⟩ := Nat.find_spec hx
    refine ⟨Nat.find hx, ⟨h1, h2⟩, .inl ⟨h3, fun j hj ↦ ?_⟩⟩
    obtain ⟨hj1, hj2⟩ := Finset.mem_Ico.mp hj
    exact Bool.eq_false_iff.mpr fun hc ↦ Nat.find_min hx hj2 ⟨hj1, hj2.trans h2, hc⟩
  · refine ⟨p, ⟨le_rfl, h⟩, .inr ⟨rfl, fun j hj ↦ ?_⟩⟩
    obtain ⟨hj1, hj2⟩ := Finset.mem_Ico.mp hj
    exact Bool.eq_false_iff.mpr fun hc ↦ hx ⟨j, hj1, hj2, hc⟩

theorem First.mem {x : ℕ → Bool} {p q k a : ℕ} (h : First x p q k) (hpa : p ≤ a) (haq : a < q)
    (ha : x a = true) : x k = true :=
  h.2.elim And.left fun h ↦ (Bool.false_ne_true ((h.2 a (Finset.mem_Ico.mpr ⟨hpa, haq⟩)).symm.trans
    ha)).elim

theorem isOpen_first (p q k : ℕ) : IsOpen {x : ℕ → Bool | First x p q k} := by
  have h (j : ℕ) (c : Bool) : IsOpen {x : ℕ → Bool | x j = c} :=
    (isOpen_discrete ({c} : Set Bool)).preimage
      (continuous_apply j : Continuous fun x : ℕ → Bool ↦ x j)
  have h' (a : Finset ℕ) : IsOpen {x : ℕ → Bool | ∀ j ∈ a, x j = false} := by
    have : {x : ℕ → Bool | ∀ j ∈ a, x j = false} = ⋂ j ∈ a, {x | x j = false} := by
      ext x
      simp
    rw [this]
    exact isOpen_biInter_finset fun j _ ↦ h j false
  exact isOpen_const.and (((h k true).inter (h' _)).union (isOpen_const.inter (h' _)))

/-- The pairs for which `k` is selected in some interval. -/
def selected (k : ℕ) : Set ((ℕ → Bool) × (ℕ → ℕ)) :=
  {z | ∃ n, First z.1 (edge z.2 n) (edge z.2 (n + 1)) k}

theorem continuous_edge (n : ℕ) : Continuous fun y : ℕ → ℕ ↦ edge y n := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    simp only [edge_succ]
    exact (ih.add (continuous_apply n)).add continuous_const

theorem isOpen_selected (k : ℕ) : IsOpen (selected k) := by
  have : selected k = ⋃ n : ℕ, ⋃ p : ℕ, ⋃ q : ℕ, {x : ℕ → Bool | First x p q k} ×ˢ
      ((fun y ↦ edge y n) ⁻¹' {p} ∩ (fun y ↦ edge y (n + 1)) ⁻¹' {q}) := by
    ext z
    simp only [selected, mem_ofPred_eq, mem_iUnion, mem_prod, mem_inter_iff, mem_preimage,
      mem_singleton_iff]
    exact exists_congr fun n ↦ ⟨fun h ↦ ⟨_, _, h, rfl, rfl⟩, by rintro ⟨_, _, h, rfl, rfl⟩; exact h⟩
  rw [this]
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun q ↦ (isOpen_first p q k).prod
    (((isOpen_discrete _).preimage (continuous_edge n)).inter
      ((isOpen_discrete _).preimage (continuous_edge (n + 1))))

theorem infinite_selected (z : (ℕ → Bool) × (ℕ → ℕ)) : {k | z ∈ selected k}.Infinite := by
  refine infinite_of_forall_exists_gt fun m ↦ ?_
  obtain ⟨k, hk⟩ := exists_first z.1 (edge_strictMono z.2 (m + 1).lt_succ_self)
  exact ⟨k, ⟨m + 1, hk⟩, ((edge_strictMono z.2).le_apply (x := m + 1)).trans hk.1.1⟩

theorem selected_single {y : ℕ → ℕ} {k k' : ℕ} (hk : k ≤ y 0) (hk' : k' ≤ y 0) (h : k ≠ k') :
    ((fun j ↦ decide (j = k), y) : (ℕ → Bool) × (ℕ → ℕ)) ∈ selected k ∧
      ((fun j ↦ decide (j = k), y) : (ℕ → Bool) × (ℕ → ℕ)) ∉ selected k' := by
  have h1 : edge y 1 = y 0 + 1 := by rw [edge_succ, edge_zero, Nat.zero_add]
  constructor
  · refine ⟨0, ⟨Nat.zero_le _, ?_⟩, .inl ⟨decide_eq_true rfl, fun j hj ↦ ?_⟩⟩
    · exact (Nat.lt_succ_of_le hk).trans_eq h1.symm
    · exact decide_eq_false (Finset.mem_Ico.mp hj).2.ne
  · rintro ⟨n, hn⟩
    obtain rfl : n = 0 := by
      by_contra hc
      have := (edge_strictMono y).monotone (Nat.one_le_iff_ne_zero.mpr hc)
      have := hn.1.1
      lia
    have := hn.mem (a := k) (Nat.zero_le _) ((Nat.lt_succ_of_le hk).trans_eq h1.symm)
      (decide_eq_true rfl)
    exact h (of_decide_eq_true this).symm

/-- If the intervals of `y` follow `A`, then for some `x` only finitely many numbers outside `A`
are selected. -/
theorem Follows.finite_selected {A : Set ℕ} {y : ℕ → ℕ} (h : Follows A y) :
    ∃ x, {k ∈ Aᶜ | (x, y) ∈ selected k}.Finite := by
  classical
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  refine ⟨fun k ↦ decide (k ∈ A), (finite_Iio (edge y N)).subset ?_⟩
  rintro k ⟨hkA, n, hn⟩
  by_contra hk
  have hNn : N ≤ n := by
    by_contra! hc
    exact hk (hn.1.2.trans_le ((edge_strictMono y).monotone hc))
  obtain ⟨a, ha, h1, h2⟩ := hN n hNn
  exact hkA (of_decide_eq_true (hn.mem h1 h2 (decide_eq_true ha)))

/-- The product of a space that maps onto the Cantor space with a space that maps onto a dominating
family has a large cover that does not split. -/
theorem not_split_prod {K Z : Type} [TopologicalSpace K] [TopologicalSpace Z] {Y : Set (ℕ → ℕ)}
    (hY : ∀ A : Set ℕ, A.Infinite → ∃ y ∈ Y, Follows A y) (hY0 : ∀ N, ∃ y ∈ Y, y 0 = N)
    {r : K → ℕ → Bool} (hr : Continuous r) (hrs : Function.Surjective r)
    {q : Z → ℕ → ℕ} (hq : Continuous q) (hqs : ∀ y ∈ Y, ∃ z, q z = y) :
    ¬SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers (K × Z))
      (SpmAndArxivSurveys.largeCovers (K × Z)) := by
  classical
  intro h
  let U (k : ℕ) : Set (K × Z) := (fun z ↦ (r z.1, q z.2)) ⁻¹' selected k
  have hU (k) : IsOpen (U k) := (isOpen_selected k).preimage
    ((hr.comp continuous_fst).prodMk (hq.comp continuous_snd))
  have hpt (x) {y} (hy : y ∈ Y) : ∃ z : K × Z, (r z.1, q z.2) = (x, y) := by
    obtain ⟨a, rfl⟩ := hrs x
    obtain ⟨b, rfl⟩ := hqs y hy
    exact ⟨(a, b), rfl⟩
  have hsep {k k' : ℕ} (hkk : k ≠ k') : ∃ z, z ∈ U k ∧ z ∉ U k' := by
    obtain ⟨y, hy, hy0⟩ := hY0 (max k k')
    obtain ⟨z, hz⟩ := hpt (fun j ↦ decide (j = k)) hy
    have := selected_single (hy0 ▸ le_max_left k k') (hy0 ▸ le_max_right k k') hkk
    exact ⟨z, by rw [mem_preimage, hz]; exact this.1, by rw [mem_preimage, hz]; exact this.2⟩
  have hinj : Function.Injective U := fun k k' hk ↦ by
    by_contra hkk
    obtain ⟨z, hz, hz'⟩ := hsep hkk
    exact hz' (hk ▸ hz)
  have hlarge : range U ∈ SpmAndArxivSurveys.largeCovers (K × Z) := by
    have hi (z : K × Z) : {u ∈ range U | z ∈ u}.Infinite := by
      refine ((infinite_selected (r z.1, q z.2)).image hinj.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨mem_range_self k, hk⟩
    refine ⟨⟨⟨range_nonempty U, fun z ↦ (hi z).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨k, hk⟩
      obtain ⟨z, -, hz⟩ := hsep (k.succ_ne_self)
      exact hz (hk ▸ mem_univ z)
    · rintro _ ⟨k, rfl⟩
      exact hU k
  have key {A : Set ℕ} (hA : A.Infinite) {𝒱 : Set (Set (K × Z))} (h𝒱 : 𝒱 ⊆ U '' Aᶜ)
      (hl : 𝒱 ∈ SpmAndArxivSurveys.largeCovers (K × Z)) : False := by
    obtain ⟨y, hy, hyA⟩ := hY A hA
    obtain ⟨x, hx⟩ := hyA.finite_selected
    obtain ⟨z, hz⟩ := hpt x hy
    refine hl.2 z ((hx.image U).subset ?_)
    rintro u ⟨hu, hzu⟩
    obtain ⟨k, hk, rfl⟩ := h𝒱 hu
    exact ⟨k, ⟨hk, hz ▸ hzu⟩, rfl⟩
  obtain ⟨𝒰₁, 𝒰₂, hd, hu, ⟨𝒱₁, h𝒱₁, hl₁⟩, 𝒱₂, h𝒱₂, hl₂⟩ := h _ hlarge
  have hsub {𝒱 𝒲 : Set (Set (K × Z))} (h1 : 𝒱 ⊆ range U) (h2 : Disjoint 𝒲 𝒱) :
      𝒱 ⊆ U '' {k | U k ∈ 𝒲}ᶜ := fun u huV ↦ by
    obtain ⟨k, rfl⟩ := h1 huV
    exact ⟨k, fun hk ↦ h2.le_bot ⟨hk, huV⟩, rfl⟩
  by_cases hA : {k | U k ∈ 𝒰₁}.Infinite
  · exact key hA (hsub (h𝒱₂.trans (hu ▸ subset_union_right)) (hd.mono_right h𝒱₂)) hl₂
  · refine key (A := {k | U k ∈ 𝒰₁}ᶜ) (not_infinite.mp hA).infinite_compl ?_ hl₁
    rw [compl_compl]
    intro u hu'
    obtain ⟨k, rfl⟩ := (h𝒱₁.trans (hu ▸ subset_union_left)) hu'
    exact ⟨k, h𝒱₁ hu', rfl⟩

/-- If index sets of open sets split on `Y`, then the open large covers of a space with the
topology induced by a map into `Y` split. -/
theorem split_of_index {Z : Type} [TopologicalSpace Z] [LindelofSpace Z] {Y : Set (ℕ → ℕ)}
    (hY : ∀ U : ℕ → Set (ℕ → ℕ), (∀ k, IsOpen (U k)) → (∀ y ∈ Y, {k | y ∈ U k}.Infinite) →
      ∃ B : Set ℕ, ∀ y ∈ Y, {k ∈ B | y ∈ U k}.Infinite ∧ {k ∈ Bᶜ | y ∈ U k}.Infinite)
    {q : Z → ℕ → ℕ} (hq : IsInducing q) (hqY : ∀ z, q z ∈ Y) (hqs : ∀ y ∈ Y, ∃ z, q z = y) :
    SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers Z)
      (SpmAndArxivSurveys.largeCovers Z) := by
  intro 𝒰 h𝒰
  have hZ : Nonempty Z := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVl, hVc⟩ := largeCovers_countable h𝒰
  obtain ⟨U, hUi, rfl⟩ := SplitTau.exists_enumeration hVc
    ((hVl.2 hZ.some).mono (sep_subset _ _))
  choose O hO hOU using fun k ↦ hq.isOpen_iff.mp (hVl.1.isOpen _ (mem_range_self k))
  have hmem (z k) : q z ∈ O k ↔ z ∈ U k := by rw [← hOU k]; rfl
  obtain ⟨B, hB⟩ := hY O hO fun y hy ↦ by
    obtain ⟨z, rfl⟩ := hqs y hy
    simp only [hmem]
    refine Infinite.of_image U ((hVl.2 z).mono ?_)
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, hk, rfl⟩
  obtain ⟨𝒰₁, 𝒰₂, hd, hu, h1, h2⟩ := SplitTau.exists_partition hUi hV B
  have hl {C : Set ℕ} (hC : ∀ z, {k ∈ C | q z ∈ O k}.Infinite) :
      U '' C ∈ SpmAndArxivSurveys.largeCovers Z := by
    have hi (z : Z) : {u ∈ U '' C | z ∈ u}.Infinite := by
      refine ((hC z).image hUi.injOn).mono ?_
      rintro _ ⟨k, ⟨hk, hkz⟩, rfl⟩
      exact ⟨mem_image_of_mem U hk, (hmem z k).mp hkz⟩
    refine ⟨⟨⟨(hi hZ.some).nonempty.imp fun _ hu ↦ hu.1, fun z ↦ (hi z).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨k, -, hk⟩
      exact hVl.1.not_univ (hk ▸ mem_range_self k)
    · rintro _ ⟨k, -, rfl⟩
      exact hVl.1.isOpen _ (mem_range_self k)
  exact ⟨𝒰₁, 𝒰₂, hd, hu, ⟨_, h1, hl fun z ↦ (hB _ (hqY z)).1⟩, _, h2,
    hl fun z ↦ (hB _ (hqY z)).2⟩

/-- TBE-OP-4629. Under the continuum hypothesis, `Split(Λ, Λ)` is not preserved by products with
compact sets of reals. -/
theorem op4629 (hCH : continuum.{0} = aleph 1) :
    ¬SelectionAndReals.CompactTimesSplitLambdaLambda := by
  intro h
  obtain ⟨Y, hYA, hY0, hYs⟩ := exists_split_dominating hCH
  obtain ⟨e, -, hec, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  have he : IsEmbedding e := (hec.isClosedEmbedding hei).isEmbedding
  obtain ⟨d, hd⟩ := AnalyticSplitting.exists_embedding_baire
  obtain ⟨r, hr, -, hrs⟩ := BlockSequences.exists_code he Set.univ
  choose q hqd using fun z : ↥(d '' Y) ↦ z.property
  have hq : IsInducing q := (hd.isInducing.of_comp_iff).mp <| by
    rw [show d ∘ q = Subtype.val from funext fun z ↦ (hqd z).2]
    exact .subtypeVal
  have hqs (y) (hy : y ∈ Y) : ∃ z, q z = y :=
    ⟨⟨d y, mem_image_of_mem d hy⟩, hd.injective (hqd _).2⟩
  refine not_split_prod hYA hY0 hr.continuous (fun x ↦ hrs x (mem_univ x)) hq.continuous hqs ?_
  exact h (e '' Set.univ) (d '' Y) (isCompact_univ.image hec)
    (split_of_index hYs hq (fun z ↦ (hqd z).1) hqs)

end TopologyByExample.OpenProblems.Resolved.CofiniteTrees
