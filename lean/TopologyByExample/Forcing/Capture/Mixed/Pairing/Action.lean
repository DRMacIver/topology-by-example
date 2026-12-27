/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Setup
public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Choose

/-!
# The lifted action on vertical orders

The codes of all the common stages are fixed, including the code of
a successor stage in the preceding universe. Thus comparison in each
of their vertical orders is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- An isomorphism whose action preserves the forcing parameters. -/
structure Action (P : ForcingPoset V) (θ K N h : ZFSet.{u}) : Prop extends Knows P θ K where
  iso : IsoPair V θ K N h
  fixed : apply h P.P = P.P
  relation : apply h P.le = P.le
  first : apply h P.one = P.one

namespace Action

variable (h₀ : Action P θ K N h)
include h₀

/-- The image of a condition of the model is a condition. -/
theorem image (hk : p ∈ K) (hp : p ∈ P.P) : apply h p ∈ P.P :=
  h₀.fixed ▸ (h₀.iso.mem_iff hk h₀.points).mp hp

/-- Order is preserved on the model. -/
theorem le (hk : p ∈ K) (hl : q ∈ K) (hp : P.Le p q) : P.Le (apply h p) (apply h q) := by
  have h' := (h₀.iso.mem_iff (h₀.iso.model₁.pair hk hl) h₀.order).mp hp
  rw [h₀.iso.map_pair hk hl, h₀.relation] at h'
  exact h'

/-- The image of a reduction is again a reduction. -/
theorem reduction (h₁ : Action Q θ K N h) (hk : p ∈ K) (hl : q ∈ K) (hp : Reduces P Q p q) :
    Reduces P Q (apply h p) (apply h q) := by
  have hr : CaptureNoNew.Reduction (apply h P.P) (apply h P.le)
      (apply h Q.P) (apply h Q.le) (apply h p) (apply h q) :=
    (h₀.iso.transfer_list (CaptureNoNew.pure_reduction 0 1 2 3 4 5)
      [P.P, P.le, Q.P, Q.le, p, q] (by simp [h₀.points, h₀.order, h₁.points, h₁.order, hk, hl])
      hk).mp hp
  rw [h₀.fixed, h₀.relation, h₁.fixed, h₁.relation] at hr
  exact hr

/-- Both orders are available as parameters. -/
theorem equipped (h₁ : Action Q θ K N h) : CaptureNoNew.Equipped P Q θ K :=
  ⟨h₀.toModel, h₀.points, h₀.order, h₁.points, h₁.order⟩

end Action

namespace Setup

variable (s₀ : Setup Λ X) {ha : a ∈ Λ.δ} (hg : IsGeneric (Λ.hor ha) G)
  (hu : s₀.Common a)

include hu in
/-- A common ground parameter is fixed by the lifted action. -/
theorem fixed (hx : x ∈ s₀.K) (hy : x ∈ s₀.N) : apply (s₀.image hg) x = x := by
  have h₁ := (s₀.base.knows s₀.pair.iso.model₁ s₀.sub ha hu.left).top
  have h₂ := (s₀.base.knows s₀.pair.iso.model₂ s₀.sub' ha hu.right).top
  have hk := s₀.pair.iso.model₁.check_mem h₁ hx
  have he := s₀.eval hg hu hk (isName_check (Λ.hor ha).one_mem_P x)
  rwa [s₀.pair.fixed _ hk (s₀.pair.iso.model₂.check_mem h₂ hy), val_check hg.one_mem] at he

include hu in
/-- The action on any common order formed by this cut. -/
theorem at_stage (hb : s₀.Common b) (hs : b ⊆ insert a a)
    {P : ForcingPoset (Λ.world hg).carrier} (hp : Λ.Live G b P) :
    Action P s₀.θ (Λ.view hg s₀.K) (Λ.view hg s₀.N) (s₀.image hg) := by
  have hk : Λ.code b ∈ s₀.K := Λ.name_at hb.mem ▸
    model_apply s₀.pair.iso.model₁ (s₀.base.tables s₀.sub).2.2.2 hb.left
  have hn : Λ.code b ∈ s₀.N := Λ.name_at hb.mem ▸
    model_apply s₀.pair.iso.model₂ (s₀.base.tables s₀.sub').2.2.2 hb.right
  have ht := Λ.name_before ha hb.mem hs
  have he := s₀.eval hg hu hk ht
  rw [s₀.pair.fixed _ hk hn, hp.code] at he
  have hm : record P ∈ Λ.view hg s₀.K :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hk, ht, hp.code⟩
  obtain ⟨h₁, h₂, h₃⟩ := map_record (s₀.iso hg hu) hm he
  exact ⟨s₀.base.vertical hg s₀.pair.iso.model₁ s₀.sub hu.left hb.mem hb.left hs hp,
    s₀.iso hg hu, h₁, h₂, h₃⟩

include hu in
/-- The action on the current stage. -/
theorem current : Action (Λ.order hg) s₀.θ (Λ.view hg s₀.K) (Λ.view hg s₀.N) (s₀.image hg) :=
  s₀.at_stage hg hu hu (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (Λ.live hg)

include hu in
/-- The action on an earlier stage. -/
theorem old (hb : s₀.Common b) (hs : b ⊆ a) :
    Action (Λ.old hg hb.mem hs) s₀.θ (Λ.view hg s₀.K) (Λ.view hg s₀.N) (s₀.image hg) :=
  s₀.at_stage hg hu hb (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hs h)) (Λ.old_live hg hb.mem hs)

include hu in
/-- Lifted maps agree on the smaller lifted model. -/
theorem earlier (hb : s₀.Common b) (hs : b ⊆ a)
    (hx : x ∈ genericSubmodel (Λ.hor hb.mem) s₀.K (part (Λ.hor hb.mem) G)) :
    apply (s₀.image ((Λ.cut hb.mem ha hs).generic hg)) x = apply (s₀.image hg) x := by
  have c := Λ.cut hb.mem ha hs
  exact apply_sub (s₀.iso hg hu) (graph_sub c hg _ _ _)
    ((s₀.iso (c.generic hg) hb).pair_mem hx)

end Setup

/-- Compatibility on the common proper cuts is the input for the
chain condition at every stage. -/
def Compatible (Λ : Layout M) (X : ZFSet.{u}) :=
  ∀ s₀ : Setup Λ X, ∀ a, ∀ ha : a ∈ Λ.δ, s₀.Common a →
    ∀ G, ∀ hg : IsGeneric (Λ.hor ha) G,
      ∀ p ∈ (Λ.order hg).P, p ∈ Λ.view hg s₀.K → (Λ.order hg).Compat p (apply (s₀.image hg) p)

end TopologyByExample.Forcing.CapturePairing
