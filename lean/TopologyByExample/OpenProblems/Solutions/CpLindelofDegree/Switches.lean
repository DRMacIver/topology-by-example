/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelofDegree.CardinalBounds
public import TopologyByExample.OpenProblems.Solutions.CpLindelof.SelectReverse

/-!
# Switch families bounded by the Lindelöf degree

For a fixed label, the open sets where individual switches fail cover the product of
the input with a compact subset of the output remainder. A subcover bounded by the
input Lindelöf degree suffices. The associated coordinates exclude each such label.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open Solutions.LindelofLabels0077
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
/-- Choose at most κ switches ruling out every point of a compact remainder for this label. -/
theorem select_switches (κ : Bound) (hd : topLindelofDegree X ≤ κ.val)
    (P : Set (StoneCech Y)) (hc : IsClosed P)
    (disj : ∀ y, stoneCechUnit y ∉ P) (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ)
    (o : CpSpace Y → X → I) (cf : ∀ x, Continuous (fun f ↦ o f x)) (cx : ∀ f, Continuous (o f)) :
    ∃ S : Set C(StoneCech Y, I), Small κ S ∧ ∀ (x : X) (p : StoneCech Y), p ∈ P →
      ∃ s ∈ S, ¬ (((s p).val < δ → o (rawBlend u v s) x = 0) ∧
        (1 - (s p).val < δ → o (rawBlend u v s) x = 1)) := by
  let Bad (s : C(StoneCech Y, I)) : Set (X × StoneCech Y) :=
    {z | (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 0} ∪
    {z | 1 - (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 1}
  have op (s) : IsOpen (Bad s) := by
    have c := (continuous_subtypeVal.comp (s.continuous.comp (continuous_snd (X := X))))
    have d := (cx (rawBlend u v s)).comp (continuous_fst (Y := StoneCech Y))
    exact ((isOpen_lt c continuous_const).inter (isOpen_ne_fun d continuous_const)).union
      ((isOpen_lt (continuous_const.sub c) continuous_const).inter
        (isOpen_ne_fun d continuous_const))
  have cov : (univ : Set X) ×ˢ P ⊆ ⋃ s, Bad s := by
    rintro ⟨x, p⟩ ⟨_, hp⟩
    obtain ⟨S, -, hall⟩ := Solutions.LindelofLabels0077.select_switches (X := Unit)
      P hc disj u v δ pos (fun f _ ↦ o f x) (fun _ ↦ cf x) (fun _ ↦ continuous_const)
    obtain ⟨s, -, hs⟩ := hall () p hp
    refine mem_iUnion.mpr ⟨s, ?_⟩
    change (_ ∧ _) ∨ (_ ∧ _)
    tauto
  obtain ⟨S, count, hits⟩ := product_cover κ hd P hc.isCompact Bad op cov
  refine ⟨S, count, fun x p hp ↦ ?_⟩
  obtain ⟨s, hs, bad⟩ := mem_iUnion₂.mp (hits (show (x, p) ∈ (univ : Set X) ×ˢ P from
    ⟨mem_univ x, hp⟩))
  refine ⟨s, hs, ?_⟩
  change (_ ∧ _) ∨ (_ ∧ _) at bad
  tauto

variable (κ : Bound) (hd : topLindelofDegree X ≤ κ.val)
    (P : Set (StoneCech Y)) (hc : IsClosed P)
  (disj : ∀ y, stoneCechUnit y ∉ P) (G : CpSpace Y → CpSpace X) (hG : Continuous G)

/-- A family of switches detecting this label throughout the remainder. -/
noncomputable def witnessSet (c : selectionCode Y) : Set C(StoneCech Y, I) :=
  if h : 0 < c.2.2.2.1 then
    (CpLindelofDegree.select_switches κ hd P hc disj c.1 c.2.1 c.2.2.2.1 h
      (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose else ∅

/-- The cardinality of the selected switches is at most κ. -/
theorem witness_small (c : selectionCode Y) : Small κ (witnessSet κ hd P hc disj G hG c) := by
  unfold witnessSet
  split
  · rename_i h
    exact (CpLindelofDegree.select_switches κ hd P hc disj c.1 c.2.1 c.2.2.2.1 h
      (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.1
  · exact Small.of_countable κ countable_empty

/-- The compactified coordinates selected to rule out a label on the remainder. -/
noncomputable def extras (c : selectionCode Y) : Set (CpSpace (StoneCech Y)) :=
  switchCoord '' witnessSet κ hd P hc disj G hG c

/-- For a fixed label, at most κ additional coordinates suffice. -/
theorem extras_small (c : selectionCode Y) : Small κ (extras κ hd P hc disj G hG c) :=
  Small.image κ (witness_small κ hd P hc disj G hG c) _

private theorem clip_unit (x : I) : clip 0 1 x.val = x := by
  apply Subtype.ext
  change max 0 (min 1 _) = _
  norm_num [min_eq_right x.prop.2]
  exact x.prop.1

variable {κ hd P hc disj G hG}

/-- A selected switch contradicts the label at an actual input point paired with a remainder
point. -/
theorem exclude_label (D : Set (CpSpace (StoneCech Y))) (u v : CpSpace Y) (k : ℕ)
    (δ b : ℚ) (pos : 0 < δ) (inc : extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (x : X) (p : StoneCech Y) (hp : p ∈ P) :
    ∃ j : D × Bool × ℚ × ℚ, ¬ (
      (((switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 0) ∧
      ((1 - (switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 1)) := by
  let c : selectionCode Y := (u, v, k, δ, b)
  have H := (CpLindelofDegree.select_switches κ hd P hc disj u v δ pos (scaledTest G k b)
    (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.2 x p hp
  obtain ⟨s, hs, bad⟩ := H
  have hm : s ∈ witnessSet κ hd P hc disj G hG c := by
    simpa only [witnessSet, c, dite_eq_left pos] using hs
  let a : D := ⟨switchCoord s, inc (mem_image_of_mem _ hm)⟩
  let j : D × Bool × ℚ × ℚ := (a, false, 0, 1)
  have val (q : StoneCech Y) : switches D j (project D q) = s q := clip_unit (s q)
  have same : blendFn D u v j = rawBlend u v s := by
    apply Subtype.ext; funext t
    change (1 + -(originalSwitch D j).val t) * u.val t +
      (originalSwitch D j).val t * v.val t = _
    rw [originalSwitch_val, val]
    rfl
  exact ⟨j, by simpa only [val, same] using bad⟩

/-- A compactified output coordinate model containing the selected switches for each hit
separates the realized output points from the entire prescribed remainder set. -/
theorem separates_of_hits (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ x : X, ∃ u ∈ B, ∃ v ∈ B, ∃ (k : ℕ) (δ b : ℚ), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  intro y p hp he
  obtain ⟨x, u, hu, v, hv, k, δ, b, pos, hit⟩ := hits y
  obtain ⟨j, bad⟩ := exclude_label D u v k δ b pos (stable u hu v hv k δ b) x p hp
  apply bad
  rw [← he]
  exact hit j

/-- Actual reverse labels separate the original output from the prescribed compact remainder. -/
theorem separates_of_reverse_hit (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  apply separates_of_hits B D stable
  intro y
  obtain ⟨u, v, k, δ, b, x, h, test⟩ := hits y
  exact ⟨x, u.val, u.prop, v.val, v.prop, k, δ, b, h, test⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
