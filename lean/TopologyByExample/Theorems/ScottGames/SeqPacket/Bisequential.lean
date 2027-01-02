/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Counterexample

/-!
# Countable refinements of convergent ultrafilters

Even the stronger bisequential property holds. Once the ultrafilter has
been fixed, countably many large sets suffice to force convergence to the
target. These sets need not be neighbourhoods of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

variable {ι : Type}

theorem rule_diag (f : Ultrafilter ι) (p : ι → Rule) :
    Can f fun r ↦ ∀ z ∉ limSet f (accept ∘ p), ∀ᶠ n in atTop, z ∉ accept (p (r n)) := by
  have hm : Can f fun r ↦ ∀ i : Bit, ∀ᶠ n in atTop,
      (p (r n)).g i.1 i.2 = (limitRule f p).g i.1 i.2 :=
    Can.all fun i ↦ Can.one (entry f p i.1 i.2)
  refine (((cutDiag f (Rule.left ∘ p)).and (cutDiag f (Rule.right ∘ p))).and hm).mono ?_
  rintro r ⟨⟨hl, hr⟩, he⟩ ⟨a, j, k⟩ hn
  rw [← limit_accept] at hn
  by_cases ha : name a ∈ (limitRule f p).left.val
  · by_cases hb : -name a ∈ (limitRule f p).right.val
    · filter_upwards [he (j, k)] with n hh h
      exact hn ⟨ha, hb, h.2.2.trans (le_of_eq hh)⟩
    exact (hr _ hb).mono fun n h h' ↦ h h'.2.1
  exact (hl _ ha).mono fun n h h' ↦ h h'.1

theorem can_tendsto {x : Space} (f : Ultrafilter Space) (h : (f : Filter Space) ≤ 𝓝 x) :
    Can f fun r ↦ Tendsto r atTop (𝓝 x) := by
  choose p _ he using fun c (y : Space) ↦
    (show Admissible (He.u y.ht) c (row y.E c) from y.bounds.1 c)
  have ht : Can f fun r ↦ ∀ s : Set.Iio x.ht, ∀ᶠ n in atTop, s.val < (r n).ht :=
    Can.all fun s ↦ Can.one (h ((open_height s.val).mem_nhds s.property))
  refine (ht.and (Can.all fun c ↦ rule_diag f (p c))).mono ?_
  rintro r ⟨hh, hm⟩
  refine converges (fun s hs ↦ hh ⟨s, hs⟩) ?_
  intro z hz
  have he' : (accept ∘ p z.1) = fun y ↦ row y.E z.1 := funext (he z.1)
  have hm' := hm z.1
  rw [he'] at hm'
  have ha : ∀ᶠ y in (f : Filter Space), z ∉ y.E := h ((open_miss z).mem_nhds hz)
  apply (hm' z.2 (Ultrafilter.eventually_not.mp ha)).mono
  intro n hn
  rwa [he z.1 (r n)] at hn

/-- Every ultrafilter converging to x admits a countably generated coarser
filter converging to x. -/
theorem bisequential (x : Space) (f : Ultrafilter Space) (h : (f : Filter Space) ≤ 𝓝 x) :
    ∃ g : Filter Space, g.IsCountablyGenerated ∧ (f : Filter Space) ≤ g ∧ g ≤ 𝓝 x := by
  obtain ⟨D, hc, hm, hd⟩ := can_tendsto f h
  obtain ⟨A, he⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have ha (k) : ∀ᶠ y in (f : Filter Space), y ∈ A k := by
    have hk : A k ∈ insert univ D := he.symm ▸ mem_range_self k
    rcases hk with hk | hk
    · exact Eventually.of_forall fun _ ↦ hk.symm ▸ mem_univ _
    exact hm _ hk
  let B (n : ℕ) : Set Space := {y | ∀ i ≤ n, y ∈ A i}
  have hb : Antitone B := fun _ _ h _ hy i hi ↦ hy i (hi.trans h)
  have bas := hasBasis_iInf_principal (s := B)
    (fun i j ↦ ⟨max i j, hb (le_max_left _ _), hb (le_max_right _ _)⟩)
  refine ⟨_, bas.isCountablyGenerated, bas.ge_iff.mpr ?_, bas.le_iff.mpr ?_⟩
  · exact fun n _ ↦ (eventually_all_finite (finite_Iic n)).mpr fun k _ ↦ ha k
  intro V hv
  by_contra hn
  have hne (n : ℕ) : ¬ B n ⊆ V := fun h' ↦ hn ⟨_, trivial, h'⟩
  choose r hr hr' using fun n ↦ Set.not_subset.mp (hne n)
  have ht : Tendsto r atTop (𝓝 x) := by
    apply hd
    intro W hw
    obtain ⟨i, rfl⟩ := (show W ∈ range A from he ▸ mem_insert_of_mem _ hw)
    exact (eventually_ge_atTop i).mono fun n hn ↦ hr n i hn
  exact (ht.eventually (eventually_mem_set.mpr hv)).exists.elim fun n h' ↦ hr' n h'

/-- Strong Fréchet selection for decreasing sequences of sets. -/
theorem strong_frechet (A : ℕ → Set Space) (x : Space) (ha : Antitone A)
    (hx : ∀ n, x ∈ closure (A n)) : ∃ a : ℕ → Space, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x) := by
  have bas := hasBasis_iInf_principal (s := A)
    (fun i j ↦ ⟨max i j, ha (le_max_left _ _), ha (le_max_right _ _)⟩)
  let F := 𝓝 x ⊓ ⨅ n, 𝓟 (A n)
  have : F.NeBot := ((basis_sets _).inf bas).neBot_iff.mpr fun {i} hi ↦
    mem_closure_iff_nhds.mp (hx i.2) i.1 hi.1
  have h := Ultrafilter.of_le F
  exact (can_tendsto _ (h.trans inf_le_left)).pick (fun n y ↦ y ∈ A n)
    (fun n ↦ bas.ge_iff.mp (h.trans inf_le_right) n trivial)

end TopologyByExample.SeqPacket
