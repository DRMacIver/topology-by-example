/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoradialFan
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Sober
import all TopologyByExample.Theorems.PseudoradialFan
import Mathlib.Order.Zorn

/-!
# Irreducible subsets of sequentially closed sets

In a pseudoradial space with countable fan tightness, a decreasing sequence of
closed sets whose intersections with a sequentially closed set accumulate at
a given point still has that property at its intersection. Hereditary
Lindelöfness extends this to chains, so there is a minimal such closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] {A : Set X} {x : X}

private theorem mem_of_specializes (h : IsSeqClosed A) {y : X}
    (hy : y ∈ A) (hx : x ∈ closure ({y} : Set X)) : x ∈ A := by
  exact h (fun _ ↦ hy) (tendsto_const_nhds.mono_right
    (specializes_iff_mem_closure.mpr hx).nhds_le_nhds)

variable [RadialMore.Pseudo X]

/-- Fan selections commute with taking a decreasing intersection inside a
sequentially closed set, at a point outside it. -/
theorem adheres_inter (h : FanTightness .fin X) (ha : IsSeqClosed A) (hx : x ∉ A)
    (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n))
    (hc : ∀ n, x ∈ closure (A ∩ ⋂ i ≤ n, F i)) :
    x ∈ closure (A ∩ ⋂ i, F i) := by
  obtain ⟨B, hb, hfin, hcl⟩ := h.out x _ hc
  obtain ⟨u, r, hu, hr, hp⟩ := enumerate hfin hcl (by
    intro y hy hyx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact hx (mem_of_specializes ha (hb i hi).1 hyx))
  refine mem_closure_iff.mpr fun U ho hxu ↦ ?_
  obtain ⟨y, hy, φ, hφ, ht⟩ := RadialMore.Pseudo.subsequence_in_open ho hxu hp
  refine ⟨y, hy, ha (fun n ↦ (hb _ (hu (φ n))).1) ht, mem_iInter.mpr fun i ↦ ?_⟩
  apply (hf i).mem_of_tendsto ht
  filter_upwards [(hr.comp hφ.tendsto_atTop).eventually (eventually_ge_atTop i)] with n hn
  exact mem_iInter₂.mp (hb _ (hu (φ n))).2 i hn

variable [HereditarilyLindelofSpace X]

private theorem chain_inter (h : FanTightness .fin X) (ha : IsSeqClosed A) (hx : x ∉ A)
    {c : Set (Set X)} (hc : ∀ F ∈ c, IsClosed F ∧ x ∈ closure (A ∩ F))
    (hchain : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
    x ∈ closure (A ∩ ⋂₀ c) := by
  have hcov : (⋂₀ c)ᶜ ⊆ ⋃ F ∈ c, Fᶜ := by
    rw [sInter_eq_biInter, compl_iInter₂]
  obtain ⟨d, hd, hcount, hsub⟩ :=
    (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover_image
      (fun F hF ↦ (hc F hF).1.isOpen_compl) hcov
  obtain ⟨F₀, h₀⟩ := hne
  obtain ⟨F, he⟩ := (hcount.insert F₀).exists_eq_range (insert_nonempty _ _)
  have hF (n) : F n ∈ c := insert_subset h₀ hd (he.symm ▸ mem_range_self n)
  have hle : (⋂ n, F n) ⊆ ⋂₀ c := by
    intro y hy
    by_contra hn
    obtain ⟨Z, hz, hnz⟩ := mem_iUnion₂.mp (hsub hn)
    obtain ⟨n, rfl⟩ := show Z ∈ range F from he ▸ mem_insert_of_mem _ hz
    exact hnz (mem_iInter.mp hy n)
  refine closure_mono (inter_subset_inter_right A hle) (adheres_inter h ha hx F
    (fun i ↦ (hc _ (hF i)).1) fun n ↦ ?_)
  have lower (m : ℕ) : ∃ D ∈ c, ∀ i ≤ m, D ⊆ F i := by
    induction m with
    | zero =>
      exact ⟨F 0, hF _, fun i hi ↦ (Nat.eq_zero_of_le_zero hi) ▸ Subset.rfl⟩
    | succ m ih =>
      obtain ⟨D, hd, hb⟩ := ih
      have hd' : IsChain (· ⊇ ·) c := hchain.symm
      obtain ⟨E, he, h₁, h₂⟩ := hd'.directedOn _ hd _ (hF (m + 1))
      refine ⟨E, he, fun i hi ↦ ?_⟩
      rcases eq_or_lt_of_le hi with rfl | hi
      · exact h₂
      exact h₁.trans (hb i (Nat.le_of_lt_succ hi))
  obtain ⟨D, hd, hb⟩ := lower n
  exact closure_mono (inter_subset_inter_right A (subset_iInter₂ hb)) (hc _ hd).2

/- Every neighbourhood of a point outside the sequentially closed set
meets the minimal closed part. -/
private theorem minimal_irreducible (h : FanTightness .fin X) (ha : IsSeqClosed A)
    (hc : x ∈ closure A) (hx : x ∉ A) :
    ∃ M : Set X, IsClosed M ∧ IsIrreducible (A ∩ M) ∧ x ∈ closure (A ∩ M) ∧
      ∀ D ⊆ M, IsClosed D → x ∈ closure (A ∩ D) → M ⊆ D := by
  let P := {F : Set X | IsClosed F ∧ x ∈ closure (A ∩ F)}
  obtain ⟨M, -, hm⟩ := zorn_superset_nonempty P (fun c hcp hchain hne ↦
    ⟨⋂₀ c, ⟨isClosed_sInter fun _ hF ↦ (hcp hF).1,
      chain_inter h ha hx (fun _ hF ↦ hcp hF) hchain hne⟩, fun _ hF ↦ sInter_subset_of_mem hF⟩)
    univ ⟨isClosed_univ, by simpa⟩
  obtain ⟨hM, hmA⟩ := hm.prop
  refine ⟨M, hM, ⟨closure_nonempty_iff.mp ⟨x, hmA⟩,
    isPreirreducible_iff_isClosed_union_isClosed.mpr ?_⟩, hmA,
    fun _ hs hd hh ↦ hm.2 ⟨hd, hh⟩ hs⟩
  intro U V hu hv hcov
  have sub : A ∩ M ⊆ (A ∩ (M ∩ U)) ∪ (A ∩ (M ∩ V)) := by
    intro y hy
    exact (hcov hy).imp (fun h ↦ ⟨hy.1, hy.2, h⟩) (fun h ↦ ⟨hy.1, hy.2, h⟩)
  have hh := closure_mono sub hmA
  rw [closure_union] at hh
  rcases hh with h | h
  · exact Or.inl (inter_subset_right.trans
      ((hm.2 (show M ∩ U ∈ P from ⟨hM.inter hu, h⟩) inter_subset_left).trans inter_subset_right))
  exact Or.inr (inter_subset_right.trans
    ((hm.2 (show M ∩ V ∈ P from ⟨hM.inter hv, h⟩) inter_subset_left).trans inter_subset_right))

/-- A point missing from a sequentially closed set is already in the closure
of one of its irreducible subsets. -/
theorem irreducible_subset (h : FanTightness .fin X) (ha : IsSeqClosed A)
    (hc : x ∈ closure A) (hx : x ∉ A) :
    ∃ B ⊆ A, IsIrreducible B ∧ x ∈ closure B := by
  obtain ⟨M, -, hi, hcl, -⟩ := minimal_irreducible h ha hc hx
  exact ⟨A ∩ M, inter_subset_left, hi, hcl⟩

/-- Sobriety at locally closed points suffices to recover sequentiality. -/
theorem sequential_td [TDSpace X] [QuasiSober X] (h : FanTightness .fin X) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  by_contra hn
  obtain ⟨B, hb, hi, hc⟩ := irreducible_subset h ha hx hn
  let y := hi.genericPoint
  have he : closure ({y} : Set X) = closure B := hi.genericPoint_closure_eq
  obtain ⟨U, Z, hu, hz, heq⟩ := TDSpace.isLocallyClosed_singleton y
  have hy : y ∈ U ∩ Z := heq ▸ mem_singleton y
  have hby : y ∈ closure B := he ▸ subset_closure (mem_singleton y)
  obtain ⟨b, hbu, hbb⟩ := mem_closure_iff.mp hby U hu hy.1
  have hbz := closure_minimal (singleton_subset_iff.mpr hy.2) hz
  have hby' : b = y := by
    change b ∈ ({y} : Set X)
    rw [heq]
    exact ⟨hbu, hbz (he.ge (subset_closure hbb))⟩
  exact hn (mem_of_specializes ha (hby' ▸ hb hbb) (he.ge hc))

/-- In the R₀ case any member of the irreducible subset is generic for its closure. -/
theorem sequential_r0 [R0Space X] [QuasiSober X] (h : FanTightness .fin X) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  by_contra hn
  obtain ⟨B, hb, hi, hc⟩ := irreducible_subset h ha hx hn
  obtain ⟨b, hbb⟩ := hi.1
  have hby := specializes_iff_mem_closure.mpr
    (hi.genericPoint_closure_eq.ge (subset_closure hbb))
  have hyx := specializes_iff_mem_closure.mpr (hi.genericPoint_closure_eq.ge hc)
  exact hn (mem_of_specializes ha (hb hbb) (specializes_iff_mem_closure.mp
    (hby.symm.trans hyx)))

end TopologyByExample.FanTightness
