/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Paracompactness

/-!
# k-networks on extensions

A countable collection of traces can be supplemented by a locally finite
family of singletons to provide finite covers of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Two members whose union is a neighbourhood suffice to obtain finite covers. -/
theorem IsKNetwork.of_pairs {N : Set (Set X)}
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ A ∈ N, ∃ B ∈ N, A ∪ B ∈ 𝓝 x ∧ A ∪ B ⊆ U) :
    IsKNetwork N := by
  intro K hk U ho hku
  choose A ha B hb hn hs using fun x : K ↦ h x U (ho.mem_nhds (hku x.property))
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun x ↦ interior (A x ∪ B x))
    (fun _ ↦ isOpen_interior) fun x hx ↦ mem_iUnion.mpr
      ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr (hn ⟨x, hx⟩)⟩
  refine ⟨_, union_subset (image_subset_iff.mpr fun x _ ↦ ha x)
    (image_subset_iff.mpr fun x _ ↦ hb x),
    (F.finite_toSet.image A).union (F.finite_toSet.image B), ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hf hx)
    rcases interior_subset hx with h | h
    · exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ hi), h⟩
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hi), h⟩
  · refine sUnion_subset ?_
    rintro _ (⟨i, _, rfl⟩ | ⟨i, _, rfl⟩)
    · exact subset_union_left.trans (hs i)
    · exact subset_union_right.trans (hs i)

/-- A countable family of traces and isolated exceptions within neighbourhoods. -/
theorem SigmaLocallyFiniteKNetwork.of_traces {D : Set X} {N : Set (Set X)}
    (hc : N.Countable)
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ A ∈ N, A ⊆ Dᶜ ∧ insert x A ∈ 𝓝 x ∧
      A ⊆ U ∧ (x ∉ D → x ∈ A)) : SigmaLocallyFiniteKNetwork X := by
  let g : D → Set X := fun d ↦ {d.val}
  have hg : LocallyFinite g := by
    intro x
    obtain ⟨A, _, ha, hn, _⟩ := h x univ univ_mem
    refine ⟨_, hn, Set.Subsingleton.finite fun a ha' b hb' ↦ Subtype.ext ?_⟩
    have eq (d : D) (hd : (g d ∩ insert x A).Nonempty) : d.val = x := by
      obtain ⟨y, hy, hy'⟩ := hd
      have he : y = d.val := hy
      subst y
      exact hy'.resolve_right (fun hh ↦ ha hh d.property)
    exact (eq a ha').trans (eq b hb').symm
  obtain ⟨B, he, hf⟩ := finite_layers hc
  let C := fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set X)) n (range g) B
  refine ⟨⟨C, IsKNetwork.of_pairs fun x U hu ↦ ?_, ?_⟩⟩
  · obtain ⟨A, ha, _, hn, hs, hx⟩ := h x U hu
    rw [← he] at ha
    obtain ⟨n, ha⟩ := mem_iUnion.mp ha
    have ha' : A ∈ ⋃ n, C n := mem_iUnion.mpr ⟨n + 1, ha⟩
    by_cases hd : x ∈ D
    · refine ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self (f := g) ⟨x, hd⟩⟩, A, ha', ?_⟩
      rw [singleton_union]
      exact ⟨hn, insert_subset (mem_of_mem_nhds hu) hs⟩
    · rw [insert_eq_of_mem (hx hd)] at hn
      exact ⟨A, ha', A, ha', by rw [union_self]; exact ⟨hn, hs⟩⟩
  · rintro (_ | n)
    · exact hg.on_range
    · have : Finite (C (n + 1)) := (hf n).to_subtype
      exact locallyFinite_of_finite _

namespace PointedExtension

/-- Euclidean basic traces on the distinguished set, together with the other singletons. -/
theorem sigmaLocallyFiniteKNetwork {D : Set ℝ} :
    SigmaLocallyFiniteKNetwork (PointedExtension D) := by
  let f : PointedExtension D ≃ ℝ := toReal
  let tr := fun V : Set ℝ ↦ f ⁻¹' (D ∩ V)
  refine .of_traces (D := (f ⁻¹' D)ᶜ) ((countable_countableBasis ℝ).image tr) ?_
  intro x U hu
  obtain ⟨_, V, hv, hs⟩ := mem_nhds_iff'.mp hu
  obtain ⟨W, hw, hx, hwv⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.mp hv
  refine ⟨_, mem_image_of_mem tr hw, fun _ h ↦ not_not.mpr h.1, ?_,
    fun _ h ↦ hs ⟨h.1, hwv h.2⟩, fun h ↦ ⟨not_not.mp h, hx⟩⟩
  exact mem_nhds_iff'.mpr ⟨mem_insert _ _, W, (isBasis_countableBasis ℝ).isOpen hw
    |>.mem_nhds hx, subset_insert _ _⟩

end PointedExtension

namespace RationalExtensionPlane

/-- Rational singletons, basic traces on rational points, and all other singletons. -/
theorem sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork RationalExtensionPlane := by
  let D := toPlane ⁻¹' rationalPoints
  let tr := fun V : Set (ℝ × ℝ) ↦ toPlane ⁻¹' (rationalPoints ∩ V)
  have hc : D.Countable := countable_rationalPoints.preimage toPlane.injective
  refine .of_traces (D := Dᶜ)
    (((countable_countableBasis (ℝ × ℝ)).image tr).union (hc.image fun x ↦ ({x} : Set _))) ?_
  intro x U hu
  by_cases hd : x ∈ D
  · refine ⟨{x}, Or.inr (mem_image_of_mem _ hd), singleton_subset_iff.mpr (not_not.mpr hd),
      ?_, singleton_subset_iff.mpr (mem_of_mem_nhds hu), fun _ ↦ rfl⟩
    rw [nhds_of_mem hd]
    exact mem_insert _ _
  obtain ⟨V, hv, hs⟩ := exists_subset_of_mem_nhds hd hu
  obtain ⟨W, hw, hx, hwv⟩ := (isBasis_countableBasis (ℝ × ℝ)).mem_nhds_iff.mp hv
  refine ⟨_, Or.inl (mem_image_of_mem tr hw), fun _ h ↦ not_not.mpr h.1, ?_,
    fun _ h ↦ hs ⟨h.1, hwv h.2⟩, fun h ↦ False.elim (h hd)⟩
  refine mem_of_superset ((isOpen_preimage_insert
    ((isBasis_countableBasis _).isOpen hw) hx).mem_nhds (by simp)) ?_
  rintro y (hy | hy)
  · exact Or.inl (toPlane.injective hy)
  · exact Or.inr hy

end RationalExtensionPlane

open WithOrigins in
/-- Punctured basic intervals work simultaneously in every sheet. -/
theorem LineWithOrigins.sigmaLocallyFiniteKNetwork {I : Type*} :
    SigmaLocallyFiniteKNetwork (LineWithOrigins I) := by
  let D := range (origin : I → LineWithOrigins I)
  let tr := fun V : Set ℝ ↦ (proj : LineWithOrigins I → ℝ) ⁻¹' (V \ {0})
  refine .of_traces (D := D) ((countable_countableBasis ℝ).image tr) ?_
  intro q U hu
  obtain ⟨x, i, rfl⟩ := exists_mk q
  rw [nhds_mk] at hu
  have hz : {t : ℝ | t = 0 → x = 0} ∈ 𝓝 x := by
    by_cases h : x = 0
    · exact Filter.Eventually.of_forall fun _ _ ↦ h
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds h) fun _ hn he ↦ (hn he).elim
  obtain ⟨V, hv, hx, hs⟩ :=
    (isBasis_countableBasis ℝ).mem_nhds_iff.mp (inter_mem (mem_map.mp hu) hz)
  refine ⟨_, mem_image_of_mem tr hv, ?_, ?_, ?_, ?_⟩
  · rintro _ h ⟨j, rfl⟩
    exact h.2 rfl
  · rw [nhds_mk, mem_map]
    refine mem_of_superset (((isBasis_countableBasis ℝ).isOpen hv).mem_nhds hx) fun y hy ↦ ?_
    by_cases h : y = 0
    · subst y
      have h0 := (hs hy).2 rfl
      subst x
      exact mem_insert _ _
    · exact Or.inr ⟨hy, h⟩
  · intro y hy
    obtain ⟨t, j, rfl⟩ := exists_mk y
    rw [mk_eq_mk_of_ne (show t ≠ 0 from hy.2) j i]
    exact (hs hy.1).1
  · exact fun h ↦ ⟨hx, fun he ↦ h ⟨i, by rw [show x = 0 from he]; rfl⟩⟩

/-- Countable pseudobases provide countable k-networks. -/
theorem CountableKNetwork.of_pseudobase {N : Set (Set X)} (hc : N.Countable)
    (h : ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
      ∃ A ∈ N, K ⊆ A ∧ A ⊆ U) : CountableKNetwork X := by
  refine ⟨⟨N, hc, fun K hk U ho hs ↦ ?_⟩⟩
  obtain ⟨A, ha, hka, hau⟩ := h K hk U ho hs
  exact ⟨_, singleton_subset_iff.mpr ha, finite_singleton A, by
    rw [sUnion_singleton]; exact ⟨hka, hau⟩⟩

/-- Taking all finite unions gives a countable pseudobase. -/
theorem CountableKNetwork.pseudobase [CountableKNetwork X] :
    ∃ N : Set (Set X), N.Countable ∧
      ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
        ∃ A ∈ N, K ⊆ A ∧ A ⊆ U := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  refine ⟨_, (countable_ofPred_finite_subset hc).image sUnion, fun K hk U ho hs ↦ ?_⟩
  obtain ⟨F, hf, hfin, h⟩ := hn K hk U ho hs
  exact ⟨_, mem_image_of_mem _ (show F.Finite ∧ F ⊆ N from ⟨hfin, hf⟩), h⟩

open scoped _root_.OnePoint

/-- In a KC one-point compactification, complements of pseudobase members handle infinity. -/
theorem CountableKNetwork.onePoint [CountableKNetwork X] [KCSpace (OnePoint X)] :
    CountableKNetwork (OnePoint X) := by
  obtain ⟨N, hc, hn⟩ := pseudobase (X := X)
  let f : X → OnePoint X := (↑)
  have hr (s : Set (OnePoint X)) (h : ∞ ∉ s) : f '' (f ⁻¹' s) = s := by
    apply image_preimage_eq_of_subset
    intro x hx
    by_contra hh
    exact h ((_root_.OnePoint.notMem_range_coe_iff.mp hh) ▸ hx)
  have hp (K : Set (OnePoint X)) (hk : IsCompact K) (h : ∞ ∉ K)
      (U : Set (OnePoint X)) (ho : IsOpen U) (hs : K ⊆ U) :
      ∃ A ∈ Set.image f '' N, K ⊆ A ∧ A ⊆ U := by
    have hkp : IsCompact (f ⁻¹' K) :=
      _root_.OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [hr K h])
    obtain ⟨A, ha, hka, hau⟩ := hn _ hkp _ (ho.preimage _root_.OnePoint.continuous_coe)
      (preimage_mono hs)
    exact ⟨_, mem_image_of_mem _ ha, hr K h ▸ image_mono hka, image_subset_iff.mpr hau⟩
  have hc' := hc.image (Set.image f)
  refine .of_pseudobase (hc'.union (hc'.image (·ᶜ))) ?_
  intro K hk U ho hs
  by_cases hi : ∞ ∈ K
  · obtain ⟨A, ha, hua, hak⟩ := hp _ ho.isClosed_compl.isCompact (not_not.mpr (hs hi)) _
      (KCSpace.isClosed_of_isCompact _ hk).isOpen_compl (compl_subset_compl.mpr hs)
    exact ⟨_, Or.inr (mem_image_of_mem _ ha), subset_compl_comm.mp hak, compl_subset_comm.mp hua⟩
  · obtain ⟨A, ha, h⟩ := hp _ hk hi U ho hs
    exact ⟨A, Or.inl ha, h⟩

/-- The one-point compactification of the rationals is KC and has a countable k-network. -/
theorem OpcRationals.countableKNetwork : CountableKNetwork (OnePoint ℚ) := by
  have : CountableKNetwork ℚ := .of_secondCountable
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  exact .onePoint

/-- Finite and cofinite sets suffice when the original countable space is anticompact. -/
theorem OpcArensFort.countableKNetwork : CountableKNetwork (OnePoint ArensFort) := by
  let f : ArensFort → OnePoint ArensFort := (↑)
  have hc := (Set.Countable.ofPred_finite (α := ArensFort)).image (Set.image f)
  refine .of_pseudobase (hc.union (hc.image (·ᶜ))) ?_
  intro K hk U ho hs
  have hr (s : Set (OnePoint ArensFort)) (h : ∞ ∉ s) : f '' (f ⁻¹' s) = s := by
    apply image_preimage_eq_of_subset
    intro x hx
    by_contra hh
    exact h ((_root_.OnePoint.notMem_range_coe_iff.mp hh) ▸ hx)
  by_cases hi : ∞ ∈ U
  · have he := hr Uᶜ (not_not.mpr hi)
    have hfin := ArensFort.finite_of_isCompact
      (((_root_.OnePoint.isOpen_iff_of_mem hi).mp ho).2)
    refine ⟨U, Or.inr ⟨Uᶜ, ⟨_, hfin, he⟩, compl_compl _⟩, hs, subset_rfl⟩
  · have he := hr K (fun h ↦ hi (hs h))
    have hp : IsCompact (f ⁻¹' K) :=
      _root_.OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [he])
    exact ⟨K, Or.inl ⟨_, ArensFort.finite_of_isCompact hp, he⟩, subset_rfl, hs⟩


/-- Countable compactness makes every locally finite layer finite. -/
theorem SigmaLocallyFiniteNetwork.countable_of_countablyCompact
    [SigmaLocallyFiniteNetwork X] [CountablyCompactSpace X] : CountableNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  refine ⟨⟨_, countable_iUnion fun n ↦ ?_, hn⟩⟩
  have hc := ((hf n).finite_nonempty_of_countablyCompactSpace.image Subtype.val).countable
  refine (hc.insert ∅).mono fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with rfl | h
  · exact mem_insert _ _
  · exact Or.inr ⟨⟨s, hs⟩, h, rfl⟩

namespace RealsCocountablePoint

/-- The real part of a compact set is compact in the real line. -/
theorem compact_preimage_ofReal {K : Set RealsCocountablePoint} (hk : IsCompact K) :
    IsCompact (ofReal ⁻¹' K) := by
  refine isCompact_iff_isSeqCompact.mpr fun x hx ↦ ?_
  obtain ⟨L, -, φ, hφ, hL⟩ :=
    (isCompact_Icc (a := -(Real.pi / 2)) (b := Real.pi / 2)).tendsto_subseq
      (x := Real.arctan ∘ x) fun n ↦ Ioo_subset_Icc_self (Real.arctan_mem_Ioo (x n))
  let C : Set ℝ := Real.arctan ⁻¹' insert L (range (Real.arctan ∘ x ∘ φ))
  have hCc : IsClosed C := hL.isCompact_insert_range.isClosed.preimage Real.continuous_arctan
  have hCn : C.Countable := ((countable_range _).insert L).preimage Real.arctan_injective
  have hck : IsCompact (C ∩ ofReal ⁻¹' K) := by
    apply isOpenEmbedding_ofReal.isEmbedding.isCompact_iff.mpr
    rw [image_inter_preimage]
    exact hk.inter_left (isClosed_image_of_countable hCc hCn)
  obtain ⟨y, hy, ψ, hψ, ht⟩ := hck.tendsto_subseq (x := x ∘ φ)
    fun n ↦ ⟨Or.inr ⟨n, rfl⟩, hx (φ n)⟩
  exact ⟨y, hy.2, φ ∘ ψ, hφ.comp hψ, ht⟩

/-- Adjoin the extra singleton to the finite unions of a real basis. -/
theorem countableKNetwork : CountableKNetwork RealsCocountablePoint := by
  have : CountableKNetwork ℝ := .of_secondCountable
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := ℝ)
  let f := Set.image ofReal
  refine .of_pseudobase ((hc.image f).union (hc.image (fun A ↦ insert infty (f A)))) ?_
  intro K hk U ho hs
  obtain ⟨A, ha, hka, hau⟩ := hn _ (compact_preimage_ofReal hk) _ (ho.preimage continuous_ofReal)
    (preimage_mono hs)
  have hfu : f A ⊆ U := image_subset_iff.mpr hau
  by_cases hi : infty ∈ U
  · refine ⟨_, Or.inr (mem_image_of_mem _ ha), ?_, insert_subset hi hfu⟩
    intro x hx
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · exact mem_insert _ _
    · exact Or.inr ⟨y, hka hx, rfl⟩
  · refine ⟨_, Or.inl (mem_image_of_mem _ ha), ?_, hfu⟩
    intro x hx
    rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
    · exact (hi (hs hx)).elim
    · exact ⟨y, hka hx, rfl⟩

end RealsCocountablePoint

namespace ArensSpace

/-- The convergent sequence of all column limits together with finitely many columns. -/
def stage (n : ℕ) : Set ArensSpace :=
  insert top (range lim) ∪ ⋃ m ∈ Finset.range n, insert (lim m) (range (pt m))

/-- These stages are finite unions of convergent sequences with their limits. -/
theorem compact_stage (n : ℕ) : IsCompact (stage n) :=
  (tendsto_lim_top Function.injective_id).isCompact_insert_range.union
    ((Finset.range n).isCompact_biUnion fun m _ ↦
      (tendsto_pt_lim m Function.injective_id).isCompact_insert_range)

/-- Compact sets meet the isolated part of only finitely many columns. -/
theorem subset_stage {K : Set ArensSpace} (hk : IsCompact K) : ∃ n, K ⊆ stage n := by
  let M := {m | ∃ n, pt m n ∈ K}
  choose g hg using fun m : M ↦ m.property
  let D := range fun m : M ↦ pt m (g m)
  have hd : IsClosed D := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun m _ ↦ ?_, fun _ ↦ ?_⟩)
    · refine mem_cofinite.mpr (Set.Subsingleton.finite ?_)
      intro i hi j hj
      simp only [mem_compl_iff, mem_ofPred_eq, not_not, D, mem_range, pt.injEq] at hi hj
      obtain ⟨k, hk, rfl⟩ := hi
      obtain ⟨l, hl, rfl⟩ := hj
      rw [Subtype.ext (hk.trans hl.symm)]
    · exact Eventually.of_forall fun _ ↦ by simp [D]
  have hdis : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨m, rfl⟩
    exact ⟨_, isOpen_singleton_pt _ _, inter_eq_left.mpr
      (singleton_subset_iff.mpr (mem_range_self m))⟩
  have hf := (hk.of_isClosed_subset hd (range_subset_iff.mpr hg)).finite hdis
  have := hf.to_subtype
  have hb : M.Finite := by
    have hi : Function.Injective (fun m : M ↦ pt m (g m)) :=
      fun _ _ h ↦ Subtype.ext (pt.inj h).1
    exact Set.finite_coe_iff.mp (Finite.of_injective (fun m : M ↦ (⟨pt m (g m),
      mem_range_self m⟩ : D)) (fun _ _ he ↦ hi (congrArg Subtype.val he)))
  obtain ⟨N, hn⟩ := hb.bddAbove
  refine ⟨N + 1, fun x hx ↦ ?_⟩
  cases x with
  | top => exact Or.inl (mem_insert _ _)
  | lim m => exact Or.inl (Or.inr (mem_range_self m))
  | pt m n =>
    exact Or.inr (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le
      (hn (show m ∈ M from ⟨n, hx⟩))), Or.inr (mem_range_self n)⟩)

/-- The compact stages give a countable k-network on Arens space. -/
theorem countableKNetwork : CountableKNetwork ArensSpace := by
  refine .of_stages stage (fun n ↦ ?_) fun _ ↦ subset_stage
  have : CompactSpace (stage n) := isCompact_iff_compactSpace.mp (compact_stage n)
  have := scatteredSpace
  exact secondCountableTopology_of_countable_of_locallyCompact_of_t2

end ArensSpace


namespace CountableBouquet

open Collapse

/-- Compact sets in the bouquet are covered by bounded intervals in the real line. -/
theorem bounded_lift {K : Set CountableBouquet} (hk : IsCompact K) :
    ∃ n : ℕ, K ⊆ mk integerPoints '' Icc (-(n : ℝ)) n := by
  by_contra! hn
  have hex (n : ℕ) : ∃ x : ℝ, mk integerPoints x ∈ K ∧ x ∉ integerPoints ∧ (n : ℝ) < |x| := by
    obtain ⟨q, hq, hbad⟩ := not_subset.mp (hn n)
    obtain ⟨x, rfl⟩ := surjective_mk q
    refine ⟨x, hq, fun hx ↦ hbad ⟨0, ⟨by simp, by simp⟩, mk_eq_mk_of_mem ?_ hx⟩, ?_⟩
    · exact ⟨0, Int.cast_zero⟩
    · exact lt_of_not_ge fun h ↦ hbad ⟨x, abs_le.mp h, rfl⟩
  choose x hx hd hb using hex
  have ht : Tendsto (fun n ↦ |x n|) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (hb n).le) tendsto_natCast_atTop_atTop
  have hc (n : ℕ) : IsClosed (x '' Ici n) := by
    rw [show x '' Ici n = range (fun i ↦ x (n + i)) by
      ext y
      exact ⟨fun ⟨i, hi, he⟩ ↦ ⟨i - n, by simpa only [Nat.add_sub_of_le hi] using he⟩,
        fun ⟨i, hi⟩ ↦ ⟨n + i, Nat.le_add_right _ _, hi⟩⟩]
    apply isClosed_range_of_not_tendsto
    intro l φ hφ hlim
    have htop := ht.comp (tendsto_atTop_mono (fun i ↦ Nat.le_add_left (φ i) n)
      hφ.tendsto_atTop)
    obtain ⟨i, hi, hi'⟩ := ((htop.eventually (eventually_gt_atTop (|l| + 1))).and
      (hlim.abs.eventually (gt_mem_nhds (show |l| < |l| + 1 by linarith)))).exists
    exact (lt_asymm hi hi')
  obtain ⟨q, _, hq⟩ := hk.isCountablyCompact.seq_clusterPt
    (x := mk integerPoints ∘ x) (Eventually.of_forall hx)
  obtain ⟨y, rfl⟩ := surjective_mk q
  obtain ⟨n, hn⟩ := exists_nat_gt |y|
  have hmem := mapClusterPt_atTop_iff_forall_mem_closure.mp hq n
  rw [image_comp, (isClosedMap_mk isClosed_integerPoints _ (hc n)).closure_eq] at hmem
  obtain ⟨_, ⟨i, hi, rfl⟩, he⟩ := hmem
  rw [← eq_of_mk_eq_mk_of_notMem he (hd i)] at hn
  exact (not_lt_of_ge (Nat.cast_le.mpr (show n ≤ i from hi))) (lt_trans (hb i) hn)

/-- The images of finite unions of real basic sets form a countable pseudobase. -/
theorem countableKNetwork : CountableKNetwork CountableBouquet := by
  have : CountableKNetwork ℝ := .of_secondCountable
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := ℝ)
  refine .of_pseudobase (hc.image (Set.image (mk integerPoints))) ?_
  intro K hk U ho hs
  obtain ⟨n, hb⟩ := bounded_lift hk
  have hk' := (isCompact_Icc (a := -(n : ℝ)) (b := n)).inter_right
    (hk.isClosed.preimage continuous_mk)
  obtain ⟨A, ha, hka, hau⟩ := hn _ hk' _ (ho.preimage continuous_mk)
    (inter_subset_right.trans (preimage_mono hs))
  refine ⟨_, mem_image_of_mem _ ha, ?_, image_subset_iff.mpr hau⟩
  intro x hx
  obtain ⟨y, hy, rfl⟩ := hb hx
  exact mem_image_of_mem _ (hka ⟨hy, hx⟩)

end CountableBouquet


/-- Only countably many members of a locally finite family meet a Lindelöf image. -/
theorem countable_meeting_image {Y : Type*} [TopologicalSpace Y] [LindelofSpace Y]
    {f : Y → X} (hf : Continuous f) {N : Set (Set X)}
    (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    {s ∈ N | (s ∩ range f).Nonempty}.Countable := by
  choose U hu hfin using h.preimage_continuous hf
  obtain ⟨D, hd, hc⟩ := countable_cover_nhds hu
  have hcount := hd.biUnion (fun x _ ↦ (hfin x).countable)
  refine (hcount.image Subtype.val).mono ?_
  rintro s ⟨hs, _, hx, x, rfl⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, U y)
  exact ⟨⟨s, hs⟩, mem_iUnion₂.mpr ⟨y, hy, ⟨x, hx, hxy⟩⟩, rfl⟩

/-- Distinguishable compact traces on a Lindelöf image must be countable in number. -/
theorem SigmaLocallyFiniteKNetwork.countable_traces [SigmaLocallyFiniteKNetwork X]
    {Y : Type*} [TopologicalSpace Y] [LindelofSpace Y]
    {f : Y → X} (hf : Continuous f) {I : Type*} (K U : I → Set X)
    (hk : ∀ i, IsCompact (K i)) (ho : ∀ i, IsOpen (U i)) (hs : ∀ i, K i ⊆ U i)
    (hd : ∀ i j, K i ∩ range f ⊆ U j → i = j) : Countable I := by
  obtain ⟨B, hn, hb⟩ := out (X := X)
  let N := ⋃ n, {s ∈ B n | (s ∩ range f).Nonempty}
  have hc : N.Countable := countable_iUnion fun n ↦ countable_meeting_image hf (hb n)
  have he : ∀ i, ∃ F : Set (Set X), (F.Finite ∧ F ⊆ N) ∧
      K i ∩ range f ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U i := by
    intro i
    obtain ⟨F, hF, hfin, hc, hu⟩ := hn _ (hk i) _ (ho i) (hs i)
    refine ⟨F ∩ N, ⟨hfin.inter_of_left _, inter_subset_right⟩, ?_,
      (sUnion_mono inter_subset_left).trans hu⟩
    rintro x ⟨hx, hy⟩
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hc hx)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hF hs)
    exact mem_sUnion.mpr ⟨s, ⟨hs, mem_iUnion.mpr ⟨n, hn, x, hxs, hy⟩⟩, hxs⟩
  choose F hF hh hu using he
  have := (countable_ofPred_finite_subset hc).to_subtype
  exact Function.Injective.countable
    (f := fun i ↦ (⟨F i, hF i⟩ : {s | s.Finite ∧ s ⊆ N})) fun i j h ↦
      hd i j ((hh i).trans (by rw [show F i = F j from congrArg Subtype.val h]; exact hu j))

namespace EverywhereDoubledLine

/-- The chart over the unit interval has one specified hole in its lower-line trace. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork EverywhereDoubledLine := by
  intro _
  let c := fun x : unitInterval ↦ chart (pt x true)
  have : Countable unitInterval := by
    refine SigmaLocallyFiniteKNetwork.countable_traces continuous_lower
      (fun x ↦ c x '' unitInterval) (fun x ↦ range (c x))
      (fun x ↦ isCompact_Icc.image (continuous_chart _))
      (fun x ↦ (isOpenEmbedding_chart _).isOpen_range)
      (fun _ ↦ image_subset_range _ _) fun x y hs ↦ ?_
    by_contra h
    have hne : y.val ≠ x.val := fun he ↦ h (Subtype.ext he.symm)
    have hy : c x y = lower y := chart_of_ne hne
    obtain ⟨t, ht⟩ := hs (show lower y ∈ c x '' unitInterval ∩ range lower from
      ⟨⟨_, y.property, hy⟩, mem_range_self _⟩)
    have he : t = y.val := by
      simpa only [c, coord_chart, lower, coord_pt] using congrArg coord ht
    subst t
    rw [show c y y = pt y true from chart_coord (pt y true)] at ht
    cases (pt_injective.mp ht).2
  have h := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

end EverywhereDoubledLine

namespace Niemytzki

/-- Each vertical segment over an axis point approaches its own point of tangency. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork Niemytzki := by
  intro _
  have : Countable ℝ := by
    refine SigmaLocallyFiniteKNetwork.countable_traces isOpenEmbedding_ofUpper.continuous
      (fun x ↦ (fun t ↦ ofPlane (x, t)) '' Icc (0 : ℝ) 1)
      (fun x ↦ insert (axisPt x) (disc x 1))
      (fun x ↦ isCompact_Icc.image (continuous_ofPlane_vertical x))
      (fun x ↦ isOpen_insert_disc x one_pos) ?_ ?_
    · rintro x _ ⟨t, ht, rfl⟩
      rcases ht.1.eq_or_lt with rfl | hp
      · exact mem_insert _ _
      · exact Or.inr (ofPlane_mem_disc hp (by linarith [ht.2]))
    · intro y x hs
      by_contra h
      have hp : 0 < |y - x| := abs_pos.mpr (sub_ne_zero.mpr h)
      let r := min (|y - x| / 4) (|y - x| ^ 2 / (16 * 1))
      have hr : 0 < r := by unfold r; positivity
      let t := min 1 r
      have ht : 0 < t := lt_min one_pos hr
      have hm : ofPlane (y, t) ∈ disc y r :=
        ofPlane_mem_disc ht ((min_le_right _ _).trans_lt (by linarith))
      have hx := hs (show ofPlane (y, t) ∈ _ from
        ⟨⟨t, ⟨ht.le, min_le_left _ _⟩, rfl⟩, ⟨⟨(y, t), ht⟩, rfl⟩⟩)
      rcases hx with he | hd
      · rw [show ofPlane (y, t) = axisPt x from he] at hm
        exact notMem_disc_of_mem_axis (show axisPt x ∈ axis from
          by simp [axis, toPlane_axisPt]) hm
      · exact notMem_disc_of_mem_disc one_pos h hm hd
  exact Cardinal.not_countable_real (countable_univ_iff.mpr this)

end Niemytzki

end TopologyByExample
