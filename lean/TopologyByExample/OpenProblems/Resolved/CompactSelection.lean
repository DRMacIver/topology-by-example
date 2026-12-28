/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic.Choose

/-!
# Selecting a point of a compact fiber by its least Cantor address

Use the first address in a Cantor surjection. A closed test passes at
the selected point precisely if at every rational threshold admitting
a witness, the same threshold admits a witness passing the test. Both
existence tests are closed by compactness, giving a Gδ condition.

This supplies the selectors for the construction of van Mill and Pol,
*A complete C-space whose square is strongly infinite-dimensional*,
Israel J. Math. 154 (2006), 209–220.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed relations remain Gδ when tested against this selection, on
the indicated domain. The parameter in the test can vary continuously. -/
def ClosedTests (D : Set X) (s : X → Y) : Prop :=
  ∀ {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] (p : Z → X), Continuous p →
    ∀ T : Set (Z × Y), IsClosed T → IsGδ {z | p z ∈ D ∧ (z, s (p z)) ∈ T}

/-- Nonempty fibers of a binary relation. -/
def domain (R : Set (X × Y)) : Set X := {x | ∃ y, (x, y) ∈ R}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem of_address {C : Type} [TopologicalSpace C] [CompactSpace C]
    {r : C → ℝ} (hr : Continuous r) (hi : Function.Injective r)
    {F : Set C} (hf : IsClosed F) (a : C) (_ha : a ∈ F)
    (hm : ∀ b ∈ F, r a ≤ r b) {T : Set C} (ht : IsClosed T)
    (h : ∀ q : ℚ, r a ≤ q → ∃ b ∈ F ∩ T, r b ≤ q) :
    a ∈ T := by
  obtain ⟨q, hq⟩ := exists_rat_gt (r a)
  obtain ⟨b, hb, -⟩ := h q hq.le
  obtain ⟨c, hc, hmin⟩ :=
    (hf.inter ht).isCompact.exists_isMinOn ⟨b, hb⟩ hr.continuousOn
  suffices r a = r c from hi this ▸ hc.2
  refine le_antisymm (hm c hc.1) (le_of_not_gt fun hlt ↦ ?_)
  obtain ⟨t, ht₁, ht₂⟩ := exists_rat_btwn hlt
  obtain ⟨b', hb', h'⟩ := h t ht₁.le
  exact ht₂.not_ge ((hmin hb').trans h')

private theorem domain_closed [CompactSpace Y] {R : Set (X × Y)} (hr : IsClosed R) :
    IsClosed (domain R) := by
  have he : domain R = Prod.fst '' R := by
    ext x
    constructor
    · rintro ⟨y, h⟩
      exact ⟨(x, y), h, rfl⟩
    rintro ⟨⟨z, y⟩, h, rfl⟩
    exact ⟨y, h⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace R hr

private theorem tests_of_address [CompactSpace Y] {R : Set (X × Y)} (hR : IsClosed R)
    {C : Type} [TopologicalSpace C] [CompactSpace C]
    {g : C → Y} (hg : Continuous g) {r : C → ℝ} (hr : Continuous r)
    (hi : Function.Injective r) (a : X → C)
    (ha : ∀ x ∈ domain R, (x, g (a x)) ∈ R ∧
      ∀ b, (x, g b) ∈ R → r (a x) ≤ r b) :
    ClosedTests (domain R) (fun x ↦ g (a x)) := by
  intro Z _ _ p hp T ht
  let P (q : ℚ) : Set (Z × C) := {z | (p z.1, g z.2) ∈ R ∧ r z.2 ≤ q}
  let Q : Set (Z × C) := {z | (z.1, g z.2) ∈ T}
  have hP (q : ℚ) : IsClosed (P q) :=
    (hR.preimage ((hp.comp continuous_fst).prodMk (hg.comp continuous_snd))).inter
      (isClosed_le (hr.comp continuous_snd) continuous_const)
  have hQ : IsClosed Q := ht.preimage (continuous_fst.prodMk (hg.comp continuous_snd))
  have he : {z | p z ∈ domain R ∧ (z, g (a (p z))) ∈ T} =
      p ⁻¹' domain R ∩ ⋂ q : ℚ, (domain (P q))ᶜ ∪ domain (P q ∩ Q) := by
    ext z
    constructor
    · rintro ⟨hz, hz'⟩
      refine ⟨hz, mem_iInter.mpr fun q ↦ ?_⟩
      by_cases h : z ∈ domain (P q)
      · obtain ⟨b, hb, hb'⟩ := h
        exact Or.inr ⟨a (p z), ⟨(ha _ hz).1, ((ha _ hz).2 b hb).trans hb'⟩, hz'⟩
      exact Or.inl h
    rintro ⟨hz, hall⟩
    refine ⟨hz, ?_⟩
    have hx := ha (p z) hz
    let F : Set C := {b | (p z, g b) ∈ R}
    let V : Set C := {b | (z, g b) ∈ T}
    have hf : IsClosed F := hR.preimage (continuous_const.prodMk hg)
    have hv : IsClosed V := ht.preimage (continuous_const.prodMk hg)
    refine of_address hr hi hf (a (p z)) hx.1 hx.2 hv ?_
    intro q hq
    rcases mem_iInter.mp hall q with hno | ⟨b, ⟨hb, hb'⟩, hv'⟩
    · exact (hno ⟨a _, hx.1, hq⟩).elim
    exact ⟨b, ⟨hb, hv'⟩, hb'⟩
  rw [he]
  exact ((domain_closed hR).preimage hp).isGδ.inter (IsGδ.iInter fun q ↦
    (domain_closed (hP q)).isOpen_compl.isGδ.union
      (domain_closed ((hP q).inter hQ)).isGδ)

/-- Choose consistently on equal nonempty fibers, with closed tests
pulling back to Gδ conditions. -/
theorem select [Nonempty Y] [CompactSpace Y] [MetrizableSpace Y]
    {R : Set (X × Y)} (hR : IsClosed R) :
    ∃ s : X → Y, ClosedTests (domain R) s ∧
      (∀ x ∈ domain R, (x, s x) ∈ R) ∧
      ∀ x x', (∀ y, (x, y) ∈ R ↔ (x', y) ∈ R) → s x = s x' := by
  classical
  let := metrizableSpaceMetric Y
  obtain ⟨g, hg, honto⟩ := exists_nat_bool_continuous_surjective_of_compact Y
  let r (b : ℕ → Bool) := (cantorSetHomeomorphNatToBool.symm b : ℝ)
  have hr : Continuous r := continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous
  have hi : Function.Injective r :=
    Subtype.val_injective.comp cantorSetHomeomorphNatToBool.symm.injective
  have hmin (F : Set (ℕ → Bool)) :
      ∃ b, IsClosed F → F.Nonempty → b ∈ F ∧ ∀ c ∈ F, r b ≤ r c := by
    by_cases h : IsClosed F ∧ F.Nonempty
    · obtain ⟨b, hb, hm⟩ := h.1.isCompact.exists_isMinOn h.2 hr.continuousOn
      exact ⟨b, fun _ _ ↦ ⟨hb, fun _ hc ↦ hm hc⟩⟩
    exact ⟨fun _ ↦ false, fun hc hn ↦ (h ⟨hc, hn⟩).elim⟩
  choose pick hpick using hmin
  let F (x : X) := {c | (x, g c) ∈ R}
  let a (x) := pick (F x)
  have ha (x : X) (hx : x ∈ domain R) :
      (x, g (a x)) ∈ R ∧ ∀ b, (x, g b) ∈ R → r (a x) ≤ r b := by
    obtain ⟨y, hy⟩ := hx
    obtain ⟨b, rfl⟩ := honto y
    exact hpick (F x) (hR.preimage (continuous_const.prodMk hg)) ⟨b, hy⟩
  refine ⟨fun x ↦ g (a x), tests_of_address hR hg hr hi a ha, fun x hx ↦ (ha x hx).1, ?_⟩
  intro x y h
  have he : F x = F y := Set.ext fun b ↦ h (g b)
  exact congrArg (fun S ↦ g (pick S)) he

end TopologyByExample.OpenProblems.Resolved.VanMillPol
