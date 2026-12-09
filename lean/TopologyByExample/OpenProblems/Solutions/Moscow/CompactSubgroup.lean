/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Compact subgroups of countable character in paratopological groups

This file is a step towards the statement that a Tychonoff paratopological group containing a
nonempty compact set of countable character is a Moscow space (Open Problem 6.4.8 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*). The problem was
recorded as resolved by L.-H. Xie and H.-C. Zhang (Topology Appl. 231 (2017), Corollary 4.9);
that paper was not obtained. The argument below is the agents' own, simplifying an unverified
outline written by OpenAI Codex; the Ellis-type facts about compact subsemigroups are standard.
Nothing here is claimed as new.

## Main results

* `inv_mem_of_isCompact_subsemigroup`: a compact subsemigroup of a Hausdorff paratopological
  group is closed under inverses (an idempotent in the closure of the powers of `x` must be `1`).
* `continuousOn_inv_of_isCompact_subsemigroup`: inversion is continuous on such a set (its graph
  is closed and the set is compact).
* `exists_compact_subgroup_nhds_basis`: in a regular Hausdorff paratopological group, if a
  nonempty compact set `C` has a countable base of open neighbourhoods, then there is a compact
  subgroup `H`, a topological group in the subspace topology, which also has a countable base of
  open neighbourhoods.

## Proof of the last statement

Translate so that `1 ∈ C`. Choose open neighbourhoods `Uₙ` of `1` with `closure U₀ ⊆ O₀`,
`closure Uₙ₊₁ ⊆ Uₙ ∩ Oₙ₊₁` and `Uₙ₊₁ Uₙ₊₁ ⊆ Uₙ`. Then `H = ⋂ Uₙ` is closed, contained in `C`
(since `⋂ Oₙ = C`), contains `1` and is a subsemigroup, hence a compact subgroup. If an open
`W ⊇ H` contained no `Uₙ`, the closed sets `Wᶜ ∩ closure Uₙ ∩ C` would all be nonempty (using
the base `Oₙ` of `C`), and by compactness they would have a common point, which lies in `H`
but not in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Moscow

open TopologyByExample.OpenProblems

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A compact subsemigroup of a Hausdorff paratopological group is closed under inverses. -/
theorem inv_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) {x : G} (hx : x ∈ K) :
    x⁻¹ ∈ K := by
  have : ContinuousMul G := ⟨hG⟩
  have hpow : ∀ n : ℕ, x ^ (n + 1) ∈ K := by
    intro n
    induction n with
    | zero => simpa using hx
    | succ n ih => rw [pow_succ]; exact hmul _ ih _ hx
  set S : Set G := range (fun n : ℕ => x ^ (n + 2)) with hS
  have hSK : closure S ⊆ K := by
    refine closure_minimal ?_ hK.isClosed
    rintro _ ⟨n, rfl⟩
    exact hpow (n + 1)
  have hsemi : ∀ a ∈ closure S, ∀ b ∈ closure S, a * b ∈ closure S := by
    intro a ha b hb
    refine map_mem_closure₂ (f := fun a b : G => a * b) continuous_mul ha hb ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨m + n + 2, by rw [← pow_add]; ring_nf⟩
  obtain ⟨m, hm, hmm⟩ := exists_idempotent_in_compact_subsemigroup
    (fun r => continuous_mul_const r) (closure S)
    ⟨x ^ 2, subset_closure ⟨0, rfl⟩⟩ (hK.of_isClosed_subset isClosed_closure hSK) hsemi
  have hm1 : m = 1 := mul_left_cancel (hmm.trans (mul_one m).symm)
  subst hm1
  have : x⁻¹ * 1 ∈ closure K :=
    map_mem_closure (continuous_const.mul continuous_id) hm (by
      rintro _ ⟨n, rfl⟩
      have : x⁻¹ * x ^ (n + 2) = x ^ (n + 1) := by
        rw [pow_succ' x (n + 1), inv_mul_cancel_left]
      simpa [this] using hpow n)
  simpa [hK.isClosed.closure_eq] using this

/-- A nonempty compact subsemigroup of a Hausdorff paratopological group contains `1`. -/
theorem one_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) (hne : K.Nonempty) :
    (1 : G) ∈ K := by
  obtain ⟨x, hx⟩ := hne
  simpa using hmul x hx _ (inv_mem_of_isCompact_subsemigroup hG hK hmul hx)

/-- Inversion is continuous on a compact subsemigroup of a Hausdorff paratopological group. -/
theorem continuousOn_inv_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) :
    ContinuousOn (fun x : G => x⁻¹) K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let g : K → K := fun x => ⟨(x : G)⁻¹, inv_mem_of_isCompact_subsemigroup hG hK hmul x.property⟩
  have hgraph : g.graph = {p : K × K | (p.2 : G) * p.1 = 1} := by
    ext p
    simp only [Function.graph, Set.mem_ofPred_eq, g]
    rw [← eq_inv_iff_mul_eq_one, Subtype.ext_iff, eq_comm]
  have hg : Continuous g := by
    apply continuous_of_isClosed_graph
    rw [hgraph]
    exact isClosed_eq (hG.comp ((continuous_subtypeVal.comp continuous_snd).prodMk
      (continuous_subtypeVal.comp continuous_fst))) continuous_const
  exact continuousOn_iff_continuous_domRestrict.2 (continuous_subtypeVal.comp hg)

/-- In a regular paratopological group, every neighbourhood `V` of `1` contains the closure of
an open neighbourhood `U` of `1` with `U U ⊆ V`. -/
theorem exists_open_one_closure_mul_subset [RegularSpace G] (hG : IsParatopologicalGroup G)
    {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ closure U ⊆ V ∧ ∀ a ∈ U, ∀ b ∈ U, a * b ∈ V := by
  have hc : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 ((1 : G), (1 : G))) (𝓝 1) := by
    simpa using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hc hV)
  obtain ⟨t, ht, htc, htsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (inter_mem hv hV))
  refine ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht, ?_, ?_⟩
  · exact (closure_minimal interior_subset htc).trans (fun y hy => (htsub hy).2.2)
  · intro a ha b hb
    exact huv (mk_mem_prod (htsub (interior_subset ha)).1 (htsub (interior_subset hb)).2.1)

/-- The recursive choice of neighbourhoods of `1` used in `exists_compact_subgroup_nhds_basis`. -/
theorem exists_nhds_one_seq [RegularSpace G] (hG : IsParatopologicalGroup G)
    {O : ℕ → Set G} (hO : ∀ n, O n ∈ 𝓝 (1 : G)) :
    ∃ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) ∧ closure (U 0) ⊆ O 0 ∧
      ∀ n, closure (U (n + 1)) ⊆ U n ∩ O (n + 1) ∧
        ∀ a ∈ U (n + 1), ∀ b ∈ U (n + 1), a * b ∈ U n := by
  choose! f hf using fun V : Set G => fun hV : V ∈ 𝓝 (1 : G) =>
    exists_open_one_closure_mul_subset hG hV
  let U : ℕ → Set G := fun n => Nat.rec (f (O 0)) (fun n V => f (V ∩ O (n + 1))) n
  have hU0 : U 0 = f (O 0) := rfl
  have hUs : ∀ n, U (n + 1) = f (U n ∩ O (n + 1)) := fun _ => rfl
  have hopen : ∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n := by
    intro n
    induction n with
    | zero => exact ⟨(hf _ (hO 0)).1, (hf _ (hO 0)).2.1⟩
    | succ n ih =>
      have h := hf _ (inter_mem (ih.1.mem_nhds ih.2) (hO (n + 1)))
      rw [hUs]
      exact ⟨h.1, h.2.1⟩
  refine ⟨U, hopen, hU0 ▸ (hf _ (hO 0)).2.2.1, fun n => ?_⟩
  have h := hf _ (inter_mem ((hopen n).1.mem_nhds (hopen n).2) (hO (n + 1)))
  rw [hUs]
  exact ⟨h.2.2.1, fun a ha b hb => (h.2.2.2 a ha b hb).1⟩

/-- `exists_compact_subgroup_nhds_basis` in the case `1 ∈ C`. -/
theorem exists_compact_subgroup_nhds_basis_of_one_mem [T3Space G]
    (hG : IsParatopologicalGroup G) {C : Set G} {O : ℕ → Set G} (hC : IsCompact C)
    (h1 : (1 : G) ∈ C) (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n)
    (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  obtain ⟨U, hU, hU0, hUs⟩ :=
    exists_nhds_one_seq hG (fun n => (hO n).1.mem_nhds ((hO n).2 h1))
  have hUO : ∀ n, U n ⊆ O n := by
    intro n
    cases n with
    | zero => exact subset_closure.trans hU0
    | succ n => exact subset_closure.trans ((hUs n).1.trans inter_subset_right)
  have hsucc : ∀ n, U (n + 1) ⊆ U n :=
    fun n => subset_closure.trans ((hUs n).1.trans inter_subset_left)
  have hanti : Antitone U := antitone_nat_of_succ_le hsucc
  set K : Set G := ⋂ n, U n with hKdef
  have hKcl : IsClosed K := by
    refine isClosed_of_closure_subset fun y hy => mem_iInter.2 fun n => ?_
    exact (hUs n).1 (closure_mono (iInter_subset U (n + 1)) hy) |>.1
  have hKC : K ⊆ C := by
    intro y hy
    by_contra hyC
    obtain ⟨n, hn⟩ := hbase {y}ᶜ isOpen_compl_singleton
      (fun z hz hzy => hyC (hzy ▸ hz))
    exact hn (hUO n (mem_iInter.1 hy n)) rfl
  have hKc : IsCompact K := hC.of_isClosed_subset hKcl hKC
  have hK1 : (1 : G) ∈ K := mem_iInter.2 fun n => (hU n).2
  have hKmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K := fun x hx y hy =>
    mem_iInter.2 fun n => (hUs n).2 x (mem_iInter.1 hx _) y (mem_iInter.1 hy _)
  let H : Subgroup G :=
    { carrier := K
      mul_mem' := fun hx hy => hKmul _ hx _ hy
      one_mem' := hK1
      inv_mem' := fun hx => inv_mem_of_isCompact_subsemigroup hG hKc hKmul hx }
  have hinv := continuousOn_inv_of_isCompact_subsemigroup hG hKc hKmul
  refine ⟨H, U, hKc, ?_, fun n => ⟨(hU n).1, iInter_subset U n⟩, ?_⟩
  · exact
      { continuous_mul := (hG.comp (continuous_subtypeVal.prodMap
          continuous_subtypeVal)).subtype_mk _
        continuous_inv := (hinv.comp_continuous continuous_subtypeVal
          (fun x => x.property)).subtype_mk _ }
  · intro W hW hKW
    by_contra hno
    push Not at hno
    let D : ℕ → Set G := fun n => Wᶜ ∩ closure (U n) ∩ C
    have hDcl : ∀ n, IsClosed (D n) :=
      fun n => (hW.isClosed_compl.inter isClosed_closure).inter hC.isClosed
    have hDne : ∀ n, (D n).Nonempty := by
      intro n
      by_contra hDn
      rw [not_nonempty_iff_eq_empty] at hDn
      have hCsub : C ⊆ (Wᶜ ∩ closure (U n))ᶜ := fun z hz hz' =>
        (eq_empty_iff_forall_notMem.1 hDn) z ⟨hz', hz⟩
      obtain ⟨m, hm⟩ := hbase _
        (hW.isClosed_compl.inter isClosed_closure).isOpen_compl hCsub
      obtain ⟨x, hxU, hxW⟩ := not_subset.1 (hno (max m n))
      exact hm (hUO m (hanti (le_max_left m n) hxU))
        ⟨hxW, subset_closure (hanti (le_max_right m n) hxU)⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed D
      (fun n => inter_subset_inter_left _ (inter_subset_inter_right _
        (closure_mono (hsucc n))))
      hDne (hC.of_isClosed_subset (hDcl 0) inter_subset_right) hDcl
    · have hxK : x ∈ K := mem_iInter.2 fun n =>
        ((hUs n).1 (mem_iInter.1 hx (n + 1)).1.2).1
      exact (mem_iInter.1 hx 0).1.1 (hKW hxK)

/-- In a regular Hausdorff paratopological group, a nonempty compact set with a countable base
of open neighbourhoods yields a compact subgroup, which is a topological group in the subspace
topology and has a countable base of open neighbourhoods. -/
theorem exists_compact_subgroup_nhds_basis [T3Space G] (hG : IsParatopologicalGroup G)
    {C : Set G} {O : ℕ → Set G} (hC : IsCompact C) (hne : C.Nonempty)
    (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n) (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  have : ContinuousMul G := ⟨hG⟩
  obtain ⟨c, hc⟩ := hne
  let e : G ≃ₜ G := Homeomorph.mulLeft c
  refine exists_compact_subgroup_nhds_basis_of_one_mem hG (C := e ⁻¹' C)
    (O := fun n => e ⁻¹' O n) (e.isCompact_preimage.2 hC) (by simpa [e] using hc)
    (fun n => ⟨(hO n).1.preimage e.continuous, preimage_mono (hO n).2⟩) ?_
  intro W hW hCW
  obtain ⟨n, hn⟩ := hbase (e '' W) (e.isOpenMap W hW) (fun y hy =>
    ⟨e.symm y, hCW (by simpa using hy), e.apply_symm_apply y⟩)
  exact ⟨n, (preimage_mono hn).trans (preimage_image_eq W e.injective).subset⟩

end TopologyByExample.OpenProblems.Solutions.Moscow
