/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import TopologyByExample.Theorems.WatsonBlocks
public import TopologyByExample.Theorems.WatsonSplit

/-!
# Complementary T₁ topologies from blocks and ultrafilters

For topology i, every nonempty open set contains almost an entire finite
Boolean cell outside Sᵢ, with a countable exceptional set. Inside Sᵢ, a point
in the open set also requires a large trace on the countable support of its
assigned ultrafilter. The first condition prevents large common closed sets.
The second can be met on a countable set when isolating a point in the join.

See S. Watson, Basic problems in general topology, in E. Pearl (ed.),
*Problems from Topology Proceedings* (2003), Problem 1(1), and Watson,
Watson’s Wishes, in *Open Problems in Topology* (1990), Problem 95.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Generalised by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal Filter

namespace TopologyByExample.Watson

variable {X : Type}

private abbrev Block (X : Type) := {A : Set X // A.Countable ∧ A.Infinite}

private def cell (S : Set ℝ → Set X) (i : Set ℝ) (s : Finset (Set ℝ)) : Set X :=
  {x | x ∉ S i ∧ ∀ j ∈ s, x ∈ S j}

variable (S : Set ℝ → Set X) (p : Set ℝ → X → Ultrafilter X)

/-- On the positive side of the cut a neighbourhood is required to be large
for the attached ultrafilter. The negative side supplies the common open core. -/
private abbrev space (i : Set ℝ) : TopologicalSpace X where
  IsOpen U := U = ∅ ∨
    (∃ s : Finset (Set ℝ), i ∉ s ∧ (cell S i s \ U).Countable) ∧
    ∀ x ∈ U, x ∈ S i → U ∈ p i x
  isOpen_univ := .inr ⟨⟨∅, by simp⟩, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter := by
    classical
    rintro U V (rfl | ⟨⟨s, hs, hu⟩, hU⟩) (rfl | ⟨⟨t, ht, hv⟩, hV⟩)
    · exact .inl (empty_inter _)
    · exact .inl (empty_inter _)
    · exact .inl (inter_empty _)
    refine .inr ⟨⟨s ∪ t, by simp [hs, ht], (hu.union hv).mono ?_⟩, ?_⟩
    · rintro x ⟨⟨hn, hx⟩, hnuv⟩
      by_cases h : x ∈ U
      · exact .inr ⟨⟨hn, fun j hj ↦ hx j (Finset.mem_union_right _ hj)⟩,
          fun k ↦ hnuv ⟨h, k⟩⟩
      · exact .inl ⟨⟨hn, fun j hj ↦ hx j (Finset.mem_union_left _ hj)⟩, h⟩
    · exact fun x hx hxi ↦ inter_mem (hU x hx.1 hxi) (hV x hx.2 hxi)
  isOpen_sUnion := by
    intro 𝒰 h𝒰
    by_cases he : ⋃₀ 𝒰 = ∅
    · exact .inl he
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨⟨s, hs, h⟩, _⟩ := (h𝒰 U hu).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hxu⟩)
    refine .inr ⟨⟨s, hs, h.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))⟩, ?_⟩
    intro y hy hys
    obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp hy
    have hV := (h𝒰 V hv).resolve_left (ne_empty_iff_nonempty.mpr ⟨y, hyv⟩)
    exact mem_of_superset (hV.2 y hyv hys) (subset_sUnion_of_mem hv)

private theorem open_cofinite {i : Set ℝ} {U : Set X} (hp : ∀ x, (p i x : Filter X) ≤ cofinite)
    (hu : Uᶜ.Finite) : @IsOpen X (space S p i) U :=
  .inr ⟨⟨∅, Finset.notMem_empty _, hu.countable.mono fun _ h ↦ h.2⟩,
    fun x _ _ ↦ hp x (mem_cofinite.mpr hu)⟩

private theorem t_one {i : Set ℝ} (hp : ∀ x, (p i x : Filter X) ≤ cofinite) :
    @T1Space X (space S p i) :=
  @T1Space.mk X (space S p i) fun x ↦
    @IsClosed.mk X (space S p i) {x} (open_cofinite S p hp (by simp))

private def side (i j : Set ℝ) (C U : Set X) (x : X) :=
  insert x (U ∪ ((S j \ S i) \ C))

private theorem open_side {i j : Set ℝ} (hij : i ≠ j)
    {C U : Set X} {x : X} (hc : C.Countable) (hx : x ∈ C)
    (hu : U ⊆ C) (hp : ∀ y ∈ C, U ∈ p i y) :
    @IsOpen X (space S p i) (side S i j C U x) := by
  refine .inr ⟨⟨{j}, by simp [hij], hc.mono ?_⟩, ?_⟩
  · rintro y ⟨⟨hi, hj⟩, hy⟩
    exact by_contra fun hyc ↦ hy (.inr (.inr ⟨⟨hj j (by simp), hi⟩, hyc⟩))
  · intro y hy hi
    have hyc : y ∈ C := by
      rcases hy with rfl | hy | hy
      · exact hx
      · exact hu hy
      · exact (hy.1.2 hi).elim
    exact mem_of_superset (hp y hyc) fun z hz ↦ .inr (.inl hz)

private theorem joint_discrete {i j : Set ℝ} (hij : i ≠ j)
    (split : ∀ x : X, ∃ C U V : Set X, C.Countable ∧ x ∈ C ∧ U ⊆ C ∧ V ⊆ C ∧
      x ∉ U ∧ x ∉ V ∧ Disjoint U V ∧ ∀ y ∈ C, U ∈ p i y ∧ V ∈ p j y) :
    space S p i ⊓ space S p j = ⊥ := by
  apply eq_bot_of_singletons_open
  intro x
  obtain ⟨C, U, V, hc, hx, hu, hv, _, _, hd, hs⟩ := split x
  have h₁ := open_side S p hij hc hx hu (fun y hy ↦ (hs y hy).1)
  have h₂ := open_side S p hij.symm hc hx hv (fun y hy ↦ (hs y hy).2)
  have eq : {x} = side S i j C U x ∩ side S j i C V x := by
    ext y
    rw [Set.disjoint_left] at hd
    simp only [side, mem_insert_iff, mem_inter_iff, mem_union, Set.mem_sdiff, mem_singleton_iff]
    grind
  rw [eq]
  exact (space S p i ⊓ space S p j).isOpen_inter _ _
    (TopologicalSpace.le_def.mp inf_le_left _ h₁)
    (TopologicalSpace.le_def.mp inf_le_right _ h₂)

private theorem common_open (label : X → Block X)
    (hS : ∀ (d : Block X) (i : Set ℝ) (s : Finset (Set ℝ)), i ∉ s →
      ¬ {x | label x = d ∧ x ∉ S i ∧ ∀ j ∈ s, x ∈ S j}.Countable)
    (sub : ∀ H : Set X, H.Infinite → ∃ d : Block X, d.val ⊆ H)
    (support : ∀ i x, (label x).val ∈ p i x)
    (free : ∀ i x, (p i x : Filter X) ≤ cofinite)
    {i j : Set ℝ} (hij : i ≠ j) (U : Set X) :
    (@IsOpen X (space S p i ⊔ space S p j) U ↔ U = ∅ ∨ Uᶜ.Finite) := by
  classical
  constructor
  · rintro ⟨hi, hj⟩
    by_cases he : U = ∅
    · exact .inl he
    right
    by_contra hinf
    obtain ⟨d, hd⟩ := sub _ hinf
    obtain ⟨s, hs, hu⟩ := (hj.resolve_left he).1
    apply hS d j (insert i s) (by simp [hs, hij.symm])
    apply hu.mono
    rintro x ⟨heq, hn, hx⟩
    refine ⟨⟨hn, fun k hk ↦ hx k (Finset.mem_insert_of_mem hk)⟩, fun hxu ↦ ?_⟩
    have hm : U ∈ p i x := (hi.resolve_left he).2 x hxu (hx i (by simp))
    have hm' := support i x
    rw [heq] at hm'
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hm hm')
    exact hd hy' hy
  · rintro (rfl | hfin)
    · exact ⟨@isOpen_empty _ (space S p i), @isOpen_empty _ (space S p j)⟩
    exact ⟨open_cofinite S p (free i) hfin, open_cofinite S p (free j) hfin⟩

/-- There are 2^𝔠 hyperconnected, pairwise T₁-complementary topologies on any set
of size at most 2^𝔠 that absorbs its countable power and has size at least 𝔠. -/
public theorem hyperconnected_family [Uncountable X] (hc : 𝔠 ≤ #X) (hpow : #X ^ ℵ₀ = #X)
    (hmax : #X ≤ 2 ^ 𝔠) :
    ∃ t : Set ℝ → TopologicalSpace X, (∀ i, @PreirreducibleSpace X (t i)) ∧
      (∀ i, @T1Space X (t i)) ∧
      ∀ i j : Set ℝ, i ≠ j → t i ⊓ t j = ⊥ ∧
        ∀ U : Set X, (@IsOpen X (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite) := by
  obtain ⟨label, S, hS⟩ := exists_blocks hc hpow
  have bound : #(Set ℝ × Block X) ≤ 2 ^ 𝔠 := by
    choose seq hseq using fun d : Block X ↦ d.property.1.exists_eq_range d.property.2.nonempty
    have hi : Function.Injective seq := by
      intro d e h
      apply Subtype.ext
      rw [hseq d, hseq e, h]
    have hb := mk_le_of_injective hi
    rw [mk_arrow, lift_id, lift_id, mk_nat, hpow] at hb
    rw [mk_prod, lift_id, lift_id, mk_set, mk_real]
    exact Cardinal.mul_le_of_le (aleph0_le_continuum.trans (cantor _).le) le_rfl (hb.trans hmax)
  obtain ⟨u, hu, hw, hmem⟩ := choose_weak bound (fun a ↦ a.2.val) (fun a ↦ a.2.property.2)
  let p (i : Set ℝ) (x : X) := u (i, label x)
  have weak (i : Set ℝ) (x : X) : Weak (p i x) := hw _
  have free (i : Set ℝ) (x : X) : (p i x : Filter X) ≤ cofinite := (weak i x).1
  have support (i : Set ℝ) (x : X) : (label x).val ∈ p i x := hmem (i, label x)
  refine ⟨space S p, ?_, fun i ↦ t_one S p (free i), fun i j hij ↦ ⟨?_, ?_⟩⟩
  · intro i
    refine @PreirreducibleSpace.mk X (space S p i) (fun U V hU hV hu hv ↦ ?_)
    rw [univ_inter] at hu hv ⊢
    obtain ⟨s, hs, hu'⟩ := (hU.resolve_left hu.ne_empty).1
    obtain ⟨t, ht, hv'⟩ := (hV.resolve_left hv.ne_empty).1
    by_contra hn
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    apply hS (label x) i (s ∪ t) (by simp [hs, ht])
    apply (hu'.union hv').mono
    rintro y ⟨_, hy, he⟩
    by_cases h : y ∈ U
    · exact Or.inr ⟨⟨hy, fun j hj ↦ he j (Finset.mem_union_right _ hj)⟩,
        fun hyv ↦ hn ⟨y, h, hyv⟩⟩
    · exact Or.inl ⟨⟨hy, fun j hj ↦ he j (Finset.mem_union_left _ hj)⟩, h⟩
  · exact joint_discrete S p hij (split_at (p i) (p j) (weak i) (weak j)
      (fun _ _ h ↦ hij (congrArg Prod.fst (hu h)))
      (fun x ↦ ⟨_, (label x).property.1, support i x, support j x⟩))
  · exact common_open S p label hS (fun _ h ↦ infinite_contains h) support free hij

/-- There are 2^𝔠 pairwise T₁-complementary topologies on any set of size at most 2^𝔠
that absorbs its countable power and has size at least 𝔠. -/
public theorem large_family [Uncountable X] (hc : 𝔠 ≤ #X) (hpow : #X ^ ℵ₀ = #X)
    (hmax : #X ≤ 2 ^ 𝔠) :
    ∃ t : Set ℝ → TopologicalSpace X, (∀ i, @T1Space X (t i)) ∧
      ∀ i j : Set ℝ, i ≠ j → t i ⊓ t j = ⊥ ∧
        ∀ U : Set X, (@IsOpen X (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite) := by
  obtain ⟨t, _, ht⟩ := hyperconnected_family hc hpow hmax
  exact ⟨t, ht⟩

/-- The full power-set-sized family on the reals. -/
public theorem complementary_family :
    ∃ t : Set ℝ → TopologicalSpace ℝ, (∀ i, @T1Space ℝ (t i)) ∧
      ∀ i j : Set ℝ, i ≠ j → t i ⊓ t j = ⊥ ∧
        ∀ U : Set ℝ, (@IsOpen ℝ (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite) :=
  large_family (by rw [mk_real]) (by simp [mk_real]) (by rw [mk_real]; exact (cantor _).le)

end TopologyByExample.Watson
