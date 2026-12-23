/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.TripleGround.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer029

/-!
# Filters for small orders

The name of a ccc preorder on ω₂ occurs after the stage at which the dense sets were
present. Acceptance passes down to that stage, so the corresponding generic filter meets
every dense set in the family. Transfer this to arbitrary ccc orders of size at most ℵ₂
by pulling back along a surjection from ω₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

/-- Meet the rows of `E` in a downward directed family for `R`. -/
def Rows (N : Set ZFSet.{u}) (c W : ZFSet.{u}) : Prop :=
  ∀ R ∈ N, R ⊆ ZFSet.prod W W → Accept N c W R →
    ∀ E ∈ N, E ⊆ ZFSet.prod W W →
      (∀ i ∈ W, ∀ x ∈ W, ∃ y ∈ W, ZFSet.pair i y ∈ E ∧ ZFSet.pair y x ∈ R) →
        ∃ H ∈ N, H ⊆ W ∧
          (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) ∧
          ∀ i ∈ W, ∃ x ∈ H, ZFSet.pair i x ∈ E

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}
  {G : Set ZFSet.{u}} {hG : IsGeneric (I.poset book hb hbf
    I.L (ZFSet.mem_insert _ _)) G}

/-- Size and cofinality requirements to reflect every relation on the width. -/
structure Long (I : Frame M.carrier) : Prop where
  lim : IsLimitOrdinal I.L
  card : IsCardinalIn M.carrier I.W
  omega : ZFSet.omega ⊆ I.W
  bounded : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K I.W → K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ

private theorem early (h : Book I hb hbf raw) (hl : Long I)
    (hG : IsGeneric (I.poset book hb hbf
      I.L (ZFSet.mem_insert _ _)) G)
    {R : ZFSet.{u}} (hR : R ∈ (M.extend _ hG).carrier)
    (hs : R ⊆ ZFSet.prod I.W I.W) :
    ∃ β, ∃ hβ : β ∈ I.L, R ∈ (M.extend _
      (I.isGeneric_stage hb hbf hβ hG)).carrier := by
  obtain ⟨β, hβ, _, h'⟩ := I.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) h.ccc
    hl.lim.2.1 hl.lim.2.2 I.W_mem hl.omega hl.bounded hG (prod_mem I.W_mem I.W_mem)
    (hasInjectionIn_card_prod_self I.W_mem hl.card hl.omega) hR hs
  exact ⟨β, hβ, h'⟩

private theorem eventually_read (h : Book I hb hbf raw) (hl : Long I)
    (hG : IsGeneric (I.poset book hb hbf
      I.L (ZFSet.mem_insert _ _)) G)
    {R : ZFSet.{u}} (hR : R ∈ (M.extend _ hG).carrier)
    (hs : R ⊆ ZFSet.prod I.W I.W) :
    ∃ F ∈ I.names, ∃ β ∈ I.L,
      ∀ α, ∀ hα : α ∈ I.L, β ∈ α →
        I.eval F (genericSet (I.before hb hbf hα)
          (I.res G α)) = R := by
  obtain ⟨β, hβ, hRβ⟩ := early h hl hG hR hs
  have hK := I.isGeneric_stage hb hbf hβ hG
  obtain ⟨F, hF, hFc, hFe⟩ := I.exists_name_of_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (h β hβ).1 hK hRβ hs
  refine ⟨F, hF, β, hβ, fun α hα hβα ↦ ?_⟩
  have hKα := I.isGeneric_stage hb hbf hα hG
  rw [← hFe]
  ext z
  refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
  refine and_congr_right fun hz ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
  rw [mem_genericSet hKα.subset, mem_genericSet hK.subset]
  exact ⟨fun h ↦ ⟨h.1, hFc z hz hp⟩, fun h ↦ ⟨h.1,
    I.conds_mono (trans I.L_mem hβ) (trans I.L_mem hα)
      ((I.L_ord.mem hα).isTransitive _ hβα) h.2⟩⟩

/-- A directed set meeting every dense set of the given earlier stage. -/
theorem Book.meets_earlier (h : Book I hb hbf raw) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L,
      ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (I.poset book hb hbf
      I.L (ZFSet.mem_insert _ _)) G) :
    ∀ R ∈ (M.extend _ hG).carrier, R ⊆ ZFSet.prod I.W I.W →
      Accept (M.extend _ hG).carrier (aleph1In M.carrier) I.W R →
      ∀ β, ∀ hβ : β ∈ I.L, ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
        (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) ∧
        ∀ D ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier,
          (∀ x ∈ I.W, ∃ y ∈ D, y ∈ I.W ∧ ZFSet.pair y x ∈ R) → ∃ x ∈ H, x ∈ D := by
  intro R hR hRs hr β hβ
  obtain ⟨F, hF, γ, hγ, hread⟩ := eventually_read h hl hG hR hRs
  obtain ⟨δ, hδ, hmax⟩ : ∃ δ ∈ I.L, ∀ α, δ ∈ α → α ∈ I.L → β ∈ α ∧ γ ∈ α := by
    rcases (I.L_ord.mem hβ).mem_trichotomous (I.L_ord.mem hγ) with h' | rfl | h'
    · exact ⟨γ, hγ, fun _ hα ha ↦ ⟨(I.L_ord.mem ha).isTransitive.mem_trans h' hα, hα⟩⟩
    · exact ⟨β, hβ, fun _ hα _ ↦ ⟨hα, hα⟩⟩
    exact ⟨β, hβ, fun _ hα ha ↦ ⟨hα, (I.L_ord.mem ha).isTransitive.mem_trans h' hα⟩⟩
  obtain ⟨α, hα, hδα, he⟩ := hhit F hF δ hδ
  obtain ⟨hβα, hγα⟩ := hmax α hδα hα
  have hK := I.isGeneric_stage hb hbf hα hG
  have hKN := I.stage_subset_final hb hbf hα hG
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  have hEK : (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier ⊆
      (M.extend _ hK).carrier := I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs (I.isGeneric_stage hb hbf hβ hG) hK (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩)
  have hu := (h α hα).2 _ hK
  rw [he, hread α hα hγα] at hu
  have hused := (hu.resolve_right fun hn ↦ hn.1 (hr.restrict hKN)).2
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := I.exists_stage_filter hb hbf hl.lim.2.2 hα
    (h.good hα) hG hused.symm
  exact ⟨H, hH, hHW, hdir, fun D hD ↦ hmeet D (hEK hD)⟩

/-- Every dense family coded on the width is met in the final extension. -/
theorem Book.rowsAt (h : Book I hb hbf raw) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Rows (M.extend _ hG).carrier (aleph1In M.carrier) I.W := by
  intro R hR hRs hr E hE hEs hd
  obtain ⟨β, hβ, hEK⟩ := early h hl hG hE hEs
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := h.meets_earlier hl hhit hG R hR hRs hr β hβ
  refine ⟨H, hH, hHW, hdir, fun i hi ↦ ?_⟩
  have hK := I.isGeneric_stage hb hbf hβ hG
  have hW : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
  have hiK := trans hW hi
  have hD : ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ E) I.W ∈ (M.extend _ hK).carrier :=
    sep_mem_of_definable (by zfdef) hW
  obtain ⟨x, hx, h⟩ := hmeet _ hD fun y hy ↦ by
    obtain ⟨z, hz, h1, h2⟩ := hd i hi y hy
    exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, h1⟩, hz, h2⟩
  exact ⟨x, hx, (ZFSet.mem_sep.mp h).2⟩

/-- The case of width ω₂ and length ω₃. -/
theorem Book.rows {hbf : ZFSet.IsFunc (frame M.carrier).L (frame M.carrier).names book}
    (h : Book (frame M.carrier) hb hbf raw)
    (hhit : ∀ F ∈ (frame M.carrier).names, ∀ β ∈ (frame M.carrier).L,
      ∃ α ∈ (frame M.carrier).L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric ((frame M.carrier).poset book hb hbf
      (frame M.carrier).L (ZFSet.mem_insert _ _)) G) :
    Rows (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)
      (aleph2In (M.extend _ hG).carrier) := by
  rw [ccc_aleph1In_eq M _ h.ccc hG, ccc_aleph2In_eq M _ h.ccc hG]
  exact h.rowsAt ⟨limit, isCardinalIn_aleph2In, omega_subset_alephNatIn 2, bound⟩ hhit hG

end TopologyByExample.Forcing.Tall
