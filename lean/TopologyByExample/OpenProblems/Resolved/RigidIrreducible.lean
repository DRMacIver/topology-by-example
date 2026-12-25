/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.Resolved.DiffuseReals
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A rigid biconnected space which is not sober

Let `C` be a set of irrational numbers with `𝔠` points in every interval. We take a maximal filter
`𝓓` of subsets of `C` with this property and a suitable ultrafilter `F` on `C` which contains all
sets `{x | n < x}`. The open sets of the space are the members `U` of `F` such that each point `x`
of `U` has a neighbourhood `V` in the line with `V ∩ D ⊆ U` for some `D` in `𝓓`, and the empty set.
Any two nonempty open sets meet, and the space is not sober. Each member of `F` contains an open
member of `F`, by the maximality of `𝓓`. It follows that a connected subset with two points belongs
to `F`, and the space is biconnected.

An autohomeomorphism of the space is a homeomorphism for the topology of the line. If `C` is chosen
such that a closed relation on the line moves fewer than `𝔠` points of `C` one-to-one to other
points of `C`, then the identity is the only one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RigidIrreducible

variable {C : Set ℝ}

/-- The part of `C` in an interval. -/
private def seg (C : Set ℝ) (p q : ℝ) : Set C := (↑) ⁻¹' Ioo p q

/-- The subsets of `C` with `𝔠` points in every interval. -/
private def Big (D : Set C) : Prop := ∀ p q : ℝ, p < q → 𝔠 ≤ #(D ∩ seg C p q : Set C)

private theorem Big.mono {D E : Set C} (h : Big D) (hDE : D ⊆ E) : Big E := fun p q hpq ↦
  (h p q hpq).trans (mk_le_mk_of_subset (inter_subset_inter_left _ hDE))

private theorem Big.nonempty {D : Set C} (h : Big D) {p q : ℝ} (hpq : p < q) :
    (D ∩ seg C p q).Nonempty := by
  rw [← nonempty_coe_sort, ← mk_ne_zero_iff]
  exact (continuum_pos.trans_le (h p q hpq)).ne'

private theorem Big.sdiff {D S : Set C} (h : Big D) (hS : #S < 𝔠) : Big (D \ S) := by
  intro p q hpq
  by_contra! hn
  have hsub : D ∩ seg C p q ⊆ (D \ S ∩ seg C p q) ∪ S := fun x hx ↦ by
    by_cases hxS : x ∈ S
    · exact Or.inr hxS
    · exact Or.inl ⟨⟨hx.1, hxS⟩, hx.2⟩
  exact ((h p q hpq).trans ((mk_le_mk_of_subset hsub).trans (mk_union_le _ _))).not_gt
    (add_lt_of_lt aleph0_le_continuum hn hS)

private theorem exists_seg_subset {x : C} {U : Set C} (hU : U ∈ 𝓝 x) {p q : ℝ}
    (hx : x ∈ seg C p q) : ∃ p' q', p ≤ p' ∧ q' ≤ q ∧ x ∈ seg C p' q' ∧ seg C p' q' ⊆ U := by
  rw [nhds_subtype_eq_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  obtain ⟨a, b, hab, hV'⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV
  refine ⟨max p a, min q b, le_max_left _ _, min_le_left _ _,
    ⟨max_lt hx.1 hab.1, lt_min hx.2 hab.2⟩, fun y hy ↦ hVU (hV' ?_)⟩
  exact ⟨(le_max_right _ _).trans_lt hy.1, hy.2.trans_le (min_le_right _ _)⟩

private theorem seg_mem_nhds {x : C} {p q : ℝ} (hx : x ∈ seg C p q) : seg C p q ∈ 𝓝 x :=
  (isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds hx

/-! ### The filter and the ultrafilter -/

/-- There is a maximal filter of big sets. -/
private theorem exists_filter (hC : Big (univ : Set C)) : ∃ 𝓓 : Filter C, (∀ D ∈ 𝓓, Big D) ∧
    ∀ E : Set C, (∀ D ∈ 𝓓, Big (D ∩ E)) → E ∈ 𝓓 := by
  obtain ⟨m, -, hm⟩ := zorn_le_nonempty₀
    {f : (Filter C)ᵒᵈ | ∀ D ∈ OrderDual.ofDual f, Big D} (fun c hc hch y hy ↦ by
      let s : Set (Filter C) := OrderDual.toDual ⁻¹' c
      have hdir : DirectedOn (· ≥ ·) s := fun f hf g hg ↦ by
        rcases hch.total (x := OrderDual.toDual f) (y := OrderDual.toDual g) hf hg with h | h
        · exact ⟨g, hg, h, le_rfl⟩
        · exact ⟨f, hf, le_rfl, h⟩
      refine ⟨OrderDual.toDual (sInf s), fun D hD ↦ ?_, fun z hz ↦ ?_⟩
      · have hD : D ∈ ⨅ f ∈ s, f := sInf_eq_iInf (s := s) ▸ hD
        obtain ⟨f, hf, hDf⟩ := (mem_biInf_of_directed hdir ⟨OrderDual.ofDual y, hy⟩).mp hD
        exact hc hf D hDf
      · exact sInf_le (a := OrderDual.ofDual z) hz)
    (OrderDual.toDual (𝓟 univ)) (fun D hD ↦ hC.mono (mem_principal.mp hD))
  refine ⟨OrderDual.ofDual m, hm.prop, fun E hE ↦ ?_⟩
  have h : ∀ D ∈ OrderDual.ofDual m ⊓ 𝓟 E, Big D := fun D hD ↦ by
    have h1 := mem_inf_principal.mp hD
    exact (hE _ h1).mono fun x hx ↦ hx.1 hx.2
  have h2 : OrderDual.ofDual m ≤ OrderDual.ofDual m ⊓ 𝓟 E :=
    hm.le_of_ge (y := OrderDual.toDual (OrderDual.ofDual m ⊓ 𝓟 E)) h
      (inf_le_left : OrderDual.ofDual m ⊓ 𝓟 E ≤ OrderDual.ofDual m)
  exact h2 (mem_inf_of_right (mem_principal_self E))

section Maximal

variable {𝓓 : Filter C} (hbig : ∀ D ∈ 𝓓, Big D) (hmax : ∀ E : Set C, (∀ D ∈ 𝓓, Big (D ∩ E)) → E ∈ 𝓓)

private theorem exists_of_mem {x : C} {A : Set C} (hA : A ∈ 𝓝 x ⊓ 𝓓) {p q : ℝ}
    (hx : x ∈ seg C p q) : ∃ p' q', p ≤ p' ∧ q' ≤ q ∧ x ∈ seg C p' q' ∧
      ∃ D ∈ 𝓓, seg C p' q' ∩ D ⊆ A := by
  obtain ⟨U, hU, D, hD, rfl⟩ := mem_inf_iff.mp hA
  obtain ⟨p', q', hp, hq, hx', h⟩ := exists_seg_subset hU hx
  exact ⟨p', q', hp, hq, hx', D, hD, inter_subset_inter_left _ h⟩

private theorem mem_of_subset {x : C} {A D : Set C} {p q : ℝ} (hx : x ∈ seg C p q) (hD : D ∈ 𝓓)
    (h : seg C p q ∩ D ⊆ A) : A ∈ 𝓝 x ⊓ 𝓓 :=
  mem_of_superset (inter_mem_inf (seg_mem_nhds hx) hD) h

include hbig in
private theorem neBot (x : C) : NeBot (𝓝 x ⊓ 𝓓) := by
  refine neBot_iff.mpr fun h ↦ ?_
  have h0 : (∅ : Set C) ∈ 𝓝 x ⊓ 𝓓 := h ▸ mem_bot
  obtain ⟨p, q, -, -, hx, D, hD, hs⟩ := exists_of_mem h0 (p := x.val - 1) (q := x.val + 1)
    ⟨by linarith, by linarith⟩
  obtain ⟨y, hyD, hy⟩ := (hbig D hD).nonempty (hx.1.trans hx.2)
  exact hs ⟨hy, hyD⟩

include hbig hmax in
/-- Each set or its complement is large near some point of each interval. -/
private theorem exists_decided (A : Set C) {p q : ℝ} (hpq : p < q) :
    ∃ x ∈ seg C p q, A ∈ 𝓝 x ⊓ 𝓓 ∨ Aᶜ ∈ 𝓝 x ⊓ 𝓓 := by
  by_contra! h
  have key (B : Set C) (hB : ∀ x ∈ seg C p q, Bᶜ ∉ 𝓝 x ⊓ 𝓓) : B ∪ (seg C p q)ᶜ ∈ 𝓓 := by
    refine hmax _ fun D hD p' q' hpq' ↦ ?_
    by_cases hrs : max p p' < min q q'
    · have h1 : 𝔠 ≤ #(D ∩ B ∩ seg C (max p p') (min q q') : Set C) := by
        by_contra! hn
        have h2 : (D ∩ B ∩ seg C (max p p') (min q q'))ᶜ ∈ 𝓓 :=
          hmax _ fun D' hD' ↦ (hbig D' hD').sdiff hn
        obtain ⟨x, -, hx⟩ := (hbig D hD).nonempty hrs
        refine hB x ⟨(le_max_left _ _).trans_lt hx.1, hx.2.trans_le (min_le_left _ _)⟩ ?_
        exact mem_of_subset hx (inter_mem hD h2) fun y hy hyB ↦ hy.2.2 ⟨⟨hy.2.1, hyB⟩, hy.1⟩
      refine h1.trans (mk_le_mk_of_subset ?_)
      rintro y ⟨⟨hyD, hyB⟩, hy⟩
      exact ⟨⟨hyD, Or.inl hyB⟩, (le_max_right _ _).trans_lt hy.1,
        hy.2.trans_le (min_le_right _ _)⟩
    · refine (hbig D hD p' q' hpq').trans (mk_le_mk_of_subset ?_)
      rintro y ⟨hyD, hy⟩
      refine ⟨⟨hyD, Or.inr fun hy' ↦ hrs ?_⟩, hy⟩
      exact (max_lt hy'.1 hy.1).trans (lt_min hy'.2 hy.2)
  have h1 := key A fun x hx ↦ (h x hx).2
  have h2 := key Aᶜ fun x hx ↦ by rw [compl_compl]; exact (h x hx).1
  obtain ⟨x, ⟨hx1, hx2⟩, hx⟩ := (hbig _ (inter_mem h1 h2)).nonempty hpq
  exact (hx2.resolve_right fun h ↦ h hx) (hx1.resolve_right fun h ↦ h hx)

/-- The sets which contain an interval in each interval beyond some point. -/
private def denseFilter (C : Set ℝ) : Filter C where
  sets := {S | ∃ n : ℝ, ∀ p q, n ≤ p → p < q → ∃ p' q', p ≤ p' ∧ p' < q' ∧ q' ≤ q ∧ seg C p' q' ⊆ S}
  univ_sets := ⟨0, fun p q _ h ↦ ⟨p, q, le_rfl, h, le_rfl, subset_univ _⟩⟩
  sets_of_superset := by
    rintro S T ⟨n, hn⟩ hST
    refine ⟨n, fun p q h h' ↦ ?_⟩
    obtain ⟨p', q', h1, h2, h3, h4⟩ := hn p q h h'
    exact ⟨p', q', h1, h2, h3, h4.trans hST⟩
  inter_sets := by
    rintro S T ⟨n, hn⟩ ⟨m, hm⟩
    refine ⟨max n m, fun p q h h' ↦ ?_⟩
    obtain ⟨p', q', h1, h2, h3, h4⟩ := hn p q ((le_max_left _ _).trans h) h'
    obtain ⟨r, s, h5, h6, h7, h8⟩ := hm p' q' (((le_max_right _ _).trans h).trans h1) h2
    refine ⟨r, s, h1.trans h5, h6, h7.trans h3, subset_inter ?_ h8⟩
    exact fun y hy ↦ h4 ⟨h5.trans_lt hy.1, hy.2.trans_le h7⟩

include hbig hmax in
/-- An ultrafilter with a base of open sets. -/
private theorem exists_ultrafilter : ∃ F : Ultrafilter C, (∀ n : ℝ, {x : C | n < x.val} ∈ F) ∧
    ∀ A ∈ F, ∃ P ∈ F, P ⊆ A ∧ ∀ x ∈ P, P ∈ 𝓝 x ⊓ 𝓓 := by
  have hne : NeBot (𝓓 ⊓ denseFilter C) := by
    refine inf_neBot_iff.mpr ?_
    rintro D hD S ⟨n, hn⟩
    obtain ⟨p, q, -, hpq, -, hS⟩ := hn n (n + 1) le_rfl (by linarith)
    obtain ⟨x, hxD, hx⟩ := (hbig D hD).nonempty hpq
    exact ⟨x, hxD, hS hx⟩
  let F := Ultrafilter.of (𝓓 ⊓ denseFilter C)
  have hF𝓓 {D : Set C} (hD : D ∈ 𝓓) : D ∈ F := Ultrafilter.of_le _ (mem_inf_of_left hD)
  have hFd {D : Set C} (hD : D ∈ denseFilter C) : D ∈ F :=
    Ultrafilter.of_le _ (mem_inf_of_right hD)
  refine ⟨F, fun n ↦ hFd ⟨n, fun p q hp hpq ↦
    ⟨p, q, le_rfl, hpq, le_rfl, fun y hy ↦ hp.trans_lt hy.1⟩⟩, fun A hA ↦ ?_⟩
  have hdec : {x | A ∈ 𝓝 x ⊓ 𝓓} ∪ {x | Aᶜ ∈ 𝓝 x ⊓ 𝓓} ∈ F := by
    refine hFd ⟨0, fun p q _ hpq ↦ ?_⟩
    obtain ⟨x, hx, h | h⟩ := exists_decided hbig hmax A hpq
    · obtain ⟨p', q', h1, h2, h3, D, hD, h4⟩ := exists_of_mem h hx
      exact ⟨p', q', h1, h3.1.trans h3.2, h2, fun y hy ↦ Or.inl (mem_of_subset hy hD h4)⟩
    · obtain ⟨p', q', h1, h2, h3, D, hD, h4⟩ := exists_of_mem h hx
      exact ⟨p', q', h1, h3.1.trans h3.2, h2, fun y hy ↦ Or.inr (mem_of_subset hy hD h4)⟩
  have hO : {x | A ∈ 𝓝 x ⊓ 𝓓} ∈ F := by
    refine (Ultrafilter.union_mem_iff.mp hdec).resolve_right fun h ↦ ?_
    have h1 : (A ∩ {x | Aᶜ ∈ 𝓝 x ⊓ 𝓓})ᶜ ∈ 𝓓 := hmax _ fun D hD p q hpq ↦ by
      by_cases hex : ∃ x ∈ seg C p q, Aᶜ ∈ 𝓝 x ⊓ 𝓓
      · obtain ⟨x, hx, hxA⟩ := hex
        obtain ⟨p', q', h1, h2, h3, D', hD', h4⟩ := exists_of_mem hxA hx
        refine (hbig _ (inter_mem hD hD') p' q' (h3.1.trans h3.2)).trans (mk_le_mk_of_subset ?_)
        rintro y ⟨⟨hyD, hyD'⟩, hy⟩
        exact ⟨⟨hyD, fun hyA ↦ h4 ⟨hy, hyD'⟩ hyA.1⟩, h1.trans_lt hy.1, hy.2.trans_le h2⟩
      · refine (hbig D hD p q hpq).trans (mk_le_mk_of_subset ?_)
        exact fun y hy ↦ ⟨⟨hy.1, fun hyA ↦ hex ⟨y, hy.2, hyA.2⟩⟩, hy.2⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp (hF𝓓 h1) (inter_mem hA h)
  refine ⟨A ∩ {x | A ∈ 𝓝 x ⊓ 𝓓}, inter_mem hA hO, inter_subset_left, fun x hx ↦ ?_⟩
  refine inter_mem hx.2 ?_
  obtain ⟨p', q', h1, h2, h3, D, hD, h4⟩ := exists_of_mem hx.2 (p := x.val - 1) (q := x.val + 1)
    ⟨by linarith, by linarith⟩
  exact mem_of_superset (mem_inf_of_left (seg_mem_nhds h3)) fun y hy ↦ mem_of_subset hy hD h4

end Maximal

/-! ### The space -/

/-- The filter and the ultrafilter which define the space. -/
private structure Data (C : Set ℝ) where
  /-- The filter of big sets. -/
  D : Filter C
  /-- The ultrafilter of the nonempty open sets. -/
  F : Ultrafilter C
  big : ∀ S ∈ D, Big S
  beyond : ∀ n : ℝ, {x : C | n < x.val} ∈ F
  base : ∀ A ∈ F, ∃ P ∈ F, P ⊆ A ∧ ∀ x ∈ P, P ∈ 𝓝 x ⊓ D
  irrational : ∀ x ∈ C, Irrational x

variable (d : Data C)

/-- The set `C` with the topology given by the two filters. -/
private def Space (_d : Data C) : Type := C

/-- The open sets, as subsets of `C`. -/
private def Open (U : Set C) : Prop := (U.Nonempty → U ∈ d.F) ∧ ∀ x ∈ U, U ∈ 𝓝 x ⊓ d.D

private instance : TopologicalSpace (Space d) where
  IsOpen U := Open d U
  isOpen_univ := ⟨fun _ ↦ univ_mem, fun _ _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := ⟨fun ⟨x, hx⟩ ↦ inter_mem (hU.1 ⟨x, hx.1⟩) (hV.1 ⟨x, hx.2⟩),
    fun x hx ↦ inter_mem (hU.2 x hx.1) (hV.2 x hx.2)⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, ?_⟩
    · rintro ⟨x, U, hU, hx⟩
      exact mem_of_superset ((h𝒰 U hU).1 ⟨x, hx⟩) (subset_sUnion_of_mem hU)
    · rintro x ⟨U, hU, hx⟩
      exact mem_of_superset ((h𝒰 U hU).2 x hx) (subset_sUnion_of_mem hU)

private theorem isOpen_iff {U : Set C} : IsOpen (X := Space d) U ↔ Open d U := Iff.rfl

private theorem isOpen_of {U : Set C} (hU : U ∈ d.F) (h : ∀ x ∈ U, U ∈ 𝓝 x ⊓ d.D) :
    IsOpen (X := Space d) U := ⟨fun _ ↦ hU, h⟩

/-- The union of an open member of the ultrafilter and an open subset of the line is open. -/
private theorem isOpen_union {P V : Set C} (hP : P ∈ d.F) (hP' : ∀ x ∈ P, P ∈ 𝓝 x ⊓ d.D)
    (hV : IsOpen V) : IsOpen (X := Space d) (P ∪ V) := by
  refine isOpen_of d (mem_of_superset hP subset_union_left) fun x hx ↦ ?_
  rcases hx with hx | hx
  · exact mem_of_superset (hP' x hx) subset_union_left
  · exact mem_of_superset (mem_inf_of_left (hV.mem_nhds hx)) subset_union_right

private theorem isOpen_lt (n : ℝ) : IsOpen {x : C | n < x.val} :=
  isOpen_Ioi.preimage continuous_subtypeVal

private theorem isOpen_gt (n : ℝ) : IsOpen {x : C | x.val < n} :=
  isOpen_Iio.preimage continuous_subtypeVal

private instance : PreirreducibleSpace (Space d) where
  isPreirreducible_univ U V hU hV := by
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨z, hz⟩ := Ultrafilter.nonempty_of_mem (inter_mem
      (((isOpen_iff d).mp hU).1 ⟨x, hx⟩) (((isOpen_iff d).mp hV).1 ⟨y, hy⟩))
    exact ⟨z, mem_univ z, hz⟩

/-- A preconnected set outside the ultrafilter has at most one point. -/
private theorem subsingleton_of_notMem {S : Set (Space d)} (hS : IsPreconnected S)
    (hSF : (S : Set C) ∉ d.F) : S.Subsingleton := by
  have key (x : C) (hx : x ∈ (S : Set C)) (y : C) (hy : y ∈ (S : Set C)) : ¬ x.val < y.val := by
    intro hxy
    obtain ⟨r, hxr, hry⟩ := exists_rat_btwn hxy
    obtain ⟨P, hP, hPS, hPo⟩ := d.base _ (Ultrafilter.compl_mem_iff_notMem.mpr hSF)
    obtain ⟨z, hzS, hz1, hz2⟩ := hS _ _ (isOpen_union d hP hPo (isOpen_gt r))
      (isOpen_union d hP hPo (isOpen_lt r)) (fun (z : C) _ ↦ by
        rcases lt_or_gt_of_ne (fun h ↦ d.irrational z.val z.property ⟨r, h.symm⟩ :
          z.val ≠ (r : ℝ)) with h | h
        · exact Or.inl (Or.inr h)
        · exact Or.inr (Or.inr h))
      ⟨x, hx, Or.inr hxr⟩ ⟨y, hy, Or.inr hry⟩
    have h1 : (show C from z).val < (r : ℝ) := hz1.resolve_left fun h ↦ hPS h hzS
    have h2 : (r : ℝ) < (show C from z).val := hz2.resolve_left fun h ↦ hPS h hzS
    exact lt_asymm h1 h2
  intro x hx y hy
  exact Subtype.ext (le_antisymm (not_lt.mp (key y hy x hx)) (not_lt.mp (key x hx y hy)))

private theorem biconnectedSpace : BiconnectedSpace (Space d) where
  isPreconnected_univ := (PreirreducibleSpace.isPreirreducible_univ).isPreconnected
  partition_subsingleton s t hs ht hd _ := by
    by_cases h : (s : Set C) ∈ d.F
    · refine Or.inr (subsingleton_of_notMem d ht fun h' ↦ ?_)
      obtain ⟨x, hx, hx'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h h')
      exact disjoint_left.mp hd hx hx'
    · exact Or.inl (subsingleton_of_notMem d hs h)

private theorem not_soberSpace : ¬ SoberSpace (Space d) := by
  intro _
  obtain ⟨x, -⟩ := Ultrafilter.nonempty_of_mem (d.beyond 0)
  obtain ⟨g, hg⟩ := QuasiSober.sober (S := (univ : Set (Space d)))
    ⟨⟨x, mem_univ x⟩, PreirreducibleSpace.isPreirreducible_univ⟩ isClosed_univ
  obtain ⟨b, hb⟩ := Ultrafilter.nonempty_of_mem (d.beyond (show C from g).val)
  have hspec : g ⤳ (b : Space d) := specializes_iff_mem_closure.mpr (hg.symm ▸ mem_univ _)
  have ho : IsOpen (X := Space d) {y : C | (show C from g).val < y.val} :=
    isOpen_of d (d.beyond _) fun y hy ↦ mem_inf_of_left ((isOpen_lt _).mem_nhds hy)
  exact lt_irrefl _ (show (show C from g).val < (show C from g).val from hspec.mem_open ho hb)

/-! ### Autohomeomorphisms -/

/-- The underlying map of an autohomeomorphism. -/
private def under (h : Space d ≃ₜ Space d) : C → C := h

private theorem preimage_mem (h : Space d ≃ₜ Space d) {A : Set C} (hA : A ∈ d.F) :
    under d h ⁻¹' A ∈ d.F := by
  obtain ⟨P, hP, hPA, hPo⟩ := d.base A hA
  have ho : Open d (under d h ⁻¹' P) :=
    (isOpen_iff d).mp ((isOpen_of d hP hPo).preimage h.continuous)
  obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem hP
  have hx' : under d h (under d h.symm x) = x := h.apply_symm_apply x
  exact mem_of_superset (ho.1 ⟨under d h.symm x, by rwa [mem_preimage, hx']⟩) (preimage_mono hPA)

/-- An autohomeomorphism is continuous along the filter `𝓓`. -/
private theorem tendsto_under (h : Space d ≃ₜ Space d) (x : C) :
    Tendsto (under d h) (𝓝 x ⊓ d.D) (𝓝 (under d h x)) := by
  intro V hV
  obtain ⟨V₀, hV₀, hVo, hyV⟩ := mem_nhds_iff.mp hV
  set y := under d h x
  have hpre {U : Set C} (hU : IsOpen (X := Space d) U) (hyU : y ∈ U) :
      under d h ⁻¹' U ∈ 𝓝 x ⊓ d.D := ((isOpen_iff d).mp (hU.preimage h.continuous)).2 x hyU
  let T : Set C := {z | y.val + 1 < (under d h z).val ∧ z.val ≤ x.val + 1}
  have hT : (under d h '' T) ∉ d.F := fun hT ↦ by
    have h1 := preimage_mem d h hT
    have h2 : under d h ⁻¹' (under d h '' T) = T := preimage_image_eq _ h.injective
    rw [h2] at h1
    obtain ⟨z, hz, hz'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 (d.beyond (x.val + 1)))
    exact hz.2.not_gt hz'
  obtain ⟨Q, hQ, hQT, hQo⟩ := d.base _ (Ultrafilter.compl_mem_iff_notMem.mpr hT)
  have h1 := hpre (isOpen_union d (d.beyond (y.val + 1))
    (fun z hz ↦ mem_inf_of_left ((isOpen_lt _).mem_nhds hz)) hVo) (Or.inr hyV)
  have h2 := hpre (isOpen_union d hQ hQo (isOpen_gt (y.val + 1)))
    (Or.inr (show y.val < y.val + 1 by linarith))
  have h3 : {z : C | z.val < x.val + 1} ∈ 𝓝 x ⊓ d.D :=
    mem_inf_of_left ((isOpen_gt _).mem_nhds (show x.val < x.val + 1 by linarith))
  refine mem_map.mpr (mem_of_superset (inter_mem (inter_mem h1 h2) h3) ?_)
  rintro z ⟨⟨hz1, hz2⟩, hz3⟩
  refine hV₀ (hz1.resolve_left fun hz ↦ ?_)
  have hz : y.val + 1 < (under d h z).val := hz
  rcases hz2 with hz2 | hz2
  · exact hQT hz2 ⟨z, ⟨hz, le_of_lt hz3⟩, rfl⟩
  · exact lt_asymm hz hz2

/-- An autohomeomorphism is continuous for the topology of the line. -/
private theorem continuous_under (h : Space d ≃ₜ Space d) : Continuous (under d h) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have h1 := Metric.tendsto_nhds.mp (tendsto_under d h x) (ε / 2) (half_pos hε)
  obtain ⟨p, q, -, -, hx, D, hD, hs⟩ := exists_of_mem h1 (p := x.val - 1) (q := x.val + 1)
    ⟨by linarith, by linarith⟩
  filter_upwards [seg_mem_nhds hx] with z hz
  by_contra! hn
  have h2 := Metric.tendsto_nhds.mp (tendsto_under d h z) (ε / 2) (half_pos hε)
  have := neBot d.big z
  obtain ⟨w, hw1, hw2⟩ := Filter.nonempty_of_mem (inter_mem h2 (inter_mem_inf (seg_mem_nhds hz) hD))
  have hw3 : dist (under d h w) (under d h x) < ε / 2 := hs hw2
  have hw1 : dist (under d h w) (under d h z) < ε / 2 := hw1
  have h4 := dist_triangle_left (under d h z) (under d h x) (under d h w)
  linarith

private theorem rigidSpace (hC : ∀ K : Set (ℝ × ℝ), IsClosed K →
    #{a | a ∈ C ∧ ∃ b ∈ C, b ≠ a ∧ DiffuseReals.Unique K a b} < 𝔠) : RigidSpace (Space d) := by
  refine ⟨fun h ↦ ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ : ∃ x : C, under d h x ≠ x := by
    by_contra! hid
    exact hne (Homeomorph.ext hid)
  let g : C → ℝ × ℝ := fun z ↦ (z.val, (under d h z).val)
  let K : Set (ℝ × ℝ) := closure (range g)
  have hu (z : C) : DiffuseReals.Unique K z.val (under d h z).val := by
    refine ⟨subset_closure (mem_range_self z), fun b hb ↦ ?_, fun a ha ↦ ?_⟩
    · have hL : NeBot (comap g (𝓝 (z.val, b))) := comap_neBot_iff_frequently.mpr
        (mem_closure_iff_frequently.mp hb)
      have h1 : Tendsto g (comap g (𝓝 (z.val, b))) (𝓝 (z.val, b)) := tendsto_comap
      have h2 : Tendsto (fun w : C ↦ w) (comap g (𝓝 (z.val, b))) (𝓝 z) :=
        tendsto_subtype_rng.mpr (continuous_fst.continuousAt.tendsto.comp h1)
      exact tendsto_nhds_unique (continuous_snd.continuousAt.tendsto.comp h1)
        (((continuous_subtypeVal.comp (continuous_under d h)).tendsto z).comp h2)
    · have hL : NeBot (comap g (𝓝 (a, (under d h z).val))) := comap_neBot_iff_frequently.mpr
        (mem_closure_iff_frequently.mp ha)
      have h1 : Tendsto g (comap g (𝓝 (a, (under d h z).val))) (𝓝 (a, (under d h z).val)) :=
        tendsto_comap
      have h2 : Tendsto (under d h) (comap g (𝓝 (a, (under d h z).val))) (𝓝 (under d h z)) :=
        tendsto_subtype_rng.mpr (continuous_snd.continuousAt.tendsto.comp h1)
      have h3 := ((continuous_subtypeVal.comp (continuous_under d h.symm)).tendsto
        (under d h z)).comp h2
      have h4 (w : C) : under d h.symm (under d h w) = w := h.symm_apply_apply w
      simp only [Function.comp_def, h4] at h3
      exact tendsto_nhds_unique (continuous_fst.continuousAt.tendsto.comp h1) h3
  have hopen : {z : C | under d h z ≠ z} ∈ 𝓝 x :=
    (isOpen_ne_fun (continuous_under d h) continuous_id).mem_nhds hx
  obtain ⟨p, q, -, -, hx', hs⟩ := exists_seg_subset hopen (p := x.val - 1) (q := x.val + 1)
    ⟨by linarith, by linarith⟩
  have h1 := d.big univ univ_mem p q (hx'.1.trans hx'.2)
  refine (h1.trans ?_).not_gt (hC K isClosed_closure)
  rw [← mk_image_eq (s := univ ∩ seg C p q) Subtype.val_injective]
  refine mk_le_mk_of_subset ?_
  rintro _ ⟨z, ⟨-, hz⟩, rfl⟩
  exact ⟨z.property, _, (under d h z).property, fun h' ↦ hs hz (Subtype.ext h'), hu z⟩

/-- There is a rigid biconnected space which is not sober. -/
public theorem op7899 : FrontierMined.Curated100Frontier7899 := by
  obtain ⟨C, hirr, hbig, hC⟩ := DiffuseReals.exists_diffuse
  have h0 : Big (univ : Set C) := fun p q hpq ↦ by
    refine (hbig p q hpq).trans ?_
    rw [← mk_image_eq (s := univ ∩ seg C p q) Subtype.val_injective]
    exact mk_le_mk_of_subset fun x hx ↦ ⟨⟨x, hx.1⟩, ⟨mem_univ _, hx.2⟩, rfl⟩
  obtain ⟨𝓓, hD, hmax⟩ := exists_filter h0
  obtain ⟨F, hF, hbase⟩ := exists_ultrafilter hD hmax
  let d : Data C := ⟨𝓓, F, hD, hF, hbase, hirr⟩
  exact ⟨Space d, inferInstance, biconnectedSpace d, rigidSpace d hC, not_soberSpace d⟩

end TopologyByExample.OpenProblems.Resolved.RigidIrreducible
