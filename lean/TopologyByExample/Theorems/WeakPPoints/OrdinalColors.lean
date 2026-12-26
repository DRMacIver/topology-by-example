/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Tower

/-!
# Pair colours that work at every infinite smaller cardinal

Colour a pair a < b by the index of a in an enumeration of the predecessors
of b of minimal length. Below the initial ordinal of θ⁺ all these colours lie
below θ. This lets one use the same family of pair constraints throughout the
induction proving weak P-point separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {θ κ : Cardinal.{0}}

/-- Include a smaller initial ordinal as an initial segment. -/
def initial (h : θ ≤ κ) : Index θ ≤i Index κ :=
  (Ordinal.type_le_iff.mp (show Ordinal.type (α := Index θ) LT.lt ≤
      Ordinal.type (α := Index κ) LT.lt
    by rw [Ordinal.type_toType, Ordinal.type_toType]; exact ord_le_ord.mpr h)).some

theorem mk_initial_image (h : θ ≤ κ) (a : Index θ) :
    #(Iio (initial h a)) = #(Iio a) :=
  congrArg Ordinal.card (Ordinal.typein_apply (initial h) a)

theorem mk_at_most {X : Type} [LinearOrder X] [WellFoundedLT X]
    (h : ∀ x : X, #(Iio x) < θ) : #X ≤ θ := by
  let t (x : X) : Iio θ.ord := ⟨Ordinal.typein LT.lt x,
    show Ordinal.typein LT.lt x < θ.ord from Cardinal.lt_ord.mpr (h x)⟩
  apply (mk_le_of_injective (f := fun x ↦ Ordinal.ToType.mk (t x)) ?_).trans_eq (mk_index θ)
  intro x y he
  exact Ordinal.typein_injective LT.lt
    (congrArg Subtype.val (Ordinal.ToType.mk.injective he))

/-- The colour of each predecessor of a fixed label, injective for fixed `b`. -/
def colors (b : Label κ) : Iio b ↪ Index κ :=
  (index_embedding (le_refl #(Iio b))).some.trans (initial (mk_before b)).toEmbedding

/-- Below θ⁺, the colours have fewer than θ predecessors. -/
theorem color_bound (h : θ ≤ κ) (b : Label θ)
    (a : Iio (initial (succ_le_succ h) b)) :
    #(Iio (colors _ a)) < θ := by
  let c := initial (succ_le_succ h) b
  let i := (index_embedding (le_refl #(Iio c))).some a
  change #(Iio (initial (mk_before c) i)) < θ
  rw [mk_initial_image]
  exact (mk_initial i).trans_le ((mk_initial_image _ b).trans_le (mk_before b))

/-- A family of labels whose pair colours are bounded by a fixed smaller
ordinal has size at most θ. -/
theorem bounded_colors (h : θ ≤ κ) (F : Set (Label θ)) (i : Index κ)
    (hi : #(Iio i) < θ)
    (hc : ∀ a ∈ F, ∀ b ∈ F, ∀ hab : a < b,
      colors _ ⟨initial (succ_le_succ h) a, (initial (succ_le_succ h)).strictMono hab⟩ < i) :
    #F ≤ θ := by
  let e := initial (succ_le_succ h)
  apply mk_at_most
  intro b
  let u (a : Iio b) : Iio (e b) := ⟨e a.val.val, e.strictMono a.property⟩
  have hu : Injective u := by
    intro a c he
    exact Subtype.ext (Subtype.ext (e.injective (congrArg Subtype.val he)))
  let f (a : Iio b) : Iio i :=
    ⟨colors _ (u a), hc _ a.val.property _ b.property a.property⟩
  exact (mk_le_of_injective (f := f) fun _ _ he ↦
    hu ((colors _).injective (congrArg Subtype.val he))).trans_lt hi

end TopologyByExample.WeakPPoints
