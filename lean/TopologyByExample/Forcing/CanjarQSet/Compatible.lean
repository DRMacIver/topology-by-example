/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.TightnessKept.Steps
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Locally compatible stages given by ultrafilters

A condition is a finite set of natural numbers, its stem, together with a member of an ultrafilter,
and the stem is extended by elements of that member. This poset is locally compatible: for a
condition with the stem `s` below a condition with the stem `t` consider the conditions `(t, A)`
with `s \ t ⊆ A`. So under the continuum hypothesis a family which is unbounded with labels admits a
locally compatible stage, and this is a first-order property of the stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- A labelled stage which is locally compatible, where the neighbourhoods are indexed by pairs of
finite sets. -/
@[expose] def CompatibleStage (N : Set ZFSet.{u}) (O B' B Z F R : ZFSet.{u}) : Prop :=
  LabelledStage N O B' B Z F R ∧ ∃ V ∈ N, LocallyCompatible O R (ZFSet.prod F F) V

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S U : ZFSet.{u}}

/-- The order of pairs of a stem and a member of the ultrafilter is locally compatible. -/
private theorem Order.locallyCompatible {e R : ZFSet.{u}} (h : Order N S U e R)
    (hUN : U ∈ N) (hS : S ∈ N) (hinter : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) :
    ∃ V ∈ N, LocallyCompatible (aleph1In N) R (ZFSet.prod S S) V := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have he := h.enum
  let V := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ t ∈ S, ∃ s ∈ S,
    p = ZFSet.pair ξ (ZFSet.pair t s) ∧ ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair t A) ∈ e ∧
      ∀ k ∈ s, k ∈ t ∨ k ∈ A) (ZFSet.prod (aleph1In N) (ZFSet.prod S S))
  have hV {ξ t s : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (ht : t ∈ S) (hs : s ∈ S) :
      ZFSet.pair ξ (ZFSet.pair t s) ∈ V ↔
        ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair t A) ∈ e ∧ ∀ k ∈ s, k ∈ t ∨ k ∈ A := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr
      ⟨ht, hs⟩⟩, ξ, hξ, t, ht, s, hs, rfl, h⟩⟩
    rintro ⟨-, ξ', _, t', _, s', _, hp, h⟩
    obtain ⟨e1, hp⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨e2, e3⟩ := ZFSet.pair_inj.mp hp
    rwa [e1, e2, e3]
  refine ⟨V, ?_, fun ζ hζ η hη hζη ↦ ?_⟩
  · refine sep_mem' (prod_mem h1 (prod_mem hS hS)) ?_
    zfdef
  obtain ⟨s, hs, A, hA, hζe⟩ := h.get ζ hζ
  obtain ⟨t, ht, A', hA', hηe⟩ := h.get η hη
  obtain ⟨hts, hsA, -⟩ := (h.iff _ _ _ _ _ _ hζe hηe).mp hζη
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, (hV hη ht hs).mpr ⟨A', hA', hηe, hsA⟩,
    fun ξ hξ hξV ↦ ?_⟩
  obtain ⟨A'', hA'', hξe, hsA''⟩ := (hV hξ ht hs).mp hξV
  obtain ⟨ρ, hρ, hρe⟩ := h.put hs (hinter A hA A'' hA'')
  exact ⟨ρ, hρ, h.same hρe hζe fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    (h.iff _ _ _ _ _ _ hρe hξe).mpr ⟨hts, hsA'', fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩

/-- In a model of the continuum hypothesis, a family which is unbounded with labels in a smaller
model admits a locally compatible stage. -/
theorem exists_compatibleStage {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
    (hN : N₀ ⊆ N) (hch : CHIn N) {B : ZFSet.{u}} (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ B)
    (hu : LabelledUnbounded N (aleph1In N) B (powersetIn N₀ ZFSet.omega)
      (b3FinSubsetsIn N₀ ZFSet.omega)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ CompatibleStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B (powersetIn N₀ ZFSet.omega)
        (b3FinSubsetsIn N₀ ZFSet.omega) R := by
  obtain ⟨U, _, R, hU, h, hR⟩ := exists_labelled_order hN hch hB hinc hdown hmono hu
  exact ⟨R, h.rel, h.sub, hR,
    h.locallyCompatible hU.mem (hN (b3FinSubsetsIn_mem omega_mem)) hU.inter⟩

/-- The statement that a relation is locally compatible. The variables are the length, the relation
and the index set. -/
private theorem pure_compatible : PureFormula.{u} (fun T ρ ↦
    ∃ V ∈ T, ∀ ζ ∈ ρ 0, ∀ η ∈ ρ 0, ZFSet.pair ζ η ∈ ρ 1 → ∃ i ∈ ρ 2, ZFSet.pair η i ∈ V ∧
      ∀ ξ ∈ ρ 0, ZFSet.pair ξ i ∈ V → ∃ r ∈ ρ 0, ZFSet.pair r ζ ∈ ρ 1 ∧
        ZFSet.pair r ξ ∈ ρ 1) := by
  pure_terms

/-- The code of the parameters, with the index set for the neighbourhoods. -/
@[expose] noncomputable def compatibleParams (B' B Z F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.prod F F) (params B' B Z F)

/-- There is a first-order property, uniform in the model, which says that a relation is locally
compatible and is a stage if the family is unbounded with labels. -/
theorem exists_compatibleProperty : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (T : Set ZFSet.{u}) [TransitiveModel T] (R O B' B Z F : ZFSet.{u}), B' ∈ T → B ∈ T →
      Z ∈ T → F ∈ T → (Φ T (FSBook.env R O (compatibleParams B' B Z F)) ↔
        (LabelledUnbounded T O B Z F → LabelledStage T O B' B Z F R) ∧
          ∃ V ∈ T, LocallyCompatible O R (ZFSet.prod F F) V) := by
  obtain ⟨Φ, hΦ, h⟩ := exists_property.{u}
  -- the variables are `J, p, R, O, (J, p)`
  have h1 := hΦ.reindex (fun | 0 => 2 | 1 => 3 | _ => 1)
  have h2 := pure_compatible.{u}.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)
  refine ⟨_, ((PureDelta0.isPair 0 1 4).toPureFormula.and (h1.and h2)).ex.ex,
    fun T _ R O B' B Z F hB' hB hZ hF ↦ ?_⟩
  constructor
  · rintro ⟨p, -, J, -, e, h1, h2⟩
    change compatibleParams B' B Z F = ZFSet.pair J p at e
    obtain ⟨eJ, ep⟩ := ZFSet.pair_inj.mp e
    subst eJ ep
    refine ⟨(h T R O B' B Z F hB' hB hZ hF).mp ?_, h2⟩
    convert h1 using 1
    funext i
    rcases i with _ | _ | i <;> rfl
  · rintro ⟨h1, h2⟩
    have hp : params B' B Z F ∈ T := pair_mem omega_mem (pair_mem (singleton_mem (empty_mem _))
      (pair_mem hB' (pair_mem hB (pair_mem hZ hF))))
    refine ⟨_, hp, _, prod_mem hF hF, rfl, ?_, h2⟩
    convert (h T R O B' B Z F hB' hB hZ hF).mpr h1 using 1
    funext i
    rcases i with _ | _ | i <;> rfl

end TopologyByExample.Forcing.CanjarQSet
