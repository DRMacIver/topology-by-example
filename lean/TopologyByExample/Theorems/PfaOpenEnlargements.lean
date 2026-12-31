/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Dichotomy
import all TopologyByExample.Theorems.PfaCompactness.Dichotomy
import all TopologyByExample.Theorems.CompactSequentiality
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Open enlargements on countably compact subspaces under PFA

In a compact space of countable tightness, take a countably compact
subspace and cover it by open sets. Enlarge each open set to contain the
closure of its trace on the subspace. Under PFA finitely many of these
enlargements suffice. We use Dow–Juhász selection with the countably
compact samples and the small hull construction from PfaCompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

universe u

namespace TopologyByExample.CompactHausdorff

variable {X : Type u} [TopologicalSpace X] {H K : Set X}

private theorem small_witness (ha : IsCountablyCompact H) (V : H → Set X)
    (hbad : ∀ t : Finset H, ∃ z : H, ∀ y ∈ t, z.val ∉ V y) :
    ∃ B : Set H, Small.{0} B ∧ IsCountablyCompact B ∧
      ∀ t : Finset B, ∃ z : B, ∀ y ∈ t, z.val.val ∉ V y.val := by
  classical
  choose w hw using hbad
  let a := w ∅
  have hcc := isCountablyCompact_iff_countablyCompactSpace.mp ha
  choose c _ hc using fun s : ℕ → H ↦ hcc.isCountablyCompact_univ.seq_clusterPt s
    (Eventually.of_forall fun _ ↦ mem_univ _)
  let F (s : ℕ → H) := insert (c s) (w '' {t : Finset H | ↑t ⊆ range s})
  have hF (s) : #(F s) ≤ 𝔠 := by
    refine (le_aleph0_iff_set_countable.mpr ?_).trans aleph0_le_continuum
    have h : {t : Finset H | ↑t ⊆ range s}.Countable := by
      refine ((countable_ofPred_finite_subset (countable_range s)).preimage
        (show Function.Injective ((↑) : Finset H → Set H) from Finset.coe_injective)).mono ?_
      exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
    exact (h.image w).insert _
  obtain ⟨B, haB, hsize, hclosed⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 F hF a
  have hs : Small.{0} B := by
    have hle : #B ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa [← Cardinal.two_power_aleph0] using hsize
    obtain ⟨f, hf⟩ := (Cardinal.le_def B (ULift.{u, 0} (ℕ → Bool))).mp hle
    exact small_of_injective hf
  refine ⟨B, hs, ?_, fun t ↦ ?_⟩
  · refine isCountablyCompact_iff_forall_seq_clusterPt.mpr fun s hs ↦ ?_
    exact ⟨c s, hclosed s hs (mem_insert _ _), hc s⟩
  let T : Finset H := t.image Subtype.val
  obtain ⟨s, h⟩ := (T.countable_toSet.insert a).exists_eq_range (insert_nonempty _ _)
  have hr : range s ⊆ B := by
    rw [← h]
    refine insert_subset haB ?_
    intro y hy
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp (show y ∈ T from hy)
    exact z.property
  have hmem : w T ∈ B := by
    refine hclosed s (fun n ↦ hr (mem_range_self n)) (mem_insert_of_mem _
      (mem_image_of_mem w ?_))
    rw [← h]
    exact subset_insert _ _
  exact ⟨⟨w T, hmem⟩, fun y hy ↦ hw T y.val (Finset.mem_image_of_mem _ hy)⟩

private theorem centered_tests {Y : Type} (e : Y → X) (V : Y → Set X)
    (hbad : ∀ t : Finset Y, ∃ z : Y, ∀ y ∈ t, e z ∉ V y) :
    ∃ F, Maximal (CenteredOn e) F ∧ ∀ y, e ⁻¹' (V y)ᶜ ∈ F := by
  classical
  let B := range fun y ↦ e ⁻¹' (V y)ᶜ
  have hb : CenteredOn e B := by
    intro C hC hf
    have := hf.fintype
    choose i hi using fun a : C ↦ hC a.property
    obtain ⟨z, hz⟩ := hbad (Finset.univ.image i)
    refine ⟨z, fun A ha ↦ subset_closure (mem_image_of_mem _ ?_)⟩
    change z ∈ (⟨A, ha⟩ : C).val
    rw [← hi ⟨A, ha⟩]
    exact hz _ (Finset.mem_image_of_mem i (Finset.mem_univ (⟨A, ha⟩ : C)))
  obtain ⟨F, hbf, hm⟩ := zorn_subset_nonempty {F | CenteredOn e F} (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    intro C hC hf
    obtain ⟨D, hd, hs⟩ :=
      hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
    exact (show CenteredOn e D from hc hd) C hs hf) B hb
  exact ⟨F, hm, fun _ ↦ hbf (mem_range_self _)⟩
variable [CountablyTightSpace X]

private theorem no_free_tests (hp : SetTheory.PFA) (hk : IsCompact K)
    {Y : Type} {e : Y → X} (he : Function.Injective e) (hs : IsCountablyCompact (range e))
    (hK : ∀ y, e y ∈ K) (U V : Y → Set X) (hu : ∀ y, IsOpen (U y))
    (hv : ∀ y, IsOpen (V y)) (hU : ∀ y, e y ∈ U y)
    (hsep : ∀ y, K ∩ closure (U y ∩ range e) ⊆ V y)
    (hbad : ∀ t : Finset Y, ∃ z : Y, ∀ y ∈ t, e z ∉ V y) : False := by
  classical
  obtain ⟨F, hf, hmem⟩ := centered_tests e V hbad
  choose pick hcount hsample using finite_samples he hf.1
  let D : DJData X Y :=
    { ι := e
      𝒜 := F
      cl := fun A ↦ e ⁻¹' closure (e '' A)
      pick := pick
      pick_countable := fun C _ _ ↦ hcount C
      Z_nonempty := fun B hb hc ↦ (cluster_sample pick hsample hs B hb hc).mono <|
        iInter₂_mono fun _ _ ↦ subset_inter
          (preimage_mono (closure_mono (image_mono inter_subset_left))) Subset.rfl
      U := U
      away := fun y ↦ e ⁻¹' (V y)ᶜ
      U_open := hu
      mem_U := hU
      away_mem := hmem
      H_has_A := fun B hh ↦ ⟨B, positive_mem hf B hh, Subset.rfl⟩ }
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa hp
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hct : CountablyTightSpace K := countablyTightSpace_of_embedding IsEmbedding.subtypeVal
  let f : OrdinalCombinatorics.OmegaOne → K := fun i ↦ ⟨e (x i), hK _⟩
  suffices IsFreeSeq f from not_countablyTightSpace_of_isFreeSeq this hct
  intro α
  obtain ⟨s, hleft, hright⟩ := hx α
  have hd : Disjoint ((Subtype.val : K → X) ⁻¹' V s) (Subtype.val ⁻¹' V s)ᶜ :=
    disjoint_compl_right
  refine hd.mono ?_ ?_
  · have hsub : f '' Iio α ⊆ Subtype.val ⁻¹' (U s ∩ range e) := by
      rintro _ ⟨i, hi, rfl⟩
      exact ⟨hleft i hi, mem_range_self _⟩
    have hcl := closure_minimal (hsub.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage continuous_subtypeVal)
    exact fun y hy ↦ hsep s ⟨y.property, hcl hy⟩
  · refine closure_minimal ?_ ((hv s).preimage continuous_subtypeVal).isClosed_compl
    rintro _ ⟨i, hi, rfl⟩
    exact closure_minimal (image_preimage_subset e (V s)ᶜ) (hv s).isClosed_compl
      (hright i hi).2

/-- An open cover of a countably compact subspace admits a finite
subcover after each member is enlarged to include the closure of its
trace in a compact ambient subspace of a countably tight space. -/
theorem finite_enlargement (hp : SetTheory.PFA) (hk : IsCompact K)
    (ha : IsCountablyCompact H) (hs : H ⊆ K)
    (U V : H → Set X) (hu : ∀ y, IsOpen (U y)) (hv : ∀ y, IsOpen (V y))
    (hU : ∀ y, y.val ∈ U y) (hsep : ∀ y, K ∩ closure (U y ∩ H) ⊆ V y) :
    ∃ t : Finset H, H ⊆ ⋃ y ∈ t, V y := by
  classical
  by_contra hn
  have hbad (t : Finset H) : ∃ z : H, ∀ y ∈ t, z.val ∉ V y := by
    obtain ⟨z, hz, he⟩ := not_subset.mp (fun hj ↦ hn ⟨t, hj⟩)
    exact ⟨⟨z, hz⟩, fun y hy h ↦ he (mem_iUnion₂.mpr ⟨y, hy, h⟩)⟩
  obtain ⟨B, hb, hc, hesc⟩ := small_witness ha V hbad
  let i := (equivShrink B).symm
  let g : Shrink.{0} B → X := fun z ↦ (i z).val.val
  have hinj : Function.Injective g :=
    Subtype.val_injective.comp (Subtype.val_injective.comp i.injective)
  have hrg : range g = Subtype.val '' B := by
    ext z
    constructor
    · rintro ⟨y, rfl⟩
      exact ⟨_, (i y).property, rfl⟩
    rintro ⟨y, hy, rfl⟩
    exact ⟨i.symm ⟨y, hy⟩, by simp [g]⟩
  have hg : IsCountablyCompact (range g) := hrg.symm ▸ Subtype.isCountablyCompact_iff.mp hc
  refine no_free_tests hp hk hinj hg (fun y ↦ hs (i y).val.property)
    (fun y ↦ U (i y).val) (fun y ↦ V (i y).val) (fun _ ↦ hu _) (fun _ ↦ hv _)
    (fun _ ↦ hU _) (fun y ↦ ?_) (fun t ↦ ?_)
  · have hsub : range g ⊆ H := by
      rw [hrg]
      exact Subtype.coe_image_subset _ _
    exact (inter_subset_inter_right _ (closure_mono (inter_subset_inter_right _ hsub))).trans
      (hsep _)
  obtain ⟨z, hz⟩ := hesc (t.image i)
  refine ⟨i.symm z, fun y hy ↦ ?_⟩
  simpa [g] using hz (i y) (Finset.mem_image_of_mem i hy)

end TopologyByExample.CompactHausdorff
