/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Luzin
public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Angles

/-!
# Making a predicted scalar function continuous

A continuous function is ordinary outside a countable set of labels. When a
predicted family of tests fails to cover on some completion of the old labels,
shrink the new fibres to single points and commit only a bounded initial segment
to preserve this failure. A fresh full fibre is left at the end of this segment.
The function is constant on every fibre that was new at the time of prediction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

open OrdinalCombinatorics

variable {L : Labels} {p : Plan} {g : Coord → ℝ}

/-- Only labels of the sequence may be exceptional. -/
@[expose] public def Supported (L : Labels) (p : Plan) : Prop :=
  ∀ t ∉ range L.r, p t = none

private theorem plain_tail (hs : Supported L p) (hv : Valid p g) :
    ∃ i : I, ∀ j, i ≤ j → Allows none (L.r j) g := by
  let U (n : ℕ) := {t : Z | ∃ W ∈ 𝓝 t, ∀ x ∈ W, ∀ y ∈ W, ∀ a b,
    dist (g (x, a)) (g (y, b)) < 1 / ((n : ℝ) + 1)}
  have ho (n) : IsOpen (U n) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro t ⟨W, hw, h⟩
    exact mem_of_superset (eventually_eventually_nhds.mpr hw) fun z hz ↦ ⟨W, hz, h⟩
  have hd (n) : Dense (U n) := by
    refine L.dense.mono fun t ht ↦ ?_
    have ht' : Allows none t g := hs _ ht ▸ hv t
    let e := 1 / ((n : ℝ) + 1)
    have he : 0 < e / 2 := by unfold e; positivity
    obtain ⟨W, hw, hu⟩ := ht'.plain 0 (Metric.ball_mem_nhds _ he)
    refine ⟨W, hw, fun x hx y hy a b ↦ ?_⟩
    exact (dist_triangle_right _ _ (g (t, 0))).trans_lt
      ((add_lt_add (Metric.mem_ball.mp (hu x hx a))
        (Metric.mem_ball.mp (hu y hy b))).trans_eq (add_halves e))
  have hn (n : ℕ) : ∃ i : I, ∀ j, i ≤ j → L.r j ∈ U n := by
    let e : (Fin 1 → Z) ≃ₜ Z := Homeomorph.funUnique (Fin 1) Z
    obtain ⟨i, hi⟩ := L.tail 1 (e ⁻¹' U n) ((ho n).preimage e.continuous)
      ((hd n).preimage e.isOpenMap)
    exact ⟨i, fun j hj ↦ hi (fun _ ↦ j) (injective_of_subsingleton _) (fun _ ↦ hj)⟩
  choose b hb using hn
  obtain ⟨i, hi⟩ := exists_bound_of_countable (countable_range b)
  refine ⟨i, fun j hj d A ha ↦ ?_⟩
  obtain ⟨e, he, hs⟩ := Metric.mem_nhds_iff.mp ha
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  obtain ⟨W, hw, hu⟩ := hb n j (le_trans (le_of_lt (hi (mem_range_self n))) hj)
  exact ⟨W, hw, univ, univ_mem, fun x hx _ ↦ hs (Metric.mem_ball.mpr
    ((hu _ hx _ (mem_of_mem_nhds hw) _ _).trans hn))⟩

/-- Members of a fixed countable topological basis. -/
public abbrev Basis (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] :=
  ↥(countableBasis Y)

public instance (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] :
    Countable (Basis Y) := (countable_countableBasis _).to_subtype

/-- A basic open target for a single scalar evaluation. -/
public abbrev Box := Basis ℝ
/-- Finitely many evaluation constraints with basic open targets. -/
public abbrev Test := Finset (Coord × Box)

/-- The scalar function satisfies all constraints of the test. -/
@[expose] public def Hits (T : Test) (g : Coord → ℝ) :=
  ∀ a ∈ T, g a.1 ∈ a.2.val

/-- A test involving only ordinary or previously assigned labels. -/
@[expose] public def Early (L : Labels) (i : I) (T : Test) :=
  ∀ a ∈ T, ∀ k, L.r k = a.1.1 → k < i

private def Avoids (L : Labels) (i : I) (A : Set Test) (g : Coord → ℝ) :=
  ∀ T ∈ A, Early L i T → ¬ Hits T g

/-- When tests fail to cover, they already fail on a function constant on
all new fibres. -/
@[expose] public def Ready (L : Labels) (i : I) (A : Set Test) (p : Plan) :=
  (∃ g, Valid p g ∧ ∀ T ∈ A, Early L i T → ¬ Hits T g) →
    ∃ g, Valid p g ∧ (∀ T ∈ A, Early L i T → ¬ Hits T g) ∧
      ∀ j, i ≤ j → ∀ a b : C, g (L.r j, a) = g (L.r j, b)

private theorem commit (L : Labels) (A : Set Test) (i : I) {q : Plan} (hq : Supported L q) :
    ∃ (p : Plan) (b : I), Supported L p ∧ i < b ∧ p (L.r b) = some .full ∧
      (∀ j < i, p (L.r j) = q (L.r j)) ∧
      ∀ v, Supported L v → (∀ j ≤ b, v (L.r j) = p (L.r j)) → Ready L i A v := by
  classical
  by_cases hex : ∃ v g, Supported L v ∧ (∀ j < i, v (L.r j) = q (L.r j)) ∧
      Valid v g ∧ Avoids L i A g
  · obtain ⟨v, g, hvs, he, hvg, ha⟩ := hex
    let S := L.r '' Ici i
    obtain ⟨w, h, hw, heq, hn⟩ := shrink hvg S
    have hS {j} (hj : j < i) : L.r j ∉ S :=
      fun ⟨k, hk, h⟩ ↦ hj.not_ge ((L.inj h) ▸ (show i ≤ k from hk))
    have hws : Supported L w := fun z hz ↦
      (heq z (fun h ↦ hz (image_subset_range _ _ h))).1.trans (hvs z hz)
    obtain ⟨c, hc⟩ := plain_tail hws hw
    obtain ⟨b, hb⟩ := exists_gt (max i c)
    have hi : i < b := lt_of_le_of_lt (le_max_left _ _) hb
    let p := update w (L.r b) (some Mark.full)
    refine ⟨p, b, fun z hz ↦ ?_, hi, update_self _ _ _, fun j hj ↦ ?_,
      fun u hu hue _ ↦ ⟨h, ?_, ?_, ?_⟩⟩
    · exact (update_of_ne (show z ≠ L.r b from fun h ↦ hz ⟨b, h.symm⟩) _ _).trans (hws z hz)
    · rw [show p (L.r j) = w (L.r j) from update_of_ne (L.inj.ne (hj.trans hi).ne) _ _]
      exact (heq _ (hS hj)).1.trans (he _ hj)
    · intro z
      by_cases hz : z ∈ range L.r
      · obtain ⟨j, rfl⟩ := hz
        rcases lt_or_ge j b with hj | hj
        · rw [hue _ hj.le, show p (L.r j) = w (L.r j)
            from update_of_ne (L.inj.ne hj.ne) _ _]
          exact hw _
        exact (hc j ((le_max_right _ _).trans (hb.le.trans hj))).from_plain _
      rw [hu z hz, ← hws z hz]
      exact hw _
    · intro T hT hE hit
      apply ha T hT hE
      rintro ⟨⟨z, u⟩, B⟩ hm
      have hz : z ∉ S := fun ⟨k, hk, he⟩ ↦ (hE _ hm k he).not_ge hk
      have hh : h (z, u) ∈ B.val := hit _ hm
      rwa [(heq z hz).2] at hh
    exact fun j hj ↦ (hw _).const_of_ne (hn _ (mem_image_of_mem _ hj))
  obtain ⟨b, hi⟩ := exists_gt i
  let p := update q (L.r b) (some Mark.full)
  have he (j : I) (hj : j < i) : p (L.r j) = q (L.r j) :=
    update_of_ne (L.inj.ne (hj.trans hi).ne) _ _
  refine ⟨p, b, fun z hz ↦ ?_, hi, update_self _ _ _, he, ?_⟩
  · exact (update_of_ne (show z ≠ L.r b from fun h ↦ hz ⟨b, h.symm⟩) _ _).trans (hq z hz)
  rintro v hv hve ⟨g, hvg, hg⟩
  exact (hex ⟨v, g, hv, fun j hj ↦ (hve j (hj.trans hi).le).trans (he _ hj), hvg, hg⟩).elim


private structure Slot where
  plan : Plan
  cut : I

private def Extends (L : Labels) (w : Slot) (q : Plan) :=
  ∀ j ≤ w.cut, q (L.r j) = w.plan (L.r j)

private def Coherent {J : Type} [LinearOrder J] (L : Labels) (w : J → Slot) :=
  ∀ i j, i < j → Extends L (w i) (w j).plan

private theorem combine {J : Type} [LinearOrder J] {w : J → Slot} (hc : Coherent L w) :
    ∃ p, Supported L p ∧ ∀ i, Extends L (w i) p := by
  classical
  have he (z : Z) : ∃ m : Mode, (z ∉ range L.r → m = none) ∧
      ∀ i k, k ≤ (w i).cut → L.r k = z → m = (w i).plan (L.r k) := by
    by_cases h : ∃ i k, k ≤ (w i).cut ∧ L.r k = z
    · obtain ⟨i, k, hk, rfl⟩ := h
      refine ⟨(w i).plan (L.r k), fun hn ↦ (hn (mem_range_self k)).elim, fun j l hl e ↦ ?_⟩
      obtain rfl := L.inj e
      rcases lt_trichotomy i j with h | h | h
      · exact (hc _ _ h _ hk).symm
      · rw [h]
      exact hc _ _ h _ hl
    exact ⟨none, fun _ ↦ rfl, fun i k hk e ↦ (h ⟨i, k, hk, e⟩).elim⟩
  choose p hp hq using he
  exact ⟨p, hp, fun i j hj ↦ hq _ i j hj rfl⟩

private def Works (L : Labels) (A : I → Set Test) (i : I) (w : Iio i → Slot) (v : Slot) :=
  i < v.cut ∧ v.plan (L.r v.cut) = some .full ∧
    (∀ j, Extends L (w j) v.plan) ∧
    ((∀ j, (w j).cut < i) → ∀ p, Supported L p → Extends L v p → Ready L i (A i) p)

private theorem do_step (L : Labels) (A : I → Set Test) (i : I) (w : Iio i → Slot) :
    ∃ v, Coherent L w → Works L A i w v := by
  classical
  by_cases hc : Coherent L w
  · obtain ⟨q, hq, he⟩ := combine hc
    obtain ⟨a, hi, ha, hb⟩ : ∃ a : I, i ≤ a ∧ (∀ j, (w j).cut < a) ∧
        ((∀ j, (w j).cut < i) → a = i) := by
      by_cases h : ∀ j, (w j).cut < i
      · exact ⟨i, le_rfl, h, fun _ ↦ rfl⟩
      obtain ⟨a, ha⟩ := exists_bound_of_countable
        ((countable_range fun j ↦ (w j).cut).insert i)
      exact ⟨a, le_of_lt (ha (mem_insert _ _)), fun j ↦
        ha (mem_insert_of_mem _ (mem_range_self j)), fun h' ↦ (h h').elim⟩
    obtain ⟨p, b, _, hlt, hfull, hp, hr⟩ := commit L (A a) a hq
    refine ⟨⟨p, b⟩, fun _ ↦ ⟨hi.trans_lt hlt, hfull, fun j k hk ↦
      (hp k (hk.trans_lt (ha j))).trans (he j _ hk), ?_⟩⟩
    intro h
    exact (hb h) ▸ hr
  exact ⟨⟨fun _ ↦ none, i⟩, fun h ↦ (hc h).elim⟩

/-- Arrange readiness at closed stages, keeping uncountably many full fibres. -/
public theorem assignments (L : Labels) (A : I → Set Test) :
    ∃ (p : Plan) (c : I → I), Supported L p ∧
      (∀ i, i < c i ∧ p (L.r (c i)) = some .full) ∧
      ∀ i, (∀ j < i, c j < i) → Ready L i (A i) p := by
  classical
  choose step hs using do_step L A
  let w : I → Slot := wellFounded_lt.fix fun i f ↦ step i fun j ↦ f j j.property
  have ok (i : I) : Works L A i (fun j ↦ w j) (w i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
    have he : w i = step i (fun j ↦ w j) := WellFounded.fix_eq _ _ _
    have hc : Coherent L (fun j : Iio i ↦ w j) :=
      fun j k hjk ↦ (ih k k.property).2.2.1 ⟨j, hjk⟩
    exact he.symm ▸ hs i (fun j ↦ w j) hc
  obtain ⟨p, hp, he⟩ := combine (L := L) (w := w) fun i j hij ↦ (ok j).2.2.1 ⟨i, hij⟩
  exact ⟨p, fun i ↦ (w i).cut, hp, fun i ↦
    ⟨(ok i).1, (he i _ le_rfl).trans (ok i).2.1⟩, fun i hi ↦
    (ok i).2.2.2 (fun j ↦ hi _ j.property) p hp (he i)⟩

end TopologyByExample.OpenProblems.Resolved.SplitSquare
