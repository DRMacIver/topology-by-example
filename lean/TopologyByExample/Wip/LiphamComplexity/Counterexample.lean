/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Vertices
public import TopologyByExample.Wip.LiphamComplexity.PlaneCuts
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.SparseTwin053
import TopologyByExample.Theorems.UniversalSpaces

/-!
# A locally compact Polish counterexample to countable splitting

The plane indices consist of a discrete copy of the vertices and a separate
convergent sequence for each row. Repeated identifications join each index
to its vertex. Only the single contacts along the rows are marked.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

noncomputable section

open Filter
namespace AlternatingRows

instance : TopologicalSpace Vertex := ⊥
instance : DiscreteTopology Vertex := ⟨rfl⟩

local instance : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
local instance : SecondCountableTopology (OnePoint ℕ) :=
  PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact

/-- One distinguished plane per vertex, plus a copy of each row's positive
even positions and limit. -/
abbrev Index := Vertex ⊕ (Row × OnePoint ℕ)

/-- The vertex whose answer a plane should receive. -/
def label : Index → Vertex
  | .inl v => v
  | .inr (i, n) => n.elim i.2.1 (fun k ↦ pos i (2 * k + 2))

theorem stable_iff (f : Vertex → Bool) : Stable f ↔ Continuous (f ∘ label) := by
  rw [continuous_sum_dom, continuous_prod_of_discrete_left]
  have h (i : Row) : Continuous (fun n : OnePoint ℕ ↦ f (label (.inr (i, n)))) ↔
      ∀ᶠ k : ℕ in atTop, f (pos i (2 * k + 2)) = f i.2.1 := by
    rw [OnePoint.continuous_iff, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
      Nat.cofinite_eq_atTop]
    refine ⟨fun ht ↦ ht.1 ((isOpen_discrete {f i.2.1}).mem_nhds rfl), fun he ↦
      ⟨?_, continuous_of_discreteTopology⟩⟩
    apply (tendsto_const_nhds (x := f i.2.1)).congr'
    filter_upwards [he] with k hk
    exact hk.symm
  exact ⟨fun hs ↦ ⟨continuous_of_discreteTopology, fun i ↦ (h i).mpr (hs i)⟩,
    fun hc i ↦ (h i).mp (hc.2 i)⟩

/-- Left summand for marked contacts, right summand for repeated links
between a plane and the distinguished plane of its label. -/
abbrev Edge := Contact ⊕ (Index × ℕ)

/-- Plane indices at the two ends of a contact or repeated link. -/
def ends : Edge → Bool → Index
  | .inl (i, n), false => .inl (pos i n)
  | .inl (i, n), true => .inl (pos i (n + 1))
  | .inr (s, _), false => s
  | .inr (s, _), true => .inl (label s)

/-- The quotient realizing the alternating rows. -/
abbrev Example := Planes.Space ends

/-- Only the contacts, with no repeated links, are marked. -/
def mark (e : Contact) : Example := Planes.joint ends (.inl e)

theorem inj_mark : Function.Injective mark :=
  (Planes.inj_joint ends).comp Sum.inl_injective

theorem closed_marks {A : Set Example} (ha : A ⊆ range mark) : IsClosed A := by
  apply Planes.closed_joints ends
  intro x hx
  obtain ⟨e, rfl⟩ := ha hx
  exact ⟨.inl e, rfl⟩

theorem discrete_marks : IsDiscrete (range mark) :=
  isDiscrete_iff_forall_mem_exists_isClosed.mpr fun A ha ↦
    ⟨A, closed_marks ha, inter_eq_self_of_subset_left ha⟩

/-- The realization is locally compact and Polish. -/
theorem topology : LocallyCompactSpace Example ∧ PolishSpace Example := by
  have : WeaklyLocallyCompactSpace Index :=
    weaklyLocallyCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact Planes.polish ends

private theorem factor {g : Index → Bool} (hf : (Planes.changes ends g).Finite) :
    ∃ f : Vertex → Bool, g = f ∘ label ∧ {e | ¬Respects f e}.Finite := by
  let f := g ∘ Sum.inl
  refine ⟨f, funext fun s ↦ ?_, ?_⟩
  · obtain ⟨n, hn⟩ := (hf.preimage
      (f := fun n : ℕ ↦ Sum.inr (s, n)) (fun _ _ _ _ h ↦
        (Prod.mk.inj (Sum.inr.inj h)).2)).exists_notMem
    exact Classical.byContradiction fun h ↦ hn h
  · exact hf.preimage (f := Sum.inl) Sum.inl_injective.injOn

/-- Every finite deletion leaves the space preconnected. -/
theorem finite_deletions (F : Set Example) (hf : F.Finite) : IsPreconnected Fᶜ := by
  refine Planes.preconnected ends ?_ F hf
  intro g hc hfin s t
  obtain ⟨f, rfl, hf'⟩ := factor hfin
  have h := constant ((stable_iff f).mpr hc) hf'
  exact (h (label s)).trans (h (label t)).symm

/-- If a colour class contains the marked contacts on which a stable
nonconstant assignment changes, its deletion disconnects the quotient. -/
theorem cut {A : Set Example} (ha : A ⊆ range mark)
    {f : Vertex → Bool} (hs : Stable f) (hn : ∃ x y, f x ≠ f y)
    (hc : ∀ e, ¬Respects f e → mark e ∈ A) : ¬IsPreconnected Aᶜ := by
  obtain ⟨x, y, hxy⟩ := hn
  refine Planes.separated ends ((stable_iff f).mp hs) (s := .inl x) (t := .inl y)
    hxy ?_ ?_
  · intro z hz
    obtain ⟨e, rfl⟩ := ha hz
    exact ⟨.inl e, rfl⟩
  · rintro (e | ⟨s, n⟩) he
    · exact hc e he
    · exact (he rfl).elim

/-- No partition of the marked set into two parts works. -/
theorem no_split : ¬CanSplit (range mark) := by
  classical
  rintro ⟨A, B, -, h, ha, hb⟩
  let a (e : Contact) := decide (mark e ∈ A)
  obtain ⟨b, f, hs, hn, hc⟩ := monochrome a
  have hm (e) (he : ¬Respects f e) : a e = b := Classical.byContradiction fun h' ↦
    he (hc e h')
  cases b with
  | true =>
    exact cut (h ▸ subset_union_left) hs hn (fun e he ↦ of_decide_eq_true (hm e he)) ha
  | false =>
    apply cut (A := B) (h ▸ subset_union_right) hs hn _ hb
    intro e he
    have hu : mark e ∈ A ∪ B := h.symm ▸ mem_range_self e
    exact hu.resolve_left (of_decide_eq_false (hm e he))

theorem connected (F : Set Example) (hf : F.Finite) : IsConnected Fᶜ := by
  have : Nonempty Vertex := ⟨.root false⟩
  obtain ⟨e, he⟩ := (hf.preimage inj_mark.injOn).exists_notMem
  exact ⟨⟨mark e, he⟩, finite_deletions F hf⟩

/-- Two disjoint lines away from the matching show why the example does
not answer the biconnected question. -/
theorem not_biconnected : ¬BiconnectedSpace Example := by
  intro h
  let line (b : Bool) (t : ℝ) := Planes.project ends (.inl (.root b), t, 1)
  have hi {b c : Bool} {t u : ℝ} (he : line b t = line c u) : b = c ∧ t = u := by
    rcases (Planes.equal ends).mp he with h' | ⟨e, a, _, h', -⟩
    · simpa using h'
    · exact (one_ne_zero (congrArg (fun x : Planes.Source Index ↦ x.2.2) h')).elim
  have hc (b) : IsPreconnected (range (line b)) := isPreconnected_range
    ((Planes.continuous_project ends).comp
      (continuous_const.prodMk (continuous_id.prodMk continuous_const)))
  have hn (b) : ¬(range (line b)).Subsingleton := fun hs ↦
    zero_ne_one (hi (hs (mem_range_self 0) (mem_range_self 1))).2
  have hd : Disjoint (range (line false)) (range (line true)) := by
    apply disjoint_left.mpr
    rintro _ ⟨t, rfl⟩ ⟨u, he⟩
    exact Bool.false_ne_true (hi he).1.symm
  exact (BiconnectedSpace.subsingleton_or_subsingleton (hc false) (hc true) hd).elim
    (hn false) (hn true)

/-- In any compact metric presentation the example is both Gδ and Fσ.
It is never closed because it contains infinitely many closed discrete marks. -/
theorem complexity {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] [CompactSpace Y]
    {f : Example → Y} (hf : IsEmbedding f) :
    IsGδ (range f) ∧ IsGδ (range f)ᶜ ∧ ¬IsClosed (range f) := by
  have := topology.1
  have := topology.2
  refine ⟨isGδ_range_of_isEmbedding hf, ?_, ?_⟩
  · obtain ⟨K, hk, he⟩ := isSigmaCompact_range hf.continuous
    rw [← he, compl_iUnion]
    exact IsGδ.iInter fun n ↦ (hk n).isClosed.isOpen_compl.isGδ
  · intro h
    have : CompactSpace Example := isCompact_univ_iff.mp
      (hf.isCompact_iff.mpr (by rw [image_univ]; exact h.isCompact))
    have : Nonempty Vertex := ⟨.root false⟩
    exact infinite_range_of_injective inj_mark
      ((closed_marks Subset.rfl).isCompact.finite discrete_marks)

/-- A Hilbert cube presentation of the counterexample at Borel level two. -/
theorem cube :
    ∃ f : Example → (ℕ → unitInterval), IsEmbedding f ∧ IsGδ (range f) ∧
      IsGδ (range f)ᶜ ∧ ¬IsClosed (range f) := by
  have := topology.2
  obtain ⟨f, hf⟩ := UniversalSpaces.exists_isEmbedding_hilbertCube (X := Example)
  exact ⟨f, hf, complexity hf⟩

/-- ZFC refutation, with local compactness in addition to Polishness. -/
theorem counterexample :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ LocallyCompactSpace X ∧
      (∀ F : Set X, F.Finite → IsConnected Fᶜ) ∧
        ∃ D : Set X, D.Countable ∧ IsClosed D ∧ IsDiscrete D ∧ ¬CanSplit D :=
  ⟨Example, inferInstance, topology.2, topology.1, connected, range mark,
    countable_range mark, closed_marks Subset.rfl, discrete_marks, no_split⟩

end AlternatingRows
end
end TopologyByExample.LiphamComplexity
