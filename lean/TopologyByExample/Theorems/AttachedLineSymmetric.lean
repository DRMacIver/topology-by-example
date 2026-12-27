/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SymmetricQuotients
import all TopologyByExample.Theorems.CutPointExamples

/-!
# Symmetric systems and sequential order of attached lines

Attaching a line at every point preserves symmetrizability. To close a
set, first close its trace in each line, then close the resulting trace
in the zero section. For a nondiscrete Fréchet–Urysohn T₁ base this
gives a space of sequential order exactly two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem line_embedding (x : X) : IsEmbedding (line x) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_height (continuous_line x)

/-- Each point belongs to its own line and at most one further piece,
the zero section. This gives a point-finite cover testing openness. -/
theorem symmetrizable [Develop.Symmetrizable X] : Develop.Symmetrizable (AttachedLines X) := by
  let A : Option X → Set (AttachedLines X)
    | none => range zeroSection
    | some x => range (line x)
  refine Develop.Symmetrizable.of_pointFinite_cover A ?_
    (fun p ↦ ⟨some p.base, p.height, rfl⟩) ?_ ?_
  · rintro (_ | x)
    · exact (Develop.symm_iff closedEmbedding.isEmbedding.toHomeomorph).mp inferInstance
    · have : Develop.Developable ℝ := Develop.metric
      have : Develop.Semi ℝ := Develop.semi
      exact (Develop.symm_iff (line_embedding x).toHomeomorph).mp Develop.symm
  · intro p
    refine (finite_singleton (some p.base)).insert none |>.subset ?_
    rintro (_ | x) hx
    · exact Or.inl rfl
    · obtain ⟨t, rfl⟩ := hx
      exact Or.inr rfl
  · intro U hu
    exact open_iff.mpr ⟨(hu none).preimage closedEmbedding.isEmbedding.toHomeomorph.continuous,
      fun x ↦ (hu (some x)).preimage (line_embedding x).toHomeomorph.continuous⟩

/-- Attaching lines preserves and reflects symmetrizability. -/
theorem symmetrizable_iff : Develop.Symmetrizable (AttachedLines X) ↔
    Develop.Symmetrizable X :=
  ⟨fun _ ↦ Develop.Symmetrizable.of_isClosedEmbedding closedEmbedding, fun _ ↦ symmetrizable⟩

/-- Attaching lines preserves and reflects contractibility. -/
theorem contractible_iff : ContractibleSpace (AttachedLines X) ↔ ContractibleSpace X :=
  (homotopyEquiv X).some.contractibleSpace_iff.symm

private theorem closed_iff {S : Set (AttachedLines X)} :
    IsClosed S ↔ IsClosed (zeroSection ⁻¹' S) ∧ ∀ x, IsClosed (line x ⁻¹' S) := by
  simp only [← isOpen_compl_iff, open_iff, preimage_compl]

/-- Closing the line traces and then the trace on the zero section
already produces the full closure. -/
theorem mem_closure_iff_line {S : Set (AttachedLines X)} {p : AttachedLines X} :
    p ∈ closure S ↔ p.height ∈ closure (line p.base ⁻¹' S) ∨
      p.height = 0 ∧ p.base ∈ closure {x | 0 ∈ closure (line x ⁻¹' S)} := by
  let A := {x | 0 ∈ closure (line x ⁻¹' S)}
  let T := {z : AttachedLines X | z.height ∈ closure (line z.base ⁻¹' S) ∨
    z.height = 0 ∧ z.base ∈ closure A}
  have hc : IsClosed T := by
    apply closed_iff.mpr
    constructor
    · have he : zeroSection ⁻¹' T = closure A := by
        ext x
        exact ⟨fun h ↦ h.elim (fun hx ↦ subset_closure (s := A) hx) And.right,
          fun hx ↦ Or.inr ⟨rfl, hx⟩⟩
      rw [he]
      exact isClosed_closure
    · intro x
      by_cases hx : x ∈ closure A
      · have he : line x ⁻¹' T = closure (line x ⁻¹' S) ∪ {0} := by
          ext t
          exact or_congr Iff.rfl (and_iff_left hx)
        rw [he]
        exact isClosed_closure.union isClosed_singleton
      · have he : line x ⁻¹' T = closure (line x ⁻¹' S) := by
          ext t
          exact or_iff_left (fun h ↦ hx h.2)
        rw [he]
        exact isClosed_closure
  have hl (x : X) : closure (line x ⁻¹' S) ⊆ line x ⁻¹' closure S :=
    closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage (continuous_line x))
  have hz : closure A ⊆ zeroSection ⁻¹' closure S :=
    closure_minimal (fun x hx ↦ hl x hx) (isClosed_closure.preimage continuous_zeroSection)
  have hs : S ⊆ T := fun z hz ↦
    Or.inl (subset_closure (s := line z.base ⁻¹' S) (a := z.height) hz)
  refine ⟨fun h ↦ closure_minimal hs hc h, ?_⟩
  rcases p with ⟨x, t⟩
  rintro (h | ⟨ht, h⟩)
  · exact hl x h
  · change t = 0 at ht
    subst t
    exact hz h

/-- Over a Fréchet–Urysohn base, two sequential closure steps suffice. -/
theorem seqClosure_seqClosure [FrechetUrysohnSpace X] (S : Set (AttachedLines X)) :
    seqClosure (seqClosure S) = closure S := by
  have hl (x : X) : closure (line x ⁻¹' S) ⊆ line x ⁻¹' seqClosure S := by
    intro t ht
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp ht
    exact ⟨line x ∘ u, hu, ((continuous_line x).tendsto _).comp hut⟩
  refine Subset.antisymm (seqClosure_subset_closure.trans
    (closure_minimal seqClosure_subset_closure isClosed_closure)) ?_
  rintro ⟨x, t⟩ h
  rcases mem_closure_iff_line.mp h with h | ⟨ht, hx⟩
  · exact subset_seqClosure (hl x h)
  · change t = 0 at ht
    subst t
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨zeroSection ∘ u, fun n ↦ hl (u n) (hu n),
      (continuous_zeroSection.tendsto _).comp hut⟩

/-- At a nonisolated point of a T₁ base, points off the zero section
on the other lines witness the failure of the Fréchet–Urysohn property. -/
theorem discrete_of_frechet [T1Space X] [FrechetUrysohnSpace (AttachedLines X)] :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  rintro y hy rfl
  let S := {p : AttachedLines X | p.base ≠ y ∧ p.height ≠ 0}
  have hc : zeroSection y ∈ closure S := by
    refine mem_closure_iff_line.mpr (Or.inr ⟨rfl, closure_mono ?_ hy⟩)
    intro z hz
    exact closure_mono (s := ({0} : Set ℝ)ᶜ) (t := line z ⁻¹' S)
      (fun _ ht ↦ ⟨hz, ht⟩) (dense_compl_singleton (0 : ℝ) 0)
  obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp hc
  have hr : IsClosed (range u) := by
    refine closed_iff.mpr ⟨?_, fun z ↦ ?_⟩
    · have he : zeroSection ⁻¹' range u = ∅ := by
        refine eq_empty_iff_forall_notMem.mpr ?_
        rintro w ⟨n, hn⟩
        exact (hu n).2 (congrArg height hn)
      rw [he]
      exact isClosed_empty
    · have hf : {n | (u n).base = z}.Finite := by
        rw [← compl_compl {n | (u n).base = z}, ← mem_cofinite, Nat.cofinite_eq_atTop]
        by_cases h : y = z
        · subst z
          exact Eventually.of_forall fun n ↦ (hu n).1
        exact ((continuous_base.tendsto _).comp hut).eventually
          (isClosed_singleton.isOpen_compl.mem_nhds h)
      refine ((hf.image (height ∘ u)).subset ?_).isClosed
      rintro t ⟨n, hn⟩
      exact ⟨n, congrArg base hn, congrArg height hn⟩
  obtain ⟨n, hn⟩ := hr.mem_of_tendsto hut (Eventually.of_forall fun n ↦ mem_range_self n)
  exact (hu n).2 (congrArg height hn)

/-- Over a discrete base each line is an open copy of the real line. -/
theorem firstCountable_of_discrete [DiscreteTopology X] :
    FirstCountableTopology (AttachedLines X) := by
  constructor
  rintro ⟨x, t⟩
  have he : IsOpenEmbedding (line x) := by
    have hr : range (line x) = base ⁻¹' {x} := by
      ext ⟨y, s⟩
      exact ⟨fun ⟨_, h⟩ ↦ (congrArg base h).symm,
        fun h ↦ ⟨s, congrArg (fun v ↦ line v s) (show y = x from h).symm⟩⟩
    exact ⟨line_embedding x, hr.symm ▸ (isOpen_discrete _).preimage continuous_base⟩
  change (𝓝 (line x t)).IsCountablyGenerated
  rw [← he.map_nhds_eq]
  infer_instance

/-- Over a T₁ base the attached space is Fréchet–Urysohn precisely
for a discrete base. -/
theorem frechet_iff_discrete [T1Space X] :
    FrechetUrysohnSpace (AttachedLines X) ↔ DiscreteTopology X := by
  refine ⟨fun _ ↦ discrete_of_frechet, fun _ ↦ ?_⟩
  have := firstCountable_of_discrete (X := X)
  infer_instance

/-- Over a T₁ base the attached space is a W-space precisely for a discrete base. -/
theorem wSpace_iff_discrete [T1Space X] :
    WSpace (AttachedLines X) ↔ DiscreteTopology X := by
  refine ⟨fun _ ↦ frechet_iff_discrete.mp WSpace.frechet, fun _ ↦ ?_⟩
  have := firstCountable_of_discrete (X := X)
  exact WSpace.of_first

end TopologyByExample.AttachedLines
