/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SharpBouquet
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.WedgeCovering

/-!
# Covering properties of bouquets with a nondiscrete base

A bouquet of copies of a bridge tree along a space `B` is metacompact, countably metacompact or
countably paracompact exactly when `B` is. A refinement of a cover of the bouquet consists of
collars over a refinement in `B`, tubes at the shared ports, and open subsets of the single
copies which stay away from the base and from the shared ports.

A bouquet over a nonempty base is not pseudocompact and does not satisfy the countable chain
condition, because it maps onto the bridge tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SharpBouquet

open PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)
variable [TopologicalSpace Y] [TopologicalSpace B]

omit [TopologicalSpace Y] [TopologicalSpace B] in
private theorem ports_injective {q r : Other p₀} (h : q.point = r.point) : q = r := by
  cases q
  cases r
  cases h
  rfl

/-- A point-finite family of collars that covers the base extends to a point-finite open
refinement of a given open cover. If the traces of the collars on the base are locally finite,
then so is the refinement. -/
theorem exists_refinement [ParacompactSpace Y] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s)
    {α β : Type*} {u : α → Set (Space B p₀ p₁ loose)} (hu : ∀ i, IsOpen (u i))
    (hcov : ⋃ i, u i = univ) {W : β → Set B} (hWo : ∀ j, IsOpen (W j)) (hWc : ⋃ j, W j = univ)
    (hWf : ∀ b, {j | b ∈ W j}.Finite) {O : β → Set Y} (hOo : ∀ j, IsOpen (O j))
    (hpO : ∀ j, p₀.val ∈ O j) (hOu : ∀ j, ∃ i, collar B p₀ p₁ loose (O j) (W j) ⊆ u i) :
    ∃ F : β ⊕ Other p₀ ⊕ α → Set (Space B p₀ p₁ loose), (∀ k, IsOpen (F k)) ∧
      ⋃ k, F k = univ ∧ (∀ k, ∃ i, F k ⊆ u i) ∧ (∀ x, {k | x ∈ F k}.Finite) ∧
      (LocallyFinite W → LocallyFinite F) := by
  let := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
  obtain ⟨E, hEo, hpE, hEclP, hEdisc⟩ := shrink_port_expansion (P := P) hP
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  have hbase (b : B) : ∃ j, b ∈ W j := iUnion_eq_univ_iff.mp hWc b
  -- The collars and their shrunken versions
  choose U' hU'o hpU' hU'cl using fun j ↦
    regular_shrink ((hOo j).inter (hEo p₀)) ⟨hpO j, hpE p₀⟩
  let G (j : β) : Set (Space B p₀ p₁ loose) := collar B p₀ p₁ loose (O j ∩ E p₀) (W j)
  have hGP (j : β) : O j ∩ E p₀ ∩ P ⊆ {p₀.val} := fun z hz ↦ hEP p₀ ⟨hz.1.2, hz.2⟩
  have hU'P (j : β) : U' j ∩ P ⊆ {p₀.val} := fun z hz ↦
    hGP j ⟨hU'cl j (subset_closure hz.1), hz.2⟩
  have hGo (j : β) : IsOpen (G j) :=
    isOpen_collar B p₀ p₁ loose ((hOo j).inter (hEo p₀)) (hWo j) (hGP j)
  have hG'o (j : β) : IsOpen (collar B p₀ p₁ loose (U' j) (W j)) :=
    isOpen_collar B p₀ p₁ loose (hU'o j) (hWo j) (hU'P j)
  have hG' (j : β) {b : B} (hb : b ∈ W j) :
      base B p₀ p₁ loose b ∈ collar B p₀ p₁ loose (U' j) (W j) :=
    ⟨b, hb, p₀.val, hpU' j, (copy_base _ _ _ _ _).symm⟩
  have hGshared (j : β) (q : Other p₀) : shared B p₀ p₁ loose q ∉ G j := by
    rintro ⟨d, -, y, hy, he⟩
    have hyq := (copy_eq_shared_iff B p₀ p₁ loose).mp he.symm
    exact q.ne (Subtype.ext (hEP p₀ ⟨hyq ▸ hy.2, q.point.property⟩))
  have hGpt (x : Space B p₀ p₁ loose) : {j | x ∈ G j}.Finite := by
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · refine (hWf b).subset fun j hj ↦ ?_
      rw [mem_ofPred_eq, ← copy_base] at hj
      exact ((mem_collar_iff B p₀ p₁ loose (hGP j)).mp hj).1
    · exact finite_empty.subset fun j hj ↦ hGshared j q hj
    · exact (hWf b).subset fun j hj ↦ ((mem_collar_iff B p₀ p₁ loose (hGP j)).mp hj).1
  have hGlf (hlf : LocallyFinite W) : LocallyFinite G := by
    intro x
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · obtain ⟨s, hs, hfin⟩ := hlf b
      obtain ⟨V, hVs, hVo, hbV⟩ := mem_nhds_iff.mp hs
      refine ⟨collar B p₀ p₁ loose (E p₀) V,
        (isOpen_collar B p₀ p₁ loose (hEo p₀) hVo (hEP p₀)).mem_nhds
          ⟨b, hbV, p₀.val, hpE p₀, (copy_base _ _ _ _ _).symm⟩, hfin.subset ?_⟩
      rintro j ⟨w, ⟨d, hdW, y, hyU, rfl⟩, hwC⟩
      exact ⟨d, hdW, hVs ((mem_collar_iff B p₀ p₁ loose (hEP p₀)).mp hwC).1⟩
    · refine ⟨tube B p₀ p₁ loose q (E q.point),
        (isOpen_tube B p₀ p₁ loose q (hEo q.point) (hpE q.point) (hEP q.point)).mem_nhds
          (Or.inl rfl), finite_empty.subset ?_⟩
      rintro j ⟨w, ⟨d, _, y, hyU, rfl⟩, hwT⟩
      have hyEq : y ∈ E q.point := by
        have := tube_subset_preimage_project B p₀ p₁ loose q (hpE q.point) hwT
        simpa only [mem_preimage, project_copy] using this
      exact disjoint_left.mp ((hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono
        subset_closure subset_closure) hyU.2 hyEq
    · obtain ⟨s, hs, hfin⟩ := hlf b
      refine ⟨copy B p₀ p₁ loose b '' Pᶜ,
        (open_copy B p₀ p₁ loose b (hP P Subset.rfl).isOpen_compl fun _ h ↦ h).mem_nhds
          ⟨y, hyP, rfl⟩, hfin.subset ?_⟩
      rintro j ⟨w, hwG, ⟨a, haP, rfl⟩⟩
      exact ⟨b, ((mem_collar_iff B p₀ p₁ loose (hGP j)).mp hwG).1, mem_of_mem_nhds hs⟩
  -- The tubes at the shared ports
  choose iq Hq Hq' hHqo hHq'o hqHq' hHq'cl hHq_sub hHqE using fun q ↦
    paracompactSpace_port_step B p₀ p₁ loose hP hEo hpE hEclP hu hcov q
  have hHlf : LocallyFinite Hq := by
    intro x
    obtain ⟨U, hUo, hxU, hU⟩ := hEdisc (project B p₀ p₁ loose x)
    refine ⟨project B p₀ p₁ loose ⁻¹' U,
      (hUo.preimage (continuous_project B p₀ p₁ loose)).mem_nhds hxU, ?_⟩
    refine Set.Subsingleton.finite fun q₁ ⟨w₁, hw₁H, hw₁U⟩ q₂ ⟨w₂, hw₂H, hw₂U⟩ ↦ ?_
    exact ports_injective p₀ (hU q₁.point q₂.point
      ⟨project B p₀ p₁ loose w₁, hw₁U, subset_closure (hHqE q₁ hw₁H)⟩
      ⟨project B p₀ p₁ loose w₂, hw₂U, subset_closure (hHqE q₂ hw₂H)⟩)
  have hH'cl : closure (⋃ q, Hq' q) ⊆ ⋃ q, Hq q := by
    rw [(hHlf.subset fun q ↦ subset_closure.trans (hHq'cl q)).closure_iUnion]
    exact iUnion_mono hHq'cl
  -- Refinements in the single copies
  let C (b : B) : Set Y :=
    (⋃ j ∈ {j | b ∈ W j}, closure (U' j)) ∪ copy B p₀ p₁ loose b ⁻¹' closure (⋃ q, Hq' q)
  have hC (b : B) : IsClosed (C b) :=
    ((hWf b).isClosed_biUnion fun _ _ ↦ isClosed_closure).union
      (isClosed_closure.preimage (continuous_copy B p₀ p₁ loose b))
  have hPC (b : B) : P ⊆ C b := by
    intro y hyP
    by_cases hy0 : y = p₀.val
    · obtain ⟨j, hj⟩ := hbase b
      exact Or.inl (mem_biUnion hj (subset_closure (hy0 ▸ hpU' j)))
    · let q : Other p₀ := ⟨⟨y, hyP⟩, fun h ↦ hy0 (congrArg Subtype.val h)⟩
      refine Or.inr (mem_preimage.mpr ?_)
      rw [show copy B p₀ p₁ loose b y = shared B p₀ p₁ loose q from copy_shared _ _ _ _ b q]
      exact subset_closure (mem_iUnion.mpr ⟨q, hqHq' q⟩)
  choose w hwo hwcov hwlf hwsub using fun b : B ↦
    precise_refinement (fun i ↦ copy B p₀ p₁ loose b ⁻¹' u i) (fun i ↦ (hu i).1 b)
      (by rw [← preimage_iUnion, hcov, preimage_univ])
  let R (i : α) : Set (Space B p₀ p₁ loose) := ⋃ b, copy B p₀ p₁ loose b '' (w b i \ C b)
  have hRo (i : α) : IsOpen (R i) := isOpen_iUnion fun b ↦
    open_copy B p₀ p₁ loose b ((hwo b i).sdiff (hC b)) fun _ hy hyP ↦ hy.2 (hPC b hyP)
  have hRlf : LocallyFinite R := by
    intro x
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · obtain ⟨j, hj⟩ := hbase b
      refine ⟨_, (hG'o j).mem_nhds (hG' j hj), finite_empty.subset ?_⟩
      rintro i ⟨z, hzR, hzG⟩
      obtain ⟨d, a, haD, rfl⟩ := mem_iUnion.mp hzR
      obtain ⟨hd, ha⟩ := (mem_collar_iff B p₀ p₁ loose (hU'P j)).mp hzG
      exact haD.2 (Or.inl (mem_biUnion hd (subset_closure ha)))
    · refine ⟨_, (hHq'o q).mem_nhds (hqHq' q), finite_empty.subset ?_⟩
      rintro i ⟨z, hzR, hzH⟩
      obtain ⟨d, a, haD, rfl⟩ := mem_iUnion.mp hzR
      exact haD.2 (Or.inr (subset_closure (mem_iUnion.mpr ⟨q, hzH⟩)))
    · obtain ⟨s, hs, hfin⟩ := hwlf b y
      obtain ⟨O, hOs, hOo, hyO⟩ := mem_nhds_iff.mp hs
      have ho := open_copy B p₀ p₁ loose b (hOo.sdiff (hP P Subset.rfl)) (fun _ h ↦ h.2)
      refine ⟨_, ho.mem_nhds ⟨y, ⟨hyO, hyP⟩, rfl⟩, hfin.subset ?_⟩
      rintro i ⟨z, hzR, a, ⟨haO, haP⟩, rfl⟩
      obtain ⟨d, c, hcD, he⟩ := mem_iUnion.mp hzR
      obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he.symm haP
      exact ⟨a, hcD.1, hOs haO⟩
  let F : β ⊕ Other p₀ ⊕ α → Set (Space B p₀ p₁ loose)
    | .inl j => G j
    | .inr (.inl q) => Hq q
    | .inr (.inr i) => R i
  have hF {s₁ s₂ s₃ : Set (Space B p₀ p₁ loose)} (h₁ : {j | (G j ∩ s₁).Nonempty}.Finite)
      (h₂ : {q | (Hq q ∩ s₂).Nonempty}.Finite) (h₃ : {i | (R i ∩ s₃).Nonempty}.Finite) :
      {k | (F k ∩ (s₁ ∩ s₂ ∩ s₃)).Nonempty}.Finite := by
    refine (((h₁.image Sum.inl).union (h₂.image (Sum.inr ∘ Sum.inl))).union
      (h₃.image (Sum.inr ∘ Sum.inr))).subset ?_
    rintro (j | q | i) ⟨z, hzF, ⟨hz₁, hz₂⟩, hz₃⟩
    · exact Or.inl (Or.inl ⟨j, ⟨z, hzF, hz₁⟩, rfl⟩)
    · exact Or.inl (Or.inr ⟨q, ⟨z, hzF, hz₂⟩, rfl⟩)
    · exact Or.inr ⟨i, ⟨z, hzF, hz₃⟩, rfl⟩
  refine ⟨F, ?_, iUnion_eq_univ_iff.mpr fun x ↦ ?_, ?_, fun x ↦ ?_, fun hlf x ↦ ?_⟩
  · rintro (j | q | i)
    exacts [hGo j, hHqo q, hRo i]
  · rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, _, rfl⟩
    · obtain ⟨j, hj⟩ := hbase b
      exact ⟨.inl j, b, hj, p₀.val, ⟨hpO j, hpE p₀⟩, (copy_base _ _ _ _ _).symm⟩
    · exact ⟨.inr (.inl q), hHq'cl q (subset_closure (hqHq' q))⟩
    · by_cases hy : y ∈ C b
      · rcases hy with hy | hy
        · obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
          exact ⟨.inl j, b, hj, y, hU'cl j hy, rfl⟩
        · obtain ⟨q, hq⟩ := mem_iUnion.mp (hH'cl hy)
          exact ⟨.inr (.inl q), hq⟩
      · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hwcov b) y
        exact ⟨.inr (.inr i), mem_iUnion.mpr ⟨b, y, ⟨hi, hy⟩, rfl⟩⟩
  · rintro (j | q | i)
    · obtain ⟨i, hi⟩ := hOu j
      refine ⟨i, Subset.trans ?_ hi⟩
      rintro _ ⟨d, hd, y, hy, rfl⟩
      exact ⟨d, hd, y, hy.1, rfl⟩
    · exact ⟨iq q, hHq_sub q⟩
    · exact ⟨i, iUnion_subset fun b ↦ image_subset_iff.mpr (sdiff_subset.trans (hwsub b i))⟩
  · obtain ⟨s₂, hs₂, hf₂⟩ := hHlf x
    obtain ⟨s₃, hs₃, hf₃⟩ := hRlf x
    refine (hF (s₁ := {x}) ((hGpt x).subset ?_) hf₂ hf₃).subset fun k hk ↦
      ⟨x, hk, ⟨rfl, mem_of_mem_nhds hs₂⟩, mem_of_mem_nhds hs₃⟩
    rintro j ⟨_, hj, rfl⟩
    exact hj
  · obtain ⟨s₁, hs₁, hf₁⟩ := hGlf hlf x
    obtain ⟨s₂, hs₂, hf₂⟩ := hHlf x
    obtain ⟨s₃, hs₃, hf₃⟩ := hRlf x
    exact ⟨_, inter_mem (inter_mem hs₁ hs₂) hs₃, hF hf₁ hf₂ hf₃⟩

/-- An open cover of the bouquet induces an open cover of the base, indexed by the cover and the
natural numbers, whose members carry collars inside members of the given cover. -/
private theorem exists_base_cover [FirstCountableTopology Y]
    (𝒰 : Set (Set (Space B p₀ p₁ loose))) (h𝒰 : ∀ u ∈ 𝒰, IsOpen u) (hcov : ⋃₀ 𝒰 = univ) :
    ∃ 𝒱 : Set (Set B), (𝒰.Countable → 𝒱.Countable) ∧ (∀ v ∈ 𝒱, IsOpen v) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ v ∈ 𝒱, ∃ O : Set Y, IsOpen O ∧ p₀.val ∈ O ∧
        ∃ i : 𝒰, collar B p₀ p₁ loose O v ⊆ i.val := by
  obtain ⟨N, hN⟩ := (𝓝 p₀.val).exists_antitone_basis
  let V (u : Set (Space B p₀ p₁ loose)) (n : ℕ) : Set B :=
    ⋃₀ {v | IsOpen v ∧ collar B p₀ p₁ loose (interior (N n)) v ⊆ u}
  refine ⟨image2 V 𝒰 univ, fun h ↦ h.image2 countable_univ V, ?_, ?_, ?_⟩
  · rintro _ ⟨u, -, n, -, rfl⟩
    exact isOpen_sUnion fun v hv ↦ hv.1
  · refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨u, hu, hb⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (base B p₀ p₁ loose b))
    obtain ⟨O, v, hOo, hvo, hpO, hbv, hOv⟩ := (h𝒰 u hu).2.1 b hb
    obtain ⟨n, -, hn⟩ := hN.toHasBasis.mem_iff.mp (hOo.mem_nhds hpO)
    refine ⟨_, mem_image2_of_mem hu (mem_univ n), v, ⟨hvo, ?_⟩, hbv⟩
    rintro _ ⟨d, hd, y, hy, rfl⟩
    exact hOv d hd y (hn (interior_subset hy))
  · rintro _ ⟨u, hu, n, -, rfl⟩
    refine ⟨interior (N n), isOpen_interior,
      mem_interior_iff_mem_nhds.mpr (hN.toHasBasis.mem_of_mem trivial), ⟨u, hu⟩, ?_⟩
    rintro _ ⟨d, ⟨v, hv, hd⟩, y, hy, rfl⟩
    exact hv.2 ⟨d, hd, y, hy, rfl⟩

variable [ParacompactSpace Y] [T2Space Y] [FirstCountableTopology Y]

omit [FirstCountableTopology Y] in
private theorem refine_cover (hP : ∀ s ⊆ P, IsClosed s) {𝒰 : Set (Set (Space B p₀ p₁ loose))}
    (h𝒰 : ∀ u ∈ 𝒰, IsOpen u) (hcov : ⋃₀ 𝒰 = univ) {𝒱 𝒲 : Set (Set B)}
    (h𝒱 : ∀ v ∈ 𝒱, ∃ O : Set Y, IsOpen O ∧ p₀.val ∈ O ∧
      ∃ i : 𝒰, collar B p₀ p₁ loose O v ⊆ i.val)
    (h𝒲o : ∀ w ∈ 𝒲, IsOpen w) (h𝒲 : ⋃₀ 𝒲 = univ)
    (h𝒲f : ∀ b, {w : 𝒲 | b ∈ (w : Set B)}.Finite) (h𝒲𝒱 : ∀ w ∈ 𝒲, ∃ v ∈ 𝒱, w ⊆ v) :
    ∃ ℱ : Set (Set (Space B p₀ p₁ loose)), (∀ f ∈ ℱ, IsOpen f) ∧ ⋃₀ ℱ = univ ∧
      (∀ x, {f : ℱ | x ∈ (f : Set (Space B p₀ p₁ loose))}.Finite) ∧
      (∀ f ∈ ℱ, ∃ u ∈ 𝒰, f ⊆ u) ∧ (LocallyFinite (fun w : 𝒲 ↦ (w : Set B)) →
        LocallyFinite fun f : ℱ ↦ (f : Set (Space B p₀ p₁ loose))) := by
  choose! v hv hwv using h𝒲𝒱
  choose! O hO hpO i hi using h𝒱
  have hc (w : 𝒲) : ∃ j : 𝒰, collar B p₀ p₁ loose (O (v w.val)) w.val ⊆ j.val :=
    ⟨i _ (hv _ w.property), Subset.trans
      (by rintro _ ⟨d, hd, y, hy, rfl⟩; exact ⟨d, hwv _ w.property hd, y, hy, rfl⟩)
      (hi _ (hv _ w.property))⟩
  obtain ⟨F, hFo, hF, hFu, hFp, hFl⟩ := exists_refinement B p₀ p₁ loose hP
    (u := fun i : 𝒰 ↦ i.val) (fun i ↦ h𝒰 _ i.property) (by rwa [← sUnion_eq_iUnion])
    (W := fun w : 𝒲 ↦ w.val) (fun w ↦ h𝒲o _ w.property) (by rwa [← sUnion_eq_iUnion]) h𝒲f
    (O := fun w ↦ O (v w.val)) (fun w ↦ hO _ (hv _ w.property))
    (fun w ↦ hpO _ (hv _ w.property)) hc
  refine ⟨range F, forall_mem_range.mpr hFo, by rwa [sUnion_range], fun x ↦ ?_,
    forall_mem_range.mpr fun k ↦ ?_, fun h ↦ (hFl h).on_range⟩
  · refine ((hFp x).image fun k ↦ (⟨F k, mem_range_self k⟩ : range F)).subset ?_
    rintro ⟨_, k, rfl⟩ hk
    exact ⟨k, hk, rfl⟩
  · obtain ⟨j, hj⟩ := hFu k
    exact ⟨j, j.property, hj⟩

/-- A bouquet is metacompact if and only if its base is. -/
theorem metacompactSpace_iff (hP : ∀ s ⊆ P, IsClosed s) :
    MetacompactSpace (Space B p₀ p₁ loose) ↔ MetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p₀ p₁ loose hP).metacompactSpace, fun h ↦ ⟨?_⟩⟩
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, -, h𝒱o, h𝒱, hc⟩ := exists_base_cover B p₀ p₁ loose 𝒰 h𝒰 hcov
  obtain ⟨𝒲, h𝒲o, h𝒲, h𝒲f, h𝒲𝒱⟩ := h.pointFinite_refinement 𝒱 h𝒱o h𝒱
  obtain ⟨ℱ, ho, h, hf, hu, -⟩ := refine_cover B p₀ p₁ loose hP h𝒰 hcov hc h𝒲o h𝒲 h𝒲f h𝒲𝒱
  exact ⟨ℱ, ho, h, hf, hu⟩

/-- A bouquet is countably metacompact if and only if its base is. -/
theorem countablyMetacompactSpace_iff (hP : ∀ s ⊆ P, IsClosed s) :
    CountablyMetacompactSpace (Space B p₀ p₁ loose) ↔ CountablyMetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p₀ p₁ loose hP).countablyMetacompactSpace,
    fun h ↦ ⟨?_⟩⟩
  intro 𝒰 h𝒰c h𝒰 hcov
  obtain ⟨𝒱, h𝒱c, h𝒱o, h𝒱, hc⟩ := exists_base_cover B p₀ p₁ loose 𝒰 h𝒰 hcov
  obtain ⟨𝒲, h𝒲o, h𝒲, h𝒲f, h𝒲𝒱⟩ := h.pointFinite_refinement 𝒱 (h𝒱c h𝒰c) h𝒱o h𝒱
  obtain ⟨ℱ, ho, h, hf, hu, -⟩ := refine_cover B p₀ p₁ loose hP h𝒰 hcov hc h𝒲o h𝒲 h𝒲f h𝒲𝒱
  exact ⟨ℱ, ho, h, hf, hu⟩

/-- A bouquet is countably paracompact if and only if its base is. -/
theorem countablyParacompactSpace_iff (hP : ∀ s ⊆ P, IsClosed s) :
    CountablyParacompactSpace (Space B p₀ p₁ loose) ↔ CountablyParacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p₀ p₁ loose hP).countablyParacompactSpace,
    fun h ↦ ⟨?_⟩⟩
  intro 𝒰 h𝒰c h𝒰 hcov
  obtain ⟨𝒱, h𝒱c, h𝒱o, h𝒱, hc⟩ := exists_base_cover B p₀ p₁ loose 𝒰 h𝒰 hcov
  obtain ⟨𝒲, h𝒲o, h𝒲, h𝒲f, h𝒲𝒱⟩ := h.locallyFinite_refinement 𝒱 (h𝒱c h𝒰c) h𝒱o h𝒱
  obtain ⟨ℱ, ho, h, -, hu, hl⟩ :=
    refine_cover B p₀ p₁ loose hP h𝒰 hcov hc h𝒲o h𝒲 h𝒲f.point_finite h𝒲𝒱
  exact ⟨ℱ, ho, h, hl h𝒲f, hu⟩

end TopologyByExample.SharpBouquet

namespace TopologyByExample.MetricBridge

open FanBridgeTree BiconnectedBridge FanTests PrunedFan LiphamBouquet SharpBouquet

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]
variable (loose : Bool) (B : Type*) [TopologicalSpace B]

omit [Scale A] in
private theorem plain_surjective [Nonempty B] :
    ∃ f : PlainOver (A := A) loose B → MetricBridge.Space A, Continuous f ∧ Function.Surjective f :=
  ⟨_, continuous_project B (port (ports (A := A))) (secondPort (ports (A := A))) loose,
    fun y ↦ ⟨_, project_copy B (port (ports (A := A))) (secondPort (ports (A := A))) loose
      (Classical.arbitrary B) y⟩⟩

private theorem extra_surjective [Nonempty B] :
    ∃ f : ExtraOver (A := A) loose B → MetricBridge.Space A,
      Continuous f ∧ Function.Surjective f := by
  let F := FanDecoration.frame (row (A := A))
  refine ⟨_, (FanDecoration.continuous_fold (row (A := A))).comp
    (continuous_project B (port F) (secondPort F) loose), fun y ↦
      ⟨copy B (port F) (secondPort F) loose (Classical.arbitrary B) (ApexWedge.left y), ?_⟩⟩
  rw [Function.comp_apply, project_copy]
  rfl

omit [Scale A] in
private theorem not_ccc_model : ¬∀ S : Set (Set (MetricBridge.Space A)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ notLindelof (A := A) (lindelofSpace_of_paracompactSpace_of_ccc h)

omit [Scale A] in
private theorem not_pseudocompact_model : ¬PseudocompactSpace (MetricBridge.Space A) := fun _ ↦ by
  let := compactSpace_of_pseudocompact_metacompact (X := MetricBridge.Space A)
  exact notLindelof (A := A) inferInstance

omit [Scale A] in
/-- Metacompactness of a plain bridge bouquet is that of its base. -/
theorem plain_metacompactSpace_iff :
    MetacompactSpace (PlainOver (A := A) loose B) ↔
      MetacompactSpace B :=
  SharpBouquet.metacompactSpace_iff B _ _ loose (ports (A := A)).closed

omit [Scale A] in
/-- Countable metacompactness of a plain bridge bouquet is that of its base. -/
theorem plain_countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (PlainOver (A := A) loose B) ↔
      CountablyMetacompactSpace B :=
  SharpBouquet.countablyMetacompactSpace_iff B _ _ loose (ports (A := A)).closed

omit [Scale A] in
/-- Countable paracompactness of a plain bridge bouquet is that of its base. -/
theorem plain_countablyParacompactSpace_iff :
    CountablyParacompactSpace (PlainOver (A := A) loose B) ↔
      CountablyParacompactSpace B :=
  SharpBouquet.countablyParacompactSpace_iff B _ _ loose (ports (A := A)).closed

omit [Scale A] in
/-- For a nonempty base, a plain bridge bouquet is not pseudocompact. -/
theorem plain_not_pseudocompactSpace [Nonempty B] :
    ¬PseudocompactSpace (PlainOver (A := A) loose B) := fun _ ↦ by
  obtain ⟨f, hf, hs⟩ := plain_surjective (A := A) loose B
  exact not_pseudocompact_model (.of_surjective hf hs)

omit [Scale A] in
/-- For a nonempty base, a plain bridge bouquet does not satisfy the countable chain condition. -/
theorem plain_not_countableChainCondition [Nonempty B] :
    ¬∀ S : Set (Set (PlainOver (A := A) loose B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hf, hs⟩ := plain_surjective (A := A) loose B
  exact not_countableChainCondition_of_surjective hf hs not_ccc_model

/-- Metacompactness of a decorated bridge bouquet is that of its base. -/
theorem extra_metacompactSpace_iff :
    MetacompactSpace (ExtraOver (A := A) loose B) ↔
      MetacompactSpace B := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.metacompactSpace_iff B _ _ loose
    (FanDecoration.frame (row (A := A))).closed

/-- Countable metacompactness of a decorated bridge bouquet is that of its base. -/
theorem extra_countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (ExtraOver (A := A) loose B) ↔
      CountablyMetacompactSpace B := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.countablyMetacompactSpace_iff B _ _ loose
    (FanDecoration.frame (row (A := A))).closed

/-- Countable paracompactness of a decorated bridge bouquet is that of its base. -/
theorem extra_countablyParacompactSpace_iff :
    CountablyParacompactSpace (ExtraOver (A := A) loose B) ↔
      CountablyParacompactSpace B := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.countablyParacompactSpace_iff B _ _ loose
    (FanDecoration.frame (row (A := A))).closed

/-- For a nonempty base, a decorated bridge bouquet is not pseudocompact. -/
theorem extra_not_pseudocompactSpace [Nonempty B] :
    ¬PseudocompactSpace (ExtraOver (A := A) loose B) := fun _ ↦ by
  obtain ⟨f, hf, hs⟩ := extra_surjective (A := A) loose B
  exact not_pseudocompact_model (.of_surjective hf hs)

/-- For a nonempty base, a decorated bridge bouquet does not satisfy the countable chain
condition. -/
theorem extra_not_countableChainCondition [Nonempty B] :
    ¬∀ S : Set (Set (ExtraOver (A := A) loose B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hf, hs⟩ := extra_surjective (A := A) loose B
  exact not_countableChainCondition_of_surjective hf hs not_ccc_model

end TopologyByExample.MetricBridge
