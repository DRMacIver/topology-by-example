/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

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
    simpa [mul_assoc] using this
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
    · simpa using this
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
