/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Pruning
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.HausdorffKMenger.Pruning
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Simultaneous restrictions on one-point extensions

Earlier entries of finitely many tuples are determined by an auxiliary
parameter. Shrink its open region until each tuple either fails its
test or can only be extended at the same stage by a small set. Using
a countable π-base, a Baire argument supplies a common open rectangle
where none of those extensions is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff.Tests

variable {P X Y I : Type*} [TopologicalSpace P] [TopologicalSpace X] [TopologicalSpace Y]
  {x : P → X} (T : Tests x)

/-- No nonempty open relation can survive all stages of any of the tests. -/
@[expose] def Pruned : Prop := ∀ h R, T.Stable h R → ∀ n, R n = ∅

/-- A successful tuple belongs to some stage at which its extension has
already been removed. -/
@[expose] def Drops (h : ℕ) {n : ℕ} (v : Fin n → P) (p : P) : Prop :=
  v ∈ T.check h n → ∃ α, v ∈ T.layer h α n ∧ extendTuple v p ∉ T.layer h α (n + 1)

private def Controlled (U : Set Y) (h : ℕ) {n : ℕ} (v : Y → Fin n → P) : Prop :=
  ∃ D : Set (Y × P), IsOpen D ∧ (∀ y ∈ U, T.Small {p | (y, p) ∈ D}) ∧
    ∀ y ∈ U, ∀ p, (y, p) ∉ D → T.Drops h (v y) p

private theorem control (ht : T.Pruned) (h : ℕ) {n : ℕ} {v : Y → Fin n → P}
    (hc : Continuous v) (ho : IsOpenMap v) {U : Set Y} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ U' ⊆ U, IsOpen U' ∧ U'.Nonempty ∧ T.Controlled U' h v := by
  obtain ⟨W, hw, how, ⟨z, hz⟩, hW⟩ := T.region h (ht h) (ho _ hu) (hne.image v)
  obtain ⟨y, hy, rfl⟩ := hw hz
  refine ⟨U ∩ v ⁻¹' W, inter_subset_left, hu.inter (how.preimage hc), ⟨y, hy, hz⟩, ?_⟩
  rcases hW with hd | ⟨α, hα, hs⟩
  · refine ⟨∅, isOpen_empty, ?_, fun y hy p _ hm ↦ (disjoint_left.mp hd hy.2 hm).elim⟩
    intro y _
    obtain ⟨m, hm⟩ := T.hit _ isCompact_empty
    exact ⟨m, fun k w hw ↦ hm _ _ fun i ↦ (hw i).elim⟩
  let f (a : Y × P) := extendTuple (v a.1) a.2
  have hf : Continuous f := Continuous.finSnoc (A := fun _ ↦ P)
    (hc.comp continuous_fst) continuous_snd
  exact ⟨f ⁻¹' T.layer h α (n + 1), (T.isOpen_layer _ _ _).preimage hf,
    fun y hy ↦ hs _ hy.2, fun y hy _ hout _ ↦ ⟨α, hα hy.2, hout⟩⟩

private theorem control_finite (ht : T.Pruned) (h n : I → ℕ) (v : ∀ i, Y → Fin (n i) → P)
    (hc : ∀ i, Continuous (v i)) (ho : ∀ i, IsOpenMap (v i))
    {S : Set I} (hs : S.Finite) {U : Set Y} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ U' ⊆ U, IsOpen U' ∧ U'.Nonempty ∧ ∀ i ∈ S, T.Controlled U' (h i) (v i) := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨U, subset_rfl, hu, hne, fun _ h ↦ h.elim⟩
  | @insert i S _ _ ih =>
    obtain ⟨W, hw, how, hnw, hW⟩ := ih
    obtain ⟨V, hv, hov, hnv, hV⟩ := T.control ht (h i) (hc i) (ho i) how hnw
    refine ⟨V, hv.trans hw, hov, hnv, ?_⟩
    rintro j (rfl | hj)
    · exact hV
    obtain ⟨D, hd, hs, he⟩ := hW j hj
    exact ⟨D, hd, fun y hy ↦ hs y (hv hy), fun y hy ↦ he y (hv hy)⟩

-- A generic point of U belongs to the projection of the relation over
-- a π-base member whenever it belongs to the closure of that projection.
private theorem avoid_fibers [T2Space X] [BaireSpace Y] [Finite I] [hp : CountablePiWeight P]
    (hx : Continuous x) {U : Set Y} (hu : IsOpen U) (hne : U.Nonempty)
    {V : Set P} (hv : IsOpen V) (hb : ∀ K : Set X, IsCompact K → ¬ x '' V ⊆ K)
    (D : I → Set (Y × P)) (hd : ∀ i, IsOpen (D i))
    (hs : ∀ i, ∀ y ∈ U, T.Small {p | (y, p) ∈ D i}) :
    ∃ U' ⊆ U, IsOpen U' ∧ U'.Nonempty ∧
      ∃ V' ⊆ V, IsOpen V' ∧ V'.Nonempty ∧ ∀ i, ∀ y ∈ U', ∀ p ∈ V', (y, p) ∉ D i := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  let E (b : Set P) := {y : Y | ∃ i, ∃ p ∈ b, (y, p) ∈ D i}
  have he (b) : IsOpen (E b) := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro y ⟨i, p, hpb, h⟩
    exact ⟨_, fun _ hz ↦ ⟨i, p, hpb, hz⟩,
      (hd i).preimage (continuous_id.prodMk continuous_const), h⟩
  let G (b) := E b ∪ (closure (E b))ᶜ
  have hg (b) : Dense (G b) := fun y ↦ by
    by_cases h : y ∈ closure (E b)
    · exact closure_mono subset_union_left h
    exact subset_closure (Or.inr h)
  obtain ⟨y, hy, hgen⟩ := (dense_biInter_of_isOpen (f := G)
    (fun b _ ↦ (he b).union isClosed_closure.isOpen_compl) hc
    (fun b _ ↦ hg b)).inter_open_nonempty U hu hne
  let F (i : I) := {p | (y, p) ∈ D i}
  have hsmall : ∀ A ∈ range F, T.Small A := by
    rintro _ ⟨i, rfl⟩
    exact hs i y hy
  obtain ⟨W, hw, how, hnw, hdis⟩ := T.avoid hx hv hb (finite_range F) hsmall
  obtain ⟨b, hbb, hsub⟩ := hr W how hnw
  have hout : y ∉ E b := by
    rintro ⟨i, p, hpb, h⟩
    exact disjoint_left.mp (hdis _ (mem_range_self i)) (hsub hpb) h
  refine ⟨U ∩ (closure (E b))ᶜ, inter_subset_left, hu.inter isClosed_closure.isOpen_compl,
    ⟨y, hy, (mem_iInter₂.mp hgen b hbb).resolve_left hout⟩,
    b, hsub.trans hw, (ho b hbb).1, (ho b hbb).2, ?_⟩
  exact fun i _ hy p hp h ↦ hy.2 (subset_closure ⟨i, p, hp, h⟩)

/-- On a smaller open rectangle, adding the last point forces a drop
simultaneously for all the given tuple maps. -/
theorem refine_extensions [T2Space X] [BaireSpace Y] [Finite I] [CountablePiWeight P]
    (hx : Continuous x) (ht : T.Pruned) (h n : I → ℕ) (v : ∀ i, Y → Fin (n i) → P)
    (hc : ∀ i, Continuous (v i)) (ho : ∀ i, IsOpenMap (v i))
    {U : Set Y} (hu : IsOpen U) (hne : U.Nonempty)
    {V : Set P} (hv : IsOpen V) (hb : ∀ K : Set X, IsCompact K → ¬ x '' V ⊆ K) :
    ∃ U' ⊆ U, IsOpen U' ∧ U'.Nonempty ∧
      ∃ V' ⊆ V, IsOpen V' ∧ V'.Nonempty ∧ ∀ i, ∀ y ∈ U', ∀ p ∈ V', T.Drops (h i) (v i y) p := by
  obtain ⟨W, hw, how, hnw, hW⟩ := T.control_finite ht h n v hc ho finite_univ hu hne
  choose D hd hs he using fun i ↦ hW i trivial
  obtain ⟨U', hu', ho', hn', V', hv', hvo, hvn, h⟩ :=
    T.avoid_fibers hx how hnw hv hb D hd hs
  exact ⟨U', hu'.trans hw, ho', hn', V', hv', hvo, hvn,
    fun i y hy p hp ↦ he i y (hu' hy) p (h i y hy p hp)⟩

end TopologyByExample.CoverGames.Hausdorff.Tests
