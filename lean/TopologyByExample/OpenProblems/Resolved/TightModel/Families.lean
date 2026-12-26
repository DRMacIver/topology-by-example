/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.FamilyStep

/-!
# A system of maximal families on all levels

Transfinite recursion chooses the families within the ground model.
The initial family can be prescribed. The construction is based on
the level argument of Dow and Tall, §3.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

variable {γ c : ZFSet.{u}}

/-- Choose the reference nodes. -/
theorem reference : ∃ c ∈ V, ∀ α ∈ aleph1In V, apply c α ∈ level D.T α := by
  obtain ⟨c, hc, hf, he⟩ := Singular.select_rel aleph1In_mem D.tree
    (R := fun α t ↦ dom t = α) (by zfdef) (by
      intro α hα
      obtain ⟨w, hw⟩ := level_nonempty D.tree D.souslin hα
      exact ⟨w, (ZFSet.mem_sep.mp hw).1, (ZFSet.mem_sep.mp hw).2⟩)
  exact ⟨_, hc, fun _ h ↦ ZFSet.mem_sep.mpr
    ⟨apply_mem_codomain hf h, he _ _ (CohenSymmetry.graph hf h)⟩⟩

/-- Verify a segment of the recursion by the individual step specifications. -/
theorem earlier_of_next (hc : c ∈ V) (hn : ∀ α ∈ aleph1In V, apply c α ∈ level D.T α)
    (hf : ZFSet.IsFunc (aleph1In V) D.options f) (ho : γ.IsOrdinal)
    (hs : γ ⊆ aleph1In V) (hg : ∀ i ∈ γ, apply g i = apply f i)
    (he : ∀ i ∈ γ, D.Next c L i (restrict f i) (apply f i)) : D.Earlier γ c g := by
  refine ⟨fun _ h ↦ hn _ (hs h), fun i hi ↦ ?_, ?_⟩
  · rw [hg i hi]
    exact (he i hi).1
  intro β hb α ha w hw F hF
  have ha' := ho.isTransitive _ hb ha
  rw [hg α ha'] at hF
  rw [hg β hb]
  have hv := trans aleph1In_mem (hs ha')
  have hw' := trans (level_mem D.tree (hs hb)) hw
  refine (he β hb).2.2 _
    (D.pull_at hv (trans aleph1In_mem (hs hb)) (apply_mem hc hv) hw'
      (trans (he α ha').1.mem hF)) ⟨α, ha, w, hw, F, ?_, rfl⟩
  rwa [apply_restrict (isFunction_of_isFunc hf) (by rw [dom_eq_of_isFunc hf]; exact hs ha') ha]

/-- Recursively extend the given maximal family at level zero. -/
theorem families (hm : Merging D.T) (hy : y ∈ D.Y)
    (hc : c ∈ V) (hn : ∀ α ∈ aleph1In V, apply c α ∈ level D.T α)
    (hl : D.Full (level D.T ∅) (apply c ∅) L) :
    ∃ f ∈ V, D.Earlier (aleph1In V) c f ∧ apply f ∅ = L := by
  have h₀ : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨f, hf, hF, h⟩ := exists_recursion_of_definable aleph1In_mem isOrdinal_aleph1In
    D.options_mem (D.full_option h₀ hl) (D.def_next hc hl.mem)
  have step (γ) (hγ : γ ∈ aleph1In V) : D.Next c L γ (restrict f γ) (apply f γ) := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hs := isOrdinal_aleph1In.isTransitive _ hγ
      have he := D.earlier_of_next (g := restrict f γ) hc hn hF (isOrdinal_aleph1In.mem hγ)
        hs (fun _ hi ↦ apply_restrict (isFunction_of_isFunc hF) (by
          rw [dom_eq_of_isFunc hF]; exact hs hi) hi) (fun _ hi ↦ ih _ hi (hs hi))
      obtain ⟨H, hh⟩ := D.next_exists hm hy hc hl (hn _ hγ)
        (restrict_mem hf (trans aleph1In_mem hγ)) he
      exact h γ hγ ⟨H, D.full_option hγ hh.1, hh⟩
  exact ⟨f, hf, D.earlier_of_next hc hn hF isOrdinal_aleph1In (fun _ h ↦ h)
    (fun _ _ ↦ rfl) step, (step ∅ h₀).2.1 rfl⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
