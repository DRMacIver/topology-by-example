/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrBCurveSpace

/-!
# Matched partitions of a region of the curve

A state consists of two labellings of the vertices at one level. Both labellings give the label
`0` to the vertices outside a region. The other labels have connected fibres. The labellings use
the same labels, the same labels are adjacent, and vertices of the region that are adjacent to its
outside have equal labels. Finally, all threads of a marked point of the curve have the same
label in the first labelling, and the threads of a second marked point have this label in the
second.

We prove the refinement step of a back and forth argument. If the first labelling is refined, then
the second has a refinement, at a higher level, such that we obtain a state again.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

open Graph

/-- Two labels occur at related vertices. -/
@[expose] def Graph.Adj (G : Graph) (p : G.V → ℕ) (t u : ℕ) : Prop :=
  ∃ v w, G.E v w ∧ p v = t ∧ p w = u

theorem Graph.Adj.symm {G : Graph} {p : G.V → ℕ} {t u : ℕ} (h : G.Adj p t u) : G.Adj p u t := by
  obtain ⟨v, w, h, hv, hw⟩ := h
  exact ⟨w, v, G.symm _ _ h, hw, hv⟩

theorem Graph.adj_down {G : Graph} {p : G.V → ℕ} {t u : ℕ} :
    G.next.Adj (p ∘ down) t u ↔ G.Adj p t u := by
  constructor
  · rintro ⟨x, y, h, hx, hy⟩
    exact ⟨_, _, E_down h, hx, hy⟩
  · rintro ⟨v, w, h, hv, hw⟩
    exact ⟨_, _, E_up 0 h, hv, hw⟩

/-- Two matched labellings of a graph with marked sets. -/
structure Match (G : Graph) (A B : Set G.V) (p q : G.V → ℕ) : Prop where
  /-- The labellings have the same outside. -/
  out : ∀ v, p v = 0 ↔ q v = 0
  /-- The fibres of the first labelling are connected. -/
  conn_left : ∀ t, t ≠ 0 → G.Conn {v | p v = t}
  /-- The fibres of the second labelling are connected. -/
  conn_right : ∀ t, t ≠ 0 → G.Conn {v | q v = t}
  /-- The labels are the same. -/
  labels : ∀ t, (∃ v, p v = t) ↔ ∃ v, q v = t
  /-- The adjacencies of labels are the same. -/
  adj : ∀ t u, t ≠ 0 → u ≠ 0 → t ≠ u → (G.Adj p t u ↔ G.Adj q t u)
  /-- The labels at the boundary are the same. -/
  boundary : ∀ v w, G.E v w → p v ≠ 0 → p w = 0 → p v = q v
  /-- The marked sets have the same label. -/
  marks : ∃ t, t ≠ 0 ∧ (∀ v ∈ A, p v = t) ∧ ∀ v ∈ B, q v = t

namespace Match

variable {G : Graph} {A B : Set G.V} {p q : G.V → ℕ}

theorem symm (h : Match G A B p q) : Match G B A q p where
  out v := (h.out v).symm
  conn_left := h.conn_right
  conn_right := h.conn_left
  labels t := (h.labels t).symm
  adj t u ht hu htu := (h.adj t u ht hu htu).symm
  boundary v w hvw hv hw :=
    (h.boundary v w hvw (fun h' ↦ hv ((h.out v).mp h')) ((h.out w).mpr hw)).symm
  marks := by
    obtain ⟨t, h0, h1, h2⟩ := h.marks
    exact ⟨t, h0, h2, h1⟩

/-- A state gives a state at the next level. -/
theorem raise (h : Match G A B p q) {A' B' : Set G.next.V} (hA : ∀ x ∈ A', down x ∈ A)
    (hB : ∀ x ∈ B', down x ∈ B) : Match G.next A' B' (p ∘ down) (q ∘ down) where
  out x := h.out _
  conn_left t ht := (h.conn_left t ht).preimage
  conn_right t ht := (h.conn_right t ht).preimage
  labels t := by
    have key (r : G.V → ℕ) : (∃ x : G.next.V, (r ∘ down) x = t) ↔ ∃ v, r v = t :=
      ⟨fun ⟨x, hx⟩ ↦ ⟨_, hx⟩, fun ⟨v, hv⟩ ↦ ⟨up v v 0 (G.refl v), hv⟩⟩
    rw [key, key]
    exact h.labels t
  adj t u ht hu htu := by
    rw [adj_down, adj_down]
    exact h.adj t u ht hu htu
  boundary x y hxy hx hy := h.boundary _ _ (E_down hxy) hx hy
  marks := by
    obtain ⟨t, h0, h1, h2⟩ := h.marks
    exact ⟨t, h0, fun x hx ↦ h1 _ (hA x hx), fun x hx ↦ h2 _ (hB x hx)⟩

private theorem four : ∀ a b : Fin 4, ∃ i j : Fin 4, i ≠ j ∧ i ≠ a ∧ i ≠ b ∧ j ≠ a ∧ j ≠ b := by
  decide

/-- A vertex with index `k` that points to the label `u` gets the label `t`. -/
private def Pat (G : Graph) (p' : G.V → ℕ) (t N u : ℕ) (k : Fin 4) : Prop :=
  G.Adj p' t u ∧ (G.Adj p' N u → k = 0)

/-- The labels that follow the division of the fibre of `t`. -/
private theorem exists_follow {t N s : ℕ} (ht : t ≠ 0) (p' q : G.V → ℕ) {B' : Set G.next.V}
    {i j : Fin 4} (hij : i ≠ j) (hBi : ∀ x ∈ B', idx x ≠ i) (hBj : ∀ x ∈ B', idx x ≠ j)
    (hnotB : ∀ x, q (down x) = t → q (other x) ≠ t → x ∉ B') (hs : s = t ∨ s = N) :
    ∃ q' : G.next.V → ℕ, (∀ x, q (down x) ≠ t → q' x = q (down x)) ∧
      (∀ x ∈ B', q (down x) = t → q' x = s) ∧
      (∀ x, q (down x) = t → q (other x) = 0 → q' x = p' (down x)) ∧
      (∀ x, q (down x) = t → q (other x) = t → q' x = t ∨ q' x = N) ∧
      (∀ x, q (down x) = t → q (other x) = t → idx x = i → q' x = t) ∧
      (∀ x, q (down x) = t → q (other x) = t → idx x = j → q' x = N) ∧
      ∀ x, q (down x) = t → q (other x) ≠ t → q (other x) ≠ 0 →
        (Pat G p' t N (q (other x)) (idx x) → q' x = t) ∧
        (¬ Pat G p' t N (q (other x)) (idx x) → q' x = N) := by
  classical
  let q' (x : G.next.V) : ℕ :=
    if q (down x) = t then
      if x ∈ B' then s
      else if q (other x) = t then if idx x = i then t else N
      else if q (other x) = 0 then p' (down x)
      else if Pat G p' t N (q (other x)) (idx x) then t else N
    else q (down x)
  have hmark (x) (hx : q (down x) = t) (hxB : x ∈ B') : q' x = s :=
    (ite_eq_left hx).trans (ite_eq_left hxB)
  have hinner (x) (hx : q (down x) = t) (hxB : x ∉ B') (ho : q (other x) = t) :
      q' x = if idx x = i then t else N :=
    (ite_eq_left hx).trans ((ite_eq_right hxB).trans (ite_eq_left ho))
  have hpat (x) (hx : q (down x) = t) (ho : q (other x) ≠ t) (ho' : q (other x) ≠ 0) :
      q' x = if Pat G p' t N (q (other x)) (idx x) then t else N :=
    (ite_eq_left hx).trans ((ite_eq_right (hnotB x hx ho)).trans
      ((ite_eq_right ho).trans (ite_eq_right ho')))
  refine ⟨q', fun x hx ↦ ite_eq_right hx, fun x hxB hx ↦ hmark x hx hxB, fun x hx ho ↦ ?_,
    fun x hx ho ↦ ?_, fun x hx ho hi ↦ ?_, fun x hx ho hj ↦ ?_, fun x hx ho ho' ↦ ⟨fun h ↦ ?_,
    fun h ↦ ?_⟩⟩
  · exact (ite_eq_left hx).trans ((ite_eq_right (hnotB x hx (ho ▸ ht.symm))).trans
      ((ite_eq_right (ho ▸ ht.symm)).trans (ite_eq_left ho)))
  · by_cases hxB : x ∈ B'
    · rw [hmark x hx hxB]; exact hs
    · rw [hinner x hx hxB ho]; split_ifs <;> simp
  · rw [hinner x hx (fun h ↦ hBi x h hi) ho, ite_eq_left hi]
  · rw [hinner x hx (fun h ↦ hBj x h hj) ho, hj, ite_eq_right hij.symm]
  · rw [hpat x hx ho ho', ite_eq_left h]
  · rw [hpat x hx ho ho', ite_eq_right h]

/-- The adjacencies of a new part and an old part. -/
private theorem adj_old (h : Match G A B p q) {t N u : ℕ} (ht : t ≠ 0) (htN : t ≠ N)
    (hNp : ∀ v, p v ≠ N) {p' : G.V → ℕ} (hp : ∀ v, p v ≠ t → p' v = p v)
    (hp' : ∀ v, p v = t → p' v = t ∨ p' v = N) {q' : G.next.V → ℕ}
    (hupt : ∀ x, q' x = t → q (down x) = t) (hupN : ∀ x, q' x = N → q (down x) = t)
    (hpat : ∀ x, q (down x) = t → q (other x) ≠ t → q (other x) ≠ 0 →
        (Pat G p' t N (q (other x)) (idx x) → q' x = t) ∧
        (¬ Pat G p' t N (q (other x)) (idx x) → q' x = N))
    (hu : u ≠ 0) (hut : u ≠ t) (hother : ∀ x, q' x = u ↔ q (down x) = u)
    (hp'other : ∀ v, p' v = u ↔ p v = u) :
    (G.Adj p' t u ↔ G.next.Adj q' t u) ∧ (G.Adj p' N u ↔ G.next.Adj q' N u) := by
  have hexists (hpu : ∃ v w, G.E v w ∧ p v = t ∧ p w = u) (k : Fin 4) :
      ∃ v w, ∃ hvw : G.E v w, (Pat G p' t N u k → q' (up v w k hvw) = t) ∧
        (¬ Pat G p' t N u k → q' (up v w k hvw) = N) ∧
        q' (up w v k (G.symm _ _ hvw)) = u := by
    obtain ⟨v, w, hvw, hv, hw⟩ := (h.adj t u ht hu hut.symm).mp hpu
    have h1 := hpat (up v w k hvw) hv (hw.symm ▸ hut) (hw.symm ▸ hu)
    rw [show q (other (up v w k hvw)) = u from hw] at h1
    exact ⟨v, w, hvw, h1.1, h1.2, (hother _).mpr hw⟩
  have hpu {r : ℕ} (hr : r = t ∨ r = N) (hru : G.Adj p' r u) :
      ∃ v w, G.E v w ∧ p v = t ∧ p w = u := by
    obtain ⟨v, w, hvw, hv, hw⟩ := hru
    refine ⟨v, w, hvw, ?_, (hp'other w).mp hw⟩
    by_contra h1
    rw [hp v h1] at hv
    rcases hr with rfl | rfl
    exacts [h1 hv, hNp v hv]
  have hrev {x y : G.next.V} (hxy : G.next.E x y) (hx : q (down x) = t) (hy : q' y = u) :
      (Pat G p' t N u (idx x) → q' x = t) ∧ (¬ Pat G p' t N u (idx x) → q' x = N) := by
    have hyu := (hother y).mp hy
    have ho : other x = down y := by
      rcases E_iff.mp hxy with h1 | ⟨h1, -, -⟩
      · rw [h1, hyu] at hx
        exact absurd hx hut
      · exact h1.symm
    have h1 := hpat x hx (by rw [ho, hyu]; exact hut) (by rw [ho, hyu]; exact hu)
    rwa [ho, hyu] at h1
  have hback {x y : G.next.V} (hxy : G.next.E x y) (hx : q (down x) = t) (hy : q' y = u) :
      ∃ r, (r = t ∨ r = N) ∧ G.Adj p' r u := by
    have hyu := (hother y).mp hy
    obtain ⟨v, w, hvw, hv, hw⟩ := (h.adj t u ht hu hut.symm).mpr
      ⟨_, _, E_down hxy, hx, hyu⟩
    exact ⟨p' v, hp' v hv, v, w, hvw, rfl, (hp'other w).mpr hw⟩
  refine ⟨⟨fun h1 ↦ ?_, ?_⟩, fun h1 ↦ ?_, ?_⟩
  · obtain ⟨v, w, hvw, h2, -, h3⟩ := hexists (hpu (Or.inl rfl) h1) 0
    exact ⟨_, _, E_up 0 hvw, h2 ⟨h1, fun _ ↦ rfl⟩, h3⟩
  · rintro ⟨x, y, hxy, hx, hy⟩
    by_contra h3
    exact htN (hx.symm.trans ((hrev hxy (hupt x hx) hy).2 fun h4 ↦ h3 h4.1))
  · obtain ⟨v, w, hvw, -, h2, h3⟩ := hexists (hpu (Or.inr rfl) h1) 1
    exact ⟨_, _, E_up 1 hvw, h2 fun h4 ↦ absurd (h4.2 h1) (by decide), h3⟩
  · rintro ⟨x, y, hxy, hx, hy⟩
    obtain ⟨r, hr, hru⟩ := hback hxy (hupN x hx) hy
    by_contra h3
    have h4 : Pat G p' t N u (idx x) :=
      ⟨hr.elim (fun h ↦ h ▸ hru) fun h ↦ absurd (h ▸ hru) h3, fun h4 ↦ absurd h4 h3⟩
    exact htN (((hrev hxy (hupN x hx) hy).1 h4).symm.trans hx)

/-- One fibre of the first labelling is divided into two parts. The second labelling follows at
the next level. -/
theorem split (h : Match G A B p q) {t N : ℕ} (ht : t ≠ 0) (hN : N ≠ 0) (htN : t ≠ N)
    (hNp : ∀ v, p v ≠ N) {p' : G.V → ℕ} (hp : ∀ v, p v ≠ t → p' v = p v)
    (hp' : ∀ v, p v = t → p' v = t ∨ p' v = N) (hct : G.Conn {v | p' v = t})
    (hcN : G.Conn {v | p' v = N}) (hnt : ∃ v, p' v = t) (hnN : ∃ v, p' v = N)
    (hA : ∀ v ∈ A, ∀ w ∈ A, p' v = p' w) {A' B' : Set G.next.V} (hA' : ∀ x ∈ A', down x ∈ A)
    (hB' : ∀ x ∈ B', down x ∈ B) (hint : ∀ v ∈ B, ∀ w, G.E v w → q w = q v)
    {a b : Fin 4} (hB : ∀ x ∈ B', idx x = a ∨ idx x = b) :
    ∃ q' : G.next.V → ℕ, Match G.next A' B' (p' ∘ down) q' ∧
      ∀ x, q (down x) = if q' x = N then t else q' x := by
  classical
  obtain ⟨i, j, hij, hia, hib, hja, hjb⟩ := four a b
  have hNq (v : G.V) : q v ≠ N := fun h' ↦ by
    obtain ⟨w, hw⟩ := (h.labels N).mpr ⟨v, h'⟩
    exact hNp w hw
  obtain ⟨t₀, ht₀, hAt, hBt⟩ := h.marks
  obtain ⟨s, hs, hsA⟩ : ∃ s, (s = t ∨ s = N) ∧ (t₀ = t → ∀ v ∈ A, p' v = s) := by
    by_cases hne : t₀ = t ∧ A.Nonempty
    · obtain ⟨h1, v, hv⟩ := hne
      exact ⟨p' v, hp' v ((hAt v hv).trans h1), fun _ w hw ↦ hA w hw v hv⟩
    · exact ⟨t, Or.inl rfl, fun h1 v hv ↦ absurd ⟨h1, v, hv⟩ hne⟩
  have hnotB (x) (hx : q (down x) = t) (ho : q (other x) ≠ t) : x ∉ B' := fun hxB ↦
    ho ((hint _ (hB' x hxB) _ (E_other x)).trans hx)
  have hBi : ∀ x ∈ B', idx x ≠ i := fun x hx hxi ↦
    (hB x hx).elim (fun h ↦ hia (hxi.symm.trans h)) fun h ↦ hib (hxi.symm.trans h)
  have hBj : ∀ x ∈ B', idx x ≠ j := fun x hx hxi ↦
    (hB x hx).elim (fun h ↦ hja (hxi.symm.trans h)) fun h ↦ hjb (hxi.symm.trans h)
  obtain ⟨q', hout, hmark, hbd, hinner, hi', hj', hpat⟩ :=
    exists_follow ht p' q hij hBi hBj hnotB hs
  have hpq {v w} (hv : q v = t) (hvw : G.E v w) (hw : q w = 0) : p v = t := by
    have h1 : p v ≠ 0 := fun h1 ↦ ht (hv.symm.trans ((h.out v).mp h1))
    exact (h.boundary v w hvw h1 ((h.out w).mpr hw)).trans hv
  have hin (x) (hx : q (down x) = t) : q' x = t ∨ q' x = N := by
    by_cases ho : q (other x) = t
    · exact hinner x hx ho
    by_cases ho' : q (other x) = 0
    · rw [hbd x hx ho']; exact hp' _ (hpq hx (E_other x) ho')
    by_cases h1 : Pat G p' t N (q (other x)) (idx x)
    · exact Or.inl ((hpat x hx ho ho').1 h1)
    · exact Or.inr ((hpat x hx ho ho').2 h1)
  have hdown (x) : q (down x) = if q' x = N then t else q' x := by
    by_cases hx : q (down x) = t
    · rcases hin x hx with h1 | h1
      · rw [h1, ite_eq_right htN, hx]
      · rw [h1, ite_eq_left rfl, hx]
    · rw [hout x hx, ite_eq_right (hNq _)]
  have hzero (x) : q' x = 0 ↔ q (down x) = 0 := by
    by_cases hx : q (down x) = t
    · rcases hin x hx with h1 | h1 <;> rw [h1, hx]
      exact iff_of_false hN ht
    · rw [hout x hx]
  have hother {u : ℕ} (hut : u ≠ t) (huN : u ≠ N) (x) : q' x = u ↔ q (down x) = u := by
    by_cases hx : q (down x) = t
    · rcases hin x hx with h1 | h1 <;> rw [h1, hx]
      exact iff_of_false huN.symm hut.symm
    · rw [hout x hx]
  have hp'other {u : ℕ} (hut : u ≠ t) (huN : u ≠ N) (v) : p' v = u ↔ p v = u := by
    by_cases hv : p v = t
    · rcases hp' v hv with h1 | h1 <;> rw [h1, hv]
      exact iff_of_false huN.symm hut.symm
    · rw [hp v hv]
  have hp'zero (v) : p' v = 0 ↔ p v = 0 := hp'other ht.symm hN.symm v
  have hi (v w) (hvw : G.E v w) (hv : q v = t) (hw : q w = t) : q' (up v w i hvw) = t :=
    hi' _ hv hw rfl
  have hj (v w) (hvw : G.E v w) (hv : q v = t) (hw : q w = t) : q' (up v w j hvw) = N :=
    hj' _ hv hw rfl
  have hqt : ∃ v, q v = t := by
    obtain ⟨v, hv⟩ := hnt
    refine (h.labels t).mp ⟨v, by_contra fun h1 ↦ ?_⟩
    exact h1 ((hp v h1).symm.trans hv)
  have hupt {x} (hx : q' x = t) : q (down x) = t := by
    rw [hdown x, hx, ite_eq_right htN]
  have hupN {x} (hx : q' x = N) : q (down x) = t := by
    rw [hdown x, hx, ite_eq_left rfl]
  -- adjacency of the two new parts
  have hadjN : G.next.Adj (p' ∘ down) t N ∧ G.next.Adj q' t N := by
    constructor
    · rw [adj_down]
      obtain ⟨v, hv⟩ := hnt
      obtain ⟨w, hw⟩ := hnN
      have hpt (v) (hv : p' v = t ∨ p' v = N) : p v = t := by
        by_contra h1
        rw [hp v h1] at hv
        exact hv.elim h1 (hNp v)
      obtain ⟨x, hx, y, hy, hyx, hxy⟩ := (h.conn_left t ht).exists_edge
        (B := {v | p' v = t}) (fun v hv ↦ hpt v (Or.inl hv)) ⟨v, hv⟩ fun h1 ↦
          htN (((h1.symm.subset (hpt w (Or.inr hw))) : p' w = t).symm.trans hw)
      exact ⟨x, y, hxy, hx, (hp' y hy).resolve_left hyx⟩
    · obtain ⟨v, hv⟩ := hqt
      exact ⟨up v v i (G.refl v), up v v j (G.refl v), Or.inl rfl, hi v v (G.refl v) hv hv,
        hj v v (G.refl v) hv hv⟩
  -- adjacency of a new part and an old one
  have hadjo {u : ℕ} (hu : u ≠ 0) (hut : u ≠ t) (huN : u ≠ N) :
      (G.Adj p' t u ↔ G.next.Adj q' t u) ∧ (G.Adj p' N u ↔ G.next.Adj q' N u) :=
    h.adj_old ht htN hNp hp hp' (fun _ ↦ hupt) (fun _ ↦ hupN) hpat hu hut (hother hut huN)
      (hp'other hut huN)
  refine ⟨q', ⟨fun x ↦ ?_, fun r hr ↦ ?_, fun r hr ↦ ?_, fun r ↦ ?_, fun r u hr hu hru ↦ ?_,
    fun x y hxy hx hy ↦ ?_, ?_⟩, hdown⟩
  · rw [hzero]
    exact (hp'zero _).trans (h.out _)
  · by_cases hrt : r = t
    · exact hrt ▸ hct.preimage
    by_cases hrN : r = N
    · exact hrN ▸ hcN.preimage
    have := (h.conn_left r hr).preimage
    rwa [show down ⁻¹' {v | p v = r} = {x : G.next.V | (p' ∘ down) x = r} from
      ext fun x ↦ (hp'other hrt hrN _).symm] at this
  · by_cases hrt : r = t
    · subst hrt
      exact (h.conn_right r ht).lift (fun x hx ↦ hupt hx) i fun v w hvw hv hw ↦
        hi v w hvw hv hw
    by_cases hrN : r = N
    · subst hrN
      exact (h.conn_right t ht).lift (fun x hx ↦ hupN hx) j fun v w hvw hv hw ↦
        hj v w hvw hv hw
    have := (h.conn_right r hr).preimage
    rwa [show down ⁻¹' {v | q v = r} = {x : G.next.V | q' x = r} from
      ext fun x ↦ (hother hrt hrN _).symm] at this
  · obtain ⟨v, hv⟩ := hqt
    by_cases hrt : r = t
    · obtain ⟨w, hw⟩ := hnt
      exact iff_of_true ⟨up w w 0 (G.refl w), hrt ▸ hw⟩ ⟨_, hrt ▸ hi v v (G.refl v) hv hv⟩
    by_cases hrN : r = N
    · obtain ⟨w, hw⟩ := hnN
      exact iff_of_true ⟨up w w 0 (G.refl w), hrN ▸ hw⟩ ⟨_, hrN ▸ hj v v (G.refl v) hv hv⟩
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨w, hw⟩ := (h.labels r).mp ⟨_, (hp'other hrt hrN _).mp hx⟩
      exact ⟨up w w 0 (G.refl w), (hother hrt hrN _).mpr hw⟩
    · rintro ⟨x, hx⟩
      obtain ⟨w, hw⟩ := (h.labels r).mpr ⟨_, (hother hrt hrN _).mp hx⟩
      exact ⟨up w w 0 (G.refl w), (hp'other hrt hrN _).mpr hw⟩
  · have hold (hr1 : r ≠ t) (hr2 : r ≠ N) (hu1 : u ≠ t) (hu2 : u ≠ N) :
        G.next.Adj (p' ∘ down) r u ↔ G.next.Adj q' r u := by
      have h1 : G.next.Adj (p' ∘ down) r u ↔ G.next.Adj (p ∘ down) r u := by
        simp only [Graph.Adj, Function.comp_apply, hp'other hr1 hr2, hp'other hu1 hu2]
      have h2 : G.next.Adj q' r u ↔ G.next.Adj (q ∘ down) r u := by
        simp only [Graph.Adj, Function.comp_apply, hother hr1 hr2, hother hu1 hu2]
      rw [h1, h2, adj_down, adj_down]
      exact h.adj r u hr hu hru
    have hsymm {r u} (h1 : G.next.Adj (p' ∘ down) u r ↔ G.next.Adj q' u r) :
        G.next.Adj (p' ∘ down) r u ↔ G.next.Adj q' r u :=
      ⟨fun h ↦ (h1.mp h.symm).symm, fun h ↦ (h1.mpr h.symm).symm⟩
    by_cases hr1 : r = t
    · subst hr1
      by_cases hu2 : u = N
      · subst hu2
        exact iff_of_true hadjN.1 hadjN.2
      · rw [adj_down]
        exact (hadjo hu hru.symm hu2).1
    by_cases hr2 : r = N
    · subst hr2
      by_cases hu1 : u = t
      · subst hu1
        exact iff_of_true hadjN.1.symm hadjN.2.symm
      · rw [adj_down]
        exact (hadjo hu hu1 hru.symm).2
    by_cases hu1 : u = t
    · subst hu1
      refine hsymm ?_
      rw [adj_down]
      exact (hadjo hr hr1 hr2).1
    by_cases hu2 : u = N
    · subst hu2
      refine hsymm ?_
      rw [adj_down]
      exact (hadjo hr hr1 hr2).2
    exact hold hr1 hr2 hu1 hu2
  · change p' (down x) = q' x
    have hx0 : p (down x) ≠ 0 := fun h1 ↦ hx ((hp'zero _).mpr h1)
    have hy0 : p (down y) = 0 := (hp'zero _).mp hy
    have h1 := h.boundary _ _ (E_down hxy) hx0 hy0
    by_cases hxt : q (down x) = t
    · refine (hbd x hxt ?_).symm
      rcases E_iff.mp hxy with h2 | ⟨h2, -, -⟩
      · exact absurd (h2 ▸ hy0) hx0
      · rw [← h2]
        exact (h.out _).mp hy0
    · rw [hout x hxt, hp _ (h1 ▸ hxt), h1]
  · by_cases h0 : t₀ = t
    · refine ⟨s, hs.elim (fun h ↦ h ▸ ht) fun h ↦ h ▸ hN, fun x hx ↦ hsA h0 _ (hA' x hx),
        fun x hx ↦ hmark x hx ((hBt _ (hB' x hx)).trans h0)⟩
    · have h1 (x) (hx : x ∈ B') : q (down x) ≠ t := by
        rw [hBt _ (hB' x hx)]
        exact h0
      refine ⟨t₀, ht₀, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
      · have h2 := hAt _ (hA' x hx)
        exact (hp _ (h2 ▸ h0)).trans h2
      · rw [hout x (h1 x hx)]
        exact hBt _ (hB' x hx)

end Match

end TopologyByExample.OpenProblems.Resolved.GraphCurve
