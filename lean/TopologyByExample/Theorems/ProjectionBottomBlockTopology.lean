/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomBlock
import TopologyByExample.Spaces.CountableExceptionHedgehog
import TopologyByExample.Theorems.PathToArc

/-!
# Separation and paths in the block star

Separate the traces on the punctured space, then use a smaller hub
neighbourhood for any set containing the hub. A path to any point in
a basic hub neighbourhood stays in that neighbourhood when its height
increases from minus infinity to the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IndependentProjection.Block

open Space

theorem thin_of_countable {E : Set Index} (he : E.Countable) : Thin E :=
  fun b ↦ he.preimage (show Function.Injective (Prod.mk b : ℝ → Index) from
    fun _ _ h ↦ congrArg Prod.snd h)

instance : T1Space Space where
  t1 z := by
    rw [← isOpen_compl_iff]
    cases z with
    | hub =>
      refine ⟨fun i ↦ ?_, by simp⟩
      convert isOpen_univ (X := ℝ) using 1
      ext t
      simp
    | arm i t =>
      refine ⟨fun j ↦ ?_, fun _ ↦ ⟨t, {i}, thin_of_countable (countable_singleton _), ?_⟩⟩
      · by_cases h : i = j
        · subst j
          convert (isClosed_singleton (x := t)).isOpen_compl using 1
          ext u
          simp
        convert isOpen_univ (X := ℝ) using 1
        ext u
        simp [Ne.symm h]
      rintro z hz rfl
      simp [ball] at hz

private theorem hub_separate {B : Set Space} (hb : hub ∉ closure B) :
    SeparatedNhds {hub} B := by
  obtain ⟨m, E, he, hs⟩ := at_hub (isClosed_closure.isOpen_compl.mem_nhds hb)
  let V : Set Space := {z | match z with
    | hub => False
    | arm i t => i ∈ E ∧ m - 1 < t}
  have hv : IsOpen V := by
    refine ⟨fun i ↦ ?_, fun h ↦ False.elim h⟩
    by_cases h : i ∈ E
    · convert isOpen_Ioi (a := m - 1) using 1
      ext t
      simp [V, h]
    convert isOpen_empty (X := ℝ) using 1
    ext t
    simp [V, h]
  refine ⟨_, V, open_ball (m - 1) he, hv, singleton_subset_iff.mpr trivial,
    ?_, disjoint_left.mpr ?_⟩
  · rintro (_ | ⟨i, t⟩) hz
    · exact (hb (subset_closure hz)).elim
    have hn : arm i t ∉ ball m E := fun h ↦ hs h (subset_closure hz)
    simp only [ball, mem_ofPred_eq, not_or, not_not, not_lt] at hn
    exact ⟨hn.1, by linarith [hn.2]⟩
  rintro (_ | ⟨i, t⟩) hu hv'
  · exact hv'
  exact Or.elim hu (fun hn ↦ hn hv'.1) (fun ht ↦ ht.not_ge hv'.2.le)

private theorem off_hub {A B : Set Space} (ha : Disjoint (closure A) B)
    (hb : Disjoint A (closure B)) : SeparatedNhds (A \ {hub}) (B \ {hub}) := by
  have he := punct_embedding
  have hs : SeparatedNhds (punct ⁻¹' A) (punct ⁻¹' B) := by
    apply separatedNhds_iff_disjoint.mpr
    apply completely_normal
    · exact (ha.preimage punct).mono_left (he.continuous.closure_preimage_subset A)
    exact (hb.preimage punct).mono_right (he.continuous.closure_preimage_subset B)
  have sub {A : Set Space} {U : Set (D × ℝ)} (h : punct ⁻¹' A ⊆ U) :
      A \ {hub} ⊆ punct '' U := by
    rintro (_ | ⟨i, t⟩) ⟨hz, hn⟩
    · exact (hn rfl).elim
    have eq : punct (names.symm i, t) = arm i t := by simp [punct]
    exact ⟨_, h (eq.symm ▸ hz : punct (names.symm i, t) ∈ A), eq⟩
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := hs
  exact ⟨_, _, he.isOpenMap _ hu, he.isOpenMap _ hv, sub hU, sub hV,
    disjoint_image_of_injective he.injective hd⟩

instance : CompletelyNormalSpace Space where
  completely_normal A B ha hb := by
    have aux {A B : Set Space} (h : Disjoint A (closure B))
        (hs : SeparatedNhds (A \ {hub}) B) : SeparatedNhds A B := by
      by_cases hh : hub ∈ A
      · have hn := hub_separate (disjoint_left.mp h hh)
        exact (hs.union_left hn).mono (fun z hz ↦ by
          by_cases he : z = hub
          · exact Or.inr he
          exact Or.inl ⟨hz, he⟩) Subset.rfl
      exact hs.mono (fun _ hz ↦ ⟨hz, fun he ↦ hh (he ▸ hz)⟩) Subset.rfl
    apply separatedNhds_iff_disjoint.mp
    apply aux hb
    exact (aux (ha.symm.mono_right (closure_mono sdiff_subset)) (off_hub ha hb).symm).symm

open CountableExceptionHedgehog in
private def collapse (i : Index) : CountableExceptionHedgehog.Space → Block.Space
  | none => Block.Space.hub
  | some (j, t) => if j = 0 then Block.Space.arm i t else Block.Space.hub

private theorem collapse_arm (i : Index) (t : ℝ) :
    collapse i (CountableExceptionHedgehog.arm 0 t) = arm i t := by
  simp [collapse, CountableExceptionHedgehog.arm]

private theorem collapse_cont (i : Index) : Continuous (collapse i) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun j ↦ ?_, fun hh ↦ ?_⟩
  · by_cases hj : j = 0
    · subst j
      have he : collapse i ∘ CountableExceptionHedgehog.arm 0 = arm i :=
        funext (collapse_arm i)
      rw [← preimage_comp, he]
      exact hu.1 i
    have he : collapse i ∘ CountableExceptionHedgehog.arm j = fun _ ↦ hub := by
      funext t
      simp [collapse, CountableExceptionHedgehog.arm, hj]
    rw [← preimage_comp, he]
    exact hu.preimage continuous_const
  change hub ∈ U at hh
  obtain ⟨m, E, _, hs⟩ := hu.2 hh
  refine ⟨fun j ↦ ⟨m, fun t ht ↦ ?_⟩, (countable_singleton 0).mono ?_⟩
  · by_cases hj : j = 0
    · subst j
      rw [mem_preimage, collapse_arm]
      exact hs (show arm i t ∈ ball m E from Or.inr ht)
    change collapse i (some (j, t)) ∈ U
    simpa [collapse, hj] using hh
  rintro j ⟨t, ht⟩
  by_contra hn
  apply ht
  change j ≠ 0 at hn
  change collapse i (some (j, t)) ∈ U
  simpa [collapse, hn] using hh

private theorem ball_path (m : ℝ) (E : Set Index) : IsPathConnected (ball m E) := by
  refine ⟨hub, trivial, ?_⟩
  rintro (_ | ⟨i, t⟩) ht
  · exact JoinedIn.refl ht
  let p := CountableExceptionHedgehog.legPath 0 t
  refine ⟨(p.map (collapse_cont i)).cast rfl (collapse_arm i t).symm, fun u ↦ ?_⟩
  change collapse i (CountableExceptionHedgehog.legPath 0 t u) ∈ _
  rcases CountableExceptionHedgehog.legPath_mem 0 t u with h | ⟨r, hr, h⟩
  · rw [h]
    trivial
  rw [h, collapse_arm]
  change i ∉ E ∨ t < m at ht
  exact ht.imp_right (fun h ↦ hr.trans_lt h)

instance : LocallyPathConnectedSpace Space := by
  refine ⟨fun z ↦ hasBasis_self.mpr fun U hu ↦ ?_⟩
  cases z with
  | hub =>
    obtain ⟨m, E, he, hs⟩ := at_hub hu
    exact ⟨_, (open_ball m he).mem_nhds trivial, ball_path m E, hs⟩
  | arm i t =>
    obtain ⟨V, ⟨ht, hv⟩, hs⟩ := (path_connected_basis t).mem_iff.mp
      ((arm_cont i).continuousAt.preimage_mem_nhds hu)
    exact ⟨_, (arm_embed i).image_mem_nhds.mpr ht, hv.image (arm_cont i), image_subset_iff.mpr hs⟩

instance : PathConnectedSpace Space := by
  have he : ball 0 ∅ = univ := by
    ext z
    cases z <;> simp [ball]
  exact pathConnectedSpace_iff_univ.mpr (he ▸ ball_path 0 ∅)

theorem arcs : InjectivelyPathConnectedSpace Space :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

theorem local_arcs : LocallyInjectivelyPathConnectedSpace Space :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end TopologyByExample.IndependentProjection.Block
