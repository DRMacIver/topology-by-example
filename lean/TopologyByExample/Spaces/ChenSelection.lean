/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenInsertion

/-!
# Selection of a sub-dcpo

The recursion follows Section 6 of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo*. Each request occurs cofinally often. All new points
omit the letters of an escape function on a tail, unless the stage is empty
and represented by a point at height zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

private theorem initial (a : Stage) : #(Iio a) < κ := by
  have he : Cardinal.ord #Stage = typeLT Stage := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a he

private theorem closed_initial (a : Stage) : #(Iic a) < κ := by
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt large_κ.le (initial a) (one_lt_aleph0.trans large_κ)

private def schedule : Stage ≃ Request × Stage := by
  have hk := large_κ.le
  have hr : #ℚ ≤ κ := mk_le_aleph0.trans hk
  have hw : #Word ≤ κ := mk_le_aleph0.trans hk
  refine Classical.choice (Cardinal.eq.mp ?_)
  simp only [Request, Key, mk_prod, mk_sum, lift_id, card_stage, mk_nat,
    Cardinal.mul_eq_self hk, Cardinal.add_eq_self hk,
    Cardinal.mul_eq_right hk hr (mk_ne_zero _), Cardinal.mul_eq_right hk hw (mk_ne_zero _),
    Cardinal.mul_eq_right hk hk aleph0_ne_zero]

private theorem later (t : Request) (b : Stage) :
    ∃ a, b < a ∧ (schedule a).1 = t := by
  by_contra! h
  have he (i : Stage) : schedule.symm (t, i) ≤ b := by
    by_contra! hlt
    exact h _ hlt (by simp)
  let f : Stage → Iic b := fun i ↦ ⟨_, he i⟩
  have hi : Function.Injective f := by
    intro i j hij
    exact (Prod.mk.inj (schedule.symm.injective (congrArg Subtype.val hij))).2
  exact (closed_initial b).not_ge (card_stage.ge.trans (mk_le_of_injective hi))

private abbrev History (a : Stage) := ∀ b : Stage, b < a → ℕ → Point

private def Earlier {a : Stage} (old : History a) (q : Point) :=
  ∀ b (h : b < a) m, 0 < (old b h m).h → ¬old b h m ≤ q

private theorem escape_old {a : Stage} (old : History a) :
    ∃ f, ∀ p, Omits f p → Earlier old p := by
  let M := fun i : Iio a × ℕ ↦ old i.1 i.1.property i.2
  let H := {i | 0 < (M i).h}
  have hc : #(H) < κ := by
    apply (mk_set_le H).trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact Cardinal.mul_lt_of_lt large_κ.le (initial a) large_κ
  let F := fun i : H ↦ (M i.val).A
  have hfit : ∀ A ∈ range F, ∀ j, (A j).card ≤ 2 ^ j := by
    rintro _ ⟨i, rfl⟩ j
    exact ((M i.val).fits i.property j).le.trans (cap_le (M i.val).low j)
  obtain ⟨f, hf⟩ := escape (mk_range_le.trans_lt hc) hfit
  refine ⟨f, fun p hp b h m hb hle ↦ ?_⟩
  let i : H := ⟨(⟨b,h⟩,m), hb⟩
  obtain ⟨j, hj, hmem⟩ := ((hf _ (mem_range_self i)).and_eventually hp).exists
  exact hj (hle.2 j hmem)

private structure Good (a : Stage) (old : History a) (s : ℕ → Point) : Prop where
  reverse : ∀ n, Earlier old (s n)
  shape : (∀ n, s n = s 0) ∨ ∃ b, ∃ h : b < a, ∃ m, Approaches s (old b h m)
  seed : ∀ (t : ℚ) w b, (schedule a).1 = .inl (t,w,b) → Legal t w b → Matches (s 0) t w b
  chain : ∀ c (h : c < a) m b, (schedule a).1 = .inr (c,m,b) →
    0 < (old c h m).h → Fits (old c h m).h (refMask b) → Tracks s (old c h m) b

private theorem good_exists (a : Stage) (old : History a) : ∃ s, Good a old s := by
  obtain ⟨f, hf⟩ := escape_old old
  have fallback : ∃ s : ℕ → Point, (∀ n, Earlier old (s n)) ∧ ∀ n, s n = s 0 := by
    refine ⟨fun _ ↦ floorPt (fun _ ↦ ∅), fun _ b h m hb hle ↦ ?_, fun _ ↦ rfl⟩
    exact hb.not_ge hle.1
  rcases he : (schedule a).1 with ⟨t,w,b⟩|⟨c,m,b⟩
  · by_cases h : Legal t w b
    · obtain ⟨p, hp, ho⟩ := seed_for f h
      refine ⟨fun _ ↦ p, fun _ ↦ hf p ho, Or.inl fun _ ↦ rfl, ?_, ?_⟩
      · simpa [he] using (fun _ : Legal t w b ↦ hp)
      · simp [he]
    · obtain ⟨s, hs, hs'⟩ := fallback
      exact ⟨s, hs, Or.inl hs', by simp [he, h], by simp [he]⟩
  · by_cases h : ∃ h : c < a, 0 < (old c h m).h ∧ Fits (old c h m).h (refMask b)
    · obtain ⟨h, hp, hb⟩ := h
      obtain ⟨s, ht, ho⟩ := chain_for f hp hb
      refine ⟨s, fun n ↦ hf _ (ho n), Or.inr ⟨c,h,m,ht.1⟩, by simp [he], ?_⟩
      rintro i hi j d hd _ _
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact ht
    · obtain ⟨s, hs, hs'⟩ := fallback
      refine ⟨s, hs, Or.inl hs', by simp [he], ?_⟩
      rintro i hi j d hd hp hb
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact (h ⟨hi,hp,hb⟩).elim


private def rows : Stage → ℕ → Point := wellFounded_lt.fix
  (fun a old ↦ (good_exists a old).choose)

private theorem good (a : Stage) : Good a (fun b _ ↦ rows b) (rows a) := by
  conv_rhs => rw [rows, WellFounded.fix_eq]
  exact (good_exists _ _).choose_spec

/-- The stage constraints used in the order and topology arguments. -/
structure Selected (P : Stage → ℕ → Point) : Prop where
  /-- An earlier positive point is never below a later point. -/
  rank : ∀ a b n m, 0 < (P a n).h → P a n ≤ P b m → b ≤ a
  /-- Each stage is constant or converges to an earlier point. -/
  shape : ∀ a, (∀ n, P a n = P a 0) ∨ ∃ b m, Approaches (P a) (P b m)
  /-- Every legal prefix request occurs. -/
  seed : ∀ (t : ℚ) w b, Legal t w b → ∃ a, Matches (P a 0) t w b
  /-- Every positive point can be reached along chains accommodating any fitting reference. -/
  chain : ∀ c m b, 0 < (P c m).h → Fits (P c m).h (refMask b) →
    ∃ a, Tracks (P a) (P c m) b

/-- The stage recursion realizes the selection requirements. -/
theorem selection : ∃ P, Selected P := by
  refine ⟨rows, ?_, ?_, ?_, ?_⟩
  · exact fun a b n m ha hle ↦ le_of_not_gt fun h ↦ (good b).reverse m a h n ha hle
  · intro a
    rcases (good a).shape with h|⟨b, _, m, he⟩
    · exact Or.inl h
    · exact Or.inr ⟨b,m,he⟩
  · intro t w b h
    have hne : Nonempty Stage := Cardinal.mk_ne_zero_iff.mp
      (card_stage.symm ▸ (aleph0_pos.trans large_κ).ne')
    obtain ⟨a, _, ha⟩ := later (.inl (t,w,b)) (Classical.choice hne)
    exact ⟨a, (good a).seed t w b ha h⟩
  · intro c m b hp hb
    obtain ⟨a, h, ha⟩ := later (.inr (c,m,b)) c
    exact ⟨a, (good a).chain c h m b ha hp hb⟩

end TopologyByExample.Chen
