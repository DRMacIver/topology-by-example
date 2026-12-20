/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeExistence
public import TopologyByExample.Spaces.EscapeRecursion
public import TopologyByExample.Spaces.EscapeTopology

/-!
# From the transfinite construction to the auxiliary space

Once a sequence of choices is recorded, it remains valid through every
later stage. At a limit each finite family of constraints is already
present at an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.Escaping

open OrdinalCombinatorics

variable {R : I → Row} {o : Oracle}

private theorem widened {a : I} {B : Set I} (hs : B ⊆ Iio a)
    (h : Free (fun i ↦ (R i).D i) (fun i ↦ (R i).E) a B) :
    Wide (fun i : Iio a ↦ R i) B := by
  classical
  intro F
  obtain ⟨x, hx, hf⟩ := h (F.image Subtype.val) (by
    intro j hj
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
    exact i.property)
  exact ⟨⟨x, hs hx⟩, hx, fun i hi ↦ hf i (Finset.mem_image.mpr ⟨i, hi, rfl⟩)⟩

private theorem later {a b : I} {S : ℕ → Set I} (hab : a < b)
    (hc : Confined (fun i : Iio a ↦ R i) S) :
    Confined (fun i : Iio b ↦ R i) S := by
  classical
  let f (i : Iio a) : Iio b := ⟨i, i.property.trans hab⟩
  intro m
  obtain ⟨F, hf⟩ := hc m
  refine ⟨F.image f, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hf hx)
  exact mem_iUnion₂.mpr ⟨f i, Finset.mem_image_of_mem f hi, hxi⟩

private theorem persist (h : ∀ b, Step (a := b) (fun i ↦ R i) (o.g b) (R b))
    {a : I} (hc : Confined (fun i : Iio a ↦ R i) (R a).S)
    (hs : Safe (fun i : Iio a ↦ R i) (R a).S)
    (hd : ∀ m, Disjoint ((R a).S m) ((R a).G a)) (F : Finset I) (n : ℕ) :
    ∃ m ≥ n, ∀ i ∈ F, Disjoint ((R a).S m) ((R i).G i) := by
  classical
  let P (b : I) := ∀ (F : Finset I), (∀ i ∈ F, i ≤ b) → ∀ n : ℕ,
    ∃ m ≥ n, ∀ i ∈ F, Disjoint ((R a).S m) ((R i).G i)
  have all (b) : P b := by
    apply wellFounded_lt.induction (C := P) b
    intro j ih G hG k
    rcases le_or_gt j a with hja | haj
    · obtain ⟨m, hm, hu⟩ := hs (G.subtype (· < a)) k
      refine ⟨m, hm, fun i hi ↦ ?_⟩
      rcases ((hG i hi).trans hja).eq_or_lt with rfl | hia
      · exact hd m
      exact hu ⟨i, hia⟩ (Finset.mem_subtype.mpr hi)
    have safe : Safe (fun i : Iio j ↦ R i) (R a).S := by
      intro L r
      rcases L.eq_empty_or_nonempty with rfl | hn
      · exact ⟨r, le_rfl, by simp⟩
      obtain ⟨m, hm, hL⟩ := ih (L.max' hn) (L.max' hn).property (L.image Subtype.val) (by
        intro x hx
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
        exact Finset.le_max' L i hi) r
      exact ⟨m, hm, fun i hi ↦ hL _ (Finset.mem_image_of_mem _ hi)⟩
    obtain ⟨m, hm, hU, hj⟩ := (h j).keep ⟨a, haj⟩ (later haj hc) safe (G.subtype (· < j)) k
    refine ⟨m, hm, fun i hi ↦ ?_⟩
    rcases (hG i hi).eq_or_lt with rfl | hij
    · exact hj
    exact hU ⟨i, hij⟩ (Finset.mem_subtype.mpr hi)
  rcases F.eq_empty_or_nonempty with rfl | hn
  · exact ⟨n, le_rfl, by simp⟩
  exact all (F.max' hn) F (fun i hi ↦ Finset.le_max' F i hi) n

private theorem layout_aux (h : ∀ a, Step (a := a) (fun i ↦ R i) (o.g a) (R a))
    (b : LocalData) (hD : b.D = fun i ↦ (R i).D i) (hE : b.E = fun i ↦ (R i).E)
    (hd : b.d = fun i ↦ (R i).d)
    (hn : ∀ (i : I) (s : Set I), (∀ n, ((R i).N i n ∩ s).Nonempty) → i ∈ @closure I b.t s) :
    Nonempty (Layout o) := by
  classical
  refine ⟨⟨b, ?_, ?_, ?_, ?_, ?_⟩⟩
  · rw [hD, hE]
    exact fun i ↦ (h i).below
  · rw [hD, hE]
    exact fun a B hg hs hf ↦ (h a).escape _ hg (widened hs hf)
  · rw [hD, hE]
    exact fun a B hg hs hf ↦ hn a B ((h a).hit _ hg (widened hs hf))
  · rw [hD, hE, hd]
    intro a t B hg hs hf
    obtain ⟨he, hm⟩ := (h a).height t B hg (fun n ↦ widened (hs n) (hf n))
    exact ⟨he, fun n ↦ hn _ _ (hm n)⟩
  rw [hD, hE]
  intro a U hg hu
  have fit (m : ℕ) (F : Finset (Iio a)) : ∃ C ∈ U m,
      (∃ P : Finset (Iio a), C ⊆ ⋃ i ∈ P, (R i).G i) ∧
      ∀ i ∈ F, Disjoint C ((R i).G i) := by
    obtain ⟨C, hc, ⟨P, hp, hf⟩, hdis⟩ := hu m (F.image Subtype.val) (by
      intro j hj
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
      exact i.property)
    refine ⟨C, hc, ⟨P.subtype (· < a), fun x hx ↦ ?_⟩,
      fun i hi ↦ hdis _ (Finset.mem_image_of_mem _ hi)⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hf hx)
    exact mem_iUnion₂.mpr ⟨⟨j, hp j hj⟩, Finset.mem_subtype.mpr hj, Or.inl hxj⟩
  obtain ⟨hs, hc, hsafe, hd⟩ := (h a).pick U hg fit
  exact ⟨(R a).S, hs, persist h hc hsafe hd⟩

/-- A row satisfying the local requirements at each stage yields a global layout. -/
theorem layout_of_steps (h : ∀ a, Step (a := a) (fun i ↦ R i) (o.g a) (R a)) :
    Nonempty (Layout o) := by
  obtain ⟨b, hD, hE, hd, hn⟩ := regular_data (R := R) (fun a ↦ (h a).toShape)
  exact layout_aux h b hD hE hd hn

/-- Diamond yields the auxiliary space and the simultaneous selection property. -/
theorem Base.exists_base (h : Diamond) : Nonempty Base := by
  obtain ⟨o⟩ := exists_oracle h
  obtain ⟨R, hr⟩ := exists_rows o
  obtain ⟨l⟩ := layout_of_steps hr
  exact l.toBase

end TopologyByExample.Escaping
