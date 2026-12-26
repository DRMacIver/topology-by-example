/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.NetworkExtensions

/-!
# Countable paracompactness and σ-locally finite networks

Intersect the network members through each point up to a given level. If the
space is countably paracompact, then for every open cover the closure of one of
these intersections at each point is covered by finitely many members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SigmaLocallyFiniteNetwork

variable {X : Type*} {B : ℕ → Set (Set X)}

private def cell (B : ℕ → Set (Set X)) (n : ℕ) (x : X) : Set X :=
  ⋂₀ {s | ∃ i ≤ n, s ∈ B i ∧ x ∈ s}

private theorem mem_cell (B : ℕ → Set (Set X)) (n : ℕ) (x : X) : x ∈ cell B n x :=
  mem_sInter.mpr fun _ ⟨_, _, _, hx⟩ ↦ hx

private theorem cell_anti (B : ℕ → Set (Set X)) (x : X) :
    Antitone fun n ↦ cell B n x := by
  intro m n h
  exact sInter_subset_sInter fun _ ⟨i, hi, hs⟩ ↦ ⟨i, hi.trans h, hs⟩

variable [TopologicalSpace X]

private theorem cell_subset (hn : Cardinals.IsNetwork (⋃ n, B n)) (x : X)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ n, cell B n x ⊆ U := by
  obtain ⟨s, hs, hxs, he⟩ := hn x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨n, hsn⟩ := mem_iUnion.mp hs
  refine ⟨n, Subset.trans ?_ (he.trans interior_subset)⟩
  exact sInter_subset_of_mem ⟨n, le_rfl, hsn, hxs⟩

private theorem locallyFinite_cells
    (hl : ∀ i, LocallyFinite (fun s : B i ↦ (s : Set X))) (n : ℕ) :
    LocallyFinite (fun s : range (cell B n) ↦ (s : Set X)) := by
  refine locallyFinite_subtype_iff.mpr fun x ↦ ?_
  choose T ht hf using fun i ↦ locallyFinite_subtype_iff.mp (hl i) x
  refine ⟨⋂ i ∈ Iic n, T i, (biInter_mem (finite_Iic n)).mpr fun i _ ↦ ht i, ?_⟩
  refine (((finite_Iic n).biUnion fun i _ ↦ hf i).powerset.image sInter).subset ?_
  rintro _ ⟨⟨y, rfl⟩, z, hz, hzt⟩
  refine ⟨{s | ∃ i ≤ n, s ∈ B i ∧ y ∈ s}, ?_, rfl⟩
  rintro s ⟨i, hi, hs, hy⟩
  exact mem_iUnion₂.mpr ⟨i, hi, hs, z, mem_sInter.mp hz _ ⟨i, hi, hs, hy⟩,
    mem_iInter₂.mp hzt i hi⟩

variable [CountablyParacompactSpace X]

private theorem capture_countable {D : ℕ → Set X} (hd : Antitone D) {x : X}
    (hx : ∀ U ∈ 𝓝 x, ∃ n, D n ⊆ U) {U : ℕ → Set X} (ho : ∀ i, IsOpen (U i))
    (hc : (⋂ n, closure (D n)) ⊆ ⋃ i, U i) :
    ∃ m n, closure (D m) ⊆ ⋃ i ∈ Iic n, U i := by
  let F (n : ℕ) := closure (D n) \ ⋃ i ∈ Iic n, U i
  have hf (n : ℕ) : IsClosed (F n) :=
    isClosed_closure.sdiff (isOpen_biUnion fun i _ ↦ ho i)
  have ha : Antitone F := fun _ _ h ↦
    sdiff_subset_sdiff (closure_mono (hd h)) (biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h))
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).1))
    exact (mem_iInter.mp hy i).2 (mem_iUnion₂.mpr ⟨i, mem_Iic.mpr le_rfl, hi⟩)
  obtain ⟨G, hg, hs, _, hg0⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hf ha he
  have h : x ∉ ⋂ n, closure (G n) := by rw [hg0]; exact notMem_empty _
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr h)
  obtain ⟨m, hm⟩ := hx _ (isClosed_closure.isOpen_compl.mem_nhds hn)
  refine ⟨max m n, n, fun y hy ↦ ?_⟩
  by_contra hne
  have hym := closure_mono (hd (le_max_left m n)) hy
  have hyn := closure_mono (hd (le_max_right m n)) hy
  exact closure_minimal (hm.trans (compl_subset_compl.mpr subset_closure))
    (hg n).isClosed_compl hym (hs n ⟨hyn, hne⟩)

variable [SigmaLocallyFiniteNetwork X]

private theorem capture {D : ℕ → Set X} (hd : Antitone D) {x : X}
    (hx : ∀ U ∈ 𝓝 x, ∃ n, D n ⊆ U) {ι : Type*} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ m, ∃ F : Set ι, F.Finite ∧ closure (D m) ⊆ ⋃ i ∈ F, U i := by
  let K := ⋂ n, closure (D n)
  have hk : IsCountablyCompact K := by
    refine isCountablyCompact_iff_countable_open_cover'.mpr fun V hv hvc ↦ ?_
    obtain ⟨m, n, he⟩ := capture_countable hd hx hv hvc
    exact ⟨Iic n, finite_Iic n, (iInter_subset _ m).trans he⟩
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp hk
  have : SigmaLocallyFiniteNetwork K := of_isInducing (IsInducing.subtypeVal (t := K))
  have : CountableNetwork K := countable_of_countablyCompact
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  have hkc := IsLindelof.isCompact hk (isLindelof_iff_lindelofSpace.mpr inferInstance)
  obtain ⟨F, hf⟩ := hkc.elim_finite_subcover U ho (hc.symm ▸ subset_univ _)
  let A := ⋃ i ∈ F, U i
  have ha : IsOpen A := isOpen_biUnion fun i _ ↦ ho i
  obtain ⟨m, n, he⟩ := capture_countable hd hx (U := fun _ ↦ A) (fun _ ↦ ha)
    (hf.trans (subset_iUnion (fun _ : ℕ ↦ A) 0))
  exact ⟨m, F, F.finite_toSet, he.trans (iUnion₂_subset fun _ _ ↦ Subset.rfl)⟩

private theorem finite_meet {ι : Type*} {V : ι → Set X} (hl : LocallyFinite V)
    (hn : Cardinals.IsNetwork (⋃ n, B n)) (x : X) (n : ℕ) :
    ∃ m ≥ n, {i | (V i ∩ closure (cell B m x)).Nonempty}.Finite := by
  choose T ht hf using hl
  obtain ⟨m, F, hF, hcov⟩ := capture (cell_anti B x) (fun _ ↦ cell_subset hn x)
    (fun z ↦ interior (T z)) (fun _ ↦ isOpen_interior)
    (eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, mem_interior_iff_mem_nhds.mpr (ht z)⟩)
  refine ⟨max m n, le_max_right _ _, (hF.biUnion fun z _ ↦ hf z).subset ?_⟩
  rintro i ⟨y, hy, hys⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp
    (hcov (closure_mono (cell_anti B x (le_max_left m n)) hys))
  exact mem_iUnion₂.mpr ⟨z, hz, y, hy, interior_subset hyz⟩

/-- Countable paracompactness and a σ-locally finite network give submetacompactness
without any separation assumption. -/
theorem submetacompact_of_countablyParacompact : SubmetacompactSpace X := by
  classical
  obtain ⟨B, hn, hl⟩ := out (X := X)
  have hlf (n : ℕ) := (locallyFinite_cells hl n).closure
  constructor
  intro U ho hc
  let W : U → Set X := Subtype.val
  have hw : ⋃ u, W u = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨u, hu, hz⟩ := Refinements.member hc z
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hz⟩
  -- For each intersection whose closure is finitely covered, fix a finite cover.
  have hF (s : Set X) : ∃ F : Set U, F.Finite ∧
      ((∃ A : Set U, A.Finite ∧ closure s ⊆ ⋃ u ∈ A, W u) →
        closure s ⊆ ⋃ u ∈ F, W u) := by
    by_cases h : ∃ A : Set U, A.Finite ∧ closure s ⊆ ⋃ u ∈ A, W u
    · obtain ⟨A, ha, he⟩ := h
      exact ⟨A, ha, fun _ ↦ he⟩
    exact ⟨∅, finite_empty, fun he ↦ (h he).elim⟩
  choose F hf hcov using hF
  -- Choose the label at each point from such a cover whenever possible.
  let L (n : ℕ) (z : X) := ⋃ s : {s : range (cell B n) // z ∈ closure s.val}, F s.val.val
  have label (n : ℕ) (z : X) : ∃ u : U, z ∈ W u ∧
      (z ∈ ⋃ v ∈ L n z, W v → u ∈ L n z) := by
    by_cases h : z ∈ ⋃ v ∈ L n z, W v
    · obtain ⟨v, hv, he⟩ := mem_iUnion₂.mp h
      exact ⟨v, he, fun _ ↦ hv⟩
    obtain ⟨v, hv⟩ := iUnion_eq_univ_iff.mp hw z
    exact ⟨v, hv, fun he ↦ (h he).elim⟩
  choose f hmem hlabel using label
  -- Avoid all closures at level m missing z, and group by label.
  let T (m : ℕ) (z : X) :=
    ⋂ (s : range (cell B m)) (_ : z ∉ closure s.val), (closure s.val)ᶜ
  have ht (m : ℕ) (z : X) : T m z ∈ 𝓝 z :=
    (hlf m).iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) z
  let G (n m : ℕ) (u : U) := W u ∩ ⋃ z : {z // f n z = u}, interior (T m z.val)
  have hg (n m : ℕ) : OpenRefinement U (range (G n m)) := by
    refine ⟨forall_mem_range.mpr fun u ↦ (ho u u.property).inter
      (isOpen_iUnion fun _ ↦ isOpen_interior), eq_univ_of_forall fun z ↦ ?_,
      forall_mem_range.mpr fun u ↦ ⟨u, u.property, inter_subset_left⟩⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (f n z), hmem n z,
      mem_iUnion.mpr ⟨⟨z, rfl⟩, mem_interior_iff_mem_nhds.mpr (ht m z)⟩⟩
  refine ⟨fun k ↦ range (G k.unpair.1 k.unpair.2), fun _ ↦ hg _ _, fun y ↦ ?_⟩
  obtain ⟨n, he⟩ := capture (cell_anti B y) (fun _ ↦ cell_subset hn y) W
    (fun u ↦ ho u u.property) hw
  obtain ⟨m, hnm, hfin⟩ := finite_meet (hlf n) hn y n
  have h : {v ∈ range (G n m) | y ∈ v}.Finite := by
    refine ((hfin.biUnion fun s _ ↦ hf s.val).image (G n m)).subset ?_
    rintro _ ⟨⟨u, rfl⟩, _, hy⟩
    obtain ⟨z, hz⟩ := mem_iUnion.mp hy
    have hz' : z.val ∈ closure (cell B m y) := by
      by_contra hnz
      exact mem_iInter₂.mp (interior_subset hz) ⟨_, mem_range_self y⟩ hnz
        (subset_closure (mem_cell B m y))
    have hz'' := closure_mono (cell_anti B y hnm) hz'
    have hu : u ∈ L n z.val := by
      refine Eq.mp (congrArg (fun v ↦ v ∈ L n z.val) z.property) ?_
      refine hlabel n z.val ?_
      obtain ⟨v, hv, hzv⟩ := mem_iUnion₂.mp (hcov _ he hz'')
      exact mem_iUnion₂.mpr ⟨v, mem_iUnion.mpr
        ⟨⟨⟨_, mem_range_self y⟩, hz''⟩, hv⟩, hzv⟩
    obtain ⟨s, hs⟩ := mem_iUnion.mp hu
    exact ⟨u, mem_iUnion₂.mpr ⟨s.val, ⟨z.val, s.property, hz'⟩, hs⟩, rfl⟩
  exact ⟨Nat.pair n m, by simpa using h⟩

end TopologyByExample.SigmaLocallyFiniteNetwork
