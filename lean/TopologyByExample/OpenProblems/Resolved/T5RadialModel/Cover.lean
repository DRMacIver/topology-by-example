/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Family

/-!
# Two criteria for countable adherence

Either the power inequality used in Tall's counting argument or a separation
principle for relations on the first uncountable ordinal suffices. In the latter
case apply the principle to disjointness of tails of open tests, in the spirit of
the Souslin-tree separation argument of Larson and Todorčević.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.CompactHausdorff.Radiality

/-- Monotone relations that can be satisfied across every cut can be satisfied
simultaneously on an uncountable set, in decreasing order of indices. -/
@[expose] def Split : Prop :=
  ∀ R : OmegaOne → ℕ → OmegaOne → ℕ → Prop,
    (∀ a b i j k l, i ≤ k → j ≤ l → R a i b j → R a k b l) →
    (∀ A : Set OmegaOne, ∃ h : OmegaOne → ℕ, ∀ a b, a ∈ A → b ∉ A →
      R a (h a) b (h b) ∧ R b (h b) a (h a)) →
    ∃ C : Set OmegaOne, ¬C.Countable ∧ ∃ f : OmegaOne → ℕ,
      ∀ a ∈ C, ∀ b ∈ C, b < a → R a (f a) b (f b)

/-- Alternative assumptions for the countable-cover argument. -/
@[expose] def Separation : Prop := (2 : Cardinal.{0}) ^ ℵ₁ ≠ 𝔠 ∨ Split

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] {A : Set X} {x : X}

omit [CompactSpace X] [T2Space X] in
/-- A mutually isolated family of compact targets with sequences of tests
refining every neighbourhood must admit uncountably many disjoint tests.
The tests themselves need not be open. -/
theorem disjoint_tests (h : Separation) (K : OmegaOne → Set X)
    (hk : ∀ i, ∃ O : Set X, IsOpen O ∧ K i ⊆ O ∧ ∀ j, j ≠ i → Disjoint O (K j))
    (V : OmegaOne × ℕ → Set X) (hne : ∀ p, (V p).Nonempty)
    (hr : ∀ i U, IsOpen U → K i ⊆ U → ∀ᶠ n in atTop, V (i, n) ⊆ U)
    (hccc : ∀ {J : Type} (u : J → OmegaOne × ℕ),
      (Pairwise fun i j ↦ Disjoint (V (u i)) (V (u j))) → Countable J) : False := by
  classical
  rcases h with h | h
  · apply h
    refine power_eq_of_tests K hk V hne (fun i U ho hs ↦ (hr i U ho hs).exists) ?_
    intro M hd
    exact countable_coe_iff.mp (hccc (fun p : M ↦ p.val)
      fun p q he ↦ hd p.property q.property (Subtype.val_injective.ne he))
  let R (a : OmegaOne) (i : ℕ) (b : OmegaOne) (j : ℕ) :=
    ∀ m ≥ i, ∀ n ≥ j, Disjoint (V (a, m)) (V (b, n))
  have mono : ∀ a b i j k l, i ≤ k → j ≤ l → R a i b j → R a k b l :=
    fun _ _ _ _ _ _ hi hj hab m hm n hn ↦ hab m (hi.trans hm) n (hj.trans hn)
  have cuts (J : Set OmegaOne) : ∃ f : OmegaOne → ℕ, ∀ a b, a ∈ J → b ∉ J →
      R a (f a) b (f b) ∧ R b (f b) a (f a) := by
    obtain ⟨U, hu, ha, hb⟩ := separate K hk J
    have ex (i : OmegaOne) : ∃ k, ∀ m ≥ k, V (i, m) ⊆ if i ∈ J then U else (closure U)ᶜ := by
      split
      · exact eventually_atTop.1 (hr i U hu (ha i ‹_›))
      · exact eventually_atTop.1 (hr i _ isClosed_closure.isOpen_compl
          (fun _ hx ↦ disjoint_left.mp (hb i ‹_›) hx))
    choose f hf using ex
    refine ⟨f, fun a b ha hb ↦ ?_⟩
    have hd : R a (f a) b (f b) := by
      intro m hm n hn
      have h₁ : V (a, m) ⊆ U := by simpa only [ite_eq_left ha] using hf a m hm
      have h₂ : V (b, n) ⊆ (closure U)ᶜ := by simpa only [ite_eq_right hb] using hf b n hn
      exact disjoint_compl_right.mono (h₁.trans subset_closure) h₂
    exact ⟨hd, fun n hn m hm ↦ (hd m hm n hn).symm⟩
  obtain ⟨S, hs, f, hf⟩ := h R mono cuts
  apply hs
  apply countable_coe_iff.mp
  refine hccc (fun i : S ↦ (i, f i)) ?_
  intro i j hij
  rcases lt_or_gt_of_ne (Subtype.val_injective.ne hij) with hlt | hlt
  · exact (hf j j.property i i.property hlt _ le_rfl _ le_rfl).symm
  · exact hf i i.property j j.property hlt _ le_rfl _ le_rfl

private theorem adherence (h : Separation) (hx : x ∈ closure A)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x)
    (hccc : ∀ {J : Type} (V : J → Set X), (∀ j, IsOpen (V j)) →
      (∀ j, (V j ∩ ((⋂ i, C i) ∩ closure A)).Nonempty) →
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) → Countable J) :
    ∃ B ⊆ A, B.Countable ∧ x ∈ closure B := by
  classical
  by_contra hn
  push Not at hn
  obtain ⟨K, V, hk, hv, hr⟩ := family hx hn C hc hm
  refine disjoint_tests h K hk V (fun p ↦ (hv p).2.mono inter_subset_left) hr ?_
  exact fun u ↦ hccc (V ∘ u) (fun i ↦ (hv _).1) (fun i ↦ (hv _).2)

/-- A countable closed cover missing a closure point forces that point to lie
in the closure of a countable sample. -/
theorem covered (h : Separation) (hx : x ∈ closure A)
    {I : Type} [Countable I] (P : I → Set X) (hp : ∀ i, IsClosed (P i))
    (hm : ∀ i, x ∉ P i) (ha : A ⊆ ⋃ i, P i) :
    ∃ B ⊆ A, B.Countable ∧ x ∈ closure B := by
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset ((hp i).isOpen_compl.mem_nhds (hm i))
  apply adherence h hx C hcc hc
  exact countable_disjoint (isClosed_iInter hcc) P (fun i ↦ (hp i).isCompact)
    (fun i ↦ disjoint_left.mpr fun _ hy hz ↦ hcs i (mem_iInter.mp hz i) hy) ha

/-- Under either separation hypothesis, completely normal ccc compacta have
countable tightness. -/
theorem tight (h : Separation)
    (hccc : ∀ {J : Type} (V : J → Set X), (∀ j, IsOpen (V j)) →
      (∀ j, (V j).Nonempty) → (Pairwise fun i j ↦ Disjoint (V i) (V j)) → Countable J) :
    CountablyTightSpace X := by
  refine ⟨fun _ _ hx ↦ adherence h hx (fun _ : Unit ↦ univ) (fun _ ↦ isClosed_univ)
    (fun _ ↦ univ_mem) ?_⟩
  exact fun V ho hm ↦ hccc V ho (fun j ↦ (hm j).mono inter_subset_left)

/-- Only the separable case of the tightness theorem is needed for ordinary sequences. -/
theorem separable_tight (h : Separation) [SeparableSpace X] : CountablyTightSpace X := by
  apply tight h
  intro J V ho hm hd
  obtain ⟨S, hs, hS⟩ := exists_countable_dense X
  have := hs.to_subtype
  choose y hy using fun j ↦ hS.inter_open_nonempty (V j) (ho j) (hm j)
  refine Injective.countable (f := fun j ↦ (⟨y j, (hy j).2⟩ : S)) ?_
  intro i j he
  have hh : y i = y j := congrArg Subtype.val he
  exact by_contra fun hn ↦ disjoint_left.mp (hd hn) (hy i).1 (hh.symm ▸ (hy j).1)

end TopologyByExample.CompactHausdorff.Radiality
