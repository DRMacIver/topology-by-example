/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectDiagonal
public import TopologyByExample.Theorems.StrategicLindelof
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Hereditary Lindelöfness from a Menger strategy and a separating family

For a countably complete filter, the Menger strategy gives a refinement
with finite selections. At each point these selections control open
neighbourhoods by finite intersections of separating closed sets. Only
countably many such tests have to be made simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.GDeltaSpace

open Set Filter Topology CoverGames Cardinal TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem finite_test {B : Set (Set X)} (hc : ∀ b ∈ B, IsClosed b)
    (he : ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b)
    {P : Set X → Prop} (hp : ∀ ⦃A A'⦄, A ⊆ A' → P A → P A')
    (hm : ∀ U, Legal .point U → ∃ V ⊆ U, V.Finite ∧ P (⋃₀ V))
    {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset B, x ∈ ⋂ b ∈ F, (b : Set X) ∧
      P (U ∪ (⋂ b ∈ F, (b : Set X))ᶜ) := by
  classical
  let C := insert U {W : Set X | ∃ b : B, x ∈ b.val ∧ W = b.valᶜ}
  have hl : Legal .point C := by
    refine ⟨⟨U, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ (rfl | ⟨b, -, rfl⟩)
      · exact ho
      exact (hc _ b.property).isOpen_compl
    rintro _ ⟨y, rfl⟩
    by_cases hy : y ∈ U
    · exact ⟨U, mem_insert _ _, singleton_subset_iff.mpr hy⟩
    obtain ⟨b, hb, hxb, hyb⟩ := he x y (fun h ↦ hy (h ▸ hx))
    exact ⟨_, Or.inr ⟨⟨b, hb⟩, hxb, rfl⟩, singleton_subset_iff.mpr hyb⟩
  obtain ⟨V, hs, hf, hv⟩ := hm _ hl
  let T := V \ {U}
  have ht (w : T) : ∃ b : B, x ∈ b.val ∧ w.val = b.valᶜ :=
    (mem_insert_iff.mp (hs w.property.1)).resolve_left w.property.2
  choose b hb heq using ht
  have : Finite T := hf.sdiff.to_subtype
  let F := (finite_range b).toFinset
  refine ⟨F, mem_iInter₂.mpr ?_, hp ?_ hv⟩
  · intro i hi
    obtain ⟨w, rfl⟩ := (finite_range b).mem_toFinset.mp hi
    exact hb w
  intro y hy
  obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp hy
  by_cases he : W = U
  · exact Or.inl (he ▸ hyw)
  let w : T := ⟨W, hw, he⟩
  have hny : y ∈ (b w).valᶜ := (heq w) ▸ (show y ∈ w.val from hyw)
  exact Or.inr fun h ↦ hny (mem_iInter₂.mp h _ ((finite_range b).mem_toFinset.mpr
    (mem_range_self w)))

/-- A countable closed family separating ordered pairs gives hereditary Lindelöfness
in a strategically Menger space. -/
theorem hereditary_of_separating (h : Wins .point .fin .history X)
    {B : Set (Set X)} (hb : B.Countable) (hc : ∀ b ∈ B, IsClosed b)
    (he : ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b) :
    HereditarilyLindelofSpace X := by
  classical
  have : Countable B := hb.to_subtype
  let N (F : Finset B) := ⋂ b ∈ F, (b : Set X)
  constructor
  intro S _ l hl hci hs
  obtain ⟨m, hm, hn, hi, hf⟩ := h.refine_open_covers l
  let bad := {F : Finset B | (N F)ᶜ ∈ m}
  have hmem : (⋂ F ∈ bad, (N F)ᶜ) ∈ m :=
    (countable_bInter_mem (to_countable bad)).mpr fun _ hF ↦ hF
  obtain ⟨x, hxs, hx⟩ := Filter.nonempty_of_mem
    (inter_mem (hm (le_principal_iff.mp hs)) hmem)
  refine ⟨x, hxs, clusterPt_iff_nonempty.mpr ?_⟩
  intro U hu V hv
  obtain ⟨W, hsub, ho, hxw⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hxF, hmF⟩ :=
    finite_test hc he (P := fun A ↦ A ∈ m) (fun _ _ h ha ↦ mem_of_superset ha h) hf ho hxw
  by_contra hd
  refine mem_iInter₂.mp hx F (show (N F)ᶜ ∈ m from ?_) hxF
  refine mem_of_superset (inter_mem hmF (hm hv)) ?_
  exact fun y hy ↦ hy.1.resolve_left fun hyw ↦ hd ⟨y, hsub hyw, hy.2⟩

/-- A strategically Menger space with a Gδ diagonal is hereditarily Lindelöf. -/
theorem hereditary_of_strategic [h : Wins .point .fin .history X] (hd : IsGδ (diagonal X)) :
    HereditarilyLindelofSpace X := by
  have : LindelofSpace X := menger_lindelof h.selection
  obtain ⟨_, hb, hc, he⟩ := closed_separating hd
  exact hereditary_of_separating h hb hc he

open PointTree

private def decode (B : Set (Set X)) (T : Set (List (Finset B) × Finset B)) : Set X :=
  {x | ∃ H : Set (List (Finset B)), [] ∈ H ∧
    ∀ s ∈ H, ∃ F, (s, F) ∈ T ∧ (∀ b ∈ F, x ∈ (b : Set X)) ∧ F :: s ∈ H}

private theorem code_open (h : Wins .point .fin .history X) {B : Set (Set X)}
    (hc : ∀ b ∈ B, IsClosed b)
    (he : ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b)
    {U : Set X} (ho : IsOpen U) : U ∈ range (decode B) := by
  classical
  obtain ⟨g, hg, hw⟩ := force_point h
  let P (p : Node X) (A : Set X) := ∃ C, Legal .point C ∧ ⋃₀ g p C ⊆ A
  let D (F : Finset B) := U ∪ (⋂ b ∈ F, (b : Set X))ᶜ
  have hmove (p : Node X) (F : Finset B) (ht : P p (D F)) :
      ∃ C, Legal .point C ∧ ⋃₀ g p C ⊆ D F := ht
  choose! move hm hs using hmove
  let hist : List (Finset B) → Node X :=
    List.foldr (fun F p ↦ extend p (move p F)) root
  have hext (F s) : hist (F :: s) = extend (hist s) (move (hist s) F) := rfl
  let T := {e : List (Finset B) × Finset B | P (hist e.1) (D e.2)}
  refine ⟨T, Set.ext fun x ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨H, h0, ht⟩
    obtain ⟨_, ⟨s, hs', rfl⟩, -, hwin⟩ := hw x (hist '' H) ⟨[], h0, rfl⟩
    obtain ⟨F, hF, hx, hnext⟩ := ht s hs'
    obtain ⟨A, ha, hxa⟩ := hwin _ (hm _ F hF) ⟨F :: s, hnext, hext F s⟩
    exact (hs _ F hF (mem_sUnion.mpr ⟨A, ha, hxa⟩)).resolve_right
      (fun hn ↦ hn (mem_iInter₂.mpr hx))
  · intro hx
    refine ⟨{s | Valid (hist s)}, ?_, ?_⟩
    · exact fun _ hi ↦ (Nat.not_lt_zero _ hi).elim
    intro s hv
    have hmono : ∀ ⦃A A'⦄, A ⊆ A' → P (hist s) A → P (hist s) A' := by
      rintro _ _ h ⟨C, hl, hsub⟩
      exact ⟨C, hl, hsub.trans h⟩
    obtain ⟨F, hF, hp⟩ := finite_test hc he hmono (fun C hl ↦
      ⟨g (hist s) C, (hg _ hv C hl).1, (hg _ hv C hl).2, C, hl, Subset.rfl⟩) ho hx
    refine ⟨F, hp, mem_iInter₂.mp hF, ?_⟩
    change Valid (hist (F :: s))
    rw [hext]
    intro i _
    change Legal .point (if i < (hist s).1 then (hist s).2 i else move (hist s) F)
    split
    · exact hv i ‹_›
    exact hm _ _ hp

/-- Each open set is encoded by a tree on a countable alphabet. -/
theorem opens_of_strategic [h : Wins .point .fin .history X] (hd : IsGδ (diagonal X)) :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  have : LindelofSpace X := menger_lindelof h.selection
  obtain ⟨B, hb, hc, he⟩ := closed_separating hd
  have : Countable B := hb.to_subtype
  refine (mk_le_mk_of_subset (t := range (decode B)) fun _ hu ↦ code_open h hc he hu).trans ?_
  refine (mk_range_le).trans ?_
  rw [mk_set]
  exact power_le_power_left (by norm_num) mk_le_aleph0

/-- The topology itself is a basis of size at most the continuum. -/
theorem weight_of_strategic [Wins .point .fin .history X] (hd : IsGδ (diagonal X)) :
    WeightAtMostContinuum X :=
  ⟨⟨_, isTopologicalBasis_opens, opens_of_strategic hd⟩⟩

end TopologyByExample.GDeltaSpace
