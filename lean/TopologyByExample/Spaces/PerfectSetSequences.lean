/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixTreeEnd
public import TopologyByExample.Theorems.SparseTwin022

/-!
# A new limit of sequences which meet all perfect sets

By recursion of length continuum we choose, for every uncountable closed set of infinite binary
words, a nontrivial convergent sequence in it, so that the limits for different closed sets are
different. The space obtained from the finite and infinite binary words by adding one new limit
of all these sequences is sequential, compact, sober, semiregular, ω-Rothberger and strongly
Choquet, and all of its retracts are closed. It is neither coherent nor locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.PerfectSetSequences

/-- The uncountable closed sets of infinite binary words. -/
abbrev Large := {A : Set (ℕ → Bool) // IsClosed A ∧ ¬A.Countable}

private theorem card_words : #(ℕ → Bool) = 𝔠 := by simp

private theorem card_large : #Large ≤ 𝔠 := by
  obtain ⟨b, hb, -, hB⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
  have hinj : Function.Injective fun A : Large ↦ {U : b | U.val ⊆ A.valᶜ} := by
    intro A B h
    have key {A B : Large} (h : {U : b | U.val ⊆ A.valᶜ} = {U : b | U.val ⊆ B.valᶜ}) :
        A.valᶜ ⊆ B.valᶜ := fun x hx ↦ by
      obtain ⟨U, hU, hxU, hUA⟩ := hB.exists_subset_of_mem_open hx A.property.1.isOpen_compl
      have hm : (⟨U, hU⟩ : b) ∈ {U : b | U.val ⊆ A.valᶜ} := hUA
      rw [h] at hm
      exact hm hxU
    exact Subtype.ext (compl_injective ((key h).antisymm (key h.symm)))
  refine (mk_le_of_injective hinj).trans ?_
  have := hb.to_subtype
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

open BernsteinRecursion in
private theorem exists_limits : ∃ f : Large → ℕ → Bool, Function.Injective f ∧
    ∀ A, ∃ D ⊆ A.val, Preperfect D ∧ f A ∈ D := by
  choose D hD hne hDA using fun A : Large ↦
    exists_perfect_nonempty_of_isClosed_of_not_countable A.property.1 A.property.2
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (ℕ → Bool)
  have hc (A : Large) : #(D A) = 𝔠 := by
    refine le_antisymm ((mk_set_le _).trans_eq card_words) ?_
    obtain ⟨g, hg, -, hi⟩ := (hD A).exists_nat_bool_injection (hne A)
    rw [← card_words]
    exact mk_le_of_injective (f := fun x ↦ (⟨g x, hg (mem_range_self x)⟩ : D A))
      fun x y h ↦ hi (congrArg Subtype.val h)
  obtain ⟨e⟩ := (Cardinal.le_def Large Index).mp (card_large.trans_eq cardinal_index.symm)
  have : Nonempty Large := ⟨⟨univ, isClosed_univ,
    PrefixTree.not_countable_of_isOpen isOpen_univ univ_nonempty⟩⟩
  obtain ⟨r, hr⟩ := e.injective.hasLeftInverse
  let T := D ∘ r
  have hT (i : Index) : #(T i) = 𝔠 := hc (r i)
  refine ⟨fun A ↦ (pairs T hT (e A)).1, (first_injective T hT).comp e.injective, fun A ↦
    ⟨D A, hDA A, (hD A).preperfect, ?_⟩⟩
  have ha := (pairs_spec T hT (e A)).1
  simpa only [T, Function.comp_apply, hr A] using ha

private theorem exists_seq {D : Set (ℕ → Bool)} (hD : Preperfect D) {x : ℕ → Bool} (hx : x ∈ D) :
    ∃ u : ℕ → ℕ → Bool, (∀ n, u n ∈ D) ∧ Function.Injective u ∧ Tendsto u atTop (𝓝 x) ∧
      ∀ n, u n ≠ x := by
  have hc : x ∈ closure (D \ {x}) := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨y, hy, hne⟩ := accPt_iff_nhds.mp (hD x hx) U hU
    exact ⟨y, hy.1, hy.2, hne⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hc
  obtain ⟨φ, -, hφ⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun m k ↦ m < k ∧ u k ≠ u m) fun s _ ↦ by
      have h : ∀ᶠ k in atTop, ∀ m ∈ s, m < k ∧ u k ≠ u m := by
        refine (Finset.eventually_all s).mpr fun m _ ↦ (eventually_gt_atTop m).and ?_
        exact ht (isOpen_compl_singleton.mem_nhds (Ne.symm (hu m).2))
      obtain ⟨k, hk⟩ := h.exists
      exact ⟨k, trivial, hk⟩
  refine ⟨u ∘ φ, fun n ↦ (hu _).1, ?_, ht.comp (strictMono_nat_of_lt_succ fun n ↦
    (hφ n (n + 1) n.lt_succ_self).1).tendsto_atTop, fun n ↦ (hu _).2⟩
  intro m n h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact (hφ m n hl).2 h.symm
  · exact (hφ n m hl).2 h

/-- There are nontrivial sequences with different limits, one in each uncountable closed set. -/
theorem exists_sequences : ∃ S : WordSequences, S.limits.Nonempty ∧
    ∀ A : Set (ℕ → Bool), IsClosed A → ¬A.Countable → ∃ x ∈ S.limits, ∀ n, S.seq x n ∈ A := by
  obtain ⟨f, hf, hD⟩ := exists_limits
  choose D hDA hp hfD using hD
  choose u hu hi ht hne using fun A ↦ exists_seq (hp A) (hfD A)
  have he (A : Large) : Function.extend f u (fun _ _ ↦ f A) (f A) = u A := hf.extend_apply _ _ _
  refine ⟨⟨range f, Function.extend f u fun _ _ _ ↦ true, ?_, ?_, ?_⟩, ?_, fun A hA hc ↦
    ⟨f ⟨A, hA, hc⟩, mem_range_self _, ?_⟩⟩
  · rintro _ ⟨A, rfl⟩
    rw [hf.extend_apply]
    exact hi A
  · rintro _ ⟨A, rfl⟩
    rw [hf.extend_apply]
    exact ht A
  · rintro _ ⟨A, rfl⟩
    rw [hf.extend_apply]
    exact hne A
  · exact ⟨_, ⟨univ, isClosed_univ,
      PrefixTree.not_countable_of_isOpen isOpen_univ univ_nonempty⟩, rfl⟩
  · dsimp only
    rw [hf.extend_apply]
    exact fun n ↦ hDA ⟨A, hA, hc⟩ (hu _ n)

/-- Sequences with different limits, one inside every uncountable closed set of infinite words. -/
noncomputable def sequences : WordSequences := exists_sequences.choose

theorem limits_nonempty : sequences.limits.Nonempty := exists_sequences.choose_spec.1

theorem exists_seq_mem {A : Set (ℕ → Bool)} (hA : IsClosed A) (hc : ¬A.Countable) :
    ∃ x ∈ sequences.limits, ∀ n, sequences.seq x n ∈ A :=
  exists_sequences.choose_spec.2 A hA hc

/-- The binary words with a new limit of all the chosen sequences. -/
abbrev Space := PrefixTreeEnd sequences

theorem sequentialSpace : SequentialSpace Space :=
  PrefixTreeEnd.sequentialSpace fun _ hA hc ↦
    let ⟨x, hx, h⟩ := exists_seq_mem hA hc
    ⟨x, hx, .of_forall h⟩

theorem not_coherentSpace : ¬CoherentSpace Space := PrefixTreeEnd.not_coherentSpace limits_nonempty

theorem not_kcSpace : ¬KCSpace Space := PrefixTreeEnd.not_kcSpace limits_nonempty

end TopologyByExample.PerfectSetSequences
