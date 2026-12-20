/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningSequences
import Mathlib.Topology.Baire.Lemmas

/-!
# Continuous maps between cocountable coarsenings

Continuity on the original spaces leaves just a fibre condition at the distinguished
point. It detects pointed homeomorphisms and controls fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CocountableAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {p : Nonempty X → X} {q : Nonempty Y → Y}

/-- The coarsening of a sequential space with unique limits retains uniqueness. -/
theorem uniqueSequentialLimits_of_sequential [SequentialSpace X] [UniqueSequentialLimitsSpace X] :
    UniqueSequentialLimitsSpace (CocountableAt X p) :=
  ⟨fun hu hv ↦ congrArg mk (UniqueSequentialLimitsSpace.eq_of_tendsto
    (seqContinuous_val_of_sequential hu) (seqContinuous_val_of_sequential hv))⟩

section Maps

variable [SequentialSpace X] [SequentialSpace Y] [UniqueSequentialLimitsSpace Y]
  [a : Nonempty X] [b : Nonempty Y]

/-- A map taking one distinguished point to the other must have countable fibres away
from the target mark. A map missing that mark at the source mark must be constant
off a countable set. Together with ordinary continuity these conditions suffice. -/
theorem continuous_between_iff (hg : ∀ y : Y, IsGδ ({y} : Set Y)) (f : X → Y) :
    Continuous (fun x : CocountableAt X p ↦ (mk (f x.val) : CocountableAt Y q)) ↔
      Continuous f ∧
      (f (p a) = q b → ∀ y ≠ q b, (f ⁻¹' {y}).Countable) ∧
      (f (p a) ≠ q b → {x | f x ≠ f (p a)}.Countable) := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := Y)
  constructor
  · intro hf
    have hf' : Continuous f :=
      continuous_val_comp_of_sequential (hf.comp (includeX p).continuous)
    refine ⟨hf', fun he y hy ↦ ?_, fun hn ↦ ?_⟩
    · have ho := (isClosed_val_preimage (p := q) (countable_singleton y)
        isClosed_singleton).isOpen_compl
      have hc := (ho.preimage hf).2 a (show f (p a) ≠ y from he ▸ Ne.symm hy)
      change ((f ⁻¹' {y})ᶜ)ᶜ.Countable at hc
      rwa [compl_compl] at hc
    obtain ⟨U, huo, hu⟩ := (hg (f (p a))).eq_iInter_nat
    have hc (n : ℕ) : (f ⁻¹' (U n \ {q b}))ᶜ.Countable := by
      have ho : IsOpen (val ⁻¹' (U n \ {q b}) : Set (CocountableAt Y q)) :=
        ⟨(huo n).sdiff isClosed_singleton, fun _ hm ↦ (hm.2 rfl).elim⟩
      exact (ho.preimage hf).2 a ⟨mem_iInter.mp (hu ▸ mem_singleton _) n, hn⟩
    refine (countable_iUnion hc).mono fun x hx ↦ ?_
    by_contra hmiss
    exact hx (show f x ∈ ({f (p a)} : Set Y) from hu.symm ▸ mem_iInter.mpr fun n ↦ by
      have hm : f x ∈ U n \ {q b} :=
        by_contra fun h ↦ hmiss (mem_iUnion.mpr ⟨n, h⟩)
      exact hm.1)
  · rintro ⟨hf, hyes, hno⟩
    refine continuous_def.mpr fun U ho ↦ ⟨ho.1.preimage hf, fun _ hp ↦ ?_⟩
    change mk (f (p a)) ∈ U at hp
    by_cases he : f (p a) = q b
    · have hc := ho.2 b (he ▸ hp)
      refine (hc.biUnion fun y hy ↦ hyes he y ?_).mono ?_
      · exact fun h ↦ hy (show mk y ∈ U from (h.trans he.symm).symm ▸ hp)
      · intro x hx
        exact mem_iUnion₂.mpr ⟨f x, hx, rfl⟩
    apply (hno he).mono
    intro x hx
    change f x ≠ f (p a)
    exact fun h ↦ hx (show mk (f x) ∈ U from h.symm ▸ hp)

end Maps

/-- In the uncountable case, sequentiality and unique sequential limits recover
the original topology. Gδ points in the target suffice to recover the mark. -/
theorem homeomorphic_iff_of_sequential [Uncountable X] [b : Nonempty Y] [SequentialSpace X]
    [SequentialSpace Y] [UniqueSequentialLimitsSpace X] [UniqueSequentialLimitsSpace Y]
    (hg : ∀ y : Y, IsGδ ({y} : Set Y)) :
    Nonempty (CocountableAt X p ≃ₜ CocountableAt Y q) ↔
      ∃ e : X ≃ₜ Y, e (p inferInstance) = q b := by
  refine ⟨fun ⟨e⟩ ↦ ?_, fun ⟨e, he⟩ ↦ ⟨coarsen e he⟩⟩
  let f : X ≃ₜ Y :=
    { toFun := fun x ↦ (e (mk x)).val
      invFun := fun y ↦ (e.symm (mk y)).val
      left_inv := fun x ↦ congrArg val (e.symm_apply_apply (mk x))
      right_inv := fun y ↦ congrArg val (e.apply_symm_apply (mk y))
      continuous_toFun :=
        continuous_val_comp_of_sequential (e.continuous.comp (includeX p).continuous)
      continuous_invFun :=
        continuous_val_comp_of_sequential (e.symm.continuous.comp (includeX q).continuous) }
  refine ⟨f, ?_⟩
  by_contra h
  have hc := ((continuous_between_iff (p := p) (q := q) hg f).mp e.continuous).2.2 h
  apply not_countable_univ (α := X)
  refine (hc.insert (p inferInstance)).mono fun x _ ↦ ?_
  exact or_iff_not_imp_left.mpr fun h he ↦ h (f.injective he)

section Fixed

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X] [BaireSpace X] [a : Nonempty X]

/-- A self-map moving the distinguished point is constant if the original space
is Baire with Gδ points and no other point is isolated. -/
theorem constant_of_moves_of_baire (hg : ∀ x : X, IsGδ ({x} : Set X))
    (h : ∀ x : X, IsOpen ({x} : Set X) → x = p a)
    (f : CocountableAt X p → CocountableAt X p) (hf : Continuous f)
    (hm : f (mk (p a)) ≠ mk (p a)) : ∀ y, f y = f (mk (p a)) := by
  let g := val ∘ f ∘ includeX p
  obtain ⟨hc, _, hs⟩ := (continuous_between_iff (p := p) (q := p) hg g).mp hf
  have ht := hs (fun he ↦ hm (congrArg mk he))
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  let D := {x | g x ≠ g (p a)}
  have ho : IsOpen D := (isClosed_singleton.preimage hc).isOpen_compl
  have hn (x : X) (hx : x ∈ D) : IsNowhereDense ({x} : Set X) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have he : z = x := interior_subset hz
    subst z
    have he' : interior ({x} : Set X) = {x} :=
      subset_antisymm interior_subset (singleton_subset_iff.mpr hz)
    exact hx (congrArg g (h x (he' ▸ isOpen_interior)))
  have hi := interior_biUnion_of_isClosed (f := fun x ↦ ({x} : Set X))
    (fun _ _ ↦ isClosed_singleton) ht hn
  have he : D = ∅ := by rwa [biUnion_of_singleton, ho.interior_eq] at hi
  intro y
  exact congrArg mk (show g y.val = g (p a) from
    by_contra fun h ↦ (he ▸ (show y.val ∈ D from h) : y.val ∈ (∅ : Set X)))

/-- Connectedness, the fixed-point property and isolation at most at the chosen point
coincide for these Baire inputs. -/
theorem fixed_and_connected_of_baire (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    (PreconnectedSpace (CocountableAt X p) ↔ FixedPointProperty (CocountableAt X p)) ∧
    (PreconnectedSpace (CocountableAt X p) ↔ ∀ x : X, IsOpen ({x} : Set X) → x = p a) := by
  have h₁ (h : PreconnectedSpace (CocountableAt X p)) :
      ∀ x : X, IsOpen ({x} : Set X) → x = p a := by
    intro x hx
    by_contra he
    have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
    have hopen : IsOpen ({mk x} : Set (CocountableAt X p)) := by
      refine ⟨?_, fun _ hm ↦ (he (congrArg val (Eq.symm hm))).elim⟩
      convert hx using 1
      ext z
      exact ⟨fun e ↦ congrArg val e, fun e ↦ congrArg mk e⟩
    have hc : IsClosed ({mk x} : Set (CocountableAt X p)) := by
      have := uniqueSequentialLimits_of_sequential (p := p)
      have := t1Space_of_uniqueSequentialLimitsSpace (X := CocountableAt X p)
      exact isClosed_singleton
    have hall := IsClopen.eq_univ ⟨hc, hopen⟩ (singleton_nonempty _)
    have hm : mk (p a) ∈ ({mk x} : Set (CocountableAt X p)) := hall.symm ▸ mem_univ _
    exact he (congrArg val (Eq.symm hm))
  have h₂ (h : ∀ x : X, IsOpen ({x} : Set X) → x = p a) :
      FixedPointProperty (CocountableAt X p) := by
    refine ⟨fun f hf ↦ ?_⟩
    by_cases he : f (mk (p a)) = mk (p a)
    · exact ⟨_, he⟩
    exact ⟨_, constant_of_moves_of_baire hg h f hf he (f (mk (p a)))⟩
  have h₃ (_ : FixedPointProperty (CocountableAt X p)) : PreconnectedSpace (CocountableAt X p) :=
    PolishSpaces.fixedPointProperty_preconnected
  exact ⟨⟨fun h ↦ h₂ (h₁ h), h₃⟩, h₁, fun h ↦ h₃ (h₂ h)⟩

end Fixed

end TopologyByExample.CocountableAt
