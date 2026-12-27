/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Frame.Events.OpenVariables
public import TopologyByExample.Forcing.Capture.Iteration.Pure.AssignedVariable
public import TopologyByExample.Forcing.Capture.Signs.Letters.GuidePoint
public import TopologyByExample.Forcing.Capture.Signs.Letters.NamedPatterns
public import TopologyByExample.Forcing.Model.Elements

/-!
# Joint readings on the last forcing

Freeze one name for the graph of a whole family at a suffix assignment.
In the prefix extension the last forcing then has an internal family
reading each of the original variables, with Borel graphs in all generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CaptureEvents CapturePatterns CaptureFrame CaptureTraces
open ForcingPoset.ElementName

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X Y S T E s A : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W Y) (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
  (hc : C.Sound f (insert j j)) (hs : C.Pattern j s)

include hc hs

/-- Any configuration test in the augmented order has a simultaneous
reading on the last forcing, at this prefix generic and suffix assignment. -/
theorem read_named (h : Base M.carrier X S) (hs₀ : Sections M.carrier X)
    (he : Named I.augmented S (tests M.carrier X S) E) :
    ∃ F, Code Q S F ∧ ∀ x : Q.Generics,
      eval S F x.val ∈ tests ((M.extend _ hg).extend _ x.property).carrier X S ∧
        ∀ t ∈ S, Happens F x.val t ↔ Happens E (B.assigned hg hQ s x) t := by
  obtain ⟨F, hf, hr⟩ :=
    I.follows_named hc (hs.tail I.prev.mem I.mem (subset_insert_self _)) h.basis he
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let D := (B.lastMap hg hQ).dense
  have hh := D.pull_code (T := S) (hv h.mem_S) (hv hf.mem)
  refine ⟨_, hh, fun x ↦ ?_⟩
  have hx := I.from_quotient I.prev (subset_insert_self _) hg (D.inverse_generic x.property)
  refine ⟨?_, fun _ ht ↦ (D.happens_pull x.property ht).trans (hr _ hx _ ht)⟩
  have hl : (M.extend _ hx).carrier ⊆ ((M.extend _ hg).extend _ x.property).carrier :=
    (D.assemble_extension (subset_insert_self _) x.property).subset
  have hp := (h.lift (W := (M.extend _ hx).carrier)
    (subset_genericExtension _ hx.one_mem)).tests_mono hl
      (((configuration_iff h hs₀).mp hf).2 _ hx)
  exact Capture.Trace.Test.of_iff hp fun _ ht ↦ (D.happens_pull x.property ht).symm

/-- Each individual name admits a reading. -/
theorem read_variable (ht : T ∈ M.carrier) (he : Graph I.augmented T E) :
    ∃ a : Q.ElementName T, B.Reads hg hQ s E a := by
  obtain ⟨y, hy, hys, hd⟩ := I.total_slice (hs.tail I.prev.mem I.mem (subset_insert_self _)) hc he
  obtain ⟨a, -, hr⟩ := B.read_slice hg hQ hs ht he hy hys hd
  exact ⟨a, hr⟩

variable {v : ZFSet.{u} → I.augmented.ElementName T}

/-- Read a whole Borel family using one internal family in the prefix. -/
theorem read_variables (h : Base M.carrier X S) (hs₀ : Sections M.carrier X)
    (ht : T ∈ M.carrier) (hsub : T ⊆ S) (hA : A ∈ M.carrier)
    (ha : ∀ t ∈ S, (v t).Realizes (apply A t)) (hb : BorelGraph X S v) :
    ∃ b : ZFSet.{u} → Q.ElementName T, VariableFamily S b ∧ BorelGraph X S b ∧
      ∀ t ∈ S, B.Reads hg hQ s (apply A t) (b t) := by
  obtain ⟨u, -⟩ := B.read_variable hg hQ hc hs ht
    ((graph_iff ht).mpr ⟨_, ha _ h.domain.empty⟩)
  let y := B.assignedPoint hg hQ hc hs
  have hv : VariableFamily S v := ⟨A, hA, ha⟩
  obtain ⟨E, he⟩ := hv.events h.mem_S h.domain
  obtain ⟨F, hf, hg'⟩ := B.read_named hg hQ hc hs h hs₀ (he.named hb h hs₀)
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hd : Definable3 (M.extend _ hg).carrier fun t p z ↦ At F p (ZFSet.pair t z) := by
    have hm := hf.mem
    unfold At
    zfdef
  have eq (t) (ht' : t ∈ S) (x : Q.Generics) (z) (hz : z ∈ S) :
      Happens F x.val (ZFSet.pair t z) ↔ (v t).eval (y x) = z :=
    ((hg' x).2 _ (h.domain.pair ht' hz)).trans
      (he.pair h.domain (y x) ht' hz)
  obtain ⟨b, hv', he'⟩ := VariableFamily.of_pred (w := fun t x ↦ (v t).eval (y x))
    u (hv h.mem_S) (hv ht) hd (fun _ _ _ _ _ _ hl _ _ ↦ hf.down hl)
    (fun t _ x ↦ (v t).mem (y x)) (fun t ht' x z hz ↦ eq t ht' x z (hsub hz))
  refine ⟨b, hv', fun x ↦ ⟨_, (hg' x).1, fun t ht' z hz ↦ ?_⟩,
    fun t ht' x z ↦ ?_⟩
  · rw [he' _ ht' x]
    exact hf.eval_iff.trans (eq t ht' x z hz)
  rw [he' _ ht' x]
  exact (ha t ht').iff (y x) z

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
