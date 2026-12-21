/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

/-!
# Separating closed discrete sets using a small cover

Normality gives a cover whose members have closures hitting at most one point of
the closed discrete set. A point-countable refinement and the density bound reduce
the size to at most the continuum. At each designated point, intersect zero sets
inside a compact neighbourhood to get a closed set of small outer character.
The cover keeps these enlarged sets discrete, so the stationary system argument
at the first uncountable cardinal suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Order

namespace TopologyByExample.SmallCoverCwh

open OrdinalCombinatorics CompactHausdorff

private abbrev Stage := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem stages : #Stage = ℵ₁ := by
  rw [mk_toType, card_ord]

private theorem continuum_le (h : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{0})) :
    (𝔠 : Cardinal.{0}) ≤ ℵ₁ := by
  classical
  have : Infinite Stage := infinite_iff.mpr (stages.symm ▸ aleph0_lt_aleph_one.le)
  have : NoMaxOrder Stage := noMaxOrder_ord_toType_wf aleph0_lt_aleph_one.le
  let i := Infinite.natEmbedding Stage
  have hb : BddAbove (range i) := by
    by_contra hnb
    rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
    have hle : Order.cof Stage ≤ #(range i) := Order.cof_le hnb
    rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord] at hle
    exact aleph0_lt_aleph_one.not_ge (hle.trans (le_aleph0_iff_set_countable.mpr
      (countable_range i)))
  obtain ⟨a, ha⟩ := hb
  obtain ⟨b, hab⟩ := exists_gt a
  obtain ⟨g, hg⟩ := h (fun _ ↦ Set.univ) ⟨fun _ ↦ IsStationary.univ, fun _ _ _ _ ↦ Iff.rfl⟩
  let F (s : Set ℕ) (x : Stage) := if x ∈ i '' s then i 0 else i 1
  choose j hj hjb using fun s ↦ (hg (F s)).isCofinal b
  rw [← mk_set_nat, ← stages]
  apply mk_le_of_injective (f := j)
  intro s t hst
  ext n
  have eq : F s (i n) = F t (i n) := by
    have hn : i n < b := lt_of_le_of_lt (ha (mem_range_self n)) hab
    have H := (hj s).2
    rw [hst] at H
    exact (H ⟨i n, hn.trans_le (hjb t)⟩).trans ((hj t).2 _).symm
  by_cases h₁ : n ∈ s <;> by_cases h₂ : n ∈ t <;>
    simp_all only [F, i.injective.mem_set_image, ↓reduceIte, i.injective.eq_iff,
      Nat.zero_ne_one, one_ne_zero, iff_self]

universe u

variable {X : Type u} [TopologicalSpace X] [NormalSpace X] {D : Set X}

private theorem local_cover (hc : IsClosed D) (hd : IsDiscrete D) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (D ∩ closure U).Subsingleton := by
  have h : IsClosed (D \ closure {x}) :=
    isClosed_of_subset_discrete_closed sdiff_subset hd hc
  obtain ⟨U, ho, hu, hs⟩ := normal_exists_closure_subset
    (isClosed_closure (s := {x})) h.isOpen_compl (fun _ hx he ↦ he.2 hx)
  refine ⟨U, ho, hu (subset_closure rfl), ?_⟩
  intro a ha b hb
  by_contra hne
  have h₁ := isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr ha.1) hd hc
  have h₂ := isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hb.1) hd hc
  obtain ⟨V, W, hv, hw, hV, hW, hdis⟩ := normal_separation h₁ h₂
    (disjoint_singleton.mpr hne)
  have hit {z : X} (hz : z ∈ D ∩ closure U) {A : Set X} (hA : IsOpen A)
      (hzA : z ∈ A) : x ∈ A := by
    have hz' : z ∈ closure {x} := by_contra fun hh ↦ hs hz.2 ⟨hz.1, hh⟩
    obtain ⟨_, hax, rfl⟩ := mem_closure_iff.mp hz' A hA hzA
    exact hax
  exact disjoint_left.mp hdis (hit ha hv (hV rfl)) (hit hb hw (hW rfl))

private theorem small_cover [h : MetaLindelofSpace X] (hs : Cardinals.density X ≤ ℵ₁)
    (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ V : Set (Set X), #V ≤ ℵ₁ ∧ ⋃₀ V = Set.univ ∧
      ∀ v ∈ V, IsOpen v ∧ (D ∩ closure v).Subsingleton := by
  choose U ho hx hu using local_cover hc hd
  obtain ⟨B, hb, hp⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨A, ha, hA⟩ := Cardinals.exists_dense_mk_le_density X
  let W (a : A) := {v ∈ B 0 | a.val ∈ v}
  refine ⟨⋃ a, W a, ?_, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · have he := mk_iUnion_le_lift W
    simp only [lift_id] at he
    exact he.trans (mul_le_of_le aleph0_lt_aleph_one.le (hA.trans hs)
      (ciSup_le' fun a ↦ (le_aleph0_iff_set_countable.mpr (hp a.val)).trans
        aleph0_lt_aleph_one.le))
  · obtain ⟨v, hv, hvx⟩ := Refinements.member (hb 0).cover x
    obtain ⟨a, hav, haa⟩ := ha.inter_open_nonempty _ ((hb 0).isOpen v hv) ⟨x, hvx⟩
    exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨⟨a, haa⟩, hv, hav⟩, hvx⟩
  · intro v hv
    obtain ⟨a, hv', -⟩ := mem_iUnion.mp hv
    obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := (hb 0).refines _ hv'
    exact ⟨(hb 0).isOpen _ hv', fun _ ha _ hb ↦
      hu x ⟨ha.1, closure_mono hsub ha.2⟩ ⟨hb.1, closure_mono hsub hb.2⟩⟩

private theorem outer [WeaklyLocallyCompactSpace X] {d : X} (hd : IsClosed ({d} : Set X))
    (V : Stage → Set X) :
    ∃ (C : Set X) (N : Stage → Set X), d ∈ C ∧ IsClosed C ∧
      (∀ i, (C ∩ V i).Nonempty → d ∈ closure (V i)) ∧
      (∀ ξ, IsOpen (N ξ)) ∧ (∀ ξ, C ⊆ N ξ) ∧
      ∀ O, IsOpen O → C ⊆ O → ∃ ξ, N ξ ⊆ O := by
  classical
  have : Infinite Stage := infinite_iff.mpr (stages.symm ▸ aleph0_lt_aleph_one.le)
  obtain ⟨K, hk, hkd⟩ := exists_compact_mem_nhds d
  let U (i : Stage) := interior K \ {x | x ∈ closure (V i) ∧ d ∉ closure (V i)}
  have hU (i : Stage) : IsOpen (U i) ∧ d ∈ U i := by
    refine ⟨isOpen_interior.sdiff ?_, mem_interior_iff_mem_nhds.mpr hkd, fun h ↦ h.2 h.1⟩
    by_cases h : d ∈ closure (V i) <;> simp [h, isClosed_closure]
  choose f hf0 hf1 hfr using fun i ↦ exists_continuous_zero_one_of_isClosed hd
    (hU i).1.isClosed_compl (disjoint_compl_right_iff_subset.mpr
      (singleton_subset_iff.mpr (hU i).2))
  let C : Set X := ⋂ i, {x | f i x = 0}
  have inside (i : Stage) : C ⊆ U i := by
    intro x hx
    by_contra hh
    exact zero_ne_one ((show f i x = 0 from mem_iInter.mp hx i).symm.trans (hf1 i hh))
  let W (a : Stage × ℕ) : Set X := {x | f a.1 x < 1 / ((a.2 : ℝ) + 1)}
  let B (s : Finset (Stage × ℕ)) := interior K ∩ ⋂ a ∈ s, W a
  have he : #(Finset (Stage × ℕ)) = #Stage := by
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat, stages,
      mul_aleph0_eq aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨C, fun ξ ↦ B (e.symm ξ), mem_iInter.mpr fun i ↦ hf0 i rfl,
    isClosed_iInter fun i ↦ isClosed_eq (f i).continuous continuous_const, ?_, ?_, ?_, ?_⟩
  · rintro i ⟨x, hx, hxi⟩
    exact by_contra fun h ↦ (inside i hx).2 ⟨subset_closure hxi, h⟩
  · intro ξ
    exact isOpen_interior.inter ((e.symm ξ).finite_toSet.isOpen_biInter fun a _ ↦
      isOpen_lt (f a.1).continuous continuous_const)
  · intro ξ x hx
    refine ⟨(inside (Classical.arbitrary Stage) hx).1, mem_iInter₂.mpr fun a _ ↦ ?_⟩
    change f a.1 x < 1 / ((a.2 : ℝ) + 1)
    rw [show f a.1 x = 0 from mem_iInter.mp hx _]
    positivity
  · intro O ho hs
    let G (a : Stage × ℕ) := {x | 1 / ((a.2 : ℝ) + 1) < f a.1 x}
    have cov : K \ O ⊆ ⋃ a, G a := by
      rintro x ⟨_, hx⟩
      have hn : ∃ i, f i x ≠ 0 := by
        by_contra! h
        exact hx (hs (mem_iInter.mpr h))
      obtain ⟨i, hi⟩ := hn
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_of_le_of_ne (hfr i x).1 (Ne.symm hi))
      exact mem_iUnion.mpr ⟨(i, n), hn⟩
    obtain ⟨s, hcov⟩ := (hk.diff ho).elim_finite_subcover G
      (fun a ↦ isOpen_lt continuous_const (f a.1).continuous) cov
    refine ⟨e s, ?_⟩
    change B (e.symm (e s)) ⊆ O
    rw [e.symm_apply_apply]
    rintro x ⟨hx, hw⟩
    by_contra h
    obtain ⟨a, ha, hg⟩ := mem_iUnion₂.mp (hcov ⟨interior_subset hx, h⟩)
    exact lt_asymm (show f a.1 x < 1 / ((a.2 : ℝ) + 1) from mem_iInter₂.mp hw a ha) hg

private theorem separate (h : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{0}))
    (C : Stage → Set X) (N : Stage → Stage → Set X)
    (hc : ∀ i, IsClosed (C i))
    (hd : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {i : Stage | (C i ∩ W).Nonempty}.Subsingleton)
    (ho : ∀ i j, IsOpen (N i j)) (hn : ∀ i j, C i ⊆ N i j)
    (hb : ∀ i O, IsOpen O → C i ⊆ O → ∃ ξ, N i ξ ⊆ O) :
    ∃ U : Stage → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, C i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  have hp : Pairwise fun i j ↦ Disjoint (C i) (C j) := by
    intro i j hij
    apply disjoint_left.mpr
    intro x hi hj
    obtain ⟨W, -, hx, hw⟩ := hd x
    exact hij (hw ⟨x, hi, hx⟩ ⟨x, hj, hx⟩)
  by_cases hs : ∀ p : Stage → Stage, IsStationary
      {α : Stage | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩
        ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnClosed_regular_stationary_contradiction aleph0_lt_aleph_one
      isRegular_aleph_one h hc hp hd hb hs).elim
  push Not at hs
  obtain ⟨p, hnp⟩ := hs
  refine cwnCompact_regular_nonstationary_sep aleph0_lt_aleph_one ?_ ho hn hnp
  intro s hs
  refine normal_cwnClosed_countable (lt_aleph_one_iff.mp hs) (fun i ↦ hc i.val) ?_
  intro x
  obtain ⟨W, hw, hx, hu⟩ := hd x
  exact ⟨W, hw, hx, fun _ hi _ hj ↦ Subtype.ext (hu hi hj)⟩

/-- Under diamond for stationary systems, small density and meta-Lindelöfness
give collectionwise Hausdorffness in normal weakly locally compact spaces. -/
theorem collectionwiseHausdorff (hdiam : DiamondForStationarySystems)
    [WeaklyLocallyCompactSpace X] [MetaLindelofSpace X] (hs : Cardinals.density X ≤ 𝔠) :
    CollectionwiseHausdorffSpace X := by
  classical
  constructor
  intro D hc hd
  have h := hdiam _ aleph0_lt_aleph_one isRegular_aleph_one
  have hch : (𝔠 : Cardinal.{u}) ≤ ℵ₁ := by
    simpa using (lift_le_aleph_one.{0, u}.mpr (continuum_le h))
  obtain ⟨A, hA, hcov, ha⟩ := small_cover (hs.trans hch) hc hd
  by_cases he : Nonempty D
  · obtain ⟨d₀⟩ := he
    obtain ⟨v, hv, -⟩ := Refinements.member hcov d₀.val
    have : Nonempty A := ⟨⟨v, hv⟩⟩
    have hemb : Nonempty (A ↪ Stage) := by
      rw [← lift_mk_le', stages]
      simpa using hA
    obtain ⟨e⟩ := hemb
    let V (i : Stage) : Set X := (Function.invFun e i : A).val
    have hV (i) : IsOpen (V i) ∧ (D ∩ closure (V i)).Subsingleton :=
      ha _ (Function.invFun e i).property
    have cover (x : X) : ∃ i, x ∈ V i := by
      obtain ⟨u, hu, hx⟩ := Refinements.member hcov x
      refine ⟨e ⟨u, hu⟩, ?_⟩
      simpa only [V, Function.leftInverse_invFun e.injective _] using hx
    choose j hj using fun d : D ↦ cover d.val
    have inj : Function.Injective j := by
      intro a b hab
      exact Subtype.ext ((hV (j a)).2 ⟨a.property, subset_closure (hj a)⟩
        ⟨b.property, subset_closure (hab.symm ▸ hj b)⟩)
    choose F B hm hf hh ho hn hb using fun d : D ↦ outer
      (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr d.property) hd hc) V
    let C (i : Stage) := if h : ∃ d, j d = i then F h.choose else ∅
    let N (i : Stage) := if h : ∃ d, j d = i then B h.choose else fun _ ↦ ∅
    have hpad (i : Stage) : IsClosed (C i) ∧ (∀ ξ, IsOpen (N i ξ)) ∧
        (∀ ξ, C i ⊆ N i ξ) ∧ (∀ O, IsOpen O → C i ⊆ O → ∃ ξ, N i ξ ⊆ O) := by
      have : Nonempty Stage := ⟨j d₀⟩
      dsimp only [C, N]
      split_ifs with h
      · exact ⟨hf _, ho _, hn _, hb _⟩
      exact ⟨isClosed_empty, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _,
        fun _ _ _ ↦ ⟨j d₀, empty_subset _⟩⟩
    have disc (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {i : Stage | (C i ∩ W).Nonempty}.Subsingleton := by
      obtain ⟨a, hx⟩ := cover x
      refine ⟨V a, (hV a).1, hx, ?_⟩
      have hit (i) (hi : (C i ∩ V a).Nonempty) : ∃ d : D, j d = i ∧ d.val ∈ closure (V a) := by
        dsimp only [C] at hi
        split_ifs at hi with h
        · exact ⟨h.choose, h.choose_spec, hh _ a hi⟩
        simp at hi
      intro i hi k hk
      obtain ⟨d, rfl, hd'⟩ := hit i hi
      obtain ⟨b, rfl, hb'⟩ := hit k hk
      exact congrArg j (Subtype.ext ((hV a).2 ⟨d.property, hd'⟩ ⟨b.property, hb'⟩))
    obtain ⟨U, hU, hsub, hp⟩ := separate h C N (fun i ↦ (hpad i).1) disc
      (fun i ↦ (hpad i).2.1) (fun i ↦ (hpad i).2.2.1) (fun i ↦ (hpad i).2.2.2)
    refine ⟨fun d ↦ U (j d), fun _ ↦ hU _, fun d ↦ hsub (j d) ?_,
      fun _ _ hab ↦ hp (inj.ne hab)⟩
    have hjd : ∃ a, j a = j d := ⟨d, rfl⟩
    simp only [C, hjd, ↓reduceDIte, inj hjd.choose_spec]
    exact hm d
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun d ↦ (he ⟨d⟩).elim,
      fun d ↦ (he ⟨d⟩).elim⟩

end TopologyByExample.SmallCoverCwh
