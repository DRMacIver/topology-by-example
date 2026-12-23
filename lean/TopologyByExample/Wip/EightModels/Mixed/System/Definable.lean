/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Sets

/-!
# Definability of the steps of a mixed iteration

We prove that the new tails and the order at a stage of a mixed iteration are definable from the
stage and the code of the earlier stages.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

section Terms

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {t₀ t₁ t₂ t₃ t₄ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_singleton (h₀ : DefTerm V t₀) : DefTerm V fun ρ ↦ ({t₀ ρ} : ZFSet.{u}) :=
  defTerm_of_mem (fun ρ hρ ↦ singleton_mem (h₀.mem ρ hρ))
    ((DefinablePred.eq' (.var 0) h₀.shift).of_iff fun _ _ ↦ ZFSet.mem_singleton.symm)

/-- A definable operation with three arguments can be applied to definable terms. -/
theorem defTerm_app3 {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hG : DefinablePred V fun ρ ↦ ρ 3 = G (ρ 0) (ρ 1) (ρ 2))
    (hm : ∀ a b c, a ∈ V → b ∈ V → c ∈ V → G a b c ∈ V) (h₀ : DefTerm V t₀) (h₁ : DefTerm V t₁)
    (h₂ : DefTerm V t₂) : DefTerm V fun ρ ↦ G (t₀ ρ) (t₁ ρ) (t₂ ρ) := by
  refine ⟨fun ρ hρ ↦ hm _ _ _ (h₀.mem ρ hρ) (h₁.mem ρ hρ) (h₂.mem ρ hρ), ?_⟩
  have h : DefinablePred V fun ρ ↦ ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, a = t₀ (fun n ↦ ρ (n + 1)) ∧
      b = t₁ (fun n ↦ ρ (n + 1)) ∧ c = t₂ (fun n ↦ ρ (n + 1)) ∧ ρ 0 = G a b c := by
    refine .ex' (.ex' (.ex' (.and (.eq' (.var 2) h₀.shift.shift.shift.shift)
      (.and (.eq' (.var 1) h₁.shift.shift.shift.shift)
        (.and (.eq' (.var 0) h₂.shift.shift.shift.shift) ?_)))))
    exact (hG.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨a, _, b, _, c, _, h₀, h₁, h₂, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · rw [h, h₀, h₁, h₂]
  · have hρ' : ∀ i, ρ (i + 1) ∈ V := fun i ↦ hρ (i + 1)
    exact ⟨_, h₀.mem _ hρ', _, h₁.mem _ hρ', _, h₂.mem _ hρ', rfl, rfl, rfl, h⟩

theorem defTerm_opairName (h₀ : DefTerm V t₀) (h₁ : DefTerm V t₁) :
    DefTerm V fun ρ ↦ opairName ∅ (t₀ ρ) (t₁ ρ) :=
  .app2 (F := fun a b ↦ opairName ∅ a b) (((definable3_opairName (empty_mem V)).reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
    (fun _ ha _ hb ↦ opairName_mem (empty_mem V) ha hb) h₀ h₁

theorem definable_forces (h₀ : DefTerm V t₀) (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂)
    (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) :
    DefinablePred V fun ρ ↦ UniformForcesMem V (t₀ ρ) (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) := by
  have h : DefinablePred V fun ρ ↦ ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, ∃ d ∈ V, ∃ e ∈ V, a = t₀ ρ ∧
      b = t₁ ρ ∧ c = t₂ ρ ∧ d = t₃ ρ ∧ e = t₄ ρ ∧ UniformForcesMem V a b c d e := by
    refine .ex' (.ex' (.ex' (.ex' (.ex' (.and (.eq' (.var 4) h₀.shift.shift.shift.shift.shift)
      (.and (.eq' (.var 3) h₁.shift.shift.shift.shift.shift)
        (.and (.eq' (.var 2) h₂.shift.shift.shift.shift.shift)
          (.and (.eq' (.var 1) h₃.shift.shift.shift.shift.shift)
            (.and (.eq' (.var 0) h₄.shift.shift.shift.shift.shift) ?_)))))))))
    exact (definable5_uniformForcesMem.reindex
      (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨a, _, b, _, c, _, d, _, e, _, h₀, h₁, h₂, h₃, h₄, h⟩ ↦ ?_,
    fun h ↦ ⟨_, h₀.mem ρ hρ, _, h₁.mem ρ hρ, _, h₂.mem ρ hρ, _, h₃.mem ρ hρ, _, h₄.mem ρ hρ,
      rfl, rfl, rfl, rfl, rfl, h⟩⟩
  rw [← h₀, ← h₁, ← h₂, ← h₃, ← h₄]
  exact h

end Terms

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {t s a b c d e : (ℕ → ZFSet.{u}) → ZFSet.{u}}
  (ht : DefTerm M.carrier t) (hs : DefTerm M.carrier s)

include ht hs

theorem defTerm_elt : DefTerm M.carrier fun ρ ↦ F.elt (t ρ) (s ρ) :=
  defTerm_singleton (.pair (.const F.κ_mem) (.pair ht hs))

theorem definable_pre : DefinablePred M.carrier fun ρ ↦ F.Pre (t ρ) (s ρ) :=
  .and (.mem' hs (.const F.P.P_mem)) (.subset' (.dom hs) ht)

theorem definable_cut : DefinablePred M.carrier fun ρ ↦ F.Cut (t ρ) (s ρ) :=
  .and (.mem' hs ht) (.and (.subset' (.const (trans F.κ_mem F.b_mem)) hs)
    (.not (.mem' hs (.const F.Z_mem))))

theorem defTerm_qP : DefTerm M.carrier fun ρ ↦ F.qP (t ρ) (s ρ) :=
  defTerm_app3 F.S.stageQP_def F.S.stageQP_mem hs (defTerm_conds ht hs hs) (defTerm_leSet ht hs hs)

theorem defTerm_qLe : DefTerm M.carrier fun ρ ↦ F.qLe (t ρ) (s ρ) :=
  defTerm_app3 F.S.stageQle_def F.S.stageQle_mem hs (defTerm_conds ht hs hs)
    (defTerm_leSet ht hs hs)

theorem defTerm_qB : DefTerm M.carrier fun ρ ↦ F.qB (t ρ) (s ρ) :=
  defTerm_app3 F.S.stageB_def F.S.stageB_mem hs (defTerm_conds ht hs hs) (defTerm_leSet ht hs hs)

theorem defTerm_qOne : DefTerm M.carrier fun ρ ↦ F.qOne (t ρ) (s ρ) :=
  defTerm_app3 F.one_def F.S.stageQone_mem hs (defTerm_conds ht hs hs) (defTerm_leSet ht hs hs)

theorem definable_frc (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) (hd : DefTerm M.carrier d) :
    DefinablePred M.carrier fun ρ ↦ F.Frc (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) (d ρ) :=
  definable_forces (defTerm_conds ht hs hs) (defTerm_leSet ht hs hs) (defTerm_union ha hb) hc hd

omit ht hs in
/-- The content of a tail in the model belongs to the model. -/
theorem of_elt_mem {ξ y : ZFSet.{u}} (h : F.elt ξ y ∈ M.carrier) : y ∈ M.carrier :=
  (of_pair_mem (of_pair_mem (trans h (ZFSet.mem_singleton.mpr rfl))).2).2

/-! ### Stages of iterands -/

theorem definable_view (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) :
    DefinablePred M.carrier fun ρ ↦ F.View (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) := by
  have h : DefinablePred M.carrier fun ρ ↦ a ρ = F.elt (s ρ) (ZFSet.pair (b ρ) (c ρ)) ∨
      (∀ y ∈ M.carrier, a ρ ≠ F.elt (s ρ) y) ∧ b ρ = a ρ ∧ c ρ = F.qOne (t ρ) (s ρ) := by
    refine .or (.eq' ha (defTerm_elt hs (.pair hb hc))) (.and (.all' (.not ?_))
      (.and (.eq' hb ha) (.eq' hc (defTerm_qOne ht hs))))
    exact .eq' ha.shift (defTerm_elt hs.shift (.var 0))
  refine h.of_iff fun ρ hρ ↦ or_congr_right (and_congr_left' ⟨fun h y hy ↦ ?_, fun h y _ ↦ h y⟩)
  exact h y (of_elt_mem (hy ▸ ha.mem ρ hρ)) hy

theorem definable_stepRel (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) :
    DefinablePred M.carrier fun ρ ↦ F.StepRel (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) := by
  have h : DefinablePred M.carrier fun ρ ↦ ∃ h₀' ∈ M.carrier, ∃ σ' ∈ M.carrier, ∃ h₀ ∈ M.carrier,
      ∃ σ ∈ M.carrier, F.View (t ρ) (s ρ) (b ρ) h₀' σ' ∧ F.View (t ρ) (s ρ) (c ρ) h₀ σ ∧
        F.HLe (t ρ) (a ρ) h₀' h₀ ∧
          F.Frc (t ρ) (s ρ) (a ρ) h₀' (opairName ∅ σ' σ) (F.qLe (t ρ) (s ρ)) := by
    have ht' := ht.shift.shift.shift.shift
    have hs' := hs.shift.shift.shift.shift
    have ha' := ha.shift.shift.shift.shift
    refine .ex' (.ex' (.ex' (.ex' (.and ?_ (.and ?_ (.and ?_ ?_))))))
    · exact definable_view ht' hs' hb.shift.shift.shift.shift (.var 3) (.var 2)
    · exact definable_view ht' hs' hc.shift.shift.shift.shift (.var 1) (.var 0)
    · exact definable_hLe ht' ha' (.var 3) (.var 1)
    · exact definable_frc ht' hs' ha' (.var 3) (defTerm_opairName (.var 2) (.var 0))
        (defTerm_qLe ht' hs')
  refine h.of_iff fun ρ hρ ↦ ?_
  have key {h h₀ σ : ZFSet.{u}} (hh : h ∈ M.carrier) (hv : F.View (t ρ) (s ρ) h h₀ σ) :
      h₀ ∈ M.carrier ∧ σ ∈ M.carrier := by
    rcases hv with rfl | ⟨-, rfl, rfl⟩
    · exact of_pair_mem (of_elt_mem hh)
    · exact ⟨hh, (defTerm_qOne ht hs).mem ρ hρ⟩
  constructor
  · rintro ⟨h₀', -, σ', -, h₀, -, σ, -, h⟩
    exact ⟨h₀', σ', h₀, σ, h⟩
  · rintro ⟨h₀', σ', h₀, σ, h₁, h₂, h⟩
    have h₃ := key (hb.mem ρ hρ) h₁
    have h₄ := key (hc.mem ρ hρ) h₂
    exact ⟨h₀', h₃.1, σ', h₃.2, h₀, h₄.1, σ, h₄.2, h₁, h₂, h⟩

theorem definable_stepTail (ha : DefTerm M.carrier a) :
    DefinablePred M.carrier fun ρ ↦ F.StepTail (t ρ) (s ρ) (a ρ) := by
  have he := DefTerm.const (empty_mem M.carrier)
  have h : DefinablePred M.carrier fun ρ ↦ ∃ h₀ ∈ M.carrier, ∃ σ ∈ M.carrier,
      a ρ = ZFSet.pair h₀ σ ∧ InH (t ρ) (s ρ) h₀ ∧ σ ∈ F.qB (t ρ) (s ρ) ∧
        F.Frc (t ρ) (s ρ) ∅ ∅ σ (F.qP (t ρ) (s ρ)) := by
    have ht' := ht.shift.shift
    have hs' := hs.shift.shift
    refine .ex' (.ex' (.and (.eq' ha.shift.shift (.pair (.var 1) (.var 0)))
      (.and (definable_inH.app ht' hs' (.var 1)) (.and (.mem' (.var 0) (defTerm_qB ht' hs')) ?_))))
    exact definable_frc ht' hs' he he (.var 0) (defTerm_qP ht' hs')
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₀, _, σ, _, h⟩ ↦ ⟨h₀, σ, h⟩, fun ⟨h₀, σ, h⟩ ↦ ?_⟩
  have hm := of_pair_mem (h.1 ▸ ha.mem ρ hρ)
  exact ⟨h₀, hm.1, σ, hm.2, h⟩

/-! ### Threads -/

theorem definable_inV (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) (hd : DefTerm M.carrier d) :
    DefinablePred M.carrier fun ρ ↦ F.InV (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) (d ρ) := by
  have h : DefinablePred M.carrier fun ρ ↦ (∃ B ∈ M.carrier, a ρ = F.elt (s ρ) B ∧
      ZFSet.pair (b ρ) (ZFSet.pair (c ρ) (d ρ)) ∈ B) ∨
        (∀ B ∈ M.carrier, a ρ ≠ F.elt (s ρ) B) ∧ F.HLe (t ρ) (d ρ) (c ρ) (a ρ) := by
    refine .or (.ex' (.and ?_ (.mem' (.pair hb.shift (.pair hc.shift hd.shift)) (.var 0))))
      (.and (.all' (.not ?_)) (definable_hLe ht hd hc ha)) <;>
    exact .eq' ha.shift (defTerm_elt hs.shift (.var 0))
  refine h.of_iff fun ρ hρ ↦ or_congr ⟨fun ⟨B, _, h⟩ ↦ ⟨B, h⟩, fun ⟨B, h⟩ ↦ ⟨B, ?_, h⟩⟩
    (and_congr_left' ⟨fun h y hy ↦ ?_, fun h y _ ↦ h y⟩)
  · exact of_elt_mem (h.1 ▸ ha.mem ρ hρ)
  · exact h y (of_elt_mem (hy ▸ ha.mem ρ hρ)) hy

theorem definable_threadRel (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) :
    DefinablePred M.carrier fun ρ ↦ F.ThreadRel (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) := by
  have h : DefinablePred M.carrier fun ρ ↦ ∃ η ∈ s ρ, ∀ θ ∈ M.carrier, F.Cut (s ρ) θ → η ⊆ θ →
      ∀ h₁ ∈ M.carrier, ∀ q₁ ∈ M.carrier, InH (t ρ) θ h₁ → F.Pre (s ρ) q₁ → F.P.Le q₁ (a ρ) →
        F.InV (t ρ) (s ρ) (b ρ) θ h₁ q₁ → F.InV (t ρ) (s ρ) (c ρ) θ h₁ q₁ := by
    have ht' := ht.shift.shift.shift.shift
    have hs' := hs.shift.shift.shift.shift
    refine .bex' hs (.all' (.imp (definable_cut (t := fun ρ ↦ s fun n ↦ ρ (n + 2))
      hs.shift.shift (.var 0)) (.imp (.subset' (.var 1) (.var 0)) (.all' (.all' ?_)))))
    refine .imp (definable_inH.app ht' (.var 2) (.var 1)) (.imp (definable_pre hs' (.var 0))
      (.imp ((definable_le F.P).app (.var 0) ha.shift.shift.shift.shift) (.imp ?_ ?_)))
    · exact definable_inV ht' hs' hb.shift.shift.shift.shift (.var 2) (.var 1) (.var 0)
    · exact definable_inV ht' hs' hc.shift.shift.shift.shift (.var 2) (.var 1) (.var 0)
  refine h.of_iff fun ρ hρ ↦ exists_congr fun η ↦ and_congr_right fun _ ↦
    ⟨fun h θ hθ hη h₁ q₁ hh₁ hq₁ ↦ ?_, fun h θ _ hθ hη h₁ _ q₁ _ ↦ h θ hθ hη h₁ q₁⟩
  exact h θ (trans (hs.mem ρ hρ) hθ.1) hθ hη h₁ (hh₁.mem (ht.mem ρ hρ)) q₁
    (trans F.P.P_mem hq₁.1) hh₁ hq₁

theorem definable_isThread (ha : DefTerm M.carrier a) :
    DefinablePred M.carrier fun ρ ↦ F.IsThread (t ρ) (s ρ) (a ρ) := by
  have hle := definable_le F.P
  have h₁ : DefinablePred M.carrier fun ρ ↦ ∀ z ∈ a ρ, ∃ θ ∈ M.carrier, ∃ h ∈ M.carrier,
      ∃ q ∈ M.carrier, z = ZFSet.pair θ (ZFSet.pair h q) ∧ F.Cut (s ρ) θ ∧ InH (t ρ) θ h ∧
        F.Pre (s ρ) q := by
    have ht' := ht.shift.shift.shift.shift
    have hs' := hs.shift.shift.shift.shift
    exact .ball' ha (.ex' (.ex' (.ex' (.and (.eq' (.var 3) (.pair (.var 2) (.pair (.var 1)
      (.var 0)))) (.and (definable_cut hs' (.var 2)) (.and (definable_inH.app ht' (.var 2) (.var 1))
        (definable_pre hs' (.var 0))))))))
  have h₂ : DefinablePred M.carrier fun ρ ↦ ∀ θ ∈ M.carrier, ∀ h ∈ M.carrier, ∀ q ∈ M.carrier,
      ∀ h' ∈ M.carrier, ∀ q' ∈ M.carrier, ZFSet.pair θ (ZFSet.pair h q) ∈ a ρ → InH (t ρ) θ h' →
        F.Pre (s ρ) q' → F.P.Le q' q → F.HLe (t ρ) q' h' h →
          ZFSet.pair θ (ZFSet.pair h' q') ∈ a ρ := by
    have ht' := ht.shift.shift.shift.shift.shift
    have hs' := hs.shift.shift.shift.shift.shift
    have ha' := ha.shift.shift.shift.shift.shift
    exact .all' (.all' (.all' (.all' (.all' (.imp (.mem' (.pair (.var 4) (.pair (.var 3) (.var 2)))
      ha') (.imp (definable_inH.app ht' (.var 4) (.var 1)) (.imp (definable_pre hs' (.var 0))
        (.imp (hle.app (.var 0) (.var 2)) (.imp (definable_hLe ht' (.var 0) (.var 1) (.var 3))
          (.mem' (.pair (.var 4) (.pair (.var 1) (.var 0))) ha'))))))))))
  have h₃ : DefinablePred M.carrier fun ρ ↦ ∀ θ ∈ M.carrier, ∀ h ∈ M.carrier, ∀ q ∈ M.carrier,
      ∀ θ' ∈ M.carrier, ZFSet.pair θ (ZFSet.pair h q) ∈ a ρ → θ ∈ θ' → F.Cut (s ρ) θ' →
        ∃ h' ∈ M.carrier, ∃ q' ∈ M.carrier, ZFSet.pair θ' (ZFSet.pair h' q') ∈ a ρ ∧
          F.P.Le q' q ∧ F.HLe (t ρ) q' h' h := by
    have ha' := ha.shift.shift.shift.shift
    refine .all' (.all' (.all' (.all' (.imp (.mem' (.pair (.var 3) (.pair (.var 2) (.var 1))) ha')
      (.imp (.mem' (.var 3) (.var 0)) (.imp (definable_cut hs.shift.shift.shift.shift (.var 0))
        (.ex' (.ex' (.and (.mem' (.pair (.var 2) (.pair (.var 1) (.var 0))) ha'.shift.shift)
          (.and (hle.app (.var 0) (.var 3)) ?_))))))))))
    exact definable_hLe ht.shift.shift.shift.shift.shift.shift (.var 0) (.var 1) (.var 4)
  have h₄ : DefinablePred M.carrier fun ρ ↦ ∃ θ ∈ M.carrier, F.Cut (s ρ) θ ∧ ∀ q ∈ M.carrier,
      F.Pre (s ρ) q → ∃ h' ∈ M.carrier, ∃ q' ∈ M.carrier,
        ZFSet.pair θ (ZFSet.pair h' q') ∈ a ρ ∧ F.P.Le q' q := by
    refine .ex' (.and (definable_cut hs.shift (.var 0)) (.all' (.imp ?_
      (.ex' (.ex' (.and ?_ ?_))))))
    · exact definable_pre hs.shift.shift (.var 0)
    · exact .mem' (.pair (.var 3) (.pair (.var 1) (.var 0))) ha.shift.shift.shift.shift
    · exact hle.app (.var 0) (.var 2)
  have h₅ : DefinablePred M.carrier fun ρ ↦ ∃ ν ∈ M.carrier, F.Cut (s ρ) ν ∧ ∀ θ ∈ M.carrier,
      ∀ θ' ∈ M.carrier, F.Cut (s ρ) θ → ν ⊆ θ → θ ∈ θ' → ∀ h ∈ M.carrier, ∀ q ∈ M.carrier,
        ∀ h' ∈ M.carrier, ∀ q' ∈ M.carrier, InH (t ρ) θ h → F.Pre (s ρ) q →
          ZFSet.pair θ' (ZFSet.pair h' q') ∈ a ρ → F.P.Le q' q → F.HLe (t ρ) q' h' h →
            ∃ k ∈ M.carrier, ∃ p ∈ M.carrier, ZFSet.pair θ (ZFSet.pair k p) ∈ a ρ ∧ F.P.Le p q ∧
              F.HLe (t ρ) p k h := by
    have ht₇ := ht.shift.shift.shift.shift.shift.shift.shift
    have hs₇ := hs.shift.shift.shift.shift.shift.shift.shift
    have ha₇ := ha.shift.shift.shift.shift.shift.shift.shift
    refine .ex' (.and (definable_cut hs.shift (.var 0)) (.all' (.all' (.imp
      (definable_cut hs.shift.shift.shift (.var 1)) (.imp (.subset' (.var 2) (.var 1))
        (.imp (.mem' (.var 1) (.var 0)) (.all' (.all' (.all' (.all' (.imp
          (definable_inH.app ht₇ (.var 5) (.var 3)) (.imp (definable_pre hs₇ (.var 2)) (.imp
            (.mem' (.pair (.var 4) (.pair (.var 1) (.var 0))) ha₇) (.imp
              (hle.app (.var 0) (.var 2)) (.imp (definable_hLe ht₇ (.var 0) (.var 1) (.var 3))
                (.ex' (.ex' (.and (.mem' (.pair (.var 7) (.pair (.var 1) (.var 0)))
                  ha₇.shift.shift) (.and (hle.app (.var 0) (.var 4)) ?_)))))))))))))))))))
    exact definable_hLe ht₇.shift.shift (.var 0) (.var 1) (.var 5)
  refine (h₁.and (h₂.and (h₃.and (h₄.and h₅)))).of_iff fun ρ hρ ↦ ?_
  have ha' := ha.mem ρ hρ
  have hsM := hs.mem ρ hρ
  have key {θ h q : ZFSet.{u}} (hz : ZFSet.pair θ (ZFSet.pair h q) ∈ a ρ) :
      θ ∈ M.carrier ∧ h ∈ M.carrier ∧ q ∈ M.carrier :=
    have h' := of_pair_mem (trans ha' hz)
    ⟨h'.1, of_pair_mem h'.2⟩
  constructor
  · rintro ⟨h₁, h₂, h₃, ⟨θ, -, hθ, h₄⟩, ν, -, hν, h₅⟩
    refine ⟨ha', fun z hz ↦ ?_, fun θ h q h' q' hz hh' hq' ↦ ?_, fun θ h q θ' hz hθ hθ' ↦ ?_,
      ⟨θ, hθ, fun q hq ↦ ?_⟩, ν, hν, fun θ θ' hθ hνθ hθθ' h q h' q' hh hq hz h₆ h₇ ↦ ?_⟩
    · obtain ⟨θ, -, h, -, q, -, h'⟩ := h₁ z hz
      exact ⟨θ, h, q, h'⟩
    · obtain ⟨k₁, k₂, k₃⟩ := key hz
      exact h₂ θ k₁ h k₂ q k₃ h' (hh'.mem (ht.mem ρ hρ)) q' (trans F.P.P_mem hq'.1) hz hh' hq'
    · obtain ⟨k₁, k₂, k₃⟩ := key hz
      obtain ⟨h', -, q', -, h⟩ := h₃ θ k₁ h k₂ q k₃ θ' (trans hsM hθ'.1) hz hθ hθ'
      exact ⟨h', q', h⟩
    · obtain ⟨h', -, q', -, h⟩ := h₄ q (trans F.P.P_mem hq.1) hq
      exact ⟨h', q', h⟩
    · obtain ⟨k₁, k₂, k₃⟩ := key hz
      obtain ⟨k, -, p, -, h⟩ := h₅ θ (trans hsM hθ.1) θ' k₁ hθ hνθ hθθ' h (hh.mem (ht.mem ρ hρ)) q
        (trans F.P.P_mem hq.1) h' k₂ q' k₃ hh hq hz h₆ h₇
      exact ⟨k, p, h⟩
  · intro h
    refine ⟨fun z hz ↦ ?_, fun θ _ h₁ _ q _ h' _ q' _ ↦ h.down θ h₁ q h' q',
      fun θ _ h₁ _ q _ θ' _ hz hθ hθ' ↦ ?_, ?_, ?_⟩
    · obtain ⟨θ, h₁, q, rfl, h₂⟩ := h.sub z hz
      obtain ⟨k₁, k₂, k₃⟩ := key hz
      exact ⟨θ, k₁, h₁, k₂, q, k₃, rfl, h₂⟩
    · obtain ⟨h', q', h₂, h₃⟩ := h.up θ h₁ q θ' hz hθ hθ'
      obtain ⟨-, k₂, k₃⟩ := key h₂
      exact ⟨h', k₂, q', k₃, h₂, h₃⟩
    · obtain ⟨θ, hθ, h₁⟩ := h.full
      refine ⟨θ, trans hsM hθ.1, hθ, fun q _ hq ↦ ?_⟩
      obtain ⟨h', q', h₂, h₃⟩ := h₁ q hq
      obtain ⟨-, k₂, k₃⟩ := key h₂
      exact ⟨h', k₂, q', k₃, h₂, h₃⟩
    · obtain ⟨ν, hν, h₁⟩ := h.back
      refine ⟨ν, trans hsM hν.1, hν, fun θ _ θ' _ hθ hνθ hθθ' h _ q _ h' _ q' _ hh hq hz h₆ h₇ ↦ ?_⟩
      obtain ⟨k, p, h₂, h₃⟩ := h₁ θ θ' hθ hνθ hθθ' h q h' q' hh hq hz h₆ h₇
      obtain ⟨-, k₂, k₃⟩ := key h₂
      exact ⟨k, k₂, p, k₃, h₂, h₃⟩

/-! ### All stages -/

theorem definable_born (ha : DefTerm M.carrier a) :
    DefinablePred M.carrier fun ρ ↦ F.Born (t ρ) (s ρ) (a ρ) := by
  have hZ := DefTerm.const (V := M.carrier) F.Z_mem
  have hb := DefTerm.const (V := M.carrier) (trans F.κ_mem F.b_mem)
  have h : DefinablePred M.carrier fun ρ ↦ ∃ y ∈ M.carrier, a ρ = F.elt (s ρ) y ∧
      (s ρ ∈ F.Z ∧ F.IsThread (t ρ) (s ρ) y ∨
        s ρ ∉ F.Z ∧ F.b ⊆ s ρ ∧ F.StepTail (t ρ) (s ρ) y) := by
    refine .ex' (.and (.eq' ha.shift (defTerm_elt hs.shift (.var 0))) (.or (.and
      (.mem' hs.shift hZ) ?_) (.and (.not (.mem' hs.shift hZ)) (.and (.subset' hb hs.shift) ?_))))
    · exact definable_isThread ht.shift hs.shift (.var 0)
    · exact definable_stepTail ht.shift hs.shift (.var 0)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨y, _, h⟩ ↦ ⟨y, h⟩, fun ⟨y, h⟩ ↦
    ⟨y, of_elt_mem (h.1 ▸ ha.mem ρ hρ), h⟩⟩

theorem definable_rel (ha : DefTerm M.carrier a) (hb : DefTerm M.carrier b)
    (hc : DefTerm M.carrier c) :
    DefinablePred M.carrier fun ρ ↦ F.Rel (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) := by
  have hZ := DefTerm.const (V := M.carrier) F.Z_mem
  exact .or (.and (.mem' hs hZ) (definable_threadRel ht hs ha hb hc))
    (.and (.not (.mem' hs hZ)) (definable_stepRel ht hs ha hb hc))

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
