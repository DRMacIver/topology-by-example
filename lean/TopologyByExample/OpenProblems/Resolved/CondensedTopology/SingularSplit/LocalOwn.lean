/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Local
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyReals
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Embed
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The colouring inside the extension by a cut

Let Q be a complete suborder of a ccc poset P, consisting of the conditions supported in a cut. The
subsets of a countable ground set which belong to the extension by Q are exactly the sets read
from conditions in the cut. If colours are localized in the cut, the extension by Q computes the
colour of each of its reals. In particular it has a colouring function which agrees with the
colouring function of the full extension.

The cuts needed for the iteration consist of the indices at an index k and the labels of k.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitOrder.Embed

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P Q : ForcingPoset V}
  {X E E₀ E₁ A C C' T g k l x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-! ### Reading in a suborder -/

/-- A complete suborder of a ccc poset is ccc. -/
theorem hasCCC_of_full (h : Full Q P) (hc : HasCCC V P) : HasCCC V Q := fun B hB hBa ↦
  hc B hB ⟨hBa.1.trans h.sub, fun p hp q hq hpq hcm ↦
    hBa.2 p hp q hq hpq (h.compat p (hBa.1 hp) q (hBa.1 hq) hcm)⟩

/-- Sets read from conditions in a suborder are the same for the suborder and the poset. -/
theorem rd_part (hs : Q.P ⊆ P.P) (hT : T ⊆ Q.P) (hG : G ⊆ P.P) :
    Rd Q X (part Q G) T = Rd P X G T := by
  have hp : part Q G ⊆ Q.P := fun _ h ↦ h.2
  have hread {R : ZFSet.{u}} (hR : R ⊆ ZFSet.prod T X) :
      Q.readRelation (part Q G) X R = P.readRelation G X R := by
    ext n
    rw [Q.mem_readRelation hp, P.mem_readRelation hG]
    exact and_congr_right fun _ ↦ exists_congr fun p ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, hT (ZFSet.pair_mem_prod.1 (hR h.2)).1⟩, h.2⟩⟩
  have hprod {B : ZFSet.{u}} (hTB : T ⊆ B) : ZFSet.prod T X ⊆ ZFSet.prod B X := fun z hz ↦ by
    obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hTB hp, hn⟩
  ext y
  constructor
  · rintro ⟨R, hR, hRT, he⟩
    exact ⟨R, ⟨hR.mem, hRT.trans (hprod (hT.trans hs)), hR.count⟩, hRT, hread hRT ▸ he⟩
  · rintro ⟨R, hR, hRT, he⟩
    exact ⟨R, ⟨hR.mem, hRT.trans (hprod hT), hR.count⟩, hRT, (hread hRT).trans he⟩

/-- The subsets of X in the extension by a complete suborder are read from its conditions. -/
theorem mem_rd_of_full (h : Full Q P) (hc : HasCCC V P) (hX : X ∈ V) (hXc : IsCountableIn V X)
    (hG : IsGeneric P G) (hy : y ∈ genericExtension V Q.P (part Q G)) (hyX : y ⊆ X) :
    y ∈ Rd P X G Q.P :=
  rd_part h.sub (fun _ h ↦ h) hG.subset ▸
    exists_table (hasCCC_of_full h hc) hX hXc (h.generic hG) hy hyX

/-- Sets read from conditions of a complete suborder belong to its extension. -/
theorem mem_extension_of_full (h : Full Q P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hy : y ∈ Rd P X G Q.P) : y ∈ genericExtension V Q.P (part Q G) :=
  Rd.mem_extension (h.generic hG) hX (rd_part h.sub (fun _ h ↦ h) hG.subset ▸ hy)

namespace Supported

variable {S : Supported D P}

/-! ### Colours in a cut -/

/-- The colours of a set read in the cut are computed from the conditions in the cut. -/
theorem Localized.mem_color_iff (h : S.Localized X G E A) (hl : l ∈ D.I)
    (hy : y ∈ Rd P X G (S.on E A)) :
    y ∈ S.color X G l ↔ y ∈ Rd P X G (S.on (E ∩ own D l) (A ∩ D.active l)) ∧
      y ∉ Rd P X G (S.on (E ∩ D.memIndices l) (A ∩ D.active l)) := by
  have he := Set.ext_iff.1 (h l hl) y
  rw [Set.mem_inter_iff, and_iff_left hy, Set.mem_sdiff] at he
  exact he

/-- The same colours, computed in a suborder consisting of the conditions in the cut. -/
theorem Localized.mem_color_iff_part (h : S.Localized X G E A) (hQ : Q.P = S.on E A)
    (hG : G ⊆ P.P) (hl : l ∈ D.I) (hy : y ∈ Rd P X G (S.on E A)) :
    y ∈ S.color X G l ↔ y ∈ Rd Q X (part Q G) (S.on (E ∩ own D l) (A ∩ D.active l)) ∧
      y ∉ Rd Q X (part Q G) (S.on (E ∩ D.memIndices l) (A ∩ D.active l)) := by
  have hs : Q.P ⊆ P.P := hQ ▸ fun _ h ↦ (S.mem_on.1 h).1
  have hcut {F : ZFSet.{u}} : S.on (E ∩ F) (A ∩ D.active l) ⊆ Q.P :=
    hQ ▸ S.on_mono (fun _ h ↦ (ZFSet.mem_inter.1 h).1) fun _ h ↦ (ZFSet.mem_inter.1 h).1
  rw [h.mem_color_iff hl hy, rd_part hs hcut hG, rd_part hs hcut hG]

/-- A set read in the cut can only have a colour in the cut. -/
theorem Localized.mem_of_color (h : S.Localized X G E A) (hl : l ∈ D.I)
    (hy : y ∈ Rd P X G (S.on E A)) (hyl : y ∈ S.color X G l) : l ∈ E := by
  by_contra hn
  obtain ⟨h₁, h₂⟩ := (h.mem_color_iff hl hy).1 hyl
  refine h₂ (Rd.mono (S.on_mono (fun z hz ↦ ?_) fun _ h ↦ h) h₁)
  obtain ⟨hzE, hz⟩ := ZFSet.mem_inter.1 hz
  refine ZFSet.mem_inter.2 ⟨hzE, (ZFSet.mem_insert_iff.1 hz).resolve_left ?_⟩
  rintro rfl
  exact hn hzE

/-- Colours are localized in the cut at an index k. -/
theorem localized_own (hV : V.Countable) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) : S.Localized X G (own D k) (D.active k) := by
  have hE : insert k (common D (insert k ∅)) = own D k := by
    ext z
    simp only [own, ZFSet.mem_insert_iff, mem_common, D.mem_memIndices, ZFSet.notMem_empty,
      or_false, forall_eq]
  have hA : commonLab D (insert k ∅) = D.active k := by
    ext z
    simp only [mem_commonLab, D.mem_active, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false,
      forall_eq]
  have h := localized_second (S := S) (W := ∅) (j := k) hV hc hX hG (empty_mem V)
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
    (mem_common.2 ⟨hk, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
  rwa [hE, hA] at h

/-! ### The colouring function of the cut -/

/-- Two colouring functions for the same colours agree on common members of their domains. -/
theorem IsColoring.apply_eq (hC : S.IsColoring X G E₀ C) (hC' : S.IsColoring X G E₁ C')
    (hx : x ∈ E₀) (hx' : x ∈ E₁) : apply C x = apply C' x :=
  ZFSet.ext fun a ↦ (hC x hx a).trans (hC' x hx' a).symm

/-- A model containing the ground model and the part of the generic filter at k has the colouring
function on each of its sets of sets read at k. -/
theorem exists_coloring_own (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) {N : Set ZFSet.{u}} [TransitiveModel N] (hVN : V ⊆ N) (hg : g ∈ N)
    (hgG : ∀ p ∈ S.on (own D k) (D.active k), p ∈ g ↔ p ∈ G) (hE : E₀ ∈ N)
    (hEk : ∀ y ∈ E₀, y ∈ S.at_ X G k) : ∃ C ∈ N, S.IsColoring X G E₀ C := by
  obtain ⟨Z, hZ, hm⟩ := exists_colors h hc hX hG hk hVN hg hgG
  have hoN := hVN (own_mem (D := D) hk)
  have hLN := hVN D.memL
  have hAN := hVN D.memA
  have hoI {l} (hl : l ∈ own D k) : l ∈ D.I := by
    rcases ZFSet.mem_insert_iff.1 hl with rfl | h
    · exact hk
    · exact (D.mem_memIndices.1 h).1
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable (M := N) hE (powersetIn_mem hLN)
    (P := fun x s ↦ ∀ a ∈ D.L, a ∈ s ↔
      ∃ l ∈ own D k, ZFSet.pair l x ∈ Z ∧ ZFSet.pair l a ∈ D.A) (by zfdef) (by
    intro x hx
    have hxN := trans hE hx
    refine ⟨ZFSet.sep (fun a ↦ ∃ l ∈ own D k, ZFSet.pair l x ∈ Z ∧ ZFSet.pair l a ∈ D.A) D.L,
      (mem_powersetIn hLN).2 ⟨sep_mem_of_definable (by zfdef) hLN, ZFSet.sep_subset⟩,
      fun a ha ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right ha])
  refine ⟨C, hC, fun x hx a ↦ ?_⟩
  constructor
  · intro ha
    have haL := ((mem_powersetIn hLN).1 (apply_mem_codomain hCf hx)).2 ha
    obtain ⟨l, hl, hz, hla⟩ := (hCs x hx a haL).1 ha
    exact ⟨l, hoI hl, ((hm l x).1 hz).2.1, D.mem_active.2 ⟨haL, hla⟩⟩
  · rintro ⟨l, hl, hxl, hla⟩
    obtain ⟨haL, hla⟩ := D.mem_active.1 hla
    have hlk : l ∈ own D k := by
      by_contra hn
      exact Set.disjoint_left.1 (color_disjoint_at h hc hX hG hl hn) (hEk x hx) hxl
    exact (hCs x hx a haL).2 ⟨l, hlk, (hm l x).2 ⟨hlk, hxl, hEk x hx⟩, hla⟩

end Supported

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
