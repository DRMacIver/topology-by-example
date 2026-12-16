/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpaceProperties.ArclessDispersion
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Separation.Connected

/-!
# Two combs made from an arcless continuum

Inside the square of the iterated radial sine continuum, take a horizontal spine and
a sequence of vertical teeth. The first comb omits the limiting tooth except at the
spine. The second retains all but one point of that tooth. Both combs are connected
and have a countable dispersion set, and neither admits nonconstant paths. Only the
second comb is locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.ArclessComb

/-- The continuum used for the spine and each tooth. -/
abbrev K := SineInsertionConstruction.Space

/-- Countable sets in the continuum have dense complements. -/
theorem dense_of_countable {s : Set K} (hs : s.Countable) : Dense sᶜ := by
  have h := dense_biInter_of_isOpen (f := fun x : K ↦ ({x} : Set K)ᶜ)
    (fun _ _ ↦ isOpen_compl_singleton) hs (fun x _ ↦ dense_compl_singleton x)
  refine h.mono fun x hx hxs ↦ ?_
  simp only [mem_iInter, mem_compl_iff, mem_singleton_iff] at hx
  exact hx x hxs rfl

/-- A countable dispersion set in the continuum. -/
def cut : Set K :=
  SpaceProperties.ArclessDispersion.hasCountableDispersionSet.exists_set.choose

/-- The chosen cuts form a countable dispersion set. -/
theorem cut_spec : cut.Countable ∧ IsTotallyDisconnected cutᶜ :=
  SpaceProperties.ArclessDispersion.hasCountableDispersionSet.exists_set.choose_spec

/-- The coordinate of the limiting tooth, chosen off the dispersion set. -/
def p : K := (dense_of_countable cut_spec.1).nonempty.choose

private theorem p_notMem : p ∉ cut :=
  (dense_of_countable cut_spec.1).nonempty.choose_spec

/-- A sequence avoiding both the limit and the cuts. -/
theorem exists_teeth :
    ∃ u : ℕ → K, (∀ n, u n ∈ (insert p cut)ᶜ) ∧ Tendsto u atTop (𝓝 p) :=
  mem_closure_iff_seq_limit.mp (dense_of_countable (cut_spec.1.insert p) p)

/-- Coordinates of the vertical teeth converging to the limiting tooth. -/
def u : ℕ → K := exists_teeth.choose

private theorem u_ne (n : ℕ) : u n ≠ p :=
  fun h ↦ exists_teeth.choose_spec.1 n (Or.inl h)

private theorem tendsto_u : Tendsto u atTop (𝓝 p) :=
  exists_teeth.choose_spec.2

/-- The compact comb with all its teeth. -/
def full : Set (K × K) := {z | z.2 = p ∨ z.1 ∈ insert p (range u)}

/-- The comb omitting the limiting tooth except where it meets the spine. -/
def deleted : Set (K × K) := {z | z.2 = p ∨ z.1 ∈ range u}

/-- The comb with just one point missing from the limiting tooth. -/
def punctured : Set (K × K) := full ∩ {(p, u 0)}ᶜ

/-- The arcless comb with the limiting tooth deleted. -/
abbrev Deleted := ↥deleted

/-- The punctured arcless comb. -/
abbrev Punctured := ↥punctured

private theorem deleted_subset : deleted ⊆ punctured := by
  intro z hz
  refine ⟨Or.imp_right (fun h ↦ Or.inr h) hz, ?_⟩
  rintro (rfl : z = (p, u 0))
  rcases hz with h | ⟨n, hn⟩
  · exact u_ne 0 h
  · exact u_ne n hn

private theorem sheet_limit (b : K) : (p, b) ∈ closure deleted :=
  mem_closure_of_tendsto (tendsto_u.prodMk_nhds tendsto_const_nhds)
    (Eventually.of_forall fun n ↦ Or.inr (mem_range_self n))

private theorem full_subset_closure : full ⊆ closure deleted := by
  rintro ⟨a, b⟩ (h | h | h)
  · exact subset_closure (Or.inl h)
  · change a = p at h
    subst a
    exact sheet_limit b
  · exact subset_closure (Or.inr h)

private theorem nontrivial_of_subset {s : Set (K × K)} (hs : deleted ⊆ s) :
    Nontrivial s :=
  ⟨⟨⟨(u 0, p), hs (Or.inl rfl)⟩, ⟨(p, p), hs (Or.inl rfl)⟩,
    fun h ↦ u_ne 0 (congrArg (fun z : s ↦ z.val.1) h)⟩⟩

instance : Nontrivial Deleted := nontrivial_of_subset Subset.rfl

instance : Nontrivial Punctured := nontrivial_of_subset deleted_subset

private def piece (n : ℕ) : Set (K × K) :=
  (univ ×ˢ {p}) ∪ ({u n} ×ˢ univ)

private theorem deleted_eq : deleted = ⋃ n, piece n := by
  ext z
  simp [deleted, piece, eq_comm, exists_or]

private theorem deleted_preconnected : IsPreconnected deleted := by
  rw [deleted_eq]
  apply isPreconnected_iUnion ⟨(p, p), mem_iInter.mpr fun _ ↦ Or.inl ⟨trivial, rfl⟩⟩
  intro n
  exact (isPreconnected_univ.prod isPreconnected_singleton).union' ⟨(u n, p),
    ⟨trivial, rfl⟩, rfl, trivial⟩ (isPreconnected_singleton.prod isPreconnected_univ)

instance : PreconnectedSpace Deleted :=
  isPreconnected_iff_preconnectedSpace.mp deleted_preconnected

instance : PreconnectedSpace Punctured :=
  isPreconnected_iff_preconnectedSpace.mp (deleted_preconnected.subset_closure
    deleted_subset (inter_subset_left.trans full_subset_closure))

instance : SigmaCompactSpace Deleted := by
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  rw [deleted_eq]
  exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦
    (isCompact_univ.prod isCompact_singleton).union (isCompact_singleton.prod isCompact_univ)

private theorem full_closed : IsClosed full :=
  (isClosed_eq continuous_snd continuous_const).union
    (tendsto_u.isCompact_insert_range.isClosed.preimage continuous_fst)

private theorem deleted_gdelta : IsGδ deleted := by
  have he : deleted = full ∩ ({z : K × K | z.1 ≠ p} ∪ {z | z.2 = p}) := by
    ext z
    simp only [deleted, full, mem_ofPred_eq, mem_inter_iff, mem_union, mem_insert_iff]
    constructor
    · rintro (h | ⟨n, hn⟩)
      · exact ⟨Or.inl h, Or.inr h⟩
      · exact ⟨Or.inr (Or.inr ⟨n, hn⟩), Or.inl (hn ▸ u_ne n)⟩
    · rintro ⟨h | h | h, h'⟩
      · exact Or.inl h
      · exact Or.inl (h'.resolve_left (fun hn ↦ hn h))
      · exact Or.inr h
  rw [he]
  exact full_closed.isGδ.inter ((isOpen_ne_fun continuous_fst continuous_const).isGδ.union
    (isClosed_eq continuous_snd continuous_const).isGδ)

instance : PolishSpace Deleted := by
  let := metrizableSpaceMetric K
  exact deleted_gdelta.polishSpace

instance : PolishSpace Punctured := by
  let := metrizableSpaceMetric K
  exact (full_closed.isGδ.inter isOpen_compl_singleton.isGδ).polishSpace

instance : LocallyCompactSpace Punctured :=
  (full_closed.isLocallyClosed.inter isOpen_compl_singleton.isLocallyClosed).locallyCompactSpace

/-- The point missing from the punctured comb lies in its closure. -/
theorem not_compactSpace : ¬CompactSpace Punctured := by
  intro hc
  have hclosed : IsClosed punctured := (isCompact_iff_compactSpace.mpr hc).isClosed
  have h := closure_minimal deleted_subset hclosed (sheet_limit (u 0))
  exact h.2 rfl

/-- At the foot of the missing tooth every neighbourhood accumulates on that tooth. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Deleted := by
  intro h
  obtain ⟨L, hc, hL⟩ := exists_compact_mem_nhds (⟨(p, p), Or.inl rfl⟩ : Deleted)
  obtain ⟨V, hV, ho, hv⟩ := mem_nhds_iff.mp hL
  obtain ⟨U, hoU, rfl⟩ := isOpen_induced_iff.mp ho
  have hp : (p, p) ∈ U := hv
  have ht : Tendsto (fun n ↦ (p, u n)) atTop (𝓝 (p, p)) :=
    tendsto_const_nhds.prodMk_nhds tendsto_u
  obtain ⟨m, hm⟩ := (ht.eventually (hoU.mem_nhds hp)).exists
  have hu : Tendsto (fun n ↦ (u n, u m)) atTop (𝓝 (p, u m)) :=
    tendsto_u.prodMk_nhds tendsto_const_nhds
  have ha : (p, u m) ∈ Subtype.val '' L := by
    apply (hc.image continuous_subtypeVal).isClosed.mem_of_tendsto hu
    filter_upwards [hu.eventually (hoU.mem_nhds hm)] with n hn
    exact ⟨⟨(u n, u m), Or.inr (mem_range_self n)⟩, hV hn, rfl⟩
  obtain ⟨z, _, hz⟩ := ha
  have hz' : (p, u m) ∈ deleted := hz ▸ z.property
  rcases hz' with he | ⟨n, hn⟩
  · exact u_ne m he
  · exact u_ne n hn

private theorem paths_constant (s : Set (K × K)) : TotallyPathDisconnectedSpace s := by
  refine ⟨fun x y h ↦ Subtype.ext (Prod.ext ?_ ?_)⟩
  · exact SineInsertionConstruction.eq_of_joined (h.map (continuous_fst.comp continuous_subtypeVal))
  · exact SineInsertionConstruction.eq_of_joined (h.map (continuous_snd.comp continuous_subtypeVal))

instance : TotallyPathDisconnectedSpace Deleted := paths_constant _

instance : TotallyPathDisconnectedSpace Punctured := paths_constant _

private theorem dispersion {s : Set (K × K)} (hs : s ⊆ full) : HasCountableDispersionSet s := by
  let D := insert p (range u)
  have hD : D.Countable := (countable_range _).insert _
  have hd : ∀ x ∈ D, x ∉ cut := by
    rintro x (rfl | ⟨n, rfl⟩)
    · exact p_notMem
    · exact fun h ↦ exists_teeth.choose_spec.1 n (Or.inr h)
  let C := (cut ×ˢ {p}) ∪ (D ×ˢ cut)
  have hC : C.Countable := (cut_spec.1.prod (countable_singleton _)).union (hD.prod cut_spec.1)
  refine ⟨Subtype.val ⁻¹' C, hC.preimage Subtype.val_injective, ?_⟩
  intro T hT hc x hx y hy
  have hxy (z : s) (hz : z ∈ T) : z.val.1 ∉ cut ∧ z.val.2 ∉ cut := by
    rcases hs z.property with h | h
    · exact ⟨fun hx ↦ hT hz (Or.inl ⟨hx, h⟩), h.symm ▸ p_notMem⟩
    · exact ⟨hd _ h, fun hy ↦ hT hz (Or.inr ⟨h, hy⟩)⟩
  apply Subtype.ext
  apply Prod.ext
  · refine cut_spec.2 ((fun z : s ↦ z.val.1) '' T) ?_
      (hc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    rintro _ ⟨z, hz, rfl⟩
    exact (hxy z hz).1
  · refine cut_spec.2 ((fun z : s ↦ z.val.2) '' T) ?_
      (hc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    rintro _ ⟨z, hz, rfl⟩
    exact (hxy z hz).2

instance : HasCountableDispersionSet Deleted :=
  dispersion (deleted_subset.trans inter_subset_left)

instance : HasCountableDispersionSet Punctured := dispersion inter_subset_left

end TopologyByExample.ArclessComb
