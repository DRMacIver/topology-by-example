/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.SparseTwin049

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Moscow/Otightness.lean
section _Consolidated_001

/-!
# Moscow property from a compact subgroup of countable character

This file contains the last step of a proof that a Tychonoff paratopological group with a
nonempty compact subset of countable character is a Moscow space (Arhangel'skii and Tkachenko,
*Topological Groups and Related Structures*, 6.4.8, second part; the paratopological case is
recorded as resolved by L.-H. Xie and H.-C. Zhang, 2017, Corollary 4.9, which was not obtained).

We assume a subgroup `H` of a regular paratopological group `G` which has a countable base
`(Bₙ)` of open neighbourhoods (of the set `H`), together with a *selection property* for `H`,
taken as the hypothesis `hsel`: for every family of subsets of `H`, each invariant under right
multiplication by the points of some `G_δ` set containing `1`, countably many members of the
family have a union whose closure contains the union of the whole family. (This is proved
separately for compact topological groups; compactness of `H`, and the continuity of inversion
on it, are used only there.)

## Proof

* `exists_open_mul_gdelta_subset`: every point `a` of an open set `U` has an open neighbourhood
  `B ⊆ U` with a `G_δ` set `L ∋ 1` such that `B L ⊆ B`. Take an open `T ∋ 1` with
  `a T T ⊆ U`, a chain `T = V₀ ⊇ V₁ ⊇ ⋯` of open neighbourhoods of `1` with `Vₙ₊₁ Vₙ₊₁ ⊆ Vₙ`,
  `L = ⋂ₙ Vₙ` (so `L L ⊆ L`) and `B = a T L`.
* `one_mem_closure_biUnion_countable`: if `1 ∈ closure (⋃ᵢ Oᵢ)` and each `Oᵢ` is invariant
  under right multiplication by a `G_δ` set `Lᵢ ∋ 1`, then `1` already lies in the closure of
  the union of countably many `Oᵢ`. For countable `D` the trace on `H` of
  `closure (⋃_{i ∈ D} Oᵢ)` is invariant under the `G_δ` set `⋂_{i ∈ D} Lᵢ`; the selection
  property gives countably many `D` whose union `D*` works for all `D` at once. Every closed
  neighbourhood `C` of `1` meets the trace for some countable `D`: picking `iₙ` with
  `O_{iₙ} ∩ C ∩ Bₙ ≠ ∅`, the closure of `E = (⋃ₙ O_{iₙ}) ∩ C` must meet `H`, for otherwise its
  complement is an open set containing `H`, hence some `Bₙ`.
* `isMoscowSpace_of_compactSubgroup`: after a left translation, `1 ∈ closure U`. Apply the
  previous step to the neighbourhoods of the first step, indexed by the points of `U`, and take
  `P = ⋂_{a ∈ J} Lₐ`: then `S P ⊆ S` for `S = ⋃_{a ∈ J} Bₐ`, so `P ⊆ closure S ⊆ closure U`.

The argument is the agents' own, simplifying an unverified outline written by OpenAI Codex,
which for the last step adapts A. V. Arhangel'skii, *Moscow spaces and topological groups*,
Topology Proc. 25 (2000), Proposition 3.9 and Theorem 3.8 (not compared with that paper here).
It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Moscow

open Set Filter Topology
open scoped Pointwise
open TopologyByExample.OpenProblems

universe u

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- Every point `a` of an open set `U` in a group with jointly continuous multiplication has an
open neighbourhood `B ⊆ U` together with a `G_δ` set `L` containing `1` with `B * L ⊆ B`. -/
theorem exists_open_mul_gdelta_subset [ContinuousMul G] {U : Set G} (hU : IsOpen U) {a : G}
    (ha : a ∈ U) :
    ∃ B L : Set G, IsOpen B ∧ a ∈ B ∧ B ⊆ U ∧ IsGδ L ∧ (1 : G) ∈ L ∧ B * L ⊆ B := by
  have hU' : (fun x ↦ a * x) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hU.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa using ha)
  obtain ⟨T, hTo, hT1, hTT⟩ := exists_open_nhds_one_mul_subset hU'
  have step : ∀ W : Set G, ∃ V : Set G,
      IsOpen W → (1 : G) ∈ W → IsOpen V ∧ (1 : G) ∈ V ∧ V * V ⊆ W := fun W ↦ by
    by_cases hW : IsOpen W ∧ (1 : G) ∈ W
    · obtain ⟨V, hV⟩ := exists_open_nhds_one_mul_subset (hW.1.mem_nhds hW.2)
      exact ⟨V, fun _ _ ↦ hV⟩
    · exact ⟨∅, fun h1 h2 ↦ (hW ⟨h1, h2⟩).elim⟩
  choose f hf using step
  let V : ℕ → Set G := fun n ↦ f^[n] T
  have hV : ∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n := by
    intro n
    induction n with
    | zero => exact ⟨hTo, hT1⟩
    | succ n ih =>
      have := hf (V n) ih.1 ih.2
      simp only [V, Function.iterate_succ_apply'] at this ⊢
      exact ⟨this.1, this.2.1⟩
  have hVs : ∀ n, V (n + 1) * V (n + 1) ⊆ V n := fun n ↦ by
    have := (hf (V n) (hV n).1 (hV n).2).2.2
    simpa only [V, Function.iterate_succ_apply'] using this
  set L := ⋂ n, V n with hLdef
  have hLL : L * L ⊆ L := by
    rintro _ ⟨x, hx, y, hy, rfl⟩
    refine mem_iInter.2 fun n ↦ hVs n ?_
    exact ⟨x, mem_iInter.1 hx (n + 1), y, mem_iInter.1 hy (n + 1), rfl⟩
  have hLT : L ⊆ T := iInter_subset V 0
  have hL1 : (1 : G) ∈ L := mem_iInter.2 fun n ↦ (hV n).2
  refine ⟨a • T * L, L, (hTo.smul a).mul_right, ?_, ?_,
    IsGδ.iInter_of_isOpen fun n ↦ (hV n).1, hL1, ?_⟩
  · exact ⟨a, ⟨1, hT1, by simp⟩, 1, hL1, mul_one a⟩
  · rintro _ ⟨_, ⟨t, ht, rfl⟩, l, hl, rfl⟩
    have : t * l ∈ (fun x ↦ a * x) ⁻¹' U := hTT ⟨t, ht, l, hLT hl, rfl⟩
    simpa only [smul_eq_mul, mul_assoc, mem_preimage] using this
  · rw [mul_assoc]
    exact Set.mul_subset_mul_left hLL

/-- The core countability step at the identity. Let `H` be a subgroup of a regular group `G` with
jointly continuous multiplication, which has a countable base `B` of open neighbourhoods and
satisfies the selection property `hsel`. If `1`
lies in the closure of a union of sets `O i`, each invariant under right multiplication by a
`G_δ` set `L i ∋ 1`, then `1` lies in the closure of the union of countably many of them. -/
theorem one_mem_closure_biUnion_countable [ContinuousMul G] [RegularSpace G]
    (H : Subgroup G)
    (B : ℕ → Set G) (hB : ∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n)
    (hbase : ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W)
    (hsel : ∀ (κ : Type u) (X : κ → Set H),
      (∀ i, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) →
      ∃ J : Set κ, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i))
    {ι : Type u} (O L : ι → Set G) (hL : ∀ i, IsGδ (L i)) (hL1 : ∀ i, (1 : G) ∈ L i)
    (hOL : ∀ i, O i * L i ⊆ O i) (hcl : (1 : G) ∈ closure (⋃ i, O i)) :
    ∃ J : Set ι, J.Countable ∧ (1 : G) ∈ closure (⋃ i ∈ J, O i) := by
  let κ := {D : Set ι // D.Countable}
  let F : Set ι → Set H := fun D ↦ {k | (k : G) ∈ closure (⋃ i ∈ D, O i)}
  have hFmono : ∀ {D D' : Set ι}, D ⊆ D' → F D ⊆ F D' := fun h _ hk ↦
    closure_mono (biUnion_subset_biUnion_left h) hk
  have hFclosed : ∀ D, IsClosed (F D) := fun D ↦
    isClosed_closure.preimage continuous_subtypeVal
  -- each trace is invariant under a `G_δ` set
  have hinv : ∀ D : κ, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧
      ∀ x ∈ F D.val, ∀ p ∈ P, x * p ∈ F D.val := by
    intro D
    refine ⟨{k : H | (k : G) ∈ ⋂ i ∈ D.val, L i},
      (IsGδ.biInter D.property fun i _ ↦ hL i).preimage continuous_subtypeVal,
      mem_iInter₂.2 fun i _ ↦ hL1 i, ?_⟩
    intro x hx p hp
    have hp' : ∀ i ∈ D.val, (p : G) ∈ L i := mem_iInter₂.1 hp
    change ((x : G) * (p : G)) ∈ closure (⋃ i ∈ D.val, O i)
    refine map_mem_closure (f := fun y : G ↦ y * (p : G))
      (continuous_id.mul continuous_const) hx ?_
    intro y hy
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨i, hi, hy⟩ := hy
    exact ⟨i, hi, hOL i ⟨y, hy, p, hp' i hi, rfl⟩⟩
  obtain ⟨J', hJ'c, hJ'⟩ := hsel κ (fun D ↦ F D.val) hinv
  set Ds : Set ι := ⋃ D ∈ J', D.val with hDs
  have hDsc : Ds.Countable := hJ'c.biUnion fun D _ ↦ D.property
  refine ⟨Ds, hDsc, ?_⟩
  -- the union of all traces lies in the trace of `Ds`
  have hall : (⋃ D : κ, F D.val) ⊆ F Ds := by
    refine hJ'.trans ((hFclosed Ds).closure_subset_iff.2 ?_)
    refine iUnion₂_subset fun D hD ↦ hFmono ?_
    exact subset_biUnion_of_mem (u := fun D : κ ↦ D.val) hD
  -- `1` lies in the closure of the union of all traces
  have h1 : (1 : H) ∈ closure (⋃ D : κ, F D.val) := by
    rw [mem_closure_iff]
    intro o ho h1o
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 ho
    have hW1 : (1 : G) ∈ W := h1o
    obtain ⟨C, ⟨hC, hCc⟩, hCW⟩ := (closed_nhds_basis (1 : G)).mem_iff.1 (hW.mem_nhds hW1)
    have hmeet : ∀ n, ∃ i, (O i ∩ (C ∩ B n)).Nonempty := by
      intro n
      have hn : C ∩ B n ∈ 𝓝 (1 : G) :=
        inter_mem hC ((hB n).1.mem_nhds ((hB n).2 (one_mem H)))
      obtain ⟨x, hx, hxO⟩ := mem_closure_iff_nhds.1 hcl _ hn
      obtain ⟨i, hi⟩ := mem_iUnion.1 hxO
      exact ⟨i, x, hi, hx⟩
    choose i hi using hmeet
    set E := (⋃ j ∈ range i, O j) ∩ C with hE
    have hk : ∃ k ∈ (H : Set G), k ∈ closure E := by
      by_contra hcon
      push Not at hcon
      obtain ⟨n, hn⟩ := hbase _ isClosed_closure.isOpen_compl hcon
      obtain ⟨x, hxO, hxC, hxB⟩ := hi n
      refine hn hxB (subset_closure ⟨?_, hxC⟩)
      exact mem_biUnion (mem_range_self n) hxO
    obtain ⟨k, hkH, hkE⟩ := hk
    have hkO : k ∈ closure (⋃ j ∈ range i, O j) := closure_mono inter_subset_left hkE
    have hkC : k ∈ C := hCc.closure_subset_iff.2 inter_subset_right hkE
    refine ⟨⟨k, hkH⟩, hCW hkC, ?_⟩
    exact mem_iUnion.2 ⟨⟨range i, countable_range i⟩, hkO⟩
  have := (hFclosed Ds).closure_subset_iff.2 hall h1
  simpa [F] using this

/-- **Moscow property from a compact subgroup.** A regular paratopological group `G` containing
a subgroup `H` which has a countable base of open neighbourhoods and satisfies the selection
property `hsel` is a Moscow space. (Compactness of `H`, and the continuity of inversion on it, are
used only to obtain `hsel`.) -/
theorem isMoscowSpace_of_compactSubgroup [T3Space G] (hG : IsParatopologicalGroup G)
    (H : Subgroup G)
    (B : ℕ → Set G) (hB : ∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n)
    (hbase : ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W)
    (hsel : ∀ (κ : Type u) (X : κ → Set H),
      (∀ i, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) →
      ∃ J : Set κ, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i)) :
    IsMoscowSpace G := by
  have : ContinuousMul G := ⟨hG⟩
  -- the case of the identity
  have key : ∀ U : Set G, IsOpen U → (1 : G) ∈ closure U →
      ∃ P : Set G, IsGδ P ∧ (1 : G) ∈ P ∧ P ⊆ closure U := by
    intro U hU h1
    choose BB LL hBo haB hBU hLg hL1 hBL using fun a : U ↦
      exists_open_mul_gdelta_subset hU a.prop
    have hUnion : (⋃ a : U, BB a) = U :=
      Subset.antisymm (iUnion_subset hBU) fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, haB ⟨a, ha⟩⟩
    obtain ⟨J, hJc, hJ⟩ := one_mem_closure_biUnion_countable H B hB hbase hsel
      BB LL hLg hL1 hBL (by rwa [hUnion])
    refine ⟨⋂ a ∈ J, LL a, IsGδ.biInter hJc fun a _ ↦ hLg a,
      mem_iInter₂.2 fun a _ ↦ hL1 a, ?_⟩
    intro p hp
    have hp' : ∀ a ∈ J, p ∈ LL a := fun a ha ↦ mem_iInter₂.1 hp a ha
    have hS : (⋃ a ∈ J, BB a) ⊆ U := iUnion₂_subset fun a _ ↦ hBU a
    refine closure_mono hS ?_
    have := map_mem_closure (continuous_id.mul (continuous_const (y := p))) hJ
      (t := ⋃ a ∈ J, BB a) ?_
    · simpa only [iUnion_coe_set, Pi.mul_apply, id_eq, one_mul] using this
    intro y hy
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨a, ha, hy⟩ := hy
    exact ⟨a, ha, hBL a ⟨y, hy, p, hp' a ha, rfl⟩⟩
  -- translate
  intro U hU g hg
  let h := Homeomorph.mulLeft g
  have h1 : (1 : G) ∈ closure (h ⁻¹' U) := by
    rw [← h.preimage_closure]
    simpa [h, Homeomorph.mulLeft_symm] using hg
  obtain ⟨P, hP, hP1, hPU⟩ := key _ (hU.preimage h.continuous) h1
  refine ⟨h.symm ⁻¹' P, hP.preimage h.symm.continuous,
    by simpa [h, Homeomorph.mulLeft_symm] using hP1, ?_⟩
  intro x hx
  have := hPU hx
  rw [← h.preimage_closure] at this
  simpa [h, Homeomorph.mulLeft_symm] using this

end TopologyByExample.OpenProblems.Solutions.Moscow

end

end _Consolidated_001

-- Source: SakaiCut.lean
section _Consolidated_002

/-!
# Cuts of the split interval parametrized by a Lindelöf space

Following Sakai's separation argument, a uniformly separated family of jump cuts
on a fixed interval can realize only countably many cuts. We use the closed projection
of the possible cuts to the parameter space.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiCut

open Set Topology TopologicalSpace DoubleArrow

private abbrev I := unitInterval

private theorem left_window {t : I} (ht : 0 < t) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : lower t ht ∈ U) :
    ∃ l < t, ∀ z, l < proj z → proj z < t → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨upper 0 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z hz hzt ↦ hsub ⟨lt_of_proj_lt hz, (lt_of_proj_lt hzt).le⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private theorem right_window {t : I} (ht : t < 1) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : upper t ht ∈ U) :
    ∃ r > t, ∀ z, t < proj z → proj z < r → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨lower 1 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z htz hz ↦
    hsub ⟨(lt_of_proj_lt (p := upper t ht) htz).le, lt_of_proj_lt hz⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private def cut {X : Type} (f : X → DoubleArrow → ℝ) (a b : I) (p q : ℝ)
    (x : X) (t : I) : Prop :=
  (∀ z, a < proj z → proj z < t → f x z ≤ p) ∧
  (∀ z, t < proj z → proj z < b → q ≤ f x z)

private theorem cut_at_twins {X : Type} {f : X → DoubleArrow → ℝ} (hf : ∀ x, Continuous (f x))
    {a b t : I} {p q : ℝ} {x : X} (h : cut f a b p q x t) (ha : a < t) (hb : t < b) :
    f x (lower t (unitInterval.nonneg'.trans_lt ha)) ≤ p ∧
    q ≤ f x (upper t (hb.trans_le unitInterval.le_one')) := by
  constructor
  · by_contra! hn
    obtain ⟨l, hl, hh⟩ := left_window _ (isOpen_lt continuous_const (hf x)) hn
    obtain ⟨u, hu, hut⟩ := exists_between (max_lt ha hl)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hp := hh z (hz ▸ (max_lt_iff.mp hu).2) (hz ▸ hut)
    exact hp.not_ge (h.1 z (hz ▸ (max_lt_iff.mp hu).1) (hz ▸ hut))
  · by_contra! hn
    obtain ⟨r, hr, hh⟩ := right_window _ (isOpen_lt (hf x) continuous_const) hn
    obtain ⟨u, htu, hu⟩ := exists_between (lt_min hb hr)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hq := hh z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).2)
    exact hq.not_ge (h.2 z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).1))

private theorem closed_cuts {X : Type} [TopologicalSpace X] (f : X → DoubleArrow → ℝ)
    (hf : ∀ z, Continuous fun x ↦ f x z) (a b l r : I) (p q : ℝ) :
    IsClosed {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2} := by
  change IsClosed ((Prod.snd ⁻¹' Icc l r) ∩
    ({w : X × I | ∀ z, a < proj z → proj z < w.2 → f w.1 z ≤ p} ∩
    {w : X × I | ∀ z, w.2 < proj z → proj z < b → q ≤ f w.1 z}))
  refine (isClosed_Icc.preimage continuous_snd).inter (IsClosed.inter ?_ ?_)
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases ha : a < proj z
    · simp only [ha, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le continuous_snd (continuous_const (y := proj z))).union
        (isClosed_le ((hf z).comp continuous_fst) (continuous_const (y := p)))
    · simp only [ha, IsEmpty.forall_iff, ofPred_true, isClosed_univ]
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases hz : proj z < b
    · simp only [hz, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le (continuous_const (y := proj z)) continuous_snd).union
        (isClosed_le (continuous_const (y := q)) ((hf z).comp continuous_fst))
    · simp only [hz, IsEmpty.forall_iff, implies_true, ofPred_true, isClosed_univ]

private theorem countable_cuts {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (f : X → DoubleArrow → ℝ) (hz : ∀ z, Continuous fun x ↦ f x z)
    (hx : ∀ x, Continuous (f x)) {a b l r : I} {p q : ℝ}
    (hal : a < l) (hrb : r < b) (hpq : p < q) :
    {t ∈ Icc l r | ∃ x, cut f a b p q x t}.Countable := by
  classical
  let S := {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2}
  have hS : IsClosed S := closed_cuts f hz a b l r p q
  let V (t : Icc l r) : Set X :=
    {x | f x (lower t.val (unitInterval.nonneg'.trans_lt (hal.trans_le t.property.1))) < q ∧
      p < f x (upper t.val ((t.property.2.trans_lt hrb).trans_le unitInterval.le_one'))}
  have hV (t : Icc l r) : IsOpen (V t) :=
    (isOpen_lt (hz _) continuous_const).inter (isOpen_lt continuous_const (hz _))
  have hcover : Prod.fst '' S ⊆ ⋃ t, V t := by
    rintro x ⟨⟨_, t⟩, ⟨ht, hc⟩, rfl⟩
    have h := cut_at_twins hx hc (hal.trans_le ht.1) (ht.2.trans_lt hrb)
    exact mem_iUnion.mpr ⟨⟨t, ht⟩, h.1.trans_lt hpq, hpq.trans_le h.2⟩
  have hL := (isClosedMap_fst_of_compactSpace _ hS).isLindelof
  obtain ⟨T, hTc, hT⟩ := hL.elim_countable_subcover V hV hcover
  apply (hTc.image Subtype.val).mono
  rintro t ⟨ht, x, hc⟩
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem Prod.fst (show (x, t) ∈ S from
    ⟨ht, hc⟩)))
  refine ⟨s, hs, ?_⟩
  apply le_antisymm <;> by_contra! hlt
  · exact hxs.1.not_ge (hc.2 _ hlt (s.property.2.trans_lt hrb))
  · exact hxs.2.not_ge (hc.1 _ (hal.trans_le s.property.1) hlt)


/-- The split interval cannot be embedded in the pointwise function space of a
Lindelöf domain (Sakai, 1992, Corollary 2). -/
theorem not_embedding {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (e : DoubleArrow → CpSpace X) (he : Topology.IsEmbedding e) : False := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense I
  have : Countable D := hDc.to_subtype
  let f (s : Bool) (x : X) (z : DoubleArrow) : ℝ := if s then (e z).val x else -(e z).val x
  have hfz (s : Bool) (z : DoubleArrow) : Continuous fun x ↦ f s x z := by
    cases s
    · exact (e z).property.neg
    · exact (e z).property
  have hfx (s : Bool) (x : X) : Continuous (f s x) := by
    have H : Continuous fun z : DoubleArrow ↦ (e z).val x :=
      (continuous_apply x).comp (continuous_subtypeVal.comp he.continuous)
    cases s
    · exact H.neg
    · exact H
  let A (a b l r : D) (p q : ℚ) (s : Bool) : Set I :=
    if a.val < l.val ∧ r.val < b.val ∧ p < q then
      {t ∈ Icc l.val r.val | ∃ x, cut (f s) a.val b.val p q x t} else ∅
  have hA (a b l r : D) (p q : ℚ) (s : Bool) : (A a b l r p q s).Countable := by
    dsimp only [Subtype.coe_lt_coe, A]
    split_ifs with h
    · exact countable_cuts (f s) (hfz s) (hfx s) h.1 h.2.1 (by exact_mod_cast h.2.2)
    · exact countable_empty
  apply UnitInterval.not_countable_Ioo (zero_lt_one' I)
  apply (countable_iUnion fun a ↦ countable_iUnion fun b ↦ countable_iUnion fun l ↦
    countable_iUnion fun r ↦ countable_iUnion fun p ↦ countable_iUnion fun q ↦
    countable_iUnion fun s ↦ hA a b l r p q s).mono
  rintro t ⟨ht0, ht1⟩
  have hne : e (lower t ht0) ≠ e (upper t ht1) := he.injective.ne lower_covBy_upper.lt.ne
  obtain ⟨x, hx⟩ : ∃ x : X, (e (lower t ht0)).val x ≠ (e (upper t ht1)).val x := by
    by_contra! hall
    exact hne (Subtype.ext (funext hall))
  obtain ⟨s, hs⟩ : ∃ s : Bool, f s x (lower t ht0) < f s x (upper t ht1) := by
    rcases hx.lt_or_gt with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, neg_lt_neg h⟩
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn hs
  obtain ⟨q, hpq, hq₂⟩ := exists_rat_btwn hp₂
  obtain ⟨lo, hlo, hleft⟩ := left_window ht0 (isOpen_lt (hfx s x) continuous_const) hp₁
  obtain ⟨hi, hhi, hright⟩ := right_window ht1 (isOpen_lt continuous_const (hfx s x)) hq₂
  obtain ⟨a, haD, hloa, hat⟩ := hDd.exists_between hlo
  obtain ⟨l, hlD, hal, hlt⟩ := hDd.exists_between hat
  obtain ⟨b, hbD, htb, hbhi⟩ := hDd.exists_between hhi
  obtain ⟨r, hrD, htr, hrb⟩ := hDd.exists_between htb
  simp only [mem_iUnion]
  refine ⟨⟨a, haD⟩, ⟨b, hbD⟩, ⟨l, hlD⟩, ⟨r, hrD⟩, p, q, s, ?_⟩
  have hpq' : p < q := by exact_mod_cast hpq
  simp only [A, hal, hrb, hpq', and_self, ite_true, mem_ofPred_eq, mem_Icc]
  exact ⟨⟨hlt.le, htr.le⟩, x, fun z hz hzt ↦ (hleft z (hloa.trans hz) hzt).le,
    fun z htz hz ↦ (hright z htz (hz.trans hbhi)).le⟩

end TopologyByExample.OpenProblems.Solutions.SakaiCut

end

end _Consolidated_002

-- Source: TbeOp0652/Ravsky.lean
section _Consolidated_003

/-!
# A regular paratopological group with no coarser Hausdorff group topology

We construct, after Ravsky's example, a regular Hausdorff paratopological group `RavskyGroup`
that admits no continuous injective homomorphism into a `T₁` topological group.

**The local group.** `Lamplighter` is the group of pairs `(f, k)` with `f : ℤ → ZMod 2` and
`k : ℤ`, multiplied by `(f, k) (g, l) = (f + g (· - k), k + l)`. Its *positive* elements are those
with `k ≥ 0` and `f` supported in `[0, k)`: they form a submonoid, and they are exactly the
products of the two generators `a = (0, 1)` and `b = (δ₀, 1)`. On positive elements, counting the
lamps that are on modulo three (`Lamplighter.bCount`, the number of letters `b` in the word) is
additive, while `(a b⁻¹)² = 1` and the counts of `a` and `b` are `0` and `1`.

**The group.** `RavskyGroup` is the product of `ZMod 3` (written multiplicatively) with the
eventually trivial sequences `ℕ → Lamplighter`. For `n : ℕ` the set `tail n` consists of the
elements whose coordinates are trivial below `n` and positive from `n` on, and whose `ZMod 3`
component is the sum of the counts of the coordinates. These sets form a decreasing sequence of
submonoids, and the translates `x * tail n` are a base of a topology.

**Properties.** Every element commutes with `tail k` for large `k`, so multiplication is jointly
continuous. If `g ∉ tail n`, then `g * tail k` misses `tail n` for large `k`, so each translate
of `tail n` is clopen and the space is regular; since the sets `tail n` meet in `{1}`, it is
Hausdorff. Finally, the central element `c = (1, 1)` is `(x y⁻¹)²` for some `x, y ∈ tail n`, for
every `n` (take `a` and `b` in coordinate `n`). A continuous homomorphism `f` into a topological
group therefore maps `c` into every neighbourhood of `1`; in a `T₁` group, `f c = 1`, so `f` is not
injective.

Ravsky's Example 4.1 (Mat. Stud. 16 (2001), p. 47) and its proof, and Guran's Problem 5 (Mat.
Stud. 10 (1998), p. 224), were read directly. The book of Arhangel'skii and Tkachenko was not read
directly: the wording of its Open Problem 2.4.2 was checked only through Tkachenko's 2019 report on
the book's problems and an earlier literature search made with OpenAI's Codex.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0652

/-! ### Tail topologies on groups -/

section Tail

variable {G : Type*} [Group G] [TopologicalSpace G] {W : ℕ → Set G}

/-- The neighbourhoods of each point `x` have the translates `x * W n` as a base. -/
def HasTailBasis (W : ℕ → Set G) : Prop :=
  ∀ x : G, (𝓝 x).HasBasis (fun _ => True) fun n => (x * ·) '' W n

/-- Multiplication is jointly continuous for a tail topology given by a decreasing sequence of
submonoids each of whose elements commutes with every element of the late submonoids. -/
theorem HasTailBasis.continuous_mul (hb : HasTailBasis W) (hanti : Antitone W)
    (hmul : ∀ n x y, x ∈ W n → y ∈ W n → x * y ∈ W n)
    (hcomm : ∀ g : G, ∃ N, ∀ k, N ≤ k → ∀ w ∈ W k, w * g = g * w) :
    Continuous fun p : G × G => p.1 * p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨g, h⟩ => ?_
  have hp : (𝓝 (g, h)).HasBasis (fun _ => True)
      fun n => ((g * ·) '' W n) ×ˢ ((h * ·) '' W n) := by
    rw [nhds_prod_eq]
    exact (hb g).prod_same_index_anti (hb h)
      (fun _ _ _ _ hij => image_mono (hanti hij)) (fun _ _ _ _ hij => image_mono (hanti hij))
  refine (hp.tendsto_iff (hb (g * h))).2 fun n _ => ?_
  obtain ⟨N, hN⟩ := hcomm h
  refine ⟨max n N, trivial, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩
  refine ⟨u * v, hmul n u v (hanti (le_max_left _ _) hu) (hanti (le_max_left _ _) hv), ?_⟩
  simp only
  rw [show g * u * (h * v) = g * (u * h) * v by group, hN _ (le_max_right _ _) u hu]
  group

/-- The basic sets of a tail topology are closed if every `g ∉ W n` has a translate `g * W k`
disjoint from `W n`. -/
theorem HasTailBasis.isClosed (hb : HasTailBasis W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n) (a : G) (n : ℕ) :
    IsClosed ((a * ·) '' W n) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy => ?_)
  have hy' : a⁻¹ * y ∉ W n := fun h => hy ⟨_, h, by simp⟩
  obtain ⟨k, hk⟩ := hclosed _ n hy'
  refine (hb y).mem_iff.2 ⟨k, trivial, ?_⟩
  rintro _ ⟨u, hu, rfl⟩ ⟨w, hw, hwu⟩
  refine hk u hu ?_
  simp only at hwu
  rw [mul_assoc, ← hwu]
  simpa only [inv_mul_cancel_left] using hw

/-- A tail topology whose basic sets are closed is regular. -/
theorem HasTailBasis.regularSpace (hb : HasTailBasis W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n) : RegularSpace G :=
  .of_hasBasis hb fun a n _ => hb.isClosed hclosed a n

/-- A tail topology with closed basic sets is Hausdorff if the sets `W n` meet in `{1}`. -/
theorem HasTailBasis.t2Space (hb : HasTailBasis W) (hanti : Antitone W)
    (hclosed : ∀ (g : G) n, g ∉ W n → ∃ k, ∀ u ∈ W k, g * u ∉ W n)
    (htriv : ∀ g : G, (∀ n, g ∈ W n) → g = 1) : T2Space G := by
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy => ?_
  have hg : y⁻¹ * x ≠ 1 := fun h => hxy (inv_mul_eq_one.1 h).symm
  obtain ⟨n, hn⟩ : ∃ n, y⁻¹ * x ∉ W n := by
    by_contra! h
    exact hg (htriv _ h)
  obtain ⟨k, hk⟩ := hclosed _ n hn
  refine ((hb x).disjoint_iff (hb y)).2 ⟨max n k, trivial, max n k, trivial, ?_⟩
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hvu⟩
  refine hk u (hanti (le_max_right _ _) hu) ?_
  simp only at hvu
  have : y⁻¹ * x * u = v := by rw [mul_assoc, ← hvu]; group
  rw [this]
  exact hanti (le_max_left _ _) hv

/-- If `c = (x y⁻¹)²` for some `x, y ∈ W n`, for every `n`, then every continuous homomorphism
from a tail topology into a `T₁` topological group maps `c` to `1`. -/
theorem HasTailBasis.map_eq_one (hb : HasTailBasis W) {c : G}
    (hc : ∀ n, ∃ x ∈ W n, ∃ y ∈ W n, (x * y⁻¹) ^ 2 = c)
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T1Space H]
    (f : G →* H) (hf : Continuous f) : f c = 1 := by
  by_contra hne
  let φ : G × G → H := fun p => (f p.1 * (f p.2)⁻¹) ^ 2
  have hφ : Continuous φ := by fun_prop
  have h1 : φ (1, 1) ∈ ({f c}ᶜ : Set H) := by
    simp only [φ, map_one, inv_one, mul_one, one_pow, mem_compl_iff, mem_singleton_iff]
    exact Ne.symm hne
  have hO : φ ⁻¹' {f c}ᶜ ∈ 𝓝 ((1 : G), (1 : G)) :=
    hφ.continuousAt.preimage_mem_nhds (isOpen_compl_singleton.mem_nhds h1)
  have hb1 : (𝓝 (1 : G)).HasBasis (fun _ => True) W := by simpa only [one_mul, image_id'] using hb 1
  rw [nhds_prod_eq] at hO
  obtain ⟨n, -, hn⟩ := hb1.prod_self.mem_iff.1 hO
  obtain ⟨x, hx, y, hy, hxy⟩ := hc n
  have := hn (Set.mk_mem_prod hx hy)
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, φ] at this
  exact this (by rw [← hxy, map_pow, map_mul, map_inv])

end Tail

/-! ### The local group -/

/-- The group of pairs `(f, k)`, `f : ℤ → ZMod 2`, `k : ℤ`, with
`(f, k) (g, l) = (f + g (· - k), k + l)`. -/
@[ext] structure Lamplighter where
  /-- The lamp configuration. -/
  lamps : ℤ → ZMod 2
  /-- The shift. -/
  shift : ℤ

namespace Lamplighter

instance : Mul Lamplighter :=
  ⟨fun x y => ⟨fun i => x.lamps i + y.lamps (i - x.shift), x.shift + y.shift⟩⟩
instance : One Lamplighter := ⟨⟨0, 0⟩⟩
instance : Inv Lamplighter := ⟨fun x => ⟨fun i => -x.lamps (i + x.shift), -x.shift⟩⟩

@[simp] theorem mul_lamps (x y : Lamplighter) (i : ℤ) :
    (x * y).lamps i = x.lamps i + y.lamps (i - x.shift) := rfl
@[simp] theorem mul_shift (x y : Lamplighter) : (x * y).shift = x.shift + y.shift := rfl
@[simp] theorem one_lamps (i : ℤ) : (1 : Lamplighter).lamps i = 0 := rfl
@[simp] theorem one_shift : (1 : Lamplighter).shift = 0 := rfl
@[simp] theorem inv_lamps (x : Lamplighter) (i : ℤ) : x⁻¹.lamps i = -x.lamps (i + x.shift) := rfl
@[simp] theorem inv_shift (x : Lamplighter) : x⁻¹.shift = -x.shift := rfl

instance : Group Lamplighter := Group.ofLeftAxioms
  (fun x y z => by
    ext i
    · simp only [mul_lamps, mul_shift, sub_add_eq_sub_sub]; ring
    · simp only [mul_shift]; ring)
  (fun x => by ext i <;> simp)
  (fun x => by
    ext i
    · simp only [mul_lamps, inv_lamps, inv_shift, one_lamps, sub_neg_eq_add, neg_add_cancel]
    · simp)

/-- The positive elements: shift `k ≥ 0` and lamps supported in `[0, k)`. -/
def IsPositive (x : Lamplighter) : Prop :=
  0 ≤ x.shift ∧ ∀ i, (i < 0 ∨ x.shift ≤ i) → x.lamps i = 0

/-- The number of lamps on in `[0, k)`, modulo three. -/
def bCount (x : Lamplighter) : ZMod 3 :=
  ∑ i ∈ Finset.range x.shift.toNat, ((x.lamps i).val : ZMod 3)

theorem isPositive_one : IsPositive 1 := ⟨le_rfl, fun _ _ => rfl⟩

theorem bCount_one : bCount 1 = 0 := by simp only [bCount, one_shift, Int.toNat_zero,
    Finset.range_zero, one_lamps, ZMod.val_zero, Nat.cast_zero, Finset.sum_const_zero]

theorem IsPositive.mul {x y : Lamplighter} (hx : IsPositive x) (hy : IsPositive y) :
    IsPositive (x * y) := by
  refine ⟨by simp only [mul_shift]; linarith [hx.1, hy.1], fun i hi => ?_⟩
  simp only [mul_lamps]
  rcases hi with hi | hi
  · rw [hx.2 i (.inl hi), hy.2 _ (.inl (by linarith [hx.1]))]; rfl
  · simp only [mul_shift] at hi
    rw [hx.2 i (.inr (by linarith [hy.1])), hy.2 _ (.inr (by linarith))]; rfl

theorem IsPositive.bCount_mul {x y : Lamplighter} (hx : IsPositive x) (hy : IsPositive y) :
    bCount (x * y) = bCount x + bCount y := by
  obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le hx.1
  obtain ⟨l, hl⟩ := Int.eq_ofNat_of_zero_le hy.1
  have hkl : (x * y).shift.toNat = k + l := by simp [hk, hl]; omega
  rw [bCount, hkl, Finset.sum_range_add, bCount, bCount, hk, hl]
  simp only [Int.toNat_natCast]
  congr 1
  · refine Finset.sum_congr rfl fun i hi => ?_
    rw [mul_lamps, hy.2 _ (.inl (by rw [hk]; simp at hi; omega)), add_zero]
  · refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_lamps, hx.2 _ (.inr (by rw [hk]; push_cast; omega)), zero_add, hk]
    congr 3
    push_cast; ring

theorem bCount_mul_of {x y : Lamplighter} (h : (IsPositive x ∧ IsPositive y) ∨ x = 1 ∨ y = 1) :
    bCount (x * y) = bCount x + bCount y := by
  rcases h with ⟨hx, hy⟩ | rfl | rfl
  · exact hx.bCount_mul hy
  · simp only [one_mul, bCount_one, zero_add]
  · simp only [mul_one, bCount_one, add_zero]

/-- The generator `a = (0, 1)`. -/
def genA : Lamplighter := ⟨0, 1⟩

/-- The generator `b = (δ₀, 1)`. -/
def genB : Lamplighter := ⟨fun i => if i = 0 then 1 else 0, 1⟩

theorem isPositive_genA : IsPositive genA := ⟨zero_le_one, fun _ _ => rfl⟩

theorem isPositive_genB : IsPositive genB := ⟨zero_le_one, fun i hi => by
  have hi' : i < 0 ∨ 1 ≤ i := hi
  have : i ≠ 0 := by omega
  simp [genB, this]⟩

theorem bCount_genA : bCount genA = 0 := by simp only [bCount, genA, Int.toNat_one,
    Finset.range_one, Pi.zero_apply, ZMod.val_zero, Nat.cast_zero, Finset.sum_const_zero]

theorem bCount_genB : bCount genB = 1 := by simp [bCount, genB]; rfl

theorem sq_genA_mul_inv_genB : (genA * genB⁻¹) ^ 2 = 1 := by
  ext i
  · simp only [pow_two, mul_lamps, inv_lamps, mul_shift, inv_shift, one_lamps, genA, genB,
      Pi.zero_apply, zero_add]
    split_ifs <;> first | decide | omega
  · simp only [genA, genB, pow_two, mul_shift, inv_shift, Int.reduceNeg, add_neg_cancel, add_zero,
      one_shift]

end Lamplighter

open Lamplighter

/-! ### The group and its topology -/

/-- The eventually trivial sequences in `Lamplighter`. -/
def eventuallyOne : Subgroup (ℕ → Lamplighter) where
  carrier := {f | ∃ N, ∀ i, N ≤ i → f i = 1}
  one_mem' := ⟨0, fun _ _ => rfl⟩
  mul_mem' := by
    rintro f g ⟨M, hM⟩ ⟨N, hN⟩
    exact ⟨max M N, fun i hi => by
      simp [hM i (le_of_max_le_left hi), hN i (le_of_max_le_right hi)]⟩
  inv_mem' := by
    rintro f ⟨N, hN⟩
    exact ⟨N, fun i hi => by simp [hN i hi]⟩

/-- Ravsky's group: `ZMod 3` (written multiplicatively) times the eventually trivial sequences in
`Lamplighter`. -/
abbrev RavskyGroup : Type := Multiplicative (ZMod 3) × eventuallyOne

/-- The `i`-th `Lamplighter` coordinate of an element of `RavskyGroup`. -/
def coord (x : RavskyGroup) (i : ℕ) : Lamplighter := (x.2 : ℕ → Lamplighter) i

@[simp] theorem coord_mul (x y : RavskyGroup) (i : ℕ) : coord (x * y) i = coord x i * coord y i :=
  rfl

@[simp] theorem coord_one (i : ℕ) : coord 1 i = 1 := rfl

theorem exists_coord_eq_one (x : RavskyGroup) : ∃ N, ∀ i, N ≤ i → coord x i = 1 := x.2.property

theorem finite_support_bCount (x : RavskyGroup) :
    (support fun i => bCount (coord x i)).Finite := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one x
  refine (Set.finite_Iio N).subset fun i hi => ?_
  by_contra h
  exact hi (show bCount (coord x i) = 0 by rw [hN i (not_lt.1 h), bCount_one])

/-- The sum of the counts of the coordinates. -/
noncomputable def label (x : RavskyGroup) : ZMod 3 := ∑ᶠ i, bCount (coord x i)

theorem label_mul {x y : RavskyGroup}
    (h : ∀ i, (IsPositive (coord x i) ∧ IsPositive (coord y i)) ∨ coord x i = 1 ∨ coord y i = 1) :
    label (x * y) = label x + label y := by
  rw [label, label, label,
    ← finsum_add_distrib (finite_support_bCount x) (finite_support_bCount y)]
  exact finsum_congr fun i => by rw [coord_mul, bCount_mul_of (h i)]

/-- The tail submonoid: coordinates trivial below `n`, positive from `n` on, and `ZMod 3`
component equal to the label. -/
def tail (n : ℕ) : Set RavskyGroup :=
  {x | (∀ i < n, coord x i = 1) ∧ (∀ i, n ≤ i → IsPositive (coord x i)) ∧
    Multiplicative.toAdd x.1 = label x}

theorem one_mem_tail (n : ℕ) : (1 : RavskyGroup) ∈ tail n :=
  ⟨fun _ _ => rfl, fun _ _ => isPositive_one, by simp [label, bCount_one]⟩

theorem mul_mem_tail (n : ℕ) (x y : RavskyGroup) (hx : x ∈ tail n) (hy : y ∈ tail n) :
    x * y ∈ tail n := by
  refine ⟨fun i hi => by simp [hx.1 i hi, hy.1 i hi], fun i hi => ?_, ?_⟩
  · rw [coord_mul]; exact (hx.2.1 i hi).mul (hy.2.1 i hi)
  · rw [label_mul, Prod.fst_mul, toAdd_mul, hx.2.2, hy.2.2]
    intro i
    rcases lt_or_ge i n with hi | hi
    · exact .inr (.inl (hx.1 i hi))
    · exact .inl ⟨hx.2.1 i hi, hy.2.1 i hi⟩

theorem antitone_tail : Antitone tail := by
  intro m n hmn x hx
  refine ⟨fun i hi => hx.1 i (lt_of_lt_of_le hi hmn), fun i hi => ?_, hx.2.2⟩
  rcases lt_or_ge i n with h | h
  · rw [hx.1 i h]; exact isPositive_one
  · exact hx.2.1 i h

theorem commute_tail (g : RavskyGroup) :
    ∃ N, ∀ k, N ≤ k → ∀ w ∈ tail k, w * g = g * w := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one g
  refine ⟨N, fun k hk w hw => Prod.ext (mul_comm _ _) (Subtype.ext (funext fun i => ?_))⟩
  change coord w i * coord g i = coord g i * coord w i
  rcases lt_or_ge i k with h | h
  · rw [hw.1 i h, one_mul, mul_one]
  · rw [hN i (hk.trans h), one_mul, mul_one]

theorem exists_disjoint_tail (g : RavskyGroup) (n : ℕ) (hg : g ∉ tail n) :
    ∃ k, ∀ u ∈ tail k, g * u ∉ tail n := by
  obtain ⟨N, hN⟩ := exists_coord_eq_one g
  refine ⟨max n N, fun u hu hgu => hg ⟨fun i hi => ?_, fun i hi => ?_, ?_⟩⟩
  · have := hgu.1 i hi
    rwa [coord_mul, hu.1 i (lt_of_lt_of_le hi (le_max_left _ _)), mul_one] at this
  · rcases lt_or_ge i (max n N) with h | h
    · have := hgu.2.1 i hi
      rwa [coord_mul, hu.1 i h, mul_one] at this
    · rw [hN i (le_of_max_le_right h)]; exact isPositive_one
  · have h1 := hgu.2.2
    rw [label_mul, Prod.fst_mul, toAdd_mul, hu.2.2] at h1
    · exact add_right_cancel h1
    · intro i
      rcases lt_or_ge i (max n N) with h | h
      · exact .inr (.inr (hu.1 i h))
      · exact .inr (.inl (hN i (le_of_max_le_right h)))

theorem eq_one_of_forall_mem_tail (g : RavskyGroup) (hg : ∀ n, g ∈ tail n) : g = 1 := by
  have hco : ∀ i, coord g i = 1 := fun i => (hg (i + 1)).1 i (Nat.lt_succ_self i)
  have hL : label g = 0 := by simp only [label, hco, bCount_one, finsum_zero]
  refine Prod.ext ?_ (Subtype.ext (funext hco))
  have := (hg 0).2.2
  rw [hL] at this
  exact this

/-- The central element `(1, 1)`. -/
def central : RavskyGroup := (Multiplicative.ofAdd 1, 1)

theorem central_ne_one : central ≠ 1 := by
  intro h
  have := congrArg (fun x : RavskyGroup => Multiplicative.toAdd x.1) h
  simp only [central, toAdd_ofAdd, Prod.fst_one, toAdd_one, one_ne_zero] at this

/-- The sequence equal to `x` at `n` and trivial elsewhere. -/
def singleSeq (n : ℕ) (x : Lamplighter) : ℕ → Lamplighter := Pi.mulSingle n x

/-- The element with coordinate `x` at `n`, trivial elsewhere, and `ZMod 3` component the count
of `x`. -/
def single (n : ℕ) (x : Lamplighter) : RavskyGroup :=
  (Multiplicative.ofAdd (bCount x), ⟨singleSeq n x, n + 1, fun i hi => by
    rw [singleSeq, Pi.mulSingle_eq_of_ne (show i ≠ n by omega)]⟩)

theorem coord_single (n : ℕ) (x : Lamplighter) (i : ℕ) :
    coord (single n x) i = singleSeq n x i := rfl

theorem single_mem_tail (n : ℕ) {x : Lamplighter} (hx : IsPositive x) : single n x ∈ tail n := by
  refine ⟨fun i hi => ?_, fun i hi => ?_, ?_⟩
  · rw [coord_single, singleSeq, Pi.mulSingle_eq_of_ne (by omega)]
  · rw [coord_single, singleSeq]
    rcases eq_or_ne i n with rfl | h
    · rwa [Pi.mulSingle_eq_same]
    · rw [Pi.mulSingle_eq_of_ne h]; exact isPositive_one
  · rw [label, finsum_eq_single _ n fun i hi => by
      rw [coord_single, singleSeq, Pi.mulSingle_eq_of_ne hi, bCount_one]]
    rw [coord_single, singleSeq, Pi.mulSingle_eq_same]
    rfl

theorem sq_single_mul_inv (n : ℕ) : (single n genA * (single n genB)⁻¹) ^ 2 = central := by
  rw [pow_two]
  refine Prod.ext ?_ (Subtype.ext ?_)
  · change Multiplicative.ofAdd (bCount genA) * (Multiplicative.ofAdd (bCount genB))⁻¹ *
      (Multiplicative.ofAdd (bCount genA) * (Multiplicative.ofAdd (bCount genB))⁻¹) =
      Multiplicative.ofAdd 1
    rw [bCount_genA, bCount_genB]
    decide
  · change singleSeq n genA * (singleSeq n genB)⁻¹ * (singleSeq n genA * (singleSeq n genB)⁻¹) = 1
    rw [singleSeq, singleSeq, ← pow_two, ← Pi.mulSingle_inv, ← Pi.mulSingle_mul,
      ← Pi.mulSingle_pow, sq_genA_mul_inv_genB, Pi.mulSingle_one]

/-- The neighbourhood filter of `x`, generated by the translates `x * tail n`. -/
def tailFilter (x : RavskyGroup) : Filter RavskyGroup := (⨅ n, 𝓟 (tail n)).map (x * ·)

theorem hasBasis_tailFilter (x : RavskyGroup) :
    (tailFilter x).HasBasis (fun _ => True) fun n => (x * ·) '' tail n :=
  (hasBasis_iInf_principal antitone_tail.directed_ge).map _

/-- The topology on `RavskyGroup` with base the translates of the tail submonoids. It is a scoped
instance, since `RavskyGroup` is reducible to a product type. -/
scoped instance : TopologicalSpace RavskyGroup := .mkOfNhds tailFilter

theorem hasTailBasis : HasTailBasis tail := fun x => by
  rw [show 𝓝 x = tailFilter x from TopologicalSpace.nhds_mkOfNhds_of_hasBasis
    hasBasis_tailFilter (fun a n _ => ⟨1, one_mem_tail n, mul_one a⟩) (fun a n _ => ?_) x]
  · exact hasBasis_tailFilter x
  refine (hasBasis_tailFilter a).eventually_iff.2 ⟨n, trivial, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  refine (hasBasis_tailFilter _).mem_iff.2 ⟨n, trivial, ?_⟩
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨w * u, mul_mem_tail n w u hw hu, (mul_assoc _ _ _).symm⟩

/-- `RavskyGroup` is a paratopological group. -/
theorem isParatopologicalGroup : IsParatopologicalGroup RavskyGroup :=
  hasTailBasis.continuous_mul antitone_tail mul_mem_tail commute_tail

scoped instance : RegularSpace RavskyGroup := hasTailBasis.regularSpace exists_disjoint_tail

scoped instance : T2Space RavskyGroup :=
  hasTailBasis.t2Space antitone_tail exists_disjoint_tail eq_one_of_forall_mem_tail

/-- No continuous homomorphism from `RavskyGroup` into a `T₁` topological group is injective. -/
theorem not_injective {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T1Space H] (f : RavskyGroup →* H) (hf : Continuous f) : ¬ Injective f := fun hinj =>
  central_ne_one (hinj (by
    rw [hasTailBasis.map_eq_one (fun n => ⟨_, single_mem_tail n isPositive_genA, _,
      single_mem_tail n isPositive_genB, sq_single_mul_inv n⟩) f hf, map_one]))

end TopologyByExample.OpenProblems.Solutions.TbeOp0652

end

end _Consolidated_003

-- Source: TbeOp0906/Selection.lean
section _Consolidated_004

/-!
# Weak selections and weak orderability of Ψ-spaces

Two general facts about the space `PsiSpace 𝒜` of an almost disjoint family `𝒜` on `ℕ`.

* `PsiSpace.hasWeakSelection_of_aligned`: a tournament on `ℕ` (a relation choosing one element
  of each pair) extends to a continuous weak selection on `PsiSpace 𝒜` when any two members of
  `𝒜` are almost aligned and every natural number is almost aligned with every member.
* `PsiSpace.not_isWeaklyOrderable`: if for every strict linear order `r` on `ℕ` two distinct
  members `S₀`, `S₁` of `𝒜` can be found such that every element of `S₀ ∪ S₁` has only finitely
  many `r`-predecessors (or only finitely many `r`-successors) in `S₀ ∪ S₁`, then
  `PsiSpace 𝒜` is not weakly orderable.

Both follow Hrušák and Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203,
2009): Lemma 2.1 and the proof of Theorem 2.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems

/-- A relation `R` decides every pair of distinct points one way: `R p q` says that `q` is the
point chosen from `{p, q}`. -/
def IsTournament {X : Type*} (R : X → X → Prop) : Prop :=
  ∀ p q, p ≠ q → (R p q ↔ ¬ R q p)

/-- A tournament whose choices are locally constant off the diagonal gives a continuous weak
selection. -/
theorem hasWeakSelection_of_tournament {X : Type} [TopologicalSpace X] (R : X → X → Prop)
    (hR : IsTournament R)
    (hloc : ∀ p q, p ≠ q → R p q → ∀ᶠ z in 𝓝 (p, q), R z.1 z.2 ∧ z.1 ≠ z.2) :
    HasWeakSelection X := by
  classical
  let f : X × X → X := fun z => if R z.1 z.2 then z.2 else z.1
  refine ⟨f, ?_, ?_, ?_⟩
  · refine continuous_iff_continuousAt.mpr fun ⟨p, q⟩ => ?_
    change Tendsto f (𝓝 (p, q)) (𝓝 (f (p, q)))
    by_cases hpq : p = q
    · subst hpq
      have hfp : f (p, p) = p := by simp only [f]; split_ifs <;> rfl
      rw [hfp]
      intro U hU
      have h1 : ∀ᶠ z in 𝓝 (p, p), z.1 ∈ U := (continuous_fst.tendsto (p, p)) hU
      have h2 : ∀ᶠ z in 𝓝 (p, p), z.2 ∈ U := (continuous_snd.tendsto (p, p)) hU
      rw [mem_map]
      filter_upwards [h1, h2] with z hz1 hz2
      simp only [Set.mem_preimage, f]
      split_ifs <;> assumption
    · by_cases h : R p q
      · have hev := hloc p q hpq h
        have : f =ᶠ[𝓝 (p, q)] Prod.snd := by
          filter_upwards [hev] with z hz
          simp only [hz.1, ↓reduceIte, f]
        have hfp : f (p, q) = q := by simp only [h, ↓reduceIte, f]
        rw [hfp]
        exact (continuous_snd.tendsto (p, q)).congr' this.symm
      · have hqp : R q p := by
          by_contra h'
          exact h ((hR p q hpq).mpr h')
        have hev := hloc q p (Ne.symm hpq) hqp
        have hsw : Tendsto Prod.swap (𝓝 (p, q)) (𝓝 (q, p)) := continuous_swap.tendsto (p, q)
        have hev' := hsw.eventually hev
        have : f =ᶠ[𝓝 (p, q)] Prod.fst := by
          filter_upwards [hev'] with z hz
          have hne : z.1 ≠ z.2 := fun h => hz.2 h.symm
          have : ¬ R z.1 z.2 := fun h' => ((hR z.1 z.2 hne).mp h') hz.1
          simp only [this, ↓reduceIte, f]
        have hfp : f (p, q) = p := by simp only [h, ↓reduceIte, f]
        rw [hfp]
        exact (continuous_fst.tendsto (p, q)).congr' this.symm
  · intro x y
    by_cases hxy : x = y
    · subst hxy; rfl
    · by_cases h : R x y
      · have : ¬ R y x := (hR x y hxy).mp h
        simp only [h, ↓reduceIte, this, f]
      · have : R y x := by
          by_contra h'
          exact h ((hR x y hxy).mpr h')
        simp only [h, ↓reduceIte, this, f]
  · intro x y
    by_cases h : R x y <;> simp [f, h]

/-- `S'` almost dominates `S` for the tournament `T`: off a finite set, every element of `S`
chooses every element of `S'`. -/
def Dom (T : ℕ → ℕ → Prop) (S S' : Set ℕ) : Prop :=
  ∃ F : Set ℕ, F.Finite ∧ ∀ x ∈ S, ∀ y ∈ S', x ∉ F → y ∉ F → T x y

namespace PsiSpace

open TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)} (T : ℕ → ℕ → Prop)

/-- The extension of a tournament `T` on `ℕ` to the points of `PsiSpace 𝒜`. -/
def ext : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop
  | nat m, nat n => T m n
  | nat m, point S => {x ∈ S.val | ¬ T m x}.Finite
  | point S, nat m => ¬ {x ∈ S.val | ¬ T m x}.Finite
  | point S, point S' => Dom T S S'

variable {T}

theorem mem_basic_iff {A : 𝒜} {F : Finset ℕ} {z : TopologyByExample.PsiSpace 𝒜} :
    z ∈ basic A F ↔ z = point A ∨ ∃ x ∈ A.val, x ∉ F ∧ z = nat x := by
  constructor
  · rintro (h | ⟨x, ⟨hx, hxF⟩, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨x, hx, hxF, rfl⟩
  · rintro (rfl | ⟨x, hx, hxF, rfl⟩)
    · exact mem_basic A F
    · exact inl_mem_basic_iff.mpr ⟨hx, hxF⟩

theorem nat_mem_nhds (n : ℕ) : ({nat n} : Set (TopologyByExample.PsiSpace 𝒜)) ∈ 𝓝 (nat n) :=
  (isOpen_singleton_nat n).mem_nhds rfl

theorem basic_mem_nhds (A : 𝒜) (F : Finset ℕ) : basic A F ∈ 𝓝 (point A) :=
  (isOpen_basic A F).mem_nhds (mem_basic A F)

/-- **Extension lemma.** If members of `𝒜` are infinite and almost disjoint, any two of them are
almost aligned, and every natural number is almost aligned with every member, then the
tournament `T` extends to a continuous weak selection on `PsiSpace 𝒜`. -/
theorem hasWeakSelection_of_aligned (hT : IsTournament T) (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (had : 𝒜.Pairwise fun S S' => (S ∩ S').Finite)
    (h1 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' ∨ Dom T S' S)
    (h2 : ∀ m, ∀ S ∈ 𝒜, {x ∈ S | ¬ T m x}.Finite ∨ {x ∈ S | ¬ T x m}.Finite) :
    HasWeakSelection (TopologyByExample.PsiSpace 𝒜) := by
  classical
  -- both dominations cannot hold between distinct members
  have hdom2 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' → ¬ Dom T S' S := by
    rintro S hS S' hS' hne ⟨F, hF, hFd⟩ ⟨G, hG, hGd⟩
    obtain ⟨x, hxS, hx⟩ := (hinf S hS).exists_notMem_finite (hF.union hG)
    obtain ⟨y, hyS', hy⟩ := (hinf S' hS').exists_notMem_finite ((hF.union hG).insert x)
    simp only [mem_union, mem_insert_iff, not_or] at hx hy
    have h1 := hFd x hxS y hyS' hx.1 hy.2.1
    have h2 := hGd y hyS' x hxS hy.2.2 hx.2
    exact ((hT x y (Ne.symm hy.1)).mp h1) h2
  apply hasWeakSelection_of_tournament (ext T)
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne
    · exact hT m n (fun h => hne (by rw [h]))
    · simp only [ext, Set.not_finite, not_infinite]
    · simp only [ext, Set.not_finite]
    · have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext]
      constructor
      · exact hdom2 S hS S' hS' hne'
      · intro h
        exact (h1 S hS S' hS' hne').resolve_right h
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne hR
    · filter_upwards [prod_mem_nhds (nat_mem_nhds m) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1, mem_singleton_iff.mp h2]
      exact ⟨hR, hne⟩
    · -- nat m, point S
      simp only [ext] at hR
      let F : Finset ℕ := insert m hR.toFinset
      filter_upwards [prod_mem_nhds (nat_mem_nhds m) (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1]
      rcases mem_basic_iff.mp h2 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he).symm
    · -- point S, nat m
      simp only [ext] at hR
      have hfin : {x ∈ S | ¬ T x n}.Finite := (h2 n S hS).resolve_left hR
      let F : Finset ℕ := insert n hfin.toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h2]
      rcases mem_basic_iff.mp h1 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he)
    · -- point S, point S'
      have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext] at hR
      obtain ⟨F₀, hF₀, hd⟩ := hR
      have hI : (S ∩ S').Finite := had hS hS' hne'
      let F : Finset ℕ := (hF₀.union hI).toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F)
        (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      have hFm : ∀ x, x ∉ F → x ∉ F₀ ∧ x ∉ S ∩ S' := fun x hx => by
        simpa only [mem_inter_iff, not_and, Finite.mem_toFinset, mem_union, not_or, F] using hx
      rcases mem_basic_iff.mp h1 with ha | ⟨x, hx, hxF, ha⟩ <;>
        rcases mem_basic_iff.mp h2 with hb | ⟨y, hy, hyF, hb⟩ <;> rw [ha, hb]
      · exact ⟨⟨F₀, hF₀, hd⟩, fun h => hne' (by simpa using h)⟩
      · -- point S, nat y
        refine ⟨?_, by simp⟩
        simp only [ext]
        intro hfin
        apply (hinf S hS).sdiff (hF₀.insert y) |>.not_finite
        apply hfin.subset
        rintro x ⟨hxS, hxn⟩
        simp only [mem_insert_iff, not_or] at hxn
        refine ⟨hxS, fun hyx => ?_⟩
        exact ((hT x y hxn.1).mp (hd x hxS y hy hxn.2 (hFm y hyF).1)) hyx
      · -- nat x, point S'
        refine ⟨?_, by simp⟩
        simp only [ext]
        apply (hF₀.insert x).subset
        rintro y ⟨hyS', hyn⟩
        by_contra hyF
        simp only [mem_insert_iff, not_or] at hyF
        exact hyn (hd x hx y hyS' (hFm x hxF).1 hyF.2)
      · refine ⟨hd x hx y hy (hFm x hxF).1 (hFm y hyF).1, ?_⟩
        intro he
        have hxy := TopologyByExample.PsiSpace.nat.inj he
        subst hxy
        exact (hFm x hxF).2 ⟨hx, hy⟩

/-- `W` is *upward-finite* for `r`: each of its elements has finitely many `r`-predecessors
in `W`. -/
def FinPred (r : ℕ → ℕ → Prop) (W : Set ℕ) : Prop :=
  ∀ y ∈ W, {x ∈ W | r x y}.Finite

/-- The core of the non-orderability argument, for a strict linear order `lt` on the space whose
rays are open, and two members with `point S₀ < point S₁`. -/
theorem false_of_lt {lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop}
    (hirr : ∀ a, ¬ lt a a) (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (htot : ∀ a b, a ≠ b → lt a b ∨ lt b a)
    (hopen : ∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y})
    {S₀ S₁ : Set ℕ} (h₀ : S₀ ∈ 𝒜) (h₁ : S₁ ∈ 𝒜) (hinf₀ : S₀.Infinite) (hinf₁ : S₁.Infinite)
    (hfp : FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁))
    (hlt : lt (point ⟨S₀, h₀⟩) (point ⟨S₁, h₁⟩)) : False := by
  by_cases hy : ∃ y ∈ S₀ ∪ S₁, lt (point ⟨S₀, h₀⟩) (nat y)
  · obtain ⟨y, hyW, hly⟩ := hy
    have hU := (hopen (nat y)).1 ⟨S₀, h₀⟩ hly
    apply hinf₀ (((hU.union (hfp y hyW))).subset _)
    intro x hx
    by_cases hxy : lt (nat x) (nat y)
    · exact Or.inr ⟨Or.inl hx, hxy⟩
    · exact Or.inl ⟨hx, hxy⟩
  · push Not at hy
    have hV := (hopen (point ⟨S₀, h₀⟩)).2 ⟨S₁, h₁⟩ hlt
    apply hinf₁ (hV.subset _)
    intro x hx
    refine ⟨hx, fun hgt => ?_⟩
    have h' : lt (nat x) (point ⟨S₀, h₀⟩) :=
      (htot _ _ (by simp)).resolve_right (hy x (Or.inr hx))
    exact hirr _ (htr _ _ _ h' hgt)

/-- A strict linear order on `ℕ`, as a relation. -/
structure IsStrictLinear (r : ℕ → ℕ → Prop) : Prop where
  irrefl : ∀ a, ¬ r a a
  trans : ∀ a b c, r a b → r b c → r a c
  total : ∀ a b, a ≠ b → r a b ∨ r b a

/-- **Non-orderability criterion** (Hrušák–Martínez-Ruiz, proof of Theorem 2.7). -/
theorem not_isWeaklyOrderable (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (h : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ 𝒜, ∃ S₁ ∈ 𝒜, S₀ ≠ S₁ ∧
      (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁))) :
    ¬ IsWeaklyOrderable (TopologyByExample.PsiSpace 𝒜) := by
  rintro ⟨o, ho⟩
  let := o
  -- the argument for a strict order `lt` on the space with open rays
  have key : ∀ lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop,
      (∀ a, ¬ lt a a) → (∀ a b c, lt a b → lt b c → lt a c) →
      (∀ a b, a ≠ b → lt a b ∨ lt b a) →
      (∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y}) →
      ∀ S₀ ∈ 𝒜, ∀ S₁ ∈ 𝒜, S₀ ≠ S₁ →
      FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁) → False := by
    intro lt hirr htr htot hopen S₀ h₀ S₁ h₁ hne hfp
    have hne' : point (𝒜 := 𝒜) ⟨S₀, h₀⟩ ≠ point ⟨S₁, h₁⟩ := by
      intro he
      exact hne (congrArg Subtype.val (TopologyByExample.PsiSpace.point.inj he))
    rcases htot _ _ hne' with hlt | hlt
    · exact false_of_lt hirr htr htot hopen h₀ h₁ (hinf _ h₀) (hinf _ h₁) hfp hlt
    · exact false_of_lt hirr htr htot hopen h₁ h₀ (hinf _ h₁) (hinf _ h₀)
        (by rwa [union_comm]) hlt
  have hr : IsStrictLinear fun m n => (nat m : TopologyByExample.PsiSpace 𝒜) < nat n :=
    ⟨fun a => lt_irrefl _, fun a b c => lt_trans,
      fun a b hab => lt_or_gt_of_ne (fun he => hab (TopologyByExample.PsiSpace.nat.inj he))⟩
  obtain ⟨S₀, h₀, S₁, h₁, hne, hfp | hfp⟩ := h _ hr
  · exact key (· < ·) (fun a => lt_irrefl a) (fun a b c => lt_trans)
      (fun a b hab => lt_or_gt_of_ne hab) (fun a => ⟨(ho a).1, (ho a).2⟩) S₀ h₀ S₁ h₁ hne hfp
  · exact key (fun a b => b < a) (fun a => lt_irrefl a) (fun a b c h1 h2 => lt_trans h2 h1)
      (fun a b hab => (lt_or_gt_of_ne hab).symm) (fun a => ⟨(ho a).2, (ho a).1⟩)
      S₀ h₀ S₁ h₁ hne hfp

end PsiSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0906

end

end _Consolidated_004

-- Source: TbeOp2653/Points.lean
section _Consolidated_005

/-!
# Two kinds of points in the Stone–Čech remainder

Kunen's weak P-point theorem gives a point avoiding the closure of every countable
set of other points. A copy of βℕ in the remainder gives points of the opposite kind.
The identification of the two representations of ℕ* follows the one in TBE-OP-1434.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2653

open StoneCechRemainder

/-- The cofinite filter characterizes the nonprincipal ultrafilters on ℕ. -/
def remainderHomeomorph : BetaNatRemainder ≃ₜ StoneCechRemainder := by
  suffices h : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      (range (pure : ℕ → Ultrafilter ℕ))ᶜ from Homeomorph.setCongr h
  ext u
  change ((u : Filter ℕ) ≤ cofinite) ↔ u ∉ range pure
  constructor
  · rintro h ⟨n, rfl⟩
    have hn := h (finite_singleton n).compl_mem_cofinite
    simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false] at hn
  · exact fun h ↦ u.le_cofinite_or_eq_pure.resolve_right fun ⟨n, hn⟩ ↦ h ⟨n, hn.symm⟩

/-- An open embedding takes weak P-points to weak P-points. -/
theorem weak_of_openEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) {x : X} (hx : IsWeakPPoint x) :
    IsWeakPPoint (f x) := by
  intro C hC hxC hcl
  exact hx (f ⁻¹' C) (hC.preimage hf.injective) hxC
    (hf.isOpenMap.preimage_closure_subset_closure_preimage hcl)

/-- The weak P-point constructed from an OK ultrafilter. -/
theorem exists_weak : ∃ p : StoneCechRemainder, IsWeakPPoint p :=
  ⟨SpecialPoints.weakNonPPoint, SpecialPoints.weakNonPPoint_isWeakPPoint⟩

/-- A free ultrafilter in the embedded βℕ lies in the closure of its principal points. -/
theorem exists_not_weak : ∃ q : StoneCechRemainder, ¬ IsWeakPPoint q := by
  obtain ⟨p, -⟩ := exists_weak
  refine ⟨betaEmbedding p.val, fun h ↦ ?_⟩
  let D := range (pure : ℕ → Ultrafilter ℕ)
  apply h (betaEmbedding '' D) ((countable_range _).image _) ?_
  · exact image_closure_subset_closure_image continuous_betaEmbedding
      (mem_image_of_mem _ (denseRange_pure p.val))
  · rintro ⟨u, hu, heq⟩
    exact p.property (isClosedEmbedding_betaEmbedding.injective heq ▸ hu : p.val ∈ D)

end TopologyByExample.OpenProblems.Solutions.TbeOp2653

end

end _Consolidated_005

-- Source: TbeOp2831/ProductWeight.lean
section _Consolidated_006

/-!
# The product of `ℵ₁` circles has weight `ℵ₁`

The torus `𝕋^{ω₁}`, the product of `ℵ₁` copies of the circle group indexed by `OmegaOne`, is a
compact Hausdorff abelian topological group. This file computes its weight in the catalogue's
sense (`topWeight`, the least cardinality of a basis):

* it is at most `ℵ₁`, because the finite intersections of the cylinders `eval i ⁻¹' V`, with
  `i ∈ ω₁` and `V` in a countable basis of the circle, form a basis indexed by finite subsets of a
  set of size `ℵ₁` (`topWeight_le_aleph_one`);
* it is not second countable (indeed not first countable at the identity), because a countable
  family of neighbourhoods of the identity constrains only countably many coordinates
  (`not_secondCountableTopology`); hence its weight is at least `ℵ₁`.

These are standard facts, written out here by the agents; no source was read in writing this
file. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

/-- The product of `ℵ₁` circles, indexed by `OmegaOne`. -/
abbrev Torus : Type := OmegaOne → Circle

/-- `OmegaOne` has cardinality `ℵ₁`. -/
private theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  unfold OmegaOne
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The basic open sets: finite intersections of cylinders over a countable basis of the
circle. -/
def cylinderInter (s : Finset (OmegaOne × Set Circle)) : Set Torus :=
  ⋂ p ∈ s, (fun x : Torus => x p.1) ⁻¹' p.2

/-- The finite sets of (coordinate, basic open set) pairs that index the basis. -/
def basisIndex : Set (Finset (OmegaOne × Set Circle)) :=
  {s | ∀ p ∈ s, p.2 ∈ countableBasis Circle}

/-- The finite intersections of basic cylinders form a basis of the torus. -/
theorem isTopologicalBasis_cylinderInter :
    IsTopologicalBasis (cylinderInter '' basisIndex) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    refine isOpen_biInter_finset fun p hp => ?_
    exact (isOpen_of_mem_countableBasis (hs p hp)).preimage (continuous_apply p.1)
  · intro x U hxU hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isBasis_countableBasis Circle).exists_subset_of_mem_open hxU hU
    refine ⟨cylinderInter (F.image fun i => (i, V i)), ⟨_, ?_, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
      exact hV i hi
    · simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image]
      rintro p ⟨i, hi, rfl⟩
      exact hxS i hi
    · intro y hy
      apply hSU
      intro i hi
      simp only [cylinderInter, mem_iInter₂, mem_preimage, Finset.mem_image] at hy
      exact hy (i, V i) ⟨i, hi, rfl⟩

/-- There are at most `ℵ₁` indices of basic open sets. -/
theorem mk_basisIndex_le : #basisIndex ≤ aleph 1 := by
  classical
  have hcb : (countableBasis Circle).Countable := countable_countableBasis Circle
  let g : Finset (OmegaOne × countableBasis Circle) → Finset (OmegaOne × Set Circle) :=
    fun t => t.map (Function.Embedding.prodMap (Function.Embedding.refl _)
      (Function.Embedding.subtype _))
  have hsurj : basisIndex ⊆ range g := by
    intro s hs
    refine ⟨s.attach.image fun p => (p.val.1, ⟨p.val.2, hs p.val p.property⟩), ?_⟩
    ext q
    simp only [g, Finset.mem_map, Finset.mem_image, Finset.mem_attach, true_and,
      Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.exists]
    constructor
    · rintro ⟨i, v, ⟨p, hp⟩, rfl⟩
      simp only [Prod.mk.injEq] at hp
      obtain ⟨rfl, rfl⟩ := hp
      exact p.property
    · intro hq
      exact ⟨q.1, ⟨q.2, hs q hq⟩, ⟨⟨q, hq⟩, rfl⟩, rfl⟩
  have : Nonempty (countableBasis Circle) := by
    obtain ⟨t, ht, -⟩ := mem_sUnion.1
      ((isBasis_countableBasis Circle).sUnion_eq.symm ▸ mem_univ (1 : Circle))
    exact ⟨⟨t, ht⟩⟩
  calc #basisIndex ≤ #(range g) := Cardinal.mk_le_mk_of_subset hsurj
    _ ≤ #(Finset (OmegaOne × countableBasis Circle)) := Cardinal.mk_range_le
    _ = #(OmegaOne × countableBasis Circle) := Cardinal.mk_finset_of_infinite _
    _ ≤ aleph 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne]
      calc aleph 1 * #(countableBasis Circle) ≤ max (aleph 1) #(countableBasis Circle) :=
            Cardinal.mul_le_max_of_aleph0_le_left Cardinal.aleph0_lt_aleph_one.le
        _ ≤ aleph 1 := max_le le_rfl
            ((Cardinal.mk_le_aleph0_iff.2 hcb.to_subtype).trans Cardinal.aleph0_lt_aleph_one.le)

/-- The weight of the torus `𝕋^{ω₁}` is at most `ℵ₁`. -/
theorem topWeight_le_aleph_one : topWeight Torus ≤ aleph 1 := by
  unfold topWeight
  refine (csInf_le'
    (s := {κ : Cardinal.{0} | ∃ B : Set (Set Torus), IsTopologicalBasis B ∧ #B = κ})
    (a := #(cylinderInter '' basisIndex)) ?_).trans ?_
  · exact ⟨_, isTopologicalBasis_cylinderInter, rfl⟩
  · exact Cardinal.mk_image_le.trans mk_basisIndex_le

/-- The torus `𝕋^{ω₁}` is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Torus := by
  classical
  intro h
  obtain ⟨c, hc⟩ : ∃ c : Circle, c ≠ 1 := by
    refine ⟨Circle.exp Real.pi, fun h' => ?_⟩
    obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 h'
    have h2 : (1 : ℝ) = 2 * n := by
      have hpi : Real.pi ≠ 0 := Real.pi_pos.ne'
      have : Real.pi * (1 - 2 * n) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h hpi
      · linarith
    have : (1 : ℤ) = 2 * n := by exact_mod_cast h2
    omega
  obtain ⟨s, hs⟩ := (𝓝 (1 : Torus)).exists_antitone_basis
  have hbox : ∀ n, ∃ F : Finset OmegaOne, ∀ y : Torus, (∀ i ∈ F, y i = 1) → y ∈ s n := by
    intro n
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : OmegaOne =>
        isTopologicalBasis_opens (α := Circle)).mem_nhds_iff.1 (hs.mem n)
    refine ⟨F, fun y hy => hSU fun i hi => ?_⟩
    rw [hy i hi]
    exact hxS i hi
  choose F hF using hbox
  obtain ⟨i, hi⟩ : ∃ i : OmegaOne, i ∉ ⋃ n, (F n : Set OmegaOne) := by
    by_contra h'
    push Not at h'
    exact not_countable_univ
      (eq_univ_of_forall h' ▸ countable_iUnion fun n => (F n).countable_toSet)
  have hnhd : (fun x : Torus => x i) ⁻¹' {c}ᶜ ∈ 𝓝 (1 : Torus) :=
    (isOpen_compl_singleton.preimage (continuous_apply i)).mem_nhds (by simpa using hc.symm)
  obtain ⟨n, -, hn⟩ := hs.toHasBasis.mem_iff.1 hnhd
  have hy : Function.update (1 : Torus) i c ∈ s n := hF n _ fun j hj => by
    have hji : j ≠ i := fun h => hi (mem_iUnion.2 ⟨n, h ▸ hj⟩)
    simp only [Function.update_of_ne hji, Pi.one_apply]
  simpa only [preimage_compl, mem_compl_iff, mem_preimage, Function.update_self, mem_singleton_iff,
      not_true_eq_false] using hn hy

/-- The torus `𝕋^{ω₁}` is not second countable. -/
theorem not_secondCountableTopology : ¬ SecondCountableTopology Torus := fun _ =>
  not_firstCountableTopology inferInstance

/-- The weight of the torus `𝕋^{ω₁}` is exactly `ℵ₁`. -/
theorem topWeight_eq_aleph_one : topWeight Torus = aleph 1 :=
  le_antisymm topWeight_le_aleph_one
    (not_lt.1 fun h => not_secondCountableTopology (CompactAbelian.topWeight_lt_aleph_one_iff.1 h))

end TopologyByExample.OpenProblems.Solutions.TbeOp2831

end

end _Consolidated_006
