/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.PsiBounds
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Chains modulo finite sets when λ-sets are small

A subspace of the Cantor space that is well-ordered by reverse almost inclusion is a λ-set, that
is, its countable subsets are relative `Gδ` sets. So if λ-sets have size at most `ℵ₁`, then every
family of sets of natural numbers that is a chain modulo finite sets has a coinitial subfamily of
size at most `ℵ₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LambdaChains

open PsiPartitions

section WellOrder

variable {W : Type} [TopologicalSpace W] {r : W → W → Prop} {S : Set W}

/-- One step of the induction along a well-order with `Gδ` initial and final segments. -/
theorem isGδ_step [T1Space W] [FirstCountableTopology W] [Std.Trichotomous r]
    (h2 : ∀ w, IsGδ {v | ¬r v w}) (hS : S.Countable) {J : Set W} (hJ : IsGδ J)
    (ih : ∀ w ∈ J, IsGδ (S ∩ {v | r v w})) : IsGδ (S ∩ J) := by
  by_cases h : ∃ w ∈ J, ∀ s ∈ S ∩ J, ¬r w s
  · obtain ⟨w, hw, hws⟩ := h
    have : S ∩ J = (S ∩ {v | r v w} ∩ J) ∪ (S ∩ J ∩ {w}) := by
      ext v
      refine ⟨fun hv ↦ ?_, fun hv ↦ hv.elim (fun h ↦ ⟨h.1.1, h.2⟩) fun h ↦ h.1⟩
      rcases trichotomous_of r v w with h | rfl | h
      exacts [.inl ⟨⟨hv.1, h⟩, hv.2⟩, .inr ⟨hv, rfl⟩, (hws v hv h).elim]
    rw [this]
    exact ((ih w hw).inter hJ).union ((finite_singleton w).subset inter_subset_right).isGδ
  · push Not at h
    have : S ∩ J = J ∩ ⋂ s ∈ S ∩ J, ({v | ¬r v s} ∪ (S ∩ {v | r v s})) := by
      ext v
      refine ⟨fun hv ↦ ⟨hv.2, mem_iInter₂.mpr fun s _ ↦ ?_⟩, fun hv ↦ ⟨?_, hv.1⟩⟩
      · exact (em (r v s)).elim (fun h ↦ .inr ⟨hv.1, h⟩) .inl
      · obtain ⟨s, hs, hvs⟩ := h v hv.1
        exact (mem_iInter₂.mp hv.2 s hs).elim (fun h ↦ (h hvs).elim) And.left
    rw [this]
    exact hJ.inter (.biInter (hS.mono inter_subset_left) fun s hs ↦ (h2 s).union (ih s hs.2))

/-- In a well-ordered space with `Gδ` initial and final segments all countable sets are `Gδ`. -/
theorem isGδ_of_wellOrder [T1Space W] [FirstCountableTopology W] [IsWellOrder W r]
    (h1 : ∀ w, IsGδ {v | r v w}) (h2 : ∀ w, IsGδ {v | ¬r v w}) (hS : S.Countable) : IsGδ S := by
  have h (w) : IsGδ (S ∩ {v | r v w}) := by
    refine (IsWellOrder.wf : WellFounded r).induction
      (C := fun w ↦ IsGδ (S ∩ {v | r v w})) w fun w ih ↦ ?_
    exact isGδ_step h2 hS (h1 w) ih
  exact inter_univ S ▸ isGδ_step h2 hS .univ fun w _ ↦ h w

end WellOrder

theorem isGδ_infinite_sdiff (w : Bits) :
    IsGδ {v : Bits | ¬{n | v n = true ∧ w n = false}.Finite} ∧
      IsGδ {v : Bits | ¬{n | w n = true ∧ v n = false}.Finite} := by
  have key (p : ℕ → Bits → Prop) (hp : ∀ n, IsOpen {v | p n v}) :
      IsGδ {v : Bits | ¬{n | p n v}.Finite} := by
    have : {v : Bits | ¬{n | p n v}.Finite} = ⋂ N : ℕ, ⋃ n, ⋃ _ : N ≤ n, {v | p n v} := by
      ext v
      simp only [mem_iInter, mem_iUnion, exists_prop]
      exact Nat.frequently_atTop_iff_infinite.symm.trans frequently_atTop
    rw [this]
    exact .iInter fun N ↦ (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hp n).isGδ
  have ho (n : ℕ) (c : Bool) : IsOpen {v : Bits | v n = c} :=
    (isOpen_discrete ({c} : Set Bool)).preimage
      (continuous_apply n : Continuous fun v : Bits ↦ v n)
  exact ⟨key _ fun n ↦ (ho n true).inter isOpen_const,
    key _ fun n ↦ isOpen_const.inter (ho n false)⟩

/-- If λ-sets are small, a chain modulo finite sets has a coinitial subfamily of size at most
`ℵ₁`. -/
theorem exists_coinitial (h : SmallLambdaSets) {X : Type} {a : X → Set ℕ}
    (ha : ∀ x y, (a x \ a y).Finite ∨ (a y \ a x).Finite) :
    ∃ S : Set X, #S ≤ ℵ₁ ∧ ∀ x, ∃ y ∈ S, (a y \ a x).Finite := by
  classical
  let b (x : X) : Bits := fun n ↦ decide (n ∈ a x)
  let F (v w : Bits) : Prop := {n | v n = true ∧ w n = false}.Finite
  have hF (x y) : F (b x) (b y) ↔ (a x \ a y).Finite := by
    simp only [F, b, decide_eq_true_eq, decide_eq_false_iff_not]
    rfl
  have hFr (v) : F v v := by simp [F]
  have hFt {u v w} (h : F u v) (h' : F v w) : F u w := (h.union h').subset fun n hn ↦ by
    rcases hv : v n
    exacts [.inl ⟨hn.1, hv⟩, .inr ⟨hv, hn.2⟩]
  let r := WellOrderingRel (α := Bits)
  let W : Set Bits := {w ∈ range b | ∀ v ∈ range b, r v w → ¬F v w}
  have htot (v) (hv : v ∈ range b) (w) (hw : w ∈ range b) : F v w ∨ F w v := by
    obtain ⟨x, rfl⟩ := hv
    obtain ⟨y, rfl⟩ := hw
    exact (ha x y).imp (hF x y).mpr (hF y x).mpr
  have hr (v w : W) : r v w ↔ ¬F v w := by
    refine ⟨w.property.2 v v.property.1, fun hn ↦ ?_⟩
    rcases trichotomous_of r v.val w.val with h | h | h
    · exact h
    · exact (hn (h ▸ hFr _)).elim
    · exact (v.property.2 w w.property.1 h
        ((htot v v.property.1 w w.property.1).resolve_left hn)).elim
  have hW : LambdaSet W := fun S hS ↦ by
    have : IsWellOrder W (Subrel r (· ∈ W)) := inferInstance
    have h1 (w : W) : IsGδ {v : W | r v w} := by
      simp only [hr]
      exact (isGδ_infinite_sdiff w.val).1.preimage continuous_subtypeVal
    refine isGδ_of_wellOrder (r := Subrel r (· ∈ W)) h1 (fun w ↦ ?_) hS
    have : {v : W | ¬Subrel r (· ∈ W) v w} = {w} ∪ {v : W | ¬F w v} := by
      ext v
      refine ⟨fun hv ↦ ?_, fun hv ↦ ?_⟩
      · rcases trichotomous_of r v.val w.val with h | h | h
        · exact (hv h).elim
        · exact .inl (Subtype.ext h)
        · exact .inr ((hr w v).mp h)
      · rcases hv with rfl | hv
        · exact irrefl_of r _
        · exact asymm_of r ((hr w v).mpr hv)
    rw [this]
    exact (finite_singleton w).isGδ.union
      ((isGδ_infinite_sdiff w.val).2.preimage continuous_subtypeVal)
  choose f hf using fun w : W ↦ w.property.1
  refine ⟨range f, mk_range_le.trans (h W hW), fun x ↦ ?_⟩
  obtain ⟨w, ⟨hw, hwx⟩, hmin⟩ := (WellOrderingRel.isWellOrder (α := Bits)).wf.has_min
    {w ∈ range b | F w (b x)} ⟨b x, mem_range_self x, hFr _⟩
  let w' : W := ⟨w, hw, fun v hv hvw hF ↦ hmin v ⟨hv, hFt hF hwx⟩ hvw⟩
  exact ⟨f w', mem_range_self _, (hF _ _).mp ((hf w').symm ▸ hwx)⟩

end TopologyByExample.OpenProblems.Resolved.LambdaChains
