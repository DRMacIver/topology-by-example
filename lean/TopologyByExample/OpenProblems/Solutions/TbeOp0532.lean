/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0532.Charts
public import TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Nyikos’s questions about strong ω-boundedness

The dense union of the compact graph slices has noncompact closure. Finitely many false-bit
charts cannot cover it because sufficiently late rows for a finite set of ordinals have a common
extension.

L. F. Aurichi, “Examples from trees, related to discrete subsets, pseudo-radiality and
ω-boundedness”, Topology Appl. 156 (2009), 775–782, doi:10.1016/j.topol.2008.09.015, answered
this question using an Aronszajn tree. We checked the abstract for this attribution. I. Juhász,
J. van Mill and W. Weiss, “Variations on ω-boundedness”, Israel J. Math. 194 (2013), 745–766,
doi:10.1007/s11856-012-0062-8, Theorems 3.4 and 4.1–4.3, give a compactification construction
and stronger properties. The proof here uses their strategy of compactifying countably many
compact slices and retaining bounded points of the remainder. The finite words, graph closure,
and compact-chart arguments are our direct construction.

For #1695 the counterexample exists in ZFC itself. Countable compactness follows from
ω-boundedness, so the same space refutes the proposed universal assertion in every model of ZFC.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hi : Injective m) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The finite-time graph as a map into the example. -/
noncomputable def liftGraph (n : ℕ) (z : Seq D) : X m :=
  ⟨⟨graph m n z, subset_closure (mem_iUnion.mpr ⟨n,mem_range_self _⟩)⟩, graph_mem m hi n z⟩

include hm in
omit [T2Space D] in
/-- Each finite-time slice is compact. -/
theorem compact_slice (n : ℕ) : IsCompact (range (liftGraph m hi n)) :=
  isCompact_range (((cont_graph m hm n).subtype_mk _).subtype_mk _)

omit [CompactSpace D] [T2Space D] in
/-- The union of the finite-time slices remains dense after deleting the full cuts. -/
theorem dense_slices : Dense (⋃ n, range (liftGraph m hi n)) := by
  intro x
  rw [closure_subtype,closure_subtype]
  apply closure_mono _ x.val.property
  intro p h
  obtain ⟨n,z,rfl⟩ := mem_iUnion.mp h
  exact ⟨(liftGraph m hi n z).val,⟨liftGraph m hi n z,mem_iUnion.mpr ⟨n,mem_range_self _⟩,rfl⟩,rfl⟩

include hi in
omit [CompactSpace D] [T2Space D] in
/-- No finite family of the false-bit charts covers the example. -/
theorem not_compact : ¬CompactSpace (X m) := by
  classical
  intro h
  have open' (a : OmegaOne) : IsOpen (inChart m a) :=
    (clopen_chart m a).isOpen.preimage continuous_subtypeVal
  have cover : (univ : Set (X m)) ⊆ ⋃ a, inChart m a := by
    rintro x _
    obtain ⟨a,ha⟩ := x.property
    exact mem_iUnion.mpr ⟨a,ha⟩
  obtain ⟨t,ht⟩ := isCompact_univ.elim_finite_subcover _ open' cover
  let b := t.sup id
  have incl (a : t) : ∀ᶠ n in atTop, Tower.row a n <+: Tower.row b n := by
    have hab : a.val ≤ b := Finset.le_sup (f := id) a.property
    rcases hab.lt_or_eq with h|h
    · exact Tower.eventually_prefix _ _ h
    · exact Filter.Eventually.of_forall fun _ ↦ by simp [h]
  obtain ⟨n,hn⟩ := ((Filter.eventually_all).mpr incl).exists
  obtain ⟨z,hz⟩ := cyl_nonempty m (Tower.row b n)
  let x := liftGraph m hi n z
  obtain ⟨a,ha,hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  have pos : code m n z a = true := (Set.mem_iff_boolIndicator _ _).mp
    (cyl_mono m (hn ⟨a,ha⟩) hz)
  change code m n z a = false at hx
  exact nomatch (pos.symm.trans hx : true = false)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532
open OpenProblems.Opit2Ch18To37 OpenProblems.Opit1SetTheoretic

/-- Nyikos’s first-countable ω-bounded example is not strongly ω-bounded (#0532). -/
theorem example_exists : NyikosFirstCountableOmegaBoundedNotStronglyOmegaBounded := by
  obtain ⟨D,t,c,h,f,m,hi,hm⟩ := Markers.exists_markers
  refine ⟨Graph.X m,inferInstance,inferInstance,Graph.space_fc m hm,
    Graph.omega_bounded m hm hi,?_⟩
  intro contra
  have comp := contra (fun n ↦ range (Graph.liftGraph m hi n))
    (Graph.compact_slice m hi hm)
  rw [(Graph.dense_slices m hi).closure_eq] at comp
  exact Graph.not_compact m hi (isCompact_univ_iff.mp comp)

/-- Strong ω-boundedness need not follow from first countability and ω-boundedness (#2963). -/
theorem not_universal : ¬NyikosOmegaBoundedFirstCountableStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f o _ ⟨K,hK,rfl⟩

/-- Even countable compactness with first countability does not suffice (#1695). -/
theorem not_countably_compact_universal :
    ¬NyikosFirstCountableCountablyCompactStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f (countablyCompactSpace_of_omegaBounded o) _ ⟨K,hK,rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0532
