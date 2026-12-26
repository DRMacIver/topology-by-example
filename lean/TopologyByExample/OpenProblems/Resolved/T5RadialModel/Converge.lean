/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Cofinal
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Expansion

/-!
# From topological expansions to selections in the incidence table

An escaping list on a cofinal domain has a convergent subsequence
missing its own limit. Choose a basic set inside each open expansion
and use the same cofinal indices to code the choices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Set Cardinal Function Filter Topology TopologicalSpace

variable {Z : Type} {r : OmegaOne → Z} {O : OmegaOne → Set Z}

variable {δ A f : ZFSet.{0}} {u : ℕ → ZFSet.{0}}

/-- The convergent neighbourhood property needed in addition to sequential compactness. -/
def Expands (Z : Type) [TopologicalSpace Z] : Prop :=
  ∀ (g : ℕ → Z) (z : Z), Tendsto g atTop (𝓝 z) → (∀ n, g n ≠ z) →
    ∃ U : ℕ → Set Z, (∀ n, IsOpen (U n) ∧ g n ∈ U n) ∧
      ∀ W : Set Z, IsOpen W → z ∈ W → ∀ᶠ n in atTop, U n ⊆ W

/-- Every subspace of a completely normal compact Hausdorff space admits expansions. -/
theorem expands_subspace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] (S : Set X) : Expands S := by
  intro g z hg hn
  obtain ⟨U, ho, he⟩ := CompactHausdorff.Radiality.expand
    (IsEmbedding.subtypeVal.tendsto_nhds_iff.mp hg)
    (fun n h ↦ hn n (Subtype.ext h))
  refine ⟨fun n ↦ Subtype.val ⁻¹' U n, fun n ↦
    ⟨(ho n).1.preimage continuous_subtypeVal, (ho n).2⟩, fun W hw hz ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  exact (he V hv hz).mono fun _ h ↦ preimage_mono h

/-- Graph of the basic-set choices. -/
def choices (u : ℕ → ZFSet.{0}) (i : ℕ → OmegaOne) :=
  ZFSet.range fun n ↦ ZFSet.pair (u n) (idx (i n))

/-- Read the choice at one selected index. -/
theorem choice_iff (h : Trace δ A u) (i : ℕ → OmegaOne) (n : ℕ) (y : ZFSet.{0}) :
    ZFSet.pair (u n) y ∈ choices u i ↔ y = idx (i n) := by
  constructor
  · intro hy
    obtain ⟨m, hm⟩ := ZFSet.mem_range.mp hy
    obtain ⟨he, hu⟩ := ZFSet.pair_inj.mp hm
    obtain rfl := h.inj he
    exact hu.symm
  rintro rfl
  exact ZFSet.mem_range.mpr ⟨n, rfl⟩

/-- The choices form an internal function on the cofinal subsequence. -/
theorem choices_func (h : Trace δ A u) (i : ℕ → OmegaOne) :
    ZFSet.IsFunc (ZFSet.range u) first (choices u i) := by
  constructor
  · intro z hz
    obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_range.mpr ⟨n, rfl⟩, idx_mem _⟩
  intro β hβ
  obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hβ
  exact ⟨_, (choice_iff h i n _).mpr rfl, fun _ ↦ (choice_iff h i n _).mp⟩

namespace Numbering

variable (s : Numbering r)

private theorem record_expansion {g : ℕ → Z} {z : Z} {i : ℕ → OmegaOne}
    (ha : Cofinal δ A) (h : Trace δ A u) (hf : ZFSet.IsFunc A s.points f)
    (hg : ∀ n, ZFSet.pair (u n) (s.p (g n)) ∈ f)
    (hi : ∀ n, g n ∈ O (i n))
    (hu : ∀ j, z ∈ O j → ∀ᶠ n in atTop, O (i n) ⊆ O j) :
    Expansion first s.points (s.table O) δ (ZFSet.range u) f (s.p z) (choices u i) := by
  refine ⟨choices_func h i, ?_, ?_⟩
  · intro β hb x _ hfx k _ hk
    obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hb
    obtain rfl := (isFunction_of_isFunc hf).2 _ _ _ hfx (hg n)
    obtain rfl := (choice_iff h i n k).mp hk
    exact (s.read O _ _).mpr (hi n)
  intro a ha' hz
  obtain ⟨j, rfl⟩ := of_idx ha'
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hu j ((s.read O _ _).mp hz))
  refine ⟨_, ha.1 (h.mem n), fun β hb he k _ hk ↦ ?_⟩
  obtain ⟨m, rfl⟩ := ZFSet.mem_range.mp hb
  obtain rfl := (choice_iff h i m k).mp hk
  exact s.sub (hn m (h.mono.lt_iff_lt.mp (ZFSet.rank_lt_of_mem he)).le)

variable [TopologicalSpace Z] [SeqCompactSpace Z]

/-- Sequential compactness and expansions imply the selection test. -/
theorem selection (hb : IsTopologicalBasis (range O)) (hex : Expands Z) :
    Selection world first s.points (s.table O) := by
  intro δ hd hl A _ ha f _ hf he
  obtain ⟨u, ht⟩ := trace hd hl ha
  choose g hg using fun n ↦ ZFSet.mem_range.mp (apply_mem_codomain hf (ht.mem n))
  have hg' (n) : ZFSet.pair (u n) (s.p (g n)) ∈ f := by
    rw [hg]
    exact StageReflection.edge hf (ht.mem n)
  obtain ⟨z, φ, hφ, hlim⟩ := SeqCompactSpace.tendsto_subseq g
  have hz : s.p z ∈ s.points := ZFSet.mem_range.mpr ⟨_, rfl⟩
  obtain ⟨ε, hε, hu⟩ := he _ hz
  have hn : ∀ᶠ n in atTop, g (φ n) ≠ z := by
    filter_upwards [(ht.comp hφ).high ε hε] with n hn h
    exact hu _ (ht.mem (φ n)) hn (h ▸ hg' (φ n))
  obtain ⟨ψ, hψ, hn'⟩ := extraction_of_frequently_atTop hn.frequently
  obtain ⟨U, ho, hw⟩ := hex _ _ (hlim.comp hψ.tendsto_atTop) hn'
  have hchoose (n) : ∃ i, g (φ (ψ n)) ∈ O i ∧ O i ⊆ U n := by
    obtain ⟨_, ⟨i, rfl⟩, h, hs⟩ := hb.exists_subset_of_mem_open (ho n).2 (ho n).1
    exact ⟨i, h, hs⟩
  choose i hi hs using hchoose
  have htr := ht.comp (hφ.comp hψ)
  obtain ⟨hc, hy⟩ := htr.cofinal ha.1
  refine ⟨_, mem_univ _, hc, hy, _, hz, _, mem_univ _,
    s.record_expansion ha htr hf (fun n ↦ hg' (φ (ψ n))) hi ?_⟩
  exact fun j hj ↦ (hw _ (hb.isOpen (mem_range_self j)) hj).mono fun n h ↦ (hs n).trans h

end Numbering

end TopologyByExample.Forcing.IncidenceTable
