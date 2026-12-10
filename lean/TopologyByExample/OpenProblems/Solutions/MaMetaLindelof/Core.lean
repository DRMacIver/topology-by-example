/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.Shrinking
public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.ConvergentSet

/-!
# The separation construction of Gruenhage and Koszmider

This file contains the topological core of the Gruenhage–Koszmider argument.

* `SepProp κ X`: the combinatorial separation property for families indexed by a stationary
  subset of `κ`, supplied by Martin's Axiom for `κ = ℵ₁` and by a ZFC colouring for `κ > ℵ₁`.
* `core_construction`: from a closed discrete family of points `x t` with `x t` in the closure of
  `Z t` but not in `Z t`, a discrete family of compact sets `H t`, compact neighbourhoods `B t` and
  countable sets `Y t ⊆ Z t` converging to `H t`.
* `final_normality`: normality turns a separated subfamily into points `y t ∈ Y t` with no
  accumulation point.
* `card_closedDiscrete_frontier_lt`: in a normal locally compact metalindelöf space with
  `SepProp κ`, a closed discrete subset of the frontier of a union of fewer than `κ` compact sets
  has fewer than `κ` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Filter Topology Cardinal Ordinal Order Function TopologyByExample.OpenProblems

universe u v

/-- The separation property `SepProp κ X`: for every stationary `T ⊆ κ`, every family of compact,
point-countable sets `B α` and countable sets `Y α` (`α ∈ T`) such that `Y α` is not covered, up to
a finite set, by finitely many `B β` with `β ≠ α`, there is a stationary `A ⊆ T` such that each
`Y α` (`α ∈ A`) has infinitely many points outside all `B β` with `β ∈ A`, `β ≠ α`. -/
def SepProp (κ : Cardinal.{u}) (X : Type v) [TopologicalSpace X] : Prop :=
  ∀ T : Set κ.ord.ToType, IsStationary T → ∀ B Y : κ.ord.ToType → Set X,
    (∀ α ∈ T, IsCompact (B α)) → (∀ x : X, {α | α ∈ T ∧ x ∈ B α}.Countable) →
    (∀ α ∈ T, (Y α).Countable) →
    (∀ α ∈ T, ∀ F : Finset κ.ord.ToType, (∀ β ∈ F, β ∈ T ∧ β ≠ α) →
      (Y α \ ⋃ β ∈ F, B β).Infinite) →
    ∃ A ⊆ T, IsStationary A ∧ ∀ α ∈ A, (Y α \ ⋃ β ∈ {β | β ∈ A ∧ β ≠ α}, B β).Infinite

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- A compact set around a point inside an open set, whose removal keeps `σ`-compact sets
`σ`-compact. -/
theorem exists_compact_remove_sigmaCompact [T2Space X] [LocallyCompactSpace X] {U : Set X}
    (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ K : Set X, IsCompact K ∧ x ∈ K ∧ K ⊆ U ∧
      ∀ W : Set X, IsSigmaCompact W → IsSigmaCompact (W \ K) := by
  obtain ⟨f, hf1, hf0, hfc, hfr⟩ := exists_continuous_one_zero_of_isCompact
    (isCompact_singleton (x := x)) hU.isClosed_compl (disjoint_compl_right_iff_subset.2
      (singleton_subset_iff.2 hx))
  refine ⟨{y | f y = 1}, ?_, hf1 (mem_singleton x), ?_, ?_⟩
  · refine hfc.isCompact.of_isClosed_subset (isClosed_eq f.continuous continuous_const) ?_
    intro y hy
    exact subset_tsupport f (by simp [show f y = 1 from hy])
  · intro y hy
    by_contra hyU
    have h0 : f y = 0 := hf0 hyU
    have h1 : f y = 1 := hy
    simp [h0] at h1
  · intro W hW
    obtain ⟨L, hLc, hLW⟩ := hW
    have hEq : W \ {y | f y = 1} =
        ⋃ p : ℕ × ℕ, L p.1 ∩ {y | f y ≤ 1 - 1 / ((p.2 : ℝ) + 1)} := by
      rw [← hLW]
      ext y
      simp only [Set.mem_sdiff, mem_iUnion, mem_ofPred_eq, mem_inter_iff, Prod.exists]
      constructor
      · rintro ⟨⟨m, hym⟩, hy1⟩
        have hlt : f y < 1 := lt_of_le_of_ne (hfr y).2 hy1
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        exact ⟨m, n, hym, by linarith⟩
      · rintro ⟨m, n, hym, hyn⟩
        refine ⟨⟨m, hym⟩, fun h ↦ ?_⟩
        rw [show f y = 1 from h] at hyn
        have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
    rw [hEq]
    exact isSigmaCompact_iUnion_of_isCompact _ fun p ↦ (hLc p.1).inter_right
      (isClosed_le f.continuous continuous_const)

end Helpers

section Construction

variable {X : Type u} [TopologicalSpace X]

/-- A point of a discrete subset has an open neighbourhood meeting the subset only in it. -/
theorem exists_isOpen_inter_eq_singleton {D : Set X} [DiscreteTopology D] {d : X} (hd : d ∈ D) :
    ∃ W : Set X, IsOpen W ∧ W ∩ D = {d} := by
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hd⟩} : Set D))
  refine ⟨W, hWo, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hyW, hyD⟩
    have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' W := hyW
    rw [hWeq, mem_singleton_iff] at this
    exact congrArg Subtype.val this
  · rintro rfl
    have : (⟨y, hd⟩ : D) ∈ Subtype.val ⁻¹' W := by rw [hWeq]; rfl
    exact ⟨this, hd⟩

/-- A family of sets in which every point has a neighbourhood meeting at most one member is
locally finite. -/
theorem locallyFinite_of_subsingleton {τ : Type v} {H : τ → Set X}
    (hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton) : LocallyFinite H :=
  fun z ↦ by
    obtain ⟨N, hN, hsub⟩ := hHd z
    exact ⟨N, hN, hsub.finite.subset fun t ⟨y, hyH, hyN⟩ ↦ ⟨y, hyN, hyH⟩⟩

/-- **The construction of Gruenhage and Koszmider** (Case 1 of their main proof, with Lemma 6):
given an injective closed discrete family of points `x t` with `x t ∈ closure (Z t) \ Z t` in a
normal locally compact metalindelöf space, there are closed sets `H t` forming a discrete family,
compact neighbourhoods `B t` of `H t` missing the other `H s`, point-countable, and countable
infinite sets `Y t ⊆ Z t` converging to `H t`. -/
theorem core_construction [T2Space X] [LocallyCompactSpace X] (hml : IsMetaLindelof X)
    {τ : Type u} (x : τ → X) (hxinj : Injective x) (hxc : IsClosed (range x))
    (hxd : DiscreteTopology (range x)) (Z : τ → Set X)
    (hxZ : ∀ t, x t ∈ closure (Z t)) (hxZ' : ∀ t, x t ∉ Z t) :
    ∃ H B Y : τ → Set X,
      (∀ t, IsClosed (H t)) ∧
      (∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton) ∧
      (∀ t, IsCompact (B t)) ∧ (∀ t, H t ⊆ interior (B t)) ∧
      (∀ s t, s ≠ t → Disjoint (B s) (H t)) ∧
      (∀ z, {t | z ∈ B t}.Countable) ∧
      (∀ t, Y t ⊆ Z t) ∧ (∀ t, (Y t).Countable) ∧ (∀ t, (Y t).Infinite) ∧
      (∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite) := by
  classical
  set D := range x with hD
  -- a cover by open sets each meeting `D` in at most one point
  let 𝒰 : Set (Set X) := insert Dᶜ {W | IsOpen W ∧ (W ∩ D).Subsingleton}
  have hUo : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨hU, -⟩)
    · exact hxc.isOpen_compl
    · exact hU
  have hUcov : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ D
    · obtain ⟨W, hWo, hWeq⟩ := exists_isOpen_inter_eq_singleton hz
      refine mem_sUnion.2 ⟨W, Or.inr ⟨hWo, ?_⟩, ?_⟩
      · rw [hWeq]; exact subsingleton_singleton
      · have : z ∈ W ∩ D := by rw [hWeq]; rfl
        exact this.1
    · exact mem_sUnion.2 ⟨Dᶜ, Or.inl rfl, hz⟩
  obtain ⟨ι, Wf, hWo, hWs, hWc, hWref, hWpc, hWcov⟩ :=
    exists_pointCountable_sigmaCompact_refinement hml 𝒰 hUo hUcov
  have hsub : ∀ j, (Wf j ∩ D).Subsingleton := by
    intro j
    obtain ⟨U, hU, hWU⟩ := hWref j
    rcases hU with rfl | ⟨-, hU⟩
    · intro a ha
      exact absurd ha.2 (hWU ha.1)
    · exact hU.anti (inter_subset_inter_left _ hWU)
  have uniq : ∀ j t s, x t ∈ Wf j → x s ∈ Wf j → t = s := fun j t s ht hs ↦
    hxinj (hsub j ⟨ht, t, rfl⟩ ⟨hs, s, rfl⟩)
  have hiex : ∀ t, ∃ j, x t ∈ Wf j := fun t ↦ mem_iUnion.1 (hWcov.symm ▸ mem_univ (x t))
  choose i hi using hiex
  have hiinj : Injective i := fun t s hts ↦ uniq (i t) t s (hi t) (hts ▸ hi s)
  have hKex := fun t ↦ exists_compact_remove_sigmaCompact (hWo (i t)) (hi t)
  choose K hKc hxK hKW hKs using hKex
  -- remove `K t` from every other member containing `x t`
  let W' (j : ι) : Set X :=
    if h : ∃ t, x t ∈ Wf j ∧ j ≠ i t then Wf j \ K h.choose else Wf j
  have hW'sub : ∀ j, W' j ⊆ Wf j := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact sdiff_subset
    · simp only [W', h, ↓reduceDIte]; exact Subset.rfl
  have hW'o : ∀ j, IsOpen (W' j) := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact (hWo j).sdiff (hKc _).isClosed
    · simp only [W', h, ↓reduceDIte]; exact hWo j
  have hW's : ∀ j, IsSigmaCompact (W' j) := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact hKs _ _ (hWs j)
    · simp only [W', h, ↓reduceDIte]; exact hWs j
  have hW'c : ∀ j, IsCompact (closure (W' j)) := fun j ↦
    (hWc j).of_isClosed_subset isClosed_closure (closure_mono (hW'sub j))
  have hW'pc : ∀ z, {j | z ∈ W' j}.Countable := fun z ↦
    (hWpc z).mono fun j hj ↦ hW'sub j hj
  have hW'i : ∀ t, W' (i t) = Wf (i t) := by
    intro t
    have h : ¬∃ s, x s ∈ Wf (i t) ∧ i t ≠ i s := by
      rintro ⟨s, hs, hne⟩
      exact hne (congrArg i (uniq (i t) t s (hi t) hs))
    simp only [W', h, ↓reduceDIte]
  have hxW' : ∀ t j, j ≠ i t → x t ∉ W' j := by
    intro t j hj hxj
    have hxf := hW'sub j hxj
    have h : ∃ s, x s ∈ Wf j ∧ j ≠ i s := ⟨t, hxf, hj⟩
    have hc : h.choose = t := uniq j _ _ h.choose_spec.1 hxf
    simp only [W', h, ↓reduceDIte, hc] at hxj
    exact hxj.2 (hxK t)
  have hW'cov : ⋃ j, W' j = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ z)
    by_cases hz : z ∈ W' j
    · exact mem_iUnion.2 ⟨j, hz⟩
    · by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
      · simp only [W', h, ↓reduceDIte, Set.mem_sdiff, not_and, not_not] at hz
        have hzK := hz hzj
        refine mem_iUnion.2 ⟨i h.choose, ?_⟩
        rw [hW'i]
        exact hKW _ hzK
      · simp only [W', h, ↓reduceDIte] at hz
        exact absurd hzj hz
  -- Lemma 6 for each `t`
  have hYex : ∀ t, ∃ Y : Set X, Y ⊆ Z t ∩ W' (i t) ∧ Y.Countable ∧ Y.Infinite ∧
      ∀ G : Set X, IsOpen G → (W' (i t) \ ⋃ j ∈ {j | j ≠ i t}, W' j) ∩ closure (Z t) ⊆ G →
        (Y \ G).Finite := fun t ↦
    exists_countable_converging_subset W' hW'o hW's hW'pc (i t) (hW'c (i t))
      (by rw [hW'cov]; exact Set.subset_univ _) (by rw [hW'i]; exact hi t)
      (fun j hj ↦ hxW' t j hj) (hxZ t) (hxZ' t)
  choose Y hYsub hYcnt hYinf hYconv using hYex
  let H (t : τ) : Set X := (W' (i t) \ ⋃ j ∈ {j | j ≠ i t}, W' j) ∩ closure (Z t)
  have hHW : ∀ t, H t ⊆ W' (i t) := fun t z hz ↦ hz.1.1
  have hHdisj : ∀ t j, j ≠ i t → Disjoint (W' j) (H t) := fun t j hj ↦
    disjoint_left.2 fun z hzj hzH ↦ hzH.1.2 (mem_biUnion hj hzj)
  have hHc : ∀ t, IsClosed (H t) := by
    intro t
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hW'cov.symm ▸ mem_univ z)
    by_cases hj : j = i t
    · subst hj
      by_cases hzo : z ∈ ⋃ j ∈ {j | j ≠ i t}, W' j
      · obtain ⟨j', hj', hzj'⟩ := mem_iUnion₂.1 hzo
        exact ⟨W' j', fun y hy hyH ↦ disjoint_left.1 (hHdisj t j' hj') hy hyH, hW'o j', hzj'⟩
      · have hzZ : z ∉ closure (Z t) := fun hzZ ↦ hz ⟨⟨hzj, hzo⟩, hzZ⟩
        exact ⟨(closure (Z t))ᶜ, fun y hy hyH ↦ hy hyH.2, isClosed_closure.isOpen_compl, hzZ⟩
    · exact ⟨W' j, fun y hy hyH ↦ disjoint_left.1 (hHdisj t j hj) hy hyH, hW'o j, hzj⟩
  have hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton := by
    intro z
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hW'cov.symm ▸ mem_univ z)
    refine ⟨W' j, (hW'o j).mem_nhds hzj, fun t ht s hs ↦ ?_⟩
    have hjt : j = i t := by
      by_contra hne
      obtain ⟨y, hyN, hyH⟩ := ht
      exact disjoint_left.1 (hHdisj t j hne) hyN hyH
    have hjs : j = i s := by
      by_contra hne
      obtain ⟨y, hyN, hyH⟩ := hs
      exact disjoint_left.1 (hHdisj s j hne) hyN hyH
    exact hiinj (hjt.symm.trans hjs)
  have hHcpt : ∀ t, IsCompact (H t) := fun t ↦
    (hW'c (i t)).of_isClosed_subset (hHc t) ((hHW t).trans subset_closure)
  let R (t : τ) : Set X := ⋃ s : {s // s ≠ t}, H s
  have hRc : ∀ t, IsClosed (R t) := fun t ↦
    ((locallyFinite_of_subsingleton hHd).comp_injective Subtype.val_injective).isClosed_iUnion
      fun s ↦ hHc s
  have hHR : ∀ t, Disjoint (H t) (R t) := by
    intro t
    refine disjoint_left.2 fun z hzt hzR ↦ ?_
    obtain ⟨⟨s, hs⟩, hzs⟩ := mem_iUnion.1 hzR
    have hne : i t ≠ i s := fun h ↦ hs (hiinj h).symm
    exact disjoint_left.1 (hHdisj s (i t) hne) (hHW t hzt) hzs
  have hBex : ∀ t, ∃ L, IsCompact L ∧ H t ⊆ interior L ∧ L ⊆ W' (i t) \ R t := fun t ↦
    exists_compact_between (hHcpt t) ((hW'o (i t)).sdiff (hRc t))
      (subset_sdiff.2 ⟨hHW t, hHR t⟩)
  choose B hBc hHB hBW using hBex
  refine ⟨H, B, Y, hHc, hHd, hBc, hHB, ?_, ?_, fun t ↦ (hYsub t).trans inter_subset_left,
    hYcnt, hYinf, fun t G hG hHG ↦ hYconv t G hG hHG⟩
  · intro s t hst
    refine disjoint_left.2 fun z hzB hzH ↦ (hBW s hzB).2 ?_
    exact mem_iUnion.2 ⟨⟨t, fun h ↦ hst h.symm⟩, hzH⟩
  · intro z
    refine ((hWpc z).preimage hiinj).mono fun t ht ↦ ?_
    exact hW'sub _ (hBW t ht).1

end Construction

section Normality

variable {X : Type u} [TopologicalSpace X]

/-- The hypothesis of `SepProp` for the output of `core_construction`. -/
theorem infinite_diff_of_core [T2Space X] {τ : Type v} {H B Y : τ → Set X}
    (hBc : ∀ t, IsCompact (B t)) (hBH : ∀ s t, s ≠ t → Disjoint (B s) (H t))
    (hYi : ∀ t, (Y t).Infinite) (hYG : ∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite)
    (t : τ) (F : Finset τ) (hF : t ∉ F) : (Y t \ ⋃ s ∈ F, B s).Infinite := by
  have hcl : IsClosed (⋃ s ∈ F, B s) :=
    F.finite_toSet.isClosed_biUnion fun s _ ↦ (hBc s).isClosed
  have hHG : H t ⊆ (⋃ s ∈ F, B s)ᶜ := by
    intro z hz hzU
    obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 hzU
    exact disjoint_left.1 (hBH s t fun h ↦ hF (h ▸ hs)) hzs hz
  have hfin := hYG t _ hcl.isOpen_compl hHG
  have := (hYi t).sdiff hfin
  simpa [Set.sdiff_sdiff_right_self, Set.sdiff_eq] using this

/-- **The normality step** of Gruenhage and Koszmider: if the sets `H t` form a discrete family
of closed sets with neighbourhoods `B t`, the countable sets `Y t` converge to `H t`, and on `A`
each `Y t` has infinitely many points outside the other `B s`, then one can pick `y t ∈ Y t`
(`t ∈ A`), injectively, so that every compact set contains only finitely many of them. -/
theorem final_normality [NormalSpace X] [T2Space X] {τ : Type v} {H B Y : τ → Set X}
    (hHc : ∀ t, IsClosed (H t))
    (hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton)
    (hHB : ∀ t, H t ⊆ interior (B t))
    (hYG : ∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite) {A : Set τ}
    (hA : ∀ t ∈ A, (Y t \ ⋃ s ∈ {s | s ∈ A ∧ s ≠ t}, B s).Infinite) :
    ∃ y : A → X, (∀ t : A, y t ∈ Y t) ∧ Injective y ∧
      ∀ K : Set X, IsCompact K → {t : A | y t ∈ K}.Finite := by
  classical
  have hlf : LocallyFinite fun t : A ↦ H t :=
    (locallyFinite_of_subsingleton hHd).comp_injective Subtype.val_injective
  have hHAc : IsClosed (⋃ t : A, H t) := hlf.isClosed_iUnion fun t ↦ hHc t
  have hKAc : IsClosed (⋃ t : A, interior (B t))ᶜ :=
    (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have hdisj : Disjoint (⋃ t : A, H t) (⋃ t : A, interior (B t))ᶜ := by
    refine disjoint_left.2 fun z hz hzK ↦ ?_
    obtain ⟨t, hzt⟩ := mem_iUnion.1 hz
    exact hzK (mem_iUnion.2 ⟨t, hHB t hzt⟩)
  obtain ⟨G, G', hGo, hG'o, hHG, hKG', hGG'⟩ := normal_separation hHAc hKAc hdisj
  have hpick : ∀ t : A, ∃ y, y ∈ Y t ∧ y ∈ G ∩ interior (B t) ∧
      y ∉ ⋃ s ∈ {s | s ∈ A ∧ s ≠ t.val}, B s := by
    intro t
    have hfin := hYG t.val (G ∩ interior (B t)) (hGo.inter isOpen_interior)
      (subset_inter (fun z hz ↦ hHG (mem_iUnion.2 ⟨t, hz⟩)) (hHB t))
    obtain ⟨y, hy, hyn⟩ := ((hA t.val t.property).sdiff hfin).nonempty
    refine ⟨y, hy.1, ?_, hy.2⟩
    by_contra hyG
    exact hyn ⟨hy.1, hyG⟩
  choose y hyY hyG hyB using hpick
  have hyinj : Injective y := by
    intro s t hst
    by_contra hne
    have hne' : s.val ≠ t.val := fun h ↦ hne (Subtype.ext h)
    exact hyB t (mem_biUnion (x := s.val) ⟨s.property, hne'⟩
      (hst ▸ interior_subset (hyG s).2))
  refine ⟨y, hyY, hyinj, fun K hK ↦ ?_⟩
  by_contra hinf
  have himg : (y '' {t : A | y t ∈ K}).Infinite := (Set.infinite_image_iff hyinj.injOn).2 hinf
  obtain ⟨p, -, hp⟩ := himg.exists_accPt_of_subset_isCompact hK (by
    rintro _ ⟨t, ht, rfl⟩; exact ht)
  have hpG : p ∈ closure G := by
    refine closure_mono ?_ (hp.clusterPt.mem_closure)
    rintro _ ⟨t, -, rfl⟩
    exact (hyG t).1
  have hpK : p ∈ (⋃ t : A, interior (B t))ᶜ := by
    intro hpU
    obtain ⟨t, hpt⟩ := mem_iUnion.1 hpU
    have honly : ∀ q ∈ interior (B t) ∩ y '' {t : A | y t ∈ K}, q = y t := by
      rintro _ ⟨hqB, s, -, rfl⟩
      by_contra hne
      have hst : s.val ≠ t.val := fun h ↦ hne (by rw [Subtype.ext h])
      exact hyB s (mem_biUnion (x := t.val) ⟨t.property, fun h ↦ hst h.symm⟩
        (interior_subset hqB))
    obtain ⟨q, hq, hqp⟩ := accPt_iff_nhds.1 hp _ (isOpen_interior.mem_nhds hpt)
    have hq' := honly q hq
    obtain ⟨q', hq'm, hq'p⟩ := accPt_iff_nhds.1 hp (interior (B t) ∩ {y t}ᶜ)
      (inter_mem (isOpen_interior.mem_nhds hpt)
        (isOpen_compl_singleton.mem_nhds (by rw [← hq']; exact hqp.symm)))
    exact hq'm.1.2 (honly q' ⟨hq'm.1.1, hq'm.2⟩)
  exact disjoint_left.1 (hGG'.closure_left hG'o) hpG (hKG' hpK)

/-- A subset of a closed discrete set is closed and discrete. -/
theorem isClosed_discrete_of_subset {D S : Set X} (hDc : IsClosed D) [DiscreteTopology D]
    (hSD : S ⊆ D) : IsClosed S ∧ DiscreteTopology S := by
  refine ⟨?_, DiscreteTopology.of_subset inferInstance hSD⟩
  have h := hDc.isClosedEmbedding_subtypeVal.isClosedMap (Subtype.val ⁻¹' S)
    (isClosed_discrete _)
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hSD] at h

/-- **Case 1 of Gruenhage and Koszmider.** In a normal, locally compact, Hausdorff, metalindelöf
space with `SepProp κ` (for a regular uncountable `κ`), a closed discrete set contained in
`closure V \ V`, where `V` is covered by fewer than `κ` compact sets, has fewer than `κ` points. -/
theorem card_closedDiscrete_frontier_lt [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
    (hml : IsMetaLindelof X) {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (hreg : κ.IsRegular)
    (hsep : SepProp κ X) {V : Set X} {J : Type u} (C : J → Set X) (hCc : ∀ j, IsCompact (C j))
    (hJ : #J < κ) (hVC : V ⊆ ⋃ j, C j) {D : Set X} (hDc : IsClosed D) [DiscreteTopology D]
    (hDV : D ⊆ closure V \ V) : #D < κ := by
  classical
  by_contra hlt
  push Not at hlt
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := (Cardinal.le_def I D).1 (hIcard ▸ hlt)
  let x : I → X := fun α ↦ (e α : X)
  have hxinj : Injective x := fun a b h ↦ e.injective (Subtype.ext h)
  have hxD : range x ⊆ D := by rintro _ ⟨a, rfl⟩; exact (e a).property
  obtain ⟨hxc, hxd⟩ := isClosed_discrete_of_subset hDc hxD
  obtain ⟨H, B, Y, hHc, hHd, hBc, hHB, hBH, hBpc, hYZ, hYc, hYi, hYG⟩ :=
    core_construction hml x hxinj hxc hxd (fun _ ↦ V) (fun t ↦ (hDV (hxD ⟨t, rfl⟩)).1)
      (fun t ↦ (hDV (hxD ⟨t, rfl⟩)).2)
  have hne : Nonempty I := by
    have : (0 : Cardinal) < #I := by rw [hIcard]; exact Cardinal.aleph0_pos.trans hκ
    exact Cardinal.mk_ne_zero_iff.1 this.ne'
  obtain ⟨A, -, hAst, hA⟩ := hsep Set.univ (isStationary_univ_iff.2 hne) B Y
    (fun α _ ↦ hBc α) (fun z ↦ (hBpc z).mono fun α h ↦ h.2) (fun α _ ↦ hYc α)
    (fun α _ F hF ↦ infinite_diff_of_core hBc hBH hYi hYG α F fun h ↦ (hF α h).2 rfl)
  obtain ⟨y, hyY, -, hyK⟩ := final_normality hHc hHd hHB hYG hA
  have hpick : ∀ t : A, ∃ j, y t ∈ C j := fun t ↦ mem_iUnion.1 (hVC (hYZ t (hyY t)))
  choose f hf using hpick
  have hAle : #A ≤ #J * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦
    Cardinal.le_aleph0_iff_set_countable.2
      ((hyK (C j) (hCc j)).subset (t := f ⁻¹' {j}) fun t ht ↦ by
        simp only [mem_preimage, mem_singleton_iff] at ht
        exact (show y t ∈ C j from ht ▸ hf t)).countable
  have hcof : Order.cof I ≤ #A := Order.cof_le hAst.isCofinal
  rw [Ordinal.cof_toType, hreg.cof_ord] at hcof
  exact (hcof.trans hAle).not_gt (Cardinal.mul_lt_of_lt hκ.le hJ hκ)

end Normality

end TopologyByExample.MaMetaLindelof
