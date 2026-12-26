/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Preparation

/-!
# Patterns of guides

A pattern is a countable assignment which agrees modulo finite changes
with each member of the chosen coherent family. We can restrict the
available coordinates to any prescribed subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D B E F X s t v w p q i j k : ZFSet.{u}}

variable {wide : Bool}

/-- The properties of the family of assignments used for the iteration. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] (D B : ZFSet.{u})
    (wide : Bool := false) : Prop where
  coords : D ∈ V
  mem : B ∈ V
  sub : B ⊆ assignments V D wide
  coh : ∀ s ∈ B, ∀ t ∈ B, Coherent s t
  cover : ∀ X ∈ V, X ⊆ D → IsCountableIn V X → ∃ s ∈ B, X ⊆ dom s

/-- The patterns on all the coordinates. -/
def patterns (V : Set ZFSet.{u}) [TransitiveModel V] (D B : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.sep (fun s ↦ ∀ t ∈ B, CoherentIn V D s t) (assignments V D wide)

/-- The patterns with support restricted to `E`. -/
def onSet (V : Set ZFSet.{u}) [TransitiveModel V] (D B E : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.sep (fun s ↦ dom s ⊆ E) (patterns V D B wide)

/-- The patterns form a set of the model. -/
theorem patterns_mem (hD : D ∈ V) (hB : B ∈ V) (wide : Bool := false) :
    patterns V D B wide ∈ V :=
  sep_mem_of_definable (by zfdef [definable_coherentIn hD]) (assignments_mem hD)

/-- The restricted patterns form a set of the model. -/
theorem onSet_mem (hD : D ∈ V) (hB : B ∈ V) (hE : E ∈ V) : onSet V D B E wide ∈ V :=
  sep_mem_of_definable (by zfdef) (patterns_mem hD hB wide)

/-- Characterisation by domain restriction. -/
theorem mem_onSet : s ∈ onSet V D B E wide ↔ s ∈ patterns V D B wide ∧ dom s ⊆ E :=
  ZFSet.mem_sep

namespace System

variable (H : System V D B wide)
include H

/-- The conditions are precisely the assignments coherent with the given family. -/
theorem mem_patterns :
    s ∈ patterns V D B wide ↔ s ∈ assignments V D wide ∧ ∀ t ∈ B, Coherent s t := by
  rw [patterns, ZFSet.mem_sep]
  exact and_congr_right fun hs ↦ forall_congr' fun t ↦ forall_congr' fun ht ↦
    coherentIn_iff H.coords hs (H.sub ht)

/-- An anchor itself is a pattern. -/
theorem anchor (hs : s ∈ B) : s ∈ patterns V D B wide :=
  H.mem_patterns.mpr ⟨H.sub hs, H.coh s hs⟩

/-- The domain of a pattern lies in `D`. -/
theorem dom_subset (hs : s ∈ patterns V D B wide) : dom s ⊆ D :=
  dom_sub H.coords (H.mem_patterns.mp hs).1

/-- Patterns are functions. -/
theorem function (hs : s ∈ patterns V D B wide) : IsFunction s :=
  ((mem_assignments H.coords).mp (H.mem_patterns.mp hs).1).2.2.1

/-- The values of patterns are guide indices. -/
theorem value (hs : s ∈ patterns V D B wide) (h : ZFSet.pair i j ∈ s) : j ∈ letters V wide :=
  (ZFSet.pair_mem_prod.mp (((mem_assignments H.coords).mp (H.mem_patterns.mp hs).1).2.1 h)).2

/-- Patterns are elements of the model. -/
theorem internal (hs : s ∈ patterns V D B wide) : s ∈ V :=
  trans (patterns_mem H.coords H.mem wide) hs

/-- The domain of a pattern is countable. -/
theorem countable (hs : s ∈ patterns V D B wide) : IsCountableIn V (dom s) :=
  ((mem_assignments H.coords).mp (H.mem_patterns.mp hs).1).2.2.2

/-- The empty pattern. -/
theorem empty : ∅ ∈ patterns V D B wide :=
  H.mem_patterns.mpr ⟨empty_mem_assignments H.coords, fun _ _ ↦ agree_empty.coherent⟩

/-- Pairwise coherence of arbitrary patterns. -/
theorem coherent (hs : s ∈ patterns V D B wide) (ht : t ∈ patterns V D B wide) : Coherent s t := by
  obtain ⟨v, hv, hc⟩ := H.cover _ (dom_mem (H.internal hs)) (H.dom_subset hs) (H.countable hs)
  exact ((H.mem_patterns.mp hs).2 _ hv).trans ((H.mem_patterns.mp ht).2 _ hv).symm
    fun _ h ↦ hc (ZFSet.mem_inter.mp h).1

/-- Restriction of a pattern is a pattern. -/
theorem cut (hE : E ∈ V) (hs : s ∈ patterns V D B wide) : restrict s E ∈ patterns V D B wide := by
  obtain ⟨ha, h⟩ := H.mem_patterns.mp hs
  have hr : restrict s E ∈ assignments V D wide := by
    obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments H.coords).mp ha
    refine (mem_assignments H.coords).mpr ⟨restrict_mem hm hE, fun _ hx ↦ hp
      (mem_restrict.mp hx).1, isFunction_restrict hf,
      isCountableIn_of_subset (dom_mem (restrict_mem hm hE)) (dom_mem hm) ?_ hc⟩
    rw [dom_restrict]
    exact fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  exact H.mem_patterns.mpr ⟨hr, fun t ht ↦ (h t ht).mono
    (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)⟩

/-- The union of agreeing patterns is a pattern. -/
theorem union (hs : s ∈ patterns V D B wide) (ht : t ∈ patterns V D B wide) (ha : Agree s t) :
    s ∪ t ∈ patterns V D B wide := by
  obtain ⟨hs', h⟩ := H.mem_patterns.mp hs
  obtain ⟨ht', h'⟩ := H.mem_patterns.mp ht
  exact H.mem_patterns.mpr ⟨union_assignment H.coords hs' ht' ha,
    fun v hv ↦ (h v hv).union (h' v hv)⟩

/-- An assignment differing on only finitely many coordinates from a pattern on
a larger domain is itself a pattern. -/
theorem change (hs : s ∈ patterns V D B wide) (ht : t ∈ assignments V D wide)
    (hd : dom t ⊆ dom s) (hc : Coherent t s) : t ∈ patterns V D B wide :=
  H.mem_patterns.mpr ⟨ht, fun v hv ↦ hc.trans ((H.mem_patterns.mp hs).2 v hv)
    fun _ h ↦ hd (ZFSet.mem_inter.mp h).1⟩

/-- There is a pattern on exactly the given countable set. -/
theorem full (hX : X ∈ V) (hx : X ⊆ D) (hc : IsCountableIn V X) :
    ∃ t ∈ patterns V D B wide, dom t = X := by
  obtain ⟨s, hs, hd⟩ := H.cover X hX hx hc
  refine ⟨_, H.cut hX (H.anchor hs), ?_⟩
  rw [dom_restrict]
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).2,
    fun h ↦ ZFSet.mem_inter.mpr ⟨hd h, h⟩⟩

/-- A partial pattern extends to any countable larger domain. -/
theorem extend (hs : s ∈ patterns V D B wide) (hX : X ∈ V) (hx : X ⊆ D)
    (hc : IsCountableIn V X) (hd : dom s ⊆ X) :
    ∃ t ∈ patterns V D B wide, s ⊆ t ∧ dom t = X := by
  obtain ⟨t, ht, hdt⟩ := H.full hX hx hc
  have hdiff := sdiff_mem hX (dom_mem (H.internal hs))
  have ha : Agree s (restrict t (X \ dom s)) := fun _ _ _ hk hl ↦
    ((ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hl).2).2 (mem_dom.mpr ⟨_, hk⟩)).elim
  refine ⟨_, H.union hs (H.cut hdiff ht) ha, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), ?_⟩
  ext i
  constructor
  · intro hi
    obtain ⟨j, hj⟩ := mem_dom.mp hi
    rcases ZFSet.mem_union.mp hj with hj | hj
    · exact hd (mem_dom.mpr ⟨j, hj⟩)
    · exact (ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hj).2).1
  · intro hi
    by_cases hm : i ∈ dom s
    · obtain ⟨j, hj⟩ := mem_dom.mp hm
      exact mem_dom.mpr ⟨j, ZFSet.mem_union.mpr (.inl hj)⟩
    obtain ⟨j, hj⟩ := mem_dom.mp (hdt.symm ▸ hi : i ∈ dom t)
    exact mem_dom.mpr ⟨j, ZFSet.mem_union.mpr (.inr
      (pair_mem_restrict.mpr ⟨hj, ZFSet.mem_sdiff.mpr ⟨hi, hm⟩⟩))⟩

/-- The empty pattern has support in any set. -/
theorem empty_onSet (E : ZFSet.{u}) : ∅ ∈ onSet V D B E wide :=
  mem_onSet.mpr ⟨H.empty, fun _ h ↦ (ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec).elim⟩

/-- The pattern poset on the set of coordinates `E`. -/
def poset (hE : E ∈ V) : ForcingPoset V :=
  extensions (onSet_mem (wide := wide) H.coords H.mem hE) (H.empty_onSet E)

variable {H} {hE : E ∈ V}

/-- Membership in the pattern poset. -/
theorem mem_poset : s ∈ (H.poset hE).P ↔ s ∈ patterns V D B wide ∧ dom s ⊆ E :=
  mem_onSet

/-- A stronger pattern extends the graph. -/
theorem le_iff :
    (H.poset hE).Le s t ↔ s ∈ (H.poset hE).P ∧ t ∈ (H.poset hE).P ∧ t ⊆ s :=
  extensions_le

/-- A pair of patterns is compatible precisely when the graphs agree. -/
theorem compat_iff (hs : s ∈ (H.poset hE).P) (ht : t ∈ (H.poset hE).P) :
    (H.poset hE).Compat s t ↔ Agree s t := by
  constructor
  · rintro ⟨u, hu, h₁, h₂⟩ i j k hj hk
    exact (H.function (mem_poset.mp hu).1).2 i j k ((le_iff.mp h₁).2.2 hj) ((le_iff.mp h₂).2.2 hk)
  · intro ha
    obtain ⟨hs', hd⟩ := mem_poset.mp hs
    obtain ⟨ht', he⟩ := mem_poset.mp ht
    have hu : s ∪ t ∈ (H.poset hE).P := by
      refine mem_poset.mpr ⟨H.union hs' ht' ha, ?_⟩
      intro i hi
      obtain ⟨j, hj⟩ := mem_dom.mp hi
      exact (ZFSet.mem_union.mp hj).elim (fun h ↦ hd (mem_dom.mpr ⟨j, h⟩))
        fun h ↦ he (mem_dom.mpr ⟨j, h⟩)
    exact ⟨_, hu, le_iff.mpr ⟨hu, hs, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      le_iff.mpr ⟨hu, ht, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end System

end TopologyByExample.Forcing.CapturePatterns
