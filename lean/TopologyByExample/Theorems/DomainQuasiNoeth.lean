/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiScott
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.NoetherianSpace

/-!
# Two ordinal chains with linked neighbourhoods

Take two copies of the first uncountable ordinal with upper sets open
on each copy. At limit points in the first chain require a tail of the
second chain starting strictly before that ordinal. This prevents any
compatible quasi-metric despite first countability and local closedness
of singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Order

namespace TopologyByExample.TwoOrdinalChains

/-- The two chains, indexed by the countable ordinals. -/
inductive Space
  | a (i : OmegaOne)
  | b (i : OmegaOne)

open Space

instance : Nontrivial Space := ⟨a ⊥, b ⊥, by simp⟩

/-- Each chain is upward closed in each open set. The last condition
links the neighbourhoods of the two chains. -/
instance : TopologicalSpace Space where
  IsOpen U := (∀ i j, i ≤ j → a i ∈ U → a j ∈ U) ∧
    (∀ i j, i ≤ j → b i ∈ U → b j ∈ U) ∧
    ∀ i, a i ∈ U → ∃ k, (k < i ∨ k = ⊥) ∧ ∀ j > k, b j ∈ U
  isOpen_univ :=
    ⟨fun _ _ _ _ ↦ trivial, fun _ _ _ _ ↦ trivial,
      fun _ _ ↦ ⟨⊥, .inr rfl, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i j h hi ↦ ⟨hu.1 i j h hi.1, hv.1 i j h hi.2⟩,
      fun i j h hi ↦ ⟨hu.2.1 i j h hi.1, hv.2.1 i j h hi.2⟩, fun i hi ↦ ?_⟩
    obtain ⟨k, hk, hu'⟩ := hu.2.2 i hi.1
    obtain ⟨l, hl, hv'⟩ := hv.2.2 i hi.2
    refine ⟨max k l, ?_, fun j hj ↦
      ⟨hu' j (max_lt_iff.mp hj).1, hv' j (max_lt_iff.mp hj).2⟩⟩
    rcases max_choice k l with h | h
    · rwa [h]
    · rwa [h]
  isOpen_sUnion S hs := by
    refine ⟨fun i j h hi ↦ ?_, fun i j h hi ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨U, hu, hi⟩ := hi
      exact ⟨U, hu, (hs U hu).1 i j h hi⟩
    · obtain ⟨U, hu, hi⟩ := hi
      exact ⟨U, hu, (hs U hu).2.1 i j h hi⟩
    · obtain ⟨U, hu, hi⟩ := hi
      obtain ⟨k, hk, hk'⟩ := (hs U hu).2.2 i hi
      exact ⟨k, hk, fun j hj ↦ ⟨U, hu, hk' j hj⟩⟩

private def mixed (i k : OmegaOne) : Set Space := {p | match p with
  | a j => i ≤ j
  | b j => k < j}

private def upper (i : OmegaOne) : Set Space := {p | match p with
  | a _ => False
  | b j => i ≤ j}

private theorem mixed_open (i k : OmegaOne) (h : k < i ∨ k = ⊥) : IsOpen (mixed i k) := by
  refine ⟨fun _ _ hj hi ↦ le_trans hi hj, fun _ _ hj hi ↦ lt_of_lt_of_le hi hj, fun j hj ↦ ?_⟩
  exact ⟨k, h.imp_left fun hk ↦ hk.trans_le hj, fun _ hl ↦ hl⟩

private theorem upper_open (i : OmegaOne) : IsOpen (upper i) :=
  ⟨fun _ _ _ h ↦ False.elim h, fun _ _ hj hi ↦ le_trans hi hj, fun _ h ↦ False.elim h⟩


private theorem a_nhds {i : OmegaOne} {U : Set Space} (h : U ∈ 𝓝 (a i)) :
    ∃ k, (k < i ∨ k = ⊥) ∧ mixed i k ⊆ U := by
  obtain ⟨V, hv, ho, hi⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk, hl⟩ := ho.2.2 i hi
  refine ⟨k, hk, fun p hp ↦ hv ?_⟩
  cases p with
  | a j => exact ho.1 _ _ hp hi
  | b j => exact hl j hp

private theorem b_nhds {i : OmegaOne} {U : Set Space} (h : U ∈ 𝓝 (b i)) : upper i ⊆ U := by
  obtain ⟨V, hv, ho, hi⟩ := mem_nhds_iff.mp h
  rintro (_ | j) hj
  · exact False.elim hj
  exact hv (ho.2.1 _ _ hj hi)

/-- Only the countably many earlier ordinals can be needed as cutoffs. -/
theorem firstCountable : FirstCountableTopology Space := by
  constructor
  rintro (i | i)
  · let C := insert ⊥ (Iio i)
    have : Countable C := ((OmegaOne.countable_Iio i).insert ⊥).to_subtype
    have h : (𝓝 (a i)).HasBasis (fun _ : C ↦ True) (fun k ↦ mixed i k) := by
      refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
      · obtain ⟨k, hk, hk'⟩ := a_nhds hu
        exact ⟨⟨k, hk.symm⟩, trivial, hk'⟩
      · rintro ⟨k, -, hk⟩
        exact mem_of_superset ((mixed_open i k (Or.symm k.property)).mem_nhds (le_refl i)) hk
    exact h.isCountablyGenerated
  · have h : (𝓝 (b i)).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ upper i) := by
      refine ⟨fun U ↦ ⟨fun hu ↦ ⟨(), trivial, b_nhds hu⟩, ?_⟩⟩
      rintro ⟨_, -, hk⟩
      exact mem_of_superset ((upper_open i).mem_nhds (le_refl i)) hk
    exact h.isCountablyGenerated

/-- Each singleton is the difference of two consecutive basic opens. -/
theorem tdSpace : TDSpace Space := by
  constructor
  rintro (i | i)
  · refine ⟨mixed i ⊥, (mixed (succ i) ⊥)ᶜ, mixed_open _ _ (.inr rfl),
      (mixed_open _ _ (.inr rfl)).isClosed_compl, ?_⟩
    ext (j | j)
    · change a j = a i ↔ i ≤ j ∧ ¬ succ i ≤ j
      simp [succ_le_iff, le_antisymm_iff, and_comm]
    · change b j = a i ↔ ⊥ < j ∧ ¬ ⊥ < j
      simp only [reduceCtorEq, and_not_self]
  · refine ⟨upper i, (upper (succ i))ᶜ, upper_open _, (upper_open _).isClosed_compl, ?_⟩
    ext (j | j)
    · change a j = b i ↔ False ∧ ¬ False
      simp
    · change b j = b i ↔ i ≤ j ∧ ¬ succ i ≤ j
      simp [succ_le_iff, le_antisymm_iff, and_comm]

private theorem compact_chain (f : OmegaOne → Space)
    (hf : ∀ U : Set Space, IsOpen U → ∀ i j, i ≤ j → f i ∈ U → f j ∈ U) (s : Set Space) :
    IsCompact (s ∩ range f) := by
  classical
  rcases (f ⁻¹' s).eq_empty_or_nonempty with h | h
  · have : s ∩ range f = ∅ := by
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨hs, i, rfl⟩ := hx
      exact notMem_empty i (h ▸ (show i ∈ f ⁻¹' s from hs))
    rw [this]
    exact isCompact_empty
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min _ h
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hu ⟨hi, mem_range_self i⟩)
  refine ⟨{k}, ?_⟩
  rintro _ ⟨hs, j, rfl⟩
  exact mem_iUnion₂.mpr ⟨k, by simp, hf _ (ho k) _ _ (le_of_not_gt (hmin j hs)) hk⟩

/-- Any subset splits into at most two parts having a least point. -/
theorem noetherian : NoetherianSpace Space := by
  refine noetherianSpace_iff_isCompact.mpr fun s ↦ ?_
  have h : s = (s ∩ range a) ∪ (s ∩ range b) := by
    refine Subset.antisymm ?_ (union_subset inter_subset_left inter_subset_left)
    rintro (i | i) hi
    · exact .inl ⟨hi, mem_range_self _⟩
    · exact .inr ⟨hi, mem_range_self _⟩
  exact h.symm ▸ (compact_chain a (fun _ hu ↦ hu.1) s).union
    (compact_chain b (fun _ hu ↦ hu.2.1) s)

private theorem has_tail {U : Set Space} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ i, b i ∈ U := by
  obtain ⟨x, hx⟩ := hu
  cases x with
  | a i =>
    obtain ⟨k, _, hk⟩ := ho.2.2 i hx
    exact ⟨succ k, hk _ (lt_succ _)⟩
  | b i => exact ⟨i, hx⟩

/-- Countably many nonempty open sets share a tail of the second chain. -/
theorem baire : BaireSpace Space := by
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun V hv hV ↦ ?_⟩
  obtain ⟨i, hi⟩ := has_tail hv hV
  choose f hf using fun n ↦ has_tail (ho n) (hd n).nonempty
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨b (max i j), hv.2.1 _ _ (le_max_left _ _) hi, mem_iInter.mpr fun n ↦
    (ho n).2.1 _ _ ((hj (mem_range_self n)).trans (le_max_right _ _)) (hf n)⟩

private theorem unbounded_fiber (f : OmegaOne → ℕ) :
    ∃ n, ¬ BddAbove {i | f i = n} := by
  by_contra! h
  have hb (n : ℕ) : ∃ i, ∀ j, f j = n → j ≤ i := h n
  choose g hg using hb
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  obtain ⟨k, hk⟩ := exists_gt j
  exact hk.not_ge ((hg _ _ rfl).trans (hj (mem_range_self (f k))))

/-- Distances from the first chain to the second must admit a uniform
positive lower bound cofinally often across consecutive ordinals. -/
theorem not_quasiMetrizable : ¬ QuasiMetrizableSpace Space := by
  rintro ⟨q⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  have h (i : OmegaOne) : ∃ n, r n ≤ q.d (a (succ i)) (b i) := by
    obtain ⟨ε, he, hs⟩ := (q.basis _).mem_iff.mp
      ((mixed_open (succ i) i (.inl (lt_succ _))).mem_nhds
        (show a (succ i) ∈ mixed (succ i) i from le_refl (succ i)))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    exact ⟨n, hn.le.trans (le_of_not_gt fun hlt ↦ (lt_irrefl i) (hs (a := b i) hlt))⟩
  choose f hf using h
  obtain ⟨n, hn⟩ := unbounded_fiber f
  obtain ⟨μ, hμ, hcof⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hn hn
  have hball : {p | q.d (a μ) p < r n} ∈ 𝓝 (a μ) := (q.basis _).mem_of_mem (hr n)
  obtain ⟨k, hk, hs⟩ := a_nhds hball
  have hkm : k < μ := hk.elim id fun h ↦ h.symm ▸ hμ.bot_lt
  obtain ⟨i, hi, hki, him⟩ := (hcof k hkm).1
  have hz : q.d (a (succ i)) (a μ) = 0 := by
    refine le_antisymm (le_of_not_gt fun hp ↦ ?_) (q.nonneg _ _)
    obtain ⟨l, _, hl⟩ := a_nhds ((q.basis _).mem_of_mem hp)
    exact (lt_irrefl (q.d (a (succ i)) (a μ))) (hl (a := a μ) (succ_le_of_lt him))
  have hd := q.triangle (a (succ i)) (a μ) (b i)
  rw [hz, zero_add] at hd
  have hl := hf i
  rw [show f i = n from hi] at hl
  exact (hl.trans hd).not_gt (hs (a := b i) hki)

/-- An increasing sequence in the second chain has no upper bound
in its closure. -/
theorem not_convergentlyStronglyChoquet : ¬ ConvergentlyStronglyChoquetSpace Space := by
  intro h
  let f : ℕ → OmegaOne := Nat.rec ⊥ (fun _ i ↦ succ i)
  have hs (n : ℕ) : upper (f n) ⊆ saturation {b (f n)} := by
    rw [saturation_singleton_eq]
    rintro p hp
    exact specLE_iff_forall_isOpen.mpr fun _ ho hi ↦ b_nhds (ho.mem_nhds hi) hp
  obtain ⟨x, hx, hu⟩ := h.chains (b ∘ f) fun n ↦
    mem_interior_iff_mem_nhds.mpr <| mem_of_superset
      ((upper_open (f n)).mem_nhds
        (show b (f (n+1)) ∈ upper (f n) from (lt_succ (f n)).le)) (hs n)
  have hxu (n : ℕ) : x ∈ upper (f n) :=
    specLE_iff_forall_isOpen.mp (hu n) _ (upper_open _) (le_refl (f n))
  cases x with
  | a _ => exact False.elim (hxu 0)
  | b i =>
    obtain ⟨_, hi, n, rfl⟩ := mem_closure_iff.mp hx _ (upper_open i) (le_refl i)
    exact (lt_succ (f n)).not_ge (le_trans (hxu (n + 1)) hi)

end TopologyByExample.TwoOrdinalChains
