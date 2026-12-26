/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModificationStep
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.Theorems.MapFibres
import Mathlib.Tactic

/-!
# Towers of modifications

Iterating modifications gives a sequence of stages over a given compactum `D`. Every stage has
dimension at most two and maps onto `D` with connected fibres, and it is acyclic when `D` and the
inserted compacta are. The points of the ambient product all of whose truncations belong to the
stages form the limit of the tower.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open Cocycle NbhdExtensor

variable {D : Type} {P : ℕ → Type} [TopologicalSpace D] [∀ n, TopologicalSpace (P n)]

theorem acyclic_of_inverse {A : Type} [AddCommGroup A] {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (hgf : ∀ x, g (f x) = x) (hY : Acyclic A Y) : Acyclic A X := fun c hc ↦ by
  obtain ⟨b, hb⟩ := hY _ (hc.comp hg)
  refine ⟨b ∘ f, fun x ↦ ?_⟩
  have := (hb (f x)).comp hf
  simpa only [hgf] using this

/-- A tower of modifications with prescribed partial maps. -/
structure Tower (o : ∀ n, P n) (B : ℕ → Set (Amb D P)) (f : ∀ n, Amb D P → P n) where
  /-- The stages. -/
  S : ℕ → Set (Amb D P)
  stage : ∀ n, IsStage o n (S n)
  cut_mem : ∀ n, ∀ h ∈ S (n + 1), cut o n h ∈ S n
  value : ∀ n, ∀ h ∈ S (n + 1), cut o n h ∈ B n → h.2 n = f n (cut o n h)
  connected : ∀ n, ∀ x ∈ S n, IsConnected {h | h ∈ S (n + 1) ∧ cut o n h = x}
  zero : S 0 = {h | cut o 0 h = h}
  acyclic : ∀ (n : ℕ) (A : Type) [AddCommGroup A], Acyclic A (S n) → Acyclic A (P n) →
    Acyclic A (S (n + 1))

section

variable [CompactSpace D] [MetrizableSpace D] [∀ n, CompactSpace (P n)]
  [∀ n, MetrizableSpace (P n)]

theorem isStage_zero (hD : SmallInductiveDimLe 2 D) (o : ∀ n, P n) :
    IsStage o 0 {h : Amb D P | cut o 0 h = h} := by
  have hc : IsClosed {h : Amb D P | cut o 0 h = h} := isClosed_eq (continuous_cut o 0) continuous_id
  refine ⟨hc, ?_, fun h hh ↦ hh⟩
  have : CompactSpace {h : Amb D P | cut o 0 h = h} := isCompact_iff_compactSpace.1 hc.isCompact
  have hf : Continuous fun h : {h : Amb D P | cut o 0 h = h} ↦ h.val.1 := by fun_prop
  refine TierS.Op0081.smallInductiveDimLe_of_embedding
    (hf.isClosedEmbedding fun x y h ↦ ?_).isEmbedding hD
  refine Subtype.ext (x.property.symm.trans (Eq.trans ?_ y.property))
  simp only [cut]
  exact Prod.ext h (by simp)

theorem exists_tower (hD : SmallInductiveDimLe 2 D) (hP : ∀ n, IsFibre (P n)) (o : ∀ n, P n)
    {B : ℕ → Set (Amb D P)} (hB : ∀ n, IsClosed (B n)) {f : ∀ n, Amb D P → P n}
    (hf : ∀ n, ContinuousOn (f n) (B n)) : Nonempty (Tower o B f) := by
  choose next h1 h2 h3 h4 h5 using fun (n : ℕ) (S : {S // IsStage o n S}) ↦
    exists_next (hP n) S.property (hB n) (hf n)
  let Q : (n : ℕ) → {S // IsStage o n S} := fun n ↦
    Nat.rec ⟨_, isStage_zero hD o⟩ (fun n S ↦ ⟨next n S, h1 n S⟩) n
  exact ⟨⟨fun n ↦ (Q n).val, fun n ↦ (Q n).property, fun n ↦ h2 n (Q n), fun n ↦ h3 n (Q n),
    fun n ↦ h4 n (Q n), rfl, fun n ↦ h5 n (Q n)⟩⟩

end

namespace Tower

variable {o : ∀ n, P n} {B : ℕ → Set (Amb D P)} {f : ∀ n, Amb D P → P n} (T : Tower o B f)

theorem acyclic_stage {A : Type} [AddCommGroup A] (hD : Acyclic A D) (hP : ∀ n, Acyclic A (P n))
    (n : ℕ) : Acyclic A (T.S n) := by
  induction n with
  | zero =>
    rw [T.zero]
    refine acyclic_of_inverse (f := fun h ↦ h.val.1)
      (g := fun d ↦ ⟨(d, o), by simp [cut]⟩) (by fun_prop) (by fun_prop) (fun x ↦ ?_) hD
    refine Subtype.ext (Eq.trans ?_ x.property)
    simp [cut]
  | succ n ih => exact T.acyclic n A ih (hP n)

/-- The projection of a stage to the base. -/
def base (n : ℕ) (h : T.S n) : D := h.val.1

theorem continuous_base (n : ℕ) : Continuous (T.base n) := by
  unfold base
  fun_prop

/-- The limit of the tower. -/
def limit : Set (Amb D P) := {h | ∀ n, cut o n h ∈ T.S n}

theorem cut_mem_of_le {m n : ℕ} (hmn : m ≤ n) {h : Amb D P} (hh : cut o n h ∈ T.S n) :
    cut o m h ∈ T.S m := by
  induction n, hmn using Nat.le_induction with
  | base => exact hh
  | succ n hmn ih =>
    refine ih ?_
    have := T.cut_mem n _ hh
    rwa [cut_cut o (Nat.le_succ n)] at this

theorem subset_preimage (n : ℕ) : ∀ h ∈ T.S n, cut o n h ∈ T.S n := fun h hh ↦ by
  rwa [(T.stage n).cut_eq h hh]

theorem isClosed_limit : IsClosed T.limit := by
  simp only [limit, ofPred_forall]
  exact isClosed_iInter fun n ↦ (T.stage n).isClosed.preimage (continuous_cut o n)

theorem value_limit {h : Amb D P} (hh : h ∈ T.limit) (n : ℕ) (hB : cut o n h ∈ B n) :
    h.2 n = f n (cut o n h) := by
  have h1 := T.value n _ (hh (n + 1)) (by rwa [cut_cut o (Nat.le_succ n)])
  rw [cut_cut o (Nat.le_succ n)] at h1
  rw [← h1]
  simp [cut]

section

variable [CompactSpace D] [T2Space D] [∀ n, CompactSpace (P n)] [∀ n, T2Space (P n)]

theorem isConnected_base (n : ℕ) (d : D) : IsConnected (T.base n ⁻¹' {d}) := by
  induction n generalizing d with
  | zero =>
    have : T.base 0 ⁻¹' {d} = {⟨(d, o), by rw [T.zero]; simp [cut]⟩} := by
      ext ⟨h, hh⟩
      have h1 : cut o 0 h = h := by simpa [T.zero] using hh
      constructor
      · intro h2
        have h3 : h.1 = d := h2
        refine Subtype.ext ?_
        change h = (d, o)
        rw [← h1, ← h3]
        simp [cut]
      · exact fun h2 ↦ congrArg (fun x : T.S 0 ↦ x.val.1) h2
    rw [this]
    exact isConnected_singleton
  | succ n ih =>
    let p : T.S (n + 1) → T.S n := fun h ↦ ⟨cut o n h.val, T.cut_mem n _ h.property⟩
    have hp : Continuous p := ((continuous_cut o n).comp continuous_subtypeVal).subtype_mk _
    have : CompactSpace (T.S (n + 1)) :=
      isCompact_iff_compactSpace.1 (T.stage (n + 1)).isClosed.isCompact
    refine MapFibres.isConnected_comp_of_isClosedMap hp.isClosedMap ih (fun x ↦ ?_) d
    have h := T.connected n x.val x.property
    have h1 : Subtype.val '' (p ⁻¹' {x}) = {h | h ∈ T.S (n + 1) ∧ cut o n h = x.val} := by
      ext h
      constructor
      · rintro ⟨h, hh, rfl⟩
        exact ⟨h.property, congrArg Subtype.val hh⟩
      · rintro ⟨hh, hx⟩
        exact ⟨⟨h, hh⟩, Subtype.ext hx, rfl⟩
    rw [← h1] at h
    exact ⟨h.nonempty.of_image, Topology.IsInducing.subtypeVal.isPreconnected_image.1
      h.isPreconnected⟩

omit [T2Space D] [∀ (n : ℕ), T2Space (P n)] in
/-- A neighbourhood of the limit contains a stage. -/
theorem exists_stage_subset {O : Set (Amb D P)} (hO : IsOpen O) (h : T.limit ⊆ O) :
    ∃ n, T.S n ⊆ O := by
  have h1 : ∀ n, IsClosed {h | cut o n h ∈ T.S n} := fun n ↦
    (T.stage n).isClosed.preimage (continuous_cut o n)
  obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact' (V := fun n ↦ {h | cut o n h ∈ T.S n})
    (directed_of_isDirected_le fun m n hmn h hh ↦ T.cut_mem_of_le hmn hh)
    (fun n ↦ (h1 n).isCompact) h1 (U := O)
    (hO.mem_nhdsSet.2 fun x hx ↦ h fun n ↦ mem_iInter.1 hx n)
  exact ⟨n, fun x hx ↦ hn (T.subset_preimage n x hx)⟩

end

end Tower

/-- Points with many common coordinates are close. -/
theorem exists_index [CompactSpace D] [T2Space D] [∀ n, CompactSpace (P n)]
    [∀ n, T2Space (P n)] {W : Set (Amb D P × Amb D P)} (hW : IsOpen W) (hd : ∀ h, (h, h) ∈ W) :
    ∃ N, ∀ h h' : Amb D P, h.1 = h'.1 → (∀ k < N, h.2 k = h'.2 k) → (h, h') ∈ W := by
  let V : ℕ → Set (Amb D P × Amb D P) := fun n ↦
    {p | p.1.1 = p.2.1} ∩ ⋂ k ∈ Iio n, {p | p.1.2 k = p.2.2 k}
  have hV : ∀ n, IsClosed (V n) := fun n ↦ (isClosed_eq (by fun_prop) (by fun_prop)).inter
    (isClosed_biInter fun k _ ↦ isClosed_eq (by fun_prop) (by fun_prop))
  obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact' (V := V)
    (directed_of_isDirected_le fun m n hmn p hp ↦ ⟨hp.1, mem_iInter₂.2 fun k hk ↦
      mem_iInter₂.1 hp.2 k (lt_of_lt_of_le hk hmn)⟩)
    (fun n ↦ (hV n).isCompact) hV (U := W) (hW.mem_nhdsSet.2 fun p hp ↦ by
      have h1 := fun n ↦ mem_iInter.1 hp n
      have : p.1 = p.2 := Prod.ext (h1 0).1 (funext fun k ↦
        mem_iInter₂.1 (h1 (k + 1)).2 k (Nat.lt_succ_self k))
      have h2 : p = (p.1, p.1) := Prod.ext rfl this.symm
      rw [h2]
      exact hd _)
  exact ⟨n, fun h h' h1 h2 ↦ hn ⟨h1, mem_iInter₂.2 h2⟩⟩

end TopologyByExample.OpenProblems.Resolved.Modification
