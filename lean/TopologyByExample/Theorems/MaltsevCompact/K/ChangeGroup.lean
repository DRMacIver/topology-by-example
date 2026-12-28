/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge

/-!
# Changing the acting group in degree-zero equivariant K

Restriction along a group homomorphism includes inflation from a
quotient and forgetting a factor in a product. It preserves direct sums,
pullbacks and twists.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}
variable {D H : Type} [Group D] [Group H]

/-- Change the action along a group homomorphism. -/
abbrev Base.change (s : D →* G) (X : Base G) : Base D where
  carrier := X
  act d := X.act (s d)
  cont d := X.cont (s d)
  unit x := by rw [map_one, X.unit]
  mul d e x := by rw [map_mul, X.mul]

/-- The same map with both actions changed. -/
abbrev Base.Map.change (s : D →* G) (f : Base.Map X Y) :
    Base.Map (X.change s) (Y.change s) := ⟨f.toFun, f.cont, fun d ↦ f.equiv (s d)⟩

/-- Change the action on a representation. -/
abbrev Rep.change (s : D →* G) (V : Rep G) : Rep D where
  carrier := V
  act d := V.act (s d)
  unit v := by rw [map_one, V.unit]
  mul d e v := by rw [map_mul, V.mul]

/-- Change the action on a bundle. -/
abbrev Bundle.change (s : D →* G) (E : Bundle X) : Bundle (X.change s) where
  V := E.V.change s
  p := E.p
  cont := E.cont
  idem := E.idem
  equiv d := E.equiv (s d)

/-- Change the action on a linear family. -/
def Bundle.Arrow.change (s : D →* G) {E F : Bundle X} (a : E.Arrow F) :
    (E.change s).Arrow (F.change s) :=
  ⟨a.a, a.cont, a.maps, fun d ↦ a.equiv (s d)⟩

/-- Change the action on an isomorphism. -/
def Bridge.change (s : D →* G) {E F : Bundle X} (a : Bridge E F) :
    Bridge (E.change s) (F.change s) := ⟨a.f.change s, a.r.change s, a.left, a.right⟩

theorem Bundle.Iso.change (s : D →* G) {E F : Bundle X} (h : E.Iso F) :
    (E.change s).Iso (F.change s) := by
  obtain ⟨a⟩ := Bridge.nonempty h
  exact (a.change s).iso

/-- Restriction of the group action on K classes. -/
def change (s : D →* G) : K₀ X →+ K₀ (X.change s) :=
  lift (fun E ↦ k (E.change s)) (fun _ _ h ↦ (h.change s).eq) (fun E F ↦
    k_add (E.change s) (F.change s))

theorem change_k (s : D →* G) (E : Bundle X) : change s (k E) = k (E.change s) :=
  lift_k _ _ _ _

theorem change_pull (s : D →* G) (f : Base.Map Y X) (q : K₀ X) :
    change s (pull f q) = pull (f.change s) (change s q) := by
  obtain ⟨E,F,rfl⟩ := represent q
  simp only [map_sub, change_k, pull_k]

theorem change_twist (s : D →* G) (χ : G →* Circle) (q : K₀ X) :
    change s (twist χ q) = twist (χ.comp s) (change s q) := by
  obtain ⟨E,F,rfl⟩ := represent q
  simp only [map_sub, change_k, twist_k]
  rfl

theorem change_comp (s : D →* G) (t : H →* D) (q : K₀ X) :
    change t (change s q) = change (s.comp t) q := by
  obtain ⟨E,F,rfl⟩ := represent q
  simp only [map_sub, change_k]
  rfl

theorem change_id (q : K₀ X) : change (MonoidHom.id G) q = q := by
  obtain ⟨E,F,rfl⟩ := represent q
  simp only [map_sub, change_k]
  rfl

end TopologyByExample.MaltsevCompact.K
