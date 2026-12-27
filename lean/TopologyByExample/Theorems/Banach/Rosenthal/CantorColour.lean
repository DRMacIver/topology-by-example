/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeSplit
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Rearranging clopen partitions of Cantor space

A colouring is full at a given level if all its colours occur in every
cylinder of that length. Two full colourings agree up to a homeomorphism
fixing that initial segment. Such homeomorphisms belong to any prescribed
identity neighbourhood once the segment is long enough.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open TopologyByExample.Banach.HomeomorphismGroup

namespace TopologyByExample.Banach.CantorColour

attribute [local instance] homeomorphTopology

/-- Cantor space. -/
abbrev K := ℕ → Bool

/-- The finite initial segment of a point. -/
def segment (n : ℕ) (x : K) : Fin n → Bool := fun i ↦ x i.val

/-- Initial segments are continuous functions of the point. -/
theorem continuous_segment (n : ℕ) : Continuous (segment n) :=
  continuous_pi fun i ↦ continuous_apply i.val

/-- A longer initial segment determines all shorter ones. -/
theorem segment_eq_of_le {n m : ℕ} (hn : n ≤ m) {x y : K}
    (h : segment m x = segment m y) : segment n x = segment n y :=
  funext fun i ↦ congrFun h ⟨i.val, i.isLt.trans_le hn⟩

/-- Homeomorphisms fixing a sufficiently long initial segment of each point
are in any given neighbourhood of the identity. -/
theorem exists_depth {U : Set (K ≃ₜ K)} (hu : U ∈ 𝓝 1) :
    ∃ n, ∀ h : K ≃ₜ K, (∀ x, segment n (h x) = segment n x) → h ∈ U := by
  by_contra! hh
  choose h hs hn using hh
  have ht : Tendsto h atTop (𝓝 1) := by
    rw [isEmbedding_toContinuousMap.tendsto_nhds_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro L hL W hW hm
    obtain ⟨m, hm'⟩ := exists_distinguishing_segment (hL.prod hW.isClosed_compl.isCompact)
      Prod.fst Prod.snd continuous_fst continuous_snd fun p hp he ↦ hp.2 (he ▸ hm hp.1)
    filter_upwards [eventually_ge_atTop m] with n hmn
    intro x hx
    by_contra hno
    exact hm' (x, h n x) ⟨hx, hno⟩ fun i hi ↦
      (congrFun (hs n x) ⟨i, hi.trans_le hmn⟩).symm
  obtain ⟨n, hmem⟩ := (ht.eventually hu).exists
  exact hn n hmem

variable {A : Type*} [TopologicalSpace A]

/-- Every colour is realized inside every cylinder of length n. -/
def FullAt (n : ℕ) (p : C(K, A)) : Prop :=
  ∀ x : K, ∀ a : A, ∃ y, segment n y = segment n x ∧ p y = a

/-- Fullness persists at shorter lengths. -/
theorem FullAt.mono {n m : ℕ} {p : C(K, A)} (h : FullAt m p) (hn : n ≤ m) : FullAt n p := by
  intro x a
  obtain ⟨y, hy, he⟩ := h x a
  exact ⟨y, segment_eq_of_le hn hy, he⟩

variable [DiscreteTopology A]

/-- Every continuous discrete colouring depends only on a finite initial segment. -/
theorem exists_segment (p : C(K, A)) :
    ∃ n, ∀ x y, segment n x = segment n y → p x = p y := by
  have hc : IsClosed {z : K × K | p z.1 ≠ p z.2} :=
    (isClosed_discrete {z : A × A | z.1 ≠ z.2}).preimage
      ((p.continuous.comp continuous_fst).prodMk (p.continuous.comp continuous_snd))
  obtain ⟨n, hn⟩ := exists_distinguishing_segment hc.isCompact Prod.fst Prod.snd
    continuous_fst continuous_snd (fun z hz he ↦ hz (congrArg p he))
  exact ⟨n, fun x y he ↦ of_not_not fun hne ↦
    hn (x, y) hne fun i hi ↦ congrFun he ⟨i, hi⟩⟩

private theorem fiber_cantor {p : C(K, A)} (hp : Surjective p) (a : A) :
    Nonempty ({x | p x = a} ≃ₜ K) := by
  let F : Set K := {x | p x = a}
  have hf : IsClopen F := (isClopen_discrete ({a} : Set A)).preimage p.continuous
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf.isClosed.isCompact
  have : Nonempty F := (show F.Nonempty from hp a).to_subtype
  apply PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
  rintro ⟨⟨x, hx⟩, ho⟩
  have hi := hf.isOpen.isOpenMap_subtypeVal _ ho
  rw [image_singleton] at hi
  exact PolishSpaces.piNat_not_hasIsolatedPoint ⟨x, hi⟩

/-- Surjective continuous colourings agree after a homeomorphism of Cantor space. -/
theorem exists_matching_homeomorph {p q : C(K, A)} (hp : Surjective p) (hq : Surjective q) :
    ∃ h : K ≃ₜ K, ∀ x, q (h x) = p x := by
  let e (a : A) := (fiber_cantor hp a).some.trans (fiber_cantor hq a).some.symm
  let f := (Equiv.sigmaFiberEquiv p).toHomeomorphOfContinuousOpen
    (continuous_sigma (fun _ ↦ continuous_subtypeVal))
    (isOpenMap_sigma.mpr fun a ↦ ((isOpen_discrete ({a} : Set A)).preimage
      p.continuous).isOpenMap_subtypeVal)
  let g := ((Equiv.sigmaCongrRight fun a ↦ (e a).toEquiv).trans
    (Equiv.sigmaFiberEquiv q)).toHomeomorphOfContinuousOpen
    (continuous_sigma (fun a ↦ continuous_subtypeVal.comp (e a).continuous))
    (isOpenMap_sigma.mpr fun a ↦ (((isOpen_discrete ({a} : Set A)).preimage
      q.continuous).isOpenMap_subtypeVal).comp (e a).isOpenMap)
  exact ⟨f.symm.trans g, fun x ↦ (e (p x) ⟨x, rfl⟩).property⟩

/-- Full colourings can be matched while fixing the prescribed initial segment. -/
theorem FullAt.matching {n : ℕ} {p q : C(K, A)} (hp : FullAt n p) (hq : FullAt n q) :
    ∃ h : K ≃ₜ K, (∀ x, segment n (h x) = segment n x) ∧ ∀ x, q (h x) = p x := by
  let f (r : C(K, A)) : C(K, (Fin n → Bool) × A) :=
    ⟨fun x ↦ (segment n x, r x), (continuous_segment n).prodMk r.continuous⟩
  have hs (r : C(K, A)) (hr : FullAt n r) : Surjective (f r) := by
    rintro ⟨y, a⟩
    let x : K := fun i ↦ if h : i < n then y ⟨i, h⟩ else false
    have hx : segment n x = y := funext fun i ↦ dite_eq_left i.isLt
    obtain ⟨z, hz, he⟩ := hr x a
    exact ⟨z, Prod.ext (hz.trans hx) he⟩
  obtain ⟨h, he⟩ := exists_matching_homeomorph (hs p hp) (hs q hq)
  exact ⟨h, fun x ↦ congrArg Prod.fst (he x), fun x ↦ congrArg Prod.snd (he x)⟩

end TopologyByExample.Banach.CantorColour
