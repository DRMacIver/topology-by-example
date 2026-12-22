/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.Theorems.PolishSpacesProperties
import Aesop.Frontend.Tactic
import Aesop.Main

/-!
# `TopologyByExample.Spaces.SparseTwin024`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompactComplementRationals
section _Consolidated_001

/-!
# A compact homogeneous space that is not locally compact

The witness is the set of rational numbers with the topology whose nonempty open sets are the
usual open sets with compact complement. Every homeomorphism of the rationals, in particular
every translation, is a homeomorphism of this topology, so the space is homogeneous. It is
compact: a nonempty member of an open cover leaves only a compact set of rationals to cover, and
the other members are open in the usual sense.

It is not locally compact at `0`. A neighbourhood of `0` contains a nonempty open set `V` whose
complement is a compact set of rationals, hence has empty interior, so `1` is a limit of a sequence
`q` in `V`. If a compact neighbourhood `s` of `0` avoided `1`, the sequence would have a cluster
point `y ≠ 1` in `s`; but a tail of the sequence together with `1` is a compact set of rationals
avoiding `y`, and its complement is an open neighbourhood of `y` missing that tail.

The declarations are in the namespace `TopologyByExample.CompactComplementRationals`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CompactComplementRationals

/-- The openness condition of the witness: empty, or open with compact complement in the usual
topology of the rationals. -/
def IsCoOpen (U : Set ℚ) : Prop := U = ∅ ∨ (IsOpen U ∧ IsCompact Uᶜ)

/-- A union of sets satisfying `IsCoOpen` satisfies `IsCoOpen`. -/
theorem isCoOpen_sUnion (S : Set (Set ℚ)) (hS : ∀ s ∈ S, IsCoOpen s) : IsCoOpen (⋃₀ S) := by
  have ho : IsOpen (⋃₀ S) := isOpen_sUnion fun t ht ↦ by
    rcases hS t ht with h | h
    · rw [h]; exact isOpen_empty
    · exact h.1
  by_cases h : ∃ s ∈ S, s ≠ ∅
  · obtain ⟨s, hs, hne⟩ := h
    exact Or.inr ⟨ho, ((hS s hs).resolve_left hne).2.of_isClosed_subset ho.isClosed_compl
      (compl_subset_compl.2 (subset_sUnion_of_mem hs))⟩
  · push Not at h
    exact Or.inl (sUnion_eq_empty.2 h)

/-- The topology on the rationals whose nonempty open sets are the usual open sets with compact
complement. -/
@[instance_reducible]
def coTop : TopologicalSpace ℚ where
  IsOpen := IsCoOpen
  isOpen_univ := Or.inr ⟨isOpen_univ, by simp only [compl_univ, finite_empty, Finite.isCompact]⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (by simp only [hU, empty_subset, inf_of_le_left])
    rcases hV with hV | hV
    · exact Or.inl (by simp only [hV, empty_subset, inf_of_le_right])
    exact Or.inr ⟨hU.1.inter hV.1, by rw [compl_inter]; exact hU.2.union hV.2⟩
  isOpen_sUnion := isCoOpen_sUnion

/-- The carrier of the witness: a copy of the rational numbers. -/
structure CQ : Type where
  /-- A rational number as a point of the witness. -/
  toCQ ::
  /-- The rational number underlying a point of the witness. -/
  val : ℚ

open CQ

/-- The topology of the witness, transported from `coTop`. -/
instance : TopologicalSpace CQ := coTop.coinduced toCQ

/-- Openness in the witness unfolds to its defining condition. -/
theorem isOpen_iff (U : Set CQ) : IsOpen U ↔ IsCoOpen (toCQ ⁻¹' U) := Iff.rfl

/-- Open sets of the witness are open in the usual topology. -/
theorem isOpen_usual {U : Set CQ} (hU : IsOpen U) : IsOpen (toCQ ⁻¹' U) := by
  rcases hU with h | h
  · rw [h]; exact isOpen_empty
  · exact h.1

/-- Preimages under homeomorphisms of the rationals preserve `IsCoOpen`. -/
theorem isCoOpen_preimage (h : ℚ ≃ₜ ℚ) {W : Set ℚ} (hW : IsCoOpen W) : IsCoOpen (h ⁻¹' W) := by
  rcases hW with hW | hW
  · exact Or.inl (by simp only [hW, preimage_empty])
  · refine Or.inr ⟨hW.1.preimage h.continuous, ?_⟩
    rw [← preimage_compl, h.isCompact_preimage]
    exact hW.2

/-- Every homeomorphism of the rationals is continuous for the witness topology. -/
theorem continuous_of_homeomorph (h : ℚ ≃ₜ ℚ) : Continuous (fun x : CQ ↦ toCQ (h x.val)) :=
  ⟨fun _ hU ↦ isCoOpen_preimage h hU⟩

/-- A homeomorphism of the rationals as a homeomorphism of the witness. -/
def lift (h : ℚ ≃ₜ ℚ) : CQ ≃ₜ CQ where
  toFun x := toCQ (h x.val)
  invFun x := toCQ (h.symm x.val)
  left_inv x := by simp only [Homeomorph.symm_apply_apply]
  right_inv x := by simp only [Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_of_homeomorph h
  continuous_invFun := continuous_of_homeomorph h.symm

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CQ :=
  ⟨fun x y ↦ ⟨lift (Homeomorph.addRight (y.val - x.val)), by
    change toCQ (x.val + (y.val - x.val)) = y
    simp only [add_sub_cancel]⟩⟩

/-- The witness is compact. -/
instance : CompactSpace CQ := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ (toCQ 0)))
  have hne : toCQ ⁻¹' U i₀ ≠ ∅ := ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' U i₀ from hi₀)
    (notMem_empty _)
  have h₀ := (hU i₀).resolve_left hne
  obtain ⟨t, ht⟩ := h₀.2.elim_finite_subcover (fun i ↦ toCQ ⁻¹' U i) (fun i ↦ isOpen_usual (hU i))
    (fun x _ ↦ by simpa only [mem_iUnion, mem_preimage] using hcov (mem_univ (toCQ x)))
  refine ⟨insert i₀ t, fun x _ ↦ ?_⟩
  by_cases hx : x.val ∈ toCQ ⁻¹' U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hxi

/-- The witness is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CQ := by
  intro hlc
  have hn : ({toCQ 1}ᶜ : Set CQ) ∈ 𝓝 (toCQ 0) := by
    refine IsOpen.mem_nhds (Or.inr ⟨?_, ?_⟩) (by simp)
    · have : toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ) = {(1 : ℚ)}ᶜ := by ext; simp only [preimage_compl,
        mem_compl_iff, mem_preimage, mem_singleton_iff, toCQ.injEq]
      rw [this]; exact isOpen_compl_singleton
    · have : (toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ))ᶜ = {(1 : ℚ)} := by ext; simp only [preimage_compl,
        compl_compl, mem_preimage, mem_singleton_iff, toCQ.injEq]
      rw [this]; exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hVne : toCQ ⁻¹' V ≠ ∅ :=
    ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' V from hV0) (notMem_empty _)
  have hK := (hVo.resolve_left hVne).2
  -- `1` lies in the usual closure of `V`
  have h1 : (1 : ℚ) ∈ closure (toCQ ⁻¹' V) := by
    by_contra h
    have : (1 : ℚ) ∈ interior (toCQ ⁻¹' V)ᶜ := by rw [interior_compl]; exact h
    rw [Rat.interior_compact_eq_empty hK] at this
    exact this
  obtain ⟨q, hqV, hq1⟩ := mem_closure_iff_seq_limit.1 h1
  have hqs : ∀ n, toCQ (q n) ∈ s := fun n ↦ hVs (hqV n)
  obtain ⟨y, hys, hy⟩ := hsc (f := map (fun n ↦ toCQ (q n)) atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall hqs)))
  have hy1 : y.val ≠ 1 := fun h ↦ hsn hys (by cases y; simp_all)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hq1.eventually (isOpen_compl_singleton.mem_nhds hy1.symm))
  have hT : Tendsto (fun n ↦ q (n + N)) atTop (𝓝 1) :=
    hq1.comp (tendsto_add_atTop_nat N)
  set C : Set ℚ := insert 1 (range fun n ↦ q (n + N))
  have hC : IsCompact C := hT.isCompact_insert_range
  have hW : IsOpen (toCQ '' C)ᶜ := by
    have : toCQ ⁻¹' (toCQ '' C)ᶜ = Cᶜ := by ext; simp only [preimage_compl, mem_compl_iff,
        mem_preimage, mem_image, toCQ.injEq, exists_eq_right]
    exact Or.inr ⟨this ▸ hC.isClosed.isOpen_compl, by rw [this, compl_compl]; exact hC⟩
  have hyW : y ∈ (toCQ '' C)ᶜ := by
    rintro ⟨x, (h | ⟨n, rfl⟩), rfl⟩
    · exact hy1 h
    · exact hN (n + N) (Nat.le_add_left N n) rfl
  obtain ⟨z, hzW, n, hn, rfl⟩ := clusterPt_iff_nonempty.1 hy (hW.mem_nhds hyW)
    (mem_map.2 (eventually_atTop.2 ⟨N, fun n hn ↦ ⟨n, hn, rfl⟩⟩) :
      (fun n ↦ toCQ (q n)) '' Ici N ∈ map (fun n ↦ toCQ (q n)) atTop)
  refine hzW ⟨q n, Or.inr ⟨n - N, ?_⟩, rfl⟩
  simp only [Nat.sub_add_cancel (mem_Ici.1 hn)]

end TopologyByExample.CompactComplementRationals

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
section _Consolidated_002

/-!
# A compact T₁ topology on the integers given by lines of powers of two

Let `P = {4ⁿ : n ∈ ℕ}` and `Q = {2 · 4ⁿ : n ∈ ℕ}`. For `k : ℤ` put `a k = k + P`, `g k = k + Q`
and `G k = a k ∪ a (k + 1) ∪ g k`. We call the sets `a k` and `g k` *atoms*; two distinct atoms
meet in a finite set, since they lie in translates of the powers of two.

A set `C ⊆ ℤ` is declared closed (`IsCl C`) if `C = ℤ`, or if
* `C` lies in a finite set together with finitely many atoms,
* `C` contains `a k` whenever it meets `a k` in an infinite set, and
* `C` contains `G k` whenever it meets `g k` in an infinite set.

These sets are the closed sets of a topology on the type synonym `Space := ℤ`. It is T₁ and
compact, and the translations are homeomorphisms, so it is homogeneous. The rigidity part (every
homeomorphism is a translation) is in `TopologyByExample.OpenProblems.Solutions.TbeOp4927.Rigid`.

The construction is the agents' own and uses only elementary facts; not claimed as new.

The properties `TopologyByExample.HomogeneousSpace` and `TopologyByExample.BihomogeneousSpace`
are those of `TopologyByExample.Theorems.PolishSpacesProperties`, used by the homeomorphism-group
study (`TopologyByExample.Theorems.HomeomorphismGroupProperties`); that study's homogeneous,
non-bihomogeneous witnesses (for example `TopologyByExample.RightOrderIntegers` in
`TopologyByExample.Spaces.HomeomorphismGroupSpaces`) are not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

/-! ### Arithmetic of powers of two -/

/-- The powers of two, as a set of integers. -/
def D : Set ℤ := range fun p : ℕ => (2 : ℤ) ^ p

/-- The powers of four. -/
def P : Set ℤ := range fun n : ℕ => (4 : ℤ) ^ n

/-- Twice the powers of four. -/
def Q : Set ℤ := range fun n : ℕ => 2 * (4 : ℤ) ^ n

theorem P_subset_D : P ⊆ D := by
  rintro _ ⟨n, rfl⟩
  exact ⟨2 * n, by simp only [pow_mul]; norm_num⟩

theorem Q_subset_D : Q ⊆ D := by
  rintro _ ⟨n, rfl⟩
  exact ⟨2 * n + 1, by simp only [pow_succ, pow_mul]; norm_num; ring⟩

theorem P_disjoint_Q : Disjoint P Q := by
  rw [Set.disjoint_left]
  rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
  have h := congrArg (fun z : ℤ => (z : ZMod 3)) hm
  have h4 : ((4 : ℤ) : ZMod 3) = 1 := by decide
  simp only [Int.cast_mul, Int.cast_pow, h4, one_pow, mul_one] at h
  exact absurd h (by decide)

theorem one_mem_P : (1 : ℤ) ∈ P := ⟨0, by simp only [pow_zero]⟩

theorem two_mem_Q : (2 : ℤ) ∈ Q := ⟨0, by simp only [pow_zero, mul_one]⟩

theorem pos_of_mem_D {x : ℤ} (hx : x ∈ D) : 0 < x := by
  obtain ⟨p, rfl⟩ := hx
  positivity

theorem one_le_of_mem_P {x : ℤ} (hx : x ∈ P) : 1 ≤ x := pos_of_mem_D (P_subset_D hx)

theorem two_pow_le_of_ne {p q : ℕ} (h : p ≠ q) :
    (2 : ℤ) ^ p ≤ 2 * |(2 : ℤ) ^ p - 2 ^ q| := by
  rcases lt_or_gt_of_ne h with h | h
  · have : (2 : ℤ) ^ (p + 1) ≤ 2 ^ q := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ] at this
    rw [abs_of_neg (by linarith [pow_pos (two_pos : (0 : ℤ) < 2) p])]
    linarith [pow_pos (two_pos : (0 : ℤ) < 2) p]
  · have : (2 : ℤ) ^ (q + 1) ≤ 2 ^ p := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ] at this
    rw [abs_of_pos (by linarith [pow_pos (two_pos : (0 : ℤ) < 2) q])]
    linarith [pow_pos (two_pos : (0 : ℤ) < 2) q]

/-- Two distinct translates of the powers of two meet in a finite set. -/
theorem finite_D_inter {j k : ℤ} (h : j ≠ k) : {x : ℤ | x - j ∈ D ∧ x - k ∈ D}.Finite := by
  refine (Set.finite_Icc j (j + 2 * |k - j|)).subset ?_
  rintro x ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
  have hpq : p ≠ q := by
    rintro rfl
    exact h (by simp only at hp hq; linarith)
  have := two_pow_le_of_ne hpq
  simp only at hp hq
  rw [hp, hq] at this
  have e : x - j - (x - k) = k - j := by ring
  rw [e] at this
  constructor <;> linarith [pow_pos (two_pos : (0 : ℤ) < 2) p]

/-! ### Atoms -/

/-- The line `a k = k + P`. -/
def a (k : ℤ) : Set ℤ := {x | x - k ∈ P}

/-- The set `g k = k + Q`. -/
def g (k : ℤ) : Set ℤ := {x | x - k ∈ Q}

/-- The set `G k = a k ∪ a (k + 1) ∪ g k`. -/
def G (k : ℤ) : Set ℤ := a k ∪ a (k + 1) ∪ g k

theorem mem_a {k x : ℤ} : x ∈ a k ↔ x - k ∈ P := Iff.rfl

theorem mem_g {k x : ℤ} : x ∈ g k ↔ x - k ∈ Q := Iff.rfl

theorem a_subset_G (k : ℤ) : a k ⊆ G k := fun _ hx => Or.inl (Or.inl hx)

theorem a_succ_subset_G (k : ℤ) : a (k + 1) ⊆ G k := fun _ hx => Or.inl (Or.inr hx)

theorem g_subset_G (k : ℤ) : g k ⊆ G k := fun _ hx => Or.inr hx

theorem finite_a_inter_a {j k : ℤ} (h : j ≠ k) : (a j ∩ a k).Finite :=
  (finite_D_inter h).subset fun _ hx => ⟨P_subset_D hx.1, P_subset_D hx.2⟩

theorem finite_g_inter_g {j k : ℤ} (h : j ≠ k) : (g j ∩ g k).Finite :=
  (finite_D_inter h).subset fun _ hx => ⟨Q_subset_D hx.1, Q_subset_D hx.2⟩

theorem disjoint_a_g (k : ℤ) : Disjoint (a k) (g k) :=
  Set.disjoint_left.2 fun _ h1 h2 => Set.disjoint_left.1 P_disjoint_Q h1 h2

theorem finite_a_inter_g (j k : ℤ) : (a j ∩ g k).Finite := by
  by_cases h : j = k
  · subst h
    simp only [(disjoint_a_g j).inter_eq, finite_empty]
  · exact (finite_D_inter h).subset fun _ hx => ⟨P_subset_D hx.1, Q_subset_D hx.2⟩

theorem infinite_a (k : ℤ) : (a k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => k + (4 : ℤ) ^ n) ?_ ?_
  · intro m n hmn
    exact pow_right_injective₀ (by norm_num : (0 : ℤ) < 4) (by norm_num) (by simpa using hmn)
  · intro n
    exact ⟨n, by simp only [add_sub_cancel_left]⟩

theorem infinite_g (k : ℤ) : (g k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => k + 2 * (4 : ℤ) ^ n) ?_ ?_
  · intro m n hmn
    exact pow_right_injective₀ (by norm_num : (0 : ℤ) < 4) (by norm_num) (by simpa using hmn)
  · intro n
    exact ⟨n, by simp only [add_sub_cancel_left]⟩

theorem self_not_mem_G (k : ℤ) : k ∉ G k := by
  rintro ((h | h) | h)
  · have := one_le_of_mem_P h; omega
  · have := one_le_of_mem_P h; omega
  · have := pos_of_mem_D (Q_subset_D h); omega

theorem G_ne_univ (k : ℤ) : G k ≠ univ := fun h => self_not_mem_G k (h ▸ mem_univ k)

theorem a_injective : Function.Injective a := by
  intro j k h
  have h1 : j + 1 ∈ a k := h ▸ (show j + 1 ∈ a j by simp [mem_a, one_mem_P])
  have h2 : k + 1 ∈ a j := h ▸ (show k + 1 ∈ a k by simp [mem_a, one_mem_P])
  have := one_le_of_mem_P h1
  have := one_le_of_mem_P h2
  omega

/-- A line inside `G k` is `a k` or `a (k + 1)`. -/
theorem eq_of_a_subset_G {i k : ℤ} (h : a i ⊆ G k) : i = k ∨ i = k + 1 := by
  by_contra hne
  push Not at hne
  have hfin : (a i ∩ G k).Finite := by
    simp only [G, Set.inter_union_distrib_left]
    exact ((finite_a_inter_a hne.1).union (finite_a_inter_a hne.2)).union
      (finite_a_inter_g i k)
  rw [Set.inter_eq_left.2 h] at hfin
  exact infinite_a i hfin

/-! ### The closed sets -/

/-- The set of a finite set together with finitely many atoms. -/
def cover (F A B : Finset ℤ) : Set ℤ := (F : Set ℤ) ∪ (⋃ k ∈ A, a k) ∪ ⋃ k ∈ B, g k

/-- The nontrivial closed sets: the conditions other than `C = univ`. -/
def Good (C : Set ℤ) : Prop :=
  (∃ F A B : Finset ℤ, C ⊆ cover F A B) ∧ (∀ k, (C ∩ a k).Infinite → a k ⊆ C) ∧
    (∀ k, (C ∩ g k).Infinite → G k ⊆ C)

/-- The closed sets of the topology. -/
def IsCl (C : Set ℤ) : Prop := C = univ ∨ Good C

theorem isCl_empty : IsCl ∅ :=
  Or.inr ⟨⟨∅, ∅, ∅, empty_subset _⟩, fun k h => by simp at h, fun k h => by simp at h⟩

theorem isCl_sInter (S : Set (Set ℤ)) (hS : S ⊆ {C | IsCl C}) : IsCl (⋂₀ S) := by
  by_cases hu : ∀ C ∈ S, C = univ
  · left
    exact Set.sInter_eq_univ.2 hu
  push Not at hu
  obtain ⟨C₀, hC₀, hne⟩ := hu
  have hg : Good C₀ := (hS hC₀).resolve_left hne
  refine Or.inr ⟨?_, ?_, ?_⟩
  · obtain ⟨F, A, B, h⟩ := hg.1
    exact ⟨F, A, B, (Set.sInter_subset_of_mem hC₀).trans h⟩
  · intro k hk
    refine Set.subset_sInter fun C hC => ?_
    rcases hS hC with h | h
    · simp only [h, subset_univ]
    · exact h.2.1 k (hk.mono (inter_subset_inter_left _ (Set.sInter_subset_of_mem hC)))
  · intro k hk
    refine Set.subset_sInter fun C hC => ?_
    rcases hS hC with h | h
    · simp only [h, subset_univ]
    · exact h.2.2 k (hk.mono (inter_subset_inter_left _ (Set.sInter_subset_of_mem hC)))

theorem isCl_union {C E : Set ℤ} (hC : IsCl C) (hE : IsCl E) : IsCl (C ∪ E) := by
  rcases hC with rfl | hC
  · simp only [IsCl, subset_univ, sup_of_le_left, true_or]
  rcases hE with rfl | hE
  · simp only [IsCl, subset_univ, sup_of_le_right, true_or]
  refine Or.inr ⟨?_, ?_, ?_⟩
  · obtain ⟨F, A, B, h⟩ := hC.1
    obtain ⟨F', A', B', h'⟩ := hE.1
    refine ⟨F ∪ F', A ∪ A', B ∪ B', union_subset (h.trans ?_) (h'.trans ?_)⟩ <;>
    · intro x hx
      simp only [cover, Finset.coe_union, mem_union, mem_iUnion, Finset.mem_union,
        exists_prop] at hx ⊢
      aesop
  · intro k hk
    rw [union_inter_distrib_right, Set.infinite_union] at hk
    rcases hk with hk | hk
    · exact (hC.2.1 k hk).trans subset_union_left
    · exact (hE.2.1 k hk).trans subset_union_right
  · intro k hk
    rw [union_inter_distrib_right, Set.infinite_union] at hk
    rcases hk with hk | hk
    · exact (hC.2.2 k hk).trans subset_union_left
    · exact (hE.2.2 k hk).trans subset_union_right

/-! ### The space -/

/-- The integers with the topology whose closed sets are the sets satisfying `IsCl`. -/
def Space : Type := ℤ

/-- An integer as a point of `Space`. -/
def pt (n : ℤ) : Space := n

/-- The integer underlying a point of `Space`. -/
def val (x : Space) : ℤ := x

/-- A set of integers as a set of points of `Space`. -/
def sp (s : Set ℤ) : Set Space := s

@[simp] theorem val_pt (n : ℤ) : val (pt n) = n := rfl

@[simp] theorem pt_val (x : Space) : pt (val x) = x := rfl

instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed {C : Set ℤ | IsCl C} isCl_empty isCl_sInter
    (fun _ hA _ hB => isCl_union hA hB)

theorem isClosed_iff {C : Set Space} : IsClosed C ↔ IsCl C := by
  rw [← isOpen_compl_iff]
  exact iff_of_eq (congrArg IsCl (compl_compl C))

theorem isClosed_sp {s : Set ℤ} : IsClosed (sp s) ↔ IsCl s := isClosed_iff

theorem isClosed_a (k : ℤ) : IsClosed (sp (a k)) := by
  refine isClosed_sp.2 (Or.inr ⟨⟨∅, {k}, ∅, fun x hx => by simp [cover, hx]⟩, ?_, ?_⟩)
  · intro j hj
    by_cases h : k = j
    · subst h; exact subset_rfl
    · exact absurd (finite_a_inter_a h) hj
  · intro j hj
    exact absurd (finite_a_inter_g k j) hj

theorem isClosed_G (k : ℤ) : IsClosed (sp (G k)) := by
  refine isClosed_sp.2 (Or.inr ⟨⟨∅, {k, k + 1}, {k}, fun x hx => ?_⟩, ?_, ?_⟩)
  · rcases hx with (hx | hx) | hx <;> simp [cover, hx]
  · intro j hj
    by_cases h1 : j = k
    · subst h1; exact a_subset_G j
    by_cases h2 : j = k + 1
    · subst h2; exact a_succ_subset_G k
    refine absurd ?_ hj
    rw [Set.inter_comm]
    simp only [G, Set.inter_union_distrib_left]
    exact ((finite_a_inter_a h1).union (finite_a_inter_a h2)).union (finite_a_inter_g j k)
  · intro j hj
    by_cases h : j = k
    · subst h; exact subset_rfl
    refine absurd ?_ hj
    rw [Set.inter_comm]
    simp only [G, Set.inter_union_distrib_left]
    exact ((Set.inter_comm (a k) (g j) ▸ finite_a_inter_g k j).union
      (Set.inter_comm (a (k + 1)) (g j) ▸ finite_a_inter_g (k + 1) j)).union (finite_g_inter_g h)

theorem isClosed_singleton' (x : Space) : IsClosed ({x} : Set Space) := by
  refine isClosed_iff.2 (Or.inr ⟨⟨{val x}, ∅, ∅, fun y hy => ?_⟩, ?_, ?_⟩)
  · rw [Set.mem_singleton_iff.1 hy]
    exact Or.inl (Or.inl (Finset.mem_coe.2 (Finset.mem_singleton_self _)))
  · intro k hk; exact absurd ((Set.finite_singleton (val x)).subset inter_subset_left) hk
  · intro k hk; exact absurd ((Set.finite_singleton (val x)).subset inter_subset_left) hk

instance : T1Space Space := ⟨isClosed_singleton'⟩

/-! ### Compactness -/

/-- A set which is contained in every closed set meeting it in an infinite set is compact. -/
theorem isCompact_of_forall {S : Set Space}
    (hS : ∀ C : Set Space, IsClosed C → (C ∩ S).Infinite → S ⊆ C) : IsCompact S := by
  intro f hf hfS
  by_cases hfin : ∃ T ∈ f, T.Finite
  · obtain ⟨T, hT, hTf⟩ := hfin
    have hc : IsCompact (S ∩ T) := (hTf.subset inter_subset_right).isCompact
    obtain ⟨x, hx, hxf⟩ := hc (le_inf hfS (le_principal_iff.2 hT) |>.trans
      (by rw [inf_principal]))
    exact ⟨x, hx.1, hxf⟩
  push Not at hfin
  obtain ⟨p, hp⟩ : S.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    exact hf.ne (by simpa only [h, principal_empty, le_bot_iff] using hfS)
  refine ⟨p, hp, clusterPt_iff_nonempty.2 fun U hU V hV => ?_⟩
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
  have hfinW : (Wᶜ ∩ S).Finite := by
    by_contra h
    exact hS Wᶜ hWo.isClosed_compl h hp hpW
  have hVS : V ∩ S ∈ f := inter_mem hV (le_principal_iff.1 hfS)
  have hni : ¬ V ∩ S ⊆ Wᶜ ∩ S := fun h => hfin _ hVS (hfinW.subset h)
  obtain ⟨y, hy, hyW⟩ := Set.not_subset.1 hni
  refine ⟨y, hWU ?_, hy.1⟩
  by_contra h
  exact hyW ⟨h, hy.2⟩

theorem isCompact_a (k : ℤ) : IsCompact (sp (a k)) := by
  refine isCompact_of_forall fun C hC hk => ?_
  rcases isClosed_iff.1 hC with h | h
  · exact h ▸ subset_univ _
  · exact h.2.1 k hk

theorem isCompact_g (k : ℤ) : IsCompact (sp (g k)) := by
  refine isCompact_of_forall fun C hC hk => ?_
  rcases isClosed_iff.1 hC with h | h
  · exact h ▸ subset_univ _
  · exact (g_subset_G k).trans (h.2.2 k hk)

theorem isCompact_cover (F A B : Finset ℤ) : IsCompact (sp (cover F A B)) :=
  (((show (sp (F : Set ℤ)).Finite from F.finite_toSet).isCompact).union
    (A.finite_toSet.isCompact_biUnion fun k _ => isCompact_a k)).union
    (B.finite_toSet.isCompact_biUnion fun k _ => isCompact_g k)

instance : CompactSpace Space := by
  refine ⟨fun f hf _ => ?_⟩
  by_cases h0 : ClusterPt (pt 0) f
  · exact ⟨_, mem_univ _, h0⟩
  rw [clusterPt_iff_nonempty] at h0
  push Not at h0
  obtain ⟨U, hU, V, hV, hUV⟩ := h0
  obtain ⟨W, hWU, hWo, h0W⟩ := mem_nhds_iff.1 hU
  have hC : IsCl Wᶜ := isClosed_iff.1 hWo.isClosed_compl
  have hne : (Wᶜ : Set ℤ) ≠ univ := fun h => (h ▸ mem_univ (0 : ℤ) : pt 0 ∈ Wᶜ) h0W
  obtain ⟨F, A, B, hsub⟩ := (hC.resolve_left hne).1
  have hK : IsCompact (Wᶜ : Set Space) :=
    (isCompact_cover F A B).of_isClosed_subset hWo.isClosed_compl hsub
  have hVW : V ⊆ Wᶜ := fun y hy hyW => (Set.not_nonempty_iff_eq_empty.2 hUV) ⟨y, hWU hyW, hy⟩
  obtain ⟨x, -, hx⟩ := hK (le_principal_iff.2 (mem_of_superset hV hVW))
  exact ⟨x, mem_univ _, hx⟩

/-! ### Homogeneity -/

theorem preimage_a (s k : ℤ) : (· + s) ⁻¹' a k = a (k - s) := by
  ext x; simp only [mem_preimage, mem_a]; ring_nf

theorem preimage_g (s k : ℤ) : (· + s) ⁻¹' g k = g (k - s) := by
  ext x; simp only [mem_preimage, mem_g]; ring_nf

theorem preimage_G (s k : ℤ) : (· + s) ⁻¹' G k = G (k - s) := by
  simp only [G, preimage_union, preimage_a, preimage_g]
  congr 3; ring

theorem isCl_preimage {C : Set ℤ} (hC : IsCl C) (s : ℤ) : IsCl ((· + s) ⁻¹' C) := by
  rcases hC with rfl | ⟨⟨F, A, B, hsub⟩, ha, hg⟩
  · exact Or.inl rfl
  have hinj : Function.Injective (· + s : ℤ → ℤ) := add_left_injective s
  refine Or.inr ⟨⟨F.image (· - s), A.image (· - s), B.image (· - s), fun x hx => ?_⟩, ?_, ?_⟩
  · have := hsub hx
    simp only [cover, mem_union, Finset.mem_coe, mem_iUnion, exists_prop] at this
    simp only [cover, mem_union, Finset.coe_image, mem_image, Finset.mem_coe, mem_iUnion,
      exists_prop, Finset.mem_image, exists_exists_and_eq_and]
    rcases this with (h | ⟨k, hk, h⟩) | ⟨k, hk, h⟩
    · exact Or.inl (Or.inl ⟨_, h, by ring⟩)
    · exact Or.inl (Or.inr ⟨k, hk, by rw [← preimage_a]; exact h⟩)
    · exact Or.inr ⟨k, hk, by rw [← preimage_g]; exact h⟩
  · intro k hk
    have e : (· + s) ⁻¹' C ∩ a k = (· + s) ⁻¹' (C ∩ a (k + s)) := by
      rw [preimage_inter, preimage_a, add_sub_cancel_right]
    rw [e] at hk
    have := ha (k + s) (fun hf => hk (hf.preimage hinj.injOn))
    rw [← add_sub_cancel_right k s, ← preimage_a]
    exact preimage_mono this
  · intro k hk
    have e : (· + s) ⁻¹' C ∩ g k = (· + s) ⁻¹' (C ∩ g (k + s)) := by
      rw [preimage_inter, preimage_g, add_sub_cancel_right]
    rw [e] at hk
    have := hg (k + s) (fun hf => hk (hf.preimage hinj.injOn))
    rw [← add_sub_cancel_right k s, ← preimage_G]
    exact preimage_mono this

theorem continuous_add_right (s : ℤ) : Continuous fun x : Space => pt (val x + s) :=
  continuous_iff_isClosed.2 fun _ hC => isClosed_iff.2 (isCl_preimage (isClosed_iff.1 hC) s)

/-- Translation by `s` as a homeomorphism of `Space`. -/
def translate (s : ℤ) : Space ≃ₜ Space where
  toFun x := pt (val x + s)
  invFun x := pt (val x - s)
  left_inv x := show val x + s - s = val x by ring
  right_inv x := show val x - s + s = val x by ring
  continuous_toFun := continuous_add_right s
  continuous_invFun := by simpa only [sub_eq_add_neg] using continuous_add_right (-s)

theorem val_translate (s : ℤ) (x : Space) : val (translate s x) = val x + s := rfl

instance : TopologyByExample.HomogeneousSpace Space :=
  ⟨fun x y => ⟨translate (val y - val x), by
    change val x + (val y - val x) = val y; ring⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ConeSeq
section _Consolidated_003

/-!
# Sequences in the cone over the Cantor set

Let `K ⊆ ℝ × ℝ^ℕ` be the cone `{s • (1, c) : s ≥ 0, c ∈ {0,1}^ℕ}` over the Cantor set, with apex
`0`. Positive scalings and the maps flipping chosen coordinates `v n ↦ s - v n` are linear
homeomorphisms of `K` fixing the apex, and they move any point other than the apex to any other.

Let `X ⊆ K^ℕ` be the set of sequences with infinitely many apex coordinates and infinitely many
other coordinates.

* `X` is homogeneous: a permutation of the coordinates matches the two apex patterns, and then
  coordinatewise homeomorphisms of `K` fixing the apex finish the job.
* `X` is contractible: during the time interval `[1 - 2⁻ⁿ, 1 - 2⁻ⁿ⁻¹]` move coordinate `n`
  linearly to the apex and then out to its target. Before time `1` only finitely many
  coordinates have moved, so the path stays in `X`.
* `X` is not locally path-connected: near a sequence whose first coordinate is `(1, 0)`, every
  neighbourhood contains sequences whose first coordinate is `(1, eₘ)` for large `m`, while
  along a path keeping the first coordinate off the apex the `m`-th Cantor digit cannot change.

The declarations are in the namespace `TopologyByExample.ConeSeq`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.ConeSeq

/-- The ambient space of the cone. -/
abbrev E := ℝ × (ℕ → ℝ)

/-- The cone over the Cantor set with apex at the origin. -/
def K : Set E := {p | 0 ≤ p.1 ∧ ∀ n, p.2 n = 0 ∨ p.2 n = p.1}

/-- Points of the cone. -/
abbrev Pt := ↥K

/-- The apex lies in the cone. -/
theorem zero_mem : (0 : E) ∈ K := ⟨le_rfl, fun _ ↦ Or.inl rfl⟩

/-- The apex of the cone. -/
def apex : Pt := ⟨0, zero_mem⟩

/-- The cone is closed under nonnegative scalings. -/
theorem smul_mem {c : ℝ} (hc : 0 ≤ c) {p : E} (hp : p ∈ K) : c • p ∈ K := by
  refine ⟨by simpa only [Prod.smul_fst, smul_eq_mul] using mul_nonneg hc hp.1, fun n ↦ ?_⟩
  rcases hp.2 n with h | h
  · left
    simp only [Prod.smul_snd, Pi.smul_apply, h, smul_eq_mul, mul_zero]
  · right
    simp only [Prod.smul_snd, Pi.smul_apply, h, smul_eq_mul, Prod.smul_fst]

/-- A point of the cone is the apex exactly when its height is zero. -/
theorem eq_apex_iff (p : Pt) : p = apex ↔ (p : E).1 = 0 := by
  constructor
  · rintro rfl
    rfl
  · intro h
    refine Subtype.ext (Prod.ext h (funext fun n ↦ ?_))
    rcases p.property.2 n with h' | h'
    · exact h'
    · exact h'.trans h

/-- Points other than the apex have positive height. -/
theorem pos_of_ne {p : Pt} (hp : p ≠ apex) : 0 < (p : E).1 :=
  lt_of_le_of_ne p.property.1 fun h ↦ hp ((eq_apex_iff p).mpr h.symm)

/-- A homeomorphism of the cone from mutually inverse continuous self-maps of the ambient space
preserving the cone. -/
def homeo (f g : E → E) (hf : Continuous f) (hg : Continuous g) (hfK : ∀ p ∈ K, f p ∈ K)
    (hgK : ∀ p ∈ K, g p ∈ K) (hgf : ∀ p, g (f p) = p) (hfg : ∀ p, f (g p) = p) :
    Pt ≃ₜ Pt where
  toFun p := ⟨f p, hfK p p.property⟩
  invFun p := ⟨g p, hgK p p.property⟩
  left_inv p := Subtype.ext (hgf p)
  right_inv p := Subtype.ext (hfg p)
  continuous_toFun := (hf.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (hg.comp continuous_subtypeVal).subtype_mk _

/-- Flip the coordinates selected by `d`. -/
def flip (d : ℕ → Bool) (p : E) : E := (p.1, fun n ↦ bif d n then p.1 - p.2 n else p.2 n)

/-- Flipping is continuous. -/
theorem continuous_flip (d : ℕ → Bool) : Continuous (flip d) := by
  refine continuous_fst.prodMk (continuous_pi fun n ↦ ?_)
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · exact continuous_fst.sub ((continuous_apply n).comp continuous_snd)
  · exact (continuous_apply n).comp continuous_snd

/-- Flipping twice is the identity. -/
theorem flip_flip (d : ℕ → Bool) (p : E) : flip d (flip d p) = p := by
  refine Prod.ext rfl (funext fun n ↦ ?_)
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;> simp [h]

/-- Flipping preserves the cone. -/
theorem flip_mem (d : ℕ → Bool) {p : E} (hp : p ∈ K) : flip d p ∈ K := by
  refine ⟨hp.1, fun n ↦ ?_⟩
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · rcases hp.2 n with h' | h' <;> simp [h']
  · exact hp.2 n

/-- Any point other than the apex can be moved to any other by a homeomorphism fixing the
apex. -/
theorem exists_move {p q : Pt} (hp : p ≠ apex) (hq : q ≠ apex) :
    ∃ h : Pt ≃ₜ Pt, h p = q ∧ h apex = apex := by
  have hp0 := pos_of_ne hp
  have hq0 := pos_of_ne hq
  set l := (q : E).1 / (p : E).1 with hl
  have hl0 : 0 < l := div_pos hq0 hp0
  let d : ℕ → Bool := fun n ↦ decide (l * (p : E).2 n ≠ (q : E).2 n)
  refine ⟨homeo (fun x ↦ flip d (l • x)) (fun x ↦ l⁻¹ • flip d x)
    ((continuous_flip d).comp (continuous_const_smul l))
    ((continuous_flip d).const_smul l⁻¹)
    (fun x hx ↦ flip_mem d (smul_mem hl0.le hx))
    (fun x hx ↦ smul_mem (inv_nonneg.mpr hl0.le) (flip_mem d hx))
    (fun x ↦ by simp only [flip_flip, inv_smul_smul₀ hl0.ne'])
    (fun x ↦ by simp only [smul_inv_smul₀ hl0.ne', flip_flip]), ?_, ?_⟩
  · have hlp : l * (p : E).1 = (q : E).1 := by rw [hl]; field_simp
    refine Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))
    · change (l • (p : E)).1 = _
      simpa only [Prod.smul_fst, smul_eq_mul] using hlp
    · change (bif d n then (l • (p : E)).1 - (l • (p : E)).2 n else (l • (p : E)).2 n) = _
      simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, hlp]
      by_cases hd : l * (p : E).2 n = (q : E).2 n
      · simp only [ne_eq, decide_not, hd, decide_true, Bool.not_true, cond_eq_ite,
          Bool.false_eq_true, ↓reduceIte, d]
      · simp only [d, ne_eq, hd, not_false_eq_true, decide_true, Bool.cond_true]
        rcases p.property.2 n with h1 | h1 <;> rcases q.property.2 n with h2 | h2 <;>
          simp only [h1, h2, mul_zero, hlp] at hd ⊢ <;> simp_all
  · refine Subtype.ext ?_
    change flip d (l • (0 : E)) = 0
    refine Prod.ext (by simp [flip]) (funext fun n ↦ ?_)
    simp only [flip, smul_zero, Prod.fst_zero, Prod.snd_zero, Pi.zero_apply, sub_self, cond_eq_ite,
        ite_self]

/-- Sequences with infinitely many apex and infinitely many other coordinates. -/
def X : Set (ℕ → Pt) := {z | {n | z n = apex}.Infinite ∧ {n | z n ≠ apex}.Infinite}

/-- The space of the example. -/
abbrev Space := ↥X

/-- Coordinatewise homeomorphisms fixing the apex match two sequences with the same apex
pattern. -/
theorem exists_coord {z w : ℕ → Pt} (hzw : ∀ n, z n = apex ↔ w n = apex) :
    ∃ e : (ℕ → Pt) ≃ₜ (ℕ → Pt), e z = w ∧ ∀ y n, (e y n = apex ↔ y n = apex) := by
  have hmove : ∀ n, ∃ h : Pt ≃ₜ Pt, h (z n) = w n ∧ h apex = apex := fun n ↦ by
    by_cases hz : z n = apex
    · exact ⟨Homeomorph.refl _, by rw [hz, ((hzw n).mp hz)]; rfl, rfl⟩
    · exact exists_move hz fun hw ↦ hz ((hzw n).mpr hw)
  choose h hh using hmove
  refine ⟨Homeomorph.piCongrRight h, funext fun n ↦ (hh n).1, fun y n ↦ ?_⟩
  change h n (y n) = apex ↔ _
  constructor
  · intro e
    exact (h n).injective (e.trans (hh n).2.symm)
  · intro e
    rw [e, (hh n).2]

/-- A permutation of the coordinates. -/
def permHomeo (π : ℕ ≃ ℕ) : (ℕ → Pt) ≃ₜ (ℕ → Pt) where
  toFun z := z ∘ π
  invFun z := z ∘ π.symm
  left_inv z := funext fun n ↦ by simp only [Function.comp_apply, Equiv.apply_symm_apply]
  right_inv z := funext fun n ↦ by simp only [Function.comp_apply, Equiv.symm_apply_apply]
  continuous_toFun := continuous_pi fun n ↦ continuous_apply (π n)
  continuous_invFun := continuous_pi fun n ↦ continuous_apply (π.symm n)

/-- Two infinite coinfinite sets of naturals are matched by a permutation. -/
theorem exists_perm {A A' : Set ℕ} (hA : A.Infinite) (hAc : Aᶜ.Infinite) (hA' : A'.Infinite)
    (hA'c : A'ᶜ.Infinite) : ∃ π : ℕ ≃ ℕ, ∀ n, π n ∈ A ↔ n ∈ A' := by
  classical
  have := hA.to_subtype
  have := hAc.to_subtype
  have := hA'.to_subtype
  have := hA'c.to_subtype
  obtain ⟨e₁⟩ : Nonempty (A' ≃ A) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  obtain ⟨e₂⟩ : Nonempty (↥A'ᶜ ≃ ↥Aᶜ) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  refine ⟨((Equiv.sumCompl (· ∈ A')).symm.trans (Equiv.sumCongr e₁ e₂)).trans
    (Equiv.sumCompl (· ∈ A)), fun n ↦ ?_⟩
  by_cases hn : n ∈ A'
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_pos hn, Equiv.sumCongr_apply,
      Sum.map_inl, hn, iff_true]
    exact (e₁ ⟨n, hn⟩).property
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_neg hn, Equiv.sumCongr_apply,
      Sum.map_inr, hn, iff_false]
    exact (e₂ ⟨n, hn⟩).property

/-- Preimages under a permutation keep infiniteness. -/
theorem infinite_preimage (π : ℕ ≃ ℕ) (S : Set ℕ) : (π ⁻¹' S).Infinite ↔ S.Infinite := by
  rw [← Equiv.image_symm_eq_preimage]
  exact infinite_image_iff π.symm.injective.injOn

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun z w ↦ ?_⟩
  have hcz : {n | z.val n = apex}ᶜ = {n | z.val n ≠ apex} := rfl
  have hcw : {n | w.val n = apex}ᶜ = {n | w.val n ≠ apex} := rfl
  obtain ⟨π, hπ⟩ := exists_perm z.property.1 (hcz ▸ z.property.2) w.property.1 (hcw ▸ w.property.2)
  obtain ⟨e, he, hpat⟩ := exists_coord (z := z.val ∘ π) (w := w.val) fun n ↦ hπ n
  let F := (permHomeo π).trans e
  have hF : ∀ y n, (F y n = apex ↔ y (π n) = apex) := fun y n ↦ hpat _ n
  have hiff : ∀ y, y ∈ X ↔ F y ∈ X := by
    intro y
    have h1 : {n | F y n = apex} = π ⁻¹' {n | y n = apex} := by
      ext n
      exact hF y n
    have h2 : {n | F y n ≠ apex} = π ⁻¹' {n | y n ≠ apex} := by
      ext n
      exact not_congr (hF y n)
    simp only [X, mem_ofPred_eq, h1, h2, infinite_preimage]
  exact ⟨F.subtype hiff, Subtype.ext he⟩

/-- The point of height one at the origin of the Cantor set. -/
def one : Pt := ⟨(1, 0), ⟨zero_le_one, fun _ ↦ Or.inl rfl⟩⟩

/-- The point of height one at the `m`-th unit vector of the Cantor set. -/
def oneAt (m : ℕ) : Pt :=
  ⟨(1, fun n ↦ if n = m then 1 else 0), ⟨zero_le_one, fun n ↦ by by_cases h : n = m <;> simp [h]⟩⟩

/-- The points of height one differ from the apex. -/
theorem ne_apex_of_fst {p : Pt} (h : (p : E).1 = 1) : p ≠ apex := fun he ↦ by
  rw [eq_apex_iff] at he
  rw [he] at h
  exact zero_ne_one h

/-- The sequence alternating between `p` and the apex. -/
def alt (p : Pt) : ℕ → Pt := fun n ↦ if n % 2 = 0 then p else apex

/-- Alternating sequences lie in `X`. -/
theorem alt_mem {p : Pt} (hp : p ≠ apex) : alt p ∈ X := by
  refine ⟨(infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k + 1)
    fun a b h ↦ by simpa using h).mono ?_,
    (infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k) fun a b h ↦ by simpa using h).mono ?_⟩
  · rintro _ ⟨k, rfl⟩
    simp only [alt, ite_eq_right_iff, mem_ofPred_eq, Nat.add_mod, Nat.mul_mod_right, Nat.mod_succ,
        zero_add, one_ne_zero, IsEmpty.forall_iff]
  · rintro _ ⟨k, rfl⟩
    simpa only [alt, ne_eq, ite_eq_right_iff, not_imp, mem_ofPred_eq, Nat.mul_mod_right,
        true_and] using hp

/-- The base point of the space. -/
def base : Space := ⟨alt one, alt_mem (ne_apex_of_fst rfl)⟩

/-- The space is nonempty. -/
instance : Nonempty Space := ⟨base⟩

/-- The local time of coordinate `n`. -/
def u (n : ℕ) (τ : ℝ) : ℝ := max 0 (min 1 ((τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1)))

/-- Local times are continuous. -/
theorem continuous_u (n : ℕ) : Continuous (u n) := by
  unfold u
  fun_prop

/-- At time zero nothing has moved. -/
theorem u_zero (n : ℕ) : u n 0 = 0 := by
  have h : (1 / 2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (0 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- At time one every coordinate has finished. -/
theorem u_one (n : ℕ) : u n 1 = 1 := by
  have : (1 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) = 2 := by
    rw [sub_sub_cancel, pow_succ, ← mul_assoc, ← mul_pow]
    norm_num
  simp only [u, this]
  norm_num

/-- Before time one only finitely many coordinates have started to move. -/
theorem u_eventually {τ : ℝ} (hτ : τ < 1) : ∃ N, ∀ n ≥ N, u n τ = 0 := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < 1 - τ by linarith)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hp : (1 / 2 : ℝ) ^ n ≤ (1 / 2) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- Move linearly to the apex and then out to the target. -/
def γ (t : ℝ) (p q : E) : E := max 0 (1 - 2 * t) • p + max 0 (2 * t - 1) • q

/-- The motion stays in the cone. -/
theorem γ_mem (t : ℝ) {p q : E} (hp : p ∈ K) (hq : q ∈ K) : γ t p q ∈ K := by
  rcases le_total t (1 / 2) with h | h
  · have h0 : max 0 (2 * t - 1) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, add_zero]
    exact smul_mem (le_max_left _ _) hp
  · have h0 : max 0 (1 - 2 * t) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, zero_add]
    exact smul_mem (le_max_left _ _) hq

/-- The motion starts at the source. -/
theorem γ_zero (p q : E) : γ 0 p q = p := by
  norm_num [γ]

/-- The motion ends at the target. -/
theorem γ_one (p q : E) : γ 1 p q = q := by
  norm_num [γ]

/-- The motion is continuous. -/
theorem continuous_γ : Continuous fun x : ℝ × E × E ↦ γ x.1 x.2.1 x.2.2 := by
  unfold γ
  fun_prop

/-- The contraction at time `τ`. -/
def contr (τ : ℝ) (z w : ℕ → Pt) : ℕ → Pt :=
  fun n ↦ ⟨γ (u n τ) (z n) (w n), γ_mem _ (z n).property (w n).property⟩

/-- The contraction keeps sequences in `X`. -/
theorem contr_mem {τ : ℝ} (hτ : τ ≤ 1) {z w : ℕ → Pt} (hz : z ∈ X) (hw : w ∈ X) :
    contr τ z w ∈ X := by
  rcases hτ.lt_or_eq with hτ | rfl
  · obtain ⟨N, hN⟩ := u_eventually hτ
    have he : ∀ n ≥ N, contr τ z w n = z n := fun n hn ↦ by
      refine Subtype.ext ?_
      change γ (u n τ) _ _ = _
      rw [hN n hn, γ_zero]
    refine ⟨(hz.1.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_,
      (hz.2.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_⟩
    · have : N ≤ n := not_lt.mp hn.2
      exact (he n this).trans hn.1
    · have : N ≤ n := not_lt.mp hn.2
      exact fun h ↦ hn.1 ((he n this).symm.trans h)
  · have he : contr 1 z w = w := funext fun n ↦ Subtype.ext (by
      change γ (u n 1) _ _ = _
      rw [u_one, γ_one])
    rw [he]
    exact hw

/-- The contraction of the space to the base point. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space base)
    where
  toFun x := ⟨contr x.1 x.2.val base.val, contr_mem x.1.property.2 x.2.property base.property⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ Continuous.subtype_mk ?_ _) _
    exact continuous_γ.comp (((continuous_u n).comp (continuous_subtypeVal.comp
      continuous_fst)).prodMk ((continuous_subtypeVal.comp ((continuous_apply n).comp
      (continuous_subtypeVal.comp continuous_snd))).prodMk continuous_const))
  map_zero_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 0) _ _ = _
    rw [u_zero, γ_zero]
    rfl
  map_one_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 1) _ _ = _
    rw [u_one, γ_one]
    rfl

/-- The space is contractible. -/
theorem contractibleSpace : ContractibleSpace Space := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨base, ⟨contraction⟩⟩

/-- The sequences alternating between `oneAt m` and the apex converge to `base`. -/
theorem tendsto_alt : Tendsto (fun m ↦ (⟨alt (oneAt m), alt_mem (ne_apex_of_fst rfl)⟩ : Space))
    atTop (𝓝 base) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun n ↦ ?_)
  by_cases hn : n % 2 = 0
  · simp only [alt, hn, ↓reduceIte, base]
    refine tendsto_subtype_rng.mpr (Prod.tendsto_iff _ _ |>.mpr ⟨tendsto_const_nhds,
      tendsto_pi_nhds.mpr fun k ↦ ?_⟩)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with m hm
    simp only [one, Pi.zero_apply, oneAt, hm.ne, ↓reduceIte]
  · simp only [alt, hn, ↓reduceIte, base]
    exact tendsto_const_nhds

/-- The space is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace Space := by
  intro hlpc
  let W : Set Space := {y | 0 < ((y.val 0 : Pt) : E).1}
  have hWo : IsOpen W := isOpen_lt continuous_const
    (continuous_fst.comp (continuous_subtypeVal.comp ((continuous_apply 0).comp
      continuous_subtypeVal)))
  have hbW : base ∈ W := by
    change (0 : ℝ) < ((alt one 0 : Pt) : E).1
    simp only [alt, Nat.zero_mod, ↓reduceIte, one, zero_lt_one]
  obtain ⟨V, ⟨hVn, hVpc⟩, hVW⟩ := (hlpc.path_connected_basis base).mem_iff.mp
    (hWo.mem_nhds hbW)
  obtain ⟨m, hm⟩ := (tendsto_alt.eventually hVn).exists
  obtain ⟨γp, hγp⟩ := hVpc.joinedIn base (mem_of_mem_nhds hVn) _ hm
  let f : I → ℝ := fun t ↦ ((γp t).val 0 : E).2 m - ((γp t).val 0 : E).1 / 2
  have hf : Continuous f := by
    have hc : Continuous fun t ↦ ((γp t).val 0 : E) :=
      continuous_subtypeVal.comp ((continuous_apply 0).comp
        (continuous_subtypeVal.comp γp.continuous))
    exact ((continuous_apply m).comp (continuous_snd.comp hc)).sub
      ((continuous_fst.comp hc).div_const 2)
  have hf0 : f 0 < 0 := by
    simp only [f, Path.source]
    simp only [base, one, alt, Nat.zero_mod, ↓reduceIte, Pi.zero_apply, one_div, zero_sub,
        Left.neg_neg_iff, inv_pos, Nat.ofNat_pos]
  have hf1 : 0 < f 1 := by
    simp only [f, Path.target]
    norm_num [alt, oneAt]
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hf ⟨hf0.le, hf1.le⟩
  have htW : γp t ∈ W := hVW (hγp t)
  have hs : 0 < ((γp t).val 0 : E).1 := htW
  simp only [f] at ht
  rcases ((γp t).val 0).property.2 m with h | h <;> rw [h] at ht <;> linarith

end TopologyByExample.ConeSeq

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableDeletionCantor
section _Consolidated_004

/-!
# A homogeneous totally separated space that is not completely regular

The space is the Cantor set `ℕ → Bool` with the topology whose basic open sets are the usual open
sets minus countable sets.

* The topology is finer than the usual one, so the space is totally separated.
* Translations `z ↦ z xor a` are homeomorphisms of the usual topology preserving countable sets,
  hence homeomorphisms of the new topology, and they act transitively.
* The countable set `D` of eventually-`false` sequences is closed. If `U ⊇ D` and `V ∋ 1` (the
  constant `true` sequence) were disjoint open sets, `V` would contain a cylinder around `1`
  minus a countable set, `U` a cylinder around a point of `D` in that cylinder minus a countable
  set, and the smaller of the two cylinders minus both countable sets is nonempty by a diagonal
  argument. So the space is not regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletionCantor

/-- A cylinder in `ℕ → Bool` minus a countable set is nonempty. -/
theorem exists_agree_notMem (d : ℕ → Bool) (N : ℕ) {K : Set (ℕ → Bool)} (hK : K.Countable) :
    ∃ z : ℕ → Bool, (∀ i < N, z i = d i) ∧ z ∉ K := by
  obtain ⟨k, hk⟩ := (hK.insert d).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun i ↦ if i < N then d i else !(k (i - N) i), fun i hi ↦ by simp [hi], fun hz ↦ ?_⟩
  obtain ⟨j, hj⟩ : _ ∈ range k := hk ▸ mem_insert_of_mem _ hz
  have := congrFun hj (N + j)
  simp only [add_lt_iff_neg_left, not_lt_zero, ↓reduceIte, add_tsub_cancel_left,
      Bool.eq_not_self] at this

/-- Every open set of `ℕ → Bool` contains a cylinder around each of its points. -/
theorem exists_cylinder {U : Set (ℕ → Bool)} (hU : IsOpen U) {x : ℕ → Bool} (hx : x ∈ U) :
    ∃ N, ∀ z : ℕ → Bool, (∀ i < N, z i = x i) → z ∈ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨I.sup id + 1, fun z hz ↦ hsub fun a ha ↦ ?_⟩
  rw [hz a (Nat.lt_succ_of_le (Finset.le_sup (f := id) ha))]
  exact (hu a ha).2

/-- The Cantor set, to be given the countable-deletion topology. -/
def Space : Type := ℕ → Bool

/-- The identity map to the Cantor set. -/
def toC (x : Space) : ℕ → Bool := x

/-- The identity map from the Cantor set. -/
def ofC (x : ℕ → Bool) : Space := x

/-- Basic open sets: usual open sets minus countable sets. -/
def basis : Set (Set Space) :=
  {S | ∃ U : Set (ℕ → Bool), IsOpen U ∧ ∃ K : Set Space, K.Countable ∧ S = toC ⁻¹' U \ K}

/-- The countable-deletion topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a basis of the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U₁, hU₁, K₁, hK₁, rfl⟩ _ ⟨U₂, hU₂, K₂, hK₂, rfl⟩ x hx
    refine ⟨toC ⁻¹' (U₁ ∩ U₂) \ (K₁ ∪ K₂), ⟨_, hU₁.inter hU₂, _, hK₁.union hK₂, rfl⟩, ?_, ?_⟩
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h ↦ h.elim hx.1.2 hx.2.2⟩
    · rintro y ⟨⟨h1, h2⟩, h3⟩
      exact ⟨⟨h1, fun h ↦ h3 (Or.inl h)⟩, ⟨h2, fun h ↦ h3 (Or.inr h)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨univ, ⟨univ, isOpen_univ, ∅,
      countable_empty, by simp only [preimage_univ, sdiff_empty]⟩, mem_univ x⟩

/-- An open set of the Cantor topology minus a countable set is open. -/
theorem isOpen_basic {U : Set (ℕ → Bool)} (hU : IsOpen U) {K : Set Space} (hK : K.Countable) :
    IsOpen (toC ⁻¹' U \ K) :=
  GenerateOpen.basic _ ⟨U, hU, K, hK, rfl⟩

/-- The topology is finer than the Cantor topology. -/
theorem continuous_toC : Continuous toC :=
  continuous_def.2 fun U hU ↦ by simpa only [sdiff_empty] using isOpen_basic hU countable_empty

/-- Every neighbourhood of `x` contains a cylinder around `x` minus a countable set. -/
theorem exists_nhd {V : Set Space} (hV : IsOpen V) {x : Space} (hx : x ∈ V) :
    ∃ N, ∃ K : Set Space, K.Countable ∧
      ∀ z : Space, (∀ i < N, toC z i = toC x i) → z ∉ K → z ∈ V := by
  obtain ⟨_, ⟨U, hU, K, hK, rfl⟩, hxt, hsub⟩ := isTopologicalBasis.mem_nhds_iff.1 (hV.mem_nhds hx)
  obtain ⟨N, hN⟩ := exists_cylinder hU hxt.1
  exact ⟨N, K, hK, fun z hz hzK ↦ hsub ⟨hN _ hz, hzK⟩⟩

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, hn⟩ : ∃ n, toC x n ≠ toC y n := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  refine ⟨toC ⁻¹' {z | z n = toC x n}, ?_, rfl, hn.symm⟩
  exact (isClopen_discrete {b : Bool | b = toC x n}).preimage
    ((continuous_apply n).comp continuous_toC)

/-- Translation by `a`. -/
def translate (a : ℕ → Bool) (z : Space) : Space := ofC fun n ↦ xor (toC z n) (a n)

/-- Translating twice by the same sequence is the identity. -/
theorem translate_translate (a : ℕ → Bool) (z : Space) : translate a (translate a z) = z := by
  funext n
  simp only [translate, ofC, toC, Bool.bne_self_right]

/-- Translations are continuous. -/
theorem continuous_translate (a : ℕ → Bool) : Continuous (translate a) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨U, hU, K, hK, rfl⟩
  let g : (ℕ → Bool) → (ℕ → Bool) := fun z n ↦ xor (z n) (a n)
  have hg : Continuous g := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a n))).comp (continuous_apply n)
  have hinj : Function.Injective (translate a) := fun z w h ↦ by
    rw [← translate_translate a z, h, translate_translate]
  have : translate a ⁻¹' (toC ⁻¹' U \ K) = toC ⁻¹' (g ⁻¹' U) \ translate a ⁻¹' K := rfl
  rw [this]
  exact isOpen_basic (hU.preimage hg) (hK.preimage hinj)

/-- Translation as a homeomorphism. -/
def translateHomeomorph (a : ℕ → Bool) : Space ≃ₜ Space where
  toFun := translate a
  invFun := translate a
  left_inv := translate_translate a
  right_inv := translate_translate a
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate a

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ⟨translateHomeomorph fun n ↦ xor (toC x n) (toC y n), ?_⟩⟩
  funext n
  simp only [translateHomeomorph, toC, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, translate,
      ofC, Bool.bne_self_left]

/-- The space is not regular. -/
theorem not_regularSpace : ¬ RegularSpace Space := by
  intro hreg
  let D : Set Space := range fun l : List Bool ↦ ofC fun i ↦ l.getD i false
  let x₀ : Space := ofC fun _ ↦ true
  have hDc : D.Countable := countable_range _
  have hx₀ : x₀ ∉ D := by
    rintro ⟨l, hl⟩
    have := congrFun hl l.length
    simp only [ofC, List.getD_eq_getElem?_getD, lt_self_iff_false, not_false_eq_true, getElem?_neg,
        Option.getD_none, Bool.false_eq_true, x₀] at this
  have hD : IsClosed D := by
    have h := isOpen_basic isOpen_univ hDc
    rw [preimage_univ, ← compl_eq_univ_sdiff] at h
    exact isOpen_compl_iff.1 h
  obtain ⟨U, ⟨hU, hDU⟩, V, ⟨hx₀V, hV⟩, hUV⟩ :=
    ((hasBasis_nhdsSet D).disjoint_iff (nhds_basis_opens x₀)).1 (hreg.regular hD hx₀)
  obtain ⟨N, K, hK, hNV⟩ := exists_nhd hV hx₀V
  let d : Space := ofC fun i ↦ (List.replicate N true).getD i false
  have hdD : d ∈ D := ⟨_, rfl⟩
  obtain ⟨M, K', hK', hMU⟩ := exists_nhd hU (hDU hdD)
  obtain ⟨z, hz, hzK⟩ := exists_agree_notMem (toC d) (max N M)
    ((hK.union hK').image toC)
  have hzV : ofC z ∈ V := by
    refine hNV _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inl h, rfl⟩
    rw [show toC (ofC z) i = z i from rfl, hz i (lt_max_of_lt_left hi)]
    simp only [toC, ofC, List.getD_eq_getElem?_getD, List.length_replicate, hi, getElem?_pos,
        List.getElem_replicate, Option.getD_some, d, x₀]
  have hzU : ofC z ∈ U := by
    refine hMU _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inr h, rfl⟩
    exact hz i (lt_max_of_lt_right hi)
  exact Set.disjoint_left.1 hUV hzU hzV

end TopologyByExample.CountableDeletionCantor

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.CountableMetricHedgehog
section _Consolidated_005

/-!
# A noncompact locally connected Polish space with the fixed-point property

Take all positive coordinate unit segments in a countable sequence space.
They meet only at the origin. A ball about the origin is a union of intervals
through that point. Every point away from the origin has neighborhoods inside
a single interval. The endpoints on distinct axes have no cluster point.

If a continuous self-map moves the origin into a spine, restrict the map to that
spine and then project back to it. The interval fixed-point theorem gives a
positive fixed coordinate, which determines the entire image point. This is the
metric hedgehog example in V. L. Klee, Jr., *Some topological properties of
convex sets*, Trans. Amer. Math. Soc. 78 (1955), §2. We use the positive spines
and the norm of ℓ¹.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Topology TopologicalSpace Function Metric Filter

namespace TopologyByExample.Spaces.CountableMetricHedgehog

/-- The Banach space `ℓ¹(ℕ)`. -/
public abbrev E := lp (fun _ : ℕ ↦ ℝ) 1

/-- The carrier set of the countable metric hedgehog inside `ℓ¹(ℕ)`. -/
public abbrev carrier : Set E :=
  {x | (∀ i, x i ∈ Icc (0 : ℝ) 1) ∧ ∀ i j, i ≠ j → x i = 0 ∨ x j = 0}

/-- The countable metric hedgehog with unit spines in `ℓ¹`. -/
public abbrev Hedgehog := ↥carrier

private theorem coordinate_continuous (i : ℕ) : Continuous (fun x : E ↦ x i) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous

/-- The carrier of the hedgehog is closed in `ℓ¹`. -/
public theorem closed_carrier : IsClosed carrier := by
  simp only [carrier, ofPred_and, ofPred_forall, ofPred_or]
  apply IsClosed.inter
  · exact isClosed_iInter (fun i ↦ isClosed_Icc.preimage (coordinate_continuous i))
  · exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ : i ≠ j ↦
      (isClosed_eq (coordinate_continuous i) continuous_const).union
        (isClosed_eq (coordinate_continuous j) continuous_const)

/-- The common endpoint of the spines. -/
@[expose] noncomputable def zero : Hedgehog :=
  ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩

/-- The point at height t along the i-th spine. -/
@[expose] noncomputable def spine (i : ℕ) (t : unitInterval) : Hedgehog :=
  ⟨lp.single 1 i (t : ℝ), fun j ↦ by
    by_cases h : j = i
    · subst j; simp only [lp.single_apply, Pi.single_eq_same, Subtype.coe_prop]
    · rw [lp.single_apply_ne 1 i _ h]; exact ⟨le_rfl, zero_le_one⟩, fun j k hjk ↦ by
    by_cases hj : j = i
    · exact Or.inr (lp.single_apply_ne _ _ _ (hjk.symm.trans_eq hj))
    · exact Or.inl (lp.single_apply_ne _ _ _ hj)⟩

/-- Projection onto one spine, taking all other spines to zero. -/
@[expose] def proj (i : ℕ) (x : Hedgehog) : unitInterval := ⟨x.val i, x.property.1 i⟩

theorem continuous_proj (i : ℕ) : Continuous (proj i) :=
  ((coordinate_continuous i).comp continuous_subtypeVal).subtype_mk _

theorem continuous_spine (i : ℕ) : Continuous (spine i) :=
  ((lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 1) i).continuous.comp
    continuous_subtypeVal).subtype_mk _

@[simp] theorem proj_spine (i : ℕ) (t : unitInterval) : proj i (spine i t) = t :=
  Subtype.ext (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _)

@[simp] theorem spine_zero (i : ℕ) : spine i 0 = zero := Subtype.ext (lp.single_zero ..)

theorem eq_spine {x : Hedgehog} {i : ℕ} (hi : proj i x ≠ 0) : x = spine i (proj i x) := by
  apply Subtype.ext
  ext j
  by_cases h : j = i
  · subst j; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _).symm
  · have hne : x.val i ≠ 0 := fun he ↦ hi (Subtype.ext he)
    exact ((x.property.2 j i h).resolve_right hne).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i (x.val i) h).symm

theorem exists_spine (x : Hedgehog) : ∃ i t, x = spine i t := by
  by_cases h : ∃ i, proj i x ≠ 0
  · obtain ⟨i, hi⟩ := h; exact ⟨i, _, eq_spine hi⟩
  · push Not at h
    refine ⟨0, 0, ?_⟩
    rw [spine_zero]; apply Subtype.ext; ext i; exact congrArg Subtype.val (h i)

theorem radius (i : ℕ) (t : unitInterval) : dist (spine i t) zero = t := by
  change dist (lp.single (E := fun _ : ℕ ↦ ℝ) 1 i (t : ℝ)) 0 = _
  rw [dist_zero_right, lp.norm_single (by norm_num : (0 : ENNReal) < 1),
    Real.norm_eq_abs, abs_of_nonneg t.property.1]

private theorem cover_spines : (⋃ i, range (spine i)) = univ :=
  eq_univ_of_forall fun x ↦ by
    obtain ⟨i, t, rfl⟩ := exists_spine x
    exact mem_iUnion.2 ⟨i, mem_range_self t⟩

/-- The countable metric hedgehog is separable. -/
public theorem separable : SeparableSpace Hedgehog := by
  apply isSeparable_univ_iff.1
  rw [← cover_spines]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

private theorem preconnected_center_ball {r : ℝ} (hr : 0 < r) :
    IsPreconnected (ball zero r) := by
  let J : Set unitInterval := {t | (t : ℝ) < r}
  have hJ : IsPreconnected J := Set.OrdConnected.isPreconnected
    ⟨fun _ _ b hb z hz ↦ lt_of_le_of_lt (show (z : ℝ) ≤ (b : ℝ) from hz.2) hb⟩
  have he : ball zero r = ⋃ i, spine i '' J := by
    ext x; constructor
    · intro hx
      obtain ⟨i, t, rfl⟩ := exists_spine x
      exact mem_iUnion.2 ⟨i, t, by simpa only [mem_ofPred_eq, mem_ball, radius, J] using hx, rfl⟩
    · intro hx
      obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.1 hx
      rw [mem_ball, radius]; exact ht
  rw [he]
  exact isPreconnected_iUnion ⟨zero, mem_iInter.2 fun i ↦ ⟨0, hr, spine_zero i⟩⟩
    fun i ↦ hJ.image _ (continuous_spine i).continuousOn

/-- The countable metric hedgehog is locally connected. -/
public theorem locallyConnected : LocallyConnectedSpace Hedgehog := by
  apply locallyConnectedSpace_iff_connected_subsets.2
  intro x U hU
  by_cases hz : x = zero
  · subst x
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.1 hU
    exact ⟨ball zero r, ball_mem_nhds _ hr, preconnected_center_ball hr, hsub⟩
  obtain ⟨i, t, rfl⟩ := exists_spine x
  have ht : 0 < t := bot_lt_iff_ne_bot.mpr fun he ↦ hz (he ▸ spine_zero i)
  have hW : spine i ⁻¹' U ∩ Ioi 0 ∈ 𝓝 t :=
    inter_mem ((continuous_spine i).continuousAt hU) (Ioi_mem_nhds ht)
  obtain ⟨J, hJ, hJc, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.1
    (locallyConnectedSpace_of_orderTopology : LocallyConnectedSpace unitInterval) t _ hW
  refine ⟨spine i '' J, ?_, hJc.image _ (continuous_spine i).continuousOn,
    fun _ ⟨s, hs, he⟩ ↦ he ▸ (hsub hs).1⟩
  have hN : proj i ⁻¹' J ∈ 𝓝 (spine i t) :=
    (continuous_proj i).continuousAt (by simpa using hJ)
  refine mem_of_superset hN fun y hy ↦ ⟨proj i y, hy, (eq_spine ?_).symm⟩
  exact fun he ↦ (hsub hy).2.ne' (congrArg Subtype.val he)

/-- The countable metric hedgehog is not compact. -/
public theorem not_compact : ¬ CompactSpace Hedgehog := by
  intro h
  let U (i : ℕ) := ball zero 1 ∪ proj i ⁻¹' Ioi 0
  have ho (i) : IsOpen (U i) := isOpen_ball.union (isOpen_Ioi.preimage (continuous_proj i))
  have hcover : univ ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := exists_spine x
    apply mem_iUnion.2; use i
    by_cases ht : t = 0
    · subst t; exact Or.inl (by simp)
    · right; change 0 < proj i (spine i t); rw [proj_spine]; exact bot_lt_iff_ne_bot.mpr ht
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho hcover
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hs (mem_univ (spine i 1)))
  obtain ⟨hjs, hjU⟩ := mem_iUnion.1 hj
  have hne : j ≠ i := fun he ↦ hi (he ▸ hjs)
  rcases hjU with hb | hp
  · simp only [mem_ball, radius, Icc.coe_one, lt_self_iff_false] at hb
  · have he : proj j (spine i 1) = 0 :=
      Subtype.ext (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hne)
    exact (lt_irrefl (0 : unitInterval)) (he ▸ hp)

/-- The countable metric hedgehog has the fixed-point property. -/
public theorem fpp : FixedPointProperty Hedgehog := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases hz : f zero = zero
  · exact ⟨zero, hz⟩
  obtain ⟨i, u, hu⟩ := exists_spine (f zero)
  have hne : u ≠ 0 := fun he ↦ hz (hu.trans (he ▸ spine_zero i))
  let g := proj i ∘ f ∘ spine i
  have hg : Continuous g := (continuous_proj i).comp (hf.comp (continuous_spine i))
  obtain ⟨t, ht⟩ := intermediate_value_univ₂ continuous_id hg
    (a := (0 : unitInterval)) (b := (1 : unitInterval)) bot_le le_top
  have ht0 : t ≠ 0 := by
    rintro rfl
    apply hne
    simpa [g, hu] using ht.symm
  have hproj : proj i (f (spine i t)) = t := ht.symm
  have hneproj : proj i (f (spine i t)) ≠ 0 := fun he ↦ ht0 (hproj.symm.trans he)
  exact ⟨spine i t, (eq_spine hneproj).trans (congrArg (spine i) hproj)⟩

/-- The countable metric hedgehog is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Hedgehog := by
  have : CompleteSpace Hedgehog := closed_carrier.isComplete.completeSpace_coe
  infer_instance

/-- The countable metric hedgehog is σ-compact, as the countable union of its compact spines. -/
public theorem sigmaCompactSpace : SigmaCompactSpace Hedgehog :=
  ⟨fun i ↦ range (spine i), fun i ↦ isCompact_range (continuous_spine i), by
    ext x
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    obtain ⟨i, u, rfl⟩ := exists_spine x
    exact ⟨i, u, rfl⟩⟩

end TopologyByExample.Spaces.CountableMetricHedgehog

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.FlipUltrafilterSequences
section _Consolidated_006

/-!
# An extremally disconnected homogeneous space that is not locally connected

Fix a free ultrafilter `𝒰` on `ℕ`. On the set of all sequences `x : ℕ → Bool`, write `flip n x`
for the sequence `x` with its `n`-th term changed. A set `U` is declared open when every `x ∈ U`
has `flip n x ∈ U` for `𝒰`-many `n`.

* Every closure of an open set `U` is open: if `x` lies in the closure of `U` but not in `U` and
  `flip n x` lies outside the closure for `𝒰`-many `n`, then `x` together with the complement of
  the closure is an open set containing `x` and missing `U`.
* Adding a fixed sequence termwise modulo `2` commutes with every `flip n`, so it is a
  homeomorphism; these maps act transitively.
* The set of sequences with a prescribed `k`-th term is clopen, since `flip n` changes the `k`-th
  term only for `n = k`. So the space is totally separated, and no point is isolated because
  `flip n x ≠ x`. A locally connected totally disconnected space is discrete, so the space is not
  locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FlipUltrafilterSequences

/-- Sequences of booleans, to carry the ultrafilter topology. -/
def Space : Type := ℕ → Bool

/-- The sequence `x` with its `n`-th term changed. -/
def flip (n : ℕ) (x : Space) : Space := fun k ↦ if k = n then !x k else x k

/-- The ultrafilter topology: `U` is open when every point of `U` has `𝒰`-many flips in `U`. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ
  isOpen_univ _ _ := univ_mem' fun _ ↦ mem_univ _
  isOpen_inter U V hU hV x hx :=
    mem_of_superset (inter_mem (hU x hx.1) (hV x hx.2)) fun _ hn ↦ hn
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := hx
    exact mem_of_superset (hS U hUS x hxU) fun _ hn ↦ ⟨U, hUS, hn⟩

/-- The open sets are the sets in which every point has `𝒰`-many flips. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ := Iff.rfl

/-- Flipping the `n`-th term negates it. -/
theorem flip_apply_self (n : ℕ) (x : Space) : flip n x n = !x n := ite_eq_left rfl

/-- Flipping the `n`-th term leaves the other terms unchanged. -/
theorem flip_apply_of_ne {n k : ℕ} (h : k ≠ n) (x : Space) : flip n x k = x k := ite_eq_right h

/-- Flipping a term changes the sequence. -/
theorem flip_ne (n : ℕ) (x : Space) : flip n x ≠ x := fun h ↦ by
  have := congrFun h n
  rw [flip_apply_self] at this
  cases hx : x n <;> simp_all

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    intro x hx
    by_contra h
    have hA : {n | flip n x ∈ (closure U)ᶜ} ∈ hyperfilter ℕ :=
      (Ultrafilter.compl_mem_iff_notMem).2 h
    by_cases hxU : x ∈ U
    · exact h (mem_of_superset (isOpen_iff.1 hU x hxU) fun n hn ↦ subset_closure hn)
    · have hV : IsOpen (insert x (closure U)ᶜ) := by
        intro y hy
        rcases hy with rfl | hy
        · exact mem_of_superset hA fun n hn ↦ Or.inr hn
        · exact mem_of_superset (isOpen_iff.1 isClosed_closure.isOpen_compl y hy)
            fun n hn ↦ Or.inr hn
      obtain ⟨z, hz, hzU⟩ := mem_closure_iff.1 hx _ hV (mem_insert x _)
      rcases hz with rfl | hz
      · exact hxU hzU
      · exact hz (subset_closure hzU)

/-- Termwise addition modulo `2` of a fixed sequence. -/
def translateFun (h x : Space) : Space := fun k ↦ xor (x k) (h k)

/-- Termwise addition commutes with flips. -/
theorem translateFun_flip (h : Space) (n : ℕ) (x : Space) :
    translateFun h (flip n x) = flip n (translateFun h x) := by
  funext k
  by_cases hk : k = n
  · subst hk
    simp only [translateFun, flip_apply_self]
    cases x k <;> cases h k <;> rfl
  · simp only [translateFun, flip_apply_of_ne hk]

/-- Termwise addition of a fixed sequence is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := by
  intro x
  funext k
  simp only [translateFun, Bool.bne_self_right]

/-- Termwise addition of a fixed sequence is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU x hx ↦ ?_
  refine mem_of_superset (isOpen_iff.1 hU _ hx) fun n hn ↦ ?_
  change translateFun h (flip n x) ∈ U
  rw [translateFun_flip]
  exact hn

/-- Termwise addition modulo `2` of a fixed sequence, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

/-- The homeomorphism `translate h` is termwise addition of `h`. -/
theorem translate_apply (h x : Space) : translate h x = translateFun h x := rfl

/-- The translations act transitively, so the space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space where
  out x y := ⟨translate (translateFun x y), by
    rw [translate_apply]
    funext k
    simp only [translateFun]
    cases x k <;> cases y k <;> rfl⟩

/-- The sequences with a prescribed `k`-th term form an open set. -/
theorem isOpen_setOf_apply_eq (k : ℕ) (b : Bool) : IsOpen {x : Space | x k = b} := by
  intro x hx
  refine mem_of_superset (compl_mem_hyperfilter_of_finite (finite_singleton k)) fun n hn ↦ ?_
  change flip n x k = b
  rw [flip_apply_of_ne (Ne.symm hn)]
  exact hx

/-- The sequences with a prescribed `k`-th term form a clopen set. -/
theorem isClopen_setOf_apply_eq (k : ℕ) (b : Bool) : IsClopen {x : Space | x k = b} := by
  refine ⟨⟨?_⟩, isOpen_setOf_apply_eq k b⟩
  have : {x : Space | x k = b}ᶜ = {x : Space | x k = !b} := by
    ext x
    cases b <;> simp
  rw [this]
  exact isOpen_setOf_apply_eq k (!b)

/-- Two distinct sequences are separated by a clopen coordinate set. -/
instance : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, x k ≠ y k := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  exact ⟨{z : Space | z k = x k}, isClopen_setOf_apply_eq k (x k), rfl, fun h ↦ hk h.symm⟩

/-- No point is isolated. -/
theorem not_isOpen_singleton (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro h
  have h1 := isOpen_iff.1 h x rfl
  have h2 : {n | flip n x ∈ ({x} : Set Space)} = ∅ :=
    eq_empty_of_forall_notMem fun n hn ↦ flip_ne n x hn
  rw [h2] at h1
  exact (hyperfilter ℕ).empty_notMem h1

/-- The constant sequence `false`. -/
def zero : Space := fun _ ↦ false

/-- The space is not locally connected: otherwise components would be open, hence points. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro _
  have h : IsOpen (connectedComponent zero) := isOpen_connectedComponent
  rw [connectedComponent_eq_singleton] at h
  exact not_isOpen_singleton _ h

end TopologyByExample.FlipUltrafilterSequences

end
end _Consolidated_006
