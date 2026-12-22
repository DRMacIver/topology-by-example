/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchCuts
public import TopologyByExample.Theorems.ArtinianAttachmentActions
import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Tactic.TypeStar

/-!
# Actions on branches

If homeomorphisms preserve the original subspace, their action on it
determines where every branch goes, provided the marks are incomparable.
An Artinian T₀ chain admits no nontrivial automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Branches

variable {X ι T : Type*} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

private theorem restrict (h : PreservesOld a T) (e : Branches a T ≃ₜ Branches a T) :
    ∃ f : X ≃ₜ X, ∀ x, e (old x) = old (f x) := by
  choose g hg using h
  have hg' (d : Branches a T ≃ₜ Branches a T) : Continuous (g d) := by
    rw [(old_closed (a := a) (T := T)).isEmbedding.continuous_iff,
      show old ∘ g d = d ∘ old from funext fun x ↦ (hg d x).symm]
    exact d.continuous.comp old_closed.continuous
  exact ⟨{
    toFun := g e
    invFun := g e.symm
    left_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.symm_apply_apply])
    right_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.apply_symm_apply])
    continuous_toFun := hg' _
    continuous_invFun := hg' _ }, hg _⟩

private def relabel (f : X ≃ₜ X) (s : Equiv.Perm ι) : Branches a T → Branches a T
  | old x => old (f x)
  | joint i => joint (s i)
  | tip i t => tip (s i) t

private theorem continuous_relabel (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i)) :
    Continuous (relabel (a := a) (T := T) f s) := by
  refine continuous_of_parts (old_closed.continuous.comp f.continuous)
    (fun i ↦ (tip_closed (s i)).continuous) (fun i ↦ ?_) (fun _ _ ↦ to_tip _ _)
  simp only [relabel, hs]
  exact to_mark _

private def action (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i)) :
    Branches a T ≃ₜ Branches a T where
  toFun := relabel f s
  invFun := relabel f.symm s.symm
  left_inv := by rintro (x | i | ⟨j, t⟩) <;> simp [relabel]
  right_inv := by rintro (x | i | ⟨j, t⟩) <;> simp [relabel]
  continuous_toFun := continuous_relabel _ _ hs
  continuous_invFun := continuous_relabel _ _ fun i ↦ by rw [← Equiv.apply_symm_apply s i, ← hs,
    Homeomorph.symm_apply_apply, Equiv.symm_apply_apply]

private theorem moves_joint (h : PreservesOld a T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (e : Branches a T ≃ₜ Branches a T) {i j : ι} (he : e (old (a i)) = old (a j)) :
    e (joint i) = joint j := by
  have hs := (to_mark i).map e.continuous
  rw [he] at hs
  cases hx : e (joint i) with
  | old x =>
    obtain ⟨y, hy⟩ := h e.symm x
    rw [← hx, e.symm_apply_apply] at hy
    contradiction
  | joint l =>
    rw [hx] at hs
    exact congrArg joint (ha _ _ (hs.map continuous_project))
  | tip l t =>
    rw [hx] at hs
    obtain ⟨z, hz⟩ := hs.mem_closed (tip_closed l).isClosed_range (mem_range_self _)
    contradiction

private theorem moves_tip (h : PreservesOld a T)
    (e : Branches a T ≃ₜ Branches a T) {i j : ι} (he : e (joint i) = joint j) (t : T) :
    ∃ u, e (tip i t) = tip j u := by
  have hs := (to_tip i t).map e.continuous
  rw [he] at hs
  cases hx : e (tip i t) with
  | old x =>
    obtain ⟨y, hy⟩ := h e.symm x
    rw [← hx, e.symm_apply_apply] at hy
    contradiction
  | joint l =>
    rw [hx] at hs
    have hl : joint j = (joint l : Branches a T) :=
      hs.mem_open (open_joint l) (mem_singleton _)
    cases e.injective ((he.trans hl).trans hx.symm)
  | tip l u =>
    rw [hx] at hs
    have hl := joint_branch.mp (hs.mem_open (open_branch l) (Or.inr (mem_range_self _)))
    exact ⟨u, by rw [hl]⟩

variable [Finite ι] [ArtinianSpace X] [T0Space X] [ArtinianSpace T] [T0Space T]

private theorem compare (e f : Branches a T ≃ₜ Branches a T) (z : Branches a T)
    (h : e z ⤳ f z) : e z = f z := by
  have h' := ArtinianSpace.reverse_specializes (f.symm.trans e) (f z) (by simpa using h)
  exact (h.antisymm (by simpa using h')).eq

variable [HereditarilyConnectedSpace T]

private theorem unique (h : PreservesOld a T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (e : Branches a T ≃ₜ Branches a T)
    (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i))
    (he : ∀ x, e (old x) = old (f x)) : e = action f s hs := by
  have hj (i : ι) : e (joint i) = joint (s i) :=
    moves_joint h ha e ((he _).trans (congrArg old (hs _)))
  apply Homeomorph.ext
  rintro (x | i | ⟨i, t⟩)
  · exact he _
  · exact hj _
  obtain ⟨u, hu⟩ := moves_tip h e (hj i) t
  have ht : action (T := T) f s hs (tip i t) = tip (s i) t := rfl
  rcases HereditarilyConnectedSpace.specializes_or_specializes u t with hab | hba
  · apply compare
    rw [hu, ht]
    exact hab.map (tip_closed _).continuous
  symm
  apply compare
  rw [hu, ht]
  exact hba.map (tip_closed _).continuous

/-- The action on the extension is the action on the original space, with
the stabiliser of each new point equal to the stabiliser of the mark. -/
theorem actions (h : PreservesOld a T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    ∃ F : (X ≃ₜ X) ≃* (Branches a T ≃ₜ Branches a T),
      ∀ f z, F f z = z ↔ f (project z) = project z := by
  choose s hs using hp
  have hinj : Function.Injective a := fun i j he ↦ ha i j (he ▸ specializes_rfl)
  let F (f) := action (T := T) f (s f) (hs f)
  have hu (f : X ≃ₜ X) (e : Branches a T ≃ₜ Branches a T)
      (he : ∀ x, e (old x) = old (f x)) : e = F f := unique h ha e f (s f) (hs f) he
  let G : (X ≃ₜ X) →* (Branches a T ≃ₜ Branches a T) :=
    { toFun := F
      map_one' := (hu _ 1 fun _ ↦ rfl).symm
      map_mul' f g := (hu _ (F f * F g) fun _ ↦ rfl).symm }
  have hin : Function.Injective G := fun f g he ↦ Homeomorph.ext fun x ↦
    old.inj (congrArg (fun e : Branches a T ≃ₜ Branches a T ↦ e (old x)) he)
  have hsur : Function.Surjective G := by
    intro e
    obtain ⟨f, hf⟩ := restrict h e
    exact ⟨f, (hu f e hf).symm⟩
  refine ⟨MulEquiv.ofBijective G ⟨hin, hsur⟩, fun f z ↦ ?_⟩
  change relabel f (s f) z = z ↔ _
  cases z <;> simp [relabel, project, hs, hinj.eq_iff]

open ChainAttachment (Stabilizers)

/-- Fixed points for every homeomorphism, and nontriviality of every
point stabiliser, pass in both directions. -/
theorem action_signs (h : PreservesOld a T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    (HomeomorphismFixedPointProperty (Branches a T) ↔ HomeomorphismFixedPointProperty X) ∧
    (Stabilizers (Branches a T) ↔ Stabilizers X) := by
  obtain ⟨F, hf⟩ := actions h ha hp
  have hn (f : X ≃ₜ X) : F f ≠ Homeomorph.refl _ ↔ f ≠ Homeomorph.refl _ := by
    change F f ≠ 1 ↔ f ≠ 1
    rw [← F.map_one, F.injective.ne_iff]
  refine ⟨⟨fun hc ↦ ⟨fun f ↦ ?_⟩, fun hc ↦ ⟨fun e ↦ ?_⟩⟩, ?_, ?_⟩
  · obtain ⟨z, hz⟩ := hc.out (F f)
    exact ⟨project z, (hf _ _).mp hz⟩
  · obtain ⟨f, rfl⟩ := F.surjective e
    obtain ⟨x, hx⟩ := hc.out f
    exact ⟨old x, (hf _ _).mpr hx⟩
  · intro hc x
    obtain ⟨e, he, he'⟩ := hc (old x)
    obtain ⟨f, rfl⟩ := F.surjective e
    exact ⟨f, (hf _ _).mp he, (hn f).mp he'⟩
  intro hc z
  obtain ⟨f, hfixed, hne⟩ := hc (project z)
  exact ⟨F f, (hf _ _).mpr hfixed, (hn _).mpr hne⟩

end TopologyByExample.Branches
