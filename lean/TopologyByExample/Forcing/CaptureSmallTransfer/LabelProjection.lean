/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.LabelTransfer
public import TopologyByExample.Forcing.CaptureSmall.Clubs

/-!
# Single-level label projections from signed guides

We connect `SignedLevel.LevelData` (unpacked from `Rule.stamped_iff`) to
`Germ.Catalogue`, `Germ.Tagged`, `CaptureSmall.Station`, and
`LabelTransfer.PureLabelMap`:

1. `LevelData.correct_same_iff`, `LevelData.correct_fixed_iff`,
   `LevelData.atRow_event`: direct access to the comparison tables,
   constant-germ tables, and club-indexed row commitments.
2. `LevelData.pureLabelMap`: extracts the single-level `PureLabelMap`
   sending every array-point pair `(f, x)` in `A × S` to its unique
   `Germ.Tagged` label `z ∈ S`, preserving and reflecting equality via
   `same E` and fixing every constant germ (`fixed Q`).
3. `LevelData.station`: assembles a `CaptureSmall.Station` at any level
   `α ∈ Ω` from a `Context`, `Family`, `LevelData`, and `Catalogue`.
4. `pureLabelMap_eq_of_clear`: when the current tag is absent from both
   input variables, the extracted label map reflects equality on germs.
5. `stabilize_level_labels`: combines `stabilize_determined_labels` with
   the internal club filter `CaptureSmall.clubs`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace Filter
open CaptureSmall CaptureSmall.Rule CaptureSmall.Program CaptureSmall.Germ
open CaptureSmall.Levels CaptureGuides

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B Ω π w q J D : ZFSet.{u}} {N : Device.{u}}

namespace LevelData

/-- The comparison table `d.E` accurately records `Levels.Match`. -/
theorem correct_same_iff (d : LevelData V N S B Ω π w q J D)
    {i j x y : ZFSet.{u}} (hi : i ∈ indices S B Ω) (hj : j ∈ indices S B Ω)
    (hx : x ∈ S) (hy : y ∈ S) :
    same d.E i j x y ↔ Match Ω π D i j x y :=
  d.codes.fact.1 i hi j hj x hx y hy

/-- The constant-germ table `d.Q` accurately records `Levels.Fixed`. -/
theorem correct_fixed_iff (d : LevelData V N S B Ω π w q J D)
    {i x y : ZFSet.{u}} (hi : i ∈ indices S B Ω) (hx : x ∈ S) (hy : y ∈ S) :
    fixed d.Q i x y ↔ Fixed D i x y :=
  d.codes.fact.2 i hi x hx y hy

/-- The row commitments in `d` hold eventually along the club filter `clubs V`. -/
theorem atRow_eventually (d : LevelData V N S B Ω π w q J D) :
    ∀ᶠ δ in clubs V, AtRow N S B (indices S B Ω) d.r d.s w q J D d.E d.Q d.c δ :=
  ⟨d.b, d.b_mem, d.club, d.atRow⟩

/-- Assemble a `CaptureSmall.Station` at level `α ∈ Ω` from a signed level certificate. -/
def station {P : Size.{u}} {I : ZFSet.{u}}
    (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)
    (d : LevelData V N S B Ω π w q J D)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    {k α : ZFSet.{u}} (hk : k ∈ S) (hα : α ∈ Ω)
    (hmeas : Measurable S B (apply D α)) :
    Station V S X B where
  frame := K.frame
  stored := K.stored
  A := indices S B Ω
  r := d.r
  s := d.s
  w := w
  k := k
  level := α
  D := D
  E := d.E
  Q := d.Q
  c := d.c
  tag := hk
  avail := fun _ hf ↦ index hα hf
  ultra := H.ultra α hα
  measurable := hmeas
  book := ⟨d.codes.classes K H, d.rankedI.graph, d.rankedI.inj, hw, hw', d.c_mem,
    fun i hi ↦ ⟨(d.standard i hi).1, (d.standard i hi).2.1.1,
      fun _ _ hx hy ↦ (d.standard i hi).2.1.2 _ hx _ hy⟩⟩
  same_iff := fun f g x y hf hg hx hy ↦ by
    have hi := index hα hf
    have hj := index hα hg
    rw [d.correct_same_iff hi hj hx hy]
    have hsub₁ : height (ZFSet.pair α f) ⊆ α := fun _ h ↦ by
      simpa only [height, unpack_pair] using h
    have hsub₂ : height (ZFSet.pair α g) ⊆ α := fun _ h ↦ by
      simpa only [height, unpack_pair] using h
    have heq := match_iff K H hi hj hx hy hα hsub₁ hsub₂
    refine heq.trans ?_
    exact Levels.congr (H.ultra α hα) fun l hl ↦ by
      unfold Levels.read
      simp only [height, array, unpack_pair]
      rw [K.levels.refl α hα l hl]
  fixed_iff := fun _ _ _ hf hx hy ↦ by
    have hi := index hα hf
    rw [d.correct_fixed_iff hi hx hy]
    simp only [Levels.Fixed, height, array, unpack_pair]

/-- Helper: every `Catalogue` assigns a unique `Tagged` label to each pair `(f, x) ∈ A × S`. -/
noncomputable def labelOf {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S) (p : ZFSet.{u} × ZFSet.{u}) : ZFSet.{u} :=
  by
    classical
    exact if h : p.1 ∈ A ∧ p.2 ∈ S then (cat.tagged F hk h.1 h.2).choose else ∅

/-- Specification of `labelOf`: it lands in `S` and satisfies `Germ.Tagged`. -/
theorem labelOf_spec {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S) {f x : ZFSet.{u}} (hf : f ∈ A) (hx : x ∈ S) :
    labelOf cat F hk (f, x) ∈ S ∧
      Tagged S A E Q s w c k f x (labelOf cat F hk (f, x)) := by
  have he : labelOf cat F hk (f, x) = (cat.tagged F hk hf hx).choose := by
    simp [labelOf, hf, hx]
  rw [he]
  exact (cat.tagged F hk hf hx).choose_spec.1

/-- `labelOf` returns the unique `z ∈ S` satisfying `Germ.Tagged`. -/
theorem labelOf_eq_of_tagged {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S) {f x z : ZFSet.{u}}
    (hf : f ∈ A) (hx : x ∈ S) (hz : z ∈ S)
    (ht : Tagged S A E Q s w c k f x z) :
    labelOf cat F hk (f, x) = z := by
  have he : labelOf cat F hk (f, x) = (cat.tagged F hk hf hx).choose := by
    simp [labelOf, hf, hx]
  rw [he]
  exact ((cat.tagged F hk hf hx).choose_spec.2 z ⟨hz, ht⟩).symm

/-- `labelOf` fixes every constant germ (`fixed Q f x z`). -/
theorem labelOf_fixes_principal {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S) {f x z : ZFSet.{u}}
    (hf : f ∈ A) (hx : x ∈ S) (hz : z ∈ S) (hp : fixed Q f x z) :
    labelOf cat F hk (f, x) = z :=
  labelOf_eq_of_tagged cat F hk hf hx hz (.inl hp)

/-- When the new tag `k` is absent from all constant values in a domain `I`,
`labelOf` gives a `PureLabelMap` that preserves and reflects `same E` and fixes
every constant germ. -/
noncomputable def pureLabelMapOfCatalogue {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S)
    (hclear : ∀ p : ZFSet.{u} × ZFSet.{u}, p.1 ∈ A → p.2 ∈ S →
      ∀ z ∈ S, fixed Q p.1 p.2 z → ¬ HasTag k z) :
    PureLabelMap
      { p : ZFSet.{u} × ZFSet.{u} | p.1 ∈ A ∧ p.2 ∈ S }
      { z : ZFSet.{u} | z ∈ S }
      (fun p₁ p₂ ↦ same E p₁.1 p₂.1 p₁.2 p₂.2)
      Eq
      (fun p ↦ ∃ z ∈ S, fixed Q p.1 p.2 z)
      (fun z ↦ z ∈ S) where
  toFun := labelOf cat F hk
  maps := fun _ hp ↦ (labelOf_spec cat F hk hp.1 hp.2).1
  eq_iff := fun p₁ hp₁ p₂ hp₂ ↦ by
    obtain ⟨hz₁, ht₁⟩ := labelOf_spec cat F hk hp₁.1 hp₁.2
    obtain ⟨hz₂, ht₂⟩ := labelOf_spec cat F hk hp₂.1 hp₂.2
    constructor
    · intro heq
      rw [heq] at ht₁
      exact cat.same_of_tagged hp₁.1 hp₂.1 hp₁.2 hp₂.2 hz₂
        (hclear p₁ hp₁.1 hp₁.2 _ hz₂) (hclear p₂ hp₂.1 hp₂.2 _ hz₂) ht₁ ht₂
    · intro hsame
      have ht₁' := cat.same_tagged F.alg hp₁.1 hp₂.1 hp₁.2 hp₂.2 hz₁ hsame ht₁
      exact (labelOf_eq_of_tagged cat F hk hp₂.1 hp₂.2 hz₁ ht₁').symm
  map_principal := fun _ hp _ ↦ (labelOf_spec cat F hk hp.1 hp.2).1

/-- Composing a pure label projection extracted from a `Catalogue` with a second
`PureLabelMap` preserves and reflects `same E`. -/
theorem pureLabelMap_comp_eq_iff {A E Q s w c k : ZFSet.{u}}
    (cat : Catalogue V S X B A E Q s w c)
    (F : Frame V S X B) (hk : k ∈ S)
    (hclear : ∀ p : ZFSet.{u} × ZFSet.{u}, p.1 ∈ A → p.2 ∈ S →
      ∀ z ∈ S, fixed Q p.1 p.2 z → ¬ HasTag k z)
    (g : PureLabelMap { z : ZFSet.{u} | z ∈ S } { z : ZFSet.{u} | z ∈ S }
      Eq Eq (fun z ↦ z ∈ S) (fun z ↦ z ∈ S))
    {p₁ p₂ : ZFSet.{u} × ZFSet.{u}}
    (hp₁ : p₁.1 ∈ A ∧ p₁.2 ∈ S) (hp₂ : p₂.1 ∈ A ∧ p₂.2 ∈ S) :
    g.toFun (labelOf cat F hk p₁) = g.toFun (labelOf cat F hk p₂) ↔
      same E p₁.1 p₂.1 p₁.2 p₂.2 :=
  (g.comp (pureLabelMapOfCatalogue cat F hk hclear)).eq_iff p₁ hp₁ p₂ hp₂

/-- Direct extraction of a `PureLabelMap` from a signed `LevelData` certificate. -/
noncomputable def toPureLabelMap {P : Size.{u}} {I : ZFSet.{u}}
    (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)
    (d : LevelData V N S B Ω π w q J D)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    {k : ZFSet.{u}} (hk : k ∈ S)
    (hclear : ∀ p : ZFSet.{u} × ZFSet.{u}, p.1 ∈ indices S B Ω → p.2 ∈ S →
      ∀ z ∈ S, fixed d.Q p.1 p.2 z → ¬ HasTag k z) :
    PureLabelMap
      { p : ZFSet.{u} × ZFSet.{u} | p.1 ∈ indices S B Ω ∧ p.2 ∈ S }
      { z : ZFSet.{u} | z ∈ S }
      (fun p₁ p₂ ↦ same d.E p₁.1 p₂.1 p₁.2 p₂.2)
      Eq
      (fun p ↦ ∃ z ∈ S, fixed d.Q p.1 p.2 z)
      (fun z ↦ z ∈ S) :=
  let cat : Catalogue V S X B (indices S B Ω) d.E d.Q d.s w d.c :=
    ⟨d.codes.classes K H, d.rankedI.graph, d.rankedI.inj, hw, hw', d.c_mem,
      fun i hi ↦ ⟨(d.standard i hi).1, (d.standard i hi).2.1.1,
        fun _ _ hx hy ↦ (d.standard i hi).2.1.2 _ hx _ hy⟩⟩
  pureLabelMapOfCatalogue cat K.frame hk hclear

/-- At a countable limit, a countable family of monotone label determinations
stabilizes uniformly on a club tail in `clubs V`. -/
theorem stabilize_level_labels {I : ZFSet.{u}}
    (hI : I ∈ V) (hIc : IsCountableIn V I)
    {Det : ZFSet.{u} → ZFSet.{u} → Prop} (hDet : Definable2 V Det)
    (hmono : ∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V,
      α ⊆ β → Det i α → Det i β)
    (heach : ∀ i ∈ I, ∃ α ∈ aleph1In V, Det i α) :
    ∀ᶠ δ in clubs V, ∀ i ∈ I, Det i δ := by
  obtain ⟨β, hβ, hall⟩ := stabilize_determined_labels hI hIc hDet hmono heach
  filter_upwards [club_limit V, club_above hβ] with δ hδ hβδ i hi
  exact hmono i hi β hβ δ hδ.1 (CaptureVertices.sub_stage hδ.1 hβδ) (hall i hi)

/-- Finitely many signed `LevelData` certificates agree on their row requirements
simultaneously on a common club in `clubs V`. -/
theorem eventually_atRow_pair {N₁ N₂ : Device.{u}} {Ω₁ π₁ w₁ q₁ J₁ D₁ Ω₂ π₂ w₂ q₂ J₂ D₂ : ZFSet.{u}}
    (d₁ : LevelData V N₁ S B Ω₁ π₁ w₁ q₁ J₁ D₁)
    (d₂ : LevelData V N₂ S B Ω₂ π₂ w₂ q₂ J₂ D₂) :
    ∀ᶠ δ in clubs V,
      AtRow N₁ S B (indices S B Ω₁) d₁.r d₁.s w₁ q₁ J₁ D₁ d₁.E d₁.Q d₁.c δ ∧
      AtRow N₂ S B (indices S B Ω₂) d₂.r d₂.s w₂ q₂ J₂ D₂ d₂.E d₂.Q d₂.c δ :=
  d₁.atRow_eventually.and d₂.atRow_eventually

end LevelData

end TopologyByExample.Forcing.CaptureSmallTransfer
