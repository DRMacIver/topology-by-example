/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Triangles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Removing an ear of a polygonal chain

The parity of the triangles in a fan rules out outside vertices in an
obstructed corner. A minimal clear diagonal therefore yields an empty
corner even in the absence of a prescribed closing edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Adding the parity tests along a subchain

Parity differences across an edge outside the closed polygon arise
twice at the common rays and cancel.
-/

section

/-- Running sum modulo two. -/
def fold (f : ℕ → Bool) : ℕ → Bool
  | 0 => false
  | n + 1 => xor (fold f n) (f n)

/-- Parity on a consecutive interval of indices. -/
def edgeSum (f : ℕ → Bool) (m n : ℕ) := xor (fold f m) (fold f n)

variable {f g s : ℕ → Bool} {m n : ℕ}

private theorem xor_four (a b c d : Bool) : xor (xor a b) (xor c d) =
    xor (xor a c) (xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

private theorem xor_cancel (a b c : Bool) : xor (xor a b) (xor b c) = xor a c := by
  cases a <;> cases b <;> cases c <;> rfl

theorem edgeSum_succ (f : ℕ → Bool) (m n) :
    edgeSum f m (n + 1) = xor (edgeSum f m n) (f n) := by
  rw [edgeSum, fold, edgeSum, Bool.xor_assoc]

theorem edgeSum_eq (hm : m ≤ n)
    (h : ∀ i, m ≤ i → i < n → f i = xor (s i) (s (i + 1))) :
    edgeSum f m n = xor (s m) (s n) := by
  induction n, hm using Nat.le_induction with
  | base => simp [edgeSum]
  | succ n he ih =>
    rw [edgeSum_succ, h n he (Nat.lt_succ_self n), ih (fun i hi hj ↦ h i hi (Nat.lt_succ_of_lt hj)),
      xor_cancel]

theorem edgeSum_zero (hm : m ≤ n) (h : ∀ i, m ≤ i → i < n → f i = false) :
    edgeSum f m n = false :=
  edgeSum_eq (s := fun _ ↦ false) hm h

theorem edgeSum_xor (hm : m ≤ n) :
    xor (edgeSum f m n) (edgeSum g m n) = edgeSum (fun i ↦ xor (f i) (g i)) m n := by
  induction n, hm using Nat.le_induction with
  | base => simp [edgeSum]
  | succ n _ ih => rw [edgeSum_succ, edgeSum_succ g, edgeSum_succ, xor_four, ih]

/-- Parity of the triangles over a subchain and the closing side. -/
def fan (P : ℕ → Plane) (m n v z : ℕ) : Bool :=
  xor (edgeSum (fun i ↦ bit (Inside (P v) (P i) (P (i + 1)) (P z))) m n)
    (bit (Inside (P v) (P m) (P n) (P z)))

theorem fan_eq {P : ℕ → Plane} {v z w : ℕ} (hm : m ≤ n)
    (hs : ∀ i, m ≤ i → i < n → xor
      (bit (Inside (P v) (P i) (P (i + 1)) (P z)))
      (bit (Inside (P v) (P i) (P (i + 1)) (P w))) = xor (s i) (s (i + 1)))
    (hc : xor (bit (Inside (P v) (P m) (P n) (P z)))
      (bit (Inside (P v) (P m) (P n) (P w))) = xor (s m) (s n)) :
    fan P m n v z = fan P m n v w := by
  have he : xor (fan P m n v z) (fan P m n v w) = false := by
    rw [fan, fan, xor_four, edgeSum_xor hm, edgeSum_eq hm hs, hc, Bool.xor_self]
  exact (show ∀ a b : Bool, xor a b = false → a = b from by decide) _ _ he

end

/-!
## Parity along the exterior parts of a chain

Moving from one vertex to its neighbour along the portion of the chain
outside the chosen interval preserves fan parity. At a strictly leftmost
or rightmost endpoint that parity is zero.
-/

section

variable {P : ℕ → Plane} {N m n i j v z : ℕ}

private theorem no_repeated (a b : Plane) {z' : Plane} : ¬Inside a a b z' := by
  intro h
  have e := h.1
  simp at e

private theorem across (a b p q : Plane) : bit (Cross a b p q) = bit (Cross b a p q) :=
  bit_congr ⟨Cross.swap, Cross.swap⟩

private theorem fan_step {a b c p q : Plane}
    (ha : turn p q a ≠ 0) (hb : turn p q b ≠ 0) (hc : turn p q c ≠ 0)
    (hf : ¬Cross b c p q) (h₁ : a ≠ b → Off p q a b) (h₂ : Off p q b c)
    (h₃ : c ≠ a → Off p q c a) :
    xor (bit (Inside a b c p)) (bit (Inside a b c q)) =
      xor (bit (Cross a b p q)) (bit (Cross a c p q)) := by
  by_cases h : a = b
  · subst b
    have he : ¬Cross a a p q := fun h ↦ by simpa [Split] using h.1
    rw [bit_no (no_repeated _ _), bit_no (no_repeated _ _), bit_no he, bit_no hf]
  by_cases k : c = a
  · subst c
    have he : ¬Cross a a p q := fun h ↦ by simpa [Split] using h.1
    have hno (w) : ¬Inside a b a w := fun h ↦ no_repeated _ _ h.rot.rot
    rw [bit_no (hno _), bit_no (hno _), across a b, bit_no he, bit_no hf]
  rw [parity ha hb hc (h₁ h) h₂ (h₃ k), bit_no hf, Bool.false_xor, across c a]

theorem Window.step (h : Window P N m n) (hp : Chain P N) (hv : m ≤ v) (hv' : v ≤ n)
    (hz : z < N) (he : z + 1 < m ∨ n < z) :
    fan P m n v z = fan P m n v (z + 1) := by
  have hn := h.bound
  have hh := h.span
  have hk (k) (hm : m ≤ k) (hn' : k ≤ n) : turn (P z) (P (z+1)) (P k) ≠ 0 :=
    hp.general _ hz.le _ hz _ (hn'.trans hn) (by omega) (by omega) (by omega)
  have ho (a b) (ha : m ≤ a) (ha' : a ≤ n) (hb : m ≤ b) (hb' : b ≤ n)
      (e : a ≠ b) : Off (P z) (P (z+1)) (P a) (P b) :=
    ⟨hp.general a (ha'.trans hn) b (hb'.trans hn) z hz.le e (by omega) (by omega),
     hp.general a (ha'.trans hn) b (hb'.trans hn) _ hz e (by omega) (by omega)⟩
  have hb (i j) (hi : m ≤ i) (hij : i < j) (hj : j ≤ n) (hc : Clear P N i j) :=
    fan_step (hk v hv hv') (hk i hi (hij.le.trans hj)) (hk j (hi.trans hij.le) hj)
      (hc z hz) (fun e ↦ ho v i hv hv' hi (hij.le.trans hj) (ne_of_apply_ne P e))
      (ho i j hi (hij.le.trans hj) (hi.trans hij.le) hj hij.ne)
      (fun e ↦ ho j v (hi.trans hij.le) hj hv hv' (ne_of_apply_ne P e))
  refine fan_eq (s := fun i ↦ bit (Cross (P v) (P i) (P z) (P (z + 1))))
    (by omega) (fun i hi hi' ↦ hb i _ hi (by omega) hi' (hp.simple i (hi'.trans_le hn))) ?_
  exact hb m n le_rfl (by omega) le_rfl (h.closed.resolve_left (by omega))

theorem fan_zero (hv : m ≤ v) (hv' : v ≤ n) (he : (∀ k, m ≤ k → k ≤ n → (P z).1 < (P k).1) ∨
    (∀ k, m ≤ k → k ≤ n → (P k).1 < (P z).1)) : fan P m n v z = false := by
  let q : Plane := ((P z).1, (P z).2 + 1)
  have hturn (k) : turn (P z) q (P k) = (P z).1 - (P k).1 := by unfold turn q; dsimp; ring
  have hs (i) (hi : m ≤ i) (hj : i ≤ n) : 0 < turn (P z) q (P v) * turn (P z) q (P i) := by
    rw [hturn, hturn]
    rcases he with h | h
    · exact mul_pos_of_neg_of_neg (sub_neg.mpr (h _ hv hv')) (sub_neg.mpr (h _ hi hj))
    exact mul_pos (sub_pos.mpr (h _ hv hv')) (sub_pos.mpr (h _ hi hj))
  rw [fan, edgeSum_zero (hv.trans hv') (fun i hi hj ↦
    bit_no (not_inside_same (hs i hi hj.le) (hs _ (by omega) hj))),
    bit_no (not_inside_same (hs m le_rfl (hv.trans hv')) (hs n (hv.trans hv') le_rfl))]
  rfl

end

/-!
## Testing which indices lie in the subchain

The parity at an exterior vertex vanishes. A visible interior point has
parity one, as the side test changes exactly once at the apex.
-/

section

variable {P : ℕ → Plane} {N m n v w : ℕ} {p q : Plane}

theorem Window.external (h : Window P N m n) (hp : Chain P N) (hv : m ≤ v) (hv' : v ≤ n)
    (hw : w ≤ N) (he : w < m ∨ n < w) : fan P m n v w = false := by
  have hn := h.bound
  have hs := h.span
  rcases he with he | he
  · induction w with
    | zero =>
      exact fan_zero hv hv' (.inl (fun i hi hj ↦ hp.left i (hj.trans hn) (he.trans_le hi)))
    | succ w ih =>
      rw [← h.step hp hv hv' hw (.inl he)]
      exact ih (by omega) (by omega)
  have hz : fan P m n v N = false :=
    fan_zero hv hv' (.inr (fun i _ hi ↦ hp.right i (by omega)))
  suffices ∀ k, w ≤ k → k ≤ N → fan P m n v w = fan P m n v k from (this _ hw le_rfl).trans hz
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => exact fun _ ↦ rfl
  | succ k hk ih =>
    intro hk'
    exact (ih (by omega)).trans (h.step hp hv hv' hk' (.inr (he.trans_le hk)))

private theorem triangle_side (hg : General P N) (hv : Apex P m n v p q)
    (hn : n ≤ N) (hw : w ≤ N) (he : w < m ∨ n < w)
    (hlt : turn p q (P w) < turn p q (P v))
    (i j : ℕ) (hi : m ≤ i) (hij : i < j) (hj : j ≤ n) (hiv : i ≠ v) (hjv : j ≠ v)
    (hc : ¬Cross (P v) (P w) (P i) (P j)) :
    bit (Inside (P v) (P i) (P j) (P w)) =
      xor (side (P v) (P w) (P i)) (side (P v) (P w) (P j)) := by
  have hm := hv.start
  have hk := hv.finish
  have hh := inside_visible_iff hlt (hv.high i hi (by omega)) (hv.high j (by omega) hj)
    (hg v (by omega) i (by omega) j (by omega) (by omega) hij.ne hjv.symm)
    (hg i (by omega) j (by omega) w hw hij.ne (by omega) (by omega)) hc
  rw [bit_congr hh]
  exact split_bit (hg v (by omega) w hw i (by omega) (by omega) (by omega) hiv.symm)
    (hg v (by omega) w hw j (by omega) (by omega) (by omega) hjv.symm)

private theorem change_side {s : ℕ → Bool} (h : m < v) (h' : v < n)
    (he : xor (s (v - 1)) (s (v + 1)) = true)
    {f : ℕ → Bool}
    (hreg : ∀ i, m ≤ i → i < n → i ≠ v → i + 1 ≠ v → f i = xor (s i) (s (i + 1)))
    (hl : f (v - 1) = false) (hr : f v = false) :
    xor (edgeSum f m n) (xor (s m) (s n)) = true := by
  let u (i : ℕ) := if i < v then s i else if i = v then s (v - 1) else !(s i)
  have hu (i) (hi : m ≤ i) (hj : i < n) : f i = xor (u i) (u (i + 1)) := by
    by_cases hh : i = v
    · subst i
      have e : s (v - 1) = !(s (v + 1)) :=
        (show ∀ a b : Bool, xor a b = true → a = !b from by decide) _ _ he
      simp [u, hr, e]
    by_cases hk : i + 1 = v
    · subst v
      simpa [u] using hl
    rw [hreg i hi hj hh hk]
    rcases lt_or_gt_of_ne hh with ht | ht
    · simp [u, ht, show i + 1 < v by omega]
    have hnot : ∀ a b : Bool, xor a b = xor (!a) (!b) := by decide
    simp only [u, ht.not_gt, show ¬i + 1 < v by omega, hh, hk, ite_false]
    exact hnot _ _
  rw [edgeSum_eq (h.le.trans h'.le) hu]
  have h₁ : u m = s m := by simp [u, h]
  have h₂ : u n = !(s n) := by simp [u, h'.not_gt, h'.ne']
  rw [h₁, h₂]
  exact (show ∀ a b : Bool, xor (xor a (!b)) (xor a b) = true from by decide) _ _

theorem Window.internal (h : Window P N m n) (hp : Chain P N) (hv : Apex P m n v p q)
    (hw : w ≤ N) (hc : Clear P N v w)
    (hclose : Clear P N m n → ¬Cross (P v) (P w) (P m) (P n))
    (hi : Inside (P (v - 1)) (P v) (P (v + 1)) (P w)) : m ≤ w ∧ w ≤ n := by
  by_contra! hout
  have he : w < m ∨ n < w := by omega
  have ha := hv.start
  have hb := hv.finish
  have hn := h.bound
  have hg := hp.general
  have hl := hi.rot.lower hv.pos (hv.high _ (by omega) hb) (hv.high _ (by omega) (by omega))
  have hs := triangle_side hg hv hn hw he hl
  have he' : xor (side (P v) (P w) (P (v - 1))) (side (P v) (P w) (P (v + 1))) = true := by
    rw [← split_bit (hg v (by omega) w hw _ (by omega) (by omega) (by omega) (by omega))
      (hg v (by omega) w hw _ (by omega) (by omega) (by omega) (by omega))]
    exact bit_yes hi.rot.split.flip
  have ht : fan P m n v w = true := by
    rw [fan, hs m n le_rfl (by omega) le_rfl ha.ne hb.ne'
      (hclose (h.closed.resolve_left (by omega)))]
    apply change_side (s := fun i ↦ side (P v) (P w) (P i)) ha hb he'
    · exact fun i h₁ h₂ h₃ h₄ ↦ hs i _ h₁ (by omega) h₂ h₃ h₄ (hc _ (by omega))
    · rw [Nat.sub_add_cancel (by omega : 1 ≤ v)]
      exact bit_no fun h ↦ by simpa using h.finish
    exact bit_no fun h ↦ by simpa using h.start
  rw [h.external hp ha.le hb.le hw he] at ht
  contradiction

end

/-!
## An empty corner in a polygonal crossing

Choose a shortest clear diagonal if one exists, otherwise take the whole
chain. A vertex visible inside an extreme corner would give a strictly
shorter clear diagonal, since the parity test places it in the subchain.
-/

section

variable {P : ℕ → Plane} {N m n v w : ℕ} {p q : Plane}

/-- An internal vertex with no original vertex strictly inside its corner triangle. -/
structure Ear (P : ℕ → Plane) (N v : ℕ) : Prop where
  /-- Not the first vertex. -/
  start : 0 < v
  /-- Not the last vertex. -/
  finish : v < N
  /-- No vertex in the triangle interior. -/
  empty : ∀ i ≤ N, ¬Inside (P (v - 1)) (P v) (P (v + 1)) (P i)

theorem Chain.corner_clear (h : Chain P N) (hv : 0 < v) (hv' : v < N)
    (hw : Inside (P (v - 1)) (P v) (P (v + 1)) (P w))
    (hmax : ∀ i ≤ N, Inside (P (v - 1)) (P v) (P (v + 1)) (P i) →
      altitude (P (v - 1)) (P v) (P (v + 1)) (P i) ≤
      altitude (P (v - 1)) (P v) (P (v + 1)) (P w))
    (i j : ℕ) (hi : i ≤ N) (hj : j ≤ N) (hc : Clear P N i j) :
    ¬Cross (P v) (P w) (P i) (P j) := by
  have ho (k : ℕ) (hk : k ≤ N) (hl : 0 < altitude (P (v - 1)) (P v) (P (v + 1)) (P k))
      (hn : k ≠ v) : turn (P (v - 1)) (P v) (P k) ≠ 0 ∧ turn (P v) (P (v + 1)) (P k) ≠ 0 := by
    have h₁ : k ≠ v - 1 := by rintro rfl; simp [altitude] at hl
    have h₂ : k ≠ v + 1 := by rintro rfl; simp [altitude] at hl
    exact ⟨h.general _ (by omega) _ hv'.le k hk (by omega) hn.symm h₁.symm,
      h.general _ hv'.le _ hv' k hk (by omega) h₂.symm hn.symm⟩
  refine visible hw (fun hl hn ↦ ho i hi hl ?_) (fun hl hn ↦ ho j hj hl ?_)
    ?_ (fun he ↦ hc _ hv' he.symm) (hmax i hi) (hmax j hj)
  · rintro rfl
    simp at hn
  · rintro rfl
    simp at hn
  · intro hh
    apply hc (v - 1) (by omega)
    rw [Nat.sub_add_cancel hv]
    exact hh.symm

theorem Window.ear (h : Window P N m n) (hp : Chain P N) (hv : Apex P m n v p q) :
    Ear P N v := by
  have ha := hv.start
  have hb := hv.finish
  have hn := h.bound
  refine ⟨by omega, by omega, fun i hi he ↦ ?_⟩
  let S := {j ∈ Iic N | Inside (P (v - 1)) (P v) (P (v + 1)) (P j)}
  obtain ⟨w, ⟨hw, hw'⟩, ht⟩ := Set.exists_max_image S
    (fun j ↦ altitude (P (v - 1)) (P v) (P (v + 1)) (P j))
    ((finite_Iic _).sep _) ⟨i, hi, he⟩
  have hc := hp.corner_clear (by omega) (by omega) hw' (fun j hj h ↦ ht j ⟨hj, h⟩)
  have hd : Clear P N v w := fun k hk ↦ hc k _ hk.le hk (hp.simple k hk)
  obtain ⟨hm, hu⟩ := h.internal hp hv hw hd (hc m n (by omega) hn) hw'
  obtain ⟨h₁, h₂, h₃⟩ := hw'.ne_vertices
  have h₄ := ne_of_apply_ne P h₁
  have h₅ := ne_of_apply_ne P h₂
  have h₆ := ne_of_apply_ne P h₃
  rcases lt_or_gt_of_ne h₅ with hl | hl
  · exact h.minimal w v hm (by omega) hb.le (.inr hb) hd.symm
  exact h.minimal v w ha.le (by omega) hu (.inl ha) hd

theorem Chain.ear (h : Chain P N) (hn : 2 ≤ N) : ∃ v, Ear P N v := by
  obtain ⟨m, n, hw⟩ := exists_window P hn
  obtain ⟨v, p, q, hv⟩ := hw.apex h.general
  exact ⟨v, hw.ear h hv⟩

end

/-!
## The remaining edges miss the corner

No edge other than the two sides being replaced can visit the interior
or the open base of an ear.
-/

section

variable {P : ℕ → Plane} {N v i j : ℕ}

theorem Ear.no_core (h : Ear P N v) (hg : General P N) (hi : i ≤ N) :
    ¬Core (P (v - 1)) (P v) (P (v + 1)) (P i) := by
  intro he
  have hv := h.start
  have hn := h.finish
  have him : i ≠ v - 1 := by
    rintro rfl
    have e := he.1
    simp at e
  have hip : i ≠ v + 1 := by
    rintro rfl
    have e := he.2.1
    simp at e
  have hz := hg (v+1) hn (v-1) (by omega) i hi (by omega) him.symm hip.symm
  exact h.empty i hi (inside_of_same he.1 he.2.1 (lt_of_le_of_ne he.2.2
    (mul_ne_zero hz (mul_ne_zero_iff.mp he.1.ne').2).symm))

private theorem Ear.high (h : Ear P N v) (hp : Chain P N)
    (hi : i ≤ N) (hc : Clear P N i j)
    (hb : turn (P i) (P j) (P v) ≠ 0)
    (hn : turn (P i) (P j) (P (v - 1)) ≠ 0 ∨ turn (P i) (P j) (P (v + 1)) ≠ 0)
    (hh : 0 < altitude (P (v - 1)) (P v) (P (v + 1)) (P i))
    {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    ¬Core (P (v - 1)) (P v) (P (v + 1)) (mix (P i) (P j) s) := by
  have hv := h.start
  have hf := h.finish
  have him : i ≠ v - 1 := by rintro rfl; simp [altitude] at hh
  have hip : i ≠ v + 1 := by rintro rfl; simp [altitude] at hh
  have hiv : i ≠ v := by rintro rfl; simp at hb
  intro he
  apply h.empty i hi
  refine inside_of_core hs he hb hn
    (hp.general _ (by omega) _ hf.le i hi (by omega) hiv.symm him.symm)
    (hp.general _ hf.le _ hf i hi (by omega) hip.symm hiv.symm)
    ?_ (fun ho ↦ hc _ hf ho.symm) hh
  intro ho
  apply hc (v - 1) (by omega)
  rw [Nat.sub_add_cancel hv]
  exact ho.symm

theorem Ear.off (h : Ear P N v) (hp : Chain P N)
    (hi : i < N) (hl : i + 1 < v ∨ v < i)
    (x : Plane) (hx : x ∈ stroke (P i) (P (i + 1))) :
    ¬Core (P (v - 1)) (P v) (P (v + 1)) x := by
  have hv := h.start
  have hf := h.finish
  obtain ⟨s, hs, rfl⟩ := hx
  rcases hs.1.eq_or_lt with e | h₁
  · rw [← e, mix_zero]
    exact h.no_core hp.general hi.le
  rcases hs.2.eq_or_lt with e | h₂
  · rw [e, mix_one]
    exact h.no_core hp.general hi
  have hb := hp.general i hi.le (i + 1) hi v hf.le (by omega) (by omega) (by omega)
  have hn : turn (P i) (P (i + 1)) (P (v - 1)) ≠ 0 ∨
      turn (P i) (P (i + 1)) (P (v + 1)) ≠ 0 := by
    rcases hl with hl | hl
    · exact .inr (hp.general _ hi.le _ hi _ hf (by omega) (by omega) (by omega))
    exact .inl (hp.general _ hi.le _ hi _ (by omega) (by omega) (by omega) (by omega))
  intro he
  have ha : 0 < altitude (P (v - 1)) (P v) (P (v + 1)) (P i) ∨
      0 < altitude (P (v - 1)) (P v) (P (v + 1)) (P (i + 1)) := by
    by_contra! hm
    have hn' : altitude (P (v - 1)) (P v) (P (v + 1)) (P i) ≠ 0 ∨
        altitude (P (v - 1)) (P v) (P (v + 1)) (P (i + 1)) ≠ 0 := by
      have hne := (mul_ne_zero_iff.mp he.1.ne').2
      rcases hl with hl | hl
      · exact .inl (mul_ne_zero (hp.general _ hf _ (by omega) i hi.le
          (by omega) (by omega) (by omega)) hne)
      exact .inr (mul_ne_zero (hp.general _ hf _ (by omega) _ hi
        (by omega) (by omega) (by omega)) hne)
    have hbase := he.2.2
    rw [turn_mix, add_mul, mul_assoc, mul_assoc] at hbase
    apply hbase.not_gt
    rcases hn' with h' | h'
    · exact add_neg_of_neg_of_nonpos
        (mul_neg_of_pos_of_neg (sub_pos.mpr h₂) (lt_of_le_of_ne hm.1 h'))
        (mul_nonpos_of_nonneg_of_nonpos h₁.le hm.2)
    exact add_neg_of_nonpos_of_neg (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr h₂.le) hm.1)
      (mul_neg_of_pos_of_neg h₁ (lt_of_le_of_ne hm.2 h'))
  rcases ha with ha | ha
  · exact h.high hp hi.le (hp.simple i hi) hb hn ha ⟨h₁, h₂⟩ he
  have hb' : turn (P (i + 1)) (P i) (P v) ≠ 0 := by rw [turn_swap]; exact neg_ne_zero.mpr hb
  have hn' : turn (P (i + 1)) (P i) (P (v - 1)) ≠ 0 ∨
      turn (P (i + 1)) (P i) (P (v + 1)) ≠ 0 := by
    rw [turn_swap (P i) _ (P (v - 1)), turn_swap (P i) _ (P (v + 1))]
    exact hn.imp neg_ne_zero.mpr neg_ne_zero.mpr
  exact h.high hp hi (hp.simple i hi).symm hb' hn' ha
    (s := 1-s) ⟨by linarith, by linarith⟩ (by rw [mix_rev, sub_sub_cancel]; exact he)

end

end
end TopologyByExample.SurfaceMinimal
