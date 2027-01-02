/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferSuccessor
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Hechler real read from a copy with prescribed codes

Let `g` be a generic filter for a copy of Hechler forcing in which the basic conditions have codes
prescribed by a set `C`. The stems whose basic conditions belong to `g` form a real which depends
only on `C` and `g`, and this real is generic for Hechler forcing in the sense of
`Hechler.IsHechlerReal`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

/-- The stems whose basic conditions belong to the filter `g`. -/
@[expose] noncomputable def codedStems (C g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ n ∈ g, ZFSet.pair (ZFSet.pair (ZFSet.pair s ∅) ∅) n ∈ C) natSeqs

/-- The union of the stems whose basic conditions belong to the filter `g`. -/
@[expose] noncomputable def codedReal (C g : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (codedStems C g)

variable {U : Set ZFSet.{u}} [TransitiveModel U] {O C R e g ξ s t v a φ ψ : ZFSet.{u}}

/-- Every condition has extensions with long stems. -/
private theorem exists_long (hψ : ZFSet.IsFunc natSeqs ZFSet.omega ψ) (ht : t ∈ natSeqs) (m : ℕ) :
    ∃ r ∈ natSeqs.{u}, zfNat m ⊆ dom r ∧ HLe r ψ t ψ := by
  induction m with
  | zero => exact ⟨t, ht, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, .refl⟩
  | succ m ih =>
    obtain ⟨r, hr, hm, hle⟩ := ih
    have hk := apply_mem_codomain hψ hr
    refine ⟨_, snoc_mem_finSeqs hr hk, ?_, (HLe.step hr hk fun _ h ↦ h).trans hle
      (snoc_mem_finSeqs hr hk) hr⟩
    rw [dom_snoc hr hk]
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · rcases (isOrdinal_omega.mem (zfNat_mem_omega m)).mem_or_subset
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega hr)) with h | h
      · exact ZFSet.mem_insert_of_mem _ h
      exact hm.antisymm h ▸ ZFSet.mem_insert _ _
    exact ZFSet.mem_insert_of_mem _ (hm hx)

section

variable (h : IsCodedCopy U O C R e) (hg : IsGenericSet U O R g)
include h hg

/-- The stem of a condition in the filter. -/
theorem stem_mem_codedStems (hξ : ξ ∈ g) (hs : s ∈ natSeqs) (hφ : φ ∈ funsIn U natSeqs ZFSet.omega)
    (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (ht : t ∈ natSeqs) (hts : t ⊆ s) :
    t ∈ codedStems C g := by
  obtain ⟨n, hn, hnC⟩ := h.total_code _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ht, empty_mem_finSeqs_omega⟩, ZFSet.omega_zero⟩)
  exact ZFSet.mem_sep.mpr ⟨ht, n, hg.up ξ hξ n
    ((h.stem (hg.sub hξ) hs hφ hc ht hn hnC).mpr hts), hnC⟩

/-- Every member of the filter and every stem have a common extension in the filter. -/
private theorem exists_common (hξ : ξ ∈ g) (ht : t ∈ codedStems C g) :
    ∃ ζ ∈ g, ZFSet.pair ζ ξ ∈ R ∧ ∃ r ∈ natSeqs.{u}, ∃ χ ∈ funsIn U natSeqs ZFSet.omega,
      ZFSet.pair ζ (ZFSet.pair r χ) ∈ e ∧ t ⊆ r := by
  obtain ⟨htF, n, hn, hnC⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨ζ, hζ, h1, h2⟩ := hg.dir ξ hξ n hn
  obtain ⟨r, hr, χ, hχ, hc⟩ := h.total ζ (hg.sub hζ)
  exact ⟨ζ, hζ, h1, r, hr, χ, hχ, hc, (h.stem (hg.sub hζ) hr hχ hc htF (hg.sub hn) hnC).mp h2⟩

/-- The stems are directed. -/
private theorem directed (hs : s ∈ codedStems C g) (ht : t ∈ codedStems C g) :
    ∃ r ∈ codedStems C g, s ⊆ r ∧ t ⊆ r := by
  obtain ⟨-, n, hn, -⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨ζ, hζ, -, r, hr, χ, hχ, hc, hsr⟩ := exists_common h hg hn hs
  obtain ⟨ζ', hζ', hle, r', hr', χ', hχ', hc', htr⟩ := exists_common h hg hζ ht
  have hrr := ((h.le_iff ζ' (hg.sub hζ') ζ (hg.sub hζ) r' hr' r hr χ' hχ' χ hχ hc' hc).mp hle).1
  exact ⟨r', stem_mem_codedStems h hg hζ' hr' hχ' hc' hr' fun _ h ↦ h, hsr.trans hrr, htr⟩

/-- There are arbitrarily long stems. -/
private theorem exists_stem (ho : O ∈ U) (he : e ∈ U) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ r ∈ codedStems C g, m ∈ dom r := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hf : funsIn U natSeqs.{u} ZFSet.omega ∈ U := funsIn_mem hF omega_mem
  have hmU : m ∈ U := trans omega_mem hm
  let D := ZFSet.sep (fun ξ ↦ ∃ s ∈ natSeqs.{u},
    ∃ φ ∈ funsIn U natSeqs.{u} ZFSet.omega.{u}, m ∈ dom s ∧
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) O
  have hD : D ∈ U := sep_mem_of_definable (by zfdef) ho
  obtain ⟨ξ, hξ, hξD⟩ := hg.meets D hD fun ξ hξ ↦ by
    obtain ⟨t, ht, ψ, hψ, hc⟩ := h.total ξ hξ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨r, hr, hn, hle⟩ := exists_long ((mem_funsIn hF omega_mem).mp hψ).2 ht (n + 1)
    obtain ⟨η, hη, hc'⟩ := h.surj r hr ψ hψ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, r, hr, ψ, hψ, hn (ZFSet.mem_insert _ _), hc'⟩,
      (h.le_iff η hη ξ hξ r hr t ht ψ hψ ψ hψ hc' hc).mpr hle⟩
  obtain ⟨-, s, hs, φ, hφ, hms, hc⟩ := ZFSet.mem_sep.mp hξD
  exact ⟨s, stem_mem_codedStems h hg hξ hs hφ hc hs fun _ h ↦ h, hms⟩

/-- The real is a function. -/
theorem codedReal_isFunc (ho : O ∈ U) (he : e ∈ U) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (codedReal C g) := by
  refine ⟨fun p hp ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨s, hs, hp⟩ := ZFSet.mem_sUnion.mp hp
    have hsF := (ZFSet.mem_sep.mp hs).1
    obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hsF).1 hp)
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hsF) hm, ha⟩
  obtain ⟨r, hr, hmr⟩ := exists_stem h hg ho he hm
  obtain ⟨a, ha⟩ := mem_dom.mp hmr
  refine ⟨a, ZFSet.mem_sUnion.mpr ⟨r, hr, ha⟩, fun b hb ↦ ?_⟩
  obtain ⟨s, hs, hb⟩ := ZFSet.mem_sUnion.mp hb
  obtain ⟨q, hq, h1, h2⟩ := directed h hg hr hs
  exact (finSeqs_isFunction (ZFSet.mem_sep.mp hq).1).2 _ _ _ (h2 hb) (h1 ha)

/-- The stems are the finite initial segments of the real. -/
theorem mem_codedStems_iff (ho : O ∈ U) (he : e ∈ U) (hs : s ∈ natSeqs) :
    s ∈ codedStems C g ↔ s ⊆ codedReal C g := by
  refine ⟨fun h _ hz ↦ ZFSet.mem_sUnion.mpr ⟨s, h, hz⟩, fun hsub ↦ ?_⟩
  obtain ⟨r, hr, hd⟩ := exists_stem h hg ho he (finSeqs_dom_mem_omega hs)
  have hrF := (ZFSet.mem_sep.mp hr).1
  have hrsub : r ⊆ codedReal C g := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨r, hr, hz⟩
  have hsr : s ⊆ r := by
    rcases stems_linear (codedReal_isFunc h hg ho he) hs hrF hsub hrsub with h' | h'
    · exact h'
    obtain ⟨b, hb⟩ := mem_dom.mp hd
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨b, h' hb⟩)).elim
  obtain ⟨-, n, hn, -⟩ := ZFSet.mem_sep.mp hr
  obtain ⟨ζ, hζ, -, q, hq, χ, hχ, hc, hrq⟩ := exists_common h hg hn hr
  exact stem_mem_codedStems h hg hζ hq hχ hc hs (hsr.trans hrq)

/-- The bound of a condition in the filter is respected by the real after the stem. -/
theorem codedReal_bound (ho : O ∈ U) (he : e ∈ U) (hξ : ξ ∈ g) (hs : s ∈ natSeqs)
    (hφ : φ ∈ funsIn U natSeqs ZFSet.omega) (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) :
    s ⊆ codedReal C g ∧ ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → snoc v a ⊆ codedReal C g →
      apply φ v ⊆ a := by
  refine ⟨(mem_codedStems_iff h hg ho he hs).mp
    (stem_mem_codedStems h hg hξ hs hφ hc hs fun _ h ↦ h), fun v hv a ha hsv hva ↦ ?_⟩
  obtain ⟨ζ, hζ, hle, r, hr, χ, hχ, hc', hvr⟩ := exists_common h hg hξ
    ((mem_codedStems_iff h hg ho he (snoc_mem_finSeqs hv ha)).mpr hva)
  exact ((h.le_iff ζ (hg.sub hζ) ξ (hg.sub hξ) r hr s hs χ hχ φ hφ hc' hc).mp hle).2.2
    v hv a ha hsv hvr

/-- The real read from a generic filter is a Hechler real over the model. -/
theorem isHechlerReal_codedReal (ho : O ∈ U) (he : e ∈ U) :
    IsHechlerReal U (codedReal C g) := by
  refine ⟨codedReal_isFunc h hg ho he, fun D hD hd ↦ ?_⟩
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hf : funsIn U natSeqs.{u} ZFSet.omega ∈ U := funsIn_mem hF omega_mem
  let E := ZFSet.sep (fun ξ ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ funsIn U natSeqs.{u} ZFSet.omega.{u},
    ZFSet.pair s φ ∈ D ∧ ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) O
  have hE : E ∈ U := sep_mem_of_definable (by zfdef) ho
  obtain ⟨ξ, hξ, hξE⟩ := hg.meets E hE fun ξ hξ ↦ by
    obtain ⟨t, ht, ψ, hψ, hc⟩ := h.total ξ hξ
    obtain ⟨s, hs, φ, hφ, hm, hle⟩ := hd t ht ψ hψ
    obtain ⟨η, hη, hc'⟩ := h.surj s hs φ hφ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, s, hs, φ, hφ, hm, hc'⟩,
      (h.le_iff η hη ξ hξ s hs t ht φ hφ ψ hψ hc' hc).mpr hle⟩
  obtain ⟨-, s, hs, φ, hφ, hm, hc⟩ := ZFSet.mem_sep.mp hξE
  obtain ⟨h1, h2⟩ := codedReal_bound h hg ho he hξ hs hφ hc
  exact ⟨s, hs, φ, hφ, hm, h1, h2⟩

end

assert_standard_axioms isHechlerReal_codedReal

end TopologyByExample.Forcing.Hechler
