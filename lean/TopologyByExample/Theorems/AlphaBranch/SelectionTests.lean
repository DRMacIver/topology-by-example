/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.TinyBundle014
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Ordinary selection and uniform tests with restricted memberships

Take a γ-cover to mean an infinite family of proper subsets covering
each point cofinitely often. Require the complements of its members
to lie in a given class. Under closure of that class under nonempty
finite unions, single selection for these covers gives exactly the
uniform α₂ test. Openness of the covers is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples

variable {X : Type*} {P : Set X → Prop}

/-- γ-covers in which the sets omitted by individual members satisfy P. -/
@[expose] def gammaTests (P : Set X → Prop) : Set (Set (Set X)) :=
  {𝒰 | IsGammaCover 𝒰 ∧ ∀ U ∈ 𝒰, P Uᶜ}

private theorem of_eventually {U : ℕ → Set X} (hp : ∀ i, P (U i)ᶜ)
    (hne : ∀ i, U i ≠ univ) (he : ∀ x, ∀ᶠ i in atTop, x ∈ U i) :
    range U ∈ gammaTests P := by
  refine ⟨isGammaCover_range_of_eventually U hne he, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact hp i

/-- Single selection gives an indexed selection. Thin the rows in
advance to prevent repeated choices from hiding infinitely many
missed rows. -/
theorem indexed_of_tests (h : SOne (gammaTests P) (gammaTests P))
    (U : ℕ → ℕ → Set X) (ho : ∀ n m, P (U n m)ᶜ)
    (he : ∀ x n, ∀ᶠ m in atTop, x ∈ U n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ n in atTop, x ∈ U n (g n) := by
  classical
  let E (i : ℕ) := ∃ k, U i k = univ
  by_cases hE : ∀ i, E i
  · choose g hg using hE
    exact ⟨g, fun x ↦ Eventually.of_forall fun n ↦ (hg n).symm ▸ mem_univ x⟩
  obtain ⟨j, hj⟩ := not_forall.mp hE
  let r (i) := if E i then j else i
  have hr (i) : ¬E (r i) := by
    unfold r
    split <;> assumption
  have hu (i) : range (U (r i)) ∈ gammaTests P :=
    of_eventually (ho _) (fun k hk ↦ hr i ⟨k, hk⟩) fun x ↦ he x _
  obtain ⟨w, hi, hw⟩ := choose_distinct (fun m ↦ range (U (r m.unpair.1)))
    (fun _ ↦ (hu _).1.infinite)
  let V (n k) := w (Nat.pair n k)
  have hv (n k) : V n k ∈ range (U (r n)) := by
    simpa only [V, Nat.unpair_pair] using hw (Nat.pair n k)
  have hV (n) : range (V n) ∈ gammaTests P :=
    of_eventually (fun k ↦ (hu n).2 _ (hv n k))
      (fun k hk ↦ (hu n).1.not_univ (hk ▸ hv n k))
      ((hu n).1.eventually_mem_of_injective (hv n)
        (fun _ _ h ↦ (Nat.pair_eq_pair.mp (hi h)).2))
  obtain ⟨A, ha, hA⟩ := h (fun n ↦ range (V n)) hV
  have hai : Injective A := by
    intro n m h
    obtain ⟨k, hk⟩ := ha n
    obtain ⟨l, hl⟩ := ha m
    exact (Nat.pair_eq_pair.mp (hi (hk.trans (h.trans hl.symm)))).1
  have hc (n) : ∃ k, A n ⊆ U n k := by
    by_cases hp : E n
    · obtain ⟨k, hk⟩ := hp
      exact ⟨k, hk.symm ▸ subset_univ _⟩
    obtain ⟨k, hk⟩ := ha n
    have h' := hv n k
    rw [show r n = n from ite_eq_right hp, hk] at h'
    obtain ⟨l, hl⟩ := h'
    exact ⟨l, hl.symm.subset⟩
  choose g hg using hc
  exact ⟨g, fun x ↦ (hA.1.eventually_mem_of_injective (fun n ↦ mem_range_self n) hai x).mono
    fun n hn ↦ hg n hn⟩

/-- Single selection always implies the uniform α₂ test. -/
theorem two_of_single (h : SOne (gammaTests P) (gammaTests P)) : OnFamilies .two P := by
  refine two_of_diagonal fun V hv he ↦ ?_
  obtain ⟨g, hg⟩ := indexed_of_tests h (fun n k ↦ (V n k)ᶜ)
    (fun n k ↦ by rw [compl_compl]; exact hv _ _) he
  exact ⟨g, hg⟩

/-- For classes closed under nonempty finite unions, the weakest
uniform test suffices for single selection. -/
theorem four_iff_single
    (hu : ∀ U : ℕ → Set X, (∀ i, P (U i)) → ∀ n, P (⋃ i ∈ Iic n, U i)) :
    OnFamilies .four P ↔ SOne (gammaTests P) (gammaTests P) := by
  refine ⟨fun h U hU ↦ ?_, fun h ↦ (two_iff_four hu).mp (two_of_single h)⟩
  choose V hv hi using fun n ↦ (hU n).1.exists_injective_seq
  obtain ⟨g, hg⟩ := h.diagonal hu (fun n k ↦ (V n k)ᶜ)
    (fun n k ↦ (hU n).2 _ (hv n k)) fun x n ↦
      ((hU n).1.eventually_mem_of_injective (hv n) (hi n) x).mono fun _ ↦ not_not.mpr
  exact ⟨fun n ↦ V n (g n), fun n ↦ hv n _, of_eventually
    (fun n ↦ (hU n).2 _ (hv n _)) (fun n hn ↦ (hU n).1.not_univ (hn ▸ hv n _))
    fun x ↦ (hg x).mono fun _ ↦ not_not.mp⟩

/-- Closed omissions give precisely the ordinary open γ-covers. -/
theorem gammaTests_closed [TopologicalSpace X] :
    gammaTests (fun U : Set X ↦ IsClosed U) = gammaCovers X := by
  ext 𝒰
  exact ⟨fun h ↦ ⟨⟨h.1.toIsCover, fun U hu ↦ isClosed_compl_iff.mp (h.2 U hu)⟩, h.1⟩,
    fun h ↦ ⟨h.2, fun U hu ↦ (h.1.isOpen U hu).isClosed_compl⟩⟩

end TopologyByExample.Alpha.Orthogonal
