/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-1931: a `σ`-compact group of uncountable `δ`-tightness

We disprove `ArhangelskiiTkachenkoGroups1.At532SigmaCompactGroupDeltaTight` (Open Problem 5.3.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, `σ`-compact case):
a `σ`-compact Hausdorff topological group need not have countable `δ`-tightness. The same group is
a Lindelöf `Σ`-space, which disproves the Lindelöf `Σ` case as well (`TbeOp2350`).

The `δ`-tightness used is the book's (p. 48): `t_δ(X) ≤ ℵ₀` when every point in the closure of a
union of `G_δ`-sets lies in the closure of a countable subset of that union. The printed wording of
the problem and of this definition was checked against the book. For the question as printed the
answer is elementary.

## The example

Let `C2` be the two-element discrete group and `G` the subgroup of `C2 ^ ℝ` (product topology) of
the functions that are constant off a finite set (`G`).

* `G` is `σ`-compact: it is the union of the closed, hence compact, sets `K n` of functions taking
  one value off at most `n` coordinates.
* For `m : ℕ` let `D m` be the set of `x ∈ G` with `x k = gen` for every natural number `k ≥ m`;
  it is a `G_δ`-set. The identity lies in the closure of `⋃ D m`.
* An element of some `D m` differs from `gen` only on a finite set. So the coordinates where some
  element of a countable `M ⊆ ⋃ D m` differs from `gen` form a countable set, and for a real `j`
  outside it the neighbourhood `{x | x j = 1}` of the identity misses `M`.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. No published source recording this answer was found; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1931

open Set Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- The two-element group, with the discrete topology. -/
def C2 : Type := Multiplicative (ZMod 2)

instance : CommGroup C2 := inferInstanceAs (CommGroup (Multiplicative (ZMod 2)))

instance : DecidableEq C2 := inferInstanceAs (DecidableEq (Multiplicative (ZMod 2)))

instance : Finite C2 := inferInstanceAs (Finite (Multiplicative (ZMod 2)))

instance : TopologicalSpace C2 := ⊥

instance : DiscreteTopology C2 := ⟨rfl⟩

/-- The generator of `C2`. -/
def gen : C2 := Multiplicative.ofAdd (1 : ZMod 2)

theorem gen_ne_one : gen ≠ 1 := by decide

/-- The subgroup of `C2 ^ ℝ` of the functions that are constant off a finite set. -/
def G : Subgroup (ℝ → C2) where
  carrier := {x | ∃ c, {i | x i ≠ c}.Finite}
  mul_mem' := by
    rintro x y ⟨c, hc⟩ ⟨d, hd⟩
    refine ⟨c * d, (hc.union hd).subset fun i hi ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hi (by simp [h.1, h.2])
  one_mem' := ⟨1, by simp⟩
  inv_mem' := by
    rintro x ⟨c, hc⟩
    exact ⟨c⁻¹, hc.subset fun i hi ↦ by simpa using hi⟩

/-- `K n`: the functions in `C2 ^ ℝ` that take a single value off at most `n` coordinates. -/
def K (n : ℕ) : Set (ℝ → C2) :=
  {x | ∃ c, ∀ s : Finset ℝ, s.card = n + 1 → ∃ i ∈ s, x i = c}

theorem isClosed_K (n : ℕ) : IsClosed (K n) := by
  have : K n = ⋃ c, ⋂ s : Finset ℝ, ⋂ (_ : s.card = n + 1), ⋃ i ∈ s, {x | x i = c} := by
    ext x
    simp [K]
  rw [this]
  exact isClosed_iUnion_of_finite fun c ↦ isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
    isClosed_biUnion_finset fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const

theorem K_subset (n : ℕ) : K n ⊆ G := by
  rintro x ⟨c, hx⟩
  refine ⟨c, ?_⟩
  by_contra hinf
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
  obtain ⟨i, hi, hxi⟩ := hx s hcard
  exact hs hi hxi

theorem exists_mem_K {x : ℝ → C2} (hx : x ∈ G) : ∃ n, x ∈ K n := by
  obtain ⟨c, hc⟩ := hx
  refine ⟨hc.toFinset.card, c, fun s hs ↦ ?_⟩
  by_contra! h
  have hsub : s ⊆ hc.toFinset := fun i hi ↦ by simpa using h i hi
  have := Finset.card_le_card hsub
  omega

instance : SigmaCompactSpace G := by
  refine SigmaCompactSpace.of_countable (range fun n ↦ ((↑) : G → ℝ → C2) ⁻¹' K n)
    (countable_range _) ?_ ?_
  · rintro _ ⟨n, rfl⟩
    change IsCompact (((↑) : G → ℝ → C2) ⁻¹' K n)
    rw [Subtype.isCompact_iff,
      image_preimage_eq_of_subset fun x hx ↦ ⟨⟨x, K_subset n hx⟩, rfl⟩]
    exact (isClosed_K n).isCompact
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, h⟩ := exists_mem_K x.property
    exact mem_sUnion.2 ⟨_, ⟨n, rfl⟩, h⟩

/-- `G` is a Lindelöf `Σ`-space: the continuous image of the closed subset
`{(x, n) | x ∈ K n}` of the compact space `C2 ^ ℝ` times `ℕ`. -/
theorem isLindelofSigmaSpace_G : IsLindelofSigmaSpace G := by
  have hF : IsClosed {p : (ℝ → C2) × ℕ | p.1 ∈ K p.2} := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    refine ⟨(K p.2)ᶜ ×ˢ {p.2}, ?_, (isClosed_K _).isOpen_compl.prod (isOpen_discrete _), hp, rfl⟩
    rintro q ⟨hq1, hq2⟩
    rw [mem_singleton_iff] at hq2
    change q.1 ∉ K q.2
    rw [hq2]
    exact hq1
  refine ⟨inferInstance, ℝ → C2, ℕ, inferInstance, inferInstance, _,
    fun p ↦ ⟨p.val.1, K_subset _ p.property⟩, inferInstance, inferInstance, inferInstance,
    inferInstance, hF, (continuous_fst.comp continuous_subtypeVal).subtype_mk _, fun x ↦ ?_⟩
  obtain ⟨n, h⟩ := exists_mem_K x.property
  exact ⟨⟨(x.val, n), h⟩, rfl⟩

/-- `D m`: the elements of `G` equal to `gen` at every natural number `k ≥ m`. -/
def D (m : ℕ) : Set G := ⋂ k : ℕ, {x | x.val ((m + k : ℕ) : ℝ) = gen}

theorem isGδ_D (m : ℕ) : IsGδ (D m) :=
  IsGδ.iInter_of_isOpen fun k ↦
    show IsOpen ((fun x : G ↦ x.val ((m + k : ℕ) : ℝ)) ⁻¹' {gen}) from
      (isOpen_discrete {gen}).preimage ((continuous_apply _).comp continuous_subtypeVal)

theorem one_mem_closure : (1 : G) ∈ closure (⋃₀ range D) := by
  rw [mem_closure_iff]
  intro U hU h1
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.1 hV _ h1
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ k : ℕ, m ≤ k → (k : ℝ) ∉ s := by
    obtain ⟨B, hB⟩ := (Set.Finite.preimage Nat.cast_injective.injOn s.finite_toSet).bddAbove
    exact ⟨B + 1, fun k hk hks ↦ by have := hB hks; omega⟩
  let y : ℝ → C2 := fun i ↦ if i ∈ s then 1 else gen
  have hyG : y ∈ G := ⟨gen, s.finite_toSet.subset fun i hi ↦ by
    by_contra h
    have h' : i ∉ s := h
    exact hi (by simp only [y, h', ↓reduceIte])⟩
  refine ⟨⟨y, hyG⟩, hsub fun i hi ↦ ?_, mem_sUnion.2 ⟨D m, mem_range_self m, ?_⟩⟩
  · change y i ∈ u i
    have hi' : i ∈ s := hi
    simp only [y, hi', ↓reduceIte]
    exact (hu i hi).2
  · refine mem_iInter.2 fun k ↦ ?_
    have hk := hm _ (Nat.le_add_right m k)
    change y ((m + k : ℕ) : ℝ) = gen
    simp only [y, hk, ↓reduceIte]

/-- `G` does not have countable `δ`-tightness. -/
theorem not_isDeltaTight : ¬ IsDeltaTight G := by
  intro h
  obtain ⟨M, hMsub, hMc, hM1⟩ :=
    h (range D) 1 (by rintro _ ⟨m, rfl⟩; exact isGδ_D m) one_mem_closure
  have hfin : ∀ x ∈ M, {i | x.val i ≠ gen}.Finite := by
    intro x hx
    obtain ⟨_, ⟨m, rfl⟩, hxm⟩ := mem_sUnion.1 (hMsub hx)
    obtain ⟨c, hc⟩ := x.property
    have hcg : c = gen := by
      by_contra hne
      refine (infinite_of_injective_forall_mem (f := fun k : ℕ ↦ ((m + k : ℕ) : ℝ)) ?_ ?_) hc
      · intro a b hab
        simpa using hab
      · intro k
        change x.val _ ≠ c
        rw [mem_iInter.1 hxm k]
        exact Ne.symm hne
    rwa [← hcg]
  have hS : (⋃ x ∈ M, {i | x.val i ≠ gen}).Countable :=
    hMc.biUnion fun x hx ↦ (hfin x hx).countable
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ x ∈ M, {i | x.val i ≠ gen} := by
    by_contra! hall
    exact Cardinal.not_countable_real (hS.mono fun j _ ↦ hall j)
  obtain ⟨x, hxW, hxM⟩ := mem_closure_iff.1 hM1 {x : G | x.val j = 1}
    ((isOpen_discrete {1}).preimage ((continuous_apply j).comp continuous_subtypeVal))
    (show (1 : G).val j = 1 from rfl)
  have hxj : x.val j = gen := by
    by_contra hne
    exact hj (mem_biUnion hxM hne)
  exact gen_ne_one (hxj.symm.trans hxW)

/-- A `σ`-compact Hausdorff topological group need not have countable `δ`-tightness. -/
theorem disproved : ¬ At532SigmaCompactGroupDeltaTight := fun h ↦
  not_isDeltaTight (h G inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1931
