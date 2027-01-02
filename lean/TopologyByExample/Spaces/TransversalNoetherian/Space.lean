/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalLevels
public import TopologyByExample.Theorems.AlphaProductsNoethCriterion
import TopologyByExample.Spaces.PsiProfiles
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaPsiFrechet

/-!
# The Noetherian tagged level space

Take the traces of the tagged level space and the singletons as a closed
subbasis. The resulting countable T₁ space is Noetherian, hyperconnected
and strongly Fréchet. At each point, restricting the labels to those whose
traces miss it gives α₃. On a dense set all labels remain, giving failure
of both α₂ and the full transversal dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.TaggedLevels.Blocks

open Alpha.TransversalLevels

/-- A copy of the integers with a topology given by almost disjoint closed blocks. -/
def Point := ℕ

instance : Countable Point := inferInstanceAs (Countable ℕ)

instance : Infinite Point := inferInstanceAs (Infinite ℕ)

/-- The underlying set is countably infinite. -/
theorem countably_infinite : #Point = ℵ₀ := mk_nat

/-- The indices of the tagged traces and the singletons. -/
abbrev Index := functions ⊕ Point

/-- One subbasic closed set. -/
def piece : Index → Set Point
  | .inl i => family.trace i
  | .inr p => {p}

instance : TopologicalSpace Point := ClosedBlocks.topology piece

/-- Distinct traces have finite intersection. -/
theorem presentation : ClosedBlocks.Presentation piece := by
  refine ⟨rfl, ?_⟩
  rintro (i | p) (j | q) hn
  · exact family.finite fun e ↦ hn (congrArg Sum.inl e)
  · exact (finite_singleton _).subset inter_subset_right
  · exact (finite_singleton _).subset inter_subset_left
  exact (finite_singleton _).subset inter_subset_left

instance : T1Space Point where
  t1 p := presentation.closed (.inr p)

instance : NoetherianSpace Point := presentation.noetherian

/-- Only traces missing the proposed limit need to be tested. -/
theorem converges (x : Point) (A : Set Point) :
    Alpha.Converges x A ↔ ∀ i : functions, x ∉ family.trace i → (A ∩ family.trace i).Finite := by
  rw [presentation.converges_iff]
  refine ⟨fun h i ↦ h (.inl i), fun h ↦ ?_⟩
  rintro (i | p) hp
  · exact h i hp
  exact (finite_singleton p).subset inter_subset_right

/-- Numbers with first coordinate zero have neither of the two positive tags. -/
def unused (k : ℕ) : Point := Nat.pair 0 k

theorem unused_out (k : ℕ) (i : functions) : unused k ∉ family.trace i := by
  intro h
  obtain ⟨b, n, -, he⟩ := mem_iUnion.mp h
  exact Nat.succ_ne_zero b.val (Nat.pair_eq_pair.mp he).1

theorem infinite_unused : (range unused).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2

private theorem finite_unused (j : Index) : (range unused ∩ piece j).Finite := by
  cases j with
  | inl i =>
    refine finite_empty.subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact (unused_out k i hk).elim
  | inr p => exact (finite_singleton p).subset inter_subset_right

instance : PreirreducibleSpace Point :=
  presentation.hyperconnected infinite_unused finite_unused

/-- Every nonempty open set contains almost all the unused numbers. -/
theorem dense_unused : Dense (range unused) := by
  refine dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_
  have hc : Alpha.Converges x (range unused) :=
    presentation.converges_iff.mpr fun i _ ↦ finite_unused i
  obtain ⟨y, hy, hn⟩ := infinite_unused.exists_notMem_finite (hc U (ho.mem_nhds hx))
  exact ⟨y, by_contra fun h ↦ hn ⟨hy, h⟩, hy⟩

/-- Outside all traces the convergence test is the original one at zero. -/
theorem converges_outside {x : Point} (hx : ∀ i : functions, x ∉ family.trace i)
    (A : Set Space) :
    Alpha.Converges x ((fun n : Space ↦ (n : Point)) '' A) ↔
      Alpha.Converges Space.origin A := by
  refine (congrArg (Alpha.Converges x) (image_id A)).to_iff.trans ?_
  refine (converges _ _).trans (Iff.trans ?_ (Space.converges A).symm)
  exact ⟨fun h i ↦ h i (hx i), fun h i _ ↦ h i⟩

/-- The two tagged obstructions persist at every point outside all traces. -/
theorem obstructions {x : Point} (hx : ∀ i : functions, x ∉ family.trace i) :
    ¬Alpha.FullAt x ∧ ¬Alpha.Selects .two x :=
  ⟨fun h ↦ Space.obstructions.1 (h.restrict (fun _ _ e ↦ e) (converges_outside hx)),
    fun h ↦ Space.obstructions.2 (h.restrict (fun _ _ e ↦ e) (converges_outside hx))⟩

/-- The two failures occur together on a dense set. -/
theorem dense_failures : Dense {x : Point | ¬Alpha.FullAt x ∧ ¬Alpha.Selects .two x} :=
  dense_unused.mono (range_subset_iff.mpr fun k ↦ obstructions (unused_out k))

/-- The first tag obstructs the full dichotomy. -/
theorem not_full : ¬Alpha.FullTransversalDichotomy Point :=
  fun h ↦ (obstructions (unused_out 0)).1 (h.out _)

/-- The second tag obstructs α₂. -/
theorem not_alpha_two : ¬Alpha.Space .two Point :=
  fun h ↦ (obstructions (unused_out 0)).2 (h.out _)

/-- The remaining labels at any point still have distinct Cantor codes. -/
theorem alpha_three : Alpha.Space .three Point := by
  constructor
  intro x
  let I := {i : functions // x ∉ family.trace i}
  let e : I ↪ codes := ⟨fun i ↦ code i.val, code.injective.comp Subtype.val_injective⟩
  let f : I → ℕ → ℕ := fun i ↦ i.val.val
  let _ := Alpha.Orthogonal.topology (range (paths e f).trace)
  have h : Alpha.Space .three ℕ := (countable_profile e f).2.2.2
  refine Alpha.Selects.restrict (x := (0 : ℕ)) (f := fun p : Point ↦ (p : ℕ))
    (h.out _) (fun _ _ he ↦ he) ?_
  intro A
  refine (congrArg (Alpha.Converges (0 : ℕ)) (image_id A)).to_iff.trans ?_
  refine (Alpha.Orthogonal.converges_iff _ _).trans (Iff.trans ?_ (converges x A).symm)
  refine ⟨fun ha i hi ↦ ha _ (mem_range_self (⟨i, hi⟩ : I)), ?_⟩
  rintro ha _ ⟨i, rfl⟩
  exact ha i.val i.property

/-- Infinite capture on infinitely many sets gives the partial dichotomy everywhere. -/
theorem partial_dichotomy : Alpha.PartialTransversalDichotomy Point :=
  Alpha.partial_of_three alpha_three

/-- A set with infinitely many infinite intersections cannot be almost
covered by finitely many of the traces. -/
private theorem unbounded {A : Set Point} (ha : {i | (A ∩ piece i).Infinite}.Infinite) :
    ¬Alpha.Psi.Bounded (range family.trace) A := by
  rintro ⟨F, hf⟩
  let index (a : range family.trace) : Index := .inl a.property.choose
  have he (a : range family.trace) : piece (index a) = a.val := a.property.choose_spec
  obtain ⟨i, hi, hn⟩ := ha.exists_notMem_finite (F.finite_toSet.image index)
  have hs (a : range family.trace) (ha : a ∈ F) : (piece i ∩ a.val).Finite := by
    rw [← he a]
    exact presentation.small fun h ↦ hn ⟨a, ha, h.symm⟩
  apply hi
  refine (hf.union (F.finite_toSet.biUnion hs)).subset fun p hp ↦ ?_
  refine or_iff_not_imp_right.mpr fun h ↦ ⟨hp.1, ?_⟩
  intro hm
  obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp hm
  exact h (mem_iUnion₂.mpr ⟨a, ha, hp.2, hpa⟩)

/-- The Fréchet property of the tagged level compactum supplies a subset
meeting every closed block finitely. -/
theorem escape : ClosedBlocks.Presentation.Escape piece := by
  intro A ha
  obtain ⟨T, ht, hi, hf⟩ := (Alpha.Psi.frechet_iff family.almostDisjoint).mp
    Compactum.strongly_frechet.frechet A (unbounded ha)
  refine ⟨T, ht, hi, ?_⟩
  rintro (i | p)
  · exact hf _ (mem_range_self i)
  exact (finite_singleton p).subset inter_subset_right

/-- The closed block criterion applies at every point. -/
theorem frechet : FrechetUrysohnSpace Point := presentation.frechet escape

/-- Decreasing sets admit convergent choices. -/
theorem strongly_frechet : StronglyFrechetUrysohn Point := by
  have := frechet
  have := Alpha.three_four alpha_three
  exact StronglyFrechetUrysohn.of_alphaFour

/-- The same hypotheses give countable strong fan tightness. -/
theorem strong_fan : FanTightness .one Point := by
  have := frechet
  exact FanTightness.of_frechet_alphaFour (Alpha.three_four alpha_three)

end TopologyByExample.TaggedLevels.Blocks
