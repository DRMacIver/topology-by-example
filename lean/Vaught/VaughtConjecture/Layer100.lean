/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Order.Prod.Lex.Basic
public import VaughtConjecture.Layer003
public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer094

/-!
# `VaughtConjecture.Layer100`

DAG-level consolidated bundle of 12 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ProfileFaceGluing
section _Consolidated_001

/-! # Original-cap completion survives face gluing and profile saturation

`CapFace` is the relative lifting property of a literal occurrence map.
Gluing two such maps along their common face constructs the property on both
inclusions into the union. Saturation preserves it by the proved profile
lifting theorem. These are boundary and row-family statements; no forcing
condition or new support-plan legality is inferred.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProfileFaceGluing

open Transform Value ExtOrd NormalizedProfileFamily

variable {C X Y Z : Type*}

/-- Restriction and completion at the original grade-one-visible cap.
All target occurrences, not only the named face, retain their capped values. -/
structure CapFace (P : (X → ExtOrd) → Prop) (Q : (Y → ExtOrd) → Prop)
    (f : X → Y) : Prop where
  restrict : ∀ {a}, Q a → P (a ∘ f)
  lift : ∀ {p a γ}, P p → Q a → SelfVis 1 γ →
    (∀ x, min (a (f x)) γ = min (p x) γ) →
    ∃ r, Q r ∧ (∀ x, r (f x) = p x) ∧ ∀ y, min (r y) γ = min (a y) γ

theorem CapFace.comp {P : (X → ExtOrd) → Prop} {Q : (Y → ExtOrd) → Prop}
    {R : (Z → ExtOrd) → Prop} {f : X → Y} {g : Y → Z}
    (hf : CapFace P Q f) (hg : CapFace Q R g) : CapFace P R (g ∘ f) where
  restrict ha := hf.restrict (hg.restrict ha)
  lift hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hf.lift hp (hg.restrict ha) hγ hc
    obtain ⟨r, hr, hre, hrc⟩ := hg.lift hq ha hγ (fun y => (hcap y).symm)
    exact ⟨r, hr, fun x => (hre _).trans (he x), hrc⟩

theorem CapFace.exists_section {P : (X → ExtOrd) → Prop} {Q : (Y → ExtOrd) → Prop}
    {f : X → Y} (hf : CapFace P Q f) (h0 : Q (fun _ => ⊥))
    {p : X → ExtOrd} (hp : P p) : ∃ r, Q r ∧ ∀ x, r (f x) = p x := by
  obtain ⟨r, hr, he, _⟩ := hf.lift hp h0 (selfVis_bot 1)
    (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, he⟩

variable (f : C ↪ X) (g : C ↪ Y) (L : OrderLaw X) (R : OrderLaw Y)
variable {K : (C → ExtOrd) → Prop}

open ProfileFaceUnion

/-- Completing the other face on the shared lower domain proves the
relative lifting property for the entire left face, with all auxiliaries. -/
theorem left_face (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace L.holds (law f g L R).holds (left g) where
  restrict ha := ha.1
  lift {p a γ} hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hg.lift (hf.restrict hp) ha.2 hγ (by
      intro c
      simpa only [Function.comp_apply, right_shared] using hc (f c))
    have hover : ∀ c, p (f c) = q (g c) := fun c => (he c).symm
    refine ⟨ProfileFaceUnion.paste g p q, paste_lawful f g L R hp hq hover,
      paste_left g p q, ?_⟩
    intro z
    rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (hc x).symm
    · rw [paste_right f g hover]
      exact hcap y

theorem right_face (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace R.holds (law f g L R).holds (right f g) where
  restrict ha := ha.2
  lift {p a γ} hp ha hγ hc := by
    obtain ⟨q, hq, he, hcap⟩ := hf.lift (hg.restrict hp) ha.1 hγ (by
      intro c
      simpa only [Function.comp_apply, right_shared] using hc (g c))
    have hover : ∀ c, q (f c) = p (g c) := he
    refine ⟨ProfileFaceUnion.paste g q p, paste_lawful f g L R hq hp hover,
      paste_right f g hover, ?_⟩
    intro z
    rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact hcap x
    · rw [paste_right f g hover]
      exact (hc y).symm

noncomputable instance [Fintype X] [Fintype Y] : Fintype (Carrier (X := X) g) := by
  classical
  unfold Carrier
  infer_instance

/-- Adding every normalized full profile preserves each proved capped
face inclusion. This does not postulate new-row respect or active coverage. -/
theorem family_face [Fintype X] : CapFace L.holds (family L).holds Sum.inl where
  restrict := restriction L
  lift hp ha hγ hc := by
    obtain ⟨r, hr, hcap, he⟩ := NormalizedProfileLifting.lift L ha hp hγ hc
    exact ⟨r, hr, he, hcap⟩

theorem saturated_left [Fintype X] [Fintype Y]
    (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace L.holds (family (law f g L R)).holds (Sum.inl ∘ left g) :=
  (left_face f g L R hf hg).comp (family_face (law f g L R))

theorem saturated_right [Fintype X] [Fintype Y]
    (hf : CapFace K L.holds f) (hg : CapFace K R.holds g) :
    CapFace R.holds (family (law f g L R)).holds (Sum.inl ∘ right f g) :=
  (right_face f g L R hf hg).comp (family_face (law f g L R))

/-- Two entire lawful faces agreeing literally on the overlap can be
prescribed simultaneously against an arbitrary lawful saturated ambient. -/
theorem simultaneous_lift [Fintype X] [Fintype Y]
    {p : X → ExtOrd} {q : Y → ExtOrd}
    {a : Carrier (X := X) g ⊕ Profile (law f g L R) → ExtOrd} {γ : ExtOrd}
    (hp : L.holds p) (hq : R.holds q) (hover : ∀ c, p (f c) = q (g c))
    (ha : (family (law f g L R)).holds a) (hγ : SelfVis 1 γ)
    (hl : ∀ x, min (a (.inl (left g x))) γ = min (p x) γ)
    (hr : ∀ y, min (a (.inl (right f g y))) γ = min (q y) γ) :
    ∃ r, (family (law f g L R)).holds r ∧
      (∀ x, r (.inl (left g x)) = p x) ∧
      (∀ y, r (.inl (right f g y)) = q y) ∧
      ∀ z, min (r z) γ = min (a z) γ := by
  obtain ⟨r, hr', he, hc⟩ := (family_face (law f g L R)).lift
    (paste_lawful f g L R hp hq hover) ha hγ (by
      intro z
      rcases covered f g z with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact hl x
      · rw [paste_right f g hover]
        exact hr y)
  exact ⟨r, hr', fun x => he _, fun y => (he _).trans (paste_right f g hover y), hc⟩

end VaughtConjecture.Knight.ProfileFaceGluing

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ProfileBoundaryOrder
section _Consolidated_002

/-! # Simultaneous ordering of arbitrary finite face inventories

Two increasing embeddings of a common finite inventory admit a common
ordered union. Shared occurrences are identified exactly once, private
occurrences remain distinct, and both entire old orders are preserved.
No inventory size or initial prefix is fixed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProfileBoundaryOrder

open ProfileFaceUnion

variable {c n m : ℕ}

def rank (f : Fin c ↪ Fin n) (x : Fin n) : ℕ :=
  (Finset.univ.filter (fun i => f i ≤ x)).card

theorem rank_mono (f : Fin c ↪ Fin n) : Monotone (rank f) := by
  intro x y hxy
  apply Finset.card_le_card
  intro i hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
    (Finset.mem_filter.mp hi).2.trans hxy⟩

theorem rank_lt_at_shared (f : Fin c ↪ Fin n) {x y : Fin n}
    (hxy : x < y) (hy : y ∈ Set.range f) : rank f x < rank f y := by
  obtain ⟨i, rfl⟩ := hy
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro j hj
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      (Finset.mem_filter.mp hj).2.trans hxy.le⟩
  · intro he
    have hi : i ∈ Finset.univ.filter (fun j => f j ≤ f i) := by simp
    rw [← he] at hi
    exact (not_le_of_gt hxy) (Finset.mem_filter.mp hi).2

theorem rank_shared (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (i : Fin c) :
    rank f (f i) = rank g (g i) := by
  unfold rank
  congr 1
  ext j
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf.le_iff_le, hg.le_iff_le]

noncomputable def faceKey (f : Fin c ↪ Fin n) (tag : ℕ) (x : Fin n) : ℕ ×ₗ ℕ := by
  classical
  exact toLex (rank f x, if x ∈ Set.range f then 0 else tag + x.val)

theorem faceKey_strict (f : Fin c ↪ Fin n) {tag : ℕ} (htag : 0 < tag) :
    StrictMono (faceKey f tag) := by
  classical
  intro x y hxy
  change toLex (_, _) < toLex (_, _)
  rw [Prod.Lex.toLex_lt_toLex]
  by_cases hr : rank f x < rank f y
  · exact Or.inl hr
  · have he : rank f x = rank f y := le_antisymm (rank_mono f hxy.le) (le_of_not_gt hr)
    refine Or.inr ⟨he, ?_⟩
    have hy : y ∉ Set.range f := fun hy => hr (rank_lt_at_shared f hxy hy)
    rw [ite_eq_right hy]
    by_cases hx : x ∈ Set.range f
    · rw [ite_eq_left hx]
      omega
    · rw [ite_eq_right hx]
      exact Nat.add_lt_add_left hxy tag

theorem faceKey_shared (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (i : Fin c) :
    faceKey f 1 (f i) = faceKey g (n + 1) (g i) := by
  classical
  simp only [faceKey, Set.mem_range_self, ite_true, rank_shared f g hf hg i]

theorem faceKey_overlap (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (x : Fin n) (y : Fin m) :
    faceKey f 1 x = faceKey g (n + 1) y ↔ ∃ i, f i = x ∧ g i = y := by
  classical
  constructor
  · intro h
    have ho := congrArg (fun k : ℕ ×ₗ ℕ => (ofLex k).2) h
    change (if x ∈ Set.range f then 0 else 1 + x.val) =
      (if y ∈ Set.range g then 0 else n + 1 + y.val) at ho
    by_cases hx : x ∈ Set.range f
    · obtain ⟨i, rfl⟩ := hx
      have he := (faceKey_shared f g hf hg i).symm.trans h
      exact ⟨i, rfl, (faceKey_strict g (by omega : 0 < n + 1)).injective he⟩
    · rw [ite_eq_right hx] at ho
      by_cases hy : y ∈ Set.range g
      · rw [ite_eq_left hy] at ho
        omega
      · rw [ite_eq_right hy] at ho
        have := x.isLt
        omega
  · rintro ⟨i, rfl, rfl⟩
    exact faceKey_shared f g hf hg i

noncomputable def key (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) :
    Carrier (X := Fin n) g → ℕ ×ₗ ℕ :=
  ProfileFaceUnion.paste g (faceKey f 1) (faceKey g (n + 1))

theorem key_left (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) (x : Fin n) :
    key f g (left g x) = faceKey f 1 x := rfl

theorem key_right (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) (y : Fin m) :
    key f g (right f g y) = faceKey g (n + 1) y :=
  paste_right f g (faceKey_shared f g hf hg) y

theorem key_injective (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) : Function.Injective (key f g) := by
  intro x y h
  rcases x with x | x <;> rcases y with y | y
  · exact congrArg Sum.inl ((faceKey_strict f (by decide : 0 < 1)).injective h)
  · obtain ⟨i, _, hi⟩ := (faceKey_overlap f g hf hg x y.val).mp h
    exact False.elim (y.property ⟨i, hi⟩)
  · obtain ⟨i, _, hi⟩ := (faceKey_overlap f g hf hg y x.val).mp h.symm
    exact False.elim (x.property ⟨i, hi⟩)
  · exact congrArg Sum.inr (Subtype.ext
      ((faceKey_strict g (by omega : 0 < n + 1)).injective h))

noncomputable instance (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m) :
    Fintype (Set.range (key f g)) := Fintype.ofFinite _

noncomputable def keyEquiv (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    Carrier (X := Fin n) g ≃ Set.range (key f g) :=
  Equiv.ofInjective (key f g) (key_injective f g hf hg)

noncomputable def enumeration (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    Carrier (X := Fin n) g ≃ Fin (Fintype.card (Carrier (X := Fin n) g)) :=
  (keyEquiv f g hf hg).trans
    (Fintype.orderIsoFinOfCardEq _ (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.toEquiv

theorem enumeration_left (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (fun x => enumeration f g hf hg (left g x)) := by
  intro x y hxy
  apply (Fintype.orderIsoFinOfCardEq _
    (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.strictMono
  exact faceKey_strict f (by decide : 0 < 1) hxy

theorem enumeration_right (f : Fin c ↪ Fin n) (g : Fin c ↪ Fin m)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (fun y => enumeration f g hf hg (right f g y)) := by
  intro x y hxy
  apply (Fintype.orderIsoFinOfCardEq _
    (Fintype.card_congr (keyEquiv f g hf hg)).symm).symm.strictMono
  change key f g (right f g x) < key f g (right f g y)
  rw [key_right f g hf hg, key_right f g hf hg]
  exact faceKey_strict g (by omega : 0 < n + 1) hxy

end VaughtConjecture.Knight.ProfileBoundaryOrder

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.AmalgamatedBoundary
section _Consolidated_003

/-! # An ordered boundary on an arbitrary binary support plan

The constructor retains every occurrence of both old schemes, identifying
only the specified entire overlap. Both old orders and every inherited
lower domain are exact. Completeness is proved at every proper index.
Full-scope cells and their semantics are not supplied by this boundary.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundary

open AmalgamationPlan AmalgamatedBoundaryPlan

variable {ι : Type*} [DecidableEq ι]

/-- Put a scheme on an injective image of its point domain, without changing
its occurrence enumeration. -/
def pointImage {κ : Type*} [DecidableEq κ] {B : Finset ι} {C : Finset κ}
    (D : CellScheme B) (e : ι ↪ κ) (he : B.image e = C) : CellScheme C where
  plan := D.plan.image (Finset.image e)
  isPlan := he ▸ Plan.isPlan_image e D.isPlan
  card := D.card
  cell d := ((D.scope d).image e, D.grade d)
  cell_mem d := by
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    refine Plan.mem_gradedPlan.mpr ⟨Finset.mem_image.mpr ⟨_, hm, rfl⟩, hp, ?_⟩
    change D.grade d ≤ (D.scope d).card at hc
    simpa only [Finset.card_image_of_injective _ e.injective] using hc

theorem pointImage_complete {κ : Type*} [DecidableEq κ] {B : Finset ι} {C : Finset κ}
    (D : CellScheme B) (e : ι ↪ κ) (he : B.image e = C) (hD : D.IsComplete) :
    (pointImage D e he).IsComplete := by
  intro BJ hBJ
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hBJ
  obtain ⟨K, hK, hKB⟩ := Finset.mem_image.mp hm
  have hj : BJ.2 ≤ K.card := by
    rw [← hKB, Finset.card_image_of_injective _ e.injective] at hc
    exact hc
  obtain ⟨d, hd⟩ := hD (K, BJ.2) (Plan.mem_gradedPlan.mpr ⟨hK, hp, hj⟩)
  refine ⟨d, ?_⟩
  change ((D.cell d).1.image e, (D.cell d).2) = BJ
  rw [hd]
  exact Prod.ext hKB rfl

/-- Exact shared occurrences of two ordered faces in one ambient point set.
The exhaustion fields concern geometry only, not labels or transformations. -/
structure Overlap {B C : Finset ι} (D : CellScheme B) (E : CellScheme C) (k : ℕ) where
  f : Fin k ↪ Cell D
  g : Fin k ↪ Cell E
  f_mono : StrictMono f
  g_mono : StrictMono g
  shared : ∀ i, D.cell (f i) = E.cell (g i)
  left_exhaustive : ∀ d, D.scope d ⊆ C → ∃ i, f i = d
  right_exhaustive : ∀ e, E.scope e ⊆ B → ∃ i, g i = e

variable {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k)

variable {s}

abbrev Boundary := ProfileFaceUnion.Carrier (X := Cell D) w.g

noncomputable def index : Boundary D E w → Finset ι × ℕ :=
  ProfileFaceUnion.paste w.g D.cell E.cell

theorem index_left (d : Cell D) :
    index D E w (ProfileFaceUnion.left w.g d) = D.cell d := rfl

theorem index_right (e : Cell E) :
    index D E w (ProfileFaceUnion.right w.f w.g e) = E.cell e :=
  ProfileFaceUnion.paste_right w.f w.g w.shared e

variable (s)

theorem inside_left (z : Boundary D E w) (hz : (index D E w z).1 ⊆ A.erase s.a) :
    ∃ d, ProfileFaceUnion.left w.g d = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact ⟨d, rfl⟩
  · rw [index_right] at hz
    obtain ⟨i, rfl⟩ := w.right_exhaustive e hz
    exact ⟨w.f i, (ProfileFaceUnion.right_shared w.f w.g i).symm⟩

theorem inside_right (z : Boundary D E w) (hz : (index D E w z).1 ⊆ A.erase s.b) :
    ∃ e, ProfileFaceUnion.right w.f w.g e = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨i, rfl⟩ := w.left_exhaustive d hz
    exact ⟨w.g i, ProfileFaceUnion.right_shared w.f w.g i⟩
  · exact ⟨e, rfl⟩

theorem below_left (d : Cell D) (z : Boundary D E w) :
    GradedLe (index D E w z) (D.cell d) ↔
      ∃ e : D.below (D.cell d), ProfileFaceUnion.left w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_left s D E w z
      (h.1.trans (D.isPlan.subset_of_mem (D.scope_mem_plan d)))
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    exact e.2

theorem below_right (d : Cell E) (z : Boundary D E w) :
    GradedLe (index D E w z) (E.cell d) ↔
      ∃ e : E.below (E.cell d), ProfileFaceUnion.right w.f w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_right s D E w z
      (h.1.trans (E.isPlan.subset_of_mem (E.scope_mem_plan d)))
    rw [index_right] at h
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    rw [index_right]
    exact e.2

theorem no_full (z : Boundary D E w) : (index D E w z).1 ≠ A := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · intro h
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    change D.scope d = A at h
    rw [h] at hs
    exact Finset.notMem_erase s.a A (hs s.ha)
  · rw [index_right]
    intro h
    have hs := E.isPlan.subset_of_mem (E.scope_mem_plan e)
    change E.scope e = A at h
    rw [h] at hs
    exact Finset.notMem_erase s.b A (hs s.hb)

variable (hD : D.plan = s.left) (hE : E.plan = s.right)

include hD hE in
theorem index_mem (z : Boundary D E w) : index D E w z ∈ Plan.gradedPlan s.plan := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    rw [hD] at hm
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_union_left _ (Finset.mem_union_left _ hm), hp, hc⟩
  · rw [index_right]
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (E.cell_mem e)
    rw [hE] at hm
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_union_left _ (Finset.mem_union_right _ hm), hp, hc⟩

section
variable {s}

noncomputable def enumeration : Boundary D E w ≃ Fin (Fintype.card (Boundary D E w)) :=
  ProfileBoundaryOrder.enumeration w.f w.g w.f_mono w.g_mono

end

/-- The ordered proper boundary, before installing full-scope cells. -/
noncomputable def scheme : CellScheme A where
  plan := s.plan
  isPlan := isPlan s
  card := Fintype.card (Boundary D E w)
  cell d := index D E w ((enumeration D E w).symm d)
  cell_mem _ := index_mem s D E w hD hE _

theorem scope_proper (c : Cell (scheme s D E w hD hE)) :
    (scheme s D E w hD hE).scope c ≠ A :=
  no_full s D E w ((enumeration D E w).symm c)

noncomputable def leftCell (d : Cell D) : Cell (scheme s D E w hD hE) :=
  enumeration D E w (ProfileFaceUnion.left w.g d)

noncomputable def rightCell (e : Cell E) : Cell (scheme s D E w hD hE) :=
  enumeration D E w (ProfileFaceUnion.right w.f w.g e)

theorem left_index (d : Cell D) :
    (scheme s D E w hD hE).cell (leftCell s D E w hD hE d) = D.cell d := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem right_index (e : Cell E) :
    (scheme s D E w hD hE).cell (rightCell s D E w hD hE e) = E.cell e := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem left_order : StrictMono (leftCell s D E w hD hE) :=
  ProfileBoundaryOrder.enumeration_left w.f w.g w.f_mono w.g_mono

theorem right_order : StrictMono (rightCell s D E w hD hE) :=
  ProfileBoundaryOrder.enumeration_right w.f w.g w.f_mono w.g_mono

theorem left_exhaustive (c : Cell (scheme s D E w hD hE))
    (hc : (scheme s D E w hD hE).scope c ⊆ A.erase s.a) :
    ∃ d, leftCell s D E w hD hE d = c := by
  obtain ⟨d, hd⟩ := inside_left s D E w ((enumeration D E w).symm c) hc
  exact ⟨d, (congrArg (enumeration D E w) hd).trans ((enumeration D E w).apply_symm_apply c)⟩

theorem right_exhaustive (c : Cell (scheme s D E w hD hE))
    (hc : (scheme s D E w hD hE).scope c ⊆ A.erase s.b) :
    ∃ e, rightCell s D E w hD hE e = c := by
  obtain ⟨e, he⟩ := inside_right s D E w ((enumeration D E w).symm c) hc
  exact ⟨e, (congrArg (enumeration D E w) he).trans ((enumeration D E w).apply_symm_apply c)⟩

theorem overlap (d : Cell D) (e : Cell E) :
    leftCell s D E w hD hE d = rightCell s D E w hD hE e ↔
      ∃ i, w.f i = d ∧ w.g i = e := by
  change enumeration D E w _ = enumeration D E w _ ↔ _
  rw [Equiv.apply_eq_iff_eq]
  exact ProfileFaceUnion.overlap w.f w.g d e

noncomputable def leftBelow (d : Cell D) : D.below (D.cell d) ≃
    (scheme s D E w hD hE).below ((scheme s D E w hD hE).cell (leftCell s D E w hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨leftCell s D E w hD hE e.1, by
    rw [left_index, left_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((left_order s D E w hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme s D E w hD hE).cell (leftCell s D E w hD hE d)) (D.cell d) from by
      rw [left_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_left s D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

noncomputable def rightBelow (d : Cell E) : E.below (E.cell d) ≃
    (scheme s D E w hD hE).below ((scheme s D E w hD hE).cell (rightCell s D E w hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨rightCell s D E w hD hE e.1, by
    rw [right_index, right_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((right_order s D E w hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme s D E w hD hE).cell (rightCell s D E w hD hE d)) (E.cell d) from by
      rw [right_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_right s D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

/-- No new proper graded index is left uninhabited by the boundary. -/
theorem complete_proper (hDc : D.IsComplete) (hEc : E.IsComplete)
    {BJ : Finset ι × ℕ} (hBJ : BJ ∈ Plan.gradedPlan s.plan) (hB : BJ.1 ≠ A) :
    ∃ c, (scheme s D E w hD hE).cell c = BJ := by
  rcases proper_index_cover s hBJ hB with hl | hr
  · rw [← hD] at hl
    obtain ⟨d, hd⟩ := hDc BJ hl
    exact ⟨leftCell s D E w hD hE d, (left_index s D E w hD hE d).trans hd⟩
  · rw [← hE] at hr
    obtain ⟨e, he⟩ := hEc BJ hr
    exact ⟨rightCell s D E w hD hE e, (right_index s D E w hD hE e).trans he⟩

end VaughtConjecture.Knight.AmalgamatedBoundary

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.AmalgamatedBoundaryRows
section _Consolidated_004

/-! # Literal semantics on a uniformly ordered proper boundary

The two inherited tables are glued on their exact occurrence overlap.
No display is recoded and no faithful transformations are composed.
Only equality of the shared source rows is required for row installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundaryRows

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι]

open Classical in
/-- Extend a semantic row by bottom outside its actual lower domain. -/
noncomputable def total {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c d : Cell D) : ExtOrd :=
  if h : GradedLe (D.cell d) (D.cell c) then sem.E c ⟨d, h⟩ else ⊥

theorem total_below {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c : Cell D) (d : D.below (D.cell c)) : total sem c d.1 = sem.E c d := by
  rw [total, dite_eq_left d.2]
  exact congrArg (sem.E c) (Subtype.ext rfl)

theorem total_outside {B : Finset ι} {D : CellScheme B} (sem : Semantics D)
    (c d : Cell D) (h : ¬ GradedLe (D.cell d) (D.cell c)) : total sem c d = ⊥ := by
  simp only [total, dite_eq_right h]

section Push
variable {B C : Finset ι} {D : CellScheme B} {K : CellScheme C}
variable (f : Cell D → Cell K) (hf : Function.Injective f)
variable (hi : ∀ d, K.cell (f d) = D.cell d) (sem : Semantics D)

noncomputable def pushRow (c : Cell D) : Cell K → ExtOrd :=
  Function.extend f (total sem c) (fun _ => ⊥)

include hf in
theorem pushRow_at (c d : Cell D) : pushRow f sem c (f d) = total sem c d :=
  hf.extend_apply _ _ _

include hf hi in
theorem pushRow_outside (c : Cell D) (z : Cell K)
    (hz : ¬ GradedLe (K.cell z) (D.cell c)) : pushRow f sem c z = ⊥ := by
  classical
  by_cases h : ∃ d, f d = z
  · obtain ⟨d, rfl⟩ := h
    rw [pushRow_at f hf]
    apply total_outside
    simpa only [hi] using hz
  · exact Function.extend_apply' _ _ _ h

end Push

variable {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k) (hD : D.plan = s.left) (hE : E.plan = s.right)
variable (semD : Semantics D) (semE : Semantics E)

local notation "K" => scheme s D E w hD hE
local notation "l" => leftCell s D E w hD hE
local notation "r" => rightCell s D E w hD hE

/-- Source equality on all shared occurrences, including every auxiliary. -/
def Compatible : Prop :=
  ∀ i j, total semD (w.f i) (w.f j) = total semE (w.g i) (w.g j)

theorem shared_cell (i : Fin k) : l (w.f i) = r (w.g i) :=
  (overlap s D E w hD hE _ _).mpr ⟨i, rfl, rfl⟩

theorem covered (c : Cell K) : (∃ d, l d = c) ∨ ∃ e, r e = c := by
  rcases ProfileFaceUnion.covered w.f w.g ((enumeration D E w).symm c) with
    ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration D E w) hd).trans
      ((enumeration D E w).apply_symm_apply c)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration D E w) he).trans
      ((enumeration D E w).apply_symm_apply c)⟩

theorem pushRow_shared (hc : Compatible s D E w semD semE) (i : Fin k) :
    pushRow l semD (w.f i) = pushRow r semE (w.g i) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (w.f i))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (w.f i))) := by
      rw [left_index]
      exact hz
    obtain ⟨d, hd⟩ := (leftBelow s D E w hD hE (w.f i)).surjective ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    have hdc : D.scope d.1 ⊆ A.erase s.b := by
      have hs := d.2.1
      change D.scope d.1 ⊆ (D.cell (w.f i)).1 at hs
      have hs' : (D.cell (w.f i)).1 ⊆ (E.cell (w.g i)).1 :=
        subset_of_eq (congrArg Prod.fst (w.shared i))
      exact hs.trans (hs'.trans (E.isPlan.subset_of_mem (E.scope_mem_plan _)))
    obtain ⟨j, hj⟩ := w.left_exhaustive d.1 hdc
    rw [← he, ← hj, pushRow_at l (left_order s D E w hD hE).injective,
      shared_cell, pushRow_at r (right_order s D E w hD hE).injective]
    exact hc i j
  · rw [pushRow_outside l (left_order s D E w hD hE).injective
      (left_index s D E w hD hE) semD _ _ hz,
      pushRow_outside r (right_order s D E w hD hE).injective
      (right_index s D E w hD hE) semE]
    rwa [← w.shared]

noncomputable def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm c)

theorem table_left (c d : Cell D) : table s D E w hD hE semD semE (l c) (l d) =
    total semD c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (left_order s D E w hD hE).injective semD c d

theorem table_right (hc : Compatible s D E w semD semE) (c d : Cell E) :
    table s D E w hD hE semD semE (r c) (r d) = total semE c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right w.f w.g
    (pushRow_shared s D E w hD hE semD semE hc)]
  exact pushRow_at r (right_order s D E w hD hE).injective semE c d

variable (hc : Compatible s D E w semD semE)

include hc in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table s D E w hD hE semD semE c d.1 =
      extVisibilityReplace (table s D E w hD hE semD semE c d.1)
        ((K).grade d.1) ((K).grade d.1) := by
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (leftBelow s D E w hD hE c).surjective d
    change table s D E w hD hE semD semE (l c) (l e.1) =
      extVisibilityReplace (table s D E w hD hE semD semE (l c) (l e.1))
        ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_left, total_below, left_index]
    exact semD.orderly c e
  · obtain ⟨e, rfl⟩ := (rightBelow s D E w hD hE c).surjective d
    change table s D E w hD hE semD semE (r c) (r e.1) =
      extVisibilityReplace (table s D E w hD hE semD semE (r c) (r e.1))
        ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_right s D E w hD hE semD semE hc, total_below, right_index]
    exact semE.orderly c e

/-- Both rows are copied literally; the common rows agree by compatibility. -/
noncomputable def rows : Semantics K where
  E c d := table s D E w hD hE semD semE c d.1
  orderly := table_orderly s D E w hD hE semD semE hc

theorem rows_left (c : Cell D) (d : D.below (D.cell c)) :
    (rows s D E w hD hE semD semE hc).E (l c) (leftBelow s D E w hD hE c d) =
      semD.E c d :=
  (table_left s D E w hD hE semD semE c d.1).trans (total_below semD c d)

theorem rows_right (c : Cell E) (d : E.below (E.cell c)) :
    (rows s D E w hD hE semD semE hc).E (r c) (rightBelow s D E w hD hE c d) =
      semE.E c d :=
  (table_right s D E w hD hE semD semE hc c d.1).trans (total_below semE c d)

end VaughtConjecture.Knight.AmalgamatedBoundaryRows

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.AmalgamatedBoundarySemantics
section _Consolidated_005

/-! # Uniform semantic assembly of two exact inherited faces

The constructed proper boundary is coded and consistent when its two faces
are. A whole boundary labelling respects exactly when its two face
restrictions respect. Every lifting clause with a proper upper scope
transfers from one old face at the original cap. Full-target lifting and
full-scope profile rows are not supplied by this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundarySemantics

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary AmalgamatedBoundaryRows
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)
variable (D : CellScheme (A.erase s.a)) (E : CellScheme (A.erase s.b))
variable {k : ℕ} (w : Overlap D E k) (hD : D.plan = s.left) (hE : E.plan = s.right)
variable (semD : Semantics D) (semE : Semantics E)
variable (hc : Compatible s D E w semD semE)

local notation "K" => scheme s D E w hD hE
local notation "l" => leftCell s D E w hD hE
local notation "r" => rightCell s D E w hD hE
local notation "sem" => rows s D E w hD hE semD semE hc

noncomputable def leftFace : ExactSemanticFace semD sem where
  map := ⟨l, (left_order s D E w hD hE).injective⟩
  index := left_index s D E w hD hE
  exhaustive := left_exhaustive s D E w hD hE
  row := rows_left s D E w hD hE semD semE hc

noncomputable def rightFace : ExactSemanticFace semE sem where
  map := ⟨r, (right_order s D E w hD hE).injective⟩
  index := right_index s D E w hD hE
  exhaustive := right_exhaustive s D E w hD hE
  row := rows_right s D E w hD hE semD semE hc

theorem consistent (hd : semD.IsConsistent) (he : semE.IsConsistent) : (sem).IsConsistent := by
  intro c
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace s D E w hD hE semD semE hc).consistent_at hd c
  · exact (rightFace s D E w hD hE semD semE hc).consistent_at he c

theorem coded (hd : semD.IsCoded) (he : semE.IsCoded) : (sem).IsCoded := by
  intro c d
  rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace s D E w hD hE semD semE hc).coded_at hd c d
  · exact (rightFace s D E w hD hE semD semE hc).coded_at he c d

/-- There are no additional cross-face lawfulness conditions on the proper
boundary: every locality and availability target is inherited. -/
theorem respects_iff (p : Cell K → ExtOrd) : RespectsSemantics sem p ↔
    RespectsSemantics semD (p ∘ l) ∧ RespectsSemantics semE (p ∘ r) := by
  constructor
  · intro hp
    exact ⟨(leftFace s D E w hD hE semD semE hc).restrict hp,
      (rightFace s D E w hD hE semD semE hc).restrict hp⟩
  · rintro ⟨hpD, hpE⟩
    constructor
    · intro c
      rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change p (l c) = extVisibilityReplace (p (l c))
          ((K).cell (l c)).2 ((K).cell (l c)).2
        rw [left_index]
        exact hpD.orderly c
      · change p (r c) = extVisibilityReplace (p (r c))
          ((K).cell (r c)).2 ((K).cell (r c)).2
        rw [right_index]
        exact hpE.orderly c
    · intro c
      rcases covered s D E w hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · exact (leftFace s D E w hD hE semD semE hc).locality_of_restrict hpD c
      · exact (rightFace s D E w hD hE semD semE hc).locality_of_restrict hpE c
    · intro c e hs hg
      rcases covered s D E w hD hE e with ⟨e, rfl⟩ | ⟨e, rfl⟩
      · exact (leftFace s D E w hD hE semD semE hc).availability_at hpD c e hs hg
      · exact (rightFace s D E w hD hE semD semE hc).availability_at hpE c e hs hg

noncomputable def paste (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g p q ∘ (enumeration D E w).symm

theorem paste_left (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) (d : Cell D) :
    paste s D E w hD hE p q (l d) = p d := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g d))) = p d
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_right (p : Cell D → ExtOrd) (q : Cell E → ExtOrd)
    (h : ∀ i, p (w.f i) = q (w.g i)) (e : Cell E) :
    paste s D E w hD hE p q (r e) = q e := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g e))) = q e
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right w.f w.g h e

theorem paste_respects {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q)
    (h : ∀ i, p (w.f i) = q (w.g i)) :
    RespectsSemantics sem (paste s D E w hD hE p q) := by
  apply (respects_iff s D E w hD hE semD semE hc _).mpr
  constructor
  · simpa only [Function.comp_def, paste_left] using hp
  · simpa only [Function.comp_def, paste_right s D E w hD hE p q h] using hq

/-- Two whole faces have a lawful simultaneous boundary section exactly
when every shared label agrees. No common whole completion is assumed. -/
theorem section_iff {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q) :
    (∃ t, RespectsSemantics sem t ∧ (∀ d, t (l d) = p d) ∧ ∀ e, t (r e) = q e) ↔
      ∀ i, p (w.f i) = q (w.g i) := by
  constructor
  · rintro ⟨t, _, hl, hr⟩ i
    exact (hl _).symm.trans ((congrArg t (shared_cell s D E w hD hE i)).trans (hr _))
  · intro h
    exact ⟨paste s D E w hD hE p q,
      paste_respects s D E w hD hE semD semE hc hp hq h,
      paste_left s D E w hD hE p q, paste_right s D E w hD hE p q h⟩

theorem section_unique {p q : Cell K → ExtOrd}
    (hl : ∀ d, p (l d) = q (l d)) (hr : ∀ e, p (r e) = q (r e)) : p = q := by
  funext c
  rcases covered s D E w hD hE c with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact hl d
  · exact hr e

/-- All proper-upper lifting clauses are discharged by the inherited
bountifulness, retaining every auxiliary and the original ambient cap. -/
theorem proper_lift (hd : semD.IsBountiful) (he : semE.IsBountiful)
    {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan (K).plan)
    (hBJ : BJ ∈ Plan.gradedPlan (K).plan) (h : GradedLe CI BJ) (hne : CI ≠ BJ)
    (hB : BJ.1 ≠ A) (p : (K).below CI → ExtOrd) (q : (K).below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow sem BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d := by
  rcases proper_pair_cover s hCI hBJ h hB with hleft | hright
  · have hbs := s.left_plan.subset_of_mem (Plan.mem_gradedPlan.mp hleft.2).1
    rw [← hD] at hleft
    exact (leftFace s D E w hD hE semD semE hc).lift hbs hleft.1 hleft.2 h hne hd
      p q γ hp hq hγ ha
  · have hbs := s.right_plan.subset_of_mem (Plan.mem_gradedPlan.mp hright.2).1
    rw [← hE] at hright
    exact (rightFace s D E w hD hE semD semE hc).lift hbs hright.1 hright.2 h hne he
      p q γ hp hq hγ ha

end VaughtConjecture.Knight.AmalgamatedBoundarySemantics

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeOneSourceCarrier
section _Consolidated_006

/-! # Actual occurrences for the first supported controller layer

Append exactly the constructed normalized family to the proper grade-one
boundary. The old cells keep their enumeration and complete lower domains.
There are no lower positive full-scope grades and no mute higher placeholders.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeOneSourceCarrier

open AmalgamationPlan Transform Value ExtOrd GradeOneBoundaryFamily

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 0 < A.card)

noncomputable def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card (Profile sem)
  cell := Fin.addCases D.cell (fun _ => (A, 1))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro q
      simp only [Fin.addCases_right]
      exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, Nat.one_pos, hA⟩

abbrev Occ := Cell D ⊕ Profile sem

noncomputable def enumeration : Occ sem ≃ Cell (scheme sem hA) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin (Profile sem))).trans finSumFinEquiv

noncomputable def toCell (d : Occ sem) : Cell (scheme sem hA) := enumeration sem hA d
noncomputable def toOcc (d : Cell (scheme sem hA)) : Occ sem := (enumeration sem hA).symm d

@[simp] theorem toOcc_toCell (d : Occ sem) : toOcc sem hA (toCell sem hA d) = d :=
  (enumeration sem hA).symm_apply_apply d

@[simp] theorem toCell_toOcc (d : Cell (scheme sem hA)) : toCell sem hA (toOcc sem hA d) = d :=
  (enumeration sem hA).apply_symm_apply d

def index : Occ sem → Finset ι × ℕ
  | .inl d => D.cell d
  | .inr _ => (A, 1)

theorem cell_toCell (d : Occ sem) : (scheme sem hA).cell (toCell sem hA d) = index sem d := by
  cases d with
  | inl d =>
    change Fin.addCases D.cell (fun _ => (A, 1))
      (Fin.castAdd (Fintype.card (Profile sem)) d) = D.cell d
    exact Fin.addCases_left d
  | inr q =>
    change Fin.addCases D.cell (fun _ => (A, 1))
      (Fin.natAdd D.card (Fintype.equivFin (Profile sem) q)) = (A, 1)
    exact Fin.addCases_right (Fintype.equivFin (Profile sem) q)

theorem cell_eq (d : Cell (scheme sem hA)) :
    (scheme sem hA).cell d = index sem (toOcc sem hA d) := by
  rw [← cell_toCell, toCell_toOcc]

theorem old_order : StrictMono (fun d : Cell D => toCell sem hA (.inl d)) :=
  Fin.strictMono_castAdd _

variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

include hproper in
theorem below_old (x : Occ sem) (c : Cell D)
    (h : GradedLe (index sem x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) h.1))

noncomputable def ownerEquiv (c : Cell D) :
    D.below (D.cell c) ≃ (scheme sem hA).below ((scheme sem hA).cell (toCell sem hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell sem hA (.inl d.1), by simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order sem hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index sem (toOcc sem hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old sem hproper _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell sem hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv sem hA hproper c d).1 = toCell sem hA (.inl d.1) := rfl

noncomputable def oldTable : Occ sem → Occ sem → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

include hproper in
theorem oldTable_visible (c d : Occ sem) (h : GradedLe (index sem d) (index sem c)) :
    SelfVis (index sem d).2 (oldTable sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old sem hproper d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme sem hA) where
  E c d := oldTable sem (toOcc sem hA c) (toOcc sem hA d.1)
  orderly c d := by
    have h : GradedLe (index sem (toOcc sem hA d.1)) (index sem (toOcc sem hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible sem hproper _ _ h
    change oldTable sem (toOcc sem hA c) (toOcc sem hA d.1) =
      extVisibilityReplace (oldTable sem (toOcc sem hA c) (toOcc sem hA d.1))
      ((scheme sem hA).cell d.1).2
      ((scheme sem hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base sem hA hproper).E (toCell sem hA (.inl c)) (ownerEquiv sem hA hproper c d) =
      sem.E c d := by
  change oldTable sem (toOcc sem hA (toCell sem hA (.inl c)))
    (toOcc sem hA (ownerEquiv sem hA hproper c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme sem hA).below ((scheme sem hA).cell (toCell sem hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base sem hA hproper) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv sem hA hproper c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base sem hA hproper)
    (ownerEquiv sem hA hproper c)
    (fun d => (congrArg Prod.snd (cell_toCell sem hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv sem hA hproper c)
  · have he : (p ∘ ownerEquiv sem hA hproper c) ∘
        (ownerEquiv sem hA hproper c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme sem hA).cell (toCell sem hA (.inl d.1))).1 ⊆
      ((scheme sem hA).cell (toCell sem hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old sem hA hproper b.1 d).symm

theorem grade_one (hg : ∀ d : Cell D, D.grade d = 1) (c : Cell (scheme sem hA)) :
    (scheme sem hA).grade c = 1 := by
  change ((scheme sem hA).cell c).2 = 1
  rw [cell_eq]
  cases toOcc sem hA c with
  | inl d => exact hg d
  | inr q => rfl

include hproper in
theorem old_not_full (d : Cell D) :
    (scheme sem hA).cell (toCell sem hA (.inl d)) ≠ (A, 1) := by
  rw [cell_toCell]
  exact fun he => hproper d (congrArg Prod.fst he)

noncomputable def controller (q : Profile sem) :
    SourcePrefixLayer.Controller (scheme sem hA) 1 :=
  ⟨toCell sem hA (.inr q), cell_toCell sem hA (.inr q)⟩

noncomputable def controllerEquiv :
    Profile sem ≃ SourcePrefixLayer.Controller (scheme sem hA) 1 :=
  Equiv.ofBijective (controller sem hA) ⟨by
    intro p q hpq
    have h := (enumeration sem hA).injective (congrArg Subtype.val hpq)
    exact Sum.inr.inj h, by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc sem hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim (hproper d (congrArg Prod.fst hc))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell sem hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

end VaughtConjecture.Knight.GradeOneSourceCarrier

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.OrderedFaceBoundary
section _Consolidated_007

/-! # Ordered inherited boundary for two arbitrary visible faces

Generalizes the occurrence construction of `AmalgamatedBoundary` beyond coatom
geometry. The common plan is supplied, every occurrence of both inputs is retained,
and exactly the specified overlap is identified. Both original orders and complete
lower domains are preserved. No cells at new mixed indices are constructed here.

This is the ordered-boundary part of new25, not a receiving probe.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundary

open AmalgamationPlan
open AmalgamatedBoundary (Overlap)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)

abbrev Boundary := ProfileFaceUnion.Carrier (X := Cell D) w.g

noncomputable def index : Boundary D E w → Finset ι × ℕ :=
  ProfileFaceUnion.paste w.g D.cell E.cell

theorem index_left (d : Cell D) :
    index D E w (ProfileFaceUnion.left w.g d) = D.cell d := rfl

theorem index_right (e : Cell E) :
    index D E w (ProfileFaceUnion.right w.f w.g e) = E.cell e :=
  ProfileFaceUnion.paste_right w.f w.g w.shared e

theorem inside_left (z : Boundary D E w) (hz : (index D E w z).1 ⊆ B) :
    ∃ d, ProfileFaceUnion.left w.g d = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact ⟨d, rfl⟩
  · rw [index_right] at hz
    obtain ⟨i, rfl⟩ := w.right_exhaustive e hz
    exact ⟨w.f i, (ProfileFaceUnion.right_shared w.f w.g i).symm⟩

theorem inside_right (z : Boundary D E w) (hz : (index D E w z).1 ⊆ C) :
    ∃ e, ProfileFaceUnion.right w.f w.g e = z := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨i, rfl⟩ := w.left_exhaustive d hz
    exact ⟨w.g i, ProfileFaceUnion.right_shared w.f w.g i⟩
  · exact ⟨e, rfl⟩

theorem below_left (d : Cell D) (z : Boundary D E w) :
    GradedLe (index D E w z) (D.cell d) ↔
      ∃ e : D.below (D.cell d), ProfileFaceUnion.left w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_left D E w z
      (h.1.trans (D.isPlan.subset_of_mem (D.scope_mem_plan d)))
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    exact e.2

theorem below_right (d : Cell E) (z : Boundary D E w) :
    GradedLe (index D E w z) (E.cell d) ↔
      ∃ e : E.below (E.cell d), ProfileFaceUnion.right w.f w.g e.1 = z := by
  constructor
  · intro h
    obtain ⟨e, rfl⟩ := inside_right D E w z
      (h.1.trans (E.isPlan.subset_of_mem (E.scope_mem_plan d)))
    rw [index_right] at h
    exact ⟨⟨e, h⟩, rfl⟩
  · rintro ⟨e, rfl⟩
    rw [index_right]
    exact e.2

variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)

include hD hE in
theorem index_mem (z : Boundary D E w) : index D E w z ∈ Plan.gradedPlan R := by
  rcases ProfileFaceUnion.covered w.f w.g z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (D.cell_mem d)
    exact Plan.mem_gradedPlan.mpr ⟨hD hm, hp, hc⟩
  · rw [index_right]
    obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp (E.cell_mem e)
    exact Plan.mem_gradedPlan.mpr ⟨hE hm, hp, hc⟩

noncomputable def enumeration : Boundary D E w ≃ Fin (Fintype.card (Boundary D E w)) :=
  ProfileBoundaryOrder.enumeration w.f w.g w.f_mono w.g_mono

/-- The ordered inherited boundary, with no mixed cells installed. -/
noncomputable def scheme : CellScheme A where
  plan := R
  isPlan := hR
  card := Fintype.card (Boundary D E w)
  cell d := index D E w ((enumeration D E w).symm d)
  cell_mem _ := index_mem D E w R hD hE _

noncomputable def leftCell (d : Cell D) : Cell (scheme D E w R hR hD hE) :=
  enumeration D E w (ProfileFaceUnion.left w.g d)

noncomputable def rightCell (e : Cell E) : Cell (scheme D E w R hR hD hE) :=
  enumeration D E w (ProfileFaceUnion.right w.f w.g e)

theorem left_index (d : Cell D) :
    (scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d) = D.cell d := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem right_index (e : Cell E) :
    (scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE e) = E.cell e := by
  change index D E w ((enumeration D E w).symm (enumeration D E w _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem left_order : StrictMono (leftCell D E w R hR hD hE) :=
  ProfileBoundaryOrder.enumeration_left w.f w.g w.f_mono w.g_mono

theorem right_order : StrictMono (rightCell D E w R hR hD hE) :=
  ProfileBoundaryOrder.enumeration_right w.f w.g w.f_mono w.g_mono

theorem left_exhaustive (c : Cell (scheme D E w R hR hD hE))
    (hc : (scheme D E w R hR hD hE).scope c ⊆ B) :
    ∃ d, leftCell D E w R hR hD hE d = c := by
  obtain ⟨d, hd⟩ := inside_left D E w ((enumeration D E w).symm c) hc
  exact ⟨d, (congrArg (enumeration D E w) hd).trans
    ((enumeration D E w).apply_symm_apply c)⟩

theorem right_exhaustive (c : Cell (scheme D E w R hR hD hE))
    (hc : (scheme D E w R hR hD hE).scope c ⊆ C) :
    ∃ e, rightCell D E w R hR hD hE e = c := by
  obtain ⟨e, he⟩ := inside_right D E w ((enumeration D E w).symm c) hc
  exact ⟨e, (congrArg (enumeration D E w) he).trans
    ((enumeration D E w).apply_symm_apply c)⟩

theorem overlap (d : Cell D) (e : Cell E) :
    leftCell D E w R hR hD hE d = rightCell D E w R hR hD hE e ↔
      ∃ i, w.f i = d ∧ w.g i = e := by
  change enumeration D E w _ = enumeration D E w _ ↔ _
  rw [Equiv.apply_eq_iff_eq]
  exact ProfileFaceUnion.overlap w.f w.g d e

noncomputable def leftBelow (d : Cell D) : D.below (D.cell d) ≃
    (scheme D E w R hR hD hE).below
      ((scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨leftCell D E w R hR hD hE e.1, by
    rw [left_index, left_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((left_order D E w R hR hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme D E w R hR hD hE).cell (leftCell D E w R hR hD hE d)) (D.cell d) from by
      rw [left_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_left D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

noncomputable def rightBelow (d : Cell E) : E.below (E.cell d) ≃
    (scheme D E w R hR hD hE).below
      ((scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE d)) :=
  Equiv.ofBijective (fun e => ⟨rightCell D E w R hR hD hE e.1, by
    rw [right_index, right_index]
    exact e.2⟩) ⟨by
    intro e f h
    exact Subtype.ext ((right_order D E w R hR hD hE).injective (congrArg Subtype.val h)), by
    intro e
    have he := e.2.trans (show GradedLe
      ((scheme D E w R hR hD hE).cell (rightCell D E w R hR hD hE d)) (E.cell d) from by
      rw [right_index]
      exact GradedLe.refl _)
    obtain ⟨f, hf⟩ := (below_right D E w d ((enumeration D E w).symm e.1)).mp he
    exact ⟨f, Subtype.ext ((congrArg (enumeration D E w) hf).trans
      ((enumeration D E w).apply_symm_apply e.1))⟩⟩

/-- Completeness at an old index is inherited; new mixed indices are not claimed complete. -/
theorem complete_on_input (hDc : D.IsComplete) (hEc : E.IsComplete)
    {BJ : Finset ι × ℕ}
    (hBJ : BJ ∈ Plan.gradedPlan D.plan ∨ BJ ∈ Plan.gradedPlan E.plan) :
    ∃ c, (scheme D E w R hR hD hE).cell c = BJ := by
  rcases hBJ with hl | hr
  · obtain ⟨d, hd⟩ := hDc BJ hl
    exact ⟨leftCell D E w R hR hD hE d, (left_index D E w R hR hD hE d).trans hd⟩
  · obtain ⟨e, he⟩ := hEc BJ hr
    exact ⟨rightCell D E w R hR hD hE e, (right_index D E w R hR hD hE e).trans he⟩

end VaughtConjecture.Knight.OrderedFaceBoundary

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.OrderedFaceBoundaryRows
section _Consolidated_008

/-! # Literal semantics on two arbitrary ordered inherited faces

The two inherited tables are glued on their exact occurrence overlap.
No display is recoded and no faithful transformations are composed.
Only equality of the shared source rows is required for row installation.
Generalizes `AmalgamatedBoundaryRows` without requiring coatom geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundaryRows

open AmalgamationPlan OrderedFaceBoundary Transform Value ExtOrd
open AmalgamatedBoundary (Overlap)
open AmalgamatedBoundaryRows (total total_below pushRow pushRow_at pushRow_outside)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)
variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)
variable (semD : Semantics D) (semE : Semantics E)

local notation "K" => scheme D E w R hR hD hE
local notation "l" => leftCell D E w R hR hD hE
local notation "r" => rightCell D E w R hR hD hE

/-- Source equality on all shared occurrences, including every auxiliary. -/
def Compatible : Prop :=
  ∀ i j, total semD (w.f i) (w.f j) = total semE (w.g i) (w.g j)

theorem shared_cell (i : Fin k) : l (w.f i) = r (w.g i) :=
  (overlap D E w R hR hD hE _ _).mpr ⟨i, rfl, rfl⟩

theorem covered (c : Cell K) : (∃ d, l d = c) ∨ ∃ e, r e = c := by
  rcases ProfileFaceUnion.covered w.f w.g ((enumeration D E w).symm c) with
    ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration D E w) hd).trans
      ((enumeration D E w).apply_symm_apply c)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration D E w) he).trans
      ((enumeration D E w).apply_symm_apply c)⟩

theorem pushRow_shared (hc : Compatible D E w semD semE) (i : Fin k) :
    pushRow l semD (w.f i) = pushRow r semE (w.g i) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (w.f i))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (w.f i))) := by
      rw [left_index]
      exact hz
    obtain ⟨d, hd⟩ := (leftBelow D E w R hR hD hE (w.f i)).surjective ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    have hdc : D.scope d.1 ⊆ C := by
      have hs := d.2.1
      change D.scope d.1 ⊆ (D.cell (w.f i)).1 at hs
      have hs' : (D.cell (w.f i)).1 ⊆ (E.cell (w.g i)).1 :=
        subset_of_eq (congrArg Prod.fst (w.shared i))
      exact hs.trans (hs'.trans (E.isPlan.subset_of_mem (E.scope_mem_plan _)))
    obtain ⟨j, hj⟩ := w.left_exhaustive d.1 hdc
    rw [← he, ← hj, pushRow_at l (left_order D E w R hR hD hE).injective,
      shared_cell, pushRow_at r (right_order D E w R hR hD hE).injective]
    exact hc i j
  · rw [pushRow_outside l (left_order D E w R hR hD hE).injective
      (left_index D E w R hR hD hE) semD _ _ hz,
      pushRow_outside r (right_order D E w R hR hD hE).injective
      (right_index D E w R hR hD hE) semE]
    rwa [← w.shared]

noncomputable def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm c)

theorem table_left (c d : Cell D) : table D E w R hR hD hE semD semE (l c) (l d) =
    total semD c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (left_order D E w R hR hD hE).injective semD c d

theorem table_right (hc : Compatible D E w semD semE) (c d : Cell E) :
    table D E w R hR hD hE semD semE (r c) (r d) = total semE c d := by
  change ProfileFaceUnion.paste w.g (pushRow l semD) (pushRow r semE)
    ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right w.f w.g
    (pushRow_shared D E w R hR hD hE semD semE hc)]
  exact pushRow_at r (right_order D E w R hR hD hE).injective semE c d

variable (hc : Compatible D E w semD semE)

include hc in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table D E w R hR hD hE semD semE c d.1 =
      extVisibilityReplace (table D E w R hR hD hE semD semE c d.1)
        ((K).grade d.1) ((K).grade d.1) := by
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (leftBelow D E w R hR hD hE c).surjective d
    change table D E w R hR hD hE semD semE (l c) (l e.1) =
      extVisibilityReplace (table D E w R hR hD hE semD semE (l c) (l e.1))
        ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_left, total_below, left_index]
    exact semD.orderly c e
  · obtain ⟨e, rfl⟩ := (rightBelow D E w R hR hD hE c).surjective d
    change table D E w R hR hD hE semD semE (r c) (r e.1) =
      extVisibilityReplace (table D E w R hR hD hE semD semE (r c) (r e.1))
        ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_right D E w R hR hD hE semD semE hc, total_below, right_index]
    exact semE.orderly c e

/-- Both rows are copied literally; the common rows agree by compatibility. -/
noncomputable def rows : Semantics K where
  E c d := table D E w R hR hD hE semD semE c d.1
  orderly := table_orderly D E w R hR hD hE semD semE hc

theorem rows_left (c : Cell D) (d : D.below (D.cell c)) :
    (rows D E w R hR hD hE semD semE hc).E (l c) (leftBelow D E w R hR hD hE c d) =
      semD.E c d :=
  (table_left D E w R hR hD hE semD semE c d.1).trans (total_below semD c d)

theorem rows_right (c : Cell E) (d : E.below (E.cell c)) :
    (rows D E w R hR hD hE semD semE hc).E (r c) (rightBelow D E w R hR hD hE c d) =
      semE.E c d :=
  (table_right D E w R hR hD hE semD semE hc c d.1).trans (total_below semE c d)

end VaughtConjecture.Knight.OrderedFaceBoundaryRows

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.OrderedFaceBoundarySemantics
section _Consolidated_009

/-! # Lawful pasting on two arbitrary exact ordered faces

Generalizes `AmalgamatedBoundarySemantics` beyond coatom geometry.
The constructed inherited boundary is coded and consistent when both inputs are.
A boundary labelling is lawful exactly when both literal face restrictions are.
Compatible lawful inputs therefore have a unique lawful boundary paste.

No completeness or lifting at new mixed indices is asserted. The boundary has no
new owners; it is not packaged as a legal receiving scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceBoundarySemantics

open AmalgamationPlan OrderedFaceBoundary OrderedFaceBoundaryRows
open AmalgamatedBoundary (Overlap)
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
variable (D : CellScheme B) (E : CellScheme C)
variable {k : ℕ} (w : Overlap D E k)
variable (R : Finset (Finset ι)) (hR : Plan.IsPlan A R)
variable (hD : D.plan ⊆ R) (hE : E.plan ⊆ R)
variable (semD : Semantics D) (semE : Semantics E)
variable (hc : Compatible D E w semD semE)

local notation "K" => scheme D E w R hR hD hE
local notation "l" => leftCell D E w R hR hD hE
local notation "r" => rightCell D E w R hR hD hE
local notation "sem" => rows D E w R hR hD hE semD semE hc

noncomputable def leftFace : ExactSemanticFace semD sem where
  map := ⟨l, (left_order D E w R hR hD hE).injective⟩
  index := left_index D E w R hR hD hE
  exhaustive := left_exhaustive D E w R hR hD hE
  row := rows_left D E w R hR hD hE semD semE hc

noncomputable def rightFace : ExactSemanticFace semE sem where
  map := ⟨r, (right_order D E w R hR hD hE).injective⟩
  index := right_index D E w R hR hD hE
  exhaustive := right_exhaustive D E w R hR hD hE
  row := rows_right D E w R hR hD hE semD semE hc

theorem consistent (hd : semD.IsConsistent) (he : semE.IsConsistent) : (sem).IsConsistent := by
  intro c
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace D E w R hR hD hE semD semE hc).consistent_at hd c
  · exact (rightFace D E w R hR hD hE semD semE hc).consistent_at he c

theorem coded (hd : semD.IsCoded) (he : semE.IsCoded) : (sem).IsCoded := by
  intro c d
  rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (leftFace D E w R hR hD hE semD semE hc).coded_at hd c d
  · exact (rightFace D E w R hR hD hE semD semE hc).coded_at he c d

/-- There are no additional cross-face lawfulness conditions on the proper
boundary: every locality and availability target is inherited. -/
theorem respects_iff (p : Cell K → ExtOrd) : RespectsSemantics sem p ↔
    RespectsSemantics semD (p ∘ l) ∧ RespectsSemantics semE (p ∘ r) := by
  constructor
  · intro hp
    exact ⟨(leftFace D E w R hR hD hE semD semE hc).restrict hp,
      (rightFace D E w R hR hD hE semD semE hc).restrict hp⟩
  · rintro ⟨hpD, hpE⟩
    constructor
    · intro c
      rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · change p (l c) = extVisibilityReplace (p (l c))
          ((K).cell (l c)).2 ((K).cell (l c)).2
        rw [left_index]
        exact hpD.orderly c
      · change p (r c) = extVisibilityReplace (p (r c))
          ((K).cell (r c)).2 ((K).cell (r c)).2
        rw [right_index]
        exact hpE.orderly c
    · intro c
      rcases covered D E w R hR hD hE c with ⟨c, rfl⟩ | ⟨c, rfl⟩
      · exact (leftFace D E w R hR hD hE semD semE hc).locality_of_restrict hpD c
      · exact (rightFace D E w R hR hD hE semD semE hc).locality_of_restrict hpE c
    · intro c e hs hg
      rcases covered D E w R hR hD hE e with ⟨e, rfl⟩ | ⟨e, rfl⟩
      · exact (leftFace D E w R hR hD hE semD semE hc).availability_at hpD c e hs hg
      · exact (rightFace D E w R hR hD hE semD semE hc).availability_at hpE c e hs hg

noncomputable def paste (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste w.g p q ∘ (enumeration D E w).symm

theorem paste_left (p : Cell D → ExtOrd) (q : Cell E → ExtOrd) (d : Cell D) :
    paste D E w R hR hD hE p q (l d) = p d := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.left w.g d))) = p d
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_right (p : Cell D → ExtOrd) (q : Cell E → ExtOrd)
    (h : ∀ i, p (w.f i) = q (w.g i)) (e : Cell E) :
    paste D E w R hR hD hE p q (r e) = q e := by
  change ProfileFaceUnion.paste w.g p q ((enumeration D E w).symm
    (enumeration D E w (ProfileFaceUnion.right w.f w.g e))) = q e
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right w.f w.g h e

theorem paste_respects {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q)
    (h : ∀ i, p (w.f i) = q (w.g i)) :
    RespectsSemantics sem (paste D E w R hR hD hE p q) := by
  apply (respects_iff D E w R hR hD hE semD semE hc _).mpr
  constructor
  · simpa only [Function.comp_def, paste_left] using hp
  · simpa only [Function.comp_def, paste_right D E w R hR hD hE p q h] using hq

/-- Two whole faces have a lawful simultaneous boundary section exactly
when every shared label agrees. No common whole completion is assumed. -/
theorem section_iff {p : Cell D → ExtOrd} {q : Cell E → ExtOrd}
    (hp : RespectsSemantics semD p) (hq : RespectsSemantics semE q) :
    (∃ t, RespectsSemantics sem t ∧ (∀ d, t (l d) = p d) ∧ ∀ e, t (r e) = q e) ↔
      ∀ i, p (w.f i) = q (w.g i) := by
  constructor
  · rintro ⟨t, _, hl, hr⟩ i
    exact (hl _).symm.trans ((congrArg t (shared_cell D E w R hR hD hE i)).trans (hr _))
  · intro h
    exact ⟨paste D E w R hR hD hE p q,
      paste_respects D E w R hR hD hE semD semE hc hp hq h,
      paste_left D E w R hR hD hE p q, paste_right D E w R hR hD hE p q h⟩

theorem section_unique {p q : Cell K → ExtOrd}
    (hl : ∀ d, p (l d) = q (l d)) (hr : ∀ e, p (r e) = q (r e)) : p = q := by
  funext c
  rcases covered D E w R hR hD hE c with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact hl d
  · exact hr e

end VaughtConjecture.Knight.OrderedFaceBoundarySemantics

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.PointImageSemantics
section _Consolidated_010

/-! # Literal semantics under an injective change of point domain

Changing the point domain leaves the occurrence enumeration and every row
value unchanged. The lower-domain equivalences transport consistency and
coding without changing labels or composing transformations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PointImageSemantics

open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundary

variable {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
variable {B : Finset ι} {C : Finset κ} (D : CellScheme B) (e : ι ↪ κ)
variable (he : B.image e = C) (sem : Semantics D)

local notation "K" => pointImage D e he

theorem below_iff (d c : Cell D) :
    GradedLe ((K).cell d) ((K).cell c) ↔ GradedLe (D.cell d) (D.cell c) := by
  change ((D.scope d).image e ⊆ (D.scope c).image e ∧ D.grade d ≤ D.grade c) ↔ _
  rw [Finset.image_subset_image_iff e.injective]
  rfl

def belowEquiv (c : Cell D) : D.below (D.cell c) ≃ (K).below ((K).cell c) where
  toFun d := ⟨d.1, (below_iff D e he d.1 c).mpr d.2⟩
  invFun d := ⟨d.1, (below_iff D e he d.1 c).mp d.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

def rows : Semantics K where
  E c d := sem.E c ((belowEquiv D e he c).symm d)
  orderly c d := sem.orderly c ((belowEquiv D e he c).symm d)

theorem row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D e he sem).E c (belowEquiv D e he c d) = sem.E c d := by
  change sem.E c ((belowEquiv D e he c).symm (belowEquiv D e he c d)) = _
  rw [Equiv.symm_apply_apply]

theorem consistent (hc : sem.IsConsistent) : (rows D e he sem).IsConsistent := by
  intro c
  exact RespectsSemanticsBelow.of_equiv (sem := sem) (sem' := rows D e he sem)
    (belowEquiv D e he c).symm (fun _ => rfl)
    (fun _ _ => Finset.image_subset_image_iff e.injective) (fun _ _ _ => rfl) (hc c)

theorem coded (hc : sem.IsCoded) : (rows D e he sem).IsCoded := by
  intro c d
  exact hc c ((belowEquiv D e he c).symm d)

theorem total_eq (c d : Cell D) :
    AmalgamatedBoundaryRows.total (rows D e he sem) c d =
      AmalgamatedBoundaryRows.total sem c d := by
  classical
  by_cases h : GradedLe (D.cell d) (D.cell c)
  · have hh := (below_iff D e he d c).mpr h
    exact (AmalgamatedBoundaryRows.total_below (rows D e he sem) c ⟨d, hh⟩).trans
      (AmalgamatedBoundaryRows.total_below sem c ⟨d, h⟩).symm
  · rw [AmalgamatedBoundaryRows.total_outside _ _ _
      (fun hh => h ((below_iff D e he d c).mp hh)),
      AmalgamatedBoundaryRows.total_outside _ _ _ h]

/-- Whole labellings remain literal under the point-domain change. -/
theorem respects_iff (p : Cell D → ExtOrd) :
    RespectsSemantics (rows D e he sem) p ↔ RespectsSemantics sem p := by
  constructor
  · intro hp
    refine ⟨hp.orderly, ?_, ?_⟩
    · intro c
      have h := (hp.locality c).reindex (belowEquiv D e he c)
      exact transformsTo_congr rfl (by funext d; exact row D e he sem c d) rfl h
    · intro c d hs hg
      obtain ⟨z, hz, hle⟩ := hp.availability c d (Finset.image_subset_image hs) hg
      refine ⟨z, ?_, hle⟩
      apply Prod.ext
      · exact Finset.image_injective e.injective (congrArg Prod.fst hz)
      · exact congrArg (fun x : Finset κ × ℕ => x.2) hz
  · intro hp
    refine ⟨hp.orderly, ?_, ?_⟩
    · intro c
      exact (hp.locality c).reindex (belowEquiv D e he c).symm
    · intro c d hs hg
      obtain ⟨z, hz, hle⟩ := hp.availability c d
        ((Finset.image_subset_image_iff e.injective).mp hs) hg
      refine ⟨z, ?_, hle⟩
      exact Prod.ext (congrArg (Finset.image e) (congrArg Prod.fst hz))
        (congrArg (fun x : Finset ι × ℕ => x.2) hz)

end VaughtConjecture.Knight.PointImageSemantics

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.PointImageBountiful
section _Consolidated_011

/-! # Bountifulness under an injective change of point domain

Both lower domains retain the same occurrences and source values. The
original cap and arbitrary target-local ambient transport literally.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PointImageSemantics

open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundary

variable {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
variable {B : Finset ι} {C : Finset κ} (D : CellScheme B) (e : ι ↪ κ)
variable (he : B.image e = C) (sem : Semantics D)

local notation "K" => pointImage D e he

theorem respects_owner_iff (c : Cell D) (q : (K).below ((K).cell c) → ExtOrd) :
    RespectsSemanticsBelow (rows D e he sem) ((K).cell c) q ↔
      RespectsSemanticsBelow sem (D.cell c) (q ∘ belowEquiv D e he c) :=
  respects_iff_of_equiv (belowEquiv D e he c).symm (fun _ => rfl)
    (fun _ _ => Finset.image_subset_image_iff e.injective) (fun _ _ _ => rfl) q

theorem bountiful (hD : D.IsComplete) (hb : sem.IsBountiful) :
    (rows D e he sem).IsBountiful := by
  intro CI BJ hCI hBJ h hne p a γ hp ha hγ hag
  obtain ⟨c, hc⟩ := pointImage_complete D e he hD CI hCI
  obtain ⟨d, hd⟩ := pointImage_complete D e he hD BJ hBJ
  cases hc
  cases hd
  have h' := (below_iff D e he c d).mp h
  have hne' : D.cell c ≠ D.cell d := by
    intro heq
    exact hne (congrArg (fun z : Finset ι × ℕ => (z.1.image e, z.2)) heq)
  exact bountiful_of_equiv (sem' := rows D e he sem) (sem := sem) h h'
    (belowEquiv D e he d).symm (belowEquiv D e he c).symm (fun _ => rfl)
    (respects_owner_iff D e he sem d) (respects_owner_iff D e he sem c)
    (hb (D.cell c) (D.cell d) (D.cell_mem c) (D.cell_mem d) h' hne') rfl
    p a γ hp ha hγ hag

end VaughtConjecture.Knight.PointImageSemantics

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.SourceLayerCarrier
section _Consolidated_012

/-! # Appending a full-scope layer above an actual lower inventory

Unlike the first-grade carrier, inherited owners may already have full scope.
Strictly smaller grade, not proper scope, keeps every new controller out of
their lower domains. All inherited occurrences and their enumeration survive.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourceLayerCarrier

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ)
variable (hk : 0 < k) (hA : k ≤ A.card)

noncomputable def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card Q
  cell := Fin.addCases D.cell (fun _ => (A, k))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro q
      simp only [Fin.addCases_right]
      exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, hk, hA⟩

noncomputable def enumeration : (Cell D ⊕ Q) ≃ Cell (scheme D Q k hk hA) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin Q)).trans finSumFinEquiv

noncomputable def toCell (d : Cell D ⊕ Q) : Cell (scheme D Q k hk hA) :=
  enumeration D Q k hk hA d

noncomputable def toOcc (d : Cell (scheme D Q k hk hA)) : Cell D ⊕ Q :=
  (enumeration D Q k hk hA).symm d

@[simp] theorem toOcc_toCell (d : Cell D ⊕ Q) :
    toOcc D Q k hk hA (toCell D Q k hk hA d) = d :=
  (enumeration D Q k hk hA).symm_apply_apply d

@[simp] theorem toCell_toOcc (d : Cell (scheme D Q k hk hA)) :
    toCell D Q k hk hA (toOcc D Q k hk hA d) = d :=
  (enumeration D Q k hk hA).apply_symm_apply d

def index : Cell D ⊕ Q → Finset ι × ℕ
  | .inl d => D.cell d
  | .inr _ => (A, k)

theorem cell_toCell (d : Cell D ⊕ Q) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA d) = index D Q k d := by
  cases d with
  | inl d =>
    change Fin.addCases D.cell (fun _ => (A, k)) (Fin.castAdd (Fintype.card Q) d) = D.cell d
    exact Fin.addCases_left d
  | inr q =>
    change Fin.addCases D.cell (fun _ => (A, k))
      (Fin.natAdd D.card (Fintype.equivFin Q q)) = (A, k)
    exact Fin.addCases_right (Fintype.equivFin Q q)

theorem cell_eq (d : Cell (scheme D Q k hk hA)) :
    (scheme D Q k hk hA).cell d = index D Q k (toOcc D Q k hk hA d) := by
  rw [← cell_toCell, toCell_toOcc]

theorem old_order : StrictMono (fun d : Cell D => toCell D Q k hk hA (.inl d)) :=
  Fin.strictMono_castAdd _

variable (hgrade : ∀ d : Cell D, D.grade d < k)

omit [Fintype Q] in
include hgrade in
theorem below_old (x : Cell D ⊕ Q) (c : Cell D)
    (h : GradedLe (index D Q k x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (not_le_of_gt (hgrade c) h.2)

noncomputable def ownerEquiv (c : Cell D) : D.below (D.cell c) ≃
    (scheme D Q k hk hA).below ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell D Q k hk hA (.inl d.1), by
      simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q k hk hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index D Q k (toOcc D Q k hk hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old D Q k hgrade _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv D Q k hk hA hgrade c d).1 = toCell D Q k hk hA (.inl d.1) := rfl

include hgrade in
theorem old_not_full (d : Cell D) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d)) ≠ (A, k) := by
  rw [cell_toCell]
  exact fun he => (ne_of_lt (hgrade d)) (congrArg Prod.snd he)

theorem old_occurrence (d : Cell (scheme D Q k hk hA))
    (hd : (scheme D Q k hk hA).cell d ≠ (A, k)) :
    ∃ x : Cell D, d = toCell D Q k hk hA (.inl x) := by
  cases he : toOcc D Q k hk hA d with
  | inl x => exact ⟨x, by rw [← he, toCell_toOcc]⟩
  | inr q => exact False.elim (hd (by rw [cell_eq, he]; rfl))

noncomputable def controller (q : Q) :
    SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  ⟨toCell D Q k hk hA (.inr q), cell_toCell D Q k hk hA (.inr q)⟩

noncomputable def controllerEquiv : Q ≃ SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  Equiv.ofBijective (controller D Q k hk hA) ⟨by
    intro p q hpq
    exact Sum.inr.inj ((enumeration D Q k hk hA).injective (congrArg Subtype.val hpq)), by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc D Q k hk hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim ((ne_of_lt (hgrade d)) (congrArg Prod.snd hc))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

variable (sem : Semantics D)

noncomputable def oldTable : (Cell D ⊕ Q) → (Cell D ⊕ Q) → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

omit [Fintype Q] in
include hgrade in
theorem oldTable_visible (c d : Cell D ⊕ Q) (h : GradedLe (index D Q k d) (index D Q k c)) :
    SelfVis (index D Q k d).2 (oldTable D Q sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old D Q k hgrade d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme D Q k hk hA) where
  E c d := oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1)
  orderly c d := by
    have h : GradedLe (index D Q k (toOcc D Q k hk hA d.1))
        (index D Q k (toOcc D Q k hk hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible D Q k hgrade sem _ _ h
    change oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1) =
      extVisibilityReplace (oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1))
        ((scheme D Q k hk hA).cell d.1).2 ((scheme D Q k hk hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base D Q k hk hA hgrade sem).E (toCell D Q k hk hA (.inl c))
      (ownerEquiv D Q k hk hA hgrade c d) = sem.E c d := by
  change oldTable D Q sem (toOcc D Q k hk hA (toCell D Q k hk hA (.inl c)))
    (toOcc D Q k hk hA (ownerEquiv D Q k hk hA hgrade c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme D Q k hk hA).below
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base D Q k hk hA hgrade sem) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q k hk hA hgrade c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base D Q k hk hA hgrade sem)
    (ownerEquiv D Q k hk hA hgrade c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q k hk hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv D Q k hk hA hgrade c)
  · have he : (p ∘ ownerEquiv D Q k hk hA hgrade c) ∘
        (ownerEquiv D Q k hk hA hgrade c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d.1))).1 ⊆
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old D Q k hk hA hgrade sem b.1 d).symm

end VaughtConjecture.Knight.SourceLayerCarrier

end

end _Consolidated_012
