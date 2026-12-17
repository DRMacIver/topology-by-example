/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.MadIdeal
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.SparseTwin022
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LeafBundle030
public import TopologyByExample.Theorems.RearrangementNumber.Catalogue
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RearrangementNumber.RiemannBaire
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin087
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A separable anticompact space of uncountable tightness

Use graphs of a chain of functions strictly increasing in eventual domination
to support ultrafilters on a countable discrete set. A final point sees these
ultrafilters as a one-point Lindelöf extension of a discrete space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

/-- A countable grid, its graph ultrafilters and one additional point. -/
inductive GraphUltrafilters
  /-- An isolated point. -/
  | node (x : ℕ × ℕ)
  /-- A graph ultrafilter. -/
  | branch (a : OmegaOne)
  /-- The point at infinity. -/
  | p

namespace GraphUltrafilters

instance : Inhabited GraphUltrafilters := ⟨p⟩

/-- Every countable family admits a strict eventual upper bound. -/
theorem next_exists (a : OmegaOne) (g : ∀ b : OmegaOne, b < a → ℕ → ℕ) :
    ∃ f : ℕ → ℕ, ∀ b, ∀ h : b < a, ∀ᶠ n in atTop, g b h n < f n := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨f, hf⟩ := RearrangementNumber.exists_eventually_bounds_of_countable
    (countable_range (fun b : Iio a ↦ g b b.property))
  exact ⟨fun n ↦ f n + 1, fun b h ↦
    (show ∀ᶠ n in atTop, g b h n ≤ f n from hf _ ⟨⟨b, h⟩, rfl⟩).mono
      fun _ hn ↦ Nat.lt_succ_of_le hn⟩

/-- A chain of length the first uncountable ordinal. -/
def f : OmegaOne → ℕ → ℕ := wellFounded_lt.fix fun a g ↦ (next_exists a g).choose

private abbrev F : Filter ℕ := hyperfilter ℕ

private theorem increasing {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in F, f a n < f b n := by
  apply Nat.hyperfilter_le_atTop
  have he : f b = (next_exists b (fun c _ ↦ f c)).choose := by
    exact WellFounded.fix_eq _ _ _
  rw [he]
  exact (next_exists b (fun c _ ↦ f c)).choose_spec a h

/-- The sequence on a branch graph. -/
def graph (a : OmegaOne) (n : ℕ) := node (n, f a n)

instance : TopologicalSpace GraphUltrafilters where
  IsOpen U := (p ∈ U → (branch ⁻¹' Uᶜ).Countable) ∧
    ∀ a, branch a ∈ U → ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), graph a n ∈ U
  isOpen_univ := ⟨fun _ ↦ by simp, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun hp ↦ ?_, fun a h ↦ (hu.2 a h.1).and (hv.2 a h.2)⟩
    rw [compl_inter, preimage_union]
    exact (hu.1 hp.1).union (hv.1 hp.2)
  isOpen_sUnion S ho := by
    constructor
    · intro hp
      obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
      apply ((ho U hu).1 hpU).mono
      exact fun _ h hx ↦ h (mem_sUnion.mpr ⟨U, hu, hx⟩)
    · intro a h
      obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
      exact ((ho U hu).2 a hU).mono fun _ hn ↦ mem_sUnion.mpr ⟨U, hu, hn⟩

private theorem isolated (x : ℕ × ℕ) : IsOpen {node x} :=
  ⟨by simp, by simp⟩

private theorem closed_nodes {s : Set (ℕ × ℕ)} (h : Prod.fst '' s ∉ hyperfilter ℕ) :
    IsClosed (node '' s) := by
  refine ⟨⟨fun _ ↦ ?_, fun a _ ↦ ?_⟩⟩
  · rw [compl_compl]
    apply countable_empty.mono
    rintro a ⟨_, _, he⟩
    cases he
  have hf : ∀ᶠ n in F, n ∉ Prod.fst '' s := Ultrafilter.compl_mem_iff_notMem.mpr h
  filter_upwards [hf] with n hn
  rintro ⟨x, hx, he⟩
  exact hn ⟨x, hx, congrArg Prod.fst (node.inj he)⟩

private theorem closed_branches {s : Set OmegaOne} (h : s.Countable) :
    IsClosed (branch '' s) := by
  refine ⟨⟨fun _ ↦ ?_, fun a _ ↦ Eventually.of_forall fun n ↦ ?_⟩⟩
  · rw [compl_compl, preimage_image_eq _ (show Function.Injective branch from
      fun _ _ e ↦ branch.inj e)]
    exact h
  · rintro ⟨_, _, he⟩
    cases he

instance : T1Space GraphUltrafilters where
  t1 x := by
    cases x with
    | p => exact ⟨⟨fun h ↦ (h rfl).elim, fun _ _ ↦ Eventually.of_forall fun _ ↦ by simp [graph]⟩⟩
    | branch a => simpa using closed_branches (countable_singleton a)
    | node x =>
      have h : Prod.fst '' {x} ∉ hyperfilter ℕ := by
        apply Ultrafilter.compl_mem_iff_notMem.mp
        apply hyperfilter_le_cofinite
        simp
      simpa using closed_nodes h

private def basic (a : OmegaOne) (s : Set ℕ) := insert (branch a) (graph a '' s)

private theorem open_basic (a : OmegaOne) {s : Set ℕ} (hs : s ∈ F) : IsOpen (basic a s) := by
  refine ⟨by simp [basic, graph], fun b hb ↦ ?_⟩
  have : b = a := by simpa [basic, graph] using hb
  subst b
  exact (eventually_mem_set.mpr hs).mono fun n hn ↦ Or.inr ⟨n, hn, rfl⟩

private theorem closed_basic (a : OmegaOne) (s : Set ℕ) : IsClosed (basic a s) := by
  refine ⟨⟨fun _ ↦ ?_, fun b hb ↦ ?_⟩⟩
  · rw [compl_compl]
    exact (countable_singleton a).mono fun b h ↦ by simpa [basic, graph] using h
  have hne : b ≠ a := fun h ↦ hb (Or.inl (by rw [h]))
  have he : ∀ᶠ n in F, f b n ≠ f a n := by
    rcases hne.lt_or_gt with h | h
    · exact (increasing h).mono fun _ hn ↦ hn.ne
    · exact (increasing h).mono fun _ hn ↦ hn.ne.symm
  filter_upwards [he] with n hn
  rintro (h | ⟨m, _, hm⟩)
  · cases h
  · obtain ⟨rfl, h⟩ := Prod.mk.inj (node.inj hm)
    exact hn h.symm

instance : RegularSpace GraphUltrafilters := by
  apply ((regularSpace_tfae GraphUltrafilters).out 1 4).mpr
  intro x W hw
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
  cases x with
  | node x => exact ⟨_, (isolated x).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (hu hx)⟩
  | branch a =>
    let s := graph a ⁻¹' U
    have hs : s ∈ F := ho.2 a hx
    exact ⟨_, (open_basic a hs).mem_nhds (Or.inl rfl), closed_basic a s,
      (insert_subset hx (image_preimage_subset _ _)).trans hu⟩
  | p =>
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (ho.1 hx)
    have hm (b : OmegaOne) (hb : a < b) : branch b ∈ U := by
      by_contra hn
      exact hb.not_ge (ha hn)
    let V : Set GraphUltrafilters := {z | match z with
      | p => True
      | branch b => a < b
      | node x => node x ∈ U ∧ f a x.1 < x.2}
    have hv : IsOpen V := by
      refine ⟨fun _ ↦ ?_, fun b hb ↦ ?_⟩
      · apply (OmegaOne.countable_Iic a).mono
        exact fun b h ↦ le_of_not_gt (show ¬a < b from h)
      exact (ho.2 b (hm b hb)).and (increasing hb)
    have hc : IsClosed V := by
      refine ⟨⟨fun h ↦ (h trivial).elim, fun b hb ↦ ?_⟩⟩
      rcases lt_or_eq_of_le (le_of_not_gt (show ¬a < b from hb)) with h | h
      · exact (increasing h).mono fun _ hn ht ↦ hn.not_gt ht.2
      · subst b
        exact Eventually.of_forall fun _ ht ↦ (lt_irrefl _) ht.2
    refine ⟨_, hv.mem_nhds (show p ∈ V from trivial), hc, fun z hz ↦ hu ?_⟩
    cases z with
    | p => exact hx
    | node x => exact hz.1
    | branch b => exact hm b hz

instance : LindelofSpace GraphUltrafilters := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  have hv : (U i)ᶜ.Countable := by
    have hs : (branch ⁻¹' (U i)ᶜ).Countable := (ho i).1 hi
    refine ((countable_range node).union (hs.image branch)).mono fun z hz ↦ ?_
    cases z with
    | p => exact (hz hi).elim
    | branch a => exact Or.inr ⟨a, hz, rfl⟩
    | node x => exact Or.inl (mem_range_self _)
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

private theorem many {U : Set GraphUltrafilters} (ho : IsOpen U) (hp : p ∈ U) :
    ∃ a, branch a ∈ U := by
  by_contra! h
  have hs : (branch ⁻¹' Uᶜ).Countable := ho.1 hp
  exact not_countable_univ (hs.mono fun a _ ↦ h a)

instance : SeparableSpace GraphUltrafilters := by
  refine ⟨⟨_, countable_range node, fun x ↦ mem_closure_iff.mpr fun U ho hx ↦ ?_⟩⟩
  have hm (a : OmegaOne) (ha : branch a ∈ U) : (U ∩ range node).Nonempty := by
    obtain ⟨n, hn⟩ := (ho.2 a ha).exists
    exact ⟨_, hn, _, rfl⟩
  cases x with
  | p => obtain ⟨a, ha⟩ := many ho hx; exact hm a ha
  | branch a => exact hm a hx
  | node x => exact ⟨_, hx, x, rfl⟩

/-- The extra point lies in the closure of the branches but in no countable
subfamily's closure. -/
theorem not_countablyTight : ¬CountablyTightSpace GraphUltrafilters := by
  intro h
  have he : p ∈ closure (range branch) := by
    refine mem_closure_iff.mpr fun U ho hp ↦ ?_
    obtain ⟨a, ha⟩ := many ho hp
    exact ⟨_, ha, a, rfl⟩
  obtain ⟨C, hc, hm, hp⟩ := CountablyTightSpace.out _ _ he
  have hi : Function.Injective branch := fun _ _ e ↦ branch.inj e
  have hs := closed_branches (hm.preimage hi)
  rw [image_preimage_eq_of_subset hc] at hs
  rw [hs.closure_eq] at hp
  obtain ⟨_, h⟩ := hc hp
  cases h

instance : ScatteredSpace GraphUltrafilters := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  by_cases h : ∃ x, node x ∈ A
  · obtain ⟨x, hx⟩ := h
    exact ⟨_, hx, _, (isolated x).mem_nhds rfl, inter_subset_left⟩
  by_cases hb : ∃ a, branch a ∈ A
  · obtain ⟨a, ha⟩ := hb
    refine ⟨_, ha, _, (open_basic a univ_mem).mem_nhds (Or.inl rfl), ?_⟩
    rintro z ⟨(rfl | ⟨n, _, rfl⟩), hz⟩
    · exact rfl
    · exact (h ⟨_, hz⟩).elim
  have hs : A ⊆ {p} := by
    intro z hz
    cases z with
    | p => exact rfl
    | node x => exact (h ⟨x, hz⟩).elim
    | branch a => exact (hb ⟨a, hz⟩).elim
  obtain ⟨z, hz⟩ := ha
  obtain rfl := mem_singleton_iff.mp (hs hz)
  exact ⟨_, hz, _, univ_mem, inter_subset_right.trans hs⟩

private theorem finite_branch {K : Set GraphUltrafilters} (hk : IsCompact K) :
    (branch ⁻¹' K).Finite := by
  by_contra hn
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hn
  have inj : Function.Injective branch := fun _ _ e ↦ branch.inj e
  apply hi.image inj.injOn
  apply (hk.of_isClosed_subset (closed_branches hc) (image_subset_iff.mpr hs)).finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦ ?_
  obtain ⟨a, ha, rfl⟩ := hz
  refine ⟨_, open_basic a univ_mem, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨Or.inl rfl, a, ha, rfl⟩)⟩
  rintro _ ⟨hb, b, _, rfl⟩
  rcases hb with h | ⟨_, _, he⟩
  · exact h
  · cases he

private theorem thin_nodes {s : Set (ℕ × ℕ)} (h : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ Prod.fst '' t ∉ hyperfilter ℕ := by
  by_cases hF : Prod.fst '' s ∈ hyperfilter ℕ
  · have hi : (Prod.fst '' s).Infinite := by
      intro hf
      exact (hyperfilter ℕ).empty_notMem (by
        simpa using inter_mem hF (hyperfilter_le_cofinite (show (Prod.fst '' s)ᶜ ∈ cofinite by
          simpa using hf)))
    obtain ⟨B, hb, hiB, hn⟩ := exists_infinite_subset_notMem hi (hyperfilter ℕ)
    let t := s ∩ Prod.fst ⁻¹' B
    have he : Prod.fst '' t = B := by
      refine Subset.antisymm (image_subset_iff.mpr inter_subset_right) (fun n h ↦ ?_)
      obtain ⟨x, hx, rfl⟩ := hb h
      exact ⟨x, ⟨hx, h⟩, rfl⟩
    exact ⟨t, inter_subset_left, Set.Infinite.of_image _ (he.symm ▸ hiB), he.symm ▸ hn⟩
  exact ⟨s, Subset.rfl, h, hF⟩

private theorem finite_node {K : Set GraphUltrafilters} (hk : IsCompact K) :
    (node ⁻¹' K).Finite := by
  by_contra hn
  obtain ⟨s, hs, hi, h⟩ := thin_nodes hn
  have inj : Function.Injective node := fun _ _ e ↦ node.inj e
  apply hi.image inj.injOn
  apply (hk.of_isClosed_subset (closed_nodes h) (image_subset_iff.mpr hs)).finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦ ?_
  obtain ⟨x, hx, rfl⟩ := hz
  exact ⟨_, isolated x, inter_eq_left.mpr (singleton_subset_iff.mpr ⟨x, hx, rfl⟩)⟩

instance : AnticompactSpace GraphUltrafilters := by
  refine ⟨fun K hk ↦ ?_⟩
  refine ((((finite_branch hk).image branch).union ((finite_node hk).image node)).insert p).subset
    fun z hz ↦ ?_
  cases z with
  | p => exact Or.inl rfl
  | branch a => exact Or.inr (Or.inl ⟨a, hz, rfl⟩)
  | node x => exact Or.inr (Or.inr ⟨x, hz, rfl⟩)

end GraphUltrafilters

end TopologyByExample
