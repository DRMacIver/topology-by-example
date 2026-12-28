/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.TinyBundle004
import TopologyByExample.OpenProblems.Resolved.KurepaTree
import TopologyByExample.OpenProblems.Resolved.SpecialOrders

/-!
# The space of antichains of a tree

Let `T` be a tree order and let `X` be the compact space of all antichains of `T`, a subspace of
the power set of `T`. Suppose that there is a metrizable topology on `C(X)` which agrees with the
topology of pointwise convergence on all compact subsets of `C_p(X)`. The characteristic functions
of the sets of all antichains which contain a given element `t` converge pointwise to `0` along
every sequence of pairwise comparable elements. Hence `T` is a countable union of sets without
infinite chains, and so of antichains.

On the other hand, if all subsets of `T` of cardinality at most `ℵ₁` are countable unions of
antichains, then `ℵ₁` is a caliber of `X`, by a `Δ`-system argument. Under `MA(ℵ₁)` Kurepa's tree
of bounded well-ordered sets of rational numbers has this property, by the theorem of Baumgartner,
Malitz and Reinhardt, but it is not a countable union of antichains.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.AntichainSpace

variable (T : Type) [PartialOrder T]

/-- The space of all antichains of `T`, given by their characteristic functions. -/
abbrev Space : Type := {x : T → Bool // ∀ s t, s < t → ¬ (x s = true ∧ x t = true)}

variable {T}

private theorem compactSpace : CompactSpace (Space T) := by
  suffices h : IsClosed {x : T → Bool | ∀ s t, s < t → ¬ (x s = true ∧ x t = true)} from
    isCompact_iff_compactSpace.mp h.isCompact
  simp only [ofPred_forall]
  refine isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ ?_
  exact (isClosed_discrete {b : Bool × Bool | ¬ (b.1 = true ∧ b.2 = true)}).preimage
    (f := fun x : T → Bool ↦ (x s, x t)) ((continuous_apply s).prodMk (continuous_apply t))

/-! ### Metrizability on compacta -/

private theorem exists_dist {Y : Type} [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace Y] :
    ∃ d : Y → Y → ℝ, (∀ x y, x ≠ y → 0 < d x y) ∧
      ∀ (u : ℕ → Y) (y : Y), Tendsto u atTop (𝓝 y) → Tendsto (fun i ↦ d (u i) y) atTop (𝓝 0) := by
  let _ := TopologicalSpace.metrizableSpaceMetric Y
  exact ⟨dist, fun _ _ ↦ dist_pos.mpr, fun _ _ h ↦ tendsto_iff_dist_tendsto_zero.mp h⟩

/-- A convergent sequence together with its limit, as a sequence in a subspace. -/
private theorem tendsto_sub {Y : Type} [TopologicalSpace Y] {u : ℕ → Y} {y : Y}
    (hu : Tendsto u atTop (𝓝 y)) :
    Tendsto (fun i ↦ (⟨u i, Or.inr ⟨i, rfl⟩⟩ : (insert y (range u) : Set Y))) atTop
      (𝓝 ⟨y, Or.inl rfl⟩) := tendsto_subtype_rng.mpr hu

/-- In a space which is jointly metrizable on compacta the distances of the terms of a convergent
sequence to its limit tend to `0` for a suitable metric. -/
private theorem exists_dist_of_jcm {Y : Type} [t : TopologicalSpace Y]
    (h : QagtPartQ3.IsJCMSpace Y) :
    ∃ d : Y → Y → ℝ, (∀ x y, x ≠ y → 0 < d x y) ∧
      ∀ (u : ℕ → Y) (y : Y), Tendsto u atTop (𝓝 y) → Tendsto (fun i ↦ d (u i) y) atTop (𝓝 0) := by
  have hs (u : ℕ → Y) (y : Y) (hu : Tendsto u atTop (𝓝 y)) := tendsto_sub hu
  have hK (u : ℕ → Y) (y : Y) (hu : Tendsto u atTop (𝓝 y)) := hu.isCompact_insert_range
  obtain ⟨m, hm, h⟩ := h
  obtain ⟨d, hd, hd'⟩ := @exists_dist Y m hm
  exact ⟨d, hd, fun u y hu ↦ hd' u y ((@Continuous.tendsto _ _ (@instTopologicalSpaceSubtype _ _ t)
    m _ (h _ (hK u y hu)).1 _).comp (hs u y hu))⟩

/-- The characteristic function of the set of all antichains which contain `t`. -/
private noncomputable def chi (t : T) : CpSpace (Space T) :=
  ⟨fun x ↦ if x.val t = true then 1 else 0,
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b = true then (1 : ℝ) else 0)).comp
      ((continuous_apply t).comp continuous_subtypeVal)⟩

/-- The zero function. -/
private noncomputable def zero : CpSpace (Space T) := ⟨fun _ ↦ 0, continuous_const⟩

private theorem chi_ne (t : T) : chi t ≠ zero := by
  classical
  intro h
  let x : Space T := ⟨fun s ↦ decide (s = t), fun a b hab h ↦
    hab.ne ((of_decide_eq_true h.1).trans (of_decide_eq_true h.2).symm)⟩
  have := congrFun (congrArg Subtype.val h) x
  simp [chi, zero, x] at this

private theorem tendsto_chi {t : ℕ → T} (ht : ∀ i j, i ≠ j → t i < t j ∨ t j < t i) :
    Tendsto (fun i ↦ chi (t i)) atTop (𝓝 zero) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ tendsto_const_nhds.congr' ?_)
  have hs : {i | x.val (t i) = true}.Subsingleton := by
    intro i hi j hj
    by_contra hij
    rcases ht i j hij with h | h
    exacts [x.property _ _ h ⟨hi, hj⟩, x.property _ _ h ⟨hj, hi⟩]
  filter_upwards [Nat.cofinite_eq_atTop ▸ hs.finite.compl_mem_cofinite] with i hi
  exact (ite_eq_right hi).symm

/-- If the function space is jointly metrizable on compacta, then the tree order is special. -/
private theorem exists_coloring (htree : ∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x)
    (h : QagtPartQ3.IsJCMSpace (CpSpace (Space T))) :
    ∃ c : T → ℕ, ∀ x y, x < y → c x ≠ c y := by
  obtain ⟨d, hd, hd'⟩ := exists_dist_of_jcm h
  choose k hk using fun t ↦ exists_nat_one_div_lt (hd _ _ (chi_ne (T := T) t))
  have hno (n : ℕ) (t : ℕ → T) (ht : ∀ i j, i ≠ j → t i < t j ∨ t j < t i)
      (htk : ∀ i, k (t i) = n) : False := by
    obtain ⟨i, hi⟩ := ((hd' _ _ (tendsto_chi ht)).eventually_lt_const
      (Nat.one_div_pos_of_nat (α := ℝ) (n := n))).exists
    exact (hi.trans (htk i ▸ hk (t i))).false
  have hfin (t : T) : {s | s < t ∧ k s = k t}.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    refine hno (k t) (fun i ↦ (e i).val) (fun i j hij ↦ ?_) fun i ↦ (e i).property.2
    have hne : (e i).val ≠ (e j).val := fun h ↦ hij (e.injective (Subtype.ext h))
    rcases htree _ _ t (e i).property.1 (e j).property.1 with h | h
    exacts [.inl (lt_of_le_of_ne h hne), .inr (lt_of_le_of_ne h hne.symm)]
  refine ⟨fun t ↦ Nat.pair (k t) {s | s < t ∧ k s = k t}.ncard, fun x y hxy hc ↦ ?_⟩
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hc
  refine (ncard_lt_ncard ?_ (hfin y)).ne h2
  refine ⟨fun s hs ↦ ⟨hs.1.trans hxy, hs.2.trans h1⟩, fun h ↦ ?_⟩
  exact lt_irrefl x (h ⟨hxy, h1⟩).1

/-! ### Calibers -/

private theorem exists_uncountable_fiber {α β : Type} [Countable β] {S : Set α}
    (hS : ¬ S.Countable) (φ : α → β) : ∃ b, ¬ {a ∈ S | φ a = b}.Countable := by
  by_contra! h
  exact hS ((countable_iUnion h).mono fun a ha ↦
    mem_iUnion.mpr ⟨φ a, show a ∈ S ∧ φ a = φ a from ⟨ha, rfl⟩⟩)

private theorem not_countable_iff_le {α : Type} {S : Set α} :
    ¬ S.Countable ↔ Cardinal.aleph 1 ≤ #S := by
  rw [Cardinal.aleph_one_le_iff, ← not_le, Cardinal.le_aleph0_iff_set_countable]

/-- If all subsets of size at most `ℵ₁` of a tree order are special, then `ℵ₁` is a caliber of the
space of antichains. -/
private theorem exists_common_point (htree : ∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x)
    (hsp : ∀ W : Set T, #W ≤ Cardinal.aleph 1 →
      ∃ c : T → ℕ, ∀ x ∈ W, ∀ y ∈ W, x < y → c x ≠ c y)
    {I : Type} (hI : #I = Cardinal.aleph 1) (U : I → Set (Space T))
    (hU : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) :
    ∃ S : Set I, ¬ S.Countable ∧ (⋂ i ∈ S, U i).Nonempty := by
  classical
  have hbasic (i : I) : ∃ (x : Space T) (E : Finset T),
      ∀ y : Space T, (∀ t ∈ E, y.val t = x.val t) → y ∈ U i := by
    obtain ⟨x, hx⟩ := (hU i).2
    obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.mp (hU i).1
    obtain ⟨E, u, hu, hE⟩ := isOpen_pi_iff.mp hV x.val (hVU.symm.subset hx)
    refine ⟨x, E, fun y hy ↦ hVU.subset (hE fun t ht ↦ ?_)⟩
    rw [hy t ht]
    exact (hu t ht).2
  choose x E hE using hbasic
  let F (i : I) : Set T := {t | t ∈ E i ∧ (x i).val t = true}
  have hF (i : I) : (F i).Finite := (E i).finite_toSet.subset fun t ht ↦ ht.1
  have hanti (i : I) {s t : T} (hs : s ∈ F i) (ht : t ∈ F i) : ¬ s < t := fun h ↦
    (x i).property s t h ⟨hs.2, ht.2⟩
  let W : Set T := ⋃ i, F i
  obtain ⟨c, hc⟩ := hsp W (by
    refine (mk_iUnion_le F).trans ?_
    refine mul_le_of_le (Cardinal.aleph0_le_aleph 1) ?_ ?_
    · exact hI.le
    · exact ciSup_le' fun i ↦ (hF i).lt_aleph0.le.trans (Cardinal.aleph0_le_aleph 1))
  have huniv : ¬ (univ : Set I).Countable := by
    rw [not_countable_iff_le, mk_univ, hI]
  choose n hn using fun i ↦ ((hF i).image c).bddAbove
  obtain ⟨n₀, hn₀⟩ := exists_uncountable_fiber huniv n
  -- the elements of `W` of colour at most `n₀` below an element of `F i`
  let R (i : I) : Set T := {t | t ∈ W ∧ c t ≤ n₀ ∧ ∃ s ∈ F i, t < s}
  have hR (i : I) : (R i).Finite := by
    refine ((hF i).biUnion (t := fun s ↦ {t | t ∈ W ∧ c t ≤ n₀ ∧ t < s}) fun s _ ↦ ?_).subset ?_
    · refine Finite.of_finite_image (f := c) ((finite_Iic n₀).subset ?_) ?_
      · rintro _ ⟨t, ht, rfl⟩
        exact ht.2.1
      · intro a ha b hb hab
        by_contra hne
        rcases htree a b s ha.2.2 hb.2.2 with h | h
        · exact hc a ha.1 b hb.1 (lt_of_le_of_ne h hne) hab
        · exact hc b hb.1 a ha.1 (lt_of_le_of_ne h (Ne.symm hne)) hab.symm
    · rintro t ⟨ht, hct, s, hs, hts⟩
      exact mem_biUnion hs ⟨ht, hct, hts⟩
  let H (i : I) : Finset T := E i ∪ (hR i).toFinset
  obtain ⟨S, hS, hSc, D, -, hdisj⟩ := Morita.exists_deltaSystem Cardinal.isRegular_aleph_one
    Cardinal.aleph0_lt_aleph_one (not_countable_iff_le.mp hn₀) H
  obtain ⟨v, hv⟩ := exists_uncountable_fiber (not_countable_iff_le.mpr hSc)
    fun i ↦ (fun t : D ↦ (decide ((t : T) ∈ F i), decide ((t : T) ∈ R i)))
  let S' : Set I := {i ∈ S | (fun t : D ↦ (decide ((t : T) ∈ F i), decide ((t : T) ∈ R i))) = v}
  have hFtrace {i j : I} (hi : i ∈ S') (hj : j ∈ S') {t : T} (ht : t ∈ D) (h : t ∈ F i) :
      t ∈ F j := by
    have := congrArg Prod.fst (congrFun (hi.2.trans hj.2.symm) ⟨t, ht⟩)
    exact of_decide_eq_true (this.symm.trans (decide_eq_true h))
  have hRtrace {i j : I} (hi : i ∈ S') (hj : j ∈ S') {t : T} (ht : t ∈ D) (h : t ∈ R i) :
      t ∈ R j := by
    have := congrArg Prod.snd (congrFun (hi.2.trans hj.2.symm) ⟨t, ht⟩)
    exact of_decide_eq_true (this.symm.trans (decide_eq_true h))
  have hD {i j : I} (hi : i ∈ S') (hj : j ∈ S') (hij : i ≠ j) {t : T} (h1 : t ∈ H i)
      (h2 : t ∈ H j) : t ∈ D := by
    by_contra ht
    exact Finset.disjoint_left.mp (hdisj hi.1 hj.1 hij) (Finset.mem_sdiff.mpr ⟨h1, ht⟩)
      (Finset.mem_sdiff.mpr ⟨h2, ht⟩)
  have hEH {i : I} {t : T} (h : t ∈ E i) : t ∈ H i := Finset.mem_union_left _ h
  have hFW {i : I} (hi : i ∈ S') {t : T} (h : t ∈ F i) : t ∈ W ∧ c t ≤ n₀ :=
    ⟨mem_iUnion.mpr ⟨i, h⟩, (hn i (mem_image_of_mem c h)).trans (hS hi.1).2.le⟩
  let y : Space T := ⟨fun t ↦ decide (∃ i ∈ S', t ∈ F i), fun s t hst h ↦ by
    obtain ⟨i, hi, hs⟩ := of_decide_eq_true h.1
    obtain ⟨j, hj, ht⟩ := of_decide_eq_true h.2
    have hsR : s ∈ R j := ⟨(hFW hi hs).1, (hFW hi hs).2, t, ht, hst⟩
    by_cases hij : i = j
    · exact hanti i hs (hij ▸ ht) hst
    have hsD : s ∈ D := hD hi hj hij (hEH hs.1)
      (Finset.mem_union_right _ ((hR j).mem_toFinset.mpr hsR))
    obtain ⟨-, -, u, hu, hsu⟩ := hRtrace hj hi hsD hsR
    exact hanti i hs hu hsu⟩
  refine ⟨S', hv, y, mem_iInter₂.mpr fun i hi ↦ hE i y fun t ht ↦ ?_⟩
  cases hx : (x i).val t with
  | true => exact decide_eq_true ⟨i, hi, ht, hx⟩
  | false =>
    refine decide_eq_false ?_
    rintro ⟨j, hj, htj⟩
    have hij : j ≠ i := by
      rintro rfl
      exact Bool.false_ne_true (hx.symm.trans htj.2)
    have := hFtrace hj hi (hD hj hi hij (hEH htj.1) (hEH ht)) htj
    exact Bool.false_ne_true (hx.symm.trans this.2)

/-- TBE-OP-1435 fails under `MA(ℵ₁)`: there is a compact Hausdorff space with caliber `ℵ₁` whose
function space is not jointly metrizable on compacta. -/
public theorem op1435 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ QagtPartQ3.TkachukCompactCaliberAlephOneImpliesCpJcm := by
  intro h
  obtain ⟨T, _, htree, hchain, hT⟩ := KurepaTree.exists_tree
  refine absurd (exists_coloring htree (h (Space T) compactSpace inferInstance fun U hU ↦ ?_)) ?_
  · have hI : #OrdinalCombinatorics.OmegaOne = Cardinal.aleph 1 :=
      (Cardinal.mk_toType _).trans (by simp)
    have hsp (W : Set T) (hW : #W ≤ Cardinal.aleph 1) :
        ∃ c : T → ℕ, ∀ x ∈ W, ∀ y ∈ W, x < y → c x ≠ c y := by
      classical
      have hchainW (C : Set W) (hC : IsChain (· ≤ ·) C) : C.Countable := by
        refine countable_of_injective_of_countable_image Subtype.val_injective.injOn (hchain _ ?_)
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
        exact hC ha hb fun h ↦ hab (h ▸ rfl)
      obtain ⟨c, hc⟩ := SpecialOrders.exists_coloring (T := W) hMA
        (fun x y z hx hy ↦ htree x y z hx hy) hchainW hW
      refine ⟨fun t ↦ if h : t ∈ W then c ⟨t, h⟩ else 0, fun x hx y hy hxy ↦ ?_⟩
      simpa [hx, hy] using hc ⟨x, hx⟩ ⟨y, hy⟩ hxy
    obtain ⟨S, hS, hSU⟩ := exists_common_point htree hsp hI U hU
    exact ⟨S, (mk_set_le S).antisymm (hI ▸ not_countable_iff_le.mp hS), hSU⟩
  · rintro ⟨c, hc⟩
    obtain ⟨x, y, hxy, he⟩ := hT c
    exact hc x y hxy he

end TopologyByExample.OpenProblems.Resolved.AntichainSpace
