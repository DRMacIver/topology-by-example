/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Prod
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Complex.Circle

/-!
# Compact group spaces and finite complex representations

We use concrete compact Hausdorff spaces and finite-dimensional complex
representations of a discrete group. Throughout the applications the
group is finite. The base and the representation need not be faithful.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G]

/-- A compact Hausdorff space with an action by homeomorphisms. -/
structure Base (G : Type) [Group G] where
  /-- Underlying compact space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [compact : CompactSpace carrier]
  [hausdorff : T2Space carrier]
  /-- The group action. -/
  act : G → carrier → carrier
  cont : ∀ g, Continuous (act g)
  unit : ∀ x, act 1 x = x
  mul : ∀ g h x, act (g * h) x = act g (act h x)

attribute [instance] Base.top Base.compact Base.hausdorff

instance : CoeSort (Base G) Type := ⟨Base.carrier⟩

namespace Base

/-- The trivial action. -/
abbrev trivial (G : Type) [Group G] (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] :
    Base G where
  carrier := Y
  act _ := id
  cont _ := continuous_id
  unit _ := rfl
  mul _ _ _ := rfl

/-- Cartesian product with diagonal action. -/
abbrev prod (X Y : Base G) : Base G where
  carrier := X × Y
  act g p := (X.act g p.1, Y.act g p.2)
  cont g := ((X.cont g).comp continuous_fst).prodMk ((Y.cont g).comp continuous_snd)
  unit p := Prod.ext (X.unit p.1) (Y.unit p.2)
  mul g h p := Prod.ext (X.mul g h p.1) (Y.mul g h p.2)

/-- The cylinder, with the given action on the second factor. -/
abbrev cylinder (X : Base G) := (trivial G I).prod X

/-- A continuous equivariant map of base spaces. -/
structure Map (X Y : Base G) where
  /-- Underlying map. -/
  toFun : X → Y
  cont : Continuous toFun
  equiv : ∀ g x, toFun (X.act g x) = Y.act g (toFun x)

variable {X Y Z : Base G}

instance : CoeFun (Map X Y) (fun _ ↦ X → Y) := ⟨Map.toFun⟩

@[ext]
theorem Map.ext {f g : Map X Y} (e : ∀ x, f x = g x) : f = g := by
  obtain ⟨f, _, _⟩ := f
  obtain ⟨g, _, _⟩ := g
  have he : f = g := funext e
  subst g
  rfl

/-- Identity equivariant map. -/
def ident (X : Base G) : Map X X := ⟨id, continuous_id, fun _ _ ↦ rfl⟩

/-- Composition of equivariant maps. -/
def Map.comp (f : Map Y Z) (g : Map X Y) : Map X Z :=
  ⟨f ∘ g, f.cont.comp g.cont, fun a x ↦ by rw [comp_apply, comp_apply, g.equiv, f.equiv]⟩

/-- First projection. -/
def fst (X Y : Base G) : Map (X.prod Y) X :=
  ⟨Prod.fst, continuous_fst, fun _ _ ↦ rfl⟩

/-- Second projection. -/
def snd (X Y : Base G) : Map (X.prod Y) Y :=
  ⟨Prod.snd, continuous_snd, fun _ _ ↦ rfl⟩

/-- Pair two maps with the same domain. -/
def Map.pair (f : Map X Y) (g : Map X Z) : Map X (Y.prod Z) :=
  ⟨fun x ↦ (f x, g x), f.cont.prodMk g.cont, fun a x ↦ Prod.ext (f.equiv a x) (g.equiv a x)⟩

/-- Embed one end or an intermediate level in a cylinder. -/
def atTime (X : Base G) (t : I) : Map X X.cylinder :=
  ⟨fun x ↦ (t, x), continuous_const.prodMk continuous_id, fun _ _ ↦ rfl⟩

end Base

/-- A finite-dimensional complex representation. -/
structure Rep (G : Type) [Group G] where
  /-- Underlying vector space. -/
  carrier : Type
  [norm : NormedAddCommGroup carrier]
  [space : NormedSpace ℂ carrier]
  [fin : FiniteDimensional ℂ carrier]
  /-- The linear action. -/
  act : G → carrier →L[ℂ] carrier
  unit : ∀ v, act 1 v = v
  mul : ∀ g h v, act (g * h) v = act g (act h v)

attribute [instance] Rep.norm Rep.space Rep.fin

instance : CoeSort (Rep G) Type := ⟨Rep.carrier⟩

namespace Rep

/-- The one-dimensional trivial representation. -/
abbrev one (G : Type) [Group G] : Rep G where
  carrier := ℂ
  act _ := 1
  unit _ := rfl
  mul _ _ _ := rfl

/-- Direct sum. -/
abbrev add (V W : Rep G) : Rep G where
  carrier := V × W
  act g := (V.act g).prodMap (W.act g)
  unit v := Prod.ext (V.unit v.1) (W.unit v.2)
  mul g h v := Prod.ext (V.mul g h v.1) (W.mul g h v.2)

/-- Twist the action by a character. -/
abbrev twist (V : Rep G) (χ : G →* Circle) : Rep G where
  carrier := V
  act g := (χ g : ℂ) • V.act g
  unit v := by simp [V.unit]
  mul g h v := by simp [V.mul, mul_smul, smul_comm (χ g : ℂ) (χ h : ℂ)]

theorem cancel (V : Rep G) (g : G) (v : V) : V.act g (V.act g⁻¹ v) = v := by
  rw [← V.mul, mul_inv_cancel, V.unit]

end Rep

end TopologyByExample.MaltsevCompact.K
