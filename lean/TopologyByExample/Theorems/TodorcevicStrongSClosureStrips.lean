/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSCompactNeighborhoods
public import TopologyByExample.Theorems.TodorcevicStrongSScaleMeeting

/-!
# Comparing ambient and recursive finite-power closures

The actual meeting lemma prevents the difference between the ambient and
recursive closures from being cofinal in all coordinates. The precise
conclusion is a finite union of strips with countable coordinate sets. No
single-coordinate projection bound is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.TodorcevicStrongS.Space

variable {ι : Type*} [Finite ι]

/-- A finite product of recursive neighbourhoods using a common prefix depth. -/
def productBasic (u g : OmegaOne → ℕ → ℕ) (x : ι → Space u g) (n : ℕ) :
    Set (ι → Space u g) := {y | ∀ i, y i ∈ basic u g (x i) n}

/-- A common finite prefix depth refines any neighbourhood of a finite tuple. -/
theorem exists_productBasic_subset (u g : OmegaOne → ℕ → ℕ)
    {x : ι → Space u g} {U : Set (ι → Space u g)} (hU : U ∈ 𝓝 x) :
    ∃ n, productBasic u g x n ⊆ U := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, _, V, hV, hVU⟩ := hU
  have hN : ∀ i, ∃ n, basic u g (x i) n ⊆ V i := fun i ↦ by
    obtain ⟨n, _, hn⟩ := (hasBasis_nhds u g (x i)).mem_iff.1 (hV i)
    exact ⟨n, hn⟩
  choose N hN using hN
  refine ⟨Finset.univ.sup N, ?_⟩
  intro y hy
  apply hVU
  intro i _
  exact hN i (basicSet_antitone u g (x i) (Finset.le_sup (Finset.mem_univ i)) (hy i))

/-- Each common-depth product set is a neighbourhood of its centre. -/
theorem productBasic_mem_nhds (u g : OmegaOne → ℕ → ℕ) (x : ι → Space u g) (n : ℕ) :
    productBasic u g x n ∈ 𝓝 x := by
  apply eventually_all.2
  intro i
  exact (continuous_apply i).continuousAt ((hasBasis_nhds u g (x i)).mem_of_mem (i := n) trivial)

/-- The ambient closure transported back along the tuple code. -/
def ambientClosure (u g : OmegaOne → ℕ → ℕ) (D : Set (ι → Space u g)) :
    Set (ι → Space u g) := {x | tupleCode u x ∈ closure (tupleCode u '' D)}

/-- The finite-prefix meeting property, stated independently of its combinatorial proof. -/
def HasClosureMeeting (u g : OmegaOne → ℕ → ℕ) : Prop :=
  ∀ (D F : Set (ι → OmegaOne)), CofinalOn (fun x : ι → OmegaOne ↦ x) F →
    tupleCode u '' F ⊆ closure (tupleCode u '' D) → ∀ n : ℕ,
      ∃ d ∈ D, ∃ y ∈ F, (∀ i, d i ∈ meetingSet u g (y i)) ∧
        ∀ i k, k < n → u (d i) k = u (y i) k

/-- The tuples in the ambient closure but outside the recursive closure are not cofinal. -/
theorem not_cofinal_closure_difference_of_meeting
    (u g : OmegaOne → ℕ → ℕ) (hmeeting : HasClosureMeeting (ι := ι) u g)
    (D : Set (ι → Space u g)) :
    ¬CofinalOn (fun x : ι → Space u g ↦ x) (ambientClosure u g D \ closure D) := by
  intro hbad
  let T (n : ℕ) : Set (ι → Space u g) :=
    {x | x ∈ ambientClosure u g D \ closure D ∧ productBasic u g x n ⊆ (closure D)ᶜ}
  have hcover : ambientClosure u g D \ closure D ⊆ ⋃ n, T n := by
    intro x hx
    obtain ⟨n, hn⟩ := exists_productBasic_subset u g
      (isClosed_closure.isOpen_compl.mem_nhds hx.2)
    exact mem_iUnion.2 ⟨n, hx, hn⟩
  obtain ⟨n, hn⟩ := hbad.exists_cofinal_piece T hcover
  have hclosure : tupleCode u '' T n ⊆ closure (tupleCode u '' D) := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx.1.1
  obtain ⟨d, hd, y, hy, hmeet, hprefix⟩ := hmeeting D (T n) hn hclosure n
  have hdy : d ∈ productBasic u g y n := fun i ↦
    ⟨meetingSet_subset_recursiveSet u g (y i) (hmeet i), hprefix i⟩
  exact hy.2 hdy (subset_closure hd)

/-- The difference of the two finite-power closures lies in countably bounded coordinate strips. -/
theorem closure_difference_bounded_strips_of_meeting
    (u g : OmegaOne → ℕ → ℕ) (hmeeting : HasClosureMeeting (ι := ι) u g)
    (D : Set (ι → Space u g)) :
    ∃ a : OmegaOne, ∀ x ∈ ambientClosure u g D \ closure D,
      ∃ i, @LE.le OmegaOne inferInstance (x i) a := by
  classical
  by_contra! h
  apply not_cofinal_closure_difference_of_meeting u g hmeeting D
  intro a
  obtain ⟨x, hx, ha⟩ := h a
  exact ⟨x, hx, fun i ↦ @lt_of_not_ge OmegaOne _ _ _ (ha i)⟩

universe v

/-- Simultaneous finite-strip control for all finite powers in a fixed index universe. -/
def HasClosureStripControl (u g : OmegaOne → ℕ → ℕ) : Prop :=
  ∀ (κ : Type v) [Finite κ] [Nonempty κ] (D : Set (κ → Space u g)),
    ∃ a : OmegaOne, ∀ x ∈ ambientClosure u g D \ closure D,
      ∃ i, @LE.le OmegaOne inferInstance (x i) a

/-- Meeting proofs supply the closure-strip interface for both finite-power inductions. -/
theorem closureStripControl_of_meeting (u g : OmegaOne → ℕ → ℕ)
    (hm : ∀ (κ : Type v) [Finite κ] [Nonempty κ], HasClosureMeeting (ι := κ) u g) :
    HasClosureStripControl.{v} u g := fun κ _ _ D ↦
  closure_difference_bounded_strips_of_meeting u g (hm κ) D

/-- The actual unbounded scale satisfies finite-strip control in all finite powers. -/
theorem closureStripControl_scale (f : OmegaOne → ℕ → ℕ)
    (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f)) :
    HasClosureStripControl.{v} f f :=
  closureStripControl_of_meeting f f (fun _ _ _ ↦
    exists_meeting_of_cofinal_closure f hmono hinc hunbounded)

/-- The scale construction's closure difference has the required bounded coordinate strips. -/
theorem closure_difference_bounded_strips [Nonempty ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f))
    (D : Set (ι → Space f f)) :
    ∃ a : OmegaOne, ∀ x ∈ ambientClosure f f D \ closure D,
      ∃ i, @LE.le OmegaOne inferInstance (x i) a :=
  closureStripControl_scale f hmono hinc hunbounded ι D

end TopologyByExample.TodorcevicStrongS.Space
