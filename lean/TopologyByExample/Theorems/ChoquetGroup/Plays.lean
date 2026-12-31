/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetGroup.Systems

/-!
# Using two plays to solve the convergence problem at countably many scales

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- Membership in the closure for the right translates of the system. -/
@[expose] def Hit (A : Set (Window G)) (S : Set G) (x : G) : Prop :=
  ∀ U ∈ A, ∃ y ∈ S, y ∈ right x U

namespace Good

variable {A : Set (Window G)} (h : Good A)

include h

/-- If the closure of `S` has empty interior at the chosen scales, we can
play inside any given ball while avoiding any prescribed translate of `S`. -/
private theorem avoid {S : Set G}
    (he : ¬∃ a : G, ∃ U ∈ A, ∀ x ∈ right a U, Hit A S x)
    (b a : G) (U : A) :
    ∃ p : A × ℕ, (move (code A p)).2 ⊆ right a U.val ∧
      (move (code A p)).2 ⊆ ((fun x => x / b) ⁻¹' S)ᶜ := by
  have hn : ¬∀ x ∈ right (a / b) (half U.val), Hit A S x :=
    fun hw => he ⟨_, _, h.down U.property, hw⟩
  obtain ⟨w, hw, hnot⟩ := not_forall₂.mp hn
  unfold Hit at hnot
  push Not at hnot
  obtain ⟨W, hwA, hcut⟩ := hnot
  let D := meet W (half U.val)
  obtain ⟨i, hi⟩ := refine_right (w * b) D
  refine ⟨(⟨D, h.inter hwA (h.down U.property)⟩, i), ?_, ?_⟩
  · have hh : w * b ∈ right a (half U.val) := by
      change w * b / a ∈ (half U.val).val
      simpa [right, div_eq_mul_inv, mul_assoc] using hw
    exact fun y hy => right_trans hh (hi hy).2
  · intro y hy hy'
    apply hcut (y / b) hy'
    change y / b / w ∈ W.val
    simpa [div_eq_mul_inv, mul_assoc] using (show y / (w * b) ∈ W.val from (hi hy).1)

/-- Cover by countably many right translates and avoid them in succession.
Winning the game then contradicts the cover. -/
theorem somewhere_dense {S : Set G} (ho : IsOpen S) (hne : S.Nonempty) :
    ∃ a : G, ∃ U ∈ A, ∀ x ∈ right a U, Hit A S x := by
  obtain ⟨s, hs⟩ := hne
  let V (x : G) := (fun a => a / (s⁻¹ * x)) ⁻¹' S
  obtain ⟨g, hg⟩ := subcover V (fun _ => ho.preimage (continuous_id.div' continuous_const))
    (fun x => show x / (s⁻¹ * x) ∈ S from by simpa [div_eq_mul_inv, mul_assoc])
  by_contra he
  let ball : (n : ℕ) → (Fin n → A × ℕ) → G × A
    | 0, _ => (1, ⟨full, h.full_mem⟩)
    | n+1, t =>
      let p := code A (t (Fin.last n))
      let u : Fin n → Code G := fun i => code A (t i.castSucc)
      ((move p).1, ⟨answer n u p, h.respond n u p (fun i => (t i.castSucc).1.property)
        (t (Fin.last n)).1.property⟩)
  obtain ⟨p, hp⟩ := play (fun n (t : Fin n → A × ℕ) =>
    {q | (move (code A q)).2 ⊆ right (ball n t).1 (ball n t).2.val ∧
      (move (code A q)).2 ⊆ (V (g n))ᶜ}) (fun n _ => h.avoid he (s⁻¹ * g n) _ _)
  obtain ⟨x, hx⟩ := win (fun n => move (code A (p n))) (fun _ => move_nhds _)
    (fun n => ((hp (n + 1)).1).trans
      (answer_subset n (fun i => code A (p i)) (code A (p n))))
  obtain ⟨i, hi⟩ := hg x
  exact (hp i).2 (hx i) hi

end Good

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- Right Cauchy at every scale in the system. -/
@[expose] def Small (A : Set (Window G)) (F : Filter G) (f : G → G) : Prop :=
  ∀ U ∈ A, ∃ s ∈ F, ∀ x ∈ s, ∀ y ∈ s, f x / f y ∈ U.val

/-- A ball in the closure of one open set and, eventually, in the
closure of each of the translated copies of the other one. -/
@[expose] def Aim (A : Set (Window G)) (F : Filter G) (f : G → G) (S T : Set G) (a : G)
    (D : Window G) : Prop :=
  (∀ x ∈ right a D, Hit A S x) ∧ ∀ᶠ r in F, ∀ x ∈ right a D, Hit A T ((f r)⁻¹ * x)

/-- Starting condition for the two games. -/
@[expose] def Match (A : Set (Window G)) (F : Filter G) (S T : Set G) : Prop :=
  ∃ a : G, ∃ D ∈ A, Aim A F id S T a D

/-- Relative convergence at all the chosen scales. -/
@[expose] def Lim (A : Set (Window G)) (F : Filter G) (z : G) : Prop :=
  ∀ U ∈ A, ∀ᶠ r in F, z ∈ right r U

/-- The two uniformities are both needed in a noncommutative group. -/
@[expose] def Both (A : Set (Window G)) (F : Filter G) : Prop := Small A F id ∧ Small A F Inv.inv

namespace Good

variable {A : Set (Window G)} (ha : Good A) {F : Filter G} [F.NeBot]

include ha

/-- Play on the first side. Its reply is somewhere dense, so a small
enough ball translated by the filter lies in its relative closure. The
opposite game can now use this ball, with the inverse filter. -/
theorem step (f : G → G) (hf : Small A F f) {S T : Set G} (ho : IsOpen S)
    {a : G} {D U : Window G} (hd : D ∈ A) (hu : U ∈ A) (h : Aim A F f S T a D)
    (n : ℕ) (t : Fin n → Move G) :
    ∃ p : Move G, p.2 ∈ 𝓝 p.1 ∧ p.2 ⊆ S ∩ right a D ∧ ∃ b : G, ∃ E ∈ A,
      Aim A F (fun r => (f r)⁻¹) T (reply n t p) b E ∧
      ∀ᶠ r in F, ∀ x ∈ p.2, ∀ y ∈ right b E, x / (f r * y) ∈ U.val := by
  let V := meet D U
  let Z := half (half V)
  have hz : Z ∈ A := ha.down (ha.down (ha.inter hd hu))
  obtain ⟨p, hp, hpa⟩ := h.1 a (mem_right _ _) Z hz
  let q : Move G := (p, S ∩ right a Z)
  have hq : q.2 ∈ 𝓝 q.1 := (ho.inter (right_open _ _)).mem_nhds ⟨hp, hpa⟩
  refine ⟨q, hq, fun x hx => ⟨hx.1, (half_subset V (half_subset _ hx.2)).1⟩, ?_⟩
  obtain ⟨w, W, hw, hit⟩ := ha.somewhere_dense (reply_open n t q)
    ⟨p, mem_of_mem_nhds (legal _ _ _ hq).1⟩
  have near {z} (hzw : z ∈ right w W) : z ∈ right a (half V) := by
    obtain ⟨u, hu', huz⟩ := hit z hzw Z hz
    have hh : u ∈ q.2 := (legal _ _ _ hq).2 hu'
    exact right_trans hh.2 (right_symm huz)
  obtain ⟨s, hs, hsmall⟩ := hf (half W) (ha.down hw)
  obtain ⟨r₀, hr₀, h₀⟩ := ((show ∀ᶠ r in F, r ∈ s from hs).and h.2).exists
  let b := (f r₀)⁻¹ * w
  obtain ⟨E, he, hcon⟩ := ha.conjugate (ha.down hw) (f r₀)
  have hbase (y : G) (hy : y ∈ right b E) : f r₀ * y ∈ right w (half W) := by
    have h' := hcon _ hy
    change f r₀ * y / w ∈ (half W).val
    rwa [show f r₀ * y / w = f r₀ * (y / b) / f r₀ by simp [b, div_eq_mul_inv, mul_assoc]]
  have htake (r : G) (hr : r ∈ s) (y : G) (hy : y ∈ right b E) :
      f r * y ∈ right w W := by
    apply right_trans (hbase _ hy)
    change f r * y / (f r₀ * y) ∈ (half W).val
    simpa [div_eq_mul_inv, mul_assoc] using hsmall _ hr _ hr₀
  refine ⟨b, E, he, ⟨?_, ?_⟩, ?_⟩
  · intro y hy
    have hy' : f r₀ * y ∈ right a D := (half_subset V (near (htake r₀ hr₀ y hy))).1
    simpa using h₀ (f r₀ * y) hy'
  · filter_upwards [hs] with r hr y hy
    simpa using hit _ (htake r hr y hy)
  · filter_upwards [hs] with r hr x hx y hy
    have hx' : x ∈ right a (half V) := half_subset _ hx.2
    have hh : x ∈ right (f r * y) V := right_trans (right_symm (near (htake r hr y hy))) hx'
    exact hh.2

end Good

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

namespace Good

variable {A : Set (Window G)} (ha : Good A) {F : Filter G} [F.NeBot]

include ha

/-- Apply one step in each direction. The new replies match and all
quotients from the two moves approximate the filter at the given scale. -/
private theorem pair (hf : Both A F) {S T : Set G} (hs : IsOpen S) (ht : IsOpen T)
    (hm : Match A F S T) {U : Window G} (hu : U ∈ A)
    (n : ℕ) (s t : Fin n → Move G) :
    ∃ p q : Move G, p.2 ∈ 𝓝 p.1 ∧ q.2 ∈ 𝓝 q.1 ∧ p.2 ⊆ S ∧ q.2 ⊆ T ∧
      Match A F (reply n s p) (reply n t q) ∧
      ∀ᶠ r in F, ∀ x ∈ p.2, ∀ y ∈ q.2, x / y ∈ right r U := by
  obtain ⟨a, D, hd, h⟩ := hm
  obtain ⟨p, hp, hps, b, E, he, hb, hevt⟩ := ha.step id hf.1 hs hd hu h n s
  obtain ⟨q, hq, hqt, z, W, hw, hz, -⟩ := ha.step Inv.inv hf.2 ht he hu hb n t
  refine ⟨p, q, hp, hq, hps.trans inter_subset_left, hqt.trans inter_subset_left,
    ⟨z, W, hw, ?_⟩, ?_⟩
  · simp only [inv_inv] at hz
    exact hz
  · filter_upwards [hevt] with r hr x hx y hy
    change x / y / r ∈ U.val
    simpa only [id_eq, div_eq_mul_inv, mul_inv_rev, mul_assoc] using hr x hx y (hqt hy).2

/-- Enumerate every scale once or more. Winning both games turns the
eventual estimates into convergence to a quotient of actual points. -/
theorem solve (hf : Both A F) {S T : Set G} (hs : IsOpen S) (ht : IsOpen T)
    (h : Match A F S T) : ∃ x ∈ S, ∃ y ∈ T, Lim A F (x / y) := by
  obtain ⟨u, hu⟩ := ha.countable.exists_eq_range ⟨_, ha.full_mem⟩
  have au (i) : u i ∈ A := hu.symm ▸ mem_range_self i
  let Y := Move G × Move G
  let result (n : ℕ) (t : Fin n → Y) (v : Y) :=
    (reply n (Prod.fst ∘ t) v.1, reply n (Prod.snd ∘ t) v.2)
  let start : (n : ℕ) → (Fin n → Y) → Set G × Set G
    | 0, _ => (S, T)
    | n+1, t => result n (t ∘ Fin.castSucc) (t (Fin.last n))
  have op (n t) : IsOpen (start n t).1 ∧ IsOpen (start n t).2 := by
    cases n
    · exact ⟨hs, ht⟩
    · exact ⟨reply_open _ _ _, reply_open _ _ _⟩
  let legalPair (n : ℕ) (t : Fin n → Y) (v : Y) :=
    v.1.2 ∈ 𝓝 v.1.1 ∧ v.2.2 ∈ 𝓝 v.2.1 ∧
    v.1.2 ⊆ (start n t).1 ∧ v.2.2 ⊆ (start n t).2 ∧
    Match A F (result n t v).1 (result n t v).2 ∧
    ∀ᶠ r in F, ∀ x ∈ v.1.2, ∀ y ∈ v.2.2, x / y ∈ right r (u n)
  obtain ⟨p, hp⟩ := play
    (fun n t => {v : Y | Match A F (start n t).1 (start n t).2 → legalPair n t v})
    (fun n t => by
      by_cases hm : Match A F (start n t).1 (start n t).2
      · obtain ⟨v, w, hw⟩ := ha.pair hf (op n t).1 (op n t).2 hm (au n)
          n (Prod.fst ∘ t) (Prod.snd ∘ t)
        exact ⟨(v, w), fun _ => hw⟩
      · exact ⟨((1, ∅), (1, ∅)), fun hh => (hm hh).elim⟩)
  have hv (n) : legalPair n (fun i => p i) (p n) := by
    induction n with
    | zero => exact hp 0 h
    | succ n ih => exact hp _ ih.2.2.2.2.1
  obtain ⟨x, hx⟩ := win (fun n => (p n).1) (fun n => (hv n).1)
    (fun n => (hv (n+1)).2.2.1)
  obtain ⟨y, hy⟩ := win (fun n => (p n).2) (fun n => (hv n).2.1)
    (fun n => (hv (n+1)).2.2.2.1)
  refine ⟨x, (hv 0).2.2.1 (hx 0), y, (hv 0).2.2.2.1 (hy 0), ?_⟩
  intro U hU
  obtain ⟨n, rfl⟩ := (show U ∈ range u from hu ▸ hU)
  exact (hv n).2.2.2.2.2.mono fun r hr => hr x (hx n) y (hy n)

/-- Completeness for the two-sided uniformity of a good system. -/
theorem complete (hf : Both A F) : ∃ z, Lim A F z := by
  have h (x : G) : Hit A univ x := fun _ _ => ⟨x, trivial, mem_right _ _⟩
  obtain ⟨x, _, y, _, hz⟩ := ha.solve hf isOpen_univ isOpen_univ
    ⟨1, full, ha.full_mem, (fun x _ => h x), Eventually.of_forall fun _ _ _ => h _⟩
  exact ⟨_, hz⟩

end Good

end

end TopologyByExample.ChoquetGroup
