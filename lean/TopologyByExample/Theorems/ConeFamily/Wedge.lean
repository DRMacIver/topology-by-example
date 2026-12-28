/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeFamily.Transport
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.SparseTwin034

/-!
# Null attachments and wedges with suspensions

A constant attachment gives the one-point union with the quotient of
a cylinder collapsing its ends separately. This description also
works for a specified parametrization of that quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Function

namespace TopologyByExample.ConeFamily

open scoped unitInterval ContinuousMap

variable {X Y S : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace S]

/-- The quotient of a cylinder obtained by collapsing each end separately
can be used to split off a constant cone attachment. -/
def wedgeOfEnds (F : C(S × I, Y)) (hq : IsQuotientMap F)
    (he : ∀ s s' t t', F (s, t) = F (s', t') ↔ t = t' ∧ (t = 0 ∨ t = 1 ∨ s = s'))
    (x : X) (s : S) :
    Single (ContinuousMap.const S x) ≃ₜ WedgeAt X Y x (F (s, 0)) := by
  let p : Unit → C(S, X) := fun _ ↦ .const S x
  let W := WedgeAt X Y x (F (s, 0))
  let b : C(X, W) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩
  let d : C(I × S, W) := ⟨fun z ↦ WedgeAt.inr (F z.swap),
    WedgeAt.continuous_inr.comp (F.continuous.comp continuous_swap)⟩
  have bot (s' : S) : d (0, s') = b x := by
    change WedgeAt.inr (F (s', 0)) = WedgeAt.inl x
    rw [(he s' s 0 0).mpr ⟨rfl, Or.inl rfl⟩, WedgeAt.inr_base, WedgeAt.inl_base]
  have top (s' s'' : S) : d (1, s') = d (1, s'') :=
    congrArg WedgeAt.inr ((he _ _ _ _).mpr ⟨rfl, Or.inr (Or.inl rfl)⟩)
  let f : C(Space p, W) := paste b (fun _ ↦ d) (fun _ ↦ bot) (fun _ ↦ top)
  let c : C(S × I, Space p) := ⟨fun z ↦ cell p () z.swap,
    (cell p ()).continuous.comp continuous_swap⟩
  have hc : FactorsThrough c F := by
    rintro ⟨a, t⟩ ⟨a', t'⟩ h
    obtain ⟨rfl, rfl | rfl | rfl⟩ := (he _ _ _ _).mp h
    · exact (cell_zero p () a).trans (cell_zero p () a').symm
    · exact vertex_eq p () a a'
    · rfl
  let k := hq.lift c hc
  have hk (a : S) (t : I) : k (F (a, t)) = cell p () (t, a) :=
    DFunLike.congr_fun (hq.lift_comp c hc) (a, t)
  have hag : incl p x = k (F (s, 0)) := by
    rw [hk, cell_zero]
    rfl
  let g : W → Space p := WedgeAt.paste (incl p) k
  refine ⟨⟨f, g, ?_, ?_⟩, f.continuous, WedgeAt.continuous_paste
    (incl p).continuous k.continuous hag⟩
  · refine cases p (fun a ↦ WedgeAt.paste_inl _ _ a) ?_
    rintro ⟨⟩ ⟨t, a⟩
    exact (WedgeAt.paste_inr _ _ hag (F (a, t))).trans (hk a t)
  · intro z
    have h : z ∈ Set.range (WedgeAt.inl (X := X) (Y := Y)
        (x₀ := x) (y₀ := F (s, 0))) ∪ Set.range WedgeAt.inr :=
      WedgeAt.range_inl_union_range_inr.symm ▸ Set.mem_univ z
    rcases h with ⟨a, rfl⟩ | ⟨y, rfl⟩
    · exact congrArg f (WedgeAt.paste_inl (incl p) k a)
    obtain ⟨⟨a, t⟩, rfl⟩ := hq.surjective y
    exact congrArg f ((WedgeAt.paste_inr _ _ hag (F (a, t))).trans (hk a t))

variable [CompactSpace S] [T2Space S]

/-- A constant attachment is the wedge with the unreduced suspension. -/
def singleConstant (x : X) (s : S) :
    Single (ContinuousMap.const S x) ≃ₜ WedgeAt X (CWSuspension S) x
      (CWSuspension.q (s, 0)) :=
  wedgeOfEnds ⟨CWSuspension.q, CWSuspension.continuous_q⟩
    CWSuspension.quotient CWSuspension.eq_iff x s

/-- A nullhomotopic attachment splits off the suspension, up to homotopy. -/
theorem single_null {f : C(S, X)} {x : X} (s : S) (hf : f.Homotopic (.const S x)) :
    Nonempty (Single f ≃ₕ WedgeAt X (CWSuspension S) x (CWSuspension.q (s, 0))) := by
  let : Nonempty S := ⟨s⟩
  obtain ⟨e⟩ : Nonempty (Single f ≃ₕ Single (ContinuousMap.const S x)) :=
    equivalent (fun _ ↦ hf)
  exact ⟨e.trans (singleConstant x s).toHomotopyEquiv⟩

end TopologyByExample.ConeFamily
