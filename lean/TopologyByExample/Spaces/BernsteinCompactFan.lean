/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.SparseTwin046

/-!
# A Fréchet fan with a two-move strategy in the Menger game

Label the isolated points by a subset of cardinality ℵ₁ of a Bernstein set.
At the tip require the labels missed by a neighbourhood to meet every compact
subset of the Bernstein set only finitely often. The omissions form a discrete
subset of the line, so the fan is a continuous image of the Fortissimo space.
Conversely the labels of a compact subset can accumulate only in the Bernstein
set. Their closure is therefore countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.BernsteinCompactFan

open BernsteinUncountableClosed

/-- There are enough distinct labels in the Bernstein set. -/
theorem labels : ∃ f : OmegaOne → ℝ, Function.Injective f ∧ ∀ i, f i ∈ bern := by
  have h : #OmegaOne ≤ #bern := by
    change #(ω₁ : Ordinal.{0}).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, aleph_one_le_iff]
    exact lt_of_not_ge fun hn ↦ not_countable_bern (le_aleph0_iff_set_countable.mp hn)
  obtain ⟨e⟩ := h
  exact ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective, fun i ↦ (e i).property⟩

/-- A choice of injective labels in the Bernstein set. -/
def label := Classical.choose labels

private theorem inj : Function.Injective label := (Classical.choose_spec labels).1

private theorem mem (i) : label i ∈ bern := (Classical.choose_spec labels).2 i

/-- Isolated points indexed by the countable ordinals and their common tip. -/
inductive Fan
  /-- The only nonisolated point. -/
  | tip
  /-- The point with the corresponding real label. -/
  | pt (i : OmegaOne)

open Fan

instance : TopologicalSpace Fan where
  IsOpen U := tip ∈ U → ∀ K ⊆ bern, IsCompact K → {i | label i ∈ K ∧ pt i ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h K hs hk := by
    apply ((hu h.1 K hs hk).union (hv h.2 K hs hk)).subset
    simp only [subset_def, mem_ofPred_eq, mem_union, mem_inter_iff]
    tauto
  isOpen_sUnion F hf h K hs hk := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    exact (hf U hu hx K hs hk).subset fun _ hi ↦ ⟨hi.1, fun hy ↦ hi.2 (mem_sUnion_of_mem hy hu)⟩

private theorem isolated (i) : IsOpen ({pt i} : Set Fan) :=
  fun h ↦ nomatch (show tip = pt i from h)

instance : T1Space Fan where
  t1 x := by
    apply isOpen_compl_iff.mp
    cases x with
    | tip => exact fun h ↦ (h rfl).elim
    | pt i => exact fun _ _ _ _ ↦ (finite_singleton i).subset fun _ h ↦ pt.inj (not_not.mp h.2)

instance : ZeroDimensionalSpace Fan := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds fun _ h ↦ IsClopen.isOpen h
  rintro (_ | i) U hx hu
  · exact ⟨U, ⟨isOpen_compl_iff.mp fun h ↦ (h hx).elim, hu⟩, hx, Subset.rfl⟩
  exact ⟨_, ⟨isClosed_singleton, isolated i⟩, rfl, singleton_subset_iff.mpr hx⟩

instance : FrechetUrysohnSpace Fan where
  closure_subset_seqClosure S x hx := by
    by_cases hm : x ∈ S
    · exact subset_seqClosure hm
    cases x with
    | pt i =>
      obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp hx _ (isolated i) rfl
      exact (hm hy).elim
    | tip =>
      have hex : ∃ K ⊆ bern, IsCompact K ∧ {i | label i ∈ K ∧ pt i ∈ S}.Infinite := by
        by_contra! hn
        have ho : IsOpen Sᶜ := fun _ K hs hk ↦ by simpa using hn K hs hk
        exact hm ((isOpen_compl_iff.mp ho).closure_eq ▸ hx)
      obtain ⟨K, hs, hk, hi⟩ := hex
      let e := hi.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, tendsto_nhds.mpr ?_⟩
      intro U hu ht
      have h := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu ht K hs hk).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at h
      exact h.mono fun n hn ↦ by_contra fun he ↦ hn ⟨(e n).property.1, he⟩

private theorem exceptions {U : Set Fan} (hu : IsOpen U) (ht : tip ∈ U) :
    {i | pt i ∉ U}.Countable := by
  let D := label '' {i | pt i ∉ U}
  have hd : IsDiscrete D := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hs : D ⊆ bern := image_subset_iff.mpr fun i _ ↦ mem i
    have hn : x ∉ closure (D \ {x}) := by
      intro hc
      obtain ⟨u, hm, he⟩ := mem_closure_iff_seq_limit.mp hc
      have hk : insert x (range u) ⊆ bern :=
        insert_subset (hs hx) (range_subset_iff.mpr fun n ↦ hs (hm n).1)
      have hf : (range u).Finite := by
        apply ((hu ht _ hk he.isCompact_insert_range).image label).subset
        rintro _ ⟨n, rfl⟩
        obtain ⟨i, hi, heq⟩ := (hm n).1
        exact ⟨i, ⟨heq.symm ▸ Or.inr (mem_range_self n), hi⟩, heq⟩
      obtain ⟨n, heq⟩ := hf.isClosed.mem_of_tendsto he
        (Eventually.of_forall fun n ↦ mem_range_self n)
      exact (hm n).2 heq
    refine ⟨_, isClosed_closure.isOpen_compl, subset_antisymm ?_
      (singleton_subset_iff.mpr ⟨hn, hx⟩)⟩
    exact fun _ h ↦ by_contra fun he ↦ h.1 (subset_closure ⟨h.2, he⟩)
  exact (mapsTo_image label _).countable_of_injOn inj.injOn
    ((HereditarilyLindelofSpace.isLindelof D).countable_of_isDiscrete hd)

/-- The two-move strategy descends from the finer Fortissimo topology. -/
theorem twoMarkov : CoverGames.Wins .point .fin .two Fan := by
  let f : Fortissimo OmegaOne → Fan := fun x ↦ Option.elim x tip pt
  refine SatX3.wins_of_surjective (f := f) (continuous_def.mpr ?_) ?_ Fortissimo.twoMarkov
  · exact fun U hu ↦ Fortissimo.isOpen_iff.mpr fun ht ↦ exceptions hu ht
  rintro (_ | i)
  · exact ⟨Fortissimo.point, rfl⟩
  exact ⟨Fortissimo.some i, rfl⟩

private theorem trace {K : Set Fan} (hk : IsCompact K) : (pt ⁻¹' K).Countable := by
  let D := label '' (pt ⁻¹' K)
  have hs : closure D ⊆ bern := by
    intro x hx
    by_contra hn
    obtain ⟨u, hu, he⟩ := mem_closure_iff_seq_limit.mp hx
    choose i hi eq using hu
    have hc : IsClosed (pt '' range i) := by
      apply isOpen_compl_iff.mp
      intro _ C hC hcomp
      obtain ⟨n, h⟩ := eventually_atTop.1 (he.eventually
        (hcomp.isClosed.isOpen_compl.eventually_mem (show x ∈ Cᶜ from fun h ↦ hn (hC h))))
      apply ((finite_lt_nat n).image i).subset
      intro j hj
      obtain ⟨_, ⟨m, rfl⟩, hh⟩ := not_not.mp hj.2
      obtain rfl := pt.inj hh
      exact ⟨m, lt_of_not_ge fun hmn ↦ h m hmn (eq m ▸ hj.1), rfl⟩
    have hd : IsDiscrete (K ∩ pt '' range i) := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨h, j, hj, rfl⟩
      exact ⟨_, isolated j, inter_eq_left.mpr (singleton_subset_iff.mpr
        ⟨h, mem_image_of_mem _ hj⟩)⟩
    have hf : (range i).Finite := by
      apply ((hk.inter_right hc).finite hd).preimage (show Function.Injective pt from
        fun _ _ h ↦ pt.inj h).injOn |>.subset
      rintro _ ⟨n, rfl⟩
      exact ⟨hi n, mem_image_of_mem _ (mem_range_self n)⟩
    obtain ⟨j, _, rfl⟩ := (hf.image label).isClosed.mem_of_tendsto he
      (Eventually.of_forall fun n ↦ ⟨i n, mem_range_self n, eq n⟩)
    exact hn (mem j)
  have hd : D.Countable := by
    suffices h : (closure D).Countable from h.mono subset_closure
    by_contra hu
    obtain ⟨x, hx, hn⟩ := meets_compl isClosed_closure hu
    exact hn (hs hx)
  exact (mapsTo_image label _).countable_of_injOn inj.injOn hd

/-- A countable family of compacta cannot cover the isolated points. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace Fan := by
  rintro ⟨⟨K, hk, he⟩⟩
  apply not_countable_univ (α := OmegaOne)
  simpa [← preimage_iUnion, he] using countable_iUnion fun n ↦ trace (hk n)

/-- Regularity upgrades a relatively compact cover to a compact one. -/
theorem not_sigmaRelative : ¬ CoverGames.SigmaRelative Fan :=
  fun _ ↦ not_sigmaCompact SatE.regular_sigmaRelative_sigmaCompact

end TopologyByExample.BernsteinCompactFan
