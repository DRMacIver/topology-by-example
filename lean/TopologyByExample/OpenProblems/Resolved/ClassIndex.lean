/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Polyhedron
public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.SystemExtensor
import TopologyByExample.OpenProblems.Resolved.PlankChallenge
import TopologyByExample.OpenProblems.Resolved.TriangleInd
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Inductive dimensions modulo classes of complexes

The inductive dimensions modulo a class of finite complexes are compared with the dimensions modulo
the class of their realizations. If the latter are at most `n`, then so are the former. If the
former are at most one, then every system of closed sets has open neighbourhoods for whose
complement all realizations are absolute extensors.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open QagtPartQ1 Attach Triangle

theorem isANRCompact_geomRealization {m : ℕ} {K : Set (Finset (Fin m))}
    (hK : IsSimplicialComplex m K) : IsANRCompact (GeomRealization K) := by
  refine ⟨⟨vert hK ⟨0, hK.1⟩⟩, inferInstance, inferInstance, fun Z _ _ A hA f hf ↦ ?_⟩
  obtain ⟨φ, O, hφ, hO, hAO, hφO, hφf⟩ := exists_nhds_extension hK hA hf
  exact ⟨O, hO, hAO, fun x ↦ ⟨φ x, hφO x x.property⟩,
    (hφ.comp continuous_subtypeVal).subtype_mk _, fun x hx hu ↦ Subtype.ext (hφf ⟨x, hx⟩)⟩

variable {X : Type} [TopologicalSpace X] {ι : Type} {m : ι → ℕ}
  {K : ∀ i, Set (Finset (Fin (m i)))}

theorem classKIndLe_of_classLIndLe [NormalSpace X] (hK : ∀ i, IsSimplicialComplex (m i) (K i))
    {n : ℕ} (h : ClassLIndLe n (fun i ↦ GeomRealization (K i)) (fun _ ↦ inferInstance) X) :
    ClassKIndLe n m K X := by
  obtain ⟨R, hR, h0, h⟩ := h
  refine ⟨fun k S ↦ R k S ∧ IsClosed S, ⟨hR, isClosed_univ⟩, fun S hS ↦ h0 S hS.1,
    fun k S hS i F hF hFK ↦ ?_⟩
  obtain ⟨U, hU, hUK, hT⟩ := system_step_of_map (hK i) hS.2 (h k S hS.1 i) F hF hFK
  exact ⟨U, hU, hUK, hT, hS.2.sdiff (isOpen_iUnion fun j ↦ (hU j).1)⟩

theorem classTrKIndLe_of_classTrLIndLe [NormalSpace X]
    (hK : ∀ i, IsSimplicialComplex (m i) (K i)) {α : Ordinal.{0}}
    (h : ClassTrLIndLe α (fun i ↦ GeomRealization (K i)) (fun _ ↦ inferInstance) X) :
    ClassTrKIndLe α m K X := by
  obtain ⟨R, hR, h0, h⟩ := h
  refine ⟨fun k S ↦ R k S ∧ IsClosed S, ⟨hR, isClosed_univ⟩, fun S hS ↦ h0 S hS.1,
    fun β S hβ hS i F hF hFK ↦ ?_⟩
  obtain ⟨U, hU, hUK, γ, hγ, hT⟩ := system_step_of_map (T := fun S ↦ ∃ γ < β, R γ S) (hK i) hS.2
    (h β S hβ hS.1 i) F hF hFK
  exact ⟨U, hU, hUK, γ, hγ, hT, hS.2.sdiff (isOpen_iUnion fun j ↦ (hU j).1)⟩

theorem kIndLe_of_lIndLe [NormalSpace X] {m n : ℕ} {K : Set (Finset (Fin m))}
    (hK : IsSimplicialComplex m K) (h : LIndLe n (GeomRealization K) X) : KIndLe n K X := by
  obtain ⟨R, hR, h0, h⟩ := h
  obtain ⟨R', hR', h0', h'⟩ := classKIndLe_of_classLIndLe (ι := Unit) (K := fun _ ↦ K)
    (fun _ ↦ hK) ⟨R, hR, h0, fun k S hS _ ↦ h k S hS⟩
  exact ⟨R', hR', h0', fun k S hS ↦ h' k S hS ()⟩

/-- Finite bounds give transfinite bounds. -/
theorem trLIndLe_of_lIndLe {n : ℕ} {L : Type} [TopologicalSpace L] (h : LIndLe n L X) :
    TrLIndLe n L X := by
  obtain ⟨R, hR, h0, h⟩ := h
  refine ⟨fun β S ↦ ∃ k : ℕ, β = k ∧ R k S, ⟨n + 1, by push_cast; rw [Nat.cast_add_one_comm], hR⟩,
    ?_, ?_⟩
  · rintro S ⟨k, hk, hS⟩
    obtain rfl : k = 0 := by exact_mod_cast hk.symm
    exact h0 S hS
  · rintro _ S hβ ⟨k, rfl, hS⟩ F hF f hf
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by
      have : 0 < k := by exact_mod_cast hβ
      omega⟩
    obtain ⟨U, h1, h2, h3, h4⟩ := h j S hS F hF f hf
    exact ⟨U, h1, h2, h3, j, by exact_mod_cast Nat.lt_succ_self j, j, rfl, h4⟩

/-! ### The upper bound for spaces with attached blocks -/

theorem lIndLe_plank {A B : Type} [TopologicalSpace A] [CompactSpace A] [MetrizableSpace A]
    [TopologicalSpace B] [CompactSpace B] [MetrizableSpace B] {m : ℕ} {K : Set (Finset (Fin m))}
    (hK : IsSimplicialComplex m K) (hKc : Cocycle.EdgeConnected K) (hA : SmallInductiveDimLe 2 A)
    (hB : SmallInductiveDimLe 2 B)
    (hAB : IsAbsExtensor A (GeomRealization K) ∨ IsAbsExtensor B (GeomRealization K)) :
    LIndLe 1 (GeomRealization K) (Plank A B) := by
  classical
  refine ⟨fun k S ↦ (k = 0 ∧ S = ∅) ∨ (k = 1 ∧ IsClosed S ∧ IsAbsExtensor S (GeomRealization K)) ∨
    (k = 2 ∧ S = univ), Or.inr (Or.inr ⟨rfl, rfl⟩), ?_, ?_⟩
  · rintro S (h | h | h)
    · exact h.2
    · exact absurd h.1 (by norm_num)
    · exact absurd h.1 (by norm_num)
  rintro k S (⟨h, -⟩ | ⟨h, hS, hd⟩ | ⟨h, rfl⟩) F hF f hf
  · exact absurd h (by omega)
  · obtain rfl : k = 0 := by omega
    obtain ⟨g, hg, hgf⟩ := hd (Subtype.val ⁻¹' F) (hF.preimage continuous_subtypeVal)
      (fun x ↦ f ⟨x.val.val, x.val.property, x.property⟩)
      (hf.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
    exact ⟨univ, isOpen_univ, subset_univ _, ⟨fun x ↦ g ⟨x.val, x.property.1⟩,
      hg.comp (continuous_subtypeVal.subtype_mk _),
      fun x hx _ ↦ hgf ⟨⟨x, hx.1⟩, hx.2⟩⟩, Or.inl ⟨rfl, sdiff_univ _⟩⟩
  · obtain rfl : k = 1 := by omega
    let f' : Plank A B → GeomRealization K := fun x ↦
      if hx : x ∈ univ ∩ F then f ⟨x, hx⟩ else vert hK ⟨0, hK.1⟩
    have hf' : ∀ x (hx : x ∈ univ ∩ F), f' x = f ⟨x, hx⟩ := fun x hx ↦ dite_eq_left hx
    have hfc : ContinuousOn f' F := by
      rw [continuousOn_iff_continuous_domRestrict]
      have : Continuous fun x : F ↦ f ⟨x.val, mem_univ _, x.property⟩ :=
        hf.comp (continuous_subtypeVal.subtype_mk _)
      convert this using 1
      exact funext fun x ↦ hf' _ ⟨mem_univ _, x.property⟩
    obtain ⟨U, g, hU, hFU, hg, hgf, hd⟩ := exists_challenge_extension hK hKc hA hB hAB hF hfc
    refine ⟨U, hU, inter_subset_right.trans hFU, ⟨fun x ↦ g x.val, ?_, fun x hx _ ↦
      (hgf hx.2).trans (hf' x hx)⟩, Or.inr (Or.inl ⟨rfl, isClosed_univ.sdiff hU, ?_⟩)⟩
    · exact hg.comp_continuous continuous_subtypeVal fun x ↦ x.property.2
    · rw [← compl_eq_univ_sdiff]
      exact hd

/-! ### Classes of dimension at most one -/

/-- Every system of closed sets, for every complex of the class, has a system of open
neighbourhoods which covers `S`. -/
def Covers (K : ∀ i, Set (Finset (Fin (m i)))) (S : Set X) : Prop :=
  ∀ (i : ι) (F : Fin (m i) → Set X), (∀ j, IsClosed (F j)) →
    (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ F j) = ∅) →
    ∃ U : Fin (m i) → Set X, (∀ j, IsOpen (U j) ∧ S ∩ F j ⊆ U j) ∧
      (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ U j) = ∅) ∧ S \ ⋃ j, U j = ∅

theorem covers_empty (hK : ∀ i, IsSimplicialComplex (m i) (K i)) :
    Covers K (∅ : Set X) := by
  intro i F _ _
  refine ⟨fun _ ↦ ∅, fun j ↦ ⟨isOpen_empty, (empty_inter _).subset⟩, fun s hs ↦ ?_, empty_sdiff _⟩
  obtain ⟨j, hj⟩ : s.Nonempty := Finset.ne_empty_iff_nonempty.1 fun h ↦ hs
    (h ▸ (hK i).2.2 {⟨0, (hK i).1⟩} ((hK i).2.1 _) _ (Finset.empty_subset _))
  exact eq_empty_of_forall_notMem fun x hx ↦ (mem_iInter₂.1 hx j hj).1

theorem step_of_classKIndLe (h : ClassKIndLe 1 m K X) (i : ι) (F : Fin (m i) → Set X)
    (hF : ∀ j, IsClosed (F j))
    (hFK : ∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, univ ∩ F j) = ∅) :
    ∃ U : Fin (m i) → Set X, (∀ j, IsOpen (U j) ∧ univ ∩ F j ⊆ U j) ∧
      (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, univ ∩ U j) = ∅) ∧
      Covers K (univ \ ⋃ j, U j) := by
  obtain ⟨R, hR, h0, h⟩ := h
  obtain ⟨U, hU, hUK, hd⟩ := h 1 univ hR i F hF hFK
  refine ⟨U, hU, hUK, fun i F hF hFK ↦ ?_⟩
  obtain ⟨U', hU', hUK', hd'⟩ := h 0 _ hd i F hF hFK
  exact ⟨U', hU', hUK', h0 _ hd'⟩

theorem step_of_classTrKIndLe (hK : ∀ i, IsSimplicialComplex (m i) (K i))
    (h : ClassTrKIndLe 1 m K X) (i : ι) (F : Fin (m i) → Set X) (hF : ∀ j, IsClosed (F j))
    (hFK : ∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, univ ∩ F j) = ∅) :
    ∃ U : Fin (m i) → Set X, (∀ j, IsOpen (U j) ∧ univ ∩ F j ⊆ U j) ∧
      (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, univ ∩ U j) = ∅) ∧
      Covers K (univ \ ⋃ j, U j) := by
  obtain ⟨R, hR, h0, h⟩ := h
  obtain ⟨U, hU, hUK, γ, hγ, hd⟩ := h _ univ (zero_lt_one.trans_le le_self_add) hR i F hF hFK
  refine ⟨U, hU, hUK, ?_⟩
  rcases eq_or_ne γ 0 with rfl | hγ0
  · rw [h0 _ hd]
    exact covers_empty hK
  have hγ1 : γ ≤ 1 := by
    rw [one_add_one_eq_two, ← one_add_one_eq_two, ← Order.succ_eq_add_one] at hγ
    exact Order.lt_succ_iff.1 hγ
  intro i F hF hFK
  obtain ⟨U', hU', hUK', δ, hδ, hd'⟩ := h γ _ (pos_iff_ne_zero.2 hγ0) hd i F hF hFK
  obtain rfl : δ = 0 := Order.lt_one_iff.1 (hδ.trans_le hγ1)
  exact ⟨U', hU', hUK', h0 _ hd'⟩

omit [TopologicalSpace X] in
theorem system_iff_mem {m : ℕ} {K : Set (Finset (Fin m))} (hK : IsSimplicialComplex m K)
    {S : Set X} {F : Fin m → Set X} : (∀ s ∉ K, ⋂ i ∈ s, S ∩ F i = ∅) ↔
      ∀ s : Finset (Fin m), ∀ x ∈ S, (∀ i ∈ s, x ∈ F i) → s ∈ K := by
  constructor
  · intro h s x hx hxs
    by_contra hs
    exact (h s hs).subset (mem_iInter₂.2 fun i hi ↦ ⟨hx, hxs i hi⟩)
  · intro h s hs
    obtain ⟨j, hj⟩ : s.Nonempty := Finset.ne_empty_iff_nonempty.1 fun h ↦ hs
      (h ▸ hK.2.2 {⟨0, hK.1⟩} (hK.2.1 _) _ (Finset.empty_subset _))
    exact eq_empty_of_forall_notMem fun x hx ↦ hs (h s x (mem_iInter₂.1 hx j hj).1
      fun i hi ↦ (mem_iInter₂.1 hx i hi).2)

theorem isAbsExtensor_of_covers [CompactSpace X] [T2Space X]
    (hK : ∀ i, IsSimplicialComplex (m i) (K i)) {S : Set X} (hS : IsClosed S) (h : Covers K S)
    (i : ι) : IsAbsExtensor S (GeomRealization (K i)) := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  refine isAbsExtensor_of_systems (hK i) fun F hF hFK ↦ ?_
  have hm : ∀ j (x : S), x.val ∈ Subtype.val '' F j ↔ x ∈ F j := fun j x ↦
    Subtype.val_injective.mem_set_image
  obtain ⟨U, hU, hUK, hd⟩ := h i (fun j ↦ Subtype.val '' F j)
    (fun j ↦ hS.isClosedEmbedding_subtypeVal.isClosedMap _ (hF j))
    ((system_iff_mem (hK i)).2 fun s x hx hxs ↦
      hFK s ⟨x, hx⟩ fun j hj ↦ (hm j ⟨x, hx⟩).1 (hxs j hj))
  refine ⟨fun j ↦ Subtype.val ⁻¹' U j, fun j ↦ ⟨(hU j).1.preimage continuous_subtypeVal,
    fun x hx ↦ (hU j).2 ⟨x.property, mem_image_of_mem _ hx⟩⟩,
    fun s x hx ↦ (system_iff_mem (hK i)).1 hUK s x x.property hx, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (sdiff_eq_empty.1 hd x.property)
  exact mem_iUnion.2 ⟨j, hj⟩

end TopologyByExample.OpenProblems.Resolved.Polyhedron
