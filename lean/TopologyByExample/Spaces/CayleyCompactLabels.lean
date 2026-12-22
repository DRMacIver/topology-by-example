/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactQuotient
public import Mathlib.Topology.Instances.CantorSet

/-!
# Compact spaces of labels

The first Cantor sequence records an element of the group and the second
distinguishes parallel arrows. Together they specify a positive height
in the rigid square. Take the closure of the labelled arrows in the
compact space of source, target and first label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Cardinal

/-- The compact parameter space of parallel arrows. -/
abbrev Bits := ℕ → Bool

/-- Interleaving two label sequences gives a Cantor point. -/
def cantorCode : Bits × Bits ≃ₜ cantorSet :=
  (Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat)).trans
      cantorSetHomeomorphNatToBool.symm

/-- Translate and shrink the Cantor set into the upper half of the interval. -/
def height (p : Bits × Bits) : I :=
  ⟨((cantorCode p).val + 1) / 2, by
    obtain ⟨hl, hu⟩ := cantorSet_subset_unitInterval (cantorCode p).property
    exact ⟨by linarith, by linarith⟩⟩

theorem continuous_height : Continuous height := by
  have h := continuous_subtypeVal.comp cantorCode.continuous
  exact ((h.add continuous_const).div_const _).subtype_mk _

theorem height_ne (p : Bits × Bits) : height p ≠ 0 := by
  intro h
  have he : ((cantorCode p).val + 1) / 2 = 0 := congrArg Subtype.val h
  linarith [(cantorSet_subset_unitInterval (cantorCode p).property).1]

theorem height_injective : Injective height := by
  intro p q h
  apply cantorCode.injective
  apply Subtype.ext
  have he : ((cantorCode p).val + 1) / 2 = ((cantorCode q).val + 1) / 2 :=
    congrArg Subtype.val h
  linarith

theorem uncountable_bits : Uncountable Bits := by
  rw [← aleph0_lt_mk_iff, Bits, mk_arrow, lift_id, lift_id, mk_nat, mk_fintype,
    Fintype.card_bool]
  exact aleph0_lt_continuum

/-- The ordinary triples in the compact labelling relation. -/
def triple {G B : Type} [Group G] (ι : G → B) (l : G ↪ Bits) (g h : G) :
    B × B × Bits := (ι g, ι h, l (g⁻¹ * h))

/-- The compactification of the regular group orbit, together with label
and translation data. The last condition makes sure that passing to the
closure does not add any new labels between ordinary vertices. -/
structure Orbit (G B : Type) [Group G] [TopologicalSpace B] where
  /-- The dense orbit indexed by the group. -/
  incl : G → B
  injective : Injective incl
  dense : DenseRange incl
  /-- A distinct binary sequence for each group difference. -/
  label : G ↪ Bits
  /-- The extensions of left translations to the parameter space. -/
  translate : G → B ≃ₜ B
  regular : ∀ a g, translate a (incl g) = incl (a * g)
  invariant : ∀ h : B ≃ₜ B, MapsTo h (range incl) (range incl)
  unique : ∀ g h s, (incl g, incl h, s) ∈
    closure (range (fun z : G × G ↦ triple incl label z.1 z.2)) → s = label (g⁻¹ * h)

namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)

/-- The set of triples before adding the limit arrows. -/
abbrev ordinary := range fun z : G × G ↦ triple A.incl A.label z.1 z.2

/-- The compact family of arrows, including the Cantor coordinate. -/
abbrev Arrows := ↥(closure A.ordinary) × Bits

/-- The ordinary arrow from g to h with second label j. -/
def arrow (g h : G) (j : Bits) : A.Arrows :=
  (⟨triple A.incl A.label g h, subset_closure ⟨(g, h), rfl⟩⟩, j)

/-- The two incidence maps of the completed arrow family. -/
def endpoint : Bool → A.Arrows → B
  | false, z => z.1.val.1
  | true, z => z.1.val.2.1

theorem endpoint_cont (i : Bool) : Continuous (A.endpoint i) := by
  cases i
  · exact continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)
  exact continuous_snd.fst.comp (continuous_subtypeVal.comp continuous_fst)

theorem dense_arrows : DenseRange (fun z : G × G × Bits ↦ A.arrow z.1 z.2.1 z.2.2) := by
  let f : G × G → ↥(closure A.ordinary) :=
    fun z ↦ ⟨triple A.incl A.label z.1 z.2, subset_closure ⟨z, rfl⟩⟩
  have hd : DenseRange f := by
    rw [DenseRange, Subtype.dense_iff, ← range_comp]
    exact fun z hz ↦ hz
  have hh := hd.prodMap (denseRange_id (X := Bits))
  rintro ⟨x, j⟩
  exact closure_mono (show range (Prod.map f (id : Bits → Bits)) ⊆
      range (fun z : G × G × Bits ↦ A.arrow z.1 z.2.1 z.2.2) by
    rintro _ ⟨⟨⟨a, b⟩, k⟩, rfl⟩
    exact ⟨(a, b, k), rfl⟩) (hh (x, j))

variable [CompactSpace B] [T2Space B]

instance compact_arrows : CompactSpace A.Arrows := by
  have : CompactSpace ↥(closure A.ordinary) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  infer_instance

theorem endpoint_surj (i : Bool) : Surjective (A.endpoint i) := by
  have hs : range A.incl ⊆ range (A.endpoint i) := by
    rintro _ ⟨g, rfl⟩
    exact ⟨A.arrow g g (fun _ ↦ false), by cases i <;> rfl⟩
  exact range_eq_univ.mp ((isCompact_range (A.endpoint_cont i)).isClosed.closure_eq.symm.trans
    (A.dense.mono hs).closure_eq)

theorem many (i : Bool) (b : B) : ¬{e | A.endpoint i e = b}.Countable := by
  obtain ⟨⟨r, j⟩, hr⟩ := A.endpoint_surj i b
  let f (s : Bits) : {e | A.endpoint i e = b} := ⟨(r, s), by cases i <;> exact hr⟩
  have hf : Injective f := fun _ _ h ↦ congrArg (fun z ↦ z.val.2) h
  intro hc
  have := hc.to_subtype
  have := uncountable_bits
  exact not_countable hf.countable

/-- Complete the ordinary labelled bipartite graph before gluing in its edges. -/
def diagram : Diagram B A.Arrows where
  endpoint := A.endpoint
  mark e := height (e.1.val.2.2, e.2)
  nz _ := height_ne _
  endpoint_cont := A.endpoint_cont
  mark_cont := continuous_height.comp
    ((continuous_snd.snd.comp (continuous_subtypeVal.comp continuous_fst)).prodMk continuous_snd)
  many := A.many

end Orbit

end TopologyByExample.Cayley.Compact
