/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Mycielski
public import TopologyByExample.Spaces.BiconnectedGroups.Parabola
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Sparse families for plane parabolas

Subtracting a fixed quadratic from the vertical coordinate turns all graphs with
that leading coefficient into lines. Avoid collinear triples for countably many
such changes of coordinates. If a ternary relation has interior, there is an open
set whose image already lies on one line after the change of coordinates. Each
forbidden parabola then meets that image in a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.BiconnectedGroups

namespace Sparse

private def height (q : ℚ) (x : ℝ × ℝ) : ℝ := x.2 - (q : ℝ) * x.1 ^ 2

private def line (q : ℚ) (a b c : ℝ) : Set (ℝ × ℝ) :=
  {x | a * height q x + b * x.1 + c = 0}

/-- No line after the quadratic change of coordinates contains an open rectangle. -/
private theorem line_empty_interior (q : ℚ) (a b c : ℝ) (hab : a ≠ 0 ∨ b ≠ 0) :
    interior (line q a b c) = ∅ := by
  apply eq_empty_of_forall_notMem
  rintro ⟨x, y⟩ h
  obtain ⟨U, V, hu, hv, hx, hy, hsub⟩ := isOpen_prod_iff.mp isOpen_interior x y h
  have he (r s : ℝ) (hr : r ∈ U) (hs : s ∈ V) :
      a * (s - (q : ℝ) * r ^ 2) + b * r + c = 0 :=
    interior_subset (hsub (show (r, s) ∈ U ×ˢ V from ⟨hr, hs⟩))
  obtain ⟨t, ht, hty⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := ℝ)))
    y trivial _ (hv.mem_nhds hy)
  have ha : a = 0 := (mul_eq_zero.mp (show a * (t - y) = 0 by
    linarith only [he x y hx hy, he x t hx ht.1])).resolve_right (sub_ne_zero.mpr hty)
  obtain ⟨r, hr, hrx⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := ℝ)))
    x trivial _ (hu.mem_nhds hx)
  subst a
  exact (mul_ne_zero (hab.resolve_left (not_not.mpr rfl)) (sub_ne_zero.mpr hrx))
    (by linarith only [he r y hr.1 hy, he x y hx hy])

private theorem line_finite (q : ℚ) (a b c : ℝ) (hab : a ≠ 0 ∨ b ≠ 0)
    (p : ℚ) (hp : p ≠ 0) (h : ℝ × ℝ) {w : ℝ × ℝ} (hw : w ∈ line q a b c)
    (hw' : parabola (p • w + h) ≠ 0) :
    {x ∈ line q a b c | parabola (p • x + h) = 0}.Finite := by
  let A := a * ((p : ℝ) - q)
  let B := 2 * a * h.1 + b
  let C := a * ((h.1 ^ 2 + 1 - h.2) / (p : ℝ)) + c
  have hid (x : ℝ × ℝ) (hx : x ∈ line q a b c) :
      A * x.1 ^ 2 + B * x.1 + C =
        a * ((p : ℝ) * x.1 ^ 2 + 2 * h.1 * x.1 + (h.1 ^ 2 + 1 - h.2) / (p : ℝ) - x.2) := by
    change a * (x.2 - (q : ℝ) * x.1 ^ 2) + b * x.1 + c = 0 at hx
    dsimp [A, B, C]
    linarith only [hx]
  have hABC : A ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0 := by
    by_contra! hz
    obtain ⟨hA, hB, hC⟩ := hz
    have ha : a ≠ 0 := by
      intro ha
      exact (hab.resolve_left (not_not.mpr ha)) (by simpa [B, ha] using hB)
    have he := hid w hw
    rw [hA, hB, hC, zero_mul, zero_mul, add_zero, add_zero] at he
    exact hw' ((parabola_eq_zero_iff_graph p hp h w).mpr
      (sub_eq_zero.mp ((mul_eq_zero.mp he.symm).resolve_left ha)).symm)
  refine Set.Finite.of_injOn (f := Prod.fst) ?_ ?_ (finite_quadratic A B C hABC)
  · rintro x ⟨hx, hx'⟩
    change A * x.1 ^ 2 + B * x.1 + C = 0
    rw [hid x hx, (parabola_eq_zero_iff_graph p hp h x).mp hx', sub_self, mul_zero]
  rintro x ⟨_, hx⟩ y ⟨_, hy⟩ he
  refine Prod.ext he ?_
  rw [(parabola_eq_zero_iff_graph p hp h x).mp hx, (parabola_eq_zero_iff_graph p hp h y).mp hy,
    he]

variable {M : Type} [TopologicalSpace M] {v : M → ℝ × ℝ}

private def collisions (v : M → ℝ × ℝ) : Set (Bool → M) :=
  {t | v (t false) = v (t true)}

private def triples (v : M → ℝ × ℝ) (q : ℚ) : Set (Fin 3 → M) :=
  {t | ((v (t 1)).1 - (v (t 0)).1) * (height q (v (t 2)) - height q (v (t 0))) =
    (height q (v (t 1)) - height q (v (t 0))) * ((v (t 2)).1 - (v (t 0)).1)}

private theorem collisions_closed (hc : Continuous v) : IsClosed (collisions v) :=
  isClosed_eq (hc.comp (continuous_apply false)) (hc.comp (continuous_apply true))

private theorem triples_closed (hc : Continuous v) (q : ℚ) : IsClosed (triples v q) := by
  unfold triples height
  apply isClosed_eq <;> fun_prop

private theorem collisions_thin (hc : Continuous v)
    (hne : ∀ U : Set M, IsOpen U → U.Nonempty → (v '' U).Nontrivial) :
    IsNowhereDense (collisions v) := by
  rw [(collisions_closed hc).isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun t ht ↦ ?_
  obtain ⟨U, hU, hsub⟩ := isOpen_pi_iff'.mp isOpen_interior t ht
  obtain ⟨_, ⟨x, hx, rfl⟩, hne'⟩ := (hne _ (hU false).1 ⟨_, (hU false).2⟩).exists_ne (v (t true))
  have hm : (fun b : Bool ↦ if b then t true else x) ∈ univ.pi U := by
    rintro (_ | _) _
    · exact hx
    · exact (hU true).2
  exact hne' (interior_subset (hsub hm))

private theorem triples_line (hc : Continuous v)
    (hne : ∀ U : Set M, IsOpen U → U.Nonempty → (v '' U).Nontrivial) {q : ℚ}
    (h : ¬ IsNowhereDense (triples v q)) :
    ∃ (U : Set M) (a b c : ℝ), IsOpen U ∧ U.Nonempty ∧ (a ≠ 0 ∨ b ≠ 0) ∧
      v '' U ⊆ line q a b c := by
  rw [(triples_closed hc q).isNowhereDense_iff] at h
  obtain ⟨t, ht⟩ := ne_empty_iff_nonempty.mp h
  obtain ⟨U, hU, hsub⟩ := isOpen_pi_iff'.mp isOpen_interior t ht
  obtain ⟨_, ⟨x, hx, rfl⟩, hne'⟩ := (hne _ (hU 1).1 ⟨_, (hU 1).2⟩).exists_ne (v (t 0))
  let a := (v x).1 - (v (t 0)).1
  let b := height q (v (t 0)) - height q (v x)
  refine ⟨U 2, a, b, -(a * height q (v (t 0)) + b * (v (t 0)).1),
    (hU 2).1, ⟨_, (hU 2).2⟩, ?_, ?_⟩
  · by_contra! hz
    have he := sub_eq_zero.mp hz.1
    have he' := sub_eq_zero.mp hz.2
    unfold height at he'
    rw [he] at he'
    exact hne' (Prod.ext he (sub_left_inj.mp he').symm)
  rintro _ ⟨y, hy, rfl⟩
  have hm : ![t 0, x, y] ∈ univ.pi U := by
    intro i _
    fin_cases i
    · exact (hU 0).2
    · exact hx
    · exact hy
  have he : a * (height q (v y) - height q (v (t 0))) =
      (height q (v x) - height q (v (t 0))) * ((v y).1 - (v (t 0)).1) :=
    interior_subset (hsub hm)
  change a * height q (v y) + b * (v y).1 + -(a * height q (v (t 0)) + b * (v (t 0)).1) = 0
  dsimp [b]
  linarith only [he]

private theorem finite_of_avoids_triples {S : Type} (w : S → ℝ × ℝ)
    (q : ℚ) (hq : q ≠ 0) (h : ℝ × ℝ)
    (ht : ∀ t : Fin 3 → S, Injective t → t ∉ triples w q) :
    {s | parabola (q • w s + h) = 0}.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  let t (i : Fin 3) : S := (e i.val).val
  have he : Injective t := Subtype.val_injective.comp (e.injective.comp Fin.val_injective)
  have hgraph (i : Fin 3) :
      height q (w (t i)) = 2 * h.1 * (w (t i)).1 + (h.1 ^ 2 + 1 - h.2) / (q : ℝ) := by
    have hz : parabola (q • w (t i) + h) = 0 := (e i.val).property
    rw [height, (parabola_eq_zero_iff_graph q hq h _).mp hz]
    ring
  apply ht t he
  simp only [triples, mem_ofPred_eq, hgraph]
  ring

variable {J : Type} [Countable J] [IsCompletelyMetrizableSpace M] [PerfectSpace M]

private theorem avoid_thin (u : J → M → ℝ × ℝ) (hc : ∀ j, Continuous (u j))
    (hne : ∀ j, ∀ U : Set M, IsOpen U → U.Nonempty → (u j '' U).Nontrivial)
    {U : Set M} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ f : (ℕ → Bool) → M, range f ⊆ U ∧ Injective f ∧ (∀ j, Injective (u j ∘ f)) ∧
      ∀ j q, IsNowhereDense (triples (u j) q) → ∀ t : Fin 3 → ℕ → Bool,
        Injective t → t ∉ triples (u j ∘ f) q := by
  let T := {p : J × ℚ // IsNowhereDense (triples (u p.1) p.2)}
  let A : J ⊕ T → Type := Sum.elim (fun _ ↦ Bool) (fun _ ↦ Fin 3)
  have hA : ∀ i, Finite (A i) := by
    rintro (j | p)
    · exact inferInstanceAs (Finite Bool)
    · exact inferInstanceAs (Finite (Fin 3))
  let R : ∀ i, Set (A i → M) := fun
    | .inl j => collisions (u j)
    | .inr p => triples (u p.val.1) p.val.2
  have hclosed : ∀ i, IsClosed (R i) := by
    rintro (j | p)
    · exact collisions_closed (hc j)
    · exact triples_closed (hc _) _
  have hthin : ∀ i, IsNowhereDense (R i) := by
    rintro (j | p)
    · exact collisions_thin (hc j) (hne j)
    · exact p.property
  obtain ⟨f, hf, hfi, hgood⟩ := mycielski_in (A := A) ho hu R hclosed hthin
  refine ⟨f, hf, hfi, ?_, ?_⟩
  · intro j x y hxy
    by_contra h
    let t (b : Bool) := if b then y else x
    have ht : Injective t := by
      rintro (_ | _) (_ | _) <;> simp [t, h, Ne.symm h]
    exact hgood (.inl j) t ht hxy
  intro j q hq t ht
  exact hgood (.inr ⟨(j, q), hq⟩) t ht

end Sparse

open Sparse

/-- Choose a continuum-sized family on which each forbidden affine parabola in each
coordinate can meet only finitely many members. Only the distinguished coordinate `i`
may have open sets whose images have empty interior. -/
theorem exists_sparse_family {M J : Type} [TopologicalSpace M] [IsCompletelyMetrizableSpace M]
    [PerfectSpace M] [Nonempty M] [Countable J] (i : J) (u : J → M → ℝ × ℝ)
    (D : J → Set (ℚ × (ℝ × ℝ))) (hc : ∀ j, Continuous (u j))
    (hne : ∀ j, ∀ U : Set M, IsOpen U → U.Nonempty → (u j '' U).Nontrivial)
    (hint : ∀ j, j ≠ i → ∀ U : Set M, IsOpen U → U.Nonempty → (interior (u j '' U)).Nonempty)
    (hq : ∀ j, ∀ d ∈ D j, d.1 ≠ 0)
    (havoid : ∀ j, ∀ d ∈ D j, ∀ U : Set M, IsOpen U → U.Nonempty →
      ∃ x ∈ U, parabola (d.1 • u j x + d.2) ≠ 0) :
    ∃ f : (ℕ → Bool) → M, Injective f ∧
      ∀ j, ∀ d ∈ D j, {s | parabola (d.1 • u j (f s) + d.2) = 0}.Finite := by
  have thin (j : J) (hji : j ≠ i) (q : ℚ) : IsNowhereDense (triples (u j) q) := by
    by_contra h
    obtain ⟨U, a, b, c, ho, hu, hab, hs⟩ := triples_line (hc j) (hne j) h
    have hn := (hint j hji U ho hu).mono (interior_mono hs)
    rw [line_empty_interior q a b c hab] at hn
    exact not_nonempty_empty hn
  have aux : ∃ U : Set M, IsOpen U ∧ U.Nonempty ∧
      ((∀ q, IsNowhereDense (triples (u i) q)) ∨
      ∃ (q : ℚ) (a b c : ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ u i '' U ⊆ line q a b c) := by
    by_cases h : ∀ q, IsNowhereDense (triples (u i) q)
    · exact ⟨univ, isOpen_univ, univ_nonempty, Or.inl h⟩
    obtain ⟨q, hq'⟩ := not_forall.mp h
    obtain ⟨U, a, b, c, ho, hu, hab, hs⟩ := triples_line (hc i) (hne i) hq'
    exact ⟨U, ho, hu, Or.inr ⟨q, a, b, c, hab, hs⟩⟩
  obtain ⟨U, ho, hu, hcase⟩ := aux
  obtain ⟨f, hf, hfi, hinj, ht⟩ := avoid_thin u hc hne ho hu
  refine ⟨f, hfi, fun j d hd ↦ ?_⟩
  by_cases h : IsNowhereDense (triples (u j) d.1)
  · exact finite_of_avoids_triples (u j ∘ f) d.1 (hq j d hd) d.2 (ht j d.1 h)
  have he : j = i := by_contra fun hji ↦ h (thin j hji d.1)
  subst j
  rcases hcase with hthin | ⟨q, a, b, c, hab, hs⟩
  · exact (h (hthin d.1)).elim
  obtain ⟨x, hx, hbad⟩ := havoid i d hd U ho hu
  have hfin := line_finite q a b c hab d.1 (hq i d hd) d.2 (hs ⟨x, hx, rfl⟩) hbad
  refine Set.Finite.of_injOn (f := u i ∘ f) ?_ (hinj i).injOn hfin
  exact fun s h ↦ ⟨hs ⟨_, hf (mem_range_self s), rfl⟩, h⟩

end TopologyByExample.BiconnectedGroups
