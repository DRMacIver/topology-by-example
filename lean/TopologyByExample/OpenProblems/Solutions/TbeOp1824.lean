/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Theorems.CardinalityBounds
import Mathlib.Analysis.Real.Cardinality

/-!
# Alexandroff duplicates of LΣ(≤ ω)-spaces

This formalizes Theorem 3.1 of F. Casarrubias Segura, O. Okunev and C.G. Paniagua Ramírez,
*Some results on LΣ(κ)-spaces*, Comment. Math. Univ. Carolin. 49 (2008), 667–675.
Give each point a distinct label in a second-countable metric space. For each old compact
fiber and label, the new fiber contains the inner copy of the old fiber together with at
most one outer point of that label. The compact tube lemma gives upper semicontinuity.
The original indexing space can be non-T₀, since indistinguishable indices have equal fibers.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DoubleLSigma

section

variable {X M : Type} [TopologicalSpace X] [T2Space X]
  [TopologicalSpace M] [SecondCountableTopology M] (p : M → Set X)

open Cardinal
open scoped Cardinal

/-- Separate distinct compact fibers before counting points in the union. -/
theorem labels (hcov : ⋃ z, p z = Set.univ)
    (hc : ∀ z, IsCompact (p z) ∧ SecondCountableTopology (p z))
    (hu : ∀ U : Set X, IsOpen U → IsOpen {z : M | p z ⊆ U}) : Nonempty (X ↪ ℝ × ℝ) := by
  classical
  let R := range p
  let rep (r : R) : M := r.property.choose
  have hrep (r : R) : p (rep r) = r.val := r.property.choose_spec
  let k (r : R) := SeparationQuotient.mk (rep r)
  have hk : Injective k := by
    intro r s heq
    have hm := inseparable_iff_forall_isOpen.mp (SeparationQuotient.mk_eq_mk.mp heq)
    apply Subtype.ext
    ext x
    have he := hm _ (hu ({x}ᶜ) isOpen_compl_singleton)
    change p (rep r) ⊆ {x}ᶜ ↔ p (rep s) ⊆ {x}ᶜ at he
    simpa [hrep, subset_compl_comm] using not_congr he
  let : SecondCountableTopology (SeparationQuotient M) :=
    SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology
  have hr : #R ≤ #ℝ := (mk_le_of_injective hk).trans (mk_real ▸
    (cardinal_mk_le_continuum_of_secondCountable_t0 (X := SeparationQuotient M)))
  let l : R ↪ ℝ := (Classical.choice (show Nonempty (R ↪ ℝ) from hr))
  have hcard (r : R) : #r.val ≤ #ℝ := by
    have : SecondCountableTopology r.val := hrep r ▸ (hc _).2
    rw [mk_real]
    exact cardinal_mk_le_continuum_of_secondCountable_t0
  let j (r : R) : r.val ↪ ℝ := Classical.choice (show Nonempty (r.val ↪ ℝ) from hcard r)
  choose z hz using fun x : X ↦ mem_iUnion.mp (hcov ▸ mem_univ x)
  let t (x : X) : R := ⟨p (z x), mem_range_self _⟩
  let w (x : X) : t x |>.val := ⟨x, hz x⟩
  refine ⟨⟨fun x ↦ (l (t x), j (t x) (w x)), ?_⟩⟩
  intro x y h
  have ht : t x = t y := l.injective (congrArg Prod.fst h)
  have hj := congrArg Prod.snd h
  change j (t x) (w x) = j (t y) (w y) at hj
  have h_aux {r s : R} (eq : r = s) (u : r.val) (v : s.val) (h : j r u = j s v) :
      u.val = v.val := by
    subst s
    exact congrArg Subtype.val ((j r).injective h)
  exact h_aux ht _ _ hj

end

section

open AlexandroffDuplicate
variable {X : Type} [TopologicalSpace X] [T2Space X] {L : Type} [TopologicalSpace L] [T1Space L]

/-- The two presentations of the duplicate topology agree. -/
theorem doubleTopology :
    Opit2Ch01To17.alexandroffDoubleTopology X =
      AlexandroffDuplicate.instTopologicalSpace (Y := X) := by
  apply le_antisymm
  · apply le_generateFrom
    rintro S ((⟨U, hU, rfl⟩ | ⟨x, rfl⟩) | ⟨x, rfl⟩)
    · apply isOpen_generateFrom_of_mem
      refine Or.inr ⟨U, ∅, hU, ?_⟩
      ext p; simp
    · exact isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)
    · apply isOpen_generateFrom_of_mem
      refine Or.inr ⟨univ, {x}, isOpen_univ, ?_⟩
      ext p; simp
  · apply le_generateFrom
    rintro S (⟨x, rfl⟩ | ⟨U, F, hU, rfl⟩)
    · exact isOpen_singleton_outer x
    · rw [show U ×ˢ (univ : Set Bool) = fst ⁻¹' U from by
        ext p
        change ((p.1 ∈ U ∧ True) ↔ p.1 ∈ U)
        simp]
      exact (isOpen_fst_preimage hU).sdiff ((F.finite_toSet.image
        (outer : X → AlexandroffDuplicate X)).isClosed)

def fiber (s : Set X) (j : X → L) (t : L) : Set (AlexandroffDuplicate X) :=
  inner '' s ∪ outer '' {x ∈ s | j x = t}

omit [TopologicalSpace L] [T1Space L] in
theorem fiber_props {s : Set X} (hs : IsCompact s) [SecondCountableTopology s]
    (j : X ↪ L) (t : L) :
    IsCompact (fiber s j t) ∧ SecondCountableTopology (fiber s j t) := by
  let A := {x ∈ s | j x = t}
  have : Subsingleton A :=
    ⟨fun x y ↦ Subtype.ext (j.injective (x.property.2.trans y.property.2.symm))⟩
  let g : s ⊕ A → AlexandroffDuplicate X := Sum.elim (inner ∘ Subtype.val) (outer ∘ Subtype.val)
  have hg : Continuous g := continuous_sum_dom.mpr
    ⟨continuous_inner.comp continuous_subtypeVal, continuous_of_discreteTopology⟩
  have hi : Injective g := by
    rintro (x | x) (y | y) eq
    · exact congrArg Sum.inl (Subtype.ext (inner_inj.mp eq))
    · exact (inner_ne_outer _ _ eq).elim
    · exact (outer_ne_inner _ _ eq).elim
    · exact congrArg Sum.inr (Subsingleton.elim _ _)
  have hr : range g = fiber s j t := by
    ext p
    constructor
    · rintro ⟨x | x, rfl⟩
      · exact Or.inl ⟨_, x.property, rfl⟩
      · exact Or.inr ⟨_, x.property, rfl⟩
    · rintro (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
      · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  have : CompactSpace s := isCompact_iff_compactSpace.mp hs
  rw [← hr]
  exact ⟨isCompact_range hg,
    (hg.isClosedEmbedding hi).isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology⟩

def allowed (U : Set (AlexandroffDuplicate X)) (j : X → L) :=
  {p : X × L | inner p.1 ∈ U ∧ (j p.1 = p.2 → outer p.1 ∈ U)}

/-- Upper semicontinuity of the map assigning the inner point together with its
outer copy when the label agrees. -/
theorem open_allowed {U : Set (AlexandroffDuplicate X)} (hU : IsOpen U) (j : X → L) :
    IsOpen (allowed U j) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨x,t⟩ h
  obtain ⟨W, hW, hsub⟩ := mem_nhds_inner_iff.mp (hU.mem_nhds h.1)
  let T : Set L := if outer x ∈ U then univ else {j x}ᶜ
  have hT : T ∈ 𝓝 t := by
    dsimp [T]
    split
    · exact Filter.univ_mem
    · exact isOpen_compl_singleton.mem_nhds (fun eq ↦ ‹outer x ∉ U› (h.2 eq.symm))
  filter_upwards [prod_mem_nhds hW hT] with p hp
  refine ⟨hsub _ hp.1 (inner_ne_outer _ _), fun hpt ↦ ?_⟩
  by_cases hx : p.1 = x
  · by_contra hn
    have hb : outer x ∉ U := hx ▸ hn
    have ht' : p.2 ≠ j x := by simpa [T, hb] using hp.2
    exact ht' (hpt.symm.trans (congrArg j hx))
  · exact hsub _ hp.1 (fun eq ↦ hx (outer_inj.mp eq))

end

section

open AlexandroffDuplicate

theorem proved : Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega := by
  intro X _ hX h
  classical
  obtain ⟨M, tM, hM, p, hcov, hc, hu⟩ := h
  obtain ⟨j⟩ := labels p hcov hc hu
  rw [doubleTopology]
  let q (v : M × (ℝ × ℝ)) := fiber (p v.1) j v.2
  refine ⟨M × (ℝ × ℝ), inferInstance, inferInstance, q, ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro d
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hcov ▸ mem_univ (fst d))
    refine mem_iUnion.mpr ⟨(m, j (fst d)), ?_⟩
    induction d using AlexandroffDuplicate.induction with
    | inner x => exact Or.inl ⟨_, hm, rfl⟩
    | outer x => exact Or.inr ⟨_, ⟨hm, rfl⟩, rfl⟩
  · intro v
    let : SecondCountableTopology (p v.1) := (hc _).2
    exact fiber_props (hc _).1 j v.2
  · intro U hU
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨m,t⟩ ht
    have hsub : p m ×ˢ {t} ⊆ allowed U j := by
      rintro ⟨x, y⟩ ⟨hx, rfl : y = t⟩
      exact ⟨ht (Or.inl ⟨x, hx, rfl⟩), fun he ↦ ht (Or.inr ⟨x, ⟨hx, he⟩, rfl⟩)⟩
    obtain ⟨G, V, hG, hV, hm, htV, hp⟩ := generalized_tube_lemma (hc m).1
      isCompact_singleton (open_allowed hU j) hsub
    filter_upwards [prod_mem_nhds ((hu G hG).mem_nhds hm)
      (hV.mem_nhds (htV (mem_singleton t)))] with v hv
    rintro _ (⟨x, hx, rfl⟩ | ⟨x, ⟨hx, he⟩, rfl⟩)
    · exact (hp (show (x, v.2) ∈ G ×ˢ V from ⟨hv.1 hx, hv.2⟩)).1
    · exact (hp (show (x, v.2) ∈ G ×ˢ V from ⟨hv.1 hx, hv.2⟩)).2 he

end

end TopologyByExample.OpenProblems.Solutions.DoubleLSigma

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Alexandroff duplication preserves membership in LΣ(≤ ω). -/
theorem TbeOp1824.proved : Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega :=
  DoubleLSigma.proved

end TopologyByExample.OpenProblems.Solutions
