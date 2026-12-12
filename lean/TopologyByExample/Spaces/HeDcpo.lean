/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeCompact

/-!
# A locally compact, non-sober Scott dcpo

We use a variant of Zhengmao He's construction in *A locally compact dcpo
is not Scott sober*. The rational height coordinate gives the relevant dense
opens and the witnesses against compactness.


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.HeDcpo

open He


instance : Nonempty HeDcpo :=
  ⟨(maximal_point 0 (Classical.arbitrary Rank)).choose⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem refine_nhds {x : HeDcpo} {U : Set HeDcpo} (hu : U ∈ 𝓝 x) :
    ∃ s F, x ∈ W s F ∧ W s F ⊆ U := by
  obtain ⟨V,hv,ho,hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨s,F,hw,hk⟩ := basis ho hx
  exact ⟨s,F,hw,(W_subset_K _ _).trans (hk.trans hv)⟩

private theorem beyond (F : ℕ → Finset HeDcpo) (x : HeDcpo) :
    ∃ a : Rank, x.rk < a ∧ ∀ n, ∀ y ∈ F n, y.rk < a := by
  classical
  let D := fun n ↦ (insert x (F n)).image rk
  have hD (n) : (D n).Nonempty := ⟨_,Finset.mem_image_of_mem _ (Finset.mem_insert_self x _)⟩
  obtain ⟨a,ha⟩ := later fun n ↦ (D n).max' (hD n)
  have he (n) (y) (hy : y ∈ insert x (F n)) : y.rk < a :=
    (Finset.le_max' _ _ (Finset.mem_image_of_mem _ hy)).trans_lt (ha n)
  exact ⟨a,he 0 x (by simp),fun n y hy ↦ he n y (Finset.mem_insert_of_mem hy)⟩

instance : PreirreducibleSpace HeDcpo where
  isPreirreducible_univ := by
    classical
    rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
    obtain ⟨s,F,_,hF⟩ := refine_nhds (hu.mem_nhds hx)
    obtain ⟨t,G,_,hG⟩ := refine_nhds (hv.mem_nhds hy)
    obtain ⟨a,_,ha⟩ := beyond (fun _ ↦ F ∪ G) x
    obtain ⟨r,hr⟩ := exists_gt (max s t)
    obtain ⟨z,hz⟩ := maximal_point r a
    have he (w) (hw : w ∈ F ∪ G) (h : z ≤ w) : False := by
      obtain rfl := ((hz.cone w).mp h).resolve_right (by simp)
      exact (ha 0 z hw).ne hz.rank
    exact ⟨z,trivial,hF ⟨(le_max_left _ _).trans_lt (hr.trans_eq hz.height.symm),fun w hw ↦ he w
      (Finset.mem_union_left _ hw)⟩,hG ⟨(le_max_right _ _).trans_lt (hr.trans_eq hz.height.symm),
      fun w hw ↦ he w (Finset.mem_union_right _ hw)⟩⟩

/-- No point can lie above every point. -/
theorem not_soberSpace : ¬SoberSpace HeDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set HeDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨t,ht⟩ := exists_gt x.ht
  obtain ⟨y,hy⟩ := maximal_point t x.rk
  have hle : y ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact (ht.trans_eq hy.height.symm).not_ge (ht_mono hle)

/-- Countably many basic neighbourhoods cannot exclude all maximal points of high rank. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology HeDcpo := by
  intro h
  let x := Classical.arbitrary HeDcpo
  obtain ⟨V,hV⟩ := (𝓝 x).exists_antitone_basis
  choose s F hw hs using fun n ↦ refine_nhds (hV.mem n)
  obtain ⟨a,hx,ha⟩ := beyond F x
  obtain ⟨y,hy⟩ := maximal_point x.ht a
  have hxy : ¬x ≤ y := fun he ↦ hx.not_ge (hy.rank.symm.le.trans (rk_anti he))
  obtain ⟨n,_,hn⟩ := hV.toHasBasis.mem_iff.mp ((open_not_le y).mem_nhds hxy)
  apply (show ¬y ≤ y from hn (hs n ?_)) le_rfl
  refine ⟨(hw n).1.trans_eq hy.height.symm,fun w hw h ↦ ?_⟩
  obtain rfl := ((hy.cone w).mp h).resolve_right (by simp)
  exact (ha n y hw).ne hy.rank

/-- Upper rays give a countable family of dense opens with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace HeDcpo := by
  intro h
  have hd (n : ℕ) : Dense {x : HeDcpo | (n : ℚ) < x.ht} := by
    obtain ⟨t,ht⟩ := exists_gt (n : ℚ)
    obtain ⟨x,hx⟩ := maximal_point t (Classical.arbitrary Rank)
    exact (open_height n).dense ⟨x,ht.trans_eq hx.height.symm⟩
  obtain ⟨x,hx⟩ := (dense_iInter_of_isOpen (fun n : ℕ ↦ open_height n) hd).nonempty
  obtain ⟨n,hn⟩ := exists_nat_gt x.ht
  exact hn.not_ge (show (n : ℚ) < x.ht from mem_iInter.mp hx n).le


private theorem lower_bound {E : Set HeDcpo} (he : E.Nonempty)
    (hl : ∀ x ∈ E, ∃ y ∈ E, y.ht < x.ht) : ¬IsCompact E := by
  intro h
  let V := fun y : E ↦ {z : HeDcpo | y.val.ht < z.ht}
  have : Nonempty E := he.to_subtype
  have hc : E ⊆ ⋃ y, V y := by
    intro x hx
    obtain ⟨y,hy,hy'⟩ := hl x hx
    exact mem_iUnion.mpr ⟨⟨y,hy⟩,hy'⟩
  have hd : Directed (· ⊆ ·) V := by
    intro y z
    rcases le_total y.val.ht z.val.ht with h|h
    · exact ⟨y,subset_rfl,fun _ he ↦ h.trans_lt he⟩
    exact ⟨z,fun _ he ↦ h.trans_lt he,subset_rfl⟩
  obtain ⟨y,hy⟩ := h.elim_directed_cover V (fun y ↦ open_height _) hc hd
  exact (lt_irrefl y.val.ht) (hy y.property)

/-- The height coordinate has no minimum. -/
theorem not_compactSpace : ¬CompactSpace HeDcpo := by
  intro h
  apply lower_bound univ_nonempty _ (isCompact_univ (X := HeDcpo))
  intro x _
  obtain ⟨t,ht⟩ := exists_lt x.ht
  obtain ⟨y,hy⟩ := maximal_point t x.rk
  exact ⟨y,trivial,hy.height.trans_lt ht⟩

/-- The positive-height maximal points of one fixed rank can be realized as the
intersection of two compact saturated sets. -/
theorem not_coherentSpace : ¬CoherentSpace HeDcpo := by
  intro h
  let a := Classical.arbitrary Rank
  let E := {x | ∃ s : ℚ, 0 < s ∧ Label s a ∅ x}
  have he : E.Nonempty := by
    obtain ⟨x,hx⟩ := maximal_point 1 a
    exact ⟨x,1,zero_lt_one,hx⟩
  have hl (x) (hx : x ∈ E) : ∃ y ∈ E, y.ht < x.ht := by
    obtain ⟨s,hs,hx⟩ := hx
    obtain ⟨t,ht,ht'⟩ := exists_between hs
    obtain ⟨y,hy⟩ := maximal_point t a
    exact ⟨y,⟨t,ht,hy⟩,hy.height.trans_lt (ht'.trans_eq hx.height.symm)⟩
  obtain ⟨b,hb⟩ := later fun _ ↦ a
  have hex (t : ℚ) (ht : t ≤ 0) : ∃ x, Label t b E x := by
    let g : Data := fun i ↦ Γ a i.2.1 i.2.2
    have hg : Allowed t g := fun i ↦
      (marker_le _ i).trans (by have := margin t i; omega)
    have ha : Admits t g E := by
      constructor
      · rintro x y hxy ⟨s,hs,hx⟩
        obtain rfl := ((hx.cone y).mp hxy).resolve_right (by simp)
        exact ⟨s,hs,hx⟩
      · rintro x ⟨s,hs,hx⟩
        exact ht.trans_lt (hs.trans_eq hx.height.symm)
      · rintro x ⟨s,hs,hx⟩ i _
        rw [hx.rank]
    obtain ⟨x,hx,_⟩ := label_exists hg ha b (by
      rintro x ⟨s,_,hx⟩
      exact hx.rank.trans_lt (hb 0))
    exact ⟨x,hx⟩
  obtain ⟨x,hx⟩ := hex 0 le_rfl
  obtain ⟨y,hy⟩ := hex (-1) (by decide)
  have hxy : x ≠ y := by
    intro e
    exact (by decide : (0 : ℚ) ≠ -1) (hx.height.symm.trans ((congrArg ht e).trans hy.height))
  have hs : saturation {x} ∩ saturation {y} = E := by
    ext z
    simp only [mem_inter_iff,mem_saturation_iff,mem_singleton_iff,exists_eq_left,
      spec_iff,hx.cone,hy.cone]
    grind
  apply lower_bound he hl
  rw [← hs]
  exact CoherentSpace.isCompact_inter _ _ (IsCompact.saturation isCompact_singleton)
    (isSaturated_saturation _) (IsCompact.saturation isCompact_singleton)
    (isSaturated_saturation _)

end TopologyByExample.HeDcpo
