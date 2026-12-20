/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import Mathlib.Topology.LocalAtTarget

/-!
# Bounded generation and countable products of open-bicompact images

Chains of a fixed length are inherited by subspaces and preserved by countable products
for the first three separation classes. If no common length works, a product of spaces
escaping the successive bounds cannot have a finite chain, since each factor embeds in it.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Resolved.MobiProductBounds

private theorem restrict {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenBicompactMap f) (s : Set Y) :
    IsOpenBicompactMap (s.restrictPreimage f) := by
  refine ⟨hf.1.restrictPreimage, hf.2.1.restrictPreimage _, hf.2.2.1.restrictPreimage _, ?_⟩
  intro y
  let D := (s.restrictPreimage f) ⁻¹' {y}
  have he : Subtype.val '' D = f ⁻¹' {y.val} := by
    ext x
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact congrArg Subtype.val (show s.restrictPreimage f x = y from hx)
    · intro hx
      change f x = y.val at hx
      exact ⟨⟨x, show f x ∈ s from hx.symm ▸ y.property⟩, Subtype.ext hx, rfl⟩
  have hc := hf.2.2.2 y.val
  rw [← he] at hc
  let := hc.2
  exact ⟨IsEmbedding.subtypeVal.isCompact_iff.mpr hc.1,
    (IsEmbedding.subtypeVal.homeomorphImage D).isEmbedding.t2Space⟩

private theorem prod {X Y : ℕ → Type} [∀ i, TopologicalSpace (X i)]
    [∀ i, TopologicalSpace (Y i)] {f : ∀ i, X i → Y i}
    (hf : ∀ i, IsOpenBicompactMap (f i)) : IsOpenBicompactMap (Pi.map f) := by
  refine ⟨continuous_pi fun i => (hf i).1.comp (continuous_apply i),
    IsOpenMap.piMap (fun i => (hf i).2.1)
      (Eventually.of_forall fun i => (hf i).2.2.1), ?_, ?_⟩
  · intro y
    choose x hx using fun i => (hf i).2.2.1 (y i)
    exact ⟨x, funext hx⟩
  intro y
  let B (i : ℕ) := f i ⁻¹' {y i}
  let j : (∀ i, B i) → ∀ i, X i := Pi.map fun i => Subtype.val
  have hj : IsEmbedding j := IsEmbedding.piMap fun _ => IsEmbedding.subtypeVal
  have he : (Pi.map f) ⁻¹' {y} = range j := by
    ext x
    constructor
    · intro hx
      exact ⟨fun i => ⟨x i, congrFun (show Pi.map f x = y from hx) i⟩, rfl⟩
    rintro ⟨x, rfl⟩
    exact funext fun i => (x i).property
  let : ∀ i, CompactSpace (B i) :=
    fun i => isCompact_iff_compactSpace.mp ((hf i).2.2.2 (y i)).1
  let : ∀ i, T2Space (B i) := fun i => ((hf i).2.2.2 (y i)).2
  rw [he]
  exact ⟨isCompact_range hj.continuous, hj.toHomeomorph.symm.isEmbedding.t2Space⟩

private abbrev Sep := ∀ X : Type, TopologicalSpace X → Prop

private abbrev Hereditary (P : Sep) : Prop :=
  ∀ {X : Type} [t : TopologicalSpace X] (s : Set X), P X t → P s inferInstance

private abbrev Productive (P : Sep) : Prop :=
  ∀ (X : ℕ → Type) [t : ∀ i, TopologicalSpace (X i)],
    (∀ i, P (X i) (t i)) → P (∀ i, X i) inferInstance

private abbrev Gen (P : Sep) := InMobiGen P @AnySpaceClass @AnyFiberClass

private abbrev AllGen (P : Sep) := InMobi P @AnySpaceClass @AnyFiberClass

private theorem subspace {P : Sep} (hp : Hereditary P) {Y Z : Type}
    [TopologicalSpace Y] [TopologicalSpace Z] {k : ℕ}
    (hy : Gen P k Y) {g : Z → Y} (hg : IsEmbedding g) : Gen P k Z := by
  obtain ⟨X, t, hm, _, hsep, hstep, ⟨e⟩⟩ := hy
  choose f hf _ using hstep
  have hj := e.symm.isEmbedding.comp hg
  let B : ∀ i, Set (X i) := fun i =>
    Fin.reverseInduction (motive := fun j => Set (X j))
      (range (e.symm ∘ g)) (fun j s => f j ⁻¹' s) i
  let := hm
  refine ⟨fun i => B i, fun i => inferInstanceAs (TopologicalSpace (B i)),
    inferInstanceAs (MetrizableSpace (B 0)), trivial,
    fun i hi => hp (B i) (hsep i hi), ?_, ?_⟩
  · intro j
    change ∃ q : B j.castSucc → B j.succ,
      IsOpenBicompactMap q ∧ ∀ y, AnyFiberClass _ (q ⁻¹' {y})
    have he : B j.castSucc = f j ⁻¹' B j.succ := by simp [B]
    rw [he]
    exact ⟨_, restrict (hf j) _, fun _ => trivial⟩
  change Nonempty (B (Fin.last k) ≃ₜ Z)
  have he : B (Fin.last k) = range (e.symm ∘ g) := by simp [B]
  rw [he]
  exact ⟨hj.toHomeomorph.symm⟩

private theorem pi_gen {P : Sep} (hp : Productive P) {Y : ℕ → Type}
    [∀ i, TopologicalSpace (Y i)] {k : ℕ} (hy : ∀ i, Gen P k (Y i)) :
    Gen P k (∀ i, Y i) := by
  choose X t hm _ hsep hstep he using hy
  choose f hf _ using hstep
  let T (j : Fin (k + 1)) := ∀ i, X i j
  let top (j : Fin (k + 1)) : TopologicalSpace (T j) := @Pi.topologicalSpace _ _ (fun i => t i j)
  let : ∀ i, TopologicalSpace (X i 0) := fun i => t i 0
  let : ∀ i, MetrizableSpace (X i 0) := hm
  refine ⟨T, top, inferInstanceAs (MetrizableSpace (∀ i, X i 0)), trivial, ?_, ?_, ?_⟩
  · intro j hj
    exact @hp (fun i => X i j) (fun i => t i j) fun i => hsep i j hj
  · intro j
    let : ∀ i, TopologicalSpace (X i j.castSucc) := fun i => t i _
    let : ∀ i, TopologicalSpace (X i j.succ) := fun i => t i _
    exact ⟨Pi.map (fun i => f i j), prod (fun i => hf i j), fun _ => trivial⟩
  let : ∀ i, TopologicalSpace (X i (Fin.last k)) := fun i => t i _
  exact ⟨Homeomorph.piCongrRight fun i => (he i).some⟩

private theorem empty_gen {P : Sep}
    (hp : ∀ (X : Type) [t : TopologicalSpace X] [IsEmpty X], P X t)
    (Y : Type) [TopologicalSpace Y] [IsEmpty Y] (k : ℕ) : Gen P k Y := by
  refine ⟨fun _ => Y, fun _ => inferInstanceAs (TopologicalSpace Y),
    inferInstanceAs (MetrizableSpace Y), trivial, fun _ _ => hp Y, ?_, ⟨Homeomorph.refl Y⟩⟩
  exact fun _ => ⟨id, ⟨continuous_id, (Homeomorph.refl Y).isOpenMap, surjective_id,
    fun y => isEmptyElim y⟩, fun _ => trivial⟩

private theorem equiv {P : Sep} (hs : Hereditary P) (hp : Productive P)
    (he : ∀ (X : Type) [t : TopologicalSpace X] [IsEmpty X], P X t) :
    (∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
      (∀ n, AllGen P (X n)) → AllGen P (∀ n, X n)) ↔
    (∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y], AllGen P Y → Gen P (k + 1) Y) := by
  classical
  constructor
  · intro hprod
    by_contra hn
    have bad (k : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
        AllGen P X ∧ ¬ Gen P (k + 1) X := by
      obtain ⟨X, hx⟩ := not_forall.mp (not_exists.mp hn k)
      obtain ⟨t, ht⟩ := not_forall.mp hx
      exact ⟨X, t, not_imp.mp ht⟩
    choose X t hX hbad using bad
    have hne (n : ℕ) : Nonempty (X n) := by
      by_contra! hem
      exact hbad n (empty_gen he _ _)
    obtain ⟨k, hk⟩ := hprod X hX
    let x : ∀ n, X n := fun n => (hne n).some
    let j : X k → ∀ n, X n := fun y => update x k y
    have hi : LeftInverse (fun z : (∀ n, X n) => z k) j := fun y => update_self _ _ _
    exact hbad k (subspace hs hk
      (hi.isEmbedding (continuous_apply k) (continuous_const.update k continuous_id)))
  rintro ⟨k, hk⟩ X t h
  exact ⟨k, pi_gen hp fun i => hk _ (h i)⟩

/-- TBE-OP-1036 is equivalent to TBE-OP-1035. -/
public theorem regular_iff : Mobi3CountablyProductive ↔ Mobi3BoundedGeneration := by
  apply equiv (P := @IsT3Class)
  · rintro X t s ⟨hr, ht⟩
    exact ⟨inferInstance, inferInstance⟩
  · intro X t h
    have : ∀ i, RegularSpace (X i) := fun i => (h i).1
    have : ∀ i, T1Space (X i) := fun i => (h i).2
    exact ⟨inferInstance, inferInstance⟩
  · intro X t h
    exact ⟨inferInstance, inferInstance⟩

/-- TBE-OP-1813 is equivalent to TBE-OP-1812. -/
public theorem hausdorff_iff : Mobi2CountablyProductive ↔ Mobi2BoundedGeneration := by
  apply equiv (P := @IsT2Class)
  · intro X t s h
    have : T2Space X := h
    exact inferInstanceAs (T2Space s)
  · intro X t h
    have : ∀ i, T2Space (X i) := h
    exact inferInstanceAs (T2Space (∀ i, X i))
  · intro X t h
    exact inferInstanceAs (T2Space X)

/-- TBE-OP-2218 is equivalent to TBE-OP-2217. -/
public theorem t1_iff : Mobi1CountablyProductive ↔ Mobi1BoundedGeneration := by
  apply equiv (P := @IsT1Class)
  · intro X t s h
    have : T1Space X := h
    exact inferInstanceAs (T1Space s)
  · intro X t h
    have : ∀ i, T1Space (X i) := h
    exact inferInstanceAs (T1Space (∀ i, X i))
  · intro X t h
    exact inferInstanceAs (T1Space X)

/-- The proposed second-generation bound in TBE-OP-0617 would imply closure
under countable products. -/
public theorem regular_of_second_generation (h : Mobi3EqualsSecondGeneration) :
    Mobi3CountablyProductive :=
  regular_iff.mpr ⟨1, h⟩

end TopologyByExample.OpenProblems.Resolved.MobiProductBounds
