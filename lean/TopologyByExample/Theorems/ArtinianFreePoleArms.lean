/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFreePoleBody
public import TopologyByExample.Theorems.ArtinianMarkedMotionBranch
public import TopologyByExample.Theorems.ArtinianMinChains
import TopologyByExample.Theorems.ArtinianGenericModels
import TopologyByExample.Theorems.ArtinianConstructions
import all TopologyByExample.Theorems.ArtinianBranchChoice

/-!
# Adding paired branches to an equator with two arms

The two generic points of the upper summands give an invariant pair with
disjoint ultraconnected closures. Attaching branches there creates isolated
points and cuts in the moving set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianEnds.End.FreePoles

universe u

open MarkedFibres.Moving

variable {X T E Y : Type u} [TopologicalSpace X] [TopologicalSpace T]
  [TopologicalSpace E] [TopologicalSpace Y]

theorem Body.infinite [Infinite T] (h : Body X T E) : Infinite E :=
  aleph0_le_mk_iff.mp (h.size.symm ▸ aleph0_le_mk T)

theorem Body.noClosed (h : Body X T E) : ¬HasClosedPoint E := by
  intro hn
  obtain ⟨z, hz⟩ := hn.exists_isClosed
  exact h.large _ hz (singleton_nonempty _) (countable_singleton _)

theorem Body.pseudo (h : Body X T E) : PseudonormalSpace E := by
  refine ⟨fun D _ hc hd _ _ ↦ ?_⟩
  have he : D = ∅ := by
    by_contra hn
    exact h.large _ hd (ne_empty_iff_nonempty.mp hn) hc
  rw [he]
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

theorem Body.transport (h : Body X T E) (g : ChainAttachment.Agreement Y E)
    (hd : DimAtMostOneSpace Y) (hl : ∀ S : Set Y, IsClosed S → S.Nonempty → ¬S.Countable)
    (hs : ¬ExtremallyDisconnected Y) : Body X T Y := by
  have a := g.algebraic
  have b := h.algebraic
  refine ⟨g.artinian, g.t0, a.connected.mpr h.connected, g.size.trans h.size,
    g.locallyFinite.trans h.localFinite, g.locallyCountable.trans h.localCountable,
    g.coherent.trans h.coherent, g.compact.trans h.compact,
    g.countablyCompact.trans h.countablyCompact, g.lindelof.trans h.lindelof,
    ?_, g.contractible.trans h.contractible, fun he ↦ g.pointed.mpr (h.pointed he),
    fun hp ↦ h.retract (g.pointed.mp hp), g.unit.trans h.unit, hd, hl, hs, g.finite.mpr h.finite⟩
  exact ⟨a.empty.trans b.empty, a.connected.trans b.connected, a.paths.trans b.paths,
    a.simple.trans b.simple, a.aspherical.trans b.aspherical, a.weak.trans b.weak,
    a.abelian.trans b.abelian, a.finite.trans b.finite, a.torsionFree.trans b.torsionFree,
    a.fg.trans b.fg, a.acyclic.trans b.acyclic, a.rational.trans b.rational,
    a.first.trans b.first, a.torsionFreeHomology.trans b.torsionFreeHomology,
    a.fgHomology.trans b.fgHomology, a.euler.trans b.euler⟩

/-- The two positions where branches are added. -/
@[expose] def position (i : MinChains.Marks (T ⊕ T)) : FreePoles X T := high i.val

private theorem incomparable (i j : MinChains.Marks (T ⊕ T))
    (h : position (X := X) i ⤳ position j) : i = j :=
  MinChains.incomparable i j (high_spec.mp h)

private theorem permuted [ArtinianSpace X] [RigidSpace X] [ArtinianSpace T]
    (e : FreePoles X T ≃ₜ FreePoles X T) :
    ∃ s : Equiv.Perm (MinChains.Marks (T ⊕ T)), ∀ i, e (position i) = position (s i) := by
  have : ArtinianSpace (T ⊕ T) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨f, -, hf⟩ := GenericRoot.actions (Z := X) (T := T ⊕ T)
  obtain ⟨g, rfl⟩ := f.surjective e
  obtain ⟨s, hs⟩ := MinChains.permuted g
  exact ⟨s, fun i ↦ by rw [position, position, hf, hs]⟩

private theorem arm_closure {b : T} (hb : ∀ t, b ⤳ t) (g : T → T ⊕ T)
    (hg : IsClosedEmbedding g) : closure ({high (g b)} : Set (FreePoles X T)) =
      range (high ∘ g) := by
  refine Subset.antisymm (closure_minimal (singleton_subset_iff.mpr ⟨b, rfl⟩)
    (high_closed.comp hg).isClosed_range) ?_
  rintro _ ⟨t, rfl⟩
  exact specializes_iff_mem_closure.mp (high_spec.mpr ((hb t).map hg.continuous))

private theorem closures [UltraconnectedSpace T] {b : T} (hb : ∀ t, b ⤳ t) :
    (Pairwise fun i j : MinChains.Marks (T ⊕ T) ↦
      Disjoint (closure {position (X := X) i}) (closure {position j})) ∧
    ∀ i : MinChains.Marks (T ⊕ T), UltraconnectedSpace (closure {position (X := X) i}) := by
  have he (i : MinChains.Marks (T ⊕ T)) : i.val = Sum.inl b ∨ i.val = Sum.inr b := by
    obtain ⟨t | t, h⟩ := i
    · exact Or.inl (Eq.symm (show Sum.inl b = Sum.inl t from
        ((hb t).map continuous_inl).mem_open h (mem_singleton _)))
    exact Or.inr (Eq.symm (show Sum.inr b = Sum.inr t from
      ((hb t).map continuous_inr).mem_open h (mem_singleton _)))
  have hl := arm_closure (X := X) hb Sum.inl .inl
  have hr := arm_closure (X := X) hb Sum.inr .inr
  constructor
  · intro i j hij
    rcases he i with hi | hi <;> rcases he j with hj | hj
    · exact (hij (Subtype.ext (hi.trans hj.symm))).elim
    · rw [position, position, hi, hj, hl, hr]
      exact GenericRoot.arms_disjoint X T T
    · rw [position, position, hi, hj, hl, hr]
      exact (GenericRoot.arms_disjoint X T T).symm
    exact (hij (Subtype.ext (hi.trans hj.symm))).elim
  intro i
  have hu (g : T → FreePoles X T) (hg : Continuous g) : UltraconnectedSpace (range g) :=
    ultraconnectedSpace_of_surjective rangeFactorization_surjective (hg.subtype_mk _)
  rcases he i with h | h
  · rw [position, h, hl]
    exact hu _ (high_closed.continuous.comp continuous_inl)
  rw [position, h, hr]
  exact hu _ (high_closed.continuous.comp continuous_inr)

/-- The space with its marking, including all tests required for giving
finite or infinite fibres to the omitted points. -/
@[expose] def Model (X T : Type u) [TopologicalSpace X] [TopologicalSpace T] (A C : Prop) :
    Prop := ∃ (E : Type u) (_ : TopologicalSpace E), Body X T E ∧
      ∃ P : E → Prop, Marks P A False True True C ∧ MarkedFibres.Controlled P ∧ {z | ¬P z}.Finite

open Branches

/-- Add two unbounded branches without changing the size, covering
properties or algebraic tests. Each new joint is a marked isolated cut. -/
theorem paired [Finite X] [T0Space X] [RigidSpace X] [ArtinianSpace T] [Infinite T]
    [T0Space T] [PreconnectedSpace T] [RigidSpace T] [UltraconnectedSpace T]
    {b : T} (hb : ∀ t, b ⤳ t) (ht : ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable)
    {x y : X} (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set X)) (hne : x ≠ y) :
    Model X T True True := by
  obtain ⟨h, hm, hctrl, hfin⟩ := body hb ht hx hy hne
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : Nonempty X := ⟨x⟩
  have : ArtinianSpace (T ⊕ T) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have : Finite (MinChains.Marks (T ⊕ T)) := MinChains.finite_marks
  have : Infinite (FreePoles X T) := h.infinite
  have : PreconnectedSpace (FreePoles X T) := h.connected
  have : AlexandrovDiscrete (FreePoles X T) := ArtinianSpace.alexandrov
  have hn := h.noClosed
  have hc : ¬HasCutPoint (FreePoles X T) := fun hd ↦
    hne ((GenericRoot.cut_iff.mp hd).elim x y)
  have hu : ∃ p q : FreePoles X T, ¬p ⤳ q ∧ ¬q ⤳ p :=
    ⟨low x, low y, fun hs ↦ hne ((low_spec.mp hs).mem_open hy (mem_singleton _)),
      fun hs ↦ hne.symm ((low_spec.mp hs).mem_open hx (mem_singleton _))⟩
  obtain ⟨α, hα, hr, hs, hf, hl, hcc, hll, hp⟩ := choice hn True
    (fun _ _ ↦ h.large _ isClosed_univ univ_nonempty (to_countable _)) (fun _ ↦ trivial)
  let R := LowerOrdinal α
  have : UltraconnectedSpace R := HereditarilyConnectedSpace.ultraconnectedSpace
  have hR : ∀ K : Set R, IsClosed K → K.Nonempty → ¬K.Countable := hp.mpr trivial
  have : Infinite R := by
    by_contra! hF
    exact hR _ isClosed_univ univ_nonempty (to_countable _)
  let a := position (X := X) (T := T)
  let W := Branches a R
  have ha : ∀ i j, a i ⤳ a j → i = j := incomparable
  have hperm : ∀ f : FreePoles X T ≃ₜ FreePoles X T,
      ∃ s : Equiv.Perm _, ∀ i, f (a i) = a (s i) := permuted
  have hi : PreservesOld a R := preserves hn hc hu
  have g : ChainAttachment.Agreement W (FreePoles X T) :=
    agreement hn hc hu ha hperm hr hs hf hl hcc hll
  obtain ⟨i, ho, -⟩ := MarkedFibres.InfiniteBase.isolated (Sum.inl b : T ⊕ T)
  let j : MinChains.Marks (T ⊕ T) := ⟨i, ho⟩
  have hj (l : MinChains.Marks (T ⊕ T)) : marks (a l) := mem_range_self _
  refine ⟨W, inferInstance, h.transport g ?_ ?_ ?_, branchMarks marks,
    branch_marks hn hr ha hperm hm ⟨j, hj j⟩, branch_controlled hi ha hperm hctrl,
    branch_omissions.mpr ⟨hfin, hj⟩⟩
  · obtain ⟨hd, he⟩ := closures (X := X) hb
    exact ⟨(dimension_iff hd he le_rfl).mpr h.dimension.out⟩
  · rintro S hc' ⟨z | k | ⟨k, t⟩, hz⟩ hct
    · exact h.large _ (hc'.preimage old_closed.continuous) ⟨z, hz⟩
        (hct.preimage old_closed.injective)
    · exact h.large _ (hc'.preimage old_closed.continuous) ⟨a k, (to_mark k).mem_closed hc' hz⟩
        (hct.preimage old_closed.injective)
    exact hR _ (hc'.preimage (tip_closed k).continuous) ⟨t, hz⟩
      (hct.preimage (tip_closed k).injective)
  intro hd
  exact high_not_open i (isolated_mark (a := a) (T := R) j)

end TopologyByExample.ArtinianEnds.End.FreePoles
