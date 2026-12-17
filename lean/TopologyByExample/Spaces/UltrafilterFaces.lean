/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# A locally connected semiregular countable space with a singleton path component

Nonempty finite subsets of the naturals have the topology of lower sets.
A free ultrafilter specifies which families of faces approach the extra point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFaces

/-- One extra point together with all nonempty finite faces. -/
inductive Space
  /-- The point associated to the free ultrafilter. -/
  | tip
  /-- A finite nonempty set of vertices. -/
  | face (s : Finset ℕ) (hs : s.Nonempty)

open Space

private def code : Space → Option (Finset ℕ)
  | tip => none
  | face s _ => some s

private theorem code_injective : Function.Injective code := by
  rintro (_ | ⟨s, hs⟩) (_ | ⟨t, ht⟩) h <;> simp_all [code]

instance : Countable Space := code_injective.countable

/-- The open set carried by a set of vertices. -/
def basic (A : Set ℕ) : Set Space := {x | match x with
  | tip => A ∈ hyperfilter ℕ
  | face s _ => (s : Set ℕ) ⊆ A}

private theorem mono {A B : Set ℕ} (h : A ⊆ B) : basic A ⊆ basic B := by
  rintro (_ | ⟨s, hs⟩) hx
  · exact mem_of_superset hx h
  exact Subset.trans hx h

private theorem inter {A B : Set ℕ} {x : Space} (ha : x ∈ basic A) (hb : x ∈ basic B) :
    x ∈ basic (A ∩ B) := by
  cases x
  · exact inter_mem ha hb
  exact subset_inter ha hb

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ A, x ∈ basic A ∧ basic A ⊆ U
  isOpen_univ x _ := ⟨univ, by cases x <;> [exact univ_mem; exact subset_univ _], subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨A, ha, hA⟩ := hu x hx.1
    obtain ⟨B, hb, hB⟩ := hv x hx.2
    exact ⟨_, inter ha hb, subset_inter ((mono inter_subset_left).trans hA)
      ((mono inter_subset_right).trans hB)⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha, hA⟩ := hs U hu x hx
    exact ⟨A, ha, hA.trans (subset_sUnion_of_mem hu)⟩

/-- Each member of the defining basis is open. -/
theorem open_basic (A : Set ℕ) : IsOpen (basic A) :=
  fun _ hx ↦ ⟨A, hx, Subset.rfl⟩

private def vertex (n : ℕ) := face {n} (Finset.singleton_nonempty n)

private theorem mem_vertex {n : ℕ} {A : Set ℕ} : vertex n ∈ basic A ↔ n ∈ A := by
  change (↑({n} : Finset ℕ) : Set ℕ) ⊆ A ↔ _
  simp

private theorem meet_vertex {U : Set Space} (hu : IsOpen U) {A : Set ℕ}
    (h : (basic A ∩ U).Nonempty) : ∃ n ∈ A, vertex n ∈ U := by
  obtain ⟨x, ha, hx⟩ := h
  obtain ⟨B, hb, hB⟩ := hu x hx
  have hn : (A ∩ B).Nonempty := by
    have hm := inter ha hb
    cases x with
    | tip => exact Filter.nonempty_of_mem (show A ∩ B ∈ hyperfilter ℕ from hm)
    | face s hs => exact (show (s : Set ℕ).Nonempty from hs).mono hm
  obtain ⟨n, hna, hnb⟩ := hn
  exact ⟨n, hna, hB (mem_vertex.mpr hnb)⟩

/-- Each basic set is regular open, as can be tested on its vertices. -/
theorem regular_basic (A : Set ℕ) : IsRegularOpen (basic A) := by
  refine Subset.antisymm ?_ (open_basic A).subset_interior_closure
  intro x hx
  obtain ⟨B, hb, hB⟩ := (show IsOpen (interior (closure (basic A))) from isOpen_interior) x hx
  refine mono (A := B) (fun n hn ↦ ?_) hb
  have hc := interior_subset (hB (mem_vertex.mpr hn))
  obtain ⟨m, hm, h⟩ := meet_vertex (open_basic A)
    (mem_closure_iff.mp hc _ (open_basic {n}) (mem_vertex.mpr rfl))
  exact (mem_singleton_iff.mp hm) ▸ mem_vertex.mp h

instance : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ (show IsRegularOpen _ from h).isOpen) ?_⟩
  intro x U hx hu
  obtain ⟨A, ha, hA⟩ := hu x hx
  exact ⟨_, regular_basic A, ha, hA⟩

/-- A face on two vertices forces an overlap in any open separation. -/
theorem preconnected_basic (A : Set ℕ) : IsPreconnected (basic A) := by
  intro U V hu hv hcov hU hV
  obtain ⟨i, hi, hiu⟩ := meet_vertex hu hU
  obtain ⟨j, hj, hjv⟩ := meet_vertex hv hV
  let p := face {i, j} (by simp)
  have hp (B : Set ℕ) : p ∈ basic B ↔ i ∈ B ∧ j ∈ B := by
    change (↑({i, j} : Finset ℕ) : Set ℕ) ⊆ B ↔ _
    simp [insert_subset_iff]
  rcases hcov ((hp A).mpr ⟨hi, hj⟩) with h | h
  · obtain ⟨B, hb, hB⟩ := hu p h
    exact ⟨_, mem_vertex.mpr hj, hB (mem_vertex.mpr ((hp B).mp hb).2), hjv⟩
  obtain ⟨B, hb, hB⟩ := hv p h
  exact ⟨_, mem_vertex.mpr hi, hiu, hB (mem_vertex.mpr ((hp B).mp hb).1)⟩

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hx ↦ ?_
  obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hx
  obtain ⟨A, ha, hA⟩ := ho x h
  exact ⟨_, hA.trans hv, open_basic A, ha, ⟨x, ha⟩, preconnected_basic A⟩

instance : PreconnectedSpace Space := by
  have h : basic univ = univ := eq_univ_of_forall fun x ↦ by
    cases x
    · exact univ_mem
    exact subset_univ _
  exact ⟨h ▸ preconnected_basic univ⟩

private theorem face_mem (s : Finset ℕ) (hs : s.Nonempty) : face s hs ∈ basic s :=
  Subset.rfl

instance : ScatteredSpace Space := by
  refine ⟨fun S hS ↦ ?_⟩
  have hn (s : Finset ℕ) (hs : s.Nonempty) : face s hs ∉ S := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
      intro h
      obtain ⟨x, ⟨hx, hxs⟩, hne⟩ :=
        accPt_iff_nhds.mp (hS _ h) _ ((open_basic s).mem_nhds (face_mem s hs))
      cases x with
      | tip => exact notMem_hyperfilter_of_finite s.finite_toSet hx
      | face t ht =>
        refine ih t ⟨hx, fun hsub ↦ hne ?_⟩ ht hxs
        have he := Finset.Subset.antisymm (show t ⊆ s from hx) hsub
        subst t
        rfl
  apply eq_empty_of_forall_notMem
  rintro (_ | ⟨s, hs⟩) h
  · obtain ⟨x, ⟨_, hx⟩, hne⟩ := accPt_iff_nhds.mp (hS _ h) univ univ_mem
    cases x with
    | tip => exact hne rfl
    | face t ht => exact hn t ht hx
  exact hn s hs h

private def faces : Set Space := {tip}ᶜ

private theorem open_faces : IsOpen faces := by
  rintro (_ | ⟨s, hs⟩) h
  · exact (h rfl).elim
  refine ⟨_, face_mem s hs, ?_⟩
  rintro (_ | ⟨t, ht⟩) hx
  · exact (notMem_hyperfilter_of_finite s.finite_toSet hx).elim
  simp [faces]

private def pick : Space → ℕ
  | tip => 0
  | face _ hs => hs.choose

private theorem seqClosed_faces : IsSeqClosed faces := by
  rintro u (_ | ⟨s, hs⟩) hu ht
  · exfalso
    apply ThetaSpace.not_tendsto_hyperfilter (pick ∘ u)
    refine tendsto_def.mpr fun A ha ↦ ?_
    filter_upwards [ht.eventually ((open_basic A).eventually_mem
      (show tip ∈ basic A from ha))] with n hn
    have h := hu n
    change pick (u n) ∈ A
    generalize u n = x at h hn ⊢
    cases x with
    | tip => exact (h rfl).elim
    | face t ht => exact (show (t : Set ℕ) ⊆ A from hn) ht.choose_spec
  simp [faces]

/-- The faces are sequentially closed and dense, but omit the tip. -/
theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  obtain ⟨A, ha, hA⟩ := seqClosed_faces.isClosed.isOpen_compl tip (by simp [faces])
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (show A ∈ hyperfilter ℕ from ha)
  exact hA (mem_vertex.mpr hn) (by simp [faces, vertex])

/-- No path joins a vertex to the tip. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace Space := by
  intro h
  obtain ⟨p⟩ := h.joined (vertex 0) tip
  have hc : IsClopen (p ⁻¹' faces) :=
    ⟨(seqClosed_faces.preimage p.continuous.seqContinuous).isClosed,
      open_faces.preimage p.continuous⟩
  have he := hc.eq_univ ⟨0, by change p 0 ∈ faces; rw [p.source]; simp [faces, vertex]⟩
  have h1 : 1 ∈ p ⁻¹' faces := he.symm ▸ mem_univ _
  simp [faces] at h1

/-- This connected locally connected space fails local path connectedness. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace Space :=
  fun _ ↦ not_pathConnected pathPreconnectedSpace_of_locallyPathConnectedSpace

private theorem finite_basic (s : Finset ℕ) : (basic s).Finite := by
  apply Set.Finite.of_finite_image (f := code) _ code_injective.injOn
  apply (s.powerset.finite_toSet.image some).subset
  rintro _ ⟨(_ | ⟨t, ht⟩), hx, rfl⟩
  · exact (notMem_hyperfilter_of_finite s.finite_toSet hx).elim
  exact ⟨t, Finset.mem_powerset.mpr hx, rfl⟩

instance : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hc : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr
    seqCompactSpace_of_compactSpace_of_countable
  by_contra hi
  let e := (Set.Infinite.sdiff (show K.Infinite from hi) (finite_singleton tip)).natEmbedding
  let u : ℕ → Space := fun n ↦ e n
  obtain ⟨x, _, φ, hφ, ht⟩ := hc (x := u) (fun n ↦ (e n).property.1)
  have hf : x ∈ faces := seqClosed_faces (fun n ↦ (e (φ n)).property.2) ht
  cases x with
  | tip => exact hf rfl
  | face s hs =>
    have hinj : Function.Injective (u ∘ φ) :=
      (Subtype.val_injective.comp e.injective).comp hφ.injective
    have he := (hinj.tendsto_cofinite.mono_left atTop_le_cofinite).eventually
      (finite_basic s).eventually_cofinite_notMem
    obtain ⟨n, hn, hn'⟩ := (he.and (ht.eventually
      ((open_basic s).eventually_mem (face_mem s hs)))).exists
    exact hn hn'

/-- Every face has a proper coface at which it accumulates. -/
theorem limitPointCompact (S : Set Space) (hS : S.Infinite) : ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨x, hx, hn⟩ := (hS.sdiff (finite_singleton tip)).nonempty
  cases x with
  | tip => exact (hn rfl).elim
  | face s hs =>
    obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
    refine ⟨face (insert i s) (by simp), accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
    obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
    obtain ⟨A, ha, hA⟩ := ho _ h
    refine ⟨face s hs, ⟨hv (hA ?_), hx⟩, ?_⟩
    · exact Subset.trans (show s ⊆ insert i s from Finset.subset_insert _ _) ha
    intro he
    have heq : s = insert i s := (face.inj he)
    exact hi (heq.symm ▸ Finset.mem_insert_self i s)

end TopologyByExample.UltrafilterFaces
