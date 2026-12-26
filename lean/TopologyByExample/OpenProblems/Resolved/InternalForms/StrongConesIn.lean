/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic
import TopologyByExample.OpenProblems.Resolved.InternalForms.StrongCones
import TopologyByExample.Forcing.InternalForms.Alephs
import all TopologyByExample.Forcing.LindelofCones.Sentences
import all TopologyByExample.OpenProblems.Resolved.LindelofCones.ConesUniv

/-!
# Lindelöf cones with finite selections in a transitive model

We state the strong principle of Lindelöf cones, with finite selections, for a transitive model of
ZFC in the form of a family of countable subsets of `ω₁`. We express it by a closed sentence of set
theory, and we show that in the universe of all sets it is the principle for topological spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The coordinates of the family `Y` have finite selections in the model `M`: for each sequence `D`
of subsets of `ω₁`, given by a set of pairs `(n, a)`, there is a sequence `F` of finite subsets of
the sets of `D` such that, for each `a` and almost all `n` with `(n, a) ∈ D`, each member of `Y`
which contains `a` meets the `n`-th set of `F`. -/
@[expose] def FamilySelectionsIn (M : Set ZFSet.{u}) [TransitiveModel M] (Y : ZFSet.{u}) : Prop :=
  ∀ D ∈ M, ∃ F ∈ M, F ⊆ D ∧
    (∀ n ∈ ZFSet.omega, ∃ s ∈ M, FinitePartIn M (aleph1In M) s ∧
      ∀ a ∈ aleph1In M, ZFSet.pair n a ∈ F → a ∈ s) ∧
    ∀ a ∈ aleph1In M, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ⊆ n → ZFSet.pair n a ∈ D →
      ∀ y ∈ Y, a ∈ y → ∃ b ∈ y, ZFSet.pair n b ∈ F

/-- The strong principle of Lindelöf cones in a transitive model. There is a closed set `Y` of
countable subsets of `ω₁` such that each ordinal below `ω₁` is in a member of `Y`, different
ordinals are in different members, each set `U` of pairs `(s, t)` of finite sets has a countable
subset `V` such that each member of `Y` which contains `s` and is disjoint from `t` for a pair in
`U` has the same property for a pair in `V`, and the coordinates have finite selections. -/
@[expose] def StrongLindelofConesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ Y ∈ M, ((∀ y ∈ Y, y ⊆ aleph1In M ∧ IsCountableIn M y) ∧
    (∀ z ∈ M, z ⊆ aleph1In M →
      (∀ s ∈ M, FinitePartIn M (aleph1In M) s → ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
    (∀ b ∈ aleph1In M, ∃ y ∈ Y, b ∈ y) ∧
    ∀ b ∈ aleph1In M, ∀ c ∈ aleph1In M, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y)) ∧
    (∀ U ∈ M, (∀ x ∈ U, ∃ s ∈ M, ∃ t ∈ M, x = ZFSet.pair s t ∧ FinitePartIn M (aleph1In M) s ∧
      FinitePartIn M (aleph1In M) t) →
      ∃ V ∈ M, V ⊆ U ∧ IsCountableIn M V ∧ ∀ y ∈ Y, ∀ s ∈ M, ∀ t ∈ M, ZFSet.pair s t ∈ U →
        s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ M, ∃ t' ∈ M, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y) ∧
    FamilySelectionsIn M Y

section Syntax

open PureDelta0

private def SelectAt (T : Set ZFSet.{u}) (a w Y : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, ∃ F ∈ T, F ⊆ D ∧
    (∀ n ∈ w, ∃ s ∈ T, (s ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T s n) ∧
      ∀ b ∈ a, ZFSet.pair n b ∈ F → b ∈ s) ∧
    ∀ c ∈ a, ∃ k ∈ w, ∀ n ∈ w, k ⊆ n → ZFSet.pair n c ∈ D →
      ∀ y ∈ Y, c ∈ y → ∃ b ∈ y, ZFSet.pair n b ∈ F

private theorem selectAt_def (a w Y : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SelectAt T (ρ a) (ρ w) (ρ Y)) :=
  .all (.ex ((subset 0 1).toPureFormula.and
    ((PureFormula.ball (w + 2) (.ex ((PureFormula.finitePart 0 (a + 4) (w + 4)).and
      (ball (a + 4) ((pair_mem 2 0 3).imp (mem 0 1))).toPureFormula))).and
    (ball (a + 2) (bex (w + 3) (ball (w + 4) ((subset 1 0).imp ((pair_mem 0 2 4).imp
      (ball (Y + 5) ((mem 3 0).imp (bex 0 (pair_mem 2 0 5))))))))).toPureFormula)))

private def Statement (T : Set ZFSet.{u}) (a w : ZFSet.{u}) : Prop :=
  ∃ Y ∈ T, ((∀ y ∈ Y, y ⊆ a ∧ HasInjectionIn T y w) ∧
    (∀ z ∈ T, z ⊆ a → (∀ s ∈ T, (s ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T s n) →
      ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
    (∀ b ∈ a, ∃ y ∈ Y, b ∈ y) ∧ ∀ b ∈ a, ∀ c ∈ a, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y)) ∧
    (∀ U ∈ T, (∀ x ∈ U, ∃ s ∈ T, ∃ t ∈ T, x = ZFSet.pair s t ∧
      (s ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T s n) ∧ t ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T t n) →
      ∃ V ∈ T, V ⊆ U ∧ HasInjectionIn T V w ∧ ∀ y ∈ Y, ∀ s ∈ T, ∀ t ∈ T, ZFSet.pair s t ∈ U →
        s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ T, ∃ t' ∈ T, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y) ∧ SelectAt T a w Y

private theorem statement_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Statement T (ρ 0) (ρ 1)) :=
  .ex (((PureFormula.ball 0 ((subset 0 2).toPureFormula.and (PureFormula.hasInjectionIn 0 3))).and
    ((PureFormula.all ((subset 0 2).toPureFormula.imp (.imp
      (PureFormula.all ((PureFormula.finitePart 0 3 4).imp
        (bex 2 (ball 1 ((mem 0 1).iff (mem 0 3)))).toPureFormula)) (mem 0 1).toPureFormula))).and
    ((ball 1 (bex 1 (mem 1 0))).toPureFormula.and
    (ball 1 (ball 2 ((eq 1 0).not.imp
      (bex 2 ((mem 2 0).iff (mem 1 0)).not)))).toPureFormula))).and
    (lindelof_def.and (selectAt_def 1 2 0)))

/-- A closed sentence expresses the strong principle of Lindelöf cones in each transitive model. -/
theorem StrongLindelofConesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ StrongLindelofConesIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set ConeSpaces

/-- The set of pairs which corresponds to a sequence of sets of countable ordinals. -/
private noncomputable def cdSeq (D : ℕ → Set LadderIndex) : ZFSet.{0} :=
  ZFSet.range fun p : {p : ℕ × LadderIndex // p.2 ∈ D p.1} ↦ ZFSet.pair (zfNat p.val.1) (pt p.val.2)

private theorem pair_mem_cdSeq {D : ℕ → Set LadderIndex} {n : ℕ} {a : LadderIndex} :
    ZFSet.pair (zfNat n) (pt a) ∈ cdSeq D ↔ a ∈ D n := by
  rw [cdSeq, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨⟨m, b⟩, hb⟩, h⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    obtain rfl := zfNat_injective h₁
    obtain rfl := toZFSetOrderIso_injective h₂
    exact hb
  · exact fun h ↦ ⟨⟨(n, a), h⟩, rfl⟩

private theorem selections_iff {Y : ZFSet.{0}} (hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet) :
    FamilySelectionsIn (univ : Set ZFSet.{0}) Y ↔ FamilySelections {z | cd z ∈ Y} := by
  have ho : aleph1In (univ : Set ZFSet.{0}) = omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd
  rw [FamilySelectionsIn, ho]
  have hsel {D F : ZFSet.{0}} : (∀ a ∈ omegaOneOrd.toZFSet, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      k ⊆ n → ZFSet.pair n a ∈ D → ∀ y ∈ Y, a ∈ y → ∃ b ∈ y, ZFSet.pair n b ∈ F) ↔
      ∀ a : LadderIndex, ∃ k : ℕ, ∀ n ≥ k, ZFSet.pair (zfNat n) (pt a) ∈ D →
        ∀ y ∈ {z | cd z ∈ Y}, a ∈ y → ∃ b ∈ {b | ZFSet.pair (zfNat n) (pt b) ∈ F}, b ∈ y := by
    constructor
    · intro h a
      obtain ⟨k, hk, h⟩ := h _ (toZFSetOrderIso omegaOneOrd a).property
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨k, fun n hn hD y hy ha ↦ ?_⟩
      obtain ⟨b, hb, hF⟩ := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) hD _ hy
        (pt_mem_cd.2 ha)
      obtain ⟨b, hb', rfl⟩ := mem_setEquivSubset.1 hb
      exact ⟨b, hF, hb'⟩
    · intro h a ha
      obtain ⟨a, rfl⟩ := exists_pt ha
      obtain ⟨k, h⟩ := h a
      refine ⟨_, zfNat_mem_omega k, fun n hn hkn hD y hy hay ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨y, rfl⟩ := exists_cd (hY y hy)
      obtain ⟨b, hF, hb⟩ := h n (zfNat_subset_iff.mp hkn) hD y hy (pt_mem_cd.1 hay)
      exact ⟨_, pt_mem_cd.2 hb, hF⟩
  constructor
  · intro h D
    obtain ⟨F, -, hFD, hF, h⟩ := h (cdSeq D) (mem_univ _)
    refine ⟨fun n ↦ {b | ZFSet.pair (zfNat n) (pt b) ∈ F}, fun n ↦ ?_,
      fun n b hb ↦ pair_mem_cdSeq.mp (hFD hb), ?_⟩
    · obtain ⟨s, -, hs, h⟩ := hF _ (zfNat_mem_omega n)
      obtain ⟨s, rfl⟩ := exists_cd hs.1
      exact (finitePart_cd.1 hs).subset fun b hb ↦
        pt_mem_cd.1 (h _ (toZFSetOrderIso omegaOneOrd b).property hb)
    · simpa only [pair_mem_cdSeq] using hsel.mp h
  · intro h D _
    obtain ⟨F, hF, hFD, h⟩ := h fun n ↦ {b | ZFSet.pair (zfNat n) (pt b) ∈ D}
    refine ⟨cdSeq F, mem_univ _, fun x hx ↦ ?_, fun n hn ↦ ?_, hsel.mpr ?_⟩
    · obtain ⟨⟨⟨n, a⟩, ha⟩, rfl⟩ := ZFSet.mem_range.mp hx
      exact hFD n ha
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨cd (F n), mem_univ _, finitePart_cd.2 (hF n), fun a ha h ↦ ?_⟩
      obtain ⟨a, rfl⟩ := exists_pt ha
      exact pt_mem_cd.2 (pair_mem_cdSeq.mp h)
    · simpa only [pair_mem_cdSeq, ofPred_mem_eq, mem_ofPred_eq] using h

/-- In the universe of all sets the internal principle is the strong principle of Lindelöf cones for
topological spaces. -/
theorem strongLindelofConesIn_univ_iff :
    StrongLindelofConesIn (Set.univ : Set ZFSet.{0}) ↔ StrongLindelofCones := by
  have ho : aleph1In (univ : Set ZFSet.{0}) = omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd
  have key {Y : ZFSet.{0}} (hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet) :=
    and_congr (family_iff hY) (and_congr (lindelof_iff hY) (selections_iff hY))
  rw [strongLindelofCones_iff mk_ladderIndex, StrongLindelofConesIn, ho]
  constructor
  · rintro ⟨Y, -, h⟩
    obtain ⟨⟨g1, g2, g3, g4⟩, g5, g6⟩ := (key fun y hy ↦ (h.1.1 y hy).1).1 h
    exact ⟨_, ⟨g1, g2, g3, g4, g5⟩, g6⟩
  · rintro ⟨Y₀, ⟨g1, g2, g3, g4, g5⟩, g6⟩
    let Y : ZFSet.{0} := ZFSet.sep (fun y ↦ ∃ z ∈ Y₀, cd z = y) omegaOneOrd.toZFSet.powerset
    have hY : ∀ y ∈ Y, y ⊆ omegaOneOrd.toZFSet := fun y hy ↦
      ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp hy).1
    have he : {z | cd z ∈ Y} = Y₀ := by
      ext z
      constructor
      · intro hz
        obtain ⟨z', hz', h⟩ := (ZFSet.mem_sep.mp (show cd z ∈ Y from hz)).2
        exact cd_inj h ▸ hz'
      · intro hz
        change cd z ∈ Y
        exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr (cd_subset z), z, hz, rfl⟩
    exact ⟨Y, mem_univ _, (key hY).2 (he.symm ▸ ⟨⟨g1, g2, g3, g4⟩, g5, g6⟩)⟩

end Universe

end TopologyByExample.Forcing
