/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness5.Codes
public import TopologyByExample.Wip.CountableTightness4.Extension
public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.SequentialModels.ForcedFormula
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Formulas for relevant codes and for separated spaces

The iterand is chosen by one formula which has to be the same for all stages. So we need formulas
which do not depend on the model.

* `relCodeOn_iff`: one formula says in every transitive model that a set is a relevant code.
* `sepOn_iff`: one formula says that a coded space has a left-separated sequence of length `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel CanjarIteration

/-- Show that a predicate is given by a formula. -/
local macro "pure_steps" : tactic => `(tactic| repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact PureFormula.hasInjectionIn _ _
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

/-! ### The formulas -/

/-- The formula for a compact regular family which contains the points and is not left-separated. -/
def HullOn (T : Set ZFSet.{u}) (w o i : ZFSet.{u}) : Prop :=
  ∃ Y ∈ T, RegularFamilyIn o Y ∧ CompactFamilyIn T o w Y ∧ ¬ LeftSeparatedIn T o Y ∧
    ∀ x ∈ o, ∃ y ∈ Y, y ⊆ o ∧ ∀ γ ∈ o, γ ∈ y ↔ ZFSet.pair γ x ∈ i

/-- The formula for a space in which points are closed. -/
def SeparateOn (o i : ZFSet.{u}) : Prop :=
  ∀ x ∈ o, ∀ y ∈ o, ¬ x = y → ∃ γ ∈ o, ZFSet.pair γ x ∈ i ∧ ¬ ZFSet.pair γ y ∈ i

/-- The formula for a table of sets of points. -/
def TableOn (T : Set ZFSet.{u}) (w o D : ZFSet.{u}) : Prop :=
  ∀ z ∈ D, ∃ k ∈ w, ∃ q ∈ T, (∃ m ∈ w, ∃ x ∈ o, q = ZFSet.pair m x) ∧ z = ZFSet.pair k q

/-- The formula for a space in which single functions serve for all basic open sets. -/
def BoundedOn (T : Set ZFSet.{u}) (w o i : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, TableOn T w o D → HasInjectionIn T D w → (∀ k ∈ w, ∀ m ∈ w, ∀ j ∈ m, ∀ x ∈ o,
      ZFSet.pair k (ZFSet.pair m x) ∈ D → ZFSet.pair k (ZFSet.pair j x) ∈ D) →
    ∃ r ∈ T, ZFSet.IsFunc w w r ∧ ∀ γ ∈ o, ∃ n ∈ w, ∀ k ∈ w, n ∈ k →
      (∃ j ∈ w, ∀ x ∈ o, ZFSet.pair k (ZFSet.pair j x) ∈ D → ZFSet.pair γ x ∈ i) →
        ∀ x ∈ o, (∃ m ∈ w, ZFSet.pair k m ∈ r ∧ ZFSet.pair k (ZFSet.pair m x) ∈ D) →
          ZFSet.pair γ x ∈ i

/-- The formula for a space with an open cover without countable subcover. -/
def UncoveredOn (T : Set ZFSet.{u}) (w o i : ZFSet.{u}) : Prop :=
  ∃ J ∈ T, J ⊆ o ∧ (∀ x ∈ o, ∃ γ ∈ J, ZFSet.pair γ x ∈ i) ∧
    ∀ c ∈ T, c ⊆ J → HasInjectionIn T c w → ∃ x ∈ o, ∀ γ ∈ c, ¬ ZFSet.pair γ x ∈ i

/-- The formula for an infinite set of natural numbers. -/
def InfOn (w N : ZFSet.{u}) : Prop := N ⊆ w ∧ ∀ n ∈ w, ∃ m ∈ N, n ∈ m

/-- The formula for a sequentially compact space. -/
def SequentialOn (T : Set ZFSet.{u}) (w o i : ZFSet.{u}) : Prop :=
  ∀ N ∈ T, InfOn w N → ∀ s ∈ T, ZFSet.IsFunc N o s → ∃ N' ∈ T, N' ⊆ N ∧ InfOn w N' ∧ ∃ x ∈ o,
    ∀ γ ∈ o, ZFSet.pair γ x ∈ i → ∃ n ∈ w, ∀ k ∈ N', n ∈ k →
      ∃ y ∈ o, ZFSet.pair k y ∈ s ∧ ZFSet.pair γ y ∈ i

/-- The formula for a space in which sequences converge along `P`. -/
def LimitsOn (T : Set ZFSet.{u}) (w o P i : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, ZFSet.IsFunc w o s → ∃ x ∈ o, ∀ γ ∈ o, ZFSet.pair γ x ∈ i →
    ∃ b ∈ P, b ⊆ w ∧ ∀ k ∈ w, k ∈ b ↔ ∃ y ∈ o, ZFSet.pair k y ∈ s ∧ ZFSet.pair γ y ∈ i

/-- The formula for relevant codes. -/
def RelCodeOn (T : Set ZFSet.{u}) (w o P i : ZFSet.{u}) : Prop :=
  (∀ z ∈ i, ∃ γ ∈ o, ∃ x ∈ o, z = ZFSet.pair γ x) ∧ HullOn T w o i ∧ SeparateOn o i ∧
    BoundedOn T w o i ∧ UncoveredOn T w o i ∧ (SequentialOn T w o i ∨ LimitsOn T w o P i)

/-- The formula for relevant codes is uniform. -/
theorem pure_relCodeOn (w o P i : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    RelCodeOn T (ρ w) (ρ o) (ρ P) (ρ i) := by
  unfold RelCodeOn HullOn SeparateOn BoundedOn TableOn UncoveredOn SequentialOn LimitsOn InfOn
    RegularFamilyIn CompactFamilyIn LeftSeparatedIn
  pure_steps

/-- The formula for a coded space with a left-separated sequence. -/
def SepOn (T : Set ZFSet.{u}) (o i : ZFSet.{u}) : Prop :=
  ∃ x ∈ T, ZFSet.IsFunc o o x ∧ ∃ g ∈ T, ZFSet.IsFunc o o g ∧ ∀ a ∈ o,
    (∃ γ ∈ o, ∃ y ∈ o, ZFSet.pair a γ ∈ g ∧ ZFSet.pair a y ∈ x ∧ ZFSet.pair γ y ∈ i) ∧
      ∀ b ∈ a, ¬ ∃ γ ∈ o, ∃ y ∈ o, ZFSet.pair a γ ∈ g ∧ ZFSet.pair b y ∈ x ∧ ZFSet.pair γ y ∈ i

/-- The set `p` is a pair of a cardinal and of a set of codes, and all coded spaces are
separated. -/
def AllSepOn (T : Set ZFSet.{u}) (p : ZFSet.{u}) : Prop :=
  ∃ o ∈ T, ∃ C ∈ T, p = ZFSet.pair o C ∧ ∀ i ∈ C, SepOn T o i

/-- The formula for separated spaces is uniform. -/
theorem pure_allSepOn : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ AllSepOn T (ρ 0) := by
  unfold AllSepOn SepOn
  pure_steps

/-! ### Their meaning -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P i : ZFSet.{u}}

/-- The value of a function is related to a point if the function contains a pair. -/
theorem exists_value_iff {a b s k : ZFSet.{u}} {Q : ZFSet.{u} → Prop} (hs : ZFSet.IsFunc a b s)
    (hk : k ∈ a) : (∃ y ∈ b, ZFSet.pair k y ∈ s ∧ Q y) ↔ Q (apply s k) := by
  constructor
  · rintro ⟨y, -, h, h'⟩
    exact ((pair_mem_func hs).mp h).2 ▸ h'
  · exact fun h ↦ ⟨_, apply_mem_codomain hs hk, mem_of_func hs hk, h⟩

theorem hullOn_iff (hi : i ∈ codes V) : HullOn V ZFSet.omega (aleph1In V) i ↔
    ∃ Y ∈ V, HullAt V (codeTable V) i Y := by
  refine exists_congr fun Y ↦ and_congr_right fun hY ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, fun x hx ↦ ?_⟩,
    fun h ↦ ⟨h.regular, h.compact, h.separable, fun x hx ↦ ⟨_, h.trace_mem x hx,
      ZFSet.sep_subset, fun γ hγ ↦ mem_trace.trans ((and_iff_right hγ).trans (at_codeTable hi))⟩⟩⟩
  obtain ⟨y, hy, hy1, h⟩ := d x hx
  convert hy
  ext γ
  refine mem_trace.trans ⟨fun ⟨h2, h3⟩ ↦ (h γ h2).mpr ((at_codeTable hi).mp h3), fun h2 ↦
    ⟨hy1 h2, (at_codeTable hi).mpr ((h γ (hy1 h2)).mp h2)⟩⟩

theorem separateOn_iff (hi : i ∈ codes V) :
    SeparateOn (aleph1In V) i ↔ SeparateAt V (codeTable V) i := by
  unfold SeparateOn SeparateAt
  simp only [at_codeTable hi, ne_eq]

theorem tableOn_iff {D : ZFSet.{u}} : TableOn V ZFSet.omega (aleph1In V) D ↔
    D ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (aleph1In V)) := by
  constructor
  · intro h z hz
    obtain ⟨k, hk, _, -, ⟨m, hm, x, hx, rfl⟩, rfl⟩ := h z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hm, hx⟩⟩
  · intro h z hz
    obtain ⟨k, hk, q, hq, rfl⟩ := ZFSet.mem_prod.mp (h hz)
    obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp hq
    exact ⟨k, hk, _, pair_mem (trans omega_mem hm) (trans aleph1In_mem hx), ⟨m, hm, x, hx, rfl⟩,
      rfl⟩

theorem boundedOn_iff (hi : i ∈ codes V) :
    BoundedOn V ZFSet.omega (aleph1In V) i ↔ BoundedAt V (codeTable V) i := by
  unfold BoundedOn BoundedAt IsCountableIn
  simp only [at_codeTable hi, tableOn_iff]
  refine forall₂_congr fun D _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun hr ↦
      forall₂_congr fun γ _ ↦ exists_congr fun n ↦ and_congr_right fun _ ↦ forall₂_congr fun k hk ↦
        imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun x _ ↦ ?_
  rw [exists_value_iff (Q := fun m ↦ ZFSet.pair k (ZFSet.pair m x) ∈ D) hr hk]

theorem uncoveredOn_iff (hi : i ∈ codes V) :
    UncoveredOn V ZFSet.omega (aleph1In V) i ↔ UncoveredAt V (codeTable V) i := by
  unfold UncoveredOn UncoveredAt
  simp only [at_codeTable hi]
  refine exists_congr fun J ↦ and_congr_right fun _ ↦ and_congr_right fun hJ ↦ and_congr_right
    fun _ ↦ ⟨fun h c hc hcJ ↦ ?_, fun h c hc hcJ hi ↦ ?_⟩
  · obtain ⟨hcV, -, hcc⟩ := (TreePoset.mem_ctbl aleph1In_mem).mp hc
    exact h c hcV hcJ hcc
  · exact h c ((TreePoset.mem_ctbl aleph1In_mem).mpr ⟨hc, hcJ.trans hJ, hi⟩) hcJ

theorem sequentialOn_iff (hi : i ∈ codes V) :
    SequentialOn V ZFSet.omega (aleph1In V) i ↔ SequentialAt V (codeTable V) i := by
  unfold SequentialOn SequentialAt ConvAt
  simp only [at_codeTable hi]
  refine forall₂_congr fun N _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun s _ ↦
    imp_congr_right fun hs ↦ exists_congr fun N' ↦ and_congr_right fun _ ↦ and_congr_right
      fun hN' ↦ and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
        forall₂_congr fun γ _ ↦ imp_congr_right fun _ ↦ exists_congr fun n ↦ and_congr_right
          fun _ ↦ forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦
            exists_value_iff (Q := fun y ↦ ZFSet.pair γ y ∈ i) hs (hN' hk)

theorem limitsOn_iff (hi : i ∈ codes V) :
    LimitsOn V ZFSet.omega (aleph1In V) P i ↔ LimitsAt V (codeTable V) P i := by
  unfold LimitsOn LimitsAt
  simp only [at_codeTable hi]
  refine forall₂_congr fun s _ ↦ imp_congr_right fun hs ↦ exists_congr fun x ↦ and_congr_right
    fun _ ↦ forall₂_congr fun γ _ ↦ imp_congr_right fun _ ↦ ?_
  have hv {k} (hk : k ∈ ZFSet.omega.{u}) :=
    exists_value_iff (Q := fun y ↦ ZFSet.pair γ y ∈ i) hs hk
  constructor
  · rintro ⟨b, hb, hbw, h⟩
    convert hb
    ext k
    exact ZFSet.mem_sep.trans ⟨fun ⟨hk, h'⟩ ↦ (h k hk).mpr ((hv hk).mpr h'),
      fun hk ↦ ⟨hbw hk, (hv (hbw hk)).mp ((h k (hbw hk)).mp hk)⟩⟩
  · exact fun h ↦ ⟨_, h, ZFSet.sep_subset, fun k hk ↦
      ZFSet.mem_sep.trans ((and_iff_right hk).trans (hv hk).symm)⟩

/-- **The formula for relevant codes.** -/
theorem relCodeOn_iff (hi : i ∈ V) : RelCodeOn V ZFSet.omega (aleph1In V) P i ↔
    i ∈ relevantCodes V P := by
  rw [mem_relevantCodes, mem_codes, and_iff_right hi]
  have h : (∀ z ∈ i, ∃ γ ∈ aleph1In V, ∃ x ∈ aleph1In V, z = ZFSet.pair γ x) ↔
      i ⊆ ZFSet.prod (aleph1In V) (aleph1In V) :=
    ⟨fun h z hz ↦ ZFSet.mem_prod.mpr (h z hz), fun h z hz ↦ ZFSet.mem_prod.mp (h hz)⟩
  unfold RelCodeOn
  rw [h]
  refine and_congr_right fun hs ↦ ?_
  have hc := mem_codes.mpr ⟨hi, hs⟩
  rw [hullOn_iff hc, separateOn_iff hc, boundedOn_iff hc, uncoveredOn_iff hc, sequentialOn_iff hc,
    limitsOn_iff hc]
  exact ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩, fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

/-- **The formula for separated spaces**, in a larger model with the same `ω₁`. -/
theorem sepOn_iff {W : Set ZFSet.{u}} [TransitiveModel W] (h1 : aleph1In W = aleph1In V)
    (hi : i ∈ codes V) : SepOn W (aleph1In V) i ↔ SeparatedAt W (codeTable V) i := by
  unfold SepOn SeparatedAt
  simp only [at_codeTable hi, h1]
  refine exists_congr fun x ↦ and_congr_right fun _ ↦ and_congr_right fun hx ↦ exists_congr
    fun g ↦ and_congr_right fun _ ↦ and_congr_right fun hg ↦ forall₂_congr fun a ha ↦ ?_
  have key {b : ZFSet.{u}} (hb : b ∈ aleph1In V) : (∃ γ ∈ aleph1In V, ∃ y ∈ aleph1In V,
      ZFSet.pair a γ ∈ g ∧ ZFSet.pair b y ∈ x ∧ ZFSet.pair γ y ∈ i) ↔
        ZFSet.pair (apply g a) (apply x b) ∈ i := by
    rw [← exists_value_iff (Q := fun γ ↦ ZFSet.pair γ (apply x b) ∈ i) hg ha]
    refine exists_congr fun γ ↦ and_congr_right fun _ ↦ ?_
    rw [← exists_value_iff (Q := fun y ↦ ZFSet.pair γ y ∈ i) hx hb]
    exact ⟨fun ⟨y, hy, h, h'⟩ ↦ ⟨h, y, hy, h'⟩, fun ⟨h, y, hy, h'⟩ ↦ ⟨y, hy, h, h'⟩⟩
  exact and_congr (key ha) (forall₂_congr fun b hb ↦
    not_congr (key (isOrdinal_aleph1In.isTransitive _ ha hb)))

end TopologyByExample.Forcing.SpacePromise
