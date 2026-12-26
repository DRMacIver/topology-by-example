/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Generic
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic

/-!
# Extending a generic through a prescribed Boolean piece

The dense-set argument is useful twice. It first selects witnesses
over a prefix generic. Iterating it externally gives a full generic
through any compatible condition, with the prescribed prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCuts

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- Run the generic-filter construction inside any family admitting
refinements in each ground-model dense set. -/
theorem generic_with {Q : ForcingPoset M.carrier} {B : ZFSet.{u} → Prop}
    (hp : p ∈ Q.P) (hb : B p)
    (hd : ∀ q ∈ Q.P, B q → ∀ D ∈ M.carrier, Q.IsDense D → ∃ r ∈ D, Q.Le r q ∧ B r) :
    ∃ G, IsGeneric Q G ∧ p ∈ G ∧ ∀ q ∈ G, ∃ r, Q.Le r q ∧ B r := by
  have : Nonempty M.carrier := ⟨⟨∅, empty_mem _⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat M.carrier
  let Y := {q // q ∈ Q.P ∧ B q}
  have hs (n : ℕ) (q : Y) : ∃ r : Y, Q.Le r.val q.val ∧
      (Q.IsDense (f n).val → r.val ∈ (f n).val) := by
    by_cases h : Q.IsDense (f n).val
    · obtain ⟨r, hr, hl, hv⟩ := hd q.val q.property.1 q.property.2 _ (f n).property h
      exact ⟨⟨r, hl.mem_left, hv⟩, hl, fun _ ↦ hr⟩
    exact ⟨q, .refl q.property.1, fun he ↦ (h he).elim⟩
  choose step hstep using hs
  let run : ℕ → Y := Nat.rec ⟨p, hp, hb⟩ step
  have hle {m n : ℕ} (h : m ≤ n) : Q.Le (run n).val (run m).val := by
    induction h with
    | refl => exact .refl (run _).property.1
    | @step n _ ih => exact (hstep n (run n)).1.trans ih
  let G := {q | ∃ n, Q.Le (run n).val q}
  have hm (n) : (run n).val ∈ G := ⟨n, .refl (run n).property.1⟩
  refine ⟨G, ⟨⟨?_, ⟨0, Q.le_one p hp⟩, ?_, ?_⟩, ?_⟩, hm 0, ?_⟩
  · rintro _ ⟨n, hl⟩
    exact hl.mem_right
  · rintro _ _ ⟨n, hl⟩ _ h
    exact ⟨n, hl.trans h⟩
  · rintro _ _ ⟨m, hu⟩ ⟨n, hv⟩
    exact ⟨_, hm (max m n), (hle (le_max_left _ _)).trans hu,
      (hle (le_max_right _ _)).trans hv⟩
  · intro D hD hd
    obtain ⟨n, hn⟩ := hf ⟨D, hD⟩
    have he : (f n).val = D := congrArg Subtype.val hn
    rw [← he] at hd ⊢
    exact ⟨_, hm (n+1), (hstep n (run n)).2 hd⟩
  · rintro _ ⟨n, hl⟩
    exact ⟨_, hl, (run n).property.2⟩

namespace Cut

variable (h : Cut P Q)
include h

/-- If the projection of a family is met then one of its members
has a reduction in the generic. -/
theorem choose (hg : IsGeneric P G) (ha : A ∈ V) (hh : Hit G (cover P Q A)) :
    ∃ a ∈ A, Hit G (shadow P Q a) := by
  obtain ⟨p, hp, hx⟩ := hh
  have hP := P.P_mem
  have hd : Definable1 V fun r ↦ ∃ a ∈ A, Reduces P Q r a := by
    unfold Reduces
    zfdef [definable_le P, def_compat Q]
  obtain ⟨r, hr, ⟨a, ha, hv⟩, -⟩ := hg.meets_definable_denseBelow hp hd fun q hq hl ↦ by
    obtain ⟨a, ha, hc⟩ := (mem_cover.mp hx).2 _ hq hl
    obtain ⟨r, hr, hrq, hv⟩ := h.below hq hc
    exact ⟨_, hr, hrq, _, ha, hv⟩
  exact ⟨_, ha, _, hr, mem_shadow.mpr ⟨hg.subset hr, hv⟩⟩

/-- A ground-model dense set is still dense after restricting to
conditions with reduction in the prefix generic. -/
theorem dense (hg : IsGeneric P G) (hq : q ∈ Q.P) (hh : Hit G (shadow P Q q))
    (hd : D ∈ V) (hd' : Q.IsDense D) :
    ∃ r ∈ D, Q.Le r q ∧ Hit G (shadow P Q r) := by
  have hqv := TransitiveModel.trans Q.P_mem hq
  let A := ZFSet.sep (fun r ↦ Q.Le r q) D
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [definable_le Q]) hd
  have hs : shadow P Q q ⊆ cover P Q A := by
    rw [← h.project_hull]
    refine shadow_sub _ _ (mem_cover.mpr ⟨hq, fun x hx hl ↦ ?_⟩)
    obtain ⟨r, hr, hv⟩ := hd' _ hx
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, hv.trans hl⟩, _, hv.mem_left, hv, .refl hv.mem_left⟩
  obtain ⟨r, hr, hv⟩ := h.choose hg ha (hh.mono hs)
  exact ⟨_, (ZFSet.mem_sep.mp hr).1, (ZFSet.mem_sep.mp hr).2, hv⟩

omit h in
/-- Any condition with reduction in the smaller generic extends it to
a full generic. -/
theorem extend {P Q : ForcingPoset M.carrier} (e : Cut P Q)
    (hg : IsGeneric P G) (hp : p ∈ Q.P) (hh : Hit G (shadow P Q p)) :
    ∃ J, IsGeneric Q J ∧ p ∈ J ∧ part P J = G := by
  obtain ⟨J, hj, hpj, hhj⟩ := generic_with (B := fun q ↦ Hit G (shadow P Q q)) hp hh
    fun _ hq hv _ hd hd' ↦ e.dense hg hq hv hd hd'
  have hsub : part P J ⊆ G := by
    intro q hq
    obtain ⟨r, hl, hr⟩ := hhj _ hq.2
    have hv := hr.mono (shadow_mono P hl)
    rw [e.old_shadow hq.1] at hv
    exact (hit_shadow hg hq.1).mp hv
  refine ⟨J, hj, hpj, Set.Subset.antisymm hsub fun q hq ↦ ?_⟩
  exact CapturePatterns.mem_of_compatible (e.generic hj) (hg.subset hq)
    fun _ hv ↦ hg.compat hq (hsub hv)

end Cut

end TopologyByExample.Forcing.CaptureCuts
