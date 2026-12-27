/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveLadder
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh

/-!
# The curve is strongly locally homogeneous

A sequence of matched partitions with fibres that become arbitrarily small defines a homeomorphism
of the curve: a thread is sent to a thread that has the same label at each step. It is the
identity outside the region, and it sends the first marked point to the second. So any two points
of a small open set are interchanged by a homeomorphism with support in this set. Hence the curve
is countable dense homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

open Graph

/-- A sequence of matched labellings of the threads that become arbitrarily fine. -/
structure Ladder (a b : Thread) (P Q : ℕ → Thread → ℕ) : Prop where
  /-- The first labels depend on finitely many vertices. -/
  continuous_left : ∀ k, Continuous (P k)
  /-- The second labels depend on finitely many vertices. -/
  continuous_right : ∀ k, Continuous (Q k)
  /-- The outside is the same. -/
  out : ∀ k c, P k c = 0 ↔ Q k c = 0
  /-- The outside does not change. -/
  zero : ∀ k c, P k c = 0 ↔ P 0 c = 0
  /-- Each label of the first kind is a label of the second kind. -/
  exists_right : ∀ k c, ∃ d, P k c = Q k d
  /-- Each label of the second kind is a label of the first kind. -/
  exists_left : ∀ k d, ∃ c, P k c = Q k d
  /-- Labels of related threads occur close together for the second labelling. -/
  adj_right : ∀ k c d, Rel c d → P k c ≠ 0 → P k d ≠ 0 →
    ∃ x y, (graph k).E (x.at k) (y.at k) ∧ Q k x = P k c ∧ Q k y = P k d
  /-- Labels of related threads occur close together for the first labelling. -/
  adj_left : ∀ k c d, Rel c d → Q k c ≠ 0 → Q k d ≠ 0 →
    ∃ x y, (graph k).E (x.at k) (y.at k) ∧ P k x = Q k c ∧ P k y = Q k d
  /-- At the boundary the labels are the same. -/
  boundary : ∀ k c d, Rel c d → P k c ≠ 0 → P k d = 0 → P k c = Q k c
  /-- The marked threads have the same label. -/
  marks : ∀ k, P k a ≠ 0 ∧ P k a = Q k b
  /-- Equal labels stay equal at earlier steps. -/
  coarser : ∀ k c d, P (k + 1) c = Q (k + 1) d → P k c = Q k d
  /-- The first labellings are fine. -/
  fine_left : ∀ k c d, P k c = P k d → P k c ≠ 0 → (graph k).E (c.at k) (d.at k)
  /-- The second labellings are fine. -/
  fine_right : ∀ k c d, Q k c = Q k d → Q k c ≠ 0 → (graph k).E (c.at k) (d.at k)

namespace Ladder

variable {a b : Thread} {P Q : ℕ → Thread → ℕ}

theorem symm (h : Ladder a b P Q) : Ladder b a Q P where
  continuous_left := h.continuous_right
  continuous_right := h.continuous_left
  out k c := (h.out k c).symm
  zero k c := by rw [← h.out, ← h.out, h.zero]
  exists_right k c := (h.exists_left k c).imp fun _ ↦ Eq.symm
  exists_left k c := (h.exists_right k c).imp fun _ ↦ Eq.symm
  adj_right := h.adj_left
  adj_left := h.adj_right
  boundary k c d hcd hc hd :=
    (h.boundary k c d hcd (fun h' ↦ hc ((h.out k c).mp h')) ((h.out k d).mpr hd)).symm
  marks k := ⟨(h.marks k).2 ▸ (h.marks k).1, (h.marks k).2.symm⟩
  coarser k c d hcd := (h.coarser k d c hcd.symm).symm
  fine_left := h.fine_right
  fine_right := h.fine_left

/-- A thread corresponds to a thread with the same labels. Outside the region it corresponds to
itself. -/
@[expose] def Corr (P Q : ℕ → Thread → ℕ) (c d : Thread) : Prop :=
  (P 0 c = 0 ∧ c = d) ∨ (P 0 c ≠ 0 ∧ ∀ k, P k c = Q k d)

theorem corr_symm (h : Ladder a b P Q) {c d : Thread} (hcd : Corr P Q c d) : Corr Q P d c := by
  rcases hcd with ⟨h0, rfl⟩ | ⟨h0, hk⟩
  · exact Or.inl ⟨(h.out 0 c).mp h0, rfl⟩
  · exact Or.inr ⟨hk 0 ▸ h0, fun k ↦ (hk k).symm⟩

theorem isClosed_corr (h : Ladder a b P Q) : IsClosed {p : Thread × Thread | Corr P Q p.1 p.2} := by
  have h1 : IsClosed {p : Thread × Thread | P 0 p.1 = 0 ∧ p.1 = p.2} :=
    ((isClosed_discrete ({0} : Set ℕ)).preimage ((h.continuous_left 0).comp continuous_fst)).inter
      (isClosed_eq continuous_fst continuous_snd)
  have h2 : IsClosed {p : Thread × Thread | P 0 p.1 ≠ 0} :=
    (isClosed_discrete {n : ℕ | n ≠ 0}).preimage ((h.continuous_left 0).comp continuous_fst)
  have h3 : IsClosed {p : Thread × Thread | ∀ k, P k p.1 = Q k p.2} := by
    rw [show {p : Thread × Thread | ∀ k, P k p.1 = Q k p.2} =
      ⋂ k, {p : Thread × Thread | P k p.1 = Q k p.2} from by ext; simp]
    exact isClosed_iInter fun k ↦ isClosed_eq ((h.continuous_left k).comp continuous_fst)
      ((h.continuous_right k).comp continuous_snd)
  exact h1.union (h2.inter h3)

theorem exists_corr (h : Ladder a b P Q) (c : Thread) : ∃ d, Corr P Q c d := by
  by_cases h0 : P 0 c = 0
  · exact ⟨c, Or.inl ⟨h0, rfl⟩⟩
  let S (k : ℕ) : Set Thread := {d | P k c = Q k d}
  have hS (k : ℕ) : IsClosed (S k) := isClosed_eq continuous_const (h.continuous_right k)
  obtain ⟨d, hd⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun k d hd ↦ h.coarser k c d hd) (fun k ↦ h.exists_right k c) (hS 0).isCompact hS
  exact ⟨d, Or.inr ⟨h0, fun k ↦ mem_iInter.mp hd k⟩⟩

theorem rel_of_corr (h : Ladder a b P Q) {c d c' d' : Thread} (hcd : Corr P Q c d)
    (hcd' : Corr P Q c' d') (hc : Rel c c') : Rel d d' := by
  have mixed {c d c' : Thread} (h0 : P 0 c ≠ 0) (hk : ∀ k, P k c = Q k d) (h0' : P 0 c' = 0)
      (hc : Rel c c') : Rel d c' := by
    refine Rel.trans (fun k ↦ ?_) hc
    have h1 : P k c ≠ 0 := fun h1 ↦ h0 ((h.zero k c).mp h1)
    have h2 := h.boundary k c c' hc h1 ((h.zero k c').mpr h0')
    exact h.fine_right k d c ((hk k).symm.trans h2) (hk k ▸ h1)
  rcases hcd with ⟨h0, rfl⟩ | ⟨h0, hk⟩ <;> rcases hcd' with ⟨h0', rfl⟩ | ⟨h0', hk'⟩
  · exact hc
  · exact (mixed h0' hk' h0 hc.symm).symm
  · exact mixed h0 hk h0' hc
  · intro n
    have h1 : P (n + 2) c ≠ 0 := fun h1 ↦ h0 ((h.zero _ c).mp h1)
    have h1' : P (n + 2) c' ≠ 0 := fun h1 ↦ h0' ((h.zero _ c').mp h1)
    obtain ⟨x, y, hxy, hx, hy⟩ := h.adj_right (n + 2) c c' hc h1 h1'
    have h2 := h.fine_right (n + 2) d x ((hk _).symm.trans hx.symm) (hk _ ▸ h1)
    have h3 := h.fine_right (n + 2) y d' (hy.trans (hk' _)) (hy.symm ▸ h1')
    have h4 : (graph (n + 1)).E (d.at (n + 1)) (y.at (n + 1)) := by
      rw [← down_at d (n + 1), ← down_at y (n + 1)]
      exact E_down_trans h2 hxy
    have h5 : (graph (n + 1)).E (y.at (n + 1)) (d'.at (n + 1)) :=
      E_of_le (Nat.le_succ (n + 1)) h3
    rw [← down_at d n, ← down_at d' n]
    exact E_down_trans h4 h5

/-- A ladder defines a map of the curve. -/
theorem exists_map (h : Ladder a b P Q) :
    ∃ f : Curve → Curve, Continuous f ∧ ∀ c d, Corr P Q c d → f (q c) = q d := by
  choose g hg using h.exists_corr
  let f (x : Curve) : Curve := q (g (Function.surjInv q_surjective x))
  have hf (c d) (hcd : Corr P Q c d) : f (q c) = q d :=
    q_eq.mpr (h.rel_of_corr (hg _) hcd (q_eq.mp (Function.surjInv_eq q_surjective _)))
  refine ⟨f, continuous_iff_isClosed.mpr fun F hF ↦ ?_, hf⟩
  have h1 : f ⁻¹' F = q '' (Prod.fst '' ({p : Thread × Thread | Corr P Q p.1 p.2} ∩
      Prod.snd ⁻¹' (q ⁻¹' F))) := by
    ext x
    constructor
    · intro hx
      obtain ⟨c, rfl⟩ := q_surjective x
      refine ⟨c, ⟨(c, g c), ⟨hg c, ?_⟩, rfl⟩, rfl⟩
      change q (g c) ∈ F
      rw [← hf c _ (hg c)]
      exact hx
    · rintro ⟨c, ⟨⟨c, d⟩, ⟨hcd, hd⟩, rfl⟩, rfl⟩
      change f (q c) ∈ F
      rw [hf c d hcd]
      exact hd
  rw [h1]
  exact isClosed_image ((h.isClosed_corr.inter
    ((hF.preimage continuous_q).preimage continuous_snd)).isCompact.image continuous_fst).isClosed

/-- A ladder defines a homeomorphism of the curve. -/
theorem exists_homeomorph (h : Ladder a b P Q) :
    ∃ e : Curve ≃ₜ Curve, e (q a) = q b ∧ ∀ c, P 0 c = 0 → e (q c) = q c := by
  obtain ⟨f, hf, hfc⟩ := h.exists_map
  obtain ⟨g, hg, hgc⟩ := h.symm.exists_map
  have key {a b : Thread} {P Q : ℕ → Thread → ℕ} (h : Ladder a b P Q) {f g : Curve → Curve}
      (hf : ∀ c d, Corr P Q c d → f (q c) = q d) (hg : ∀ c d, Corr Q P c d → g (q c) = q d)
      (x : Curve) : g (f x) = x := by
    obtain ⟨c, rfl⟩ := q_surjective x
    obtain ⟨d, hd⟩ := h.exists_corr c
    rw [hf c d hd, hg d c (h.corr_symm hd)]
  exact ⟨⟨⟨f, g, key h hfc hgc, key h.symm hgc hfc⟩, hf, hg⟩,
    hfc a b (Or.inr ⟨(h.marks 0).1, fun k ↦ (h.marks k).2⟩),
    fun c hc ↦ hfc c c (Or.inl ⟨hc, rfl⟩)⟩

end Ladder

/-- Each state starts a ladder. -/
theorem State.exists_ladder {a b : Thread} {m : ℕ} {p q : (graph m).V → ℕ}
    (h : State a b m p q) : ∃ P Q, Ladder a b P Q ∧ ∀ c, P 0 c = 0 ↔ p (c.at m) = 0 := by
  let Stage : Type := {s : Σ n : ℕ, ((graph n).V → ℕ) × ((graph n).V → ℕ) //
    State a b s.1 s.2.1 s.2.2}
  have step (k : ℕ) (s : Stage) : ∃ s' : Stage, k ≤ s'.val.1 ∧
      (∀ c d : Thread, s'.val.2.1 (c.at _) = s'.val.2.1 (d.at _) → s'.val.2.1 (c.at _) ≠ 0 →
        (graph k).E (c.at k) (d.at k)) ∧
      (∀ c d : Thread, s'.val.2.2 (c.at _) = s'.val.2.2 (d.at _) → s'.val.2.2 (c.at _) ≠ 0 →
        (graph k).E (c.at k) (d.at k)) ∧
      (∀ c d : Thread, s'.val.2.1 (c.at _) = s'.val.2.2 (d.at _) →
        s.val.2.1 (c.at _) = s.val.2.2 (d.at _)) ∧
      ∀ c : Thread, s'.val.2.1 (c.at _) = 0 ↔ s.val.2.1 (c.at _) = 0 := by
    obtain ⟨n, p', q', h1, h2, h3⟩ := s.property.exists_fine k
    exact ⟨⟨⟨n, p', q'⟩, h2⟩, h1, h3⟩
  choose next h1 h2 h3 h4 h5 using step
  let s (k : ℕ) : Stage := Nat.rec (next 0 ⟨⟨m, p, q⟩, h⟩) (fun k s ↦ next (k + 1) s) k
  have hlevel (k : ℕ) : k ≤ (s k).val.1 := by cases k <;> exact h1 _ _
  have hleft (k : ℕ) (c d : Thread) (hcd : (s k).val.2.1 (c.at _) = (s k).val.2.1 (d.at _))
      (hc : (s k).val.2.1 (c.at _) ≠ 0) : (graph k).E (c.at k) (d.at k) := by
    cases k <;> exact h2 _ _ c d hcd hc
  have hright (k : ℕ) (c d : Thread) (hcd : (s k).val.2.2 (c.at _) = (s k).val.2.2 (d.at _))
      (hc : (s k).val.2.2 (c.at _) ≠ 0) : (graph k).E (c.at k) (d.at k) := by
    cases k <;> exact h3 _ _ c d hcd hc
  have hadj {n k : ℕ} (hk : k ≤ n) {a b : Thread} {p q : (graph n).V → ℕ} (h : State a b n p q)
      (c d : Thread) (hcd : Rel c d) (hc : p (c.at n) ≠ 0) (hd : p (d.at n) ≠ 0) :
      ∃ x y : Thread, (graph k).E (x.at k) (y.at k) ∧ q (x.at n) = p (c.at n) ∧
        q (y.at n) = p (d.at n) := by
    by_cases hne : p (c.at n) = p (d.at n)
    · obtain ⟨v, hv⟩ := (h.labels _).mp ⟨c.at n, rfl⟩
      obtain ⟨x, rfl⟩ := exists_thread n v
      exact ⟨x, x, (graph k).refl _, hv, hv.trans hne⟩
    · obtain ⟨v, w, hvw, hv, hw⟩ := (h.adj _ _ hc hd hne).mp ⟨_, _, hcd n, rfl, rfl⟩
      obtain ⟨x, rfl⟩ := exists_thread n v
      obtain ⟨y, rfl⟩ := exists_thread n w
      exact ⟨x, y, E_of_le hk hvw, hv, hw⟩
  have hcont (n : ℕ) (f : (graph n).V → ℕ) : Continuous fun c : Thread ↦ f (c.at n) :=
    continuous_of_discreteTopology.comp (continuous_at n)
  have hzero (k : ℕ) (c : Thread) :
      (s k).val.2.1 (c.at _) = 0 ↔ (s 0).val.2.1 (c.at _) = 0 := by
    induction k with
    | zero => exact Iff.rfl
    | succ k ih => exact (h5 _ _ c).trans ih
  refine ⟨fun k c ↦ (s k).val.2.1 (c.at _), fun k c ↦ (s k).val.2.2 (c.at _), ?_,
    fun c ↦ h5 _ _ c⟩
  exact {
    continuous_left := fun k ↦ hcont _ _
    continuous_right := fun k ↦ hcont _ _
    out := fun k c ↦ (s k).property.out _
    zero := hzero
    exists_right := fun k c ↦ by
      obtain ⟨v, hv⟩ := ((s k).property.labels _).mp ⟨c.at _, rfl⟩
      obtain ⟨x, rfl⟩ := exists_thread _ v
      exact ⟨x, hv.symm⟩
    exists_left := fun k c ↦ by
      obtain ⟨v, hv⟩ := ((s k).property.labels _).mpr ⟨c.at _, rfl⟩
      obtain ⟨x, rfl⟩ := exists_thread _ v
      exact ⟨x, hv⟩
    adj_right := fun k ↦ hadj (hlevel k) (s k).property
    adj_left := fun k ↦ hadj (hlevel k) (s k).property.symm
    boundary := fun k c d hcd ↦ (s k).property.boundary _ _ (hcd _)
    marks := fun k ↦ by
      obtain ⟨t, h0, h6, h7⟩ := (s k).property.marks
      have h8 := h6 _ ⟨a, Rel.refl a, rfl⟩
      have h9 := h7 _ ⟨b, Rel.refl b, rfl⟩
      exact ⟨h8.symm ▸ h0, h8.trans h9.symm⟩
    coarser := fun k ↦ h4 _ _
    fine_left := hleft
    fine_right := hright }

/-- The curve is strongly locally homogeneous. -/
instance : StronglyLocallyHomogeneousSpace Curve := by
  classical
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨a₀, rfl⟩ := q_surjective x
  obtain ⟨n, -, hn⟩ := exists_level hW hx 0
  refine ⟨star n (a₀.at n), isOpen_star _ _, self_mem_star n a₀, (star_subset _ _).trans hn,
    fun x hx y hy ↦ ?_⟩
  obtain ⟨a, rfl⟩ := q_surjective x
  obtain ⟨b, rfl⟩ := q_surjective y
  let p (v : (graph n).V) : ℕ := if (graph n).E v (a₀.at n) then 1 else 0
  have h1 (v) (hv : (graph n).E v (a₀.at n)) : p v = 1 := ite_eq_left hv
  have h0 (v) (hv : ¬ (graph n).E v (a₀.at n)) : p v = 0 := ite_eq_right hv
  have hconn (t : ℕ) (ht : t ≠ 0) : (graph n).Conn {v | p v = t} := by
    by_cases ht1 : t = 1
    · rw [show {v | p v = t} = {v | (graph n).E v (a₀.at n)} from ?_]
      · exact conn_ball _ _
      · ext v
        by_cases hv : (graph n).E v (a₀.at n)
        · exact iff_of_true ((h1 v hv).trans ht1.symm) hv
        · exact iff_of_false (fun h ↦ ht (h.symm.trans (h0 v hv))) hv
    · intro B hB ⟨v, hv⟩
      by_cases hv' : (graph n).E v (a₀.at n)
      · exact absurd ((hB hv).symm.trans (h1 v hv')) ht1
      · exact absurd ((hB hv).symm.trans (h0 v hv')) ht
  have hstate : State a b n p p :=
    { out := fun _ ↦ Iff.rfl
      conn_left := hconn
      conn_right := hconn
      labels := fun _ ↦ Iff.rfl
      adj := fun _ _ _ _ _ ↦ Iff.rfl
      boundary := fun _ _ _ _ _ ↦ rfl
      marks := ⟨1, one_ne_zero, fun v ⟨c, hc, hcv⟩ ↦ hcv ▸ h1 _ (mem_star.mp hx c hc),
        fun v ⟨c, hc, hcv⟩ ↦ hcv ▸ h1 _ (mem_star.mp hy c hc)⟩ }
  obtain ⟨P, Q, hL, hP⟩ := hstate.exists_ladder
  obtain ⟨e, he, hfix⟩ := hL.exists_homeomorph
  refine ⟨e, he, fun z hz ↦ ?_⟩
  obtain ⟨c, hc, rfl⟩ := not_not.mp hz
  exact hfix c ((hP c).mpr (h0 _ hc))

/-- The curve is countable dense homogeneous. -/
instance : CountableDenseHomogeneousSpace Curve :=
  Solutions.StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Resolved.GraphCurve
