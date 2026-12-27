/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.DiskBundle

/-!
# A closed tube about a continuous family of linear frames

Translation by a disk in the complementary kernel embeds a tube around
the frame. At infinity all translations have the same value, which also
lies in the exterior of the open tube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame

variable {χ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

/-- The complementary projection. -/
def normal (t : X × Vec n) : Vec n := t.2 - F.i t.1 (F.p t.1 t.2)

theorem continuous_normal : Continuous F.normal :=
  continuous_snd.sub (F.cont_i.comp (continuous_fst.prodMk F.cont_p))

theorem normal_act (g : G) (x : X) (v : Vec n) :
    F.normal (X.act g x, (χ g : ℂ) • v) = (χ g : ℂ) • F.normal (x,v) := by
  simp only [normal, F.equiv_p, F.equiv_i, smul_sub]

theorem normal_kernel (x : X) (v : Vec n) : F.p x (F.normal (x,v)) = 0 := by
  simp only [normal, map_sub, F.split, sub_self]

/-- Translate a frame vector by the indicated member of the disk bundle. -/
def translate (t : F.D × Vec j) : Vec n := t.1.val.2 + F.i t.1.val.1 t.2

theorem continuous_translate : Continuous F.translate :=
  (continuous_subtypeVal.comp continuous_fst).snd.add
    (F.cont_i.comp ((F.projection.cont.comp continuous_fst).prodMk continuous_snd))

theorem project_translate (d : F.D) (w : Vec j) : F.p d.val.1 (F.translate (d,w)) = w := by
  simp only [translate, map_add, d.property.1, F.split, zero_add]

theorem normal_translate (d : F.D) (w : Vec j) :
    F.normal (d.val.1, F.translate (d,w)) = d.val.2 := by
  unfold normal
  dsimp only
  rw [F.project_translate]
  exact add_sub_cancel_right _ _

/-- Compactified tube map. -/
def tube : Base.Map (susp F.D 1 j) (susp X χ n) where
  toFun t := (F.projection t.1, compactify F.translate t)
  cont := by
    let : CompactSpace F.D := F.D.compact
    exact (F.projection.cont.comp continuous_fst).prodMk
      (compactify_split F.continuous_translate
        (F.cont_p.comp (F.projection.cont.prodMap continuous_id)) F.project_translate)
  equiv := by
    rintro g ⟨d,w⟩
    refine Prod.ext rfl ?_
    induction (show OnePoint (Vec j) from w) using OnePoint.rec with
    | infty => rfl
    | coe w =>
      apply congrArg OnePoint.some
      change (χ g : ℂ) • d.val.2 + F.i (X.act g d.val.1) (((1 : Circle) : ℂ) • w) =
        (χ g : ℂ) • (d.val.2 + F.i d.val.1 w)
      rw [Circle.coe_one, one_smul, F.equiv_i, smul_add]

/-- Closed exterior of the open tube, including the section at infinity. -/
abbrev exterior : Base.Piece (susp X χ n) where
  s := (Prod.map id OnePoint.some '' {t : X × Vec n | ‖F.normal t‖ < 1})ᶜ
  closed := ((IsOpenMap.id.prodMap OnePoint.isOpenMap_coe) _
    (isOpen_lt F.continuous_normal.norm continuous_const)).isClosed_compl
  stable := by
    rintro g ⟨x,v⟩ hv
    change OnePoint (Vec n) at v
    induction v using OnePoint.rec with
    | infty =>
      rintro ⟨⟨y,u⟩, -, h⟩
      exact OnePoint.coe_ne_infty u (congrArg Prod.snd h)
    | coe v =>
      rintro ⟨⟨y,u⟩, hu, h⟩
      obtain rfl : y = X.act g x := congrArg Prod.fst h
      obtain rfl : u = (χ g : ℂ) • v := OnePoint.coe_injective (congrArg Prod.snd h)
      exact hv ⟨(x,v), by simpa [normal_act, norm_smul] using
        (show ‖F.normal (X.act g x, (χ g : ℂ) • v)‖ < 1 from hu), rfl⟩

theorem infty_exterior (x : X) : (x, ∞) ∈ F.exterior.s := by
  rintro ⟨⟨y,u⟩, -, h⟩
  exact OnePoint.coe_ne_infty u (congrArg Prod.snd h)

theorem exterior_large (x : X) (v : Vec n) (h : (x, OnePoint.some v) ∈ F.exterior.s) :
    1 ≤ ‖F.normal (x,v)‖ := le_of_not_gt fun hv ↦ h ⟨(x,v), hv, rfl⟩

theorem tube_cover : Cover F.tube F.exterior.incl := by
  intro y
  by_cases h : y ∈ F.exterior.s
  · exact .inr ⟨⟨y,h⟩,rfl⟩
  change y ∉ (Prod.map id OnePoint.some '' {t : X × Vec n | ‖F.normal t‖ < 1})ᶜ at h
  obtain ⟨⟨x,v⟩, hv, rfl⟩ := notMem_compl_iff.mp h
  let d : F.D := ⟨(x,F.normal (x,v)), F.normal_kernel x v,
    (show ‖F.normal (x,v)‖ < 1 from hv).le⟩
  refine .inl ⟨(d, OnePoint.some (F.p x v)), Prod.ext rfl ?_⟩
  exact congrArg OnePoint.some (sub_add_cancel _ _)

theorem tube_fibres (u v : susp F.D 1 j) (h : F.tube u = F.tube v) :
    u = v ∨ ∃ y, F.tube u = F.exterior.incl y := by
  rcases u with ⟨d,w⟩
  rcases v with ⟨e,t⟩
  have hx : d.val.1 = e.val.1 := congrArg (fun p : susp X χ n ↦ p.1) h
  change OnePoint (Vec j) at w
  induction w using OnePoint.rec with
  | infty => exact .inr ⟨⟨_,F.infty_exterior d.val.1⟩, rfl⟩
  | coe w =>
    change OnePoint (Vec j) at t
    induction t using OnePoint.rec with
    | infty => exact (OnePoint.coe_ne_infty (F.translate (d,w)) (congrArg Prod.snd h)).elim
    | coe t =>
      have he : F.translate (d,w) = F.translate (e,t) :=
        OnePoint.coe_injective (congrArg Prod.snd h)
      have hw : w = t := by
        rw [← F.project_translate d w, hx, he, F.project_translate]
      have hd : d.val.2 = e.val.2 := by
        rw [← F.normal_translate d w, hx, he, F.normal_translate]
      exact .inl (Prod.ext (Subtype.ext (Prod.ext hx hd)) (congrArg OnePoint.some hw))

/-- The preimage of the exterior is covered by the two boundary faces. -/
abbrev rim : Base.Piece (susp F.D 1 j) :=
  Base.Piece.union (infinity F.D 1 (Vec j)) (F.spherePiece.incl.across (cap 1 (Vec j)))

theorem tube_rim (p : susp F.D 1 j) (y : F.exterior.space)
    (h : F.tube p = F.exterior.incl y) : ∃ a, F.rim.incl a = p := by
  have hy : F.tube p ∈ F.exterior.s := h.symm ▸ y.property
  refine ⟨⟨p,?_⟩,rfl⟩
  rcases p with ⟨d,w⟩
  change OnePoint (Vec j) at w
  induction w using OnePoint.rec with
  | infty => exact .inl ⟨d,rfl⟩
  | coe w =>
    have hs := F.exterior_large d.val.1 (F.translate (d,w)) hy
    rw [F.normal_translate] at hs
    exact .inr ⟨(⟨d, le_antisymm d.property.2 hs⟩, OnePoint.some w), rfl⟩

theorem tube_zero :
    F.tube.comp (F.sectionZero.across (cap 1 (Vec j))) = F.incl (mul_one χ).symm := by
  apply Base.Map.ext
  rintro ⟨x,w⟩
  refine Prod.ext rfl ?_
  change OnePoint (Vec j) at w
  induction w using OnePoint.rec with
  | infty => rfl
  | coe w => exact congrArg OnePoint.some (zero_add (F.i x w))

end Frame

end TopologyByExample.MaltsevCompact.K
