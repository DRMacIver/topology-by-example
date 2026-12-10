/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2343

/-!
# TBE-OP-4160: an open homomorphic image of a `G_δ`-preserving group need not be one

We disprove `ArhangelskiiTkachenkoGroups1.At164OpenHomImageGDeltaPreservingGroup`, Open Problem
1.6.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), p. 61:
a continuous open homomorphic image of a `G_δ`-preserving Hausdorff topological group need not be
`G_δ`-preserving. The printed wording was checked against the book.

The book itself contains the ingredients of a negative answer: by its Corollary 7.6.19 every
topological group is a quotient of a group of countable pseudocharacter (and such groups are
`G_δ`-preserving), while by Proposition 6.2.1 and Corollary 6.2.9 a `G_δ`-preserving Lindelöf
`P`-group is discrete. The same overall route was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra). We do not formalize Corollary 7.6.19 (whose proof uses free topological groups);
for one specific `P`-group a direct construction suffices.

* `F` is the group of finitely supported functions `ω₁ → ℤ/3`, topologized by the open subgroups
  `level α` of functions vanishing below `α`. It is a Hausdorff topological group and a `P`-space
  (countable sets of countable ordinals are bounded), so its `G_δ` sets are open. The open sets
  `leadSet 1` and `leadSet 2` of functions whose first nonzero value is `1`, respectively `2`, are
  disjoint and both accumulate at `0`; hence the closure of `leadSet 1` contains no `G_δ`
  neighbourhood of `0`, and `F` is not `G_δ`-preserving.
* `G = ℕ →₀ F`, topologized by the open subgroups `block k α` of sequences with all terms in
  `level α` and the first `k` terms zero. The intersection of the `block k α` over `k` is trivial,
  so points of `G` are `G_δ` and `G` is `G_δ`-preserving. The summation homomorphism
  `σ : G → F` is continuous, surjective and open, since `σ (block k α) = level α` (witnessed by the
  sequences with a single nonzero term at position `k`).

This construction is the agents' own, a group version of the device of Lemma 7.6.17 of the book
(an extra coordinate in `ℕ` whose tail is forced to vanish); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal Function Finsupp
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4160

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)
open TopologyByExample.OpenProblems.Solutions.TbeOp2343 (isOpen_biInter_of_isPSpace)

/-! ### Facts about `ω₁` -/

instance : Nonempty Omega1 :=
  Cardinal.mk_ne_zero_iff.1 (by rw [mk_omega1]; exact (aleph_pos 1).ne')

/-- Every sequence in `ω₁` has a strict upper bound. -/
theorem exists_upper_bound_nat (s : ℕ → Omega1) : ∃ b : Omega1, ∀ n, s n < b := by
  have huncount : ¬ (univ : Set Omega1).Countable := by
    intro h
    have : Countable Omega1 := countable_univ_iff.1 h
    have h1 : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [mk_omega1] at h1
    exact absurd h1 (not_le.2 aleph0_lt_aleph_one)
  have hc : (⋃ n, Iic (s n)).Countable := countable_iUnion fun n ↦ by
    rw [← insert_Iio]
    exact (countable_Iio_omega1 _).insert _
  obtain ⟨b, hb⟩ : (⋃ n, Iic (s n))ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact huncount (h ▸ hc)
  refine ⟨b, fun n ↦ ?_⟩
  by_contra hn
  exact hb (mem_iUnion.2 ⟨n, not_lt.1 hn⟩)

instance : NoMaxOrder Omega1 where
  exists_gt a := by
    obtain ⟨b, hb⟩ := exists_upper_bound_nat fun _ ↦ a
    exact ⟨b, hb 0⟩

/-! ### The `P`-group `F` -/

/-- The underlying group of the `P`-group: finitely supported functions `ω₁ → ℤ/3`. -/
abbrev F : Type := Omega1 →₀ ZMod 3

/-- The subgroup of functions vanishing below `α`. -/
def level (α : Omega1) : AddSubgroup F where
  carrier := {f | ∀ β < α, f β = 0}
  add_mem' := fun {f g} hf hg β hβ ↦ by simp [hf β hβ, hg β hβ]
  zero_mem' := fun _ _ ↦ rfl
  neg_mem' := fun {f} hf β hβ ↦ by simp [hf β hβ]

theorem mem_level {α : Omega1} {f : F} : f ∈ level α ↔ ∀ β < α, f β = 0 := Iff.rfl

theorem level_anti {α γ : Omega1} (h : α ≤ γ) : level γ ≤ level α :=
  fun _ hf β hβ ↦ hf β (hβ.trans_le h)

theorem single_mem_level (α : Omega1) (c : ZMod 3) : single α c ∈ level α :=
  fun β hβ ↦ by simp [hβ.ne']

/-- The filter basis of the subgroups `level α`. -/
@[instance_reducible]
def basisF : AddGroupFilterBasis F :=
  addGroupFilterBasisOfComm (range fun α ↦ (level α : Set F)) (range_nonempty _)
    (by
      rintro _ _ ⟨α, rfl⟩ ⟨γ, rfl⟩
      exact ⟨_, ⟨max α γ, rfl⟩, subset_inter (fun x hx ↦ level_anti (le_max_left α γ) hx)
        (fun x hx ↦ level_anti (le_max_right α γ) hx)⟩)
    (by rintro _ ⟨α, rfl⟩; exact (level α).zero_mem)
    (by
      rintro _ ⟨α, rfl⟩
      exact ⟨_, ⟨α, rfl⟩, by rintro _ ⟨x, hx, y, hy, rfl⟩; exact (level α).add_mem hx hy⟩)
    (by rintro _ ⟨α, rfl⟩; exact ⟨_, ⟨α, rfl⟩, fun x hx ↦ (level α).neg_mem hx⟩)

/-- The topology of `F`, generated by the subgroups `level α`. -/
local instance topF : TopologicalSpace F := basisF.topology

local instance : IsTopologicalAddGroup F := basisF.isTopologicalAddGroup

theorem mem_nhdsF {x : F} {s : Set F} : s ∈ 𝓝 x ↔ ∃ α, ∀ y ∈ level α, x + y ∈ s := by
  refine (basisF.nhds_hasBasis x).mem_iff.trans ⟨?_, ?_⟩
  · rintro ⟨_, ⟨α, rfl⟩, hs⟩
    exact ⟨α, fun y hy ↦ hs ⟨y, hy, rfl⟩⟩
  · rintro ⟨α, hα⟩
    exact ⟨_, ⟨α, rfl⟩, by rintro _ ⟨y, hy, rfl⟩; exact hα y hy⟩

theorem t2Space_F : T2Space F := by
  refine IsTopologicalAddGroup.t2Space_of_zero_sep fun f hf ↦ ?_
  obtain ⟨β, hβ⟩ : ∃ β, f β ≠ 0 := by
    by_contra h
    push Not at h
    exact hf (Finsupp.ext h)
  obtain ⟨α, hα⟩ := exists_gt β
  exact ⟨level α, mem_nhdsF.2 ⟨α, fun y hy ↦ by simpa using hy⟩, fun hf' ↦ hβ (hf' β hα)⟩

theorem isPSpace_F : IsPSpace F := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have h : ∀ n, ∃ α, ∀ y ∈ level α, x + y ∈ U n :=
    fun n ↦ mem_nhdsF.1 ((hU n).mem_nhds (mem_iInter.1 hx n))
  choose a ha using h
  obtain ⟨b, hb⟩ := exists_upper_bound_nat a
  exact mem_nhdsF.2 ⟨b, fun y hy ↦ mem_iInter.2 fun n ↦ ha n y (level_anti (hb n).le hy)⟩

/-- In a `P`-space every `G_δ` set is open. -/
theorem isOpen_of_isGδ {X : Type*} [TopologicalSpace X] (hP : IsPSpace X) {s : Set X}
    (hs : IsGδ s) : IsOpen s := by
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  rw [sInter_eq_biInter]
  exact isOpen_biInter_of_isPSpace hP hTc hTo

/-- The functions whose first nonzero value is `c`. -/
def leadSet (c : ZMod 3) : Set F := {f | ∃ β, f β = c ∧ ∀ γ < β, f γ = 0}

theorem isOpen_leadSet (c : ZMod 3) : IsOpen (leadSet c) := by
  rw [isOpen_iff_mem_nhds]
  rintro f ⟨β, hβ, hlt⟩
  obtain ⟨α, hα⟩ := exists_gt β
  exact mem_nhdsF.2 ⟨α, fun y hy ↦ ⟨β, by simp [hβ, hy β hα],
    fun γ hγ ↦ by simp [hlt γ hγ, hy γ (hγ.trans hα)]⟩⟩

theorem single_mem_leadSet (α : Omega1) (c : ZMod 3) : single α c ∈ leadSet c :=
  ⟨α, by simp, fun γ hγ ↦ by simp [hγ.ne']⟩

theorem disjoint_leadSet : Disjoint (leadSet 1) (leadSet 2) := by
  refine disjoint_left.2 ?_
  rintro f ⟨β₁, h₁, hlt₁⟩ ⟨β₂, h₂, hlt₂⟩
  rcases lt_trichotomy β₁ β₂ with h | rfl | h
  · rw [hlt₂ β₁ h] at h₁
    exact absurd h₁ (by decide)
  · rw [h₁] at h₂
    exact absurd h₂ (by decide)
  · rw [hlt₁ β₂ h] at h₂
    exact absurd h₂ (by decide)

/-- `F` is not `G_δ`-preserving. -/
theorem not_isGDeltaPreserving_F : ¬ IsGDeltaPreserving F := by
  intro h
  have h0 : (0 : F) ∈ closure (⋃₀ {leadSet 1}) := by
    rw [sUnion_singleton, mem_closure_iff]
    intro o ho h0
    obtain ⟨α, hα⟩ := mem_nhdsF.1 (ho.mem_nhds h0)
    exact ⟨single α 1, by simpa using hα _ (single_mem_level α 1), single_mem_leadSet α 1⟩
  obtain ⟨P, hPδ, h0P, hPcl⟩ :=
    h {leadSet 1} 0 (by rintro U rfl; exact (isOpen_leadSet 1).isGδ) h0
  rw [sUnion_singleton] at hPcl
  obtain ⟨α, hα⟩ := mem_nhdsF.1 ((isOpen_of_isGδ isPSpace_F hPδ).mem_nhds h0P)
  have h2 : single α 2 ∈ closure (leadSet 1) :=
    hPcl (by simpa using hα _ (single_mem_level α 2))
  obtain ⟨f, hf2, hf1⟩ := mem_closure_iff.1 h2 _ (isOpen_leadSet 2) (single_mem_leadSet α 2)
  exact disjoint_left.1 disjoint_leadSet hf1 hf2

/-! ### The group `G` with `G_δ` points -/

/-- The underlying group of the covering group: finitely supported sequences in `F`. -/
abbrev G : Type := ℕ →₀ F

/-- Sequences with all terms in `level α` and the first `k` terms zero. -/
def block (k : ℕ) (α : Omega1) : AddSubgroup G where
  carrier := {g | (∀ n, g n ∈ level α) ∧ ∀ n < k, g n = 0}
  add_mem' := fun {f g} hf hg ↦
    ⟨fun n ↦ by simpa using (level α).add_mem (hf.1 n) (hg.1 n),
      fun n hn ↦ by simp [hf.2 n hn, hg.2 n hn]⟩
  zero_mem' := ⟨fun _ ↦ (level α).zero_mem, fun _ _ ↦ rfl⟩
  neg_mem' := fun {g} hg ↦
    ⟨fun n ↦ by simpa using (level α).neg_mem (hg.1 n), fun n hn ↦ by simp [hg.2 n hn]⟩

theorem block_anti {k k' : ℕ} {α α' : Omega1} (hk : k ≤ k') (hα : α ≤ α') :
    block k' α' ≤ block k α :=
  fun _ hg ↦ ⟨fun n ↦ level_anti hα (hg.1 n), fun n hn ↦ hg.2 n (hn.trans_le hk)⟩

theorem single_mem_block {k : ℕ} {α : Omega1} {y : F} (hy : y ∈ level α) :
    single k y ∈ block k α := by
  refine ⟨fun n ↦ ?_, fun n hn ↦ by simp [hn.ne']⟩
  rw [single_apply]
  split_ifs
  · exact hy
  · exact (level α).zero_mem

/-- The filter basis of the subgroups `block k α`. -/
@[instance_reducible]
def basisG : AddGroupFilterBasis G :=
  addGroupFilterBasisOfComm (range fun p : ℕ × Omega1 ↦ (block p.fst p.snd : Set G))
    (range_nonempty _)
    (by
      rintro _ _ ⟨⟨k, α⟩, rfl⟩ ⟨⟨k', α'⟩, rfl⟩
      exact ⟨_, ⟨(max k k', max α α'), rfl⟩,
        subset_inter (fun x hx ↦ block_anti (le_max_left k k') (le_max_left α α') hx)
          (fun x hx ↦ block_anti (le_max_right k k') (le_max_right α α') hx)⟩)
    (by rintro _ ⟨p, rfl⟩; exact (block p.fst p.snd).zero_mem)
    (by
      rintro _ ⟨p, rfl⟩
      exact ⟨_, ⟨p, rfl⟩, by
        rintro _ ⟨x, hx, y, hy, rfl⟩; exact (block p.fst p.snd).add_mem hx hy⟩)
    (by rintro _ ⟨p, rfl⟩; exact ⟨_, ⟨p, rfl⟩, fun x hx ↦ (block p.fst p.snd).neg_mem hx⟩)

/-- The topology of `G`, generated by the subgroups `block k α`. -/
local instance topG : TopologicalSpace G := basisG.topology

local instance : IsTopologicalAddGroup G := basisG.isTopologicalAddGroup

theorem mem_nhdsG {x : G} {s : Set G} : s ∈ 𝓝 x ↔ ∃ k α, ∀ y ∈ block k α, x + y ∈ s := by
  refine (basisG.nhds_hasBasis x).mem_iff.trans ⟨?_, ?_⟩
  · rintro ⟨_, ⟨⟨k, α⟩, rfl⟩, hs⟩
    exact ⟨k, α, fun y hy ↦ hs ⟨y, hy, rfl⟩⟩
  · rintro ⟨k, α, hα⟩
    exact ⟨_, ⟨(k, α), rfl⟩, by rintro _ ⟨y, hy, rfl⟩; exact hα y hy⟩

theorem t2Space_G : T2Space G := by
  refine IsTopologicalAddGroup.t2Space_of_zero_sep fun g hg ↦ ?_
  obtain ⟨n, hn⟩ : ∃ n, g n ≠ 0 := by
    by_contra h
    push Not at h
    exact hg (Finsupp.ext h)
  let α₀ : Omega1 := Classical.arbitrary _
  exact ⟨block (n + 1) α₀, mem_nhdsG.2 ⟨n + 1, α₀, fun y hy ↦ by simpa using hy⟩,
    fun hg' ↦ hn (hg'.2 n (Nat.lt_succ_self n))⟩

theorem isGδ_singleton_G (g : G) : IsGδ ({g} : Set G) := by
  let α₀ : Omega1 := Classical.arbitrary _
  have h : ({g} : Set G) = ⋂ k : ℕ, {h : G | ∀ n < k, h n = g n} := by
    ext h
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    refine ⟨by rintro rfl _ _ _; rfl, fun H ↦ Finsupp.ext fun n ↦ H (n + 1) n (Nat.lt_succ_self n)⟩
  rw [h]
  refine IsGδ.iInter_of_isOpen fun k ↦ isOpen_iff_mem_nhds.2 fun h hh ↦ ?_
  exact mem_nhdsG.2 ⟨k, α₀, fun y hy n hn ↦ by simp [hh n hn, hy.2 n hn]⟩

theorem isGDeltaPreserving_G : IsGDeltaPreserving G :=
  fun _ x _ hx ↦ ⟨{x}, isGδ_singleton_G x, rfl, singleton_subset_iff.2 hx⟩

/-- The summation homomorphism `G → F`. -/
def σ : G →+ F := Finsupp.liftAddHom fun _ ↦ AddMonoidHom.id F

theorem σ_single (k : ℕ) (y : F) : σ (single k y) = y := by
  simp [σ]

theorem σ_mem_level {g : G} {α : Omega1} (hg : ∀ n, g n ∈ level α) : σ g ∈ level α := by
  rw [σ, liftAddHom_apply]
  exact AddSubmonoidClass.finsuppSum_mem _ _ _ fun n _ ↦ hg n

theorem continuous_σ : Continuous σ := by
  refine continuous_of_continuousAt_zero σ fun s hs ↦ ?_
  obtain ⟨α, hα⟩ := mem_nhdsF.1 hs
  refine mem_map.2 (mem_nhdsG.2 ⟨0, α, fun y hy ↦ ?_⟩)
  simpa using hα (σ y) (σ_mem_level hy.1)

theorem isOpenMap_σ : IsOpenMap σ := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨k, α, hk⟩ := mem_nhdsG.1 (hU.mem_nhds hg)
  exact mem_nhdsF.2 ⟨α, fun y hy ↦ ⟨g + single k y, hk _ (single_mem_block hy),
    by rw [map_add, σ_single]⟩⟩

theorem surjective_σ : Surjective σ := fun y ↦ ⟨single 0 y, σ_single 0 y⟩

/-- **TBE-OP-4160** (Arhangel'skii–Tkachenko, Open Problem 1.6.4): a continuous open homomorphic
image of a `G_δ`-preserving Hausdorff topological group need not be `G_δ`-preserving. -/
theorem disproved : ¬ At164OpenHomImageGDeltaPreservingGroup := by
  intro h
  have : T2Space (Multiplicative G) := t2Space_G
  have : T2Space (Multiplicative F) := t2Space_F
  exact not_isGDeltaPreserving_F
    (h (Multiplicative G) (Multiplicative F) (AddMonoidHom.toMultiplicative σ) inferInstance
      inferInstance isGDeltaPreserving_G inferInstance inferInstance continuous_σ isOpenMap_σ
      surjective_σ)

end TopologyByExample.OpenProblems.Solutions.TbeOp4160
