/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AvoidTopology.Basic

/-!
# The bounded subgroup of `ℤ^I` with the coordinate-avoidance topology

Let `H_I` be the subgroup of bounded functions in `Avoid I` (the group `ℤ^I` with the
coordinate-avoidance topology of
`TopologyByExample.OpenProblems.Solutions.AvoidTopology.Basic`). We prove:

* `Avoid.dense_bounded`: `H_I` is dense. A basic open set fixes `p` on a finite set `F` and
  avoids finitely many functions `f₁, …, f_k`, each avoided by `p`; the function equal to `p`
  on `F` and, off `F`, to a value in `{0, …, k}` other than every `f_j(i)` is bounded and lies
  in the basic set.
* `Avoid.isLeftKappaNarrow_bounded`: `H_I` is left `ω`-narrow for every `I`. Given a basic
  neighbourhood of `1` as above, for `n ∈ ℕ` and `u : F → ℤ` let `b` be `u` on `F` and, off `F`,
  a value in `{0, …, k(2n+1)}` outside `{s - f_j(i) : |s| ≤ n}`. Then `x - b` lies in the
  neighbourhood whenever `|x| ≤ n` and `x = u` on `F`, and there are countably many `b`.
* `Avoid.topPseudocharacter_bounded_le`: `ψ(H_I) ≤ ω`, since `{x}` is the intersection of the
  open sets `B(x + k)` over the constants `k ≠ 0`.
* `Avoid.two_pow_le_mk_bounded`: `#H_I ≥ 2^#I`, by indicator functions; for `I = Set ℕ` this
  exceeds `2^ℵ₀` (`Avoid.two_pow_aleph0_lt_mk_bounded`).
* `isQuasitopologicalGroup_subgroup`: a subgroup of a quasitopological group, with the subspace
  topology, is a quasitopological group.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AvoidTopology

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A subgroup of a quasitopological group, with the subspace topology, is a quasitopological
group. -/
theorem isQuasitopologicalGroup_subgroup {G : Type*} [Group G] [TopologicalSpace G]
    (h : IsQuasitopologicalGroup G) (H : Subgroup G) : IsQuasitopologicalGroup H :=
  ⟨⟨fun g => ((h.1.1 g).comp continuous_subtypeVal).subtype_mk fun x =>
        H.mul_mem g.property x.property,
      fun g => ((h.1.2 g).comp continuous_subtypeVal).subtype_mk fun x =>
        H.mul_mem x.property g.property⟩,
    (h.2.comp continuous_subtypeVal).subtype_mk fun x => H.inv_mem x.property⟩

/-- Every finite set of integers misses some `t` with `0 ≤ t ≤` its cardinality. -/
theorem exists_nonneg_notMem (T : Finset ℤ) : ∃ t : ℤ, 0 ≤ t ∧ t ≤ T.card ∧ t ∉ T := by
  obtain ⟨e, he, heT⟩ :=
    Finset.exists_mem_notMem_of_card_lt_card (s := T) (t := Finset.Icc (0 : ℤ) T.card)
      (by simp)
  exact ⟨e, (Finset.mem_Icc.1 he).1, (Finset.mem_Icc.1 he).2, heT⟩

namespace Avoid

variable {I : Type}

/-- The subgroup of bounded functions in `Avoid I`. -/
def bounded (I : Type) : Subgroup (Avoid I) where
  carrier := {x | ∃ n : ℕ, ∀ i, |x i| ≤ n}
  mul_mem' := by
    rintro x y ⟨m, hm⟩ ⟨n, hn⟩
    refine ⟨m + n, fun i => ?_⟩
    simp only [mul_apply, Nat.cast_add]
    exact (abs_add_le _ _).trans (add_le_add (hm i) (hn i))
  one_mem' := ⟨0, by simp⟩
  inv_mem' := by
    rintro x ⟨n, hn⟩
    exact ⟨n, fun i => by simpa using hn i⟩

/-- The bounded functions are dense in `Avoid I`. -/
theorem dense_bounded : Dense (bounded I : Set (Avoid I)) := by
  classical
  refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ => ?_
  obtain ⟨F, S, hpS, hFS⟩ := exists_basic (hU.mem_nhds hp)
  choose t ht0 htc htT using fun i => exists_nonneg_notMem (S.image fun f => f i)
  let b : Avoid I := mk fun i => if i ∈ F then p i else t i
  refine ⟨b, hFS b (fun i hi => by simp [b, hi]) (fun f hf i => ?_), ?_⟩
  · by_cases hi : i ∈ F
    · simpa [b, hi] using hpS f hf i
    · simp only [b, mk_apply, hi, ↓reduceIte]
      exact fun h => htT i (Finset.mem_image.2 ⟨f, hf, h.symm⟩)
  · refine ⟨F.sup (fun i => (p i).natAbs) + S.card, fun i => ?_⟩
    by_cases hi : i ∈ F
    · have h₁ : (p i).natAbs ≤ F.sup (fun i => (p i).natAbs) :=
        Finset.le_sup (f := fun i => (p i).natAbs) hi
      simp only [b, mk_apply, hi, ↓reduceIte, Nat.cast_add, Int.abs_eq_natAbs]
      omega
    · have h₁ := (Finset.card_image_le (s := S) (f := fun f => f i))
      have h₂ := htc i
      have h₃ := ht0 i
      simp only [b, mk_apply, hi, ↓reduceIte, Nat.cast_add, abs_of_nonneg h₃]
      omega

/-- The subgroup of bounded functions in `Avoid I` is left `ω`-narrow. -/
theorem isLeftKappaNarrow_bounded : IsLeftKappaNarrow (bounded I) ℵ₀ := by
  classical
  intro U hU h1
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, S, hS, hFS⟩ := exists_basic (hV.mem_nhds h1)
  choose t ht0 htc htT using fun (n : ℕ) (i : I) =>
    exists_nonneg_notMem ((Finset.Icc (-(n : ℤ)) n ×ˢ S).image fun q => q.1 - q.2 i)
  let b : ℕ × (F → ℤ) → Avoid I := fun q =>
    mk fun i => if h : i ∈ F then q.2 ⟨i, h⟩ else t q.1 i
  refine ⟨Subtype.val ⁻¹' range b,
    ((countable_range b).preimage Subtype.val_injective).le_aleph0, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨n, hn⟩ := x.property
  let u : F → ℤ := fun j => x.val j
  have hb : b (n, u) ∈ bounded I := by
    refine ⟨n + (2 * n + 1) * S.card, fun i => ?_⟩
    by_cases hi : i ∈ F
    · simp only [b, u, mk_apply, hi, ↓reduceDIte]
      exact (hn i).trans (by push_cast; nlinarith)
    · have h₁ := Finset.card_image_le (s := Finset.Icc (-(n : ℤ)) n ×ˢ S)
        (f := fun q => q.1 - q.2 i)
      have h₂ := htc n i
      have h₃ := ht0 n i
      simp only [b, mk_apply, hi, ↓reduceDIte, abs_of_nonneg h₃]
      rw [Finset.card_product, Int.card_Icc] at h₁
      have h₄ : (n + 1 - -(n : ℤ)).toNat = 2 * n + 1 := by omega
      rw [h₄] at h₁
      have hc : ((Finset.image (fun q => q.1 - q.2 i)
          (Finset.Icc (-(n : ℤ)) n ×ˢ S)).card : ℤ) ≤ (2 * n + 1) * S.card := by
        exact_mod_cast h₁
      push_cast
      linarith
  let g : bounded I := ⟨b (n, u), hb⟩
  refine mem_iUnion₂.2 ⟨g, ⟨(n, u), rfl⟩, g⁻¹ * x, ?_, mul_inv_cancel_left g x⟩
  change ((g⁻¹ * x : bounded I) : Avoid I) ∈ V
  refine hFS _ (fun i hi => ?_) (fun f hf i => ?_)
  · simp [g, b, u, hi]
  · by_cases hi : i ∈ F
    · simpa [g, b, u, hi] using hS f hf i
    · simp only [Subgroup.coe_mul, Subgroup.coe_inv, mul_apply, inv_apply, g, b, mk_apply, hi,
        ↓reduceDIte]
      intro h
      refine htT n i (Finset.mem_image.2 ⟨(x.val i, f), Finset.mem_product.2
        ⟨Finset.mem_Icc.2 (abs_le.1 (hn i)), hf⟩, ?_⟩)
      simp only
      omega

/-- The bounded subgroup of `Avoid I` has countable pseudocharacter. -/
theorem topPseudocharacter_bounded_le : topPseudocharacter (bounded I) ≤ ℵ₀ := by
  refine ciSup_le' fun x => ?_
  let 𝒰 : Set (Set (bounded I)) :=
    range fun k : {k : ℤ // k ≠ 0} => Subtype.val ⁻¹' bset (coords x.val + fun _ => k.val)
  refine (csInf_le' (s := {κ : Cardinal | ∃ 𝒰 : Set (Set (bounded I)),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}) ⟨𝒰, ?_, ?_, rfl⟩).trans
    (mk_range_le.trans Cardinal.mk_le_aleph0)
  · rintro _ ⟨k, rfl⟩
    exact (isOpen_bset _).preimage continuous_subtypeVal
  · ext y
    simp only [𝒰, sInter_range, mem_iInter, mem_preimage, bset, mem_ofPred_eq, Pi.add_apply,
      coords_apply, mem_singleton_iff]
    refine ⟨fun h => Subtype.ext (ext fun i => ?_), ?_⟩
    · by_contra hne
      exact h ⟨y.val i - x.val i, sub_ne_zero.2 hne⟩ i (by ring)
    · rintro rfl k i
      have := k.property
      omega

/-- The bounded subgroup of `Avoid I` has at least `2 ^ #I` elements. -/
theorem two_pow_le_mk_bounded : (2 : Cardinal) ^ #I ≤ #(bounded I) := by
  classical
  rw [← Cardinal.mk_set]
  refine mk_le_of_injective (f := fun s : Set I =>
    (⟨mk fun i => if i ∈ s then 1 else 0,
      ⟨1, fun i => by simp only [mk_apply]; split_ifs <;> simp⟩⟩ : bounded I)) ?_
  intro s s' h
  ext i
  have := congrArg (fun g : bounded I => g.val i) h
  simp only [mk_apply] at this
  split_ifs at this with h₁ h₂ h₂ <;> simp_all

/-- For `I = Set ℕ` the bounded subgroup has more than `2 ^ ℵ₀` elements. -/
theorem two_pow_aleph0_lt_mk_bounded : (2 : Cardinal) ^ ℵ₀ < #(bounded (Set ℕ)) := by
  refine (cantor _).trans_le ?_
  have h := two_pow_le_mk_bounded (I := Set ℕ)
  rwa [Cardinal.mk_set, Cardinal.mk_nat] at h

end Avoid

end TopologyByExample.OpenProblems.Solutions.AvoidTopology
