/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableLineFamily
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences

/-!
# A Noetherian T₁ space whose nonconstant retractions are the identity

The family of countable lines of `CountableLineFamily` gives a topology on its uncountable set of
points. A proper subset is closed if it contains every line that it meets in an infinite set, and
if each of its infinite subsets meets some line in an infinite set. The space is Noetherian, `T₁`,
sequential and strongly Choquet. A retraction of the space is constant or the identity, so all
retracts are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open Cardinal (mk_univ mk_set_le mk_iUnion_le_sum_mk sum_le_sum sum_const lift_id mul_lt_of_lt)
open scoped Cardinal

namespace TopologyByExample.RigidLineSpace

open CountableLines

/-- The family of lines used for the topology. -/
noncomputable def lines : Set (Set Point) := exists_isLineFamily.choose

theorem isLineFamily : IsLineFamily lines := exists_isLineFamily.choose_spec

/-- The condition on proper closed sets. -/
structure Thin (C : Set Point) : Prop where
  /-- A line that meets the set in an infinite set is contained in it. -/
  subset : ∀ L ∈ lines, (L ∩ C).Infinite → L ⊆ C
  /-- An infinite subset meets some line in an infinite set. -/
  exists_line : ∀ T ⊆ C, T.Infinite → ∃ L ∈ lines, (T ∩ L).Infinite

theorem Thin.of_finite {C : Set Point} (h : C.Finite) : Thin C :=
  ⟨fun _ _ hi ↦ (hi (h.subset inter_subset_right)).elim, fun _ hT hi ↦ (hi (h.subset hT)).elim⟩

theorem Thin.union {C D : Set Point} (hC : Thin C) (hD : Thin D) : Thin (C ∪ D) where
  subset L hL hi := by
    rw [inter_union_distrib_left, infinite_union] at hi
    exact hi.elim (fun h ↦ (hC.subset L hL h).trans subset_union_left)
      fun h ↦ (hD.subset L hL h).trans subset_union_right
  exists_line T hT hi := by
    rw [← inter_eq_left.mpr hT, inter_union_distrib_left, infinite_union] at hi
    rcases hi with h | h
    · obtain ⟨L, hL, hLi⟩ := hC.exists_line _ inter_subset_right h
      exact ⟨L, hL, hLi.mono (inter_subset_inter_left _ inter_subset_left)⟩
    · obtain ⟨L, hL, hLi⟩ := hD.exists_line _ inter_subset_right h
      exact ⟨L, hL, hLi.mono (inter_subset_inter_left _ inter_subset_left)⟩

theorem thin_line {L : Set Point} (hL : L ∈ lines) : Thin L where
  subset M hM hi := by
    by_cases h : M = L
    · exact h.subset
    · exact (hi (isLineFamily.finite_inter M hM L hL h)).elim
  exists_line T hT hi := ⟨L, hL, by rwa [inter_eq_left.mpr hT]⟩

theorem Thin.countable {C : Set Point} (hC : Thin C) : C.Countable := by
  have h (n : ℕ) : {x ∈ C | x.1 = n}.Finite := by
    by_contra hi
    obtain ⟨L, hL, hLi⟩ := hC.exists_line _ (sep_subset _ _) hi
    exact hLi ((isLineFamily.finite_level L hL n).subset fun x hx ↦ ⟨hx.2, hx.1.2⟩)
  exact (countable_iUnion fun n ↦ (h n).countable).mono fun x hx ↦
    mem_iUnion.mpr ⟨x.1, (⟨hx, rfl⟩ : x ∈ {y ∈ C | y.1 = x.1})⟩

/-- The space of all points. -/
def Space := Point

instance : Uncountable Space := inferInstanceAs (Uncountable Point)

instance : Nonempty Space := inferInstanceAs (Nonempty Point)

theorem not_countable : ¬Countable Space := not_countable_iff.mpr inferInstance

instance : TopologicalSpace Space :=
  .ofClosed {C : Set Point | C = univ ∨ Thin C} (.inr (.of_finite finite_empty))
    (fun A hA ↦ by
      by_cases h : ∀ C ∈ A, C = univ
      · exact .inl (sInter_eq_univ.mpr h)
      · push Not at h
        obtain ⟨C, hC, hne⟩ := h
        refine .inr ⟨fun L hL hi ↦ subset_sInter fun D hD ↦ ?_, fun T hT ↦ ?_⟩
        · rcases hA hD with rfl | hD'
          · exact subset_univ _
          · exact hD'.subset L hL (hi.mono (inter_subset_inter_right _ (sInter_subset_of_mem hD)))
        · exact ((hA hC).resolve_left hne).exists_line T (hT.trans (sInter_subset_of_mem hC)))
    fun C hC D hD ↦ by
      rcases hC with rfl | hC
      · exact .inl (univ_union _)
      · rcases hD with rfl | hD
        · exact .inl (union_univ _)
        · exact .inr (hC.union hD)

theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Thin C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C : Set Point | C = univ ∨ Thin C} ↔ _
  rw [compl_compl]
  rfl

theorem thin_of_isClosed {C : Set Space} (hC : IsClosed C) (h : C ≠ univ) : Thin C :=
  (isClosed_iff.mp hC).resolve_left h

instance t1Space : T1Space Space :=
  ⟨fun x ↦ isClosed_iff.mpr (.inr (.of_finite (finite_singleton x)))⟩

theorem countable_compl {U : Set Space} (hU : IsOpen U) (h : U.Nonempty) : Uᶜ.Countable :=
  (thin_of_isClosed hU.isClosed_compl fun hc ↦ h.ne_empty (compl_univ_iff.mp hc)).countable

instance noetherianSpace : TopologicalSpace.NoetherianSpace Space := by
  suffices h : WellFoundedLT (TopologicalSpace.Closeds Space) from
    ((TopologicalSpace.noetherianSpace_tfae Space).out 1 2).mpr h
  refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨fun ⟨f, hf⟩ ↦ ?_⟩
  have ha : StrictAnti f := strictAnti_nat_of_succ_lt hf
  choose x hx hx' using fun n ↦ exists_of_ssubset (SetLike.coe_ssubset_coe.mpr (hf n))
  have hxm {n m : ℕ} (h : n ≤ m) : x m ∈ (f n : Set Space) := ha.antitone h (hx m)
  have hinj : Function.Injective x := by
    have key {n m : ℕ} (h : n < m) (he : x n = x m) : False :=
      hx' n (he ▸ hxm (Nat.succ_le_of_lt h))
    exact fun n m he ↦ (lt_trichotomy n m).elim (fun h ↦ (key h he).elim)
      fun h ↦ h.elim id fun h ↦ (key h he.symm).elim
  have h1 : Thin (f 1 : Set Space) :=
    thin_of_isClosed (f 1).isClosed fun h ↦ hx' 0 (h ▸ mem_univ (x 0))
  obtain ⟨L, hL, hi⟩ := h1.exists_line (range fun n ↦ x (n + 1))
    (range_subset_iff.mpr fun n ↦ hxm (Nat.le_add_left 1 n))
    (infinite_range_of_injective fun n m h ↦ Nat.succ_injective (hinj h))
  have hsub (n : ℕ) : L ⊆ (f (n + 1) : Set Space) := by
    have hn : Thin (f (n + 1) : Set Space) :=
      thin_of_isClosed (f _).isClosed fun h ↦ hx' n (h ▸ mem_univ (x n))
    refine hn.subset L hL ((hi.sdiff ((finite_lt_nat (n + 1)).image x)).mono ?_)
    rintro _ ⟨⟨⟨k, rfl⟩, hkL⟩, hk⟩
    exact ⟨hkL, hxm (not_lt.mp fun h ↦ hk ⟨k + 1, h, rfl⟩)⟩
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hi.nonempty
  exact hx' (k + 1) (hsub (k + 1) hk)

/-- An injective sequence converges to a point if it runs through a line containing the point, or
if it meets every line in a finite set. -/
theorem tendsto {u : ℕ → Space} (hu : Function.Injective u) {a : Space}
    (h : ∀ L ∈ lines, (range u ∩ L).Infinite → a ∈ L) (h' : (∃ L ∈ lines, range u ⊆ L) ∨
      ∀ L ∈ lines, (range u ∩ L).Finite) : Tendsto u atTop (𝓝 a) := by
  rw [tendsto_nhds]
  intro U hU haU
  have hC := thin_of_isClosed hU.isClosed_compl fun hc ↦ (hc ▸ mem_univ a : a ∈ Uᶜ) haU
  have hfin : (range u ∩ Uᶜ).Finite := by
    by_contra hi
    rcases h' with ⟨L, hL, hs⟩ | hf
    · have hLi : (L ∩ Uᶜ).Infinite := Infinite.mono (inter_subset_inter_left _ hs) hi
      exact hC.subset L hL hLi (h L hL (by
        rw [inter_eq_left.mpr hs]
        exact infinite_range_of_injective hu)) haU
    · obtain ⟨L, hL, hLi⟩ := hC.exists_line _ inter_subset_right hi
      exact hLi ((hf L hL).subset (inter_subset_inter_left _ inter_subset_left))
  have := hu.tendsto_cofinite.eventually hfin.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at this
  filter_upwards [this] with n hn
  by_contra hnU
  exact hn ⟨mem_range_self n, hnU⟩

theorem sequentialSpace : SequentialSpace Space := by
  refine ⟨fun S hS ↦ isClosed_iff.mpr (or_iff_not_imp_left.mpr fun hne ↦
    ⟨fun L hL hi a ha ↦ ?_, fun T hT hi ↦ ?_⟩)⟩
  · let e := hi.natEmbedding
    have hr : (range fun n ↦ (e n).val) ⊆ L := range_subset_iff.mpr fun n ↦ (e n).property.1
    refine hS (x := fun n ↦ (e n).val) (fun n ↦ (e n).property.2)
      (tendsto (Subtype.val_injective.comp e.injective) (fun M hM hMi ↦ ?_) (.inl ⟨L, hL, hr⟩))
    by_cases h : L = M
    · exact h ▸ ha
    · exact (hMi ((isLineFamily.finite_inter L hL M hM h).subset
        (inter_subset_inter_left _ hr))).elim
  · by_contra! hc
    let e := hi.natEmbedding
    have hr : (range fun n ↦ (e n).val) ⊆ T := range_subset_iff.mpr fun n ↦ (e n).property
    have hf (L) (hL : L ∈ lines) : ((range fun n ↦ (e n).val) ∩ L).Finite :=
      (hc L hL).subset (inter_subset_inter_left _ hr)
    refine hne (eq_univ_of_forall fun a ↦ hS (x := fun n ↦ (e n).val)
      (fun n ↦ hT (e n).property) (tendsto (Subtype.val_injective.comp e.injective)
        (fun M hM hMi ↦ (hMi (hf M hM)).elim) (.inr hf)))

instance preirreducibleSpace : PreirreducibleSpace Space := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  by_contra h
  refine not_countable_univ (((countable_compl hU ⟨x, hx⟩).union
    (countable_compl hV ⟨y, hy⟩)).mono fun z _ ↦ ?_)
  by_contra hz
  simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
  exact h ⟨z, mem_univ z, hz⟩

theorem stronglyChoquetSpace : StronglyChoquetSpace Space := by
  refine StronglyChoquetSpace.tactic (fun _ _ _ _ ↦ True) ?_ ?_
  · intro _ x U hU
    exact ⟨U, hU, Subset.rfl, trivial⟩
  · intro x U hU _ _
    have hc (n : ℕ) : (U n)ᶜ.Countable := by
      obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp (hU n)
      exact (countable_compl hW ⟨_, hxW⟩).mono (compl_subset_compl.mpr hWU)
    by_contra! h
    refine not_countable_univ ((countable_iUnion hc).mono fun z _ ↦ ?_)
    obtain ⟨n, hn⟩ := h z
    exact mem_iUnion.mpr ⟨n, hn⟩

theorem closedRetracts : ClosedRetracts Space := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  by_cases hy : ∃ y ∈ A, f ⁻¹' {y} = univ
  · obtain ⟨y, hyA, hy⟩ := hy
    have : A = {y} := by
      refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.mpr hyA)
      exact (he hx).symm.trans (hy.symm ▸ mem_univ x : x ∈ f ⁻¹' {y})
    exact this ▸ isClosed_singleton
  · push Not at hy
    have hc (y : A) : (f ⁻¹' {y.val}).Countable :=
      (thin_of_isClosed (isClosed_singleton.preimage hf) (hy y y.property)).countable
    have hle : #Point ≤ #A * ℵ₀ := by
      have hU : (⋃ y : A, f ⁻¹' {y.val}) = (univ : Set Point) :=
        eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨⟨f x, hA x⟩, rfl⟩
      rw [← mk_univ, ← hU]
      refine (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ ↦ ℵ₀) fun y ↦
        (hc y).le_aleph0)).trans ?_
      rw [sum_const, lift_id, lift_id]
    have hcard : #A = #Point := by
      refine (mk_set_le _).antisymm ?_
      by_contra! hlt
      exact (hle.trans_lt (mul_lt_of_lt aleph0_lt.le hlt aleph0_lt)).false
    have : A = univ := by
      refine eq_univ_of_forall fun a ↦ ?_
      obtain ⟨L, hL, M, hM, hLM, hLi, hMi⟩ := isLineFamily.exists_pair A hcard a
      have key {N : Set Point} (hN : N ∈ lines) (hi : (N ∩ A).Infinite) (haN : a ∈ N) :
          f a ∈ N := by
        rcases isClosed_iff.mp ((isClosed_iff.mpr (.inr (thin_line hN))).preimage hf) with h | h
        · exact (h.symm ▸ mem_univ a : a ∈ f ⁻¹' N)
        · refine h.subset N hN (hi.mono ?_) haN
          rintro x ⟨hxN, hxA⟩
          have hfx : f x = x := he hxA
          exact ⟨hxN, show f x ∈ N from hfx.symm ▸ hxN⟩
      have ha : a ∈ L ∩ M := hLM ▸ mem_singleton a
      have : f a ∈ ({a} : Set Point) := hLM ▸ ⟨key hL hLi ha.1, key hM hMi ha.2⟩
      exact mem_singleton_iff.mp this ▸ hA a
    exact this ▸ isClosed_univ

end TopologyByExample.RigidLineSpace
