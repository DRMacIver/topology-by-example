/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Spaces.IrregularLattice
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Topology.Piecewise

/-!
# A non-zero-dimensional Hausdorff space with dense Vietoris selection values

Problem TBE-OP-2481 (V. Gutev and T. Nogura, *Selection problems for hyperspaces*, Open Problems
in Topology II, Question 11) asks for an infinite Hausdorff space `X` that is not
zero-dimensional although the points `s(X)`, for `s` a Vietoris continuous selection on the
nonempty closed sets, are dense in `X`. The irregular lattice of `Spaces.IrregularLattice` is such
a space. Order it one column at a time, each column with its isolated points first and its base
point last, and put the corner last. Every principal initial segment is clopen, which makes the
least-point selector continuous. Giving an isolated point priority on the clopen set of closed
sets containing it yields a continuous selector taking the whole space to that point, and the
isolated points are dense. The lattice has no clopen neighbourhood of the corner inside the
corner's basic neighbourhood, so it is not zero-dimensional.

The witness is Hausdorff but not regular; the question for regular spaces is not addressed
here. For the question as printed, with Hausdorff spaces, the answer is elementary.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2481

open IrregularLattice

private abbrev X := IrregularLattice
private abbrev Hyp := VietorisHyperspace X
private abbrev Ranks := WithTop (ℕ ×ₗ WithTop ℕ)

private def rank : X → Ranks
  | corner => ⊤
  | base i => ↑(toLex (i, (⊤ : WithTop ℕ)))
  | iso i k => ↑(toLex (i, (k : WithTop ℕ)))

private theorem rank_injective : Function.Injective rank := by
  rintro (_ | i | ⟨i, k⟩) (_ | j | ⟨j, l⟩) h <;> simp_all [rank]

private def segment (x : X) := {y | rank y ≤ rank x}

private theorem clopen_segment (x : X) : IsClopen (segment x) := by
  have hcols (n : ℕ) : IsClopen (⋃ j ∈ Finset.range n, baseNhd j 0) :=
    isClopen_biUnion_finset fun j _ ↦ ⟨isClosed_baseNhd j 0, isOpen_baseNhd j 0⟩
  cases x with
  | corner =>
    have : segment corner = univ := by ext; simp [segment, rank]
    exact this ▸ isClopen_univ
  | base i =>
    convert hcols (i + 1) using 1
    ext y
    cases y <;> simp [segment, rank, Prod.Lex.toLex_le_toLex] <;> omega
  | iso i k =>
    have hfin : IsClopen (⋃ j ∈ Finset.range (k + 1), ({iso i j} : Set X)) :=
      isClopen_biUnion_finset fun j _ ↦ ⟨isClosed_singleton_iso i j, isOpen_singleton_iso i j⟩
    convert (hcols i).union hfin using 1
    ext y
    cases y <;> simp [segment, rank, Prod.Lex.toLex_le_toLex]

private noncomputable def firstPoint (F : Hyp) : X :=
  (InvImage.wf rank wellFounded_lt).min F.val F.property.2

private theorem first_mem (F : Hyp) : firstPoint F ∈ F.val :=
  (InvImage.wf rank wellFounded_lt).min_mem F.val F.property.2

private theorem first_le (F : Hyp) (y : X) (hy : y ∈ F.val) : rank (firstPoint F) ≤ rank y :=
  le_of_not_gt ((InvImage.wf rank wellFounded_lt).not_lt_min F.val hy)

private theorem open_upper {U : Set X} (h : IsOpen U) :
    IsOpen {F : Hyp | F.val ⊆ U} := isOpen_generateFrom_of_mem (Or.inl ⟨U, h, rfl⟩)

private theorem open_hit {U : Set X} (h : IsOpen U) :
    IsOpen {F : Hyp | (F.val ∩ U).Nonempty} := isOpen_generateFrom_of_mem (Or.inr ⟨U, h, rfl⟩)

private theorem continuous_first : Continuous firstPoint := by
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  let x := firstPoint F
  let C := segment x
  have hc : IsClopen C := clopen_segment x
  have hx : x ∈ C := le_refl (rank x)
  have hsub : F.val ⊆ Cᶜ ∪ U := by
    intro y hy
    by_cases h : y ∈ C
    · have e : y = x := rank_injective (le_antisymm h (first_le F y hy))
      exact Or.inr (e ▸ hF)
    · exact Or.inl h
  have hnh := (open_upper (hc.1.isOpen_compl.union hU)).mem_nhds hsub
  have hhit := (open_hit hc.2).mem_nhds (show (F.val ∩ C).Nonempty from ⟨x, first_mem F, hx⟩)
  apply mem_of_superset (inter_mem hnh hhit)
  rintro G ⟨hG, y, hy, hyC⟩
  have hC : firstPoint G ∈ C := (first_le G y hy).trans hyC
  exact (hG (first_mem G)).resolve_left (fun h ↦ h hC)

private theorem clopen_contains_iso (i k : ℕ) :
    IsClopen {F : Hyp | iso i k ∈ F.val} := by
  have h₁ := open_hit (isOpen_singleton_iso i k)
  have h₂ := open_upper (isClosed_singleton_iso i k).isOpen_compl
  constructor
  · apply isOpen_compl_iff.mp
    convert h₂ using 1
    ext F
    simp
  · convert h₁ using 1
    ext F
    simp

private theorem attained_iso (i k : ℕ) :
    ∃ s : Hyp → X, Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = iso i k := by
  classical
  let D := {F : Hyp | iso i k ∈ F.val}
  let s := D.piecewise (fun _ ↦ iso i k) firstPoint
  refine ⟨s, continuous_piecewise ?_ continuousOn_const continuous_first.continuousOn, ?_,
    ⟨⟨corner, trivial⟩, by apply piecewise_eq_of_mem; exact mem_univ (iso i k)⟩⟩
  · rw [isClopen_iff_frontier_eq_empty.mp (clopen_contains_iso i k)]
    simp
  · intro F
    by_cases h : iso i k ∈ F.val <;> simp [s, D, h, first_mem]

private theorem not_zero_dim : ¬ SmallInductiveDimLe 0 X := by
  intro hz
  obtain ⟨V, ho, hc, hs, hf⟩ := hz corner _ (isOpen_cornerNhd 0) corner_mem_cornerNhd
  obtain ⟨N, _, hN⟩ := hasBasis_nhds_corner.mem_iff.mp (ho.mem_nhds hc)
  have h := base_mem_interior_closure hN (le_refl N)
  rw [(isClopen_iff_frontier_eq_empty.mpr hf).isClosed.closure_eq, ho.interior_eq] at h
  exact base_notMem_cornerNhd (hs h)

/-- The irregular lattice has dense selection values and fails small inductive dimension zero. -/
theorem proved : Opit2Ch01To17.GutevNoguraNonZeroDimDenseSelectionValues := by
  let : Infinite X := Infinite.of_injective base (by intro i j; simp)
  refine ⟨X, inferInstance, inferInstance, inferInstance, not_zero_dim, ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨i, k, hik⟩ : ∃ i k, iso i k ∈ U := by
    cases x with
    | corner =>
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).1 hx |>.exists
      exact ⟨n, n, hn n n le_rfl le_rfl⟩
    | base i =>
      obtain ⟨k, hk⟩ := (isOpen_iff.mp hU).2 i hx |>.exists
      exact ⟨i, k, hk k le_rfl⟩
    | iso i k => exact ⟨i, k, hx⟩
  exact ⟨iso i k, hik, attained_iso i k⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2481
