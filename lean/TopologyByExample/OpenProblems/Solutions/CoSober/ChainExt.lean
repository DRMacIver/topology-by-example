/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CoSober.Basic

/-!
# The infinite-chain extension of a seed space

This file formalizes §§4–8 of Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces*
(arXiv:2611.01531, an unrefereed preprint, read directly), for an abstract seed space.

Let `Z` be a compact `T₁` KC space in which any two nonempty open sets meet, with at least two
points, and fix `z₀ : Z`. The carrier `ChainExt Z z₀` is `Z ⊕ ℕ`: the old points `mu z₀ z` and
the chain points `pt z₀ n`. A set `O` is open when (conditions (E1)–(E4) of the preprint)

* its old trace `U = {z | mu z₀ z ∈ O}` is open in `Z`;
* its set of levels `{n | pt z₀ n ∈ O}` is an upper set of `ℕ`;
* if `z₀ ∈ U` then every chain point lies in `O`;
* if some chain point lies in `O`, then `U` is nonempty and `Z \ (U ∪ {z₀})` is compact.

Main results:

* `ChainExt.isEmbedding_mu`: `mu z₀` is an embedding (Lemma 4.2), with continuous left inverse
  `proj z₀` sending every chain point to `z₀`.
* `ChainExt.specLe_mu_iff_of_ne`, `specLe_mu_z₀_iff`, `specLe_pt_iff`: the specialization order
  (Proposition 5.1); the space is `T₀` (Corollary 5.2).
* `ChainExt.kernel`: the map `mu z₀ ∘ proj z₀` is continuous, idempotent and below the identity in
  the specialization order (Proposition 5.3), and its range is the range of `mu z₀`.
* `ChainExt.isCoSoberSpace`: if moreover every proper nonempty compact `k`-irreducible subset of
  `Z` is a singleton, then `ChainExt Z z₀` is co-sober (Theorem 7.1).
* `ChainExt.not_isCoSoberSpace_range_kernel`: the range of the kernel operator is homeomorphic to
  `Z`, so it is not co-sober when `Z` is not (Theorem 8.1).

The proof of co-sobriety follows the preprint: the projection of a `k`-irreducible compact saturated
set is `k`-irreducible (using the KC property), a set with full projection is either the whole
space or one of the sets `P n`, and these decompose as `D ∪ P 0` and `T n ∪ P (n + 1)`; otherwise
the projection is a single point and the set is a point saturation. We do not prove compactness
of the whole space, which the argument does not need.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober

open SpmAndArxivSurveys

/-- The carrier of the chain extension: the seed space `Z` (old points) together with a chain of
new points indexed by `ℕ`; the distinguished old point `z₀` is a parameter of the topology. -/
def ChainExt (Z : Type*) (_z₀ : Z) : Type _ := Z ⊕ ℕ

namespace ChainExt

variable {Z : Type*} (z₀ : Z)

/-- The old point corresponding to `z : Z`. -/
abbrev mu (z : Z) : ChainExt Z z₀ := Sum.inl z

/-- The `n`-th chain point. -/
abbrev pt (n : ℕ) : ChainExt Z z₀ := Sum.inr n

/-- The set of old points over `U` together with the chain points with levels in `A`. -/
def mk (U : Set Z) (A : Set ℕ) : Set (ChainExt Z z₀) := {y | Sum.elim (· ∈ U) (· ∈ A) y}

@[simp] theorem mu_mem_mk {U : Set Z} {A : Set ℕ} {z : Z} : mu z₀ z ∈ mk z₀ U A ↔ z ∈ U :=
  Iff.rfl

@[simp] theorem pt_mem_mk {U : Set Z} {A : Set ℕ} {n : ℕ} : pt z₀ n ∈ mk z₀ U A ↔ n ∈ A :=
  Iff.rfl


/-- The projection onto the seed space, sending every chain point to `z₀`. -/
def proj : ChainExt Z z₀ → Z := Sum.elim id fun _ ↦ z₀

@[simp] theorem proj_mu (z : Z) : proj z₀ (mu z₀ z) = z := rfl

@[simp] theorem proj_pt (n : ℕ) : proj z₀ (pt z₀ n) = z₀ := rfl


/-- The kernel operator collapsing the chain onto `z₀` and fixing the old points. -/
def kernel : ChainExt Z z₀ → ChainExt Z z₀ := fun y ↦ mu z₀ (proj z₀ y)


/-- The kernel operator is idempotent. -/
theorem kernel_kernel (y : ChainExt Z z₀) : kernel z₀ (kernel z₀ y) = kernel z₀ y := rfl


theorem range_kernel : range (kernel z₀) = range (mu z₀ : Z → ChainExt Z z₀) :=
  subset_antisymm (range_subset_iff.mpr fun y ↦ ⟨proj z₀ y, rfl⟩)
    (range_subset_iff.mpr fun z ↦ ⟨mu z₀ z, rfl⟩)


/-- The conditions (E1)–(E4) defining the open sets of the chain extension. -/
structure IsOpenExt [TopologicalSpace Z] (O : Set (ChainExt Z z₀)) : Prop where
  /-- (E1) the old trace is open. -/
  isOpen_trace : IsOpen {z | mu z₀ z ∈ O}
  /-- (E2) the levels form an upper set. -/
  upper : ∀ ⦃m n : ℕ⦄, m ≤ n → pt z₀ m ∈ O → pt z₀ n ∈ O
  /-- (E3) an open set containing `z₀` contains the whole chain. -/
  full : mu z₀ z₀ ∈ O → ∀ n, pt z₀ n ∈ O
  /-- (E4) an open set meeting the chain has nonempty old trace with compact residual set. -/
  residual : ∀ n, pt z₀ n ∈ O →
    {z | mu z₀ z ∈ O}.Nonempty ∧ IsCompact ({z | mu z₀ z ∈ O} ∪ {z₀})ᶜ

variable [TopologicalSpace Z] [PreirreducibleSpace Z]

/-- The topology of the chain extension. -/
instance : TopologicalSpace (ChainExt Z z₀) where
  IsOpen O := IsOpenExt z₀ O
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ trivial, fun _ _ ↦ trivial,
    fun _ _ ↦ ⟨⟨z₀, trivial⟩, by simp⟩⟩
  isOpen_inter O P hO hP := by
    refine ⟨hO.isOpen_trace.inter hP.isOpen_trace,
      fun m n hmn h ↦ ⟨hO.upper hmn h.1, hP.upper hmn h.2⟩,
      fun h n ↦ ⟨hO.full h.1 n, hP.full h.2 n⟩, fun n h ↦ ?_⟩
    obtain ⟨hne₁, hc₁⟩ := hO.residual n h.1
    obtain ⟨hne₂, hc₂⟩ := hP.residual n h.2
    refine ⟨nonempty_preirreducible_inter hO.isOpen_trace hP.isOpen_trace hne₁ hne₂, ?_⟩
    have : ({z | mu z₀ z ∈ O ∩ P} ∪ {z₀})ᶜ =
        ({z | mu z₀ z ∈ O} ∪ {z₀})ᶜ ∪ ({z | mu z₀ z ∈ P} ∪ {z₀})ᶜ := by
      ext z; simp only [mem_compl_iff, mem_union, mem_ofPred_eq, mem_inter_iff,
        mem_singleton_iff]; tauto
    rw [this]
    exact hc₁.union hc₂
  isOpen_sUnion S hS := by
    have htr : {z | mu z₀ z ∈ ⋃₀ S} = ⋃ O ∈ S, {z | mu z₀ z ∈ O} := by
      ext z; simp
    refine ⟨htr ▸ isOpen_biUnion fun O hO ↦ (hS O hO).isOpen_trace, ?_, ?_, ?_⟩
    · rintro m n hmn ⟨O, hO, h⟩
      exact ⟨O, hO, (hS O hO).upper hmn h⟩
    · rintro ⟨O, hO, h⟩ n
      exact ⟨O, hO, (hS O hO).full h n⟩
    · rintro n ⟨O, hO, h⟩
      obtain ⟨⟨z, hz⟩, hc⟩ := (hS O hO).residual n h
      refine ⟨⟨z, ⟨O, hO, hz⟩⟩, ?_⟩
      have hcl : IsClosed {z | mu z₀ z ∈ ⋃₀ S}ᶜ :=
        isClosed_compl_iff.mpr (htr ▸ isOpen_biUnion fun O hO ↦ (hS O hO).isOpen_trace)
      have : ({z | mu z₀ z ∈ ⋃₀ S} ∪ {z₀})ᶜ =
          ({z | mu z₀ z ∈ O} ∪ {z₀})ᶜ ∩ {z | mu z₀ z ∈ ⋃₀ S}ᶜ := by
        ext w
        simp only [mem_compl_iff, mem_union, mem_ofPred_eq, mem_singleton_iff, mem_inter_iff]
        constructor
        · intro hw
          exact ⟨fun h' ↦ hw (h'.elim (fun h'' ↦ Or.inl ⟨O, hO, h''⟩) Or.inr),
            fun h' ↦ hw (Or.inl h')⟩
        · rintro ⟨h₁, h₂⟩ (h' | h')
          · exact h₂ h'
          · exact h₁ (Or.inr h')
      rw [this]
      exact hc.inter_right hcl

theorem isOpen_iff {O : Set (ChainExt Z z₀)} : IsOpen O ↔ IsOpenExt z₀ O := Iff.rfl

/-- A criterion for a set `mk z₀ U A` to be open. -/
theorem isOpen_mk {U : Set Z} {A : Set ℕ} (hU : IsOpen U)
    (hA : ∀ ⦃m n : ℕ⦄, m ≤ n → m ∈ A → n ∈ A) (h₀ : z₀ ∈ U → ∀ n, n ∈ A)
    (hres : A.Nonempty → U.Nonempty ∧ IsCompact (U ∪ {z₀})ᶜ) : IsOpen (mk z₀ U A) :=
  ⟨hU, hA, h₀, fun n hn ↦ hres ⟨n, hn⟩⟩

/-- The old points form a continuous copy of `Z`. -/
theorem continuous_mu : Continuous (mu z₀ : Z → ChainExt Z z₀) :=
  continuous_def.mpr fun _ hO ↦ hO.isOpen_trace

/-- The projection is continuous. -/
theorem continuous_proj [CompactSpace Z] : Continuous (proj z₀ : ChainExt Z z₀ → Z) := by
  refine continuous_def.mpr fun U hU ↦ ⟨hU, fun _ _ _ h ↦ h, fun h _ ↦ h, fun _ h ↦ ⟨⟨z₀, h⟩, ?_⟩⟩
  have : ({z | mu z₀ z ∈ proj z₀ ⁻¹' U} ∪ {z₀})ᶜ = Uᶜ := by
    ext z
    simp only [mem_compl_iff, mem_union, mem_ofPred_eq, mem_preimage, proj_mu,
      mem_singleton_iff, not_or, and_iff_left_iff_imp]
    rintro hz rfl
    exact hz h
  rw [this]
  exact hU.isClosed_compl.isCompact

/-- The old points form an embedded copy of `Z` (Lemma 4.2 of the preprint). -/
theorem isEmbedding_mu [CompactSpace Z] : IsEmbedding (mu z₀ : Z → ChainExt Z z₀) :=
  Function.LeftInverse.isEmbedding (f := proj z₀) (fun _ ↦ rfl) (continuous_proj z₀)
    (continuous_mu z₀)

/-- The open set of the old points other than `z₀` and the chain points of level at least `n`. -/
theorem isOpen_tail [T1Space Z] [Nontrivial Z] (n : ℕ) : IsOpen (mk z₀ {z₀}ᶜ (Ici n)) := by
  refine isOpen_mk z₀ isOpen_compl_singleton (fun m k hmk hm ↦ le_trans hm hmk)
    (fun h ↦ (h rfl).elim) fun _ ↦ ⟨exists_ne z₀, ?_⟩
  simp

/-- The open set of the old points other than `w` and all chain points. -/
theorem isOpen_avoid [T1Space Z] [Nontrivial Z] (w : Z) : IsOpen (mk z₀ {w}ᶜ univ) := by
  refine isOpen_mk z₀ isOpen_compl_singleton (fun _ _ _ _ ↦ trivial) (fun _ _ ↦ trivial)
    fun _ ↦ ⟨exists_ne w, ?_⟩
  refine ((finite_singleton w).subset ?_).isCompact
  intro z hz
  simp only [mem_compl_iff, mem_union, mem_singleton_iff, not_or, not_not] at hz
  exact hz.1

theorem specLe_mu_z₀_pt (n : ℕ) : SpecLe (mu z₀ z₀) (pt z₀ n) :=
  specLe_iff_forall_isOpen.mpr fun _ hO h ↦ hO.full h n

theorem specLe_pt_pt {m n : ℕ} (h : m ≤ n) : SpecLe (pt z₀ m) (pt z₀ n) :=
  specLe_iff_forall_isOpen.mpr fun _ hO h' ↦ hO.upper h h'

/-- Old points are comparable only when equal. -/
theorem specLe_mu_mu_iff [CompactSpace Z] [T1Space Z] {z w : Z} :
    SpecLe (mu z₀ z) (mu z₀ w) ↔ z = w := by
  constructor
  · intro h
    have := specLe_map (continuous_proj z₀) h
    simpa using (specLe_iff_eq.mp this)
  · rintro rfl; exact specLe_refl _

/-- No chain point lies above an old point other than `z₀`, and nothing lies below a chain point
except chain points of lower level. -/
theorem not_specLe_pt_mu [T1Space Z] [Nontrivial Z] (n : ℕ) (w : Z) :
    ¬SpecLe (pt z₀ n) (mu z₀ w) := fun h ↦
  (specLe_iff_forall_isOpen.mp h _ (isOpen_avoid z₀ w) trivial :
    w ∈ ({w}ᶜ : Set Z)) rfl

theorem not_specLe_mu_pt [T1Space Z] {q : Z} (hq : q ≠ z₀) (m : ℕ) :
    ¬SpecLe (mu z₀ q) (pt z₀ m) := fun h ↦
  (specLe_iff_forall_isOpen.mp h (mk z₀ {z₀}ᶜ ∅)
    (isOpen_mk z₀ isOpen_compl_singleton (fun _ _ _ h ↦ h) (fun h ↦ (h rfl).elim)
      fun h ↦ absurd h not_nonempty_empty) hq : m ∈ (∅ : Set ℕ))

theorem specLe_pt_pt_iff [T1Space Z] [Nontrivial Z] {m n : ℕ} :
    SpecLe (pt z₀ n) (pt z₀ m) ↔ n ≤ m := by
  refine ⟨fun h ↦ ?_, specLe_pt_pt z₀⟩
  by_contra hmn
  have := specLe_iff_forall_isOpen.mp h _ (isOpen_tail z₀ n) (le_refl n)
  exact hmn this

/-- The saturation of an old point other than `z₀` is a singleton. -/
theorem specLe_mu_iff_of_ne [CompactSpace Z] [T1Space Z] {q : Z} (hq : q ≠ z₀) {y : ChainExt Z z₀} :
    SpecLe (mu z₀ q) y ↔ y = mu z₀ q := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ specLe_refl _⟩
  rcases y with w | m
  · exact congrArg Sum.inl ((specLe_mu_mu_iff z₀).mp h).symm
  · exact (not_specLe_mu_pt z₀ hq m h).elim

/-- The saturation of `z₀` consists of `z₀` and the chain. -/
theorem specLe_mu_z₀_iff [CompactSpace Z] [T1Space Z] {y : ChainExt Z z₀} :
    SpecLe (mu z₀ z₀) y ↔ y = mu z₀ z₀ ∨ ∃ m, y = pt z₀ m := by
  constructor
  · intro h
    rcases y with w | m
    · exact Or.inl (congrArg Sum.inl ((specLe_mu_mu_iff z₀).mp h).symm)
    · exact Or.inr ⟨m, rfl⟩
  · rintro (rfl | ⟨m, rfl⟩)
    · exact specLe_refl _
    · exact specLe_mu_z₀_pt z₀ m

/-- The saturation of a chain point is the tail of the chain above it. -/
theorem specLe_pt_iff [T1Space Z] [Nontrivial Z] {n : ℕ} {y : ChainExt Z z₀} :
    SpecLe (pt z₀ n) y ↔ ∃ m, n ≤ m ∧ y = pt z₀ m := by
  constructor
  · intro h
    rcases y with w | m
    · exact (not_specLe_pt_mu z₀ n w h).elim
    · exact ⟨m, (specLe_pt_pt_iff z₀).mp h, rfl⟩
  · rintro ⟨m, hm, rfl⟩
    exact specLe_pt_pt z₀ hm

/-- The chain extension is `T₀` (Corollary 5.2 of the preprint). -/
instance [CompactSpace Z] [T1Space Z] [Nontrivial Z] : T0Space (ChainExt Z z₀) := by
  rw [t0Space_iff_inseparable]
  intro x y h
  rw [inseparable_iff_specializes_and] at h
  have h₁ : SpecLe y x := specLe_iff_specializes.mpr h.1
  have h₂ : SpecLe x y := specLe_iff_specializes.mpr h.2
  rcases x with z | n
  · by_cases hz : z = z₀
    · subst z
      rcases (specLe_mu_z₀_iff z₀).mp h₂ with h' | ⟨m, rfl⟩
      · exact h'.symm
      · exact (not_specLe_pt_mu z₀ m z₀ h₁).elim
    · exact ((specLe_mu_iff_of_ne z₀ hz).mp h₂).symm
  · obtain ⟨m, hnm, rfl⟩ := (specLe_pt_iff z₀).mp h₂
    obtain ⟨k, hmk, hk⟩ := (specLe_pt_iff z₀).mp h₁
    cases hk
    exact congrArg Sum.inr (le_antisymm hnm hmk)

/-- The sets `P n`: the old points other than `z₀` and the chain from level `n` on. -/
def P (n : ℕ) : Set (ChainExt Z z₀) := mk z₀ {z₀}ᶜ (Ici n)

theorem isSaturatedSet_P [CompactSpace Z] [T1Space Z] [Nontrivial Z] (n : ℕ) :
    IsSaturatedSet (P z₀ n) := by
  rw [isSaturatedSet_iff]
  rintro (q | k) hx y hy
  · have hq : q ≠ z₀ := hx
    rw [(specLe_mu_iff_of_ne z₀ hq).mp hy]; exact hx
  · obtain ⟨m, hkm, rfl⟩ := (specLe_pt_iff z₀).mp hy
    exact le_trans (show n ≤ k from hx) hkm

/-- The sets `P n` are compact (Lemma 6.1 of the preprint). -/
theorem isCompact_P (n : ℕ) : IsCompact (P z₀ n) := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show pt z₀ n ∈ P z₀ n from le_refl n))
  obtain ⟨-, hc⟩ := (hU i).residual n hi
  have hC : IsCompact (mu z₀ '' ({z | mu z₀ z ∈ U i} ∪ {z₀})ᶜ) := hc.image (continuous_mu z₀)
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hU (by
    rintro _ ⟨z, hz, rfl⟩
    simp only [mem_compl_iff, mem_union, mem_ofPred_eq, mem_singleton_iff, not_or] at hz
    exact hcov (show z ∈ ({z₀}ᶜ : Set Z) from hz.2))
  classical
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  rw [Finset.set_biUnion_insert]
  rcases y with z | m
  · by_cases hz : mu z₀ z ∈ U i
    · exact Or.inl hz
    · refine Or.inr (ht ⟨z, ?_, rfl⟩)
      simp only [mem_compl_iff, mem_union, mem_ofPred_eq, mem_singleton_iff, not_or]
      exact ⟨hz, hy⟩
  · exact Or.inl ((hU i).upper (show n ≤ m from hy) hi)

/-- `P n` is the union of the saturation of the `n`-th chain point and `P (n + 1)`. -/
theorem P_eq_union [T1Space Z] [Nontrivial Z] (n : ℕ) :
    P z₀ n = {y | SpecLe (pt z₀ n) y} ∪ P z₀ (n + 1) := by
  ext y
  rcases y with z | m
  · simp only [P, mu_mem_mk, specLe_pt_iff]
    constructor
    · exact Or.inr
    · rintro (⟨m, -, h⟩ | h)
      · cases h
      · exact h
  · simp only [P, pt_mem_mk, mem_Ici, specLe_pt_iff]
    constructor
    · intro h
      rcases h.lt_or_eq with h | rfl
      · exact Or.inr h
      · exact Or.inl ⟨_, le_rfl, rfl⟩
    · rintro (⟨k, hk, h⟩ | h)
      · cases h; exact hk
      · exact (Nat.le_succ n).trans h

/-- The whole space is the union of the saturation of `z₀` and `P 0`. -/
theorem univ_eq_union : (univ : Set (ChainExt Z z₀)) = {y | SpecLe (mu z₀ z₀) y} ∪ P z₀ 0 := by
  refine (eq_univ_of_forall fun y ↦ ?_).symm
  rcases y with z | m
  · by_cases hz : z = z₀
    · subst hz; exact Or.inl (specLe_refl _)
    · exact Or.inr hz
  · exact Or.inr (Nat.zero_le m)

/-- The projection of a `k`-irreducible compact saturated set is `k`-irreducible. -/
theorem isKIrr_image_proj [CompactSpace Z] [T1Space Z] [KCSpace Z] {S : Set (ChainExt Z z₀)}
    (hc : IsCompact S)
    (hsat : IsSaturatedSet S) (hirr : IsKIrr S) : IsKIrr (proj z₀ '' S) := by
  intro A B hA hcA _ hB hcB _ hAB
  have hpre : ∀ C : Set Z, C.Nonempty → IsCompact C → C ⊆ proj z₀ '' S →
      (S ∩ proj z₀ ⁻¹' C).Nonempty ∧ IsCompact (S ∩ proj z₀ ⁻¹' C) ∧
        IsSaturatedSet (S ∩ proj z₀ ⁻¹' C) := by
    intro C hC hcC hCS
    obtain ⟨c, hc'⟩ := hC
    obtain ⟨s, hs, rfl⟩ := hCS hc'
    exact ⟨⟨s, hs, hc'⟩, hc.inter_right ((KCSpace.isClosed_of_isCompact C hcC).preimage
      (continuous_proj z₀)), IsSaturatedSet.inter hsat
        (IsSaturatedSet.preimage (continuous_proj z₀) (isSaturatedSet_of_t1Space C))⟩
  obtain ⟨hA₁, hA₂, hA₃⟩ := hpre A hA hcA (hAB ▸ subset_union_left)
  obtain ⟨hB₁, hB₂, hB₃⟩ := hpre B hB hcB (hAB ▸ subset_union_right)
  have hS : S = (S ∩ proj z₀ ⁻¹' A) ∪ (S ∩ proj z₀ ⁻¹' B) := by
    rw [← inter_union_distrib_left, ← preimage_union, ← hAB]
    exact (inter_eq_left.mpr (subset_preimage_image _ _)).symm
  have himg : ∀ C : Set Z, C ⊆ proj z₀ '' S → S = S ∩ proj z₀ ⁻¹' C → proj z₀ '' S = C := by
    intro C hCS h
    refine subset_antisymm ?_ hCS
    rw [h]
    exact (image_mono inter_subset_right).trans (image_preimage_subset _ _)
  rcases hirr _ _ hA₁ hA₂ hA₃ hB₁ hB₂ hB₃ hS with h | h
  · exact Or.inl (himg A (hAB ▸ subset_union_left) h)
  · exact Or.inr (himg B (hAB ▸ subset_union_right) h)

/-- **Theorem 7.1 of the preprint.** If every proper nonempty compact `k`-irreducible subset of
the seed space is a singleton, the chain extension is co-sober. -/
theorem isCoSoberSpace [CompactSpace Z] [T1Space Z] [Nontrivial Z] [KCSpace Z]
    (hsing : ∀ K : Set Z, K.Nonempty → IsCompact K → K ≠ univ → IsKIrr K → ∃ q, K = {q}) :
    IsCoSoberSpace (ChainExt Z z₀) := by
  classical
  refine ⟨inferInstance, fun S hne hc hsat hirr ↦ ?_⟩
  have hup := isSaturatedSet_iff.mp hsat
  obtain ⟨z₁, hz₁⟩ := exists_ne z₀
  -- the least level of a chain point in `S`
  have hleast : ∀ hN : ∃ m, pt z₀ m ∈ S, ∀ y ∈ S, y ≠ mu z₀ z₀ → (∀ q, q ≠ z₀ → y ≠ mu z₀ q) →
      SpecLe (pt z₀ (Nat.find hN)) y := by
    intro hN y hy h₀ hq
    rcases y with q | m
    · by_cases hqz : q = z₀
      · exact (h₀ (by rw [hqz])).elim
      · exact (hq q hqz rfl).elim
    · exact specLe_pt_pt z₀ (Nat.find_min' hN hy)
  have hmemN : ∀ hN : ∃ m, pt z₀ m ∈ S, pt z₀ (Nat.find hN) ∈ S := fun hN ↦ Nat.find_spec hN
  by_cases hfull : proj z₀ '' S = univ
  · exfalso
    have hold : ∀ q, q ≠ z₀ → mu z₀ q ∈ S := by
      intro q hq
      obtain ⟨s, hs, hsq⟩ := hfull.symm ▸ mem_univ q
      rcases s with w | m
      · cases hsq; exact hs
      · exact (hq hsq.symm).elim
    by_cases h₀ : mu z₀ z₀ ∈ S
    · have hSu : S = univ := by
        refine eq_univ_of_forall fun y ↦ ?_
        rcases y with q | m
        · by_cases hq : q = z₀
          · subst hq; exact h₀
          · exact hold q hq
        · exact hup _ h₀ _ (specLe_mu_z₀_pt z₀ m)
      rcases hirr {y | SpecLe (mu z₀ z₀) y} (P z₀ 0) ⟨_, specLe_refl (mu z₀ z₀)⟩
        (isCompact_specLe _) (isSaturatedSet_specLe _)
        ⟨mu z₀ z₁, hz₁⟩ (isCompact_P z₀ 0) (isSaturatedSet_P z₀ 0)
        (hSu.trans (univ_eq_union z₀)) with h | h
      · have : mu z₀ z₁ ∈ S := hold z₁ hz₁
        rw [h] at this
        rcases (specLe_mu_z₀_iff z₀).mp this with h' | ⟨m, h'⟩
        · exact hz₁ (Sum.inl_injective h')
        · cases h'
      · have : mu z₀ z₀ ∈ P z₀ 0 := h ▸ h₀
        exact this rfl
    · have hN : ∃ m, pt z₀ m ∈ S := by
        obtain ⟨s, hs, hsz⟩ := hfull.symm ▸ mem_univ z₀
        rcases s with w | m
        · have hw : w = z₀ := hsz
          subst w; exact (h₀ hs).elim
        · exact ⟨m, hs⟩
      have hSP : S = P z₀ (Nat.find hN) := by
        ext y
        rcases y with q | m
        · constructor
          · intro hy hq; exact h₀ (by rw [mem_singleton_iff] at hq; rw [← hq]; exact hy)
          · intro hq; exact hold q hq
        · constructor
          · intro hy; exact Nat.find_min' hN hy
          · intro hm; exact hup _ (hmemN hN) _ (specLe_pt_pt z₀ hm)
      rcases hirr {y | SpecLe (pt z₀ (Nat.find hN)) y} (P z₀ (Nat.find hN + 1))
        ⟨_, specLe_refl (pt z₀ (Nat.find hN))⟩ (isCompact_specLe _)
        (isSaturatedSet_specLe _) ⟨mu z₀ z₁, hz₁⟩ (isCompact_P z₀ _) (isSaturatedSet_P z₀ _)
        (hSP.trans (P_eq_union z₀ _)) with h | h
      · have : mu z₀ z₁ ∈ S := hold z₁ hz₁
        rw [h] at this
        exact not_specLe_pt_mu z₀ _ _ this
      · have : pt z₀ (Nat.find hN) ∈ P z₀ (Nat.find hN + 1) := h ▸ hmemN hN
        exact Nat.not_succ_le_self _ this
  · obtain ⟨q, hq⟩ := hsing _ (hne.image _) (hc.image (continuous_proj z₀)) hfull
      (isKIrr_image_proj z₀ hc hsat hirr)
    have hfib : ∀ y ∈ S, proj z₀ y = q := fun y hy ↦ by
      have := mem_image_of_mem (proj z₀) hy
      rw [hq] at this; exact this
    by_cases hqz : q = z₀
    · subst q
      by_cases h₀ : mu z₀ z₀ ∈ S
      · refine existsUnique_of_eq_specLe (x := mu z₀ z₀) (subset_antisymm (fun y hy ↦ ?_)
          fun y hy ↦ hup _ h₀ _ hy)
        rcases y with w | m
        · have : w = z₀ := hfib _ hy
          subst w; exact specLe_refl _
        · exact specLe_mu_z₀_pt z₀ m
      · have hN : ∃ m, pt z₀ m ∈ S := by
          obtain ⟨y, hy⟩ := hne
          rcases y with w | m
          · have : w = z₀ := hfib _ hy
            subst w; exact (h₀ hy).elim
          · exact ⟨m, hy⟩
        refine existsUnique_of_eq_specLe (x := pt z₀ (Nat.find hN))
          (subset_antisymm (fun y hy ↦ hleast hN y hy ?_ ?_) fun y hy ↦ hup _ (hmemN hN) _ hy)
        · rintro rfl; exact h₀ hy
        · rintro r hr rfl; exact hr (hfib _ hy)
    · refine existsUnique_of_eq_specLe (x := mu z₀ q) (subset_antisymm (fun y hy ↦ ?_) ?_)
      · rcases y with w | m
        · have : w = q := hfib _ hy
          subst w; exact specLe_refl _
        · exact (hqz (hfib _ hy).symm).elim
      · intro y hy
        rw [mem_ofPred_eq, specLe_mu_iff_of_ne z₀ hqz] at hy
        subst hy
        obtain ⟨s, hs⟩ := hne
        rcases s with w | m
        · have : w = q := hfib _ hs
          subst w; exact hs
        · exact (hqz (hfib _ hs).symm).elim

/-- The kernel operator is continuous (Proposition 5.3 of the preprint). -/
theorem continuous_kernel [CompactSpace Z] :
    Continuous (kernel z₀ : ChainExt Z z₀ → ChainExt Z z₀) :=
  (continuous_mu z₀).comp (continuous_proj z₀)

/-- The kernel operator lies below the identity in the specialization order. -/
theorem specLe_kernel (y : ChainExt Z z₀) : SpecLe (kernel z₀ y) y := by
  rcases y with z | n
  · exact specLe_refl _
  · exact specLe_mu_z₀_pt z₀ n

/-- The range of the kernel operator is homeomorphic to the seed space. -/
noncomputable def rangeKernelHomeomorph [CompactSpace Z] : Z ≃ₜ range (kernel z₀) :=
  (isEmbedding_mu z₀).toHomeomorph.trans (Homeomorph.setCongr (range_kernel z₀).symm)

/-- **Theorem 8.1 of the preprint.** If the seed space is not co-sober, neither is the range of the
kernel operator with the subspace topology. -/
theorem not_isCoSoberSpace_range_kernel [CompactSpace Z] (h : ¬IsCoSoberSpace Z) :
    ¬IsCoSoberSpace (range (kernel z₀)) := fun h' ↦
  h (isCoSoberSpace_of_homeomorph (rangeKernelHomeomorph z₀).symm h')

end ChainExt

end TopologyByExample.OpenProblems.Solutions.CoSober
