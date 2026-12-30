/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JonesPiCharacter
public import TopologyByExample.Theorems.Paracompactness

/-!
# Two bounds on closed discrete sets from countable π-character

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.JonesPiCharacter

noncomputable section

open Cardinal

variable {X : Type*} [TopologicalSpace X]

/-- A normal ccc space of countable π-character cannot contain
a closed discrete set of cardinality continuum. -/
theorem no_continuum [NormalSpace X] (hc : HasCountableChainCondition X)
    [CountablePiCharacter X] :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  intro h
  obtain ⟨J, e, T, K, hi, _, bound, hcl, trace⟩ := restrict hc h
  let d (t : T) := e ⁻¹' (K t)
  have onto : Function.Surjective d := by
    intro A
    have hs : e '' A ⊆ (e '' Aᶜ)ᶜ := by
      rintro _ ⟨j, hj, rfl⟩ ⟨k, hk, he⟩
      exact hk (hi he ▸ hj)
    obtain ⟨U, hu, ha, hU⟩ := normal_exists_closure_subset (hcl A) (hcl Aᶜ).isOpen_compl hs
    obtain ⟨t, ht, htu⟩ := trace U hu
    refine ⟨t, Subset.antisymm (fun j h ↦ ?_) (fun j h ↦ ht (ha (mem_image_of_mem _ h)))⟩
    by_contra hn
    exact hU (htu h) (mem_image_of_mem _ hn)
  have lt : #J < #(Set J) := by rw [mk_set]; exact cantor _
  exact lt.not_ge ((mk_le_of_surjective onto).trans bound)

/-- Countable paracompactness also suffices for the bound. Each sequence
of approximating sets is assigned its own point of the closed discrete set.
At that point the diagonal function records a missed index whenever possible. -/
theorem no_continuum_paracompact [hp : CountablyParacompactSpace X]
    (hc : HasCountableChainCondition X) [CountablePiCharacter X] :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  classical
  intro h
  obtain ⟨J, e, T, K, hi, hj, bound, hcl, trace⟩ := restrict hc h
  obtain ⟨t₀, _⟩ := trace univ isOpen_univ
  have : Nonempty T := ⟨t₀⟩
  have hseq : #(ℕ → T) ≤ #J := by
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    refine (power_le_power_right bound).trans_eq ?_
    rw [hj, ← two_power_aleph0, ← Cardinal.power_mul, aleph0_mul_aleph0]
  obtain ⟨i⟩ := (Cardinal.le_def _ _).mp hseq
  let miss (g : ℕ → T) : ℕ :=
    if q : ∃ n, e (i g) ∉ K (g n) then Nat.find q else 0
  let φ (j : J) := miss (Function.invFun i j)
  let F (n : ℕ) := e '' {j | n ≤ φ j}
  have hm : Antitone F := fun _ _ h ↦ image_mono fun j hj ↦ h.trans hj
  have hem : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨j, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨k, hk, he⟩ := mem_iInter.mp hx (φ j + 1)
    obtain rfl := hi he
    exact Nat.not_succ_le_self _ hk
  obtain ⟨U, hu, hf, _, he⟩ := hp.exists_open_iInter_closure_eq_empty
    (fun _ ↦ hcl _) hm hem
  choose g hg hgu using fun n ↦ trace _ (hu n)
  have q : ∃ n, e (i g) ∉ K (g n) := by
    by_contra! hn
    exact eq_empty_iff_forall_notMem.mp he _ (mem_iInter.mpr fun n ↦ hgu n (hn n))
  have hφ : φ (i g) = Nat.find q := by
    simp only [φ, Function.leftInverse_invFun i.injective g, miss, dite_eq_left q]
  exact Nat.find_spec q (hg _ (show e (i g) ∈ U (Nat.find q) from
    hf _ ⟨i g, hφ.ge, rfl⟩))

end

end TopologyByExample.JonesPiCharacter
