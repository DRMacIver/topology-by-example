/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Rays
import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Separation
import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5

/-!
# Complete normality after attaching rays

For separated sets, project the positive-height part of one and the boundary
over the other into the original compactification. These projections are
separated there. After separation, cutting off the heights near zero controls
accumulation on the spine.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider.Rays

variable {X Y Γ : Type} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y}
  [T2Space Y] [CompactSpace Y] [CompletelyNormalSpace Y] (D : Rays i Γ) {H J : Set D.K}

local notation "T" => Set.Ioc (0 : ℝ) 1

private theorem expand {Z : Type} [TopologicalSpace Z] [CompletelyNormalSpace Z]
    {A B : Set Z} (h : Disjoint (closure A) B) (h' : Disjoint A (closure B)) :
    ∃ V, IsOpen V ∧ A ⊆ V ∧ Disjoint (closure V) B := by
  obtain ⟨V, W, hv, hw, ha, hb, hd⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h h')
  refine ⟨V, hv, ha, disjoint_left.2 fun x hx hxb ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx W hw (hb hxb)
  exact disjoint_left.1 hd hy' hy

omit [CompactSpace Y] in
private theorem projection (hd : Disjoint (closure H) J) :
    ∃ V : Set Y, IsOpen V ∧ (∀ u, D.old u ∈ H → i u.1 ∈ V) ∧
      ∀ y ∈ closure V, y ∉ range i → D.spine (D.j y) ∉ J := by
  let A := i '' (Prod.fst '' (D.old ⁻¹' H))
  let B := {y | y ∉ range i ∧ D.spine (D.j y) ∈ J}
  have hA : closure A ⊆ Prod.fst '' (D.F ⁻¹' closure H) := by
    refine closure_minimal ?_ (isClosedMap_fst_of_compactSpace _
      (isClosed_closure.preimage D.F_cont))
    rintro _ ⟨_, ⟨u, hu, rfl⟩, rfl⟩
    exact ⟨(i u.1, inc u.2), subset_closure (show D.old u ∈ H from hu), rfl⟩
  have h₁ : Disjoint (closure A) B := by
    refine disjoint_left.2 fun y hy hb ↦ ?_
    obtain ⟨⟨z, t⟩, hz, rfl⟩ := hA hy
    exact disjoint_left.1 hd hz ((D.edge hb.1 t).symm ▸ hb.2)
  have h₂ : Disjoint A (closure B) := by
    refine disjoint_left.2 fun y hy hb ↦ ?_
    exact closure_minimal (show B ⊆ (range i)ᶜ from fun _ h ↦ h.1)
      D.emb.isOpen_range.isClosed_compl hb (image_subset_range _ _ hy)
  obtain ⟨V, ho, hs, hv⟩ := expand h₁ h₂
  exact ⟨V, ho, fun u hu ↦ hs ⟨_, ⟨u, hu, rfl⟩, rfl⟩, fun _ hy hn hj ↦
    disjoint_left.1 hv hy ⟨hn, hj⟩⟩

variable [PerfectlyNormalSpace X]

private theorem old_cover (hd : Disjoint (closure H) J) (hd' : Disjoint H (closure J)) :
    ∃ W : ℕ → Set D.K, (∀ n, IsOpen (W n)) ∧ (∀ n, Disjoint (closure (W n)) J) ∧
      ∀ u, D.old u ∈ H → D.old u ∈ ⋃ n, W n := by
  have : PerfectlyNormalSpace (X × T) := perfectlyNormalSpace_prod_Ioc
  obtain ⟨U, hu, hs, hcl⟩ := expand (A := D.old ⁻¹' H) (B := D.old ⁻¹' J)
    (by rw [← D.old_embedding.isOpenMap.preimage_closure_eq_closure_preimage
          D.old_embedding.continuous]; exact hd.preimage _)
    (by rw [← D.old_embedding.isOpenMap.preimage_closure_eq_closure_preimage
          D.old_embedding.continuous]; exact hd'.preimage _)
  obtain ⟨V, hv, hi, hV⟩ := D.projection hd
  let r := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  let W := fun n ↦ {u : X × T | u ∈ U ∧ i u.1 ∈ V ∧ r n < u.2.val}
  refine ⟨fun n ↦ D.old '' W n, fun n ↦ D.old_embedding.isOpenMap _
    (hu.inter ((hv.preimage (D.emb.continuous.comp continuous_fst)).inter
      (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)))),
    fun n ↦ disjoint_left.2 ?_, fun u h ↦ ?_⟩
  · intro z hz hj
    rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
    · have hh : u ∈ closure (W n) := by
        rw [← preimage_image_eq (W n) D.old_embedding.injective,
          ← D.old_embedding.isOpenMap.preimage_closure_eq_closure_preimage
            D.old_embedding.continuous]
        exact hz
      exact disjoint_left.1 hcl (closure_mono (show W n ⊆ U from fun _ h ↦ h.1) hh) hj
    · let C := closure V ×ˢ {t : unitInterval | r n ≤ (t : ℝ)}
      have hc : IsCompact C :=
        (isClosed_closure.prod (isClosed_le continuous_const continuous_subtypeVal)).isCompact
      have hsub : D.old '' W n ⊆ D.F '' C := by
        rintro _ ⟨u, hu', rfl⟩
        exact ⟨(i u.1, inc u.2), ⟨subset_closure hu'.2.1, hu'.2.2.le⟩, rfl⟩
      obtain ⟨⟨y, t⟩, ⟨hy, ht⟩, he⟩ :=
        closure_minimal hsub (hc.image D.F_cont).isClosed hz
      have hn : y ∉ range i := by
        rintro ⟨x, rfl⟩
        have hr : 0 < r n := by unfold r; positivity
        exact D.old_ne (x, ⟨t.val, hr.trans_le ht, t.property.2⟩) s he
      rw [D.edge hn] at he
      exact hV y hy hn (he.symm ▸ hj)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt u.2.property.1
    exact mem_iUnion.2 ⟨n, u, ⟨hs h, hi u h, hn⟩, rfl⟩

private theorem cover (hd : Disjoint (closure H) J) (hd' : Disjoint H (closure J)) :
    ∃ W : ℕ → Set D.K, (∀ n, IsOpen (W n)) ∧ H ⊆ ⋃ n, W n ∧
      ∀ n, Disjoint (closure (W n)) J := by
  obtain ⟨V, hv, hdv, ht⟩ := D.old_cover hd hd'
  have hl : IsLindelof (D.spine '' (D.spine ⁻¹' H)) :=
    (HereditarilyLindelofSpace.isLindelof _).image D.spine_cont
  obtain ⟨W, hw, hdw, hc⟩ := Space.lindelof_cover hl (hd'.mono_left (image_preimage_subset _ _))
  refine ⟨fun n ↦ V n ∪ W n, fun n ↦ (hv n).union (hw n), ?_, fun n ↦ ?_⟩
  · intro z hz
    rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (ht u hz)
      exact mem_iUnion.2 ⟨n, Or.inl hn⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hc ⟨s, hz, rfl⟩)
      exact mem_iUnion.2 ⟨n, Or.inr hn⟩
  · rw [closure_union]
    exact disjoint_union_left.2 ⟨hdv n, hdw n⟩

/-- A perfectly normal open part and a completely normal compactification suffice. -/
theorem completelyNormal : CompletelyNormalSpace D.K where
  completely_normal H J hd hd' := by
    obtain ⟨V, hv, hs, hdv⟩ := D.cover hd hd'
    obtain ⟨W, hw, ht, hdw⟩ := D.cover hd'.symm hd.symm
    exact separatedNhds_iff_disjoint.1
      (MrowkaQSetConstruction.separated_of_countable_open_covers hv hw hs ht hdv hdw)

end TopologyByExample.GruenhageKoszmider.Rays
