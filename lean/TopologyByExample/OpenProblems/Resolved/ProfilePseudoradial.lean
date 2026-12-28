/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PseudoRelative
import TopologyByExample.Theorems.Sapirovskii.Mapping
import TopologyByExample.Theorems.SmallWeightPseudo
import Mathlib.Tactic

/-!
# Sequentially compact compacta and finite products under CH

In a compact space, a nonclosed subset gives a decreasing family of nonempty
sets whose closures have intersection outside the subset. If the subset
contains the closures of its countable subsets, the indexing order has
uncountable cofinality. Sampling near a point of countable relative π-character
in the intersection gives a well-ordered net converging outside the subset.
The sampling argument follows the method used for free sequences in
`Resolved.JuhaszCompact`.

Under CH every compact Hausdorff sequentially compact space is pseudoradial.
This suffices for the consistency of finite productivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfilePseudoradial

open CompactaAndHomogeneity RadialMore Sapirovskii

variable {X : Type} [TopologicalSpace X] {A : Set X}

/-- A least-size family of closed neighbourhoods separating a point from a subset
produces a decreasing family of subsets with all cluster points outside it. -/
private theorem descending [T2Space X] (hn : ¬ IsClosed A) :
    ∃ (I : Type) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I)
      (T : I → Set X), Antitone T ∧ (∀ i, (T i).Nonempty) ∧ (∀ i, T i ⊆ A) ∧
        Disjoint (⋂ i, closure (T i)) A := by
  obtain ⟨x, hx, hxa⟩ := not_subset.mp (mt isClosed_of_closure_subset hn)
  let N : Set (Set X) := {F | IsClosed F ∧ F ∈ 𝓝 x}
  let M : Set Cardinal.{0} := {κ | ∃ S ⊆ N, Disjoint (⋂₀ S) A ∧ #S = κ}
  have hM : M.Nonempty := by
    refine ⟨#N, N, subset_rfl, disjoint_left.mpr ?_, rfl⟩
    intro a ha hA
    have he : x ≠ a := fun e ↦ hxa (e.symm ▸ hA)
    obtain ⟨U, V, ho, hv, hx, hav, hd⟩ := t2_separation he
    exact mem_sInter.mp ha _ (show Vᶜ ∈ N from
      ⟨hv.isClosed_compl, mem_of_superset (ho.mem_nhds hx) (disjoint_left.mp hd)⟩) hav
  obtain ⟨S, hS, hd, hs⟩ := csInf_mem hM
  have hInf : S.Infinite := by
    intro hf
    have h : ⋂₀ S ∈ 𝓝 x := (sInter_mem hf).mpr fun _ hi ↦ (hS hi).2
    obtain ⟨z, hz, ha⟩ := mem_closure_iff_nhds.mp hx _ h
    exact disjoint_left.mp hd hz ha
  have : Infinite S := hInf.to_subtype
  let I := (#S).ord.ToType
  have hI : #I = #S := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (I ≃ S) := Cardinal.eq.mp hI
  have : Nonempty I := ⟨e.symm (Classical.arbitrary S)⟩
  let T (i : I) := (⋂ j ∈ Iic i, (e j).val) ∩ A
  refine ⟨I, inferInstance, inferInstance, inferInstance, T,
    fun _ _ hij ↦ inter_subset_inter ?_ subset_rfl, ?_, fun _ ↦ inter_subset_right, ?_⟩
  · exact fun _ h ↦ mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp h j (le_trans hj hij)
  · intro i
    let V := (fun j : I ↦ (e j).val) '' Iic i
    have hlt : #V < #S := mk_image_le.trans_lt
      ((mk_Iic_lt i (by simp [I]) (hI.symm ▸ aleph0_le_mk S)).trans_eq hI)
    by_contra h
    have hdis : Disjoint (⋂₀ V) A := disjoint_left.mpr fun a ha hA ↦
      h ⟨a, mem_iInter₂.mpr fun j hj ↦ mem_sInter.mp ha _ (mem_image_of_mem _ hj), hA⟩
    exact hlt.not_ge (hs.trans_le (csInf_le' (show #V ∈ M from
      ⟨V, image_subset_iff.mpr (fun j _ ↦ hS (e j).prop), hdis, rfl⟩)))
  refine hd.mono_left fun y hy ↦ mem_sInter.mpr fun F hF ↦ ?_
  obtain ⟨i, hi⟩ := e.surjective ⟨F, hF⟩
  rw [← show (e i).val = F from congrArg Subtype.val hi]
  exact closure_minimal (show T i ⊆ (e i).val from fun _ ht ↦ mem_iInter₂.mp ht.1 i self_mem_Iic)
    (hS (e i).prop).1 (mem_iInter.mp hy i)

variable {I : Type} [Nonempty I] [LinearOrder I] {T : I → Set X}

private theorem countable_bounded [CompactSpace X] (hc : IsAleph0Closed A)
    (ht : Antitone T) (hne : ∀ i, (T i).Nonempty) (hs : ∀ i, T i ⊆ A)
    (hd : Disjoint (⋂ i, closure (T i)) A) {D : Set I} (hD : D.Countable) : BddAbove D := by
  by_contra hu
  choose f hf using hne
  let K (i : I) := closure (T i) ∩ closure (f '' D)
  have hk : Antitone K :=
    fun _ _ h ↦ inter_subset_inter (closure_mono (ht h)) subset_rfl
  have hkc (i) : IsClosed (K i) := isClosed_closure.inter isClosed_closure
  have hkn (i) : (K i).Nonempty := by
    obtain ⟨j, hj, hij⟩ := not_bddAbove_iff.mp hu i
    exact ⟨f j, subset_closure (ht hij.le (hf j)), subset_closure (mem_image_of_mem _ hj)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hk.directed_ge hkn (fun i ↦ (hkc i).isCompact) hkc
  exact disjoint_left.mp hd (mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1)
    (hc _ (image_subset_iff.mpr fun j _ ↦ hs j (hf j)) (hD.image f)
      (mem_iInter.mp hx (Classical.arbitrary I)).2)

private theorem avoid_closed [CompactSpace X] (ht : Antitone T) {H : Set X} (hh : IsClosed H)
    (hd : Disjoint (⋂ i, closure (T i)) H) : ∃ i, Disjoint (T i) H := by
  by_contra! hn
  let K (i : I) := closure (T i) ∩ H
  have hk : Antitone K :=
    fun _ _ h ↦ inter_subset_inter (closure_mono (ht h)) subset_rfl
  have hkc (i) : IsClosed (K i) := isClosed_closure.inter hh
  have hkn (i) : (K i).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := not_disjoint_iff.mp (hn i)
    exact ⟨x, subset_closure hx, hx'⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hk.directed_ge hkn (fun i ↦ (hkc i).isCompact) hkc
  exact disjoint_left.mp hd (mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1)
    (mem_iInter.mp hx (Classical.arbitrary I)).2

private theorem pi_filter {p : X} {B : Set (Set X)} (hb : IsLocalPiBase p B) :
    ∃ l : Filter B, l.NeBot ∧ ∀ U : Set X, IsOpen U → p ∈ U → ∀ᶠ b : B in l, b.val ⊆ U := by
  let l : Filter B :=
    { sets := {s | ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ ∀ b : B, b.val ⊆ U → b ∈ s}
      univ_sets := ⟨univ, isOpen_univ, mem_univ p, fun _ _ ↦ trivial⟩
      sets_of_superset := by
        rintro s t ⟨U, ho, hp, hs⟩ h
        exact ⟨U, ho, hp, fun b hb ↦ h (hs b hb)⟩
      inter_sets := by
        rintro s t ⟨U, ho, hp, hs⟩ ⟨V, hv, hp', ht⟩
        exact ⟨U ∩ V, ho.inter hv, ⟨hp, hp'⟩, fun b h ↦
          ⟨hs b (h.trans inter_subset_left), ht b (h.trans inter_subset_right)⟩⟩ }
  refine ⟨l, neBot_iff.mpr ?_, fun U ho hp ↦ ⟨U, ho, hp, fun _ h ↦ h⟩⟩
  intro h
  have he : ∅ ∈ l := h ▸ mem_bot
  obtain ⟨U, ho, hp, hs⟩ := he
  obtain ⟨b, hb', h⟩ := hb.2 U ho hp
  exact hs ⟨b, hb'⟩ h

private theorem sample [CompactSpace X] [T2Space X] (hc : IsAleph0Closed A)
    (ht : Antitone T) (hne : ∀ i, (T i).Nonempty) (hs : ∀ i, T i ⊆ A)
    (hd : Disjoint (⋂ i, closure (T i)) A)
    {p : ↥(⋂ i, closure (T i))} {B : Set (Set ↥(⋂ i, closure (T i)))}
    (hb : IsLocalPiBase p B) (hbc : B.Countable) :
    ∃ z : I → X, (∀ i, z i ∈ A) ∧ Tendsto z atTop (𝓝 p.val) := by
  let F := ⋂ i, closure (T i)
  have : Countable B := hbc.to_subtype
  obtain ⟨l, hl, hl'⟩ := pi_filter hb
  have openPart (b : B) : ∃ G : Set X, IsOpen G ∧ (F ∩ G).Nonempty ∧
      (Subtype.val : F → X) ⁻¹' closure G ⊆ b.val := by
    obtain ⟨ho, w, hw⟩ := hb.1 b b.prop
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨G, ⟨hwg, hg⟩, hsub⟩ := (hasBasis_opens_closure w.val).mem_iff.mp
      (hv.mem_nhds (show w.val ∈ V from show w ∈ Subtype.val ⁻¹' V by rw [he]; exact hw))
    exact ⟨G, hg, ⟨w, w.prop, hwg⟩, he ▸ preimage_mono hsub⟩
  choose G hg hfg hg' using openPart
  have meet (i : I) (b : B) : ∃ x, x ∈ G b ∧ x ∈ T i := by
    obtain ⟨w, hw, hwg⟩ := hfg b
    exact mem_closure_iff.mp (mem_iInter.mp hw i) (G b) (hg b) hwg
  choose y hy ht' using meet
  have point (i) : ∃ z ∈ A, MapClusterPt z l (y i) := by
    have hm : Filter.map (y i) l ≤ 𝓟 (closure (range (y i))) :=
      le_principal_iff.mpr (show ∀ᶠ b in l, y i b ∈ closure (range (y i)) from
        Eventually.of_forall fun b ↦ subset_closure (mem_range_self b))
    obtain ⟨z, hz, hz'⟩ := isClosed_closure.isCompact.exists_mapClusterPt hm
    exact ⟨z, hc _ (range_subset_iff.mpr fun b ↦ hs i (ht' i b)) (countable_range _) hz, hz'⟩
  choose z hz hzp using point
  refine ⟨z, hz, tendsto_nhds.mpr fun U hu hp ↦ ?_⟩
  obtain ⟨V, ⟨hpv, hv⟩, hsub⟩ := (hasBasis_opens_closure p.val).mem_iff.mp (hu.mem_nhds hp)
  let D := {b : B | b.val ⊆ (Subtype.val : F → X) ⁻¹' V}
  have hit (b : D) : ∃ i, Disjoint (T i) (closure (G b) ∩ Vᶜ) := by
    apply avoid_closed ht (isClosed_closure.inter hv.isClosed_compl)
    refine disjoint_left.mpr fun x hx h ↦ h.2 ?_
    have hm : (⟨x, hx⟩ : F) ∈ b.val.val := hg' b h.1
    exact b.prop hm
  choose k hk using hit
  obtain ⟨j, hj⟩ := countable_bounded hc ht hne hs hd (countable_range k)
  filter_upwards [eventually_ge_atTop j] with i hi
  apply hsub
  apply ClusterPt.mem_closure_of_mem (hzp i)
  change ∀ᶠ b in l, y i b ∈ V
  filter_upwards [hl' _ (hv.preimage continuous_subtypeVal) hpv] with b hb'
  let a : D := ⟨b, hb'⟩
  by_contra hm
  exact disjoint_left.mp (hk a) (ht ((hj (mem_range_self a)).trans hi) (ht' i b))
    ⟨subset_closure (hy i b), hm⟩

/-- Absence of a surjection onto the cube on ω₁ coordinates suffices for
ℵ₀-pseudoradiality of a compact Hausdorff space. -/
public theorem aleph0_pseudoradial [CompactSpace X] [T2Space X]
    (h : ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f) :
    IsAleph0Pseudoradial X := by
  intro A ha hn
  obtain ⟨J, hj, ho, hw, T, ht, hne, hs, hd⟩ := descending hn
  have hnon : (⋂ i, closure (T i)).Nonempty :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
      (show Antitone (fun i ↦ closure (T i)) from fun _ _ hij ↦ closure_mono (ht hij)).directed_ge
      (fun i ↦ (hne i).mono subset_closure) (fun _ ↦ isClosed_closure.isCompact)
      (fun _ ↦ isClosed_closure)
  obtain ⟨p, B, hb, hbc⟩ :=
    exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne h
      (isClosed_iInter fun _ ↦ isClosed_closure) hnon
  obtain ⟨z, hz, hz'⟩ := sample ha ht hne hs hd hb hbc
  obtain ⟨S, _, _, _, hsa, hl⟩ := exists_wellOrdered_subset_of_net hz hz'
  exact ⟨S, inferInstance, inferInstance, inferInstance, p.val, hsa,
    disjoint_left.mp hd p.prop, hl⟩

private theorem no_cube [SeqCompactSpace X] (ch : continuum.{0} = aleph 1) :
    ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f := by
  classical
  rintro ⟨f, hf, hs⟩
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ Set ℕ) := by
    rw [← Cardinal.eq, OrdinalCardinalities.omegaOne, mk_set, mk_nat, two_power_aleph0, ch]
  choose x hx using fun n : ℕ ↦ hs (fun i ↦ if n ∈ e i then (1 : unitInterval) else 0)
  obtain ⟨a, u, hu, ht⟩ := SeqCompactSpace.tendsto_subseq x
  obtain ⟨b, hb⟩ := e.surjective (range fun j : ℕ ↦ u (2 * j))
  let g (n : ℕ) := f (x (u n)) b
  have hg : Tendsto g atTop (𝓝 (f a b)) := (((continuous_apply b).comp hf).tendsto a).comp ht
  have he (j : ℕ) : g (2 * j) = 1 := by
    unfold g
    simp only [hx, hb]
    exact ite_eq_left (mem_range_self (f := fun n ↦ u (2 * n)) j)
  have ho (j : ℕ) : g (2 * j + 1) = 0 := by
    unfold g
    simp only [hx, hb]
    apply ite_eq_right
    rintro ⟨k, hk⟩
    have := hu.injective hk
    omega
  have h₁ : Tendsto (fun j : ℕ ↦ 2 * j) atTop atTop :=
    (show StrictMono (fun j : ℕ ↦ 2 * j) from by intro i j h; dsimp; omega).tendsto_atTop
  have h₂ : Tendsto (fun j : ℕ ↦ 2 * j + 1) atTop atTop :=
    (show StrictMono (fun j : ℕ ↦ 2 * j + 1) from by intro i j h; dsimp; omega).tendsto_atTop
  have h1 : f a b = 1 :=
    tendsto_nhds_unique (hg.comp h₁) (tendsto_const_nhds.congr (fun j ↦ (he j).symm))
  have h2 : f a b = 0 :=
    tendsto_nhds_unique (hg.comp h₂) (tendsto_const_nhds.congr (fun j ↦ (ho j).symm))
  exact one_ne_zero (h1.symm.trans h2)

private theorem seq_countable_closed [SeqCompactSpace X] [T2Space X] [CompactSpace X]
    (ch : continuum.{0} = aleph 1) (ha : ChainClosed A) : IsAleph0Closed A := by
  intro C hC hcc
  have : Countable C := hcc.to_subtype
  have : SeparableSpace (closure C) :=
    SeparableSpace.of_denseRange (inclusion (subset_closure (s := C)))
      ((denseRange_inclusion_iff _).mpr subset_rfl)
  have : WeightAtMostContinuum (closure C) :=
    CompactHausdorff.separable_regular_weightAtMostContinuum
  have : SeqCompactSpace (closure C) := by
    apply isSeqCompact_iff_seqCompactSpace.mp
    intro f hf
    obtain ⟨x, v, hv, ht⟩ := SeqCompactSpace.tendsto_subseq f
    exact ⟨x, isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ hf (v n)), v,
      hv, ht⟩
  have hp := pseudo_of_small_weight_ch (X := closure C) ch
  have he := hp.out _ (ha.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ closure C)))
  intro x hx
  have hd := (denseRange_inclusion_iff (subset_closure (s := C))).mpr subset_rfl
  have hs : range (inclusion (subset_closure (s := C))) ⊆
      (Subtype.val : closure C → X) ⁻¹' A := range_subset_iff.mpr fun z ↦ hC z.prop
  exact closure_minimal hs he (hd ⟨x, hx⟩)

/-- Under CH every sequentially compact compact Hausdorff space is pseudoradial. -/
public theorem pseudo_of_seqCompact [CompactSpace X] [T2Space X] [SeqCompactSpace X]
    (ch : continuum.{0} = aleph 1) : IsPseudoradialSpace X := by
  intro A ha
  have h : ChainClosed A := fun S hS hO hW hs x hl ↦ ha S hS hO hW x hs hl
  by_contra hn
  obtain ⟨S, hS, hO, hW, x, hs, hx, ht⟩ :=
    aleph0_pseudoradial (X := X) (no_cube (X := X) ch) A (seq_countable_closed ch h) hn
  exact hx (ha S hS hO hW x hs ht)

private theorem product_seq {Y : Type} [TopologicalSpace Y] [SeqCompactSpace X]
    [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  constructor
  intro f _
  obtain ⟨x, v, hv, hx⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (f n).1)
  obtain ⟨y, w, hw, hy⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (f (v n)).2)
  exact ⟨(x, y), mem_univ _, v ∘ w, hv.comp hw, (hx.comp hw.tendsto_atTop).prodMk_nhds hy⟩

/-- Finite products of compact Hausdorff pseudoradial spaces are pseudoradial under CH. -/
public theorem op398 (ch : continuum.{0} = aleph 1) :
    EgtCompactPseudoradialFinitelyProductive := by
  intro X Y _ _ _ _ hx _ _ hy
  have : Pseudo X := ⟨fun A ha ↦ hx A fun S _ _ _ x hs hl ↦ ha S hs x hl⟩
  have : Pseudo Y := ⟨fun A ha ↦ hy A fun S _ _ _ y hs hl ↦ ha S hs y hl⟩
  have : SeqCompactSpace X := Pseudo.seqCompactSpace
  have : SeqCompactSpace Y := Pseudo.seqCompactSpace
  have : SeqCompactSpace (X × Y) := product_seq
  exact pseudo_of_seqCompact ch

assert_standard_axioms op398

end TopologyByExample.OpenProblems.Resolved.ProfilePseudoradial
