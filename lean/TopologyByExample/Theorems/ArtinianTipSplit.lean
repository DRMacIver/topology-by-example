/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipStems
public import TopologyByExample.Theorems.ArtinianTipMaps

/-!
# Recovering the factors of a symmetry

The restriction to ordinary fibres acts on a genuine product.
Long initial chains force it to preserve vertical lines. The
second coordinate is therefore locally constant as the first
coordinate varies, and hence constant by connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open RigidChainProduct

variable [ArtinianSpace F] [ArtinianSpace Y]

private theorem old_image (e : TipProduct F Y ≃ₜ TipProduct F Y) (a : F × Base Y) :
    ∃ b, e (old a) = old b := by
  cases he : e (old a) with
  | old b => exact ⟨b, rfl⟩
  | tip t =>
    have hc : IsClosed ({old a} : Set (TipProduct F Y)) := by
      simpa [← he] using e.symm.isClosedMap _ (closed_tip t)
    simp [closed_iff] at hc

private theorem tip_image (e : TipProduct F Y ≃ₜ TipProduct F Y) (t : closedPoints Y) :
    ∃ s, e (tip t) = tip s := by
  apply (closed_iff _).mp
  simpa using e.isClosedMap _ (closed_tip t)

private theorem restrict (e : TipProduct F Y ≃ₜ TipProduct F Y) :
    ∃ r : F × Base Y ≃ₜ F × Base Y, ∀ a, e (old a) = old (r a) := by
  choose g hg using old_image (F := F) (Y := Y)
  have hc (d : TipProduct F Y ≃ₜ TipProduct F Y) : Continuous (g d) := by
    rw [(old_open (F := F) (Y := Y)).isEmbedding.continuous_iff,
      show old ∘ g d = d ∘ old from funext fun x ↦ (hg d x).symm]
    exact d.continuous.comp old_open.continuous
  exact ⟨{
    toFun := g e
    invFun := g e.symm
    left_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.symm_apply_apply])
    right_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.apply_symm_apply])
    continuous_toFun := hc _
    continuous_invFun := hc _ }, hg _⟩

variable [Finite F] [T0Space F] [ConnectedSpace F] [T0Space Y] [ConnectedSpace (Base Y)]

private theorem constant (h : InitialChains (Base Y) (Nat.card F))
    (e : TipProduct F Y ≃ₜ TipProduct F Y) (a : F) (x : TipProduct F Y) :
    proj (e (line a (proj x))) = proj (e x) := by
  have : ArtinianSpace (Base Y) := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have : AlexandrovDiscrete F := ArtinianSpace.alexandrov
  rcases x with ⟨b, y⟩ | t
  · change proj (e (line a y.val)) = _
    obtain ⟨r, hr⟩ := restrict e
    rw [line_old, hr, hr]
    exact congrArg Subtype.val
      (((InitialChains.preserves (X := F) h).locallyConstant r y).apply_eq_of_preconnectedSpace a b)
  change proj (e (line a t.val)) = _
  rw [line_tip]

private noncomputable def induced (h : InitialChains (Base Y) (Nat.card F))
    (e : TipProduct F Y ≃ₜ TipProduct F Y) (a : F) : Y ≃ₜ Y where
  toFun := proj ∘ e ∘ line a
  invFun := proj ∘ e.symm ∘ line a
  left_inv y := by
    change proj (e.symm (line a (proj (e (line a y))))) = _
    rw [constant h, e.symm_apply_apply, proj_line]
  right_inv y := by
    change proj (e (line a (proj (e.symm (line a y))))) = _
    rw [constant h, e.apply_symm_apply, proj_line]
  continuous_toFun := continuous_proj.comp (e.continuous.comp (continuous_line a))
  continuous_invFun := continuous_proj.comp (e.symm.continuous.comp (continuous_line a))


/-- Every symmetry acts independently on the two factors. -/
theorem split (h : InitialChains (Base Y) (Nat.card F))
    (e : TipProduct F Y ≃ₜ TipProduct F Y) : ∃ p, action p = e := by
  have : ArtinianSpace (Base Y) := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  obtain ⟨r, hr⟩ := restrict e
  let s := InitialChains.preserves (X := F) h
  let f := baseOfLines s r (Classical.arbitrary (Base Y))
  let g := induced h e (Classical.arbitrary F)
  have hg (x : TipProduct F Y) : g (proj x) = proj (e x) := constant h e _ _
  refine ⟨(f, g), Homeomorph.ext ?_⟩
  rintro (⟨a, y⟩ | t)
  · have hy := hg (old (a, y))
    rw [hr] at hy ⊢
    exact congrArg old (Prod.ext (s r a _ y) (Subtype.ext hy))
  obtain ⟨v, hv⟩ := tip_image e t
  have ht := hg (tip t)
  rw [hv] at ht ⊢
  exact congrArg tip (Subtype.ext ht)

/-- A group isomorphism giving the action on every point. -/
theorem actions (h : InitialChains (Base Y) (Nat.card F)) :
    ∃ e : (F ≃ₜ F) × (Y ≃ₜ Y) ≃* (TipProduct F Y ≃ₜ TipProduct F Y), ∀ p, e p = action p :=
  ⟨MulEquiv.ofBijective action ⟨injective, split h⟩, fun _ ↦ rfl⟩

end TopologyByExample.TipProduct
