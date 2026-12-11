/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Order.Interval.Finset.Basic
public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# Components of punctured finite trees of continua

Adding a connected piece at one point creates one new component of a puncture exactly when
the attachment occurs at the removed point. Each piece is assumed to have connected,
nonempty punctures. A finite decomposition into relatively closed connected sets gives the
connected-component count.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.RigidPseudoArcTree

variable {X : Type*} [TopologicalSpace X]

/-- A partition into relatively closed connected sets, indexed by a type that will be finite. -/
structure FiniteComponentPartition (S : Set X) (ι : Type*) where
  /-- The indexed parts. -/
  part : ι → Set X
  /-- The parts cover the prescribed subset. -/
  cover : ⋃ i, part i = S
  /-- Distinct parts are disjoint. -/
  disjoint : Pairwise (Disjoint on part)
  /-- Each part is connected and nonempty. -/
  connected : ∀ i, IsConnected (part i)
  /-- Each part is the intersection of the prescribed subset with an ambient closed set. -/
  closed_in : ∀ i, ∃ F : Set X, IsClosed F ∧ part i = S ∩ F

namespace FiniteComponentPartition

variable {S T : Set X} {ι κ : Type*}

/-- Each part lies in the set being partitioned. -/
theorem part_subset (d : FiniteComponentPartition S ι) (i : ι) : d.part i ⊆ S := by
  intro x hx
  have hm : x ∈ ⋃ j, d.part j := mem_iUnion.mpr ⟨i, hx⟩
  rwa [d.cover] at hm

private def reindex (d : FiniteComponentPartition S ι) (e : κ ≃ ι) :
    FiniteComponentPartition S κ where
  part := d.part ∘ e
  cover := (e.surjective.iUnion_comp d.part).trans d.cover
  disjoint := fun _ _ h ↦ d.disjoint (e.injective.ne h)
  connected i := d.connected (e i)
  closed_in i := d.closed_in (e i)

private def singleton (hS : IsConnected S) : FiniteComponentPartition S (Fin 1) where
  part _ := S
  cover := iUnion_const S
  disjoint := fun i j h ↦ (h (Subsingleton.elim i j)).elim
  connected _ := hS
  closed_in _ := ⟨univ, isClosed_univ, (inter_univ S).symm⟩

/-- Each part is closed in the space being partitioned. -/
theorem relativeClosed (d : FiniteComponentPartition S ι) (i : ι) :
    IsClosed (Subtype.val ⁻¹' d.part i : Set S) := by
  obtain ⟨F, hF, he⟩ := d.closed_in i
  have he' : (Subtype.val ⁻¹' d.part i : Set S) = Subtype.val ⁻¹' F := by
    ext x
    simp [he]
  rw [he']
  exact hF.preimage continuous_subtypeVal

/-- A finite partition into relatively closed connected sets indexes the connected components. -/
noncomputable def componentsEquiv [Finite ι] (d : FiniteComponentPartition S ι) :
    ConnectedComponents S ≃ ι := by
  classical
  let U (i : ι) : Set S := Subtype.val ⁻¹' d.part i
  have hUdisj : Pairwise (Disjoint on U) := fun _ _ hij ↦ (d.disjoint hij).preimage _
  have hUcov : ⋃ i, U i = univ := by
    simp [U, ← preimage_iUnion, d.cover]
  have hUconn (i : ι) : IsConnected (U i) := by
    have he : Subtype.val '' U i = d.part i := by
      rw [Subtype.image_preimage_val, inter_eq_right.mpr (d.part_subset i)]
    refine ⟨?_, IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ (d.connected i).2)⟩
    rw [← image_nonempty (f := Subtype.val), he]
    exact (d.connected i).nonempty
  have hUclopen (i : ι) : IsClopen (U i) := by
    refine ⟨relativeClosed d i, ?_⟩
    have he : (U i)ᶜ = ⋃ j : {j // j ≠ i}, U j := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, hj⟩ : ∃ j, x ∈ U j := mem_iUnion.mp (hUcov ▸ mem_univ x)
        have hji : j ≠ i := fun h ↦ hx (h ▸ hj)
        exact mem_iUnion.mpr ⟨⟨j, hji⟩, hj⟩
      · intro hx hxi
        obtain ⟨j, hxj⟩ := mem_iUnion.mp hx
        exact Set.disjoint_left.mp (hUdisj j.property) hxj hxi
    rw [← isClosed_compl_iff, he]
    exact isClosed_iUnion_of_finite fun j ↦ relativeClosed d j
  exact ConnectedComponents.equivOfIsClopenOfIsConnected hUclopen hUdisj hUcov hUconn

private theorem closed_in_union_of_closed (d : FiniteComponentPartition S ι)
    {F : Set X} (hF : IsClosed F) (hS : S = (S ∪ T) ∩ F) (i : ι) :
    ∃ C : Set X, IsClosed C ∧ d.part i = (S ∪ T) ∩ C := by
  obtain ⟨C, hC, he⟩ := d.closed_in i
  refine ⟨F ∩ C, hF.inter hC, ?_⟩
  calc
    d.part i = S ∩ C := he
    _ = ((S ∪ T) ∩ F) ∩ C := congrArg (· ∩ C) hS
    _ = (S ∪ T) ∩ (F ∩ C) := inter_assoc _ _ _

private def addDisjoint (d : FiniteComponentPartition S ι) (hST : Disjoint S T)
    (hT : IsConnected T) {F G : Set X} (hF : IsClosed F) (hG : IsClosed G)
    (hS' : S = (S ∪ T) ∩ F) (hT' : T = (S ∪ T) ∩ G) :
    FiniteComponentPartition (S ∪ T) (Option ι) where
  part := fun i ↦ i.elim T d.part
  cover := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      cases i with
      | none => exact Or.inr hi
      | some i => exact Or.inl (d.part_subset i hi)
    · rintro (hx | hx)
      · have hx' : x ∈ ⋃ i, d.part i := by rwa [d.cover]
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx'
        exact mem_iUnion.mpr ⟨some i, hi⟩
      · exact mem_iUnion.mpr ⟨none, hx⟩
  disjoint := by
    rintro (_ | i) (_ | j) hij
    · exact (hij rfl).elim
    · exact hST.symm.mono_right (d.part_subset j)
    · exact hST.mono_left (d.part_subset i)
    · exact d.disjoint fun h ↦ hij (congrArg some h)
  connected i := by
    cases i with
    | none => exact hT
    | some i => exact d.connected i
  closed_in i := by
    cases i with
    | none => exact ⟨G, hG, hT'⟩
    | some i => exact d.closed_in_union_of_closed hF hS' i

private noncomputable def addAt (d : FiniteComponentPartition S ι) (a : X)
    (hST : S ∩ T = {a}) (hT : IsConnected T) {F G : Set X}
    (hF : IsClosed F) (hG : IsClosed G) (hS' : S = (S ∪ T) ∩ F)
    (hT' : T = (S ∪ T) ∩ G) : FiniteComponentPartition (S ∪ T) ι := by
  classical
  have ha : a ∈ S ∩ T := hST.symm ▸ mem_singleton a
  have ha' : ∃ i, a ∈ d.part i := by
    apply mem_iUnion.mp
    rw [d.cover]
    exact ha.1
  let i := ha'.choose
  have hi : a ∈ d.part i := ha'.choose_spec
  let U (j : ι) := if j = i then d.part j ∪ T else d.part j
  refine ⟨U, ?_, ?_, ?_, ?_⟩
  · ext x
    constructor
    · intro hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      by_cases hji : j = i
      · rcases (show x ∈ d.part j ∪ T by simpa [U, hji] using hj) with h | h
        · exact Or.inl (d.part_subset j h)
        · exact Or.inr h
      · exact Or.inl (d.part_subset j (by simpa [U, hji] using hj))
    · rintro (hx | hx)
      · have hx' : x ∈ ⋃ j, d.part j := by rwa [d.cover]
        obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
        apply mem_iUnion.mpr
        refine ⟨j, ?_⟩
        by_cases hji : j = i
        · simp only [U, ite_eq_left hji]
          exact Or.inl hj
        · simpa [U, hji] using hj
      · exact mem_iUnion.mpr ⟨i, by simp [U, hx]⟩
  · have hTD {j : ι} (hji : j ≠ i) : Disjoint (d.part j) T := by
      apply Set.disjoint_left.mpr
      intro x hx hxt
      have hxa : x = a := mem_singleton_iff.mp
        (hST ▸ (show x ∈ S ∩ T from ⟨d.part_subset j hx, hxt⟩))
      exact Set.disjoint_left.mp (d.disjoint hji) (hxa ▸ hx) hi
    intro j k hjk
    change Disjoint (U j) (U k)
    have hD : Disjoint (d.part j) (d.part k) := d.disjoint hjk
    by_cases hj : j = i
    · have hk : k ≠ i := fun h ↦ hjk (hj.trans h.symm)
      simpa only [U, ite_eq_left hj, ite_eq_right hk, disjoint_union_left] using
        And.intro hD (hTD hk).symm
    · by_cases hk : k = i
      · simpa only [U, ite_eq_right hj, ite_eq_left hk, disjoint_union_right] using
          And.intro hD (hTD hj)
      · simpa only [U, ite_eq_right hj, ite_eq_right hk] using hD
  · intro j
    by_cases hj : j = i
    · subst j
      simpa [U] using IsConnected.union ⟨a, hi, ha.2⟩ (d.connected i) hT
    · simpa [U, hj] using d.connected j
  · intro j
    obtain ⟨C, hC, he⟩ := d.closed_in_union_of_closed hF hS' j
    by_cases hj : j = i
    · refine ⟨C ∪ G, hC.union hG, ?_⟩
      rw [show U j = d.part j ∪ T by simp [U, hj], he, inter_union_distrib_left]
      exact congrArg ((S ∪ T) ∩ C ∪ ·) hT'
    · exact ⟨C, hC, (by simp [U, hj, he])⟩

end FiniteComponentPartition

/-- A sequence formed by attaching connected pieces one at a time at single points. -/
structure PunctureStages (X : Type*) [TopologicalSpace X] where
  /-- The retained finite stages. -/
  stage : ℕ → Set X
  /-- The pieces attached successively. -/
  piece : ℕ → Set X
  /-- The attaching point of each noninitial piece. -/
  attach : ℕ → X
  /-- The retained stages are closed in the ambient space. -/
  stage_closed : ∀ n, IsClosed (stage n)
  /-- The pieces are closed in the ambient space. -/
  piece_closed : ∀ n, IsClosed (piece n)
  /-- Each piece is connected. -/
  piece_connected : ∀ n, IsConnected (piece n)
  /-- Each piece remains connected and nonempty when a point is removed. -/
  piece_puncture : ∀ n c, IsConnected (piece n \ {c})
  /-- The first nonempty stage is the initial piece. -/
  stage_one : stage 1 = piece 0
  /-- The next stage consists of the current stage and the new piece. -/
  stage_succ : ∀ n ≠ 0, stage (n + 1) = stage n ∪ piece n
  /-- The new piece meets the current stage exactly at its attaching point. -/
  piece_inter : ∀ n ≠ 0, stage n ∩ piece n = {attach n}

namespace PunctureStages

variable (s : PunctureStages X)

/-- The attaching point of each noninitial piece belongs to both sets being joined. -/
theorem attach_mem {n : ℕ} (hn : n ≠ 0) : s.attach n ∈ s.stage n ∩ s.piece n :=
  (s.piece_inter n hn).symm ▸ mem_singleton _

/-- Retained stages are nested for positive indices. -/
theorem stage_mono {m n : ℕ} (hm : 0 < m) (hmn : m ≤ n) : s.stage m ⊆ s.stage n := by
  induction n, hmn using Nat.le_induction with
  | base => exact Subset.rfl
  | succ n hmn ih =>
    exact ih.trans ((s.stage_succ n (hm.trans_le hmn).ne').symm ▸ subset_union_left)

/-- Positive retained stages are connected. -/
theorem stage_connected {n : ℕ} (hn : 0 < n) : IsConnected (s.stage n) := by
  induction n, hn using Nat.le_induction with
  | base => rw [s.stage_one]; exact s.piece_connected 0
  | succ n hn ih =>
    have hne : n ≠ 0 := by omega
    rw [s.stage_succ n hne]
    exact IsConnected.union ⟨s.attach n, (s.attach_mem hne).1, (s.attach_mem hne).2⟩
      ih (s.piece_connected n)

/-- A puncture has one component for the initial remainder, plus one for each new piece
attached at the puncture point and already included at the given stage. -/
noncomputable def punctureCount (c : X) (N : ℕ) : ℕ := by
  classical
  exact 1 + ((Finset.Ioo 0 N).filter fun n ↦ s.attach n = c).card

open Classical in
private theorem punctureCount_succ (c : X) {n : ℕ} (hn : 0 < n) :
    s.punctureCount c (n + 1) = s.punctureCount c n + if s.attach n = c then 1 else 0 := by
  classical
  have he : Finset.Ioo 0 (n + 1) = insert n (Finset.Ioo 0 n) := by
    ext x
    simp only [Finset.mem_Ioo, Finset.mem_insert]
    omega
  by_cases ha : s.attach n = c
  · simp [punctureCount, he, Finset.filter_insert, ha, Finset.mem_Ioo, Nat.add_assoc]
  · simp [punctureCount, he, Finset.filter_insert, ha]

/-- Once all pieces attached at the puncture lie in the retained stage, the count is one plus the
cardinality of the whole attaching fibre. -/
theorem punctureCount_eq_add_card {c : X} {N : ℕ}
    (hN : ∀ i, i ≠ 0 → s.attach i = c → i < N) :
    s.punctureCount c N = 1 + Nat.card {i : ℕ // i ≠ 0 ∧ s.attach i = c} := by
  classical
  let I := (Finset.Ioo 0 N).filter fun i ↦ s.attach i = c
  have he : ∀ i : ℕ, i ∈ I ↔ i ≠ 0 ∧ s.attach i = c := by
    intro i
    rw [show i ∈ I ↔ (0 < i ∧ i < N) ∧ s.attach i = c by
      simp [I, Finset.mem_Ioo]]
    exact ⟨fun h ↦ ⟨h.1.1.ne', h.2⟩, fun h ↦
      ⟨⟨Nat.pos_of_ne_zero h.1, hN i h.1 h.2⟩, h.2⟩⟩
  let e := Equiv.subtypeEquivRight he
  change 1 + I.card = 1 + _
  rw [← Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_coe]

private theorem punctureCount_eq_one_of_not_mem {c : X} {n : ℕ}
    (hc : c ∉ s.stage n) :
    s.punctureCount c (n + 1) = 1 := by
  classical
  have he : (Finset.Ioo 0 (n+1)).filter (fun i ↦ s.attach i = c) = ∅ := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_Ioo, Finset.notMem_empty, iff_false]
    rintro ⟨⟨hi, hin⟩, he⟩
    exact hc (he ▸ s.stage_mono hi (Nat.le_of_lt_succ hin) (s.attach_mem hi.ne').1)
  simp [punctureCount, he]

/-- There exists a finite connected partition of a punctured retained stage. -/
theorem puncturePartition_nonempty {N : ℕ} (hN : 0 < N) {c : X}
    (hc : c ∈ s.stage N) :
    Nonempty (FiniteComponentPartition (s.stage N \ {c}) (Fin (s.punctureCount c N))) := by
  classical
  induction N, hN using Nat.le_induction with
  | base =>
    have hr : s.punctureCount c 1 = 1 := by simp [punctureCount]
    rw [s.stage_one, hr]
    exact ⟨FiniteComponentPartition.singleton (s.piece_puncture 0 c)⟩
  | succ n hn ih =>
    have hpos : 0 < n := hn
    have hne : n ≠ 0 := hpos.ne'
    by_cases hcn : c ∈ s.stage n
    · obtain ⟨d⟩ := ih hcn
      let S := s.stage n \ {c}
      by_cases ha : s.attach n = c
      · let T := s.piece n \ {c}
        have hsT : Disjoint S T := by
          refine Set.disjoint_left.mpr fun x hx hy ↦ hx.2 ?_
          exact ha ▸ s.piece_inter n hne ▸ (show x ∈ s.stage n ∩ s.piece n from ⟨hx.1, hy.1⟩)
        have heS : S = (S ∪ T) ∩ s.stage n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inl hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact hx
            · exact ⟨hxn, hx.2⟩
        have heT : T = (S ∪ T) ∩ s.piece n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inr hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact ⟨hxn, hx.2⟩
            · exact hx
        have he : s.stage (n + 1) \ {c} = S ∪ T := by
          rw [s.stage_succ n hne, union_sdiff_distrib]
        rw [he, s.punctureCount_succ c hn, ite_eq_left ha]
        exact ⟨(d.addDisjoint hsT (s.piece_puncture n c) (s.stage_closed n) (s.piece_closed n)
          heS heT).reindex (finSuccEquiv _)⟩
      · let T := s.piece n
        have hcT : c ∉ T := fun h ↦ ha
          (s.piece_inter n hne ▸ (show c ∈ s.stage n ∩ s.piece n from ⟨hcn, h⟩)).symm
        have heST : S ∩ T = {s.attach n} := by
          ext x
          constructor
          · rintro ⟨hx, hxT⟩
            exact s.piece_inter n hne ▸ (show x ∈ s.stage n ∩ s.piece n from ⟨hx.1, hxT⟩)
          · intro hx
            have hx' : x ∈ s.stage n ∩ s.piece n := (s.piece_inter n hne).symm ▸ hx
            exact ⟨⟨hx'.1, fun he ↦ hcT ((mem_singleton_iff.mp he) ▸ hx'.2)⟩, hx'.2⟩
        have heS : S = (S ∪ T) ∩ s.stage n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inl hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact hx
            · exact ⟨hxn, fun he ↦ hcT ((mem_singleton_iff.mp he) ▸ hx)⟩
        have heT : T = (S ∪ T) ∩ s.piece n := by
          ext x
          exact ⟨fun hx ↦ ⟨Or.inr hx, hx⟩, fun hx ↦ hx.2⟩
        have he : s.stage (n + 1) \ {c} = S ∪ T := by
          rw [s.stage_succ n hne, union_sdiff_distrib]
          exact congrArg (S ∪ ·) (sdiff_eq_left.mpr
            (Set.disjoint_singleton_right.mpr hcT))
        rw [he, s.punctureCount_succ c hn, ite_eq_right ha, Nat.add_zero]
        exact ⟨d.addAt (s.attach n) heST (s.piece_connected n) (s.stage_closed n)
          (s.piece_closed n) heS heT⟩
    · rw [s.punctureCount_eq_one_of_not_mem hcn]
      have he : s.stage (n + 1) \ {c} = s.stage n ∪ (s.piece n \ {c}) := by
        rw [s.stage_succ n hne, union_sdiff_distrib,
          sdiff_eq_left.mpr (Set.disjoint_singleton_right.mpr hcn)]
      rw [he]
      exact ⟨FiniteComponentPartition.singleton
        (IsConnected.union
          ⟨s.attach n, (s.attach_mem hne).1, (s.attach_mem hne).2,
            fun h ↦ hcn ((mem_singleton_iff.mp h) ▸ (s.attach_mem hne).1)⟩
          (s.stage_connected hn) (s.piece_puncture n c))⟩

/-- A punctured finite stage has a partition indexed by its prescribed puncture count. -/
noncomputable def puncturePartition {N : ℕ} (hN : 0 < N) {c : X} (hc : c ∈ s.stage N) :
    FiniteComponentPartition (s.stage N \ {c}) (Fin (s.punctureCount c N)) :=
  (s.puncturePartition_nonempty hN hc).some

/-- The connected-component cardinality of the punctured retained stage. -/
theorem card_connectedComponents_puncture {N : ℕ} (hN : 0 < N) {c : X}
    (hc : c ∈ s.stage N) :
    Nat.card (ConnectedComponents (s.stage N \ {c} : Set X)) = s.punctureCount c N :=
  (Nat.card_congr (s.puncturePartition hN hc).componentsEquiv).trans (Nat.card_fin _)

end PunctureStages
end TopologyByExample.RigidPseudoArcTree
