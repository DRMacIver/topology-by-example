/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Admissions
import TopologyByExample.OpenProblems.Resolved.NovakCountableExtent
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.Spaces.NovakNormalReduction
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Cardinals.TinyBundle006

/-!
# Two extents for the square and the countable power of Novák's space

The points in Novák's construction can be selected so that the square and the countable power of
the space both have countable extent, and also so that both have extent `𝔠`.

For the second selection let `τ` be the involution of `ℕ` which interchanges `4 n` and `4 n + 2`
and fixes the odd numbers. We start with `𝔠` nonprincipal ultrafilters `d i`, one for each member
of an almost disjoint family of subsets of the multiples of four, and their images under `τ`, and
let no other pair of selected points be interchanged by `τ`. The points `(d i, τ (d i))` then form
a closed discrete subset of the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Cardinal Filter Topology
open TopologyByExample.NovakAccumulation TopologyByExample.NovakInvolution

namespace TopologyByExample.OpenProblems.Resolved.NovakTwoExtents

open NovakMatching NovakCountableExtent

/-- The involution of `ℕ` which interchanges `4 n` and `4 n + 2`. -/
private def turn (n : ℕ) : ℕ := if n % 4 = 0 then n + 2 else if n % 4 = 2 then n - 2 else n

private theorem turn_involutive : Function.Involutive turn := by
  intro n
  unfold turn
  split_ifs <;> omega

/-- The extension of `turn` to the ultrafilters. -/
private def ext : Ultrafilter ℕ → Ultrafilter ℕ := Ultrafilter.map turn

private theorem ext_involutive : Function.Involutive ext := by
  intro u
  rw [ext, Ultrafilter.map_map, turn_involutive.comp_self, Ultrafilter.map_id]

private theorem mem_ext {u : Ultrafilter ℕ} {S : Set ℕ} : S ∈ ext u ↔ turn ⁻¹' S ∈ u := Iff.rfl

private theorem ext_notMem_principals {u : Ultrafilter ℕ} (h : u ∉ principals) :
    ext u ∉ principals := by
  rintro ⟨n, hn⟩
  refine h ⟨turn n, ?_⟩
  rw [← ext_involutive u, ← hn]
  exact (Ultrafilter.map_pure _ _).symm

/-- The numbers with a given residue modulo four. -/
private def res (r : ℕ) : Set ℕ := {n | n % 4 = r}

private theorem res_two_mem_ext {u : Ultrafilter ℕ} (h : res 0 ∈ u) : res 2 ∈ ext u := by
  refine mem_ext.mpr (mem_of_superset h fun n (hn : n % 4 = 0) ↦ ?_)
  change turn n % 4 = 2
  rw [turn, ite_eq_left hn]
  omega

private theorem res_disjoint {u : Ultrafilter ℕ} (h : res 0 ∈ u) (h' : res 2 ∈ u) : False := by
  obtain ⟨n, h0, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h h')
  have h0 : n % 4 = 0 := h0
  have h2 : n % 4 = 2 := h2
  omega

private theorem ne_extension {u v : Ultrafilter ℕ} (hu : {n : ℕ | n % 2 = 0} ∈ u)
    (hv : {n : ℕ | n % 2 = 0} ∈ v) : u ≠ extension v := by
  rintro rfl
  have h : swap ⁻¹' {n : ℕ | n % 2 = 0} ∈ v := hu
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h hv)
  exact (swap_even n).mp h1 h2

/-- Nonprincipal ultrafilters which are separated by subsets of the multiples of four. -/
private theorem exists_separated : ∃ (b : (ℕ → Bool) → Set ℕ) (d : (ℕ → Bool) → Ultrafilter ℕ),
    (∀ i, b i ∈ d i) ∧ (∀ i, res 0 ∈ d i) ∧ (∀ i, d i ∉ principals) ∧
      ∀ i j, b i ∈ d j → i = j := by
  have h0 : (res 0).Infinite := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ 4 * n) fun m n h ↦ ?_).mono ?_
    · have h : 4 * m = 4 * n := h
      omega
    · rintro _ ⟨n, rfl⟩
      exact Nat.mul_mod_right 4 n
  obtain ⟨b, hb, hd⟩ := AlmostDisjointnessPrinciples.exists_ad_family_continuum_subset h0
  have hex (i : ℕ → Bool) : ∃ u : Ultrafilter ℕ, b i ∈ u ∧ u ∉ principals := by
    have : NeBot (cofinite ⊓ 𝓟 (b i)) := (hb i).2.cofinite_inf_principal_neBot
    refine ⟨Ultrafilter.of (cofinite ⊓ 𝓟 (b i)), ?_, ?_⟩
    · exact Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))
    · rintro ⟨n, hn⟩
      have h : ({n}ᶜ : Set ℕ) ∈ Ultrafilter.of (cofinite ⊓ 𝓟 (b i)) :=
        Ultrafilter.of_le _ (mem_inf_of_left (finite_singleton n).compl_mem_cofinite)
      rw [← hn] at h
      exact h rfl
  choose d hbd hdp using hex
  refine ⟨b, d, hbd, fun i ↦ mem_of_superset (hbd i) (hb i).1, hdp, fun i j hij ↦ ?_⟩
  by_contra hne
  obtain ⟨n, -, hn⟩ := Ultrafilter.eq_pure_of_finite_mem (hd i j hne) (inter_mem hij (hbd j))
  exact hdp j ⟨n, hn.symm⟩

/-- A set of points in which `ext` interchanges only prescribed pairs. -/
private theorem exists_points {D : Set (Ultrafilter ℕ)} (hD : #D < κ) (h0 : ∀ d ∈ D, res 0 ∈ d)
    (hDp : ∀ d ∈ D, d ∉ principals) :
    ∃ f, Cardinals.Standard.NovakSelection f ∧ D ⊆ range f ∧ ext '' D ⊆ range f ∧
      ∀ x ∈ range f, res 0 ∈ x → ext x ∈ range f → x ∈ D := by
  let B := D ∪ ext '' D
  have heven {x : Ultrafilter ℕ} (hx : x ∈ B) : {n : ℕ | n % 2 = 0} ∈ x := by
    rcases hx with hx | ⟨d, hd, rfl⟩
    · exact mem_of_superset (h0 x hx) fun n (hn : n % 4 = 0) ↦ show n % 2 = 0 by omega
    · exact mem_of_superset (res_two_mem_ext (h0 d hd))
        fun n (hn : n % 4 = 2) ↦ show n % 2 = 0 by omega
  obtain ⟨Z, hZ, hrel⟩ := exists_stages (B := B)
    (rel := fun x y : Ultrafilter ℕ ↦ x ∉ principals ∧ x ≠ extension y ∧
      (res 0 ∈ x → y = ext x → x ∈ D))
    (Req := fun a R Z ↦ ∃ x ∈ Z, x ∉ R ∧ x ∈ eligible (enumeration a))
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le hD (mk_image_le.trans_lt hD)))
    (fun x hx y hy ↦ by
      refine ⟨?_, ne_extension (heven hx) (heven hy), fun h _ ↦ ?_⟩
      · rcases hx with hx | ⟨d, hd, rfl⟩
        · exact hDp x hx
        · exact ext_notMem_principals (hDp d hd)
      · rcases hx with hx | ⟨d, hd, rfl⟩
        · exact hx
        · exact (res_disjoint h (res_two_mem_ext (h0 d hd))).elim)
    (fun a R _ hR hr ↦ by
      obtain ⟨x, hx, hxR⟩ := exists_fresh (Q := R ∪ (extension '' R ∪ ext '' R))
        ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le hR
          ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le
            (mk_image_le.trans_lt hR) (mk_image_le.trans_lt hR))))) a
      have hxp : x ∉ principals := fun h ↦ hx.2 (Or.inr h)
      refine ⟨{x}, countable_singleton x, ?_, ⟨x, rfl, fun h ↦ hxR (Or.inl h), hx⟩⟩
      rw [union_singleton]
      rintro p (rfl | hp) q (rfl | hq)
      · refine ⟨hxp, (extension_ne _).symm, fun h h' ↦ ?_⟩
        exact (res_disjoint h (h' ▸ res_two_mem_ext h)).elim
      · refine ⟨hxp, fun h ↦ hxR (Or.inr (Or.inl ⟨q, hq, h.symm⟩)), fun _ h ↦ ?_⟩
        exact (hxR (Or.inr (Or.inr ⟨q, hq, by rw [h, ext_involutive]⟩))).elim
      · refine ⟨(hr p hp p hp).1, fun h ↦ hxR (Or.inr (Or.inl ⟨p, hp, ?_⟩)), fun _ h ↦ ?_⟩
        · rw [h, extension_involutive]
        · exact (hxR (Or.inr (Or.inr ⟨p, hp, h.symm⟩))).elim
      · exact hr p hp q hq)
  choose g hgZ hgR hge using hZ
  obtain ⟨f, hf, hfr⟩ := exists_selection (P := B ∪ ⋃ a, Z a) (f := g)
    (fun p hp ↦ (hrel p hp p hp).1) (fun p hp q hq ↦ (hrel p hp q hq).2.1)
    (fun a b hab ↦ by
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact hgR b (mem_before h (hab ▸ hgZ a))
      · exact hgR a (mem_before h (hab ▸ hgZ b)))
    (fun a ↦ Or.inr (mem_iUnion.mpr ⟨a, hgZ a⟩)) hge
  refine ⟨f, hf, ?_, ?_, ?_⟩
  · rw [hfr]
    exact fun x hx ↦ Or.inl (Or.inl hx)
  · rw [hfr]
    exact fun x hx ↦ Or.inl (Or.inr hx)
  · rw [hfr]
    exact fun x hx h hx' ↦ (hrel x hx _ hx').2.2 h rfl

/-- The countable power of each space in the construction has extent at most `𝔠`. -/
private theorem extent_power_le (S : Set (Ultrafilter ℕ)) : Cardinals.extent (ℕ → S) ≤ 𝔠 := by
  refine (Cardinals.extent_le_lindelofDegree _).trans
    ((Cardinals.lindelofDegree_le_weight _).trans ?_)
  refine Cardinals.Standard.weight_power_le (mk_nat.trans_le aleph0_le_continuum) ?_
  refine (Cardinals.Standard.weight_le_of_embedding IsEmbedding.subtypeVal).trans ?_
  refine (Cardinals.Standard.weight_ultrafilter_le ℕ).trans_eq ?_
  rw [mk_nat, two_power_aleph0]

/-- There is a selection for which the square has extent at least `𝔠`. -/
private theorem exists_selection_continuum : ∃ f, Cardinals.Standard.NovakSelection f ∧
    𝔠 ≤ Cardinals.extent (↥(principals ∪ range f) × ↥(principals ∪ range f)) := by
  obtain ⟨b, d, hbd, hd0, hdp, hsep⟩ := exists_separated
  have hcard : #(ℕ → Bool) = 𝔠 := by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨f, hf, hDf, hDf', hfD⟩ := exists_points (D := range d)
    ((mk_range_le.trans hcard.le).trans_lt (cantor _)) (by rintro _ ⟨i, rfl⟩; exact hd0 i)
    (by rintro _ ⟨i, rfl⟩; exact hdp i)
  refine ⟨f, hf, ?_⟩
  let X := ↥(principals ∪ range f)
  let Q : Set (X × X) := {p | res 0 ∈ p.1.val ∧ p.2.val = ext p.1.val ∧ p.1.val ∉ principals}
  have h1 : Continuous fun p : X × X ↦ p.1.val := continuous_subtypeVal.comp continuous_fst
  have h2 : Continuous fun p : X × X ↦ p.2.val := continuous_subtypeVal.comp continuous_snd
  have hQ : IsClosed Q := by
    have h3 : IsClosed {p : X × X | p.2.val = ext p.1.val} :=
      isClosed_eq h2 ((continuous_map turn).comp h1)
    have h4 : IsClosed {p : X × X | p.1.val ∉ principals} :=
      (TopologyByExample.NovakSpace.isOpen_principals.preimage h1).isClosed_compl
    exact ((ultrafilter_isClosed_basic (res 0)).preimage h1).inter (h3.inter h4)
  have hQD {p : X × X} (hp : p ∈ Q) : ∃ i, d i = p.1.val := by
    have h3 : p.2.val ∉ principals := hp.2.1 ▸ ext_notMem_principals hp.2.2
    exact hfD _ (p.1.property.resolve_left hp.2.2) hp.1 (hp.2.1 ▸ p.2.property.resolve_left h3)
  refine Cardinals.continuum_le_extent_of_exists_closed_discrete ⟨Q, hQ, ?_, ?_⟩
  · refine isDiscrete_iff_discreteTopology.mpr (discreteTopology_subtype_iff'.mpr fun p hp ↦ ?_)
    obtain ⟨i, hi⟩ := hQD hp
    refine ⟨{q | b i ∈ q.1.val}, (ultrafilter_isOpen_basic (b i)).preimage h1, ?_⟩
    ext q
    constructor
    · rintro ⟨hq, hqQ⟩
      obtain ⟨j, hj⟩ := hQD hqQ
      have hij : i = j := hsep i j (hj ▸ hq)
      have h3 : q.1.val = p.1.val := by rw [← hj, ← hi, hij]
      refine Prod.ext (Subtype.ext h3) (Subtype.ext ?_)
      rw [hqQ.2.1, hp.2.1, h3]
    · rintro rfl
      exact ⟨show b i ∈ q.1.val from hi ▸ hbd i, hp⟩
  · rw [← hcard]
    refine mk_le_of_injective (f := fun i ↦ (⟨(⟨d i, Or.inr (hDf (mem_range_self i))⟩,
      ⟨ext (d i), Or.inr (hDf' (mem_image_of_mem _ (mem_range_self i)))⟩),
      hd0 i, rfl, hdp i⟩ : Q)) fun i j hij ↦ ?_
    have h3 : d i = d j := congrArg (fun p : Q ↦ p.val.1.val) hij
    exact hsep i j (h3 ▸ hbd i)

/-- There are two selections in Novák's construction such that the square and the countable power
both have extent `ℵ₀` for the first and extent `𝔠` for the second. -/
public theorem op11197 : FrontierMined.NovakTwoExtentPairs := by
  refine ⟨?_, ?_⟩
  · obtain ⟨f, hf, he⟩ := exists_selection_countable
    exact ⟨f, hf, le_antisymm ((extent_square_le _).trans_eq he) (Cardinals.aleph0_le_extent _), he⟩
  · obtain ⟨f, hf, he⟩ := exists_selection_continuum
    have h := extent_power_le (principals ∪ range f)
    exact ⟨f, hf, le_antisymm ((extent_square_le _).trans h) he,
      le_antisymm h (he.trans (extent_square_le _))⟩

end TopologyByExample.OpenProblems.Resolved.NovakTwoExtents
