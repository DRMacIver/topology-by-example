/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Spaces.PsiProfiles

/-!
# Countable paracompactness of indexed Ψ-spaces

Ishikawa’s criterion can be tested on decreasing families of tips. The
sets of integers used to expand them must eventually avoid each trace
up to finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions.Data

open Set Topology

variable {I : Type} (A : Data I)

/-- A tip belongs to the closure of a set of natural points exactly when
that set meets the corresponding trace infinitely often. -/
theorem tip_mem_closure_iff (i : I) (Z : Set ℕ) :
    A.tip i ∈ closure (A.pt '' Z) ↔ (A.trace i ∩ Z).Infinite := by
  constructor
  · intro hx hfin
    let a : range A.trace := ⟨_, mem_range_self i⟩
    obtain ⟨_, hy, n, hn, rfl⟩ := mem_closure_iff.mp hx _
      (PsiSpace.isOpen_basic a hfin.toFinset) (PsiSpace.mem_basic a _)
    obtain ⟨hm, he⟩ := PsiSpace.inl_mem_basic_iff.mp hy
    exact he (hfin.mem_toFinset.mpr ⟨hm, hn⟩)
  intro h
  apply mem_closure_iff.mpr
  intro U hu hi
  obtain ⟨n, ⟨hn, hz⟩, hn'⟩ := h.exists_notMem_finite (A.isOpen_iff.mp hu i hi)
  exact ⟨A.pt n, by_contra fun hno ↦ hn' ⟨hn, hno⟩, mem_image_of_mem _ hz⟩

/-- A combinatorial form of Ishikawa’s criterion. -/
def Expansions : Prop :=
  ∀ S : ℕ → Set I, Antitone S → ⋂ n, S n = ∅ → ∃ Z : ℕ → Set ℕ,
    (∀ n, ∀ i ∈ S n, (A.trace i \ Z n).Finite) ∧ ∀ i, ∃ n, (A.trace i ∩ Z n).Finite

/-- Countable paracompactness is equivalent to the existence of expansions
on the natural points for each decreasing sequence of sets of tips. -/
theorem countablyParacompactSpace_iff : CountablyParacompactSpace A.Space ↔ A.Expansions := by
  rw [countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty]
  constructor
  · intro h S hs he
    have hi : ⋂ n, A.tip '' S n = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      obtain ⟨i, _, rfl⟩ := mem_iInter.mp hx 0
      exact eq_empty_iff_forall_notMem.mp he i (mem_iInter.mpr fun n ↦
        A.injective_tip.mem_set_image.mp (mem_iInter.mp hx n))
    obtain ⟨G, hg, hsg, he'⟩ := h (fun n ↦ A.tip '' S n) (fun _ ↦ A.isClosed_tips _)
      (fun _ _ h ↦ image_mono (hs h)) hi
    refine ⟨fun n ↦ A.pt ⁻¹' G n, fun n i hi ↦
      A.isOpen_iff.mp (hg n) i (hsg n (mem_image_of_mem _ hi)), fun i ↦ ?_⟩
    by_contra! hinf
    exact eq_empty_iff_forall_notMem.mp he' (A.tip i) (mem_iInter.mpr fun n ↦
      closure_mono (image_preimage_subset A.pt (G n)) ((A.tip_mem_closure_iff i _).mpr (hinf n)))
  intro h F hf hm he
  have hem : ⋂ n, A.tip ⁻¹' F n = ∅ := by rw [← preimage_iInter, he, preimage_empty]
  obtain ⟨Z, hz, hi⟩ := h _ (fun _ _ h ↦ preimage_mono (hm h)) hem
  let G (n : ℕ) := F n ∪ A.pt '' (Z n \ Iic n)
  have ho (n : ℕ) : IsOpen (G n) := by
    apply A.isOpen_iff.mpr
    rintro i (hx | ⟨m, _, he⟩)
    · apply ((hz n i hx).union (finite_Iic n)).subset
      intro m hm
      by_cases hmn : m ∈ Iic n
      · exact .inr hmn
      exact .inl ⟨hm.1, fun h ↦ hm.2 (.inr (mem_image_of_mem _ ⟨h, hmn⟩))⟩
    cases he
  refine ⟨G, ho, fun _ ↦ subset_union_left, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  rcases A.cases_space x with ⟨m, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr
      (eq_empty_iff_forall_notMem.mp he (A.pt m)))
    obtain ⟨_, rfl, hmem⟩ := mem_closure_iff.mp (mem_iInter.mp hx (max n m)) _
      (PsiSpace.isOpen_singleton_nat m) rfl
    rcases hmem with h | ⟨k, hk, he⟩
    · exact hn (hm (le_max_left n m) h)
    obtain rfl := PsiSpace.nat.inj he
    exact hk.2 (mem_Iic.mpr (le_max_right n k))
  obtain ⟨n, hn⟩ := hi i
  have hc := mem_iInter.mp hx n
  rw [show G n = F n ∪ A.pt '' (Z n \ Iic n) from rfl, closure_union, (hf n).closure_eq] at hc
  rcases hc with h | h
  · exact (A.infinite i).inter_of_finite_sdiff (hz n i h) hn
  exact (A.tip_mem_closure_iff i _).mp h (hn.subset (inter_subset_inter_right _ sdiff_subset))

end TopologyByExample.PsiPartitions.Data
