/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Maximum.Diagrams
public import TopologyByExample.Forcing.Cichon.System.Strict

/-!
# Cichoń diagrams as reusable systems of posets

The collapsed positive cones give a diagram of ground posets.
We can forget the collapse data after recording the ordinal parameters
and the result for every generic. Each strict edge then has a quotient
continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

open Reflection Thinning Preparation

variable {I : Type} [PartialOrder I] {M : CTM.{u}} {D : ForcingDiagram M I}
    {v : I → Fin 10 → ZFSet.{u}}

/-- A ccc forcing diagram realising prescribed cardinal values in every run. -/
def Presents (D : ForcingDiagram M I) (v : I → Fin 10 → ZFSet.{u}) : Prop :=
  D.CCC ∧ ∀ G, ∀ hg : IsGeneric D.full G, Configuration M (D.model hg) v

theorem Presents.boolean (h : Presents D v) : Presents D.boolean v :=
  ⟨D.boolean_ccc_iff.mpr h.1, (D.boolean_iff (fun N => Configuration M N v)).mpr h.2⟩

theorem Presents.strict (h : Presents D v) : D.Strict := by
  intro G hg
  have hs := h.2 G hg
  exact ⟨fun i => (hs.adds i).strict (hs.ground i), fun i j hij =>
    ⟨hs.mono hij.le, fun hji => hij.not_ge ((hs.le_iff j i).mp hji)⟩⟩

theorem Presents.value (h : Presents D v) {i : I} {N : CTM.{u}} (hr : D.Reachable i N) :
    ExactIn N.carrier (v i) := by
  obtain ⟨G, hg, rfl⟩ := (D.reachable_iff i N).mp hr
  exact (h.2 G hg).exactIn i

theorem Presents.reindex (h : Presents D v) {J : Type} [PartialOrder J] (f : J ↪o I) :
    Presents (D.reindex f.toOrderHom) (v ∘ f) := by
  refine ⟨h.1, fun G hg => ?_⟩
  have hs := h.2 G hg
  refine ⟨fun i => hs.ground (f i), hs.mono.comp f.monotone,
    fun i => hs.exactIn (f i), fun i => ?_⟩
  obtain ⟨a, ha, hm, he⟩ := hs.marker (f i)
  exact ⟨a, ha, hm, fun j => (he (f j)).trans f.le_iff_le⟩

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
    {s : Hull.{u}} {F : I → CompleteSubalgebra B}

/-- The arrows of a reflected diagram, with the original ground and poset retained. -/
def system (c : ConeDiagram s F) (hm : Monotone F) : ForcingDiagram s.model I where
  full := c.full.poset
  obj i := (c.step i).poset
  incl i := c.toTop i
  map h := c.edge _ _ (hm h)
  map_id := c.edge_id
  map_comp _ _ := c.edge_comp _ _ _ _ _
  comm _ := c.triangle _ _ _

/-- A single collapsed order can be used for every demand made of the
same ambient algebra. -/
theorem same_full {P Q : ForcingPoset s.model.carrier}
    {A : ForcingPoset (Set.univ : Set ZFSet.{u})} (hp : Restriction s A P)
    (hq : Restriction s A Q) : P = Q := by
  have he := hp.1.trans hq.1.symm
  have hl := hp.2.1.trans hq.2.1.symm
  have ho := hp.2.2.trans hq.2.2.symm
  cases P
  cases Q
  congr

theorem Marked.systems [Countable I] {p : I → Targets.{u} 4} {z : ∀ i, RealName (F i)}
    (h : Marked p F z) (hc : BooleanCCC B) :
    ∀ᶠ s in hulls, ∀ P : ForcingPoset s.model.carrier, Restriction s (BooleanForcing.poset B) P →
      ∃ D : ForcingDiagram s.model I, D.full = P ∧ Presents D (entries s ∘ p) := by
  filter_upwards [h.models hc] with s hs P hp
  obtain ⟨c, hv⟩ := hs
  exact ⟨system c h.mono, same_full c.full.restrict hp, c.full_ccc hc, hv⟩

/-- Simultaneous exact values over one countable ground for arbitrary admissible parameters. -/
theorem systems [Finite I] (p : I → Targets.{u} 4) (hm : Monotone fun i => (p i).c) :
    ∀ᶠ s in hulls, ∃ D : ForcingDiagram s.model I, Presents D (entries s ∘ p) := by
  obtain ⟨B, _, hB, hc, F, z, h⟩ := finite_diagram p hm
  filter_upwards [h.models hc] with s hs
  obtain ⟨c, he⟩ := hs
  exact ⟨system c h.mono, c.full_ccc hc, he⟩

end TopologyByExample.Forcing.Cichon
