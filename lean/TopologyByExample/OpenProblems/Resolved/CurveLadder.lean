/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveStates

/-!
# Fine matched partitions of a region of the curve

We iterate the refinement step for matched labellings. Each state has a refinement in which two
threads with the same nonzero label are close, for both labellings. Hence there is a sequence of
matched labellings that become arbitrarily fine.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

open Graph

/-- The vertices at a level of all threads of a point. -/
@[expose] def mark (a : Thread) (m : ℕ) : Set (graph m).V := {v | ∃ c, Rel a c ∧ c.at m = v}

theorem down_mem_mark {a : Thread} {m : ℕ} {x : (graph (m + 1)).V} (hx : x ∈ mark a (m + 1)) :
    down (G := graph m) x ∈ mark a m := by
  obtain ⟨c, hc, rfl⟩ := hx
  exact ⟨c, hc, (down_at c m).symm⟩

theorem Thread.ext {a b : Thread} (h : ∀ n, a.at n = b.at n) : a = b :=
  Subtype.ext (funext h)

/-- A point of the curve has at most two threads. -/
theorem exists_partner (b : Thread) : ∃ b', ∀ c, Rel b c → c = b ∨ c = b' := by
  by_cases h : ∃ b', Rel b b' ∧ b' ≠ b
  · obtain ⟨b', hb', hne⟩ := h
    refine ⟨b', fun c hc ↦ ?_⟩
    by_contra! hcon
    obtain ⟨M, hM⟩ := not_forall.mp fun h ↦ hne (Thread.ext h)
    obtain ⟨N, hN⟩ := not_forall.mp fun h ↦ hcon.1 (Thread.ext h)
    have key {d : Thread} (hd : Rel b d) {K : ℕ} (hK : d.at K ≠ b.at K) (n : ℕ) (hn : K ≤ n) :
        d.at n = other (G := graph n) (b.at (n + 1)) := by
      rcases E_iff.mp (hd (n + 1)) with h | ⟨h, -, -⟩
      · rw [down_at, down_at] at h
        exact absurd (at_eq_of_le hn h.symm) hK
      · rwa [down_at] at h
    refine hcon.2 (Thread.ext fun n ↦ at_eq_of_le (n := n + M + N) (by omega) ?_)
    rw [key hc hN _ (by omega), key hb' hM _ (by omega)]
  · push Not at h
    exact ⟨b, fun c hc ↦ Or.inl (h c hc)⟩

theorem exists_indices (b : Thread) (m : ℕ) :
    ∃ i j, ∀ x ∈ mark b (m + 1), idx (G := graph m) x = i ∨ idx (G := graph m) x = j := by
  obtain ⟨b', hb'⟩ := exists_partner b
  refine ⟨idx (G := graph m) (b.at (m + 1)), idx (G := graph m) (b'.at (m + 1)), ?_⟩
  rintro _ ⟨c, hc, rfl⟩
  exact (hb' c hc).imp (fun h ↦ by rw [h]) fun h ↦ by rw [h]

/-- A label function at a level gives a label function at the next level. -/
@[expose] def lower {n : ℕ} (r : (graph n).V → ℕ) : (graph (n + 1)).V → ℕ :=
  fun x ↦ r (down (G := graph n) x)

theorem lower_at {n : ℕ} (r : (graph n).V → ℕ) (c : Thread) :
    lower r (c.at (n + 1)) = r (c.at n) := congrArg r (down_at c n)

theorem range_lower {n : ℕ} (r : (graph n).V → ℕ) : range (lower r) = range r :=
  Function.Surjective.range_comp
    (fun v ↦ ⟨up (G := graph n) v v 0 ((graph n).refl v), rfl⟩) r

/-- A state at a level for two marked points. -/
@[expose] def State (a b : Thread) (m : ℕ) (p q : (graph m).V → ℕ) : Prop :=
  Match (graph m) (mark a m) (mark b m) p q

/-- A label function at a higher level gives the same labels. -/
@[expose] def Pulls (m : ℕ) (p : (graph m).V → ℕ) (n : ℕ) (r : (graph n).V → ℕ) : Prop :=
  ∀ c : Thread, r (c.at n) = p (c.at m)

namespace State

variable {a b : Thread} {m : ℕ} {p q : (graph m).V → ℕ}

theorem symm (h : State a b m p q) : State b a m q p := Match.symm h

theorem raise (h : State a b m p q) :
    State a b (m + 1) (lower p) (lower q) :=
  Match.raise h (fun _ ↦ down_mem_mark) fun _ ↦ down_mem_mark

theorem exists_raise (h : State a b m p q) (n : ℕ) (hn : m ≤ n) :
    ∃ p' q', State a b n p' q' ∧ Pulls m p n p' ∧ Pulls m q n q' := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨p, q, h, fun _ ↦ rfl, fun _ ↦ rfl⟩
  | succ n _ ih =>
    obtain ⟨p', q', h1, h2, h3⟩ := ih
    exact ⟨_, _, h1.raise, fun c ↦ (lower_at p' c).trans (h2 c),
      fun c ↦ (lower_at q' c).trans (h3 c)⟩

/-- At a sufficiently high level the neighbours of the marked vertices have the same label. -/
theorem exists_interior (h : State a b m p q) :
    ∃ n p' q', m ≤ n ∧ State a b n p' q' ∧ Pulls m p n p' ∧ Pulls m q n q' ∧
      ∀ v ∈ mark b n, ∀ w, (graph n).E v w → q' w = q' v := by
  obtain ⟨t, -, -, ht⟩ := h.marks
  by_contra! hcon
  obtain ⟨c, hc, d, hd, hcd⟩ := exists_rel (K := GraphCurve.q ⁻¹' {GraphCurve.q b})
    (L := {d | q (d.at m) ≠ t})
    (isClosed_singleton.preimage continuous_q) (isClopen_level m fun v ↦ q v ≠ t).isClosed m
    fun n hn ↦ by
      obtain ⟨p', q', h1, h2, h3⟩ := h.exists_raise n hn
      obtain ⟨_, ⟨c, hc, rfl⟩, w, hw, hne⟩ := hcon n p' q' hn h1 h2 h3
      obtain ⟨d, rfl⟩ := exists_thread n w
      refine ⟨c, q_eq.mpr hc.symm, d, ?_, hw⟩
      rw [h3, h3, ht _ ⟨c, hc, rfl⟩] at hne
      exact hne
  exact hd (ht _ ⟨d, (q_eq.mp hc).symm.trans hcd, rfl⟩)

/-- The function `r` has connected fibres in the region of `p`, refines `p`, and is constant on the
marked set. -/
structure Target (a : Thread) (m : ℕ) (p r : (graph m).V → ℕ) : Prop where
  /-- The function refines the labelling. -/
  coarser : ∀ v w, r v = r w → p v = p w
  /-- The fibres are connected. -/
  conn : ∀ v, p v ≠ 0 → (graph m).Conn {w | r w = r v}
  /-- The marked vertices have the same value. -/
  mark : ∀ v ∈ mark a m, ∀ w ∈ mark a m, r v = r w

theorem Target.lower {r : (graph m).V → ℕ} (h : Target a m p r) :
    Target a (m + 1) (lower p) (lower r) where
  coarser _ _ hvw := h.coarser _ _ hvw
  conn _ hv := (h.conn _ hv).preimage
  mark _ hv _ hw := h.mark _ (down_mem_mark hv) _ (down_mem_mark hw)

theorem Target.exists_pull {r : (graph m).V → ℕ} (h : Target a m p r) (n : ℕ) (hn : m ≤ n) :
    ∀ p' : (graph n).V → ℕ, Pulls m p n p' →
      ∃ r', Pulls m r n r' ∧ Target a n p' r' ∧ range r' = range r := by
  have key : ∃ p' r', Pulls m p n p' ∧ Pulls m r n r' ∧ Target a n p' r' ∧
      range r' = range r := by
    induction n, hn using Nat.le_induction with
    | base => exact ⟨p, r, fun _ ↦ rfl, fun _ ↦ rfl, h, rfl⟩
    | succ n _ ih =>
      obtain ⟨p', r', h1, h2, h3, h4⟩ := ih
      exact ⟨_, _, fun c ↦ (lower_at p' c).trans (h1 c), fun c ↦ (lower_at r' c).trans (h2 c),
        h3.lower, (range_lower r').trans h4⟩
  intro p' hp'
  obtain ⟨p'', r', h1, h2⟩ := key
  have h3 : p' = p'' := funext fun v ↦ by
    obtain ⟨c, rfl⟩ := exists_thread n v
    rw [hp', h1]
  exact ⟨r', h3 ▸ h2⟩

theorem Pulls.range_eq {n : ℕ} {p' : (graph n).V → ℕ} (h : Pulls m p n p') :
    range p' = range p := by
  ext u
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨c, rfl⟩ := exists_thread n x
    exact ⟨_, (h c).symm⟩
  · rintro ⟨x, rfl⟩
    obtain ⟨c, rfl⟩ := exists_thread m x
    exact ⟨_, h c⟩

/-- Divide one fibre of the first labelling. -/
theorem step (h : State a b m p q) {r : (graph m).V → ℕ} (hr : Target a m p r) {v₀ w₀ : (graph m).V}
    (hvw : p v₀ = p w₀) (hv₀ : p v₀ ≠ 0) (hne : r v₀ ≠ r w₀) :
    ∃ n p' q' r', m ≤ n ∧ State a b n p' q' ∧ Target a n p' r' ∧ Pulls m r n r' ∧
      range r' = range r ∧ (range p').ncard = (range p).ncard + 1 ∧
      (∀ c d : Thread, p' (c.at n) = q' (d.at n) → p (c.at m) = q (d.at m)) ∧
      ∀ c : Thread, p' (c.at n) = 0 ↔ p (c.at m) = 0 := by
  classical
  obtain ⟨c₀, rfl⟩ := exists_thread m v₀
  obtain ⟨d₀, rfl⟩ := exists_thread m w₀
  obtain ⟨n, p₁, q₁, hn, h1, hp, hq, hint⟩ := h.exists_interior
  obtain ⟨r₁, hr₁, hT, hrange⟩ := hr.exists_pull n hn p₁ hp
  obtain ⟨t, ht⟩ : ∃ t, t = p₁ (c₀.at n) := ⟨_, rfl⟩
  have ht0 : t ≠ 0 := by rwa [ht, hp]
  obtain ⟨v, hv, ⟨w, hw, hwv⟩, hconn⟩ := (h1.conn_left t ht0).exists_piece r₁
    (fun v hv ↦ hT.conn v ((show p₁ v = t from hv).symm ▸ ht0))
    (fun v hv w hw ↦ (hT.coarser w v hw).trans hv) (v₀ := c₀.at n) (w₀ := d₀.at n) ht.symm
    (by change p₁ _ = t; rw [ht, hp, hp, hvw]) (by rwa [hr₁, hr₁])
  obtain ⟨N, hN⟩ := ((finite_range p₁).insert 0).exists_notMem
  rw [mem_insert_iff, not_or] at hN
  obtain ⟨hN0, hNr⟩ := hN
  have hNp (v) : p₁ v ≠ N := fun h ↦ hNr ⟨v, h⟩
  have htN : t ≠ N := ht ▸ hNp _
  have hv : p₁ v = t := hv
  have hw : p₁ w = t := hw
  let p₂ (u : (graph n).V) : ℕ := if r₁ u = r₁ v then N else p₁ u
  have h2 (u) : r₁ u = r₁ v → p₂ u = N := fun h ↦ ite_eq_left h
  have h3 (u) : r₁ u ≠ r₁ v → p₂ u = p₁ u := fun h ↦ ite_eq_right h
  have hset : {u | p₂ u = t} = {u | u ∈ {u | p₁ u = t} ∧ r₁ u ≠ r₁ v} := by
    ext u
    constructor
    · intro hu
      have h4 : r₁ u ≠ r₁ v := fun h4 ↦ htN ((show p₂ u = t from hu).symm.trans (h2 u h4))
      exact ⟨(h3 u h4).symm.trans hu, h4⟩
    · exact fun hu ↦ (h3 u hu.2).trans hu.1
  have hset' : {u | p₂ u = N} = {u | r₁ u = r₁ v} := by
    ext u
    constructor
    · intro hu
      by_contra h4
      exact hNp u ((h3 u h4).symm.trans hu)
    · exact h2 u
  obtain ⟨i, j, hij⟩ := exists_indices b n
  have hp₂ {x y} (hxy : r₁ x = r₁ y) : p₂ x = p₂ y := by
    by_cases h4 : r₁ x = r₁ v
    · rw [h2 x h4, h2 y (hxy.symm.trans h4)]
    · rw [h3 x h4, h3 y (hxy ▸ h4), hT.coarser x y hxy]
  have hp₁ (u) : p₁ u = if p₂ u = N then t else p₂ u := by
    by_cases h4 : r₁ u = r₁ v
    · rw [h2 u h4, ite_eq_left rfl, hT.coarser u v h4, hv]
    · rw [h3 u h4, ite_eq_right (hNp u)]
  have hzero (u) : p₂ u = 0 ↔ p₁ u = 0 := by
    rw [hp₁ u]
    by_cases h4 : p₂ u = N
    · rw [ite_eq_left h4, h4]
      exact iff_of_false hN0 ht0
    · rw [ite_eq_right h4]
  obtain ⟨q₂, h5, h6⟩ := Match.split h1 (t := t) (N := N) ht0 hN0 htN hNp (p' := p₂)
    (fun u hu ↦ h3 u fun h4 ↦ hu ((hT.coarser u v h4).trans hv))
    (fun u hu ↦ by
      by_cases h4 : r₁ u = r₁ v
      · exact Or.inr (h2 u h4)
      · exact Or.inl ((h3 u h4).trans hu))
    (hset ▸ hconn) (hset' ▸ hT.conn v (hv.symm ▸ ht0)) ⟨w, (h3 w hwv).trans hw⟩ ⟨v, h2 v rfl⟩
    (fun x hx y hy ↦ hp₂ (hT.mark x hx y hy)) (fun _ ↦ down_mem_mark) (fun _ ↦ down_mem_mark)
    hint hij
  have h7 : State a b (n + 1) (GraphCurve.lower p₂) q₂ := h5
  have h8 : ∀ x : (graph (n + 1)).V, GraphCurve.lower q₁ x = if q₂ x = N then t else q₂ x := h6
  have hT₂ : Target a n p₂ r₁ :=
    ⟨fun _ _ ↦ hp₂, fun u hu ↦ hT.conn u fun h9 ↦ hu ((hzero u).mpr h9), hT.mark⟩
  have hrange₂ : range p₂ = insert N (range p₁) := by
    ext u
    constructor
    · rintro ⟨x, rfl⟩
      by_cases h4 : r₁ x = r₁ v
      · exact Or.inl (h2 x h4)
      · exact Or.inr ⟨x, (h3 x h4).symm⟩
    · rintro (rfl | ⟨x, rfl⟩)
      · exact ⟨v, h2 v rfl⟩
      · by_cases h4 : r₁ x = r₁ v
        · exact ⟨w, (h3 w hwv).trans (hw.trans ((hT.coarser x v h4).trans hv).symm)⟩
        · exact ⟨x, h3 x h4⟩
  refine ⟨n + 1, _, q₂, _, by omega, h7, hT₂.lower, fun c ↦ (lower_at r₁ c).trans (hr₁ c),
    (range_lower r₁).trans hrange, ?_, fun c d hcd ↦ ?_, fun c ↦ ?_⟩
  · rw [range_lower, hrange₂, ncard_insert_of_notMem hNr (finite_range p₁), Pulls.range_eq hp]
  · rw [lower_at] at hcd
    rw [← hp, ← hq, hp₁, hcd, ← lower_at q₁ d]
    exact (h8 _).symm
  · rw [lower_at, hzero, hp]

theorem Target.ncard_le {r : (graph m).V → ℕ} (h : Target a m p r) :
    (range p).ncard ≤ (range r).ncard := by
  choose g hg using fun y : range r ↦ y.property
  have h9 : range p ⊆ range fun y : range r ↦ p (g y) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨⟨r x, x, rfl⟩, h.coarser _ _ (hg _)⟩
  have h10 : Finite (range r) := (finite_range r).to_subtype
  refine (ncard_le_ncard h9 (finite_range _)).trans ?_
  rw [← image_univ]
  refine (ncard_image_le (toFinite _)).trans ?_
  rw [ncard_univ]
  rfl

/-- Refine a state until the first labelling has the fibres of a given function. -/
theorem refine (k : ℕ) : ∀ {m : ℕ} {p q r : (graph m).V → ℕ}, State a b m p q →
    Target a m p r → (range r).ncard ≤ (range p).ncard + k →
    ∃ n p' q', m ≤ n ∧ State a b n p' q' ∧
      (∀ c d : Thread, p' (c.at n) = p' (d.at n) → p' (c.at n) ≠ 0 → r (c.at m) = r (d.at m)) ∧
      (∀ c d : Thread, p' (c.at n) = q' (d.at n) → p (c.at m) = q (d.at m)) ∧
      ∀ c : Thread, p' (c.at n) = 0 ↔ p (c.at m) = 0 := by
  induction k with
  | zero =>
    intro m p q r h hr hcard
    by_cases hdone : ∀ v w, p v = p w → p v ≠ 0 → r v = r w
    · exact ⟨m, p, q, le_rfl, h, fun c d ↦ hdone _ _, fun _ _ h ↦ h, fun _ ↦ Iff.rfl⟩
    push Not at hdone
    obtain ⟨v₀, w₀, hvw, hv₀, hne⟩ := hdone
    obtain ⟨n, p', q', r', -, -, h1, -, h2, h3, -⟩ := h.step hr hvw hv₀ hne
    have := h1.ncard_le
    rw [h2, h3] at this
    omega
  | succ k ih =>
    intro m p q r h hr hcard
    by_cases hdone : ∀ v w, p v = p w → p v ≠ 0 → r v = r w
    · exact ⟨m, p, q, le_rfl, h, fun c d ↦ hdone _ _, fun _ _ h ↦ h, fun _ ↦ Iff.rfl⟩
    push Not at hdone
    obtain ⟨v₀, w₀, hvw, hv₀, hne⟩ := hdone
    obtain ⟨n, p', q', r', h0, h1, h2, h3, h4, h5, h6, h7⟩ := h.step hr hvw hv₀ hne
    obtain ⟨n', p₃, q₃, h8, h9, h10, h11, h12⟩ := ih h1 h2 (by rw [h4, h5]; omega)
    refine ⟨n', p₃, q₃, by omega, h9, fun c d hcd hc ↦ ?_, fun c d hcd ↦ h6 c d (h11 c d hcd),
      fun c ↦ (h12 c).trans (h7 c)⟩
    rw [← h3, ← h3]
    exact h10 c d hcd hc

/-- Refine a state such that threads with the same nonzero label in the first labelling are
close. -/
theorem exists_fine_left (h : State a b m p q) :
    ∃ n p' q', m ≤ n ∧ State a b n p' q' ∧
      (∀ c d : Thread, p' (c.at n) = p' (d.at n) → p' (c.at n) ≠ 0 →
        (graph m).E (c.at m) (d.at m)) ∧
      (∀ c d : Thread, p' (c.at n) = q' (d.at n) → p (c.at m) = q (d.at m)) ∧
      ∀ c : Thread, p' (c.at n) = 0 ↔ p (c.at m) = 0 := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (graph m).V
  have ha : a.at m ∈ mark a m := ⟨a, Rel.refl a, rfl⟩
  let r (v : (graph m).V) : ℕ := if v ∈ mark a m then e (a.at m) else e v
  have hr1 (v) (hv : v ∈ mark a m) : r v = e (a.at m) := ite_eq_left hv
  have hr2 (v) (hv : v ∉ mark a m) : r v = e v := ite_eq_right hv
  have hr (v w) (hvw : r v = r w) : v = w ∨ v ∈ mark a m ∧ w ∈ mark a m := by
    by_cases hv : v ∈ mark a m <;> by_cases hw : w ∈ mark a m
    · exact Or.inr ⟨hv, hw⟩
    · rw [hr1 v hv, hr2 w hw] at hvw
      exact absurd (he hvw ▸ ha) hw
    · rw [hr2 v hv, hr1 w hw] at hvw
      exact absurd (he hvw ▸ ha) hv
    · rw [hr2 v hv, hr2 w hw] at hvw
      exact Or.inl (he hvw)
  have hE {v w} (hv : v ∈ mark a m) (hw : w ∈ mark a m) : (graph m).E v w := by
    obtain ⟨c, hc, rfl⟩ := hv
    obtain ⟨d, hd, rfl⟩ := hw
    exact hc.symm.trans hd m
  have hrE {v w} (hvw : r v = r w) : (graph m).E v w := by
    rcases hr v w hvw with rfl | ⟨h1, h2⟩
    · exact (graph m).refl _
    · exact hE h1 h2
  obtain ⟨t, -, ht, -⟩ := h.marks
  have hT : Target a m p r :=
    ⟨fun v w hvw ↦ (hr v w hvw).elim (fun h ↦ by rw [h]) fun h ↦ (ht v h.1).trans (ht w h.2).symm,
      fun v _ B hB ⟨x, hx⟩ hcl ↦ hB.antisymm fun y hy ↦ hcl x hx y hy
        (hrE ((show r x = r v from hB hx).trans (show r y = r v from hy).symm)),
      fun v hv w hw ↦ (hr1 v hv).trans (hr1 w hw).symm⟩
  obtain ⟨n, p', q', hn, h1, h2, h3, h4⟩ := h.refine (range r).ncard hT (by omega)
  exact ⟨n, p', q', hn, h1, fun c d hcd hc ↦ hrE (h2 c d hcd hc), h3, h4⟩

/-- Refine a state such that both labellings are fine. -/
theorem exists_fine (h : State a b m p q) (k : ℕ) :
    ∃ n p' q', k ≤ n ∧ State a b n p' q' ∧
      (∀ c d : Thread, p' (c.at n) = p' (d.at n) → p' (c.at n) ≠ 0 →
        (graph k).E (c.at k) (d.at k)) ∧
      (∀ c d : Thread, q' (c.at n) = q' (d.at n) → q' (c.at n) ≠ 0 →
        (graph k).E (c.at k) (d.at k)) ∧
      (∀ c d : Thread, p' (c.at n) = q' (d.at n) → p (c.at m) = q (d.at m)) ∧
      ∀ c : Thread, p' (c.at n) = 0 ↔ p (c.at m) = 0 := by
  obtain ⟨p₀, q₀, h0, hp, hq⟩ := h.exists_raise (max m k) (le_max_left _ _)
  obtain ⟨n₁, p₁, q₁, hn₁, h1, hf₁, hc₁, hz₁⟩ := h0.exists_fine_left
  obtain ⟨n₂, q₂, p₂, hn₂, h2, hf₂, hc₂, hz₂⟩ := h1.symm.exists_fine_left
  have hk : k ≤ max m k := le_max_right _ _
  refine ⟨n₂, p₂, q₂, by omega, h2.symm, fun c d hcd hc ↦ ?_, fun c d hcd hc ↦ ?_,
    fun c d hcd ↦ ?_, fun c ↦ ?_⟩
  · obtain ⟨v, hv⟩ := (h2.labels _).mpr ⟨c.at n₂, rfl⟩
    obtain ⟨x, rfl⟩ := exists_thread n₂ v
    have h3 := hc₂ x c hv
    have h4 := hc₂ x d (hv.trans hcd)
    refine E_of_le hk (hf₁ c d (h3.symm.trans h4) fun h5 ↦ hc ?_)
    exact (h2.out _).mp ((hz₂ c).mpr ((h1.out _).mp h5))
  · exact E_of_le (hk.trans hn₁) (hf₂ c d hcd hc)
  · have := hc₁ c d (hc₂ d c hcd.symm).symm
    rwa [hp, hq] at this
  · rw [← h2.out, hz₂, ← h1.out, hz₁, hp]

end State

end TopologyByExample.OpenProblems.Resolved.GraphCurve
