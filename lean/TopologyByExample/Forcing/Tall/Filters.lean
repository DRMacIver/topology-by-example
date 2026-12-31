/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideQSet
public import TopologyByExample.Forcing.Tall.Book
public import TopologyByExample.Forcing.Tall.Cardinals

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
def RowsFor (N : Set ZFSet.{u}) (W : ZFSet.{u}) (A : ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ N, R ⊆ ZFSet.prod W W → A R →
    ∀ E ∈ N, E ⊆ ZFSet.prod W W →
      (∀ i ∈ W, ∀ x ∈ W, ∃ y ∈ W, ZFSet.pair i y ∈ E ∧ ZFSet.pair y x ∈ R) →
        ∃ H ∈ N, H ⊆ W ∧
          (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) ∧
          ∀ i ∈ W, ∃ x ∈ H, ZFSet.pair i x ∈ E

/-- The row principle for all accepted orders. -/
abbrev Rows (N : Set ZFSet.{u}) (c W : ZFSet.{u}) : Prop :=
  RowsFor N W (Accept N c W)

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}
  {G : Set ZFSet.{u}} {hG : IsGeneric (I.poset book hb hbf
    I.L (ZFSet.mem_insert _ _)) G}

/-- Size and cofinality requirements to reflect every relation on the width. -/
structure Long (I : FSFrame M.carrier) : Prop where
  lim : IsLimitOrdinal I.L
  card : IsCardinalIn M.carrier I.W
  omega : ZFSet.omega ⊆ I.W
  bounded : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K I.W → K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ

/-- A ccc iteration realising all proposals accepted by the test `A`. -/
structure Policy (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u})
    (A : Set ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  ccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _))
  before_ccc : ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα)
  good : ∀ α ∈ I.L, I.Good α (I.le book α) (apply book α)
  choose : ∀ α, ∀ hα : α ∈ I.L, ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K,
    A (M.extend _ hK).carrier (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) →
      I.eval (apply book α) (genericSet (I.before hb hbf hα) K) =
        I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)

theorem Book.policy [I.AllPreorders] (h : Book I hb hbf raw) :
    Policy I hb hbf raw (fun N ↦ Accept N (aleph1In M.carrier) I.W) :=
  ⟨h.ccc, fun α hα ↦ (h α hα).1, fun _ ↦ h.good, fun α hα K hK ha ↦
    (((h α hα).2 K hK).resolve_right fun hn ↦ hn.1 ha).2⟩

variable {A : Set ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every initial segment has the countable chain condition. -/
theorem Policy.all_ccc (h : Policy I hb hbf raw A)
    (α) (hα : α ∈ insert I.L I.L) : HasCCC M.carrier (I.poset book hb hbf α hα) := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
  · exact h.ccc
  exact h.before_ccc _ hα

theorem Policy.early (h : Policy I hb hbf raw A) (hl : Long I)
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

private theorem Policy.eventually_read (h : Policy I hb hbf raw A) (hl : Long I)
    (hG : IsGeneric (I.poset book hb hbf
      I.L (ZFSet.mem_insert _ _)) G)
    {R : ZFSet.{u}} (hR : R ∈ (M.extend _ hG).carrier)
    (hs : R ⊆ ZFSet.prod I.W I.W) :
    ∃ F ∈ I.names, ∃ β ∈ I.L,
      ∀ α, ∀ hα : α ∈ I.L, β ∈ α →
        I.eval F (genericSet (I.before hb hbf hα)
          (I.res G α)) = R := by
  obtain ⟨β, hβ, hRβ⟩ := h.early hl hG hR hs
  have hK := I.isGeneric_stage hb hbf hβ hG
  obtain ⟨F, hF, hFc, hFe⟩ := I.exists_name_of_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (h.before_ccc β hβ) hK hRβ hs
  refine ⟨F, hF, β, hβ, fun α hα hβα ↦ ?_⟩
  have hKα := I.isGeneric_stage hb hbf hα hG
  rw [← hFe]
  ext z
  refine mem_nameValue.trans (Iff.trans ?_ mem_nameValue.symm)
  refine and_congr_right fun hz ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
  rw [mem_genericSet hKα.subset, mem_genericSet hK.subset]
  exact ⟨fun h ↦ ⟨h.1, hFc z hz hp⟩, fun h ↦ ⟨h.1,
    I.conds_mono (trans I.L_mem hβ) (trans I.L_mem hα)
      ((I.L_ord.mem hα).isTransitive _ hβα) h.2⟩⟩

/-- Every accepted relation in the final model passes the test at all sufficiently late stages. -/
def Reflects (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (A : Set ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ (M.extend _ hG).carrier, R ⊆ ZFSet.prod I.W I.W → A (M.extend _ hG).carrier R →
    ∃ β ∈ I.L, ∀ α, ∀ hα : α ∈ I.L, β ∈ α →
      A (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier R

private theorem common {β γ : ZFSet.{u}} (hβ : β ∈ I.L) (hγ : γ ∈ I.L) :
    ∃ δ ∈ I.L, ∀ α, δ ∈ α → α ∈ I.L → β ∈ α ∧ γ ∈ α := by
  rcases (I.L_ord.mem hβ).mem_trichotomous (I.L_ord.mem hγ) with h' | rfl | h'
  · exact ⟨γ, hγ, fun _ hα ha ↦ ⟨(I.L_ord.mem ha).isTransitive.mem_trans h' hα, hα⟩⟩
  · exact ⟨β, hβ, fun _ hα _ ↦ ⟨hα, hα⟩⟩
  exact ⟨β, hβ, fun _ hα ha ↦ ⟨hα, (I.L_ord.mem ha).isTransitive.mem_trans h' hα⟩⟩

theorem stage_mono (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {β α : ZFSet.{u}} (hβ : β ∈ I.L) (hα : α ∈ I.L) (hβα : β ∈ α) :
    (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier ⊆
      (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier := by
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  exact I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs (I.isGeneric_stage hb hbf hβ hG)
    (I.isGeneric_stage hb hbf hα hG) (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩)

/-- A directed set meeting every dense set of the given earlier stage. -/
theorem Policy.meets_earlier (h : Policy I hb hbf raw A) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L,
      ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (I.poset book hb hbf
      I.L (ZFSet.mem_insert _ _)) G) (href : Reflects I hb hbf hG A) :
    ∀ R ∈ (M.extend _ hG).carrier, R ⊆ ZFSet.prod I.W I.W →
      A (M.extend _ hG).carrier R →
      ∀ β, ∀ hβ : β ∈ I.L, ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
        (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) ∧
        ∀ D ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier,
          (∀ x ∈ I.W, ∃ y ∈ D, y ∈ I.W ∧ ZFSet.pair y x ∈ R) → ∃ x ∈ H, x ∈ D := by
  intro R hR hRs hr β hβ
  obtain ⟨F, hF, γ, hγ, hread⟩ := h.eventually_read hl hG hR hRs
  obtain ⟨ξ, hξ, hlate⟩ := href R hR hRs hr
  obtain ⟨η, hη, hpair⟩ := common (I := I) hγ hξ
  obtain ⟨δ, hδ, hmax⟩ := common (I := I) hβ hη
  obtain ⟨α, hα, hδα, he⟩ := hhit F hF δ hδ
  obtain ⟨hβα, hηα⟩ := hmax α hδα hα
  obtain ⟨hγα, hξα⟩ := hpair α hηα hα
  have hK := I.isGeneric_stage hb hbf hα hG
  have hEK := stage_mono hG hβ hα hβα
  have hu := h.choose α hα _ hK
  rw [he, hread α hα hγα] at hu
  have hused := hu (hlate α hα hξα)
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := I.exists_stage_filter hb hbf hα
    (h.good α hα) hG hused.symm
  exact ⟨H, hH, hHW, hdir, fun D hD ↦ hmeet D (hEK hD)⟩

/-- Every dense family coded on the width is met in the final extension. -/
theorem Policy.rowsAt (h : Policy I hb hbf raw A) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Reflects I hb hbf hG A →
    RowsFor (M.extend _ hG).carrier I.W (A (M.extend _ hG).carrier) := by
  intro href R hR hRs hr E hE hEs hd
  obtain ⟨β, hβ, hEK⟩ := h.early hl hG hE hEs
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := h.meets_earlier hl hhit hG href R hR hRs hr β hβ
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

theorem reflects_accept (hl : Long I)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Reflects I hb hbf hG (fun N ↦ Accept N (aleph1In M.carrier) I.W) := by
  intro R _ _ hr
  obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty I.L).resolve_left hl.lim.2.1
  exact ⟨β, hβ, fun _ hα _ ↦ hr.restrict (I.stage_subset_final hb hbf hα hG)⟩

/-- All ccc orders on the width admit filters meeting the dense rows. -/
theorem Book.rowsAt [I.AllPreorders] (h : Book I hb hbf raw) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Rows (M.extend _ hG).carrier (aleph1In M.carrier) I.W :=
  h.policy.rowsAt hl hhit hG (reflects_accept hl hG)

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
