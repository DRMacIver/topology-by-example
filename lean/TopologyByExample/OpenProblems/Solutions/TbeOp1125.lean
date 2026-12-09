/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-1125: Regular Lindelöf `P`-space paratopological groups are topological groups

We prove `ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup` (Open Problem 4.4.4 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 2008, p. 254,
paratopological case): every regular `T₁` paratopological group that is a Lindelöf `P`-space is a
topological group.

In fact, `T₁`, Lindelöf, and the `P`-space property suffice: given an open neighborhood `U` of `1`,
for each `x ∈ Uᶜ` continuity of multiplication at `(x, 1)` gives open neighborhoods `Wₓ ∋ x` and
`Vₓ ∋ 1` with `1 ∉ Wₓ · Vₓ`. Covering the closed Lindelöf set `Uᶜ` by countably many `Wₓₙ` and
taking the open `G_δ` neighborhood `V = ⋂ₙ Vₓₙ` of `1` yields `V⁻¹ ⊆ U`, so inversion is continuous
at `1` and hence everywhere.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1125

open TopologyByExample.OpenProblems
open Set Filter Topology

/-- In any `T₁` Lindelöf `P`-space paratopological group, inversion is continuous at `1`: every
open neighborhood `U` of `1` contains `V⁻¹` for some open neighborhood `V` of `1`. -/
lemma exists_open_nhds_one_inv_subset {G : Type*} [Group G] [TopologicalSpace G]
    (hpara : IsParatopologicalGroup G) [T1Space G] [LindelofSpace G] (hP : IsPSpace G)
    {U : Set G} (hUo : IsOpen U) (h1U : (1 : G) ∈ U) :
    ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ ∀ v ∈ V, v⁻¹ ∈ U := by
  by_cases hUuniv : Uᶜ = ∅
  · refine ⟨univ, isOpen_univ, trivial, fun v _ ↦ ?_⟩
    by_contra hv
    have : v⁻¹ ∈ Uᶜ := hv
    rw [hUuniv] at this
    exact this
  · have hCclosed : IsClosed Uᶜ := hUo.isClosed_compl
    have hClind : IsLindelof Uᶜ := hCclosed.isLindelof
    have hsep : ∀ x : ↥(Uᶜ), ∃ W V : Set G,
        IsOpen W ∧ x.val ∈ W ∧ IsOpen V ∧ (1 : G) ∈ V ∧ ∀ a ∈ W, ∀ b ∈ V, a * b ≠ 1 := by
      intro x
      have hxne : x.val ≠ 1 := fun h ↦ x.property (h ▸ h1U)
      have hopen : IsOpen ((fun p : G × G ↦ p.1 * p.2) ⁻¹' ({1} : Set G)ᶜ) :=
        isClosed_singleton.isOpen_compl.preimage hpara
      have hmem : (x.val, (1 : G)) ∈ (fun p : G × G ↦ p.1 * p.2) ⁻¹' ({1} : Set G)ᶜ := by
        simpa using hxne
      obtain ⟨W, V, hWo, hVo, hxW, h1V, hWV⟩ := isOpen_prod_iff.mp hopen x.val 1 hmem
      refine ⟨W, V, hWo, hxW, hVo, h1V, fun a ha b hb hab ↦ ?_⟩
      have : (a, b) ∈ W ×ˢ V := ⟨ha, hb⟩
      exact hWV this hab
    choose W V hWo hxW hVo h1V hWV using hsep
    have hcov : Uᶜ ⊆ ⋃ x : ↥(Uᶜ), W x := fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hxW ⟨y, hy⟩⟩
    obtain ⟨t, htcount, htcov⟩ := hClind.elim_countable_subcover W hWo hcov
    have htne : t.Nonempty := by
      obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp hUuniv
      have hmem := htcov hy
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨x, hxt, _⟩ := hmem
      exact ⟨x, hxt⟩
    obtain ⟨f, hf⟩ := htcount.exists_eq_range htne
    refine ⟨⋂ n : ℕ, V (f n), hP (fun n ↦ V (f n)) (fun n ↦ hVo (f n)),
      mem_iInter.mpr (fun n ↦ h1V (f n)), fun v hv ↦ ?_⟩
    by_contra hvinv
    have hmem := htcov hvinv
    rw [hf] at hmem
    simp only [mem_iUnion, mem_range, exists_prop, exists_exists_eq_and] at hmem
    obtain ⟨n, hWn⟩ := hmem
    have hVn : v ∈ V (f n) := mem_iInter.mp hv n
    exact hWV (f n) v⁻¹ hWn v hVn (inv_mul_cancel v)

/-- **TBE-OP-1125** holds: every regular `T₁` paratopological group that is a Lindelöf `P`-space is
a topological group. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup := by
  intro G _ _ hpara _ hT1 hLind hP
  have hmul : ContinuousMul G := ⟨hpara⟩
  refine { toContinuousMul := hmul, continuous_inv := continuous_iff_continuousAt.mpr fun g ↦ ?_ }
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hginv
  let U' : Set G := (fun y : G ↦ g⁻¹ * y) ⁻¹' U
  have hU'o : IsOpen U' := hUo.preimage (continuous_const_mul g⁻¹)
  have h1U' : (1 : G) ∈ U' := by
    change g⁻¹ * 1 ∈ U
    simpa using hginv
  obtain ⟨V, hVo, h1V, hVinv⟩ := exists_open_nhds_one_inv_subset hpara hP hU'o h1U'
  let N : Set G := (fun x : G ↦ x * g⁻¹) ⁻¹' V
  have hNo : IsOpen N := hVo.preimage (continuous_mul_const g⁻¹)
  have hgN : g ∈ N := by
    change g * g⁻¹ ∈ V
    simpa using h1V
  refine Filter.mem_of_superset (hNo.mem_nhds hgN) fun x hx ↦ ?_
  have hinv : (x * g⁻¹)⁻¹ ∈ U' := hVinv (x * g⁻¹) hx
  change g⁻¹ * (x * g⁻¹)⁻¹ ∈ U at hinv
  have heq : g⁻¹ * (x * g⁻¹)⁻¹ = x⁻¹ := by group
  rwa [heq] at hinv

end TopologyByExample.OpenProblems.Solutions.TbeOp1125
