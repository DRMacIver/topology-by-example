/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ArithmeticRun
public import TopologyByExample.OpenProblems.Resolved.TightModel.OneStage
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# Preserving a designated tree throughout the alternating iteration

The target puts a fixed tree in each argument. A successful response
must preserve that tree, and the default response is the trivial order.
This suffices even at stages where a guess is ill-formed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}


variable {T : ZFSet.{u}}
  {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- One use of the selection rule, including the fallback case. -/
theorem responds (ha : α ∈ aleph2In M.carrier) (he : α ∈ evens (aleph2In M.carrier))
    (hg : IsGeneric (csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ ha)) G)
    (hr : Interprets φ R) :
    let N := M.extend _ hg
    let Q := (csIterStageQ M (d₀.run t) ha).eval hg
    let x := val G (t.pick α (csIterP M (d₀.run t) α))
    let acts := ∀ H, ∀ hh : IsGeneric Q H, R (N.extend _ hh).carrier (genericSet Q H) x
    acts ∨ Idle Q.P ∧
      ¬ ∃ B : ForcingPoset N.carrier, B.one = ∅ ∧ IsPicIn N.carrier B ∧
        HasInjectionIn N.carrier B.P (aleph2In M.carrier) ∧
        ∀ H, ∀ hh : IsGeneric B H, R (N.extend _ hh).carrier (genericSet B H) x := by
  let A := csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ ha)
  let Q := (csIterStageQ M (d₀.run t) ha).eval hg
  let x := val G (t.pick α A.P)
  have hx : x ∈ (M.extend _ hg).carrier := by
    obtain ⟨hm, _, hn⟩ := (mem_niceNamePool A.P_mem (check_mem (empty_mem _) hΩ)).mp
      (t.inside α (trans aleph2In_mem ha) A.P A.P_mem A.one_mem_P)
    exact ⟨_, hm, hn, rfl⟩
  obtain ⟨ho, hc⟩ := d₀.placed t ha he hg
  rcases hc.2.2.2 with h | ⟨hi, hn⟩
  · exact .inl ((mandate_iff Q ho hr hx).mp h)
  right
  refine ⟨hi, ?_⟩
  rintro ⟨B, hb, hp, hs, hf⟩
  exact hn ⟨_, B.P_mem, _, B.le_mem, order_of B hb, (pic_iff B).mpr hp, hs,
    (mandate_iff B hb hr hx).mpr hf⟩

/-- The tree survives in every intermediate model and in the final model. -/
theorem protects (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T)
    (hr : Interprets φ R)
    (htag : ∀ α ∈ aleph2In M.carrier, ∀ C ∈ M.carrier, ∅ ∈ C →
      ZFSet.pair (check ∅ (ZFSet.pair ∅ T)) ∅ ∈ t.pick α C)
    (hd : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], T ∈ V → ∀ g x, R V g x →
      ZFSet.pair ∅ T ∈ x → IsBinarySouslinTreeIn V T)
    (ha : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hg : IsGeneric (csIterPoset M (d₀.run t) ha) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier T := by
  refine PartitionForcing.Different.souslin_iteration_of_step (d₀.pic t).proper
    ?_ ht hs α ha G hg
  intro γ hγ K hk H hh hsk
  let A := csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ hγ)
  let N := M.extend A hk
  have ht' : T ∈ N.carrier := subset_genericExtension _ hk.one_mem ht
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · rcases d₀.responds t hγ he hk hr with h | h
    · refine hd _ (subset_genericExtension _ hh.one_mem ht') _ _ (h H hh) ?_
      exact mem_val.mpr ⟨_, _, htag γ hγ A.P A.P_mem A.one_mem_P, hk.one_mem,
        val_check hk.one_mem _⟩
    have h₀ := idle_extension h.1 hh
    revert hsk
    generalize (M.extend _ hk).extend _ hh = W at h₀ ⊢
    generalize M.extend _ hk = U at h₀ ⊢
    obtain ⟨W, _, _⟩ := W
    obtain ⟨U, _, _⟩ := U
    obtain rfl : W = U := h₀
    exact id
  have hq := mix_of_notMem (A := d₀.iter t) (evens_mem aleph2In_mem)
    supplies_mathias hγ he hk
  change (csIterStageQ M (d₀.run t) hγ).eval hk = mathiasPoset (M.extend _ hk).carrier at hq
  revert hh
  rw [hq]
  exact fun hh ↦ mathias_tree ht' hsk hh

end Portfolio

end TopologyByExample.Forcing.TightIteration
