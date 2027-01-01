/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Planes

/-!
# Reading and writing cuts in a matching of planes

Finitely many punctures leave each plane connected. Conversely a continuous
choice of a side for each plane gives a separation after removing all joints
where the two prescribed sides disagree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

noncomputable section

open Filter
namespace AlternatingRows

namespace Planes

variable {S E : Type} [Countable E] (p : E → Bool → S)

/-- The only disagreements of the colouring are on edges joining different bits. -/
def changes (g : S → Bool) := {e | g (p e false) ≠ g (p e true)}

private theorem finite_lift {F : Set (Space p)} (hf : F.Finite) :
    (project p ⁻¹' F).Finite := by
  apply (hf.biUnion (fun y _ ↦ finite_fibre p y)).subset
  intro x hx
  exact mem_iUnion₂.mpr ⟨project p x, hx, rfl⟩

private theorem free_level {F : Set (Space p)} (hf : F.Finite) :
    ∃ t : ℝ × ℝ, ∀ s, project p (s, t) ∉ F := by
  obtain ⟨t, ht⟩ := ((finite_lift p hf).image Prod.snd).exists_notMem
  exact ⟨t, fun s h ↦ ht ⟨(s, t), h, rfl⟩⟩

private theorem punctured {F : Set (ℝ × ℝ)} (hf : F.Finite) : IsPreconnected Fᶜ := by
  have hr : 1 < Module.rank ℝ (ℝ × ℝ) := by
    rw [← Module.finrank_eq_rank, Module.finrank_prod, Module.finrank_self, Nat.one_lt_cast]
    decide
  exact (hf.countable.isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected

variable [TopologicalSpace S]

private theorem read {F : Set (Space p)} (hf : F.Finite) (f : Space p → Bool)
    (hc : ContinuousOn f Fᶜ) :
    ∃ g : S → Bool, Continuous g ∧ (changes p g).Finite ∧
      ∀ x : Source S, project p x ∉ F → f (project p x) = g x.1 := by
  obtain ⟨t, ht⟩ := free_level p hf
  let g (s : S) := f (project p (s, t))
  have hg : Continuous g :=
    hc.comp_continuous ((continuous_project p).comp (continuous_id.prodMk continuous_const)) ht
  have he (x : Source S) (hx : project p x ∉ F) : f (project p x) = g x.1 := by
    let j (u : ℝ × ℝ) := project p (x.1, u)
    have hj : Continuous j :=
      (continuous_project p).comp (continuous_const.prodMk continuous_id)
    have hfin : (j ⁻¹' F).Finite := (finite_lift p hf).preimage
      (f := Prod.mk x.1) (show Function.Injective (Prod.mk x.1 : ℝ × ℝ → Source S) from
        fun _ _ h ↦ (Prod.mk.inj h).2).injOn
    have hc' : ContinuousOn (f ∘ j) (j ⁻¹' F)ᶜ :=
      hc.comp hj.continuousOn (fun _ h ↦ h)
    exact (punctured hfin).constant hc' (show x.2 ∈ (j ⁻¹' F)ᶜ from hx)
      (show t ∈ (j ⁻¹' F)ᶜ from ht x.1)
  refine ⟨g, hg, (hf.preimage (inj_joint p).injOn).subset ?_, he⟩
  intro e h
  by_contra hn
  have hh (a : Bool) : f (joint p e) = g (p e a) := by
    rw [← project_port p e a]
    exact he _ (by rw [project_port]; exact hn)
  exact h ((hh false).symm.trans (hh true))

/-- It suffices to rule out nonconstant colourings of the index space with
finitely many disagreements. -/
theorem preconnected (h : ∀ g : S → Bool, Continuous g → (changes p g).Finite →
    ∀ s t, g s = g t) (F : Set (Space p)) (hf : F.Finite) : IsPreconnected Fᶜ := by
  apply isPreconnected_of_forall_constant
  intro f hc x hx y hy
  obtain ⟨g, hg, hfin, he⟩ := read p hf f hc
  obtain ⟨u, rfl⟩ := surj p x
  obtain ⟨v, rfl⟩ := surj p y
  exact (he u hx).trans ((h g hg hfin _ _).trans (he v hy).symm)

omit [TopologicalSpace S] in
private theorem spare (s : S) : project p (s, 0, 1) ∉ range (joint p) := by
  rintro ⟨e, he⟩
  rcases (equal p).mp he with h | ⟨d, _, b, -, h⟩
  · exact zero_ne_one (congrArg (fun x : Source S ↦ x.2.2) h)
  · exact one_ne_zero (congrArg (fun x : Source S ↦ x.2.2) h)

/-- Remove a set of joints covering all changes of a nonconstant continuous
assignment. Images of the closed sides now separate the remainder. -/
theorem separated [T1Space S] {g : S → Bool} (hg : Continuous g) {s t : S}
    (hne : g s ≠ g t) {A : Set (Space p)} (ha : A ⊆ range (joint p))
    (hc : ∀ e ∈ changes p g, joint p e ∈ A) : ¬IsPreconnected Aᶜ := by
  let U (b : Bool) := {x : Source S | g x.1 = b}
  have hu (b) : IsClosed (project p '' U b) :=
    closed_project p _ (isClosed_eq (hg.comp continuous_fst) continuous_const)
  have hw (u : S) : (Aᶜ ∩ project p '' U (g u)).Nonempty :=
    ⟨project p (u, 0, 1), fun h ↦ spare p u (ha h), (u, 0, 1), rfl, rfl⟩
  have hcover : Aᶜ ⊆ project p '' U (g s) ∪ project p '' U (g t) := by
    intro y _
    obtain ⟨x, rfl⟩ := surj p y
    have h : g x.1 = g s ∨ g x.1 = g t := by
      revert hne
      cases g s <;> cases g t <;> cases g x.1 <;> simp
    exact h.imp (fun h ↦ ⟨x, h, rfl⟩) (fun h ↦ ⟨x, h, rfl⟩)
  intro h
  obtain ⟨_, hy, ⟨x, hx, rfl⟩, z, hz, he⟩ :=
    isPreconnected_closed_iff.mp h _ _ (hu _) (hu _) hcover (hw s) (hw t)
  have hdiff : g x.1 ≠ g z.1 := fun h ↦ hne
    ((show g x.1 = g s from hx).symm.trans (h.trans hz))
  rcases (equal p).mp he with rfl | ⟨e, a, b, rfl, rfl⟩
  · exact hdiff rfl
  rw [project_port] at hy
  apply hy
  apply hc
  change g (p e b) ≠ g (p e a) at hdiff
  cases a <;> cases b <;> first | exact hdiff | exact Ne.symm hdiff | exact (hdiff rfl).elim

end Planes

end AlternatingRows
end
end TopologyByExample.LiphamComplexity
