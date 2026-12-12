/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Clopen

/-!
# The graph compactification for Nyikos’s question

A word specifies a clopen cylinder in a countable product of the marker space. Encode which
cylinders a sequence meets at stage n and take the closure of these graphs over the convergent
sequence. At the limit, the set of true coordinates is an initial segment of the countable
ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
noncomputable section
variable {D : Type} [TopologicalSpace D] (m : OmegaOne → D)
/-- Countable sequences in the marker space. -/
abbrev Seq (D : Type) := ℕ → D
/-- Time, the marker sequence, and the Boolean cylinder coordinates. -/
abbrev Ambient (D : Type) := OnePoint ℕ × Seq D × (OmegaOne → Bool)

/-- Sequences beginning with the marked points in a prescribed word. -/
def cyl : List OmegaOne → Set (Seq D)
  | [] => univ
  | a :: w => {z | z 0 = m a ∧ (fun n ↦ z (n+1)) ∈ cyl w}

/-- A finite word specifies a clopen cylinder. -/
theorem clopen_cyl (hm : ∀ a, IsClopen ({m a} : Set D)) (w : List OmegaOne) :
    IsClopen (cyl m w) := by
  induction w with
  | nil => exact isClopen_univ
  | cons a w ih =>
    exact ((hm a).preimage (continuous_apply 0)).inter
      (ih.preimage (continuous_pi fun i ↦ continuous_apply (i+1)))

omit [TopologicalSpace D] in
/-- Every finite word of markers extends to an infinite sequence. -/
theorem cyl_nonempty (w : List OmegaOne) : (cyl m w).Nonempty := by
  induction w with
  | nil => exact ⟨fun _ ↦ m ⊥,trivial⟩
  | cons a w ih =>
    obtain ⟨z,hz⟩ := ih
    exact ⟨(fun | 0 => m a | i+1 => z i), rfl,hz⟩

omit [TopologicalSpace D] in
/-- Extending a word shrinks its cylinder. -/
theorem cyl_mono {u v : List OmegaOne} (h : u <+: v) : cyl m v ⊆ cyl m u := by
  obtain ⟨v,rfl⟩ := h
  induction u with
  | nil => exact subset_univ _
  | cons a w ih => exact fun _ hz ↦ ⟨hz.1,ih hz.2⟩

omit [TopologicalSpace D] in
/-- Every letter of a satisfied word occurs as a marker in the sequence. -/
theorem marker_mem {a : OmegaOne} {w : List OmegaOne} (h : a ∈ w) {z : Seq D}
    (hz : z ∈ cyl m w) : m a ∈ range z := by
  induction w generalizing z with
  | nil => simp at h
  | cons b w ih =>
    rcases List.mem_cons.mp h with rfl|h
    · exact ⟨0,hz.1⟩
    · obtain ⟨n,hn⟩ := ih h hz.2
      exact ⟨n+1,hn⟩

/-- Whether the given point meets the cylinder for each ordinal. -/
noncomputable def code (n : ℕ) (z : Seq D) (a : OmegaOne) : Bool :=
  (cyl m (Tower.row a n)).boolIndicator z

/-- Cylinder tests are continuous in the sequence variable. -/
theorem continuous_code (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) :
    Continuous (code m n) :=
  continuous_pi fun _ ↦ (continuous_boolIndicator_iff_isClopen _).2 (clopen_cyl m hm _)

/-- A point of the graph at finite time. -/
noncomputable def graph (n : ℕ) (z : Seq D) : Ambient D := (n,z,code m n z)

/-- The union of the finite-time graphs. -/
def graphs : Set (Ambient D) := ⋃ n, range (graph m n)

/-- The compact closure of the union of the graphs. -/
abbrev Z := ↥(closure (graphs m))

/-- The points of the compactification with a false ordinal bit. -/
def Xset : Set (Z m) := {p | ∃ a, p.val.2.2 a = false}

/-- The space obtained by omitting the points whose bits are all true. -/
abbrev X := ↥(Xset m)

omit [TopologicalSpace D] in
/-- A finite-time code has at most countably many true bits. -/
theorem small_code (hi : Injective m) (n : ℕ) (z : Seq D) :
    {a | code m n z a = true}.Countable := by
  apply ((countable_range z).preimage hi).mono
  intro a ha
  exact marker_mem m (Tower.mem_row a n)
    ((Set.mem_iff_boolIndicator _ _).mpr ha)

omit [TopologicalSpace D] in
/-- Every finite-time graph point has some false bit. -/
theorem graph_mem (hi : Injective m) (n : ℕ) (z : Seq D) :
    ∃ a, code m n z a = false := by
  by_contra! h
  exact not_countable_univ (α := OmegaOne)
    ((small_code m hi n z).mono fun a _ ↦ Bool.eq_true_of_not_eq_false (h a))

/-- The parametrization of each graph slice is continuous. -/
theorem cont_graph (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) : Continuous (graph m n) :=
  continuous_const.prodMk (continuous_id.prodMk (continuous_code m hm n))

/-- Taking the closure adds no points at a finite time. -/
theorem finite_slice [CompactSpace D] [T2Space D] (hm : ∀ a, IsClopen ({m a} : Set D))
    {p : Ambient D} (hp : p ∈ closure (graphs m)) {n : ℕ} (hn : p.1 = n) :
    p ∈ range (graph m n) := by
  let E : Set (OnePoint ℕ) := {(n : OnePoint ℕ)}
  have openE : IsOpen E := by
    convert OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ)) using 1
    simp [E]
  have hc : IsClosed ((Prod.fst ⁻¹' E)ᶜ ∪ range (graph m n)) :=
    (openE.preimage continuous_fst).isClosed_compl.union
      (isCompact_range (cont_graph m hm _)).isClosed
  apply (closure_minimal ?_ hc hp).resolve_left
  · exact fun h ↦ h (show p.1 ∈ E from hn)
  · intro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    by_cases h : k = n
    · subst k; exact Or.inr (mem_range_self _)
    · exact Or.inl fun bad ↦ h (OnePoint.coe_injective (show (k : OnePoint ℕ) = n from bad))

/-- At time infinity a true bit forces all earlier bits to be true. -/
theorem remainder_order {p : Ambient D} (hp : p ∈ closure (graphs m)) (hinf : p.1 = ∞)
    {a b : OmegaOne} (ab : a < b) (hb : p.2.2 b = true) : p.2.2 a = true := by
  obtain ⟨N,hN⟩ := eventually_atTop.1 (Tower.eventually_prefix b a ab)
  let E : Set (OnePoint ℕ) := (↑) '' (Iio N : Set ℕ)
  have cE : IsClosed E := ((finite_lt_nat N).image _).isClosed
  let A : Set (Ambient D) := {p | p.2.2 a = true}
  let B : Set (Ambient D) := {p | p.2.2 b = false}
  have bit (i : OmegaOne) : Continuous (fun p : Ambient D ↦ p.2.2 i) :=
    (continuous_apply _).comp (continuous_snd.comp continuous_snd)
  have hc : IsClosed ((Prod.fst ⁻¹' E) ∪ B ∪ A) :=
    ((cE.preimage continuous_fst).union (isClosed_singleton.preimage (bit b))).union
      (isClosed_singleton.preimage (bit a))
  have sub : graphs m ⊆ (Prod.fst ⁻¹' E) ∪ B ∪ A := by
    rintro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    rcases lt_or_ge k N with h|h
    · exact Or.inl (Or.inl ⟨k,h,rfl⟩)
    · by_cases e : code m k z b = false
      · exact Or.inl (Or.inr e)
      · exact Or.inr ((Set.mem_iff_boolIndicator _ _).mp (cyl_mono m (hN k h)
          ((Set.mem_iff_boolIndicator _ _).mpr (Bool.eq_true_of_not_eq_false e))))
  rcases closure_minimal sub hc hp with (e|e)|e
  · obtain ⟨k,_,hk⟩ := e
    exact (OnePoint.coe_ne_infty k (hk.trans hinf)).elim
  · exact nomatch (hb.symm.trans e : true = false)
  · exact e
end
end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
