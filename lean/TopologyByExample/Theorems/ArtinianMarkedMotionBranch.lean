/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionModels
public import TopologyByExample.Theorems.ArtinianBranchProduct
import all TopologyByExample.Theorems.ArtinianBranchActions
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Moving marked points on unbounded branches

Pull back the marking along the branch projection. Every symmetry acts
on an entire branch by the same permutation as on its attachment point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open Branches

variable {ι T : Type u} {a : ι → X} [TopologicalSpace T]

/-- Extend the marking to every branch over a marked attachment point. -/
@[expose] def branchMarks (P : X → Prop) : Branches a T → Prop := P ∘ project

private theorem branch_equal (ha : ∀ i j, a i ⤳ a j → i = j)
    (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i)) (z : Branches a T) :
    project (Branches.action f s hs z) = f (project z) ∧
    (Branches.action f s hs z = z ↔ f (project z) = project z) := by
  have hinj : Injective a := fun i j e ↦ ha i j (e ▸ specializes_rfl)
  change project (relabel f s z) = _ ∧ (relabel f s z = z ↔ _)
  cases z <;> simp [relabel, project, hs, hinj.eq_iff]

/-- The action over the omitted points is controlled whenever it was
controlled in the original space. -/
theorem branch_controlled [Finite ι] [ArtinianSpace X] [T0Space X] [ArtinianSpace T]
    [T0Space T] [HereditarilyConnectedSpace T] (h : PreservesOld a T)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (hc : MarkedFibres.Controlled P) :
    MarkedFibres.Controlled (branchMarks (a := a) (T := T) P) := by
  have keep {e : Branches a T ≃ₜ Branches a T} {f : X ≃ₜ X}
      (he : ∀ x, e (old x) = old (f x)) (hk : ∀ z, branchMarks P (e z) ↔ branchMarks P z)
      (x : X) : P (f x) ↔ P x := by
    simpa only [he, branchMarks, comp_apply, project] using hk (old x)
  constructor
  · intro e d he hd
    obtain ⟨f, hf⟩ := Branches.restrict h e
    obtain ⟨g, hg⟩ := Branches.restrict h d
    obtain ⟨s, hs⟩ := hp (f.trans g)
    have hx := hc.1 f g (keep hf he) (keep hg hd)
    refine (Branches.unique h ha (e.trans d) (f.trans g) s hs ?_).trans
      (Branches.unique h ha (d.trans e) (f.trans g) s hs ?_).symm
    · simp only [Homeomorph.trans_apply, hf, hg, implies_true]
    rw [hx]
    simp only [Homeomorph.trans_apply, hf, hg, implies_true]
  intro e he z hz
  obtain ⟨f, hf⟩ := Branches.restrict h e
  obtain ⟨s, hs⟩ := hp f
  have hfix := hc.2 _ (keep hf he) (project z) hz
  rw [Branches.unique h ha e f s hs hf]
  exact (branch_equal ha f s hs z).2.mpr hfix

private theorem branch_lift (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (f : X ≃ₜ X) (hk : ∀ x, P (f x) ↔ P x) :
    ∃ e : Branches a T ≃ₜ Branches a T, Semiconj project e f ∧
      (∀ z, branchMarks P (e z) ↔ branchMarks P z) ∧ ∀ z, e z = z ↔ f (project z) = project z := by
  obtain ⟨s, hs⟩ := hp f
  have he := branch_equal (T := T) ha f s hs
  refine ⟨Branches.action f s hs, fun z ↦ (he z).1, ?_, fun z ↦ (he z).2⟩
  intro z
  simp only [branchMarks, comp_apply, (he z).1, hk]

/-- A nonperiodic symmetry of the marked space lifts to the branches. -/
theorem branch_nonperiodic (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (hn : Nonperiodic P) : Nonperiodic (branchMarks (a := a) (T := T) P) := by
  obtain ⟨f, hk, hn⟩ := hn
  obtain ⟨e, he, hk', -⟩ := branch_lift (T := T) ha hp f hk
  refine ⟨e, hk', ?_⟩
  rintro ⟨n, hn', hi⟩
  refine hn ⟨n, hn', funext fun x ↦ ?_⟩
  simpa only [hi, id_eq, project] using (he.iterate_right n (old x)).symm

/-- A marked attachment point gives a marked cut, as well as a marked
isolated point. All closed-point tests are vacuous. -/
theorem branch_marks [PreconnectedSpace X] [Nonempty T]
    (hn : ¬HasClosedPoint X) (ht : ¬HasClosedPoint T)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (f : Marks P A B H D C) (hm : ∃ i, P (a i)) :
    Marks (branchMarks (a := a) (T := T) P) True False True True True := by
  have hc (z : Branches a T) (hz : IsClosed ({z} : Set (Branches a T))) : False :=
    no_closed hn ht ⟨z, hz⟩
  obtain ⟨i, hi⟩ := hm
  obtain ⟨x, hx⟩ := f.omitted
  refine ⟨⟨old x, hx⟩, ?_, ⟨joint i, open_joint i, hc _, fun _ ↦ hi⟩,
    fun _ _ _ ↦ trivial, ⟨?_, False.elim⟩,
    iff_of_true (fun _ y _ _ _ hy ↦ (hc y hy).elim) trivial,
    iff_of_true (fun z hz ↦ (hc z hz).elim) trivial,
    iff_of_true ⟨Branches.preconnected, joint i, joint_cut i, hi⟩ trivial⟩
  · obtain ⟨g, hg, hk, hs⟩ := f.move
    obtain ⟨e, -, hk', he⟩ := branch_lift (T := T) ha hp g hk
    refine ⟨e, ?_, hk', fun z hz h ↦ hs _ hz ((he z).mp h)⟩
    rintro rfl
    exact hg (Homeomorph.ext fun z ↦ (he (old z)).mp rfl)
  rintro ⟨z, hz, _⟩
  exact hc _ hz

omit [TopologicalSpace X] [TopologicalSpace T] in
/-- No further points are omitted if all the attachment points are
marked. Otherwise a whole copy of the branch is omitted. -/
theorem branch_omissions [Infinite T] :
    {z : Branches a T | ¬branchMarks P z}.Finite ↔
      {x | ¬P x}.Finite ∧ ∀ i, P (a i) := by
  constructor
  · intro h
    constructor
    · exact (h.image project).subset fun x hx ↦ ⟨old x, hx, rfl⟩
    intro i
    by_contra hi
    apply infinite_range_of_injective (f := (tip i : T → Branches a T)) _ (h.subset _)
    · exact fun x y e ↦ (tip.inj e).2
    rintro _ ⟨t, rfl⟩
    exact hi
  rintro ⟨h, hm⟩
  apply (h.image old).subset
  rintro (x | i | ⟨i, t⟩) hx
  · exact ⟨x, hx, rfl⟩
  · exact (hx (hm i)).elim
  exact (hx (hm i)).elim

/-- A countable closed subset of a marked branch cannot be separated
from the old attachment point at the same joint. -/
theorem branch_conflict (hm : ∃ i, P (a i))
    (ht : ¬∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable) :
    Conflict (branchMarks (a := a) (T := T) P) := by
  obtain ⟨i, hi⟩ := hm
  push Not at ht
  obtain ⟨S, hs, ⟨t, hst⟩, hc⟩ := ht
  have hsub : closure ({tip i t} : Set (Branches a T)) ⊆ tip i '' S :=
    closure_minimal (singleton_subset_iff.mpr (mem_image_of_mem _ hst))
      ((tip_closed i).isClosed_iff_image_isClosed.mp hs)
  refine ⟨joint i, tip i t, old (a i), to_tip _ _, to_mark _,
    (hc.image _).mono hsub, ?_, ?_⟩
  · intro x hx
    obtain ⟨u, _, rfl⟩ := hsub hx.mem_closure
    exact hi
  rintro ⟨x, hx, hy⟩
  obtain ⟨u, _, rfl⟩ := hsub hx.mem_closure
  obtain ⟨y, hy⟩ := hy.mem_closed old_closed.isClosed_range (mem_range_self _)
  contradiction

end TopologyByExample.MarkedFibres.Moving
