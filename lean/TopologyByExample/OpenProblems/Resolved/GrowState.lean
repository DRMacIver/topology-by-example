/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowSections
import Mathlib.Tactic

/-!
# The invariants of a recursive construction of a function space

At stage `s` of the construction there are the points before `s`, truncated to the coordinates
before `s`, and a closed set `T s` of truncated points in which all later points will be. We define
the requirements which have to be preserved, and the conditions on one stage of the construction.
These conditions depend only on the data of the earlier stages.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

instance : SuccOrder S := SuccOrder.ofLinearWellFoundedLT S

/-- A finite condition: finitely many points with rational intervals. -/
abbrev Cond : Type := Finset (S × ℚ × ℚ)

/-- The function `h` satisfies the finite condition `c`. -/
def Sat (c : Cond) (h : S → EReal) : Prop :=
  ∀ e ∈ c, ((e.2.1 : ℝ) : EReal) < h e.1 ∧ h e.1 < ((e.2.2 : ℝ) : EReal)

/-- A requirement: a set of tuples of points, and countable families of countable families of sets
of tuples of ordinals. -/
structure Req where
  /-- The length of the tuples. -/
  k : ℕ
  /-- The tuples of points for which something is required. -/
  U : Set (Fin k → Q)
  /-- One of these families has to be met near the tuple. -/
  D : Set (Set (Set (Fin k → S)))

/-- The condition which consists of `c₀` and the conditions `dd` on the points of the tuple `z`. -/
def addCond {k : ℕ} (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)) (z : Fin k → S) : Cond :=
  open Classical in c₀ ∪ dd.image fun e ↦ (z e.1, e.2)

/-- The tuples before `δ` for which the condition is not in `P`. -/
def omSet (P : Set Cond) (δ : S) {k : ℕ} (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)) :
    Set (Fin k → S) :=
  {z | Injective z ∧ (∀ j, z j < δ) ∧ addCond c₀ dd z ∉ P}

/-- The truncated tuples of points for a set of tuples of ordinals. -/
def img (p : S → Q) (δ : S) {k : ℕ} (Ω : Set (Fin k → S)) : Set (Fin k → Q) :=
  (fun (z : Fin k → S) j ↦ tr (Lam δ) (p (z j))) '' Ω

/-- The tuples near which `Ω` is dense. -/
def inn (Tδ : Set Q) (p : S → Q) (δ : S) {k : ℕ} (Ω : Set (Fin k → S)) : Set (Fin k → Q) :=
  {y | ∃ O, IsOpen O ∧ (fun j ↦ tr (Lam δ) (y j)) ∈ O ∧
    ∀ u ∈ O, (∀ j, u j ∈ Tδ) → u ∈ closure (img p δ Ω)}

/-- The requirement that a dense set of tuples stays dense. -/
def req1 (Tδ : Set Q) (p : S → Q) (δ : S) {k : ℕ} (Ω : Set (Fin k → S)) : Req where
  k := k
  U := inn Tδ p δ Ω
  D := {range fun e : Finset (Iio δ) ↦ {z | z ∈ Ω ∧ ∀ j, ∀ b ∈ e, z j ≠ b}}

/-- The requirement that sets which are somewhere dense at stage `s'` stay so. -/
def req2 (T : S → Set Q) (p : S → Q) (δ s' : S) : Req where
  k := 1
  U := univ
  D := (fun n ↦ (fun m ↦ {z : Fin 1 → S | s' ≤ z 0 ∧ z 0 < δ ∧ p (z 0) ∈ bas s' m}) ''
    {m | (T s' ∩ bas s' m).Nonempty ∧ bas s' m ⊆ bas s' n}) '' {n | (T s' ∩ bas s' n).Nonempty}

/-- A limit stage. -/
def IsLim (δ : S) : Prop := (∃ t, t < δ) ∧ ∀ t < δ, ∃ t' < δ, t < t'

/-- A limit stage before which the points are cofinally dense in the earlier sets. -/
def Cl (T : S → Set Q) (p : S → Q) (δ : S) : Prop :=
  IsLim δ ∧ ∀ s' < δ, ∀ n, (T s' ∩ bas s' n).Nonempty → ∀ t < δ, ∃ b, t < b ∧ b < δ ∧ p b ∈ bas s' n

/-- The requirements of stage `δ`. -/
def Rq (P : Set Cond) (T : S → Set Q) (p : S → Q) (δ : S) : Set Req :=
  {r | ∃ (k : ℕ) (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)), (∀ e ∈ c₀, e.1 < δ) ∧
    r = req1 (T δ) p δ (omSet P δ c₀ dd)} ∪ {r | Cl T p δ ∧ ∃ s' < δ, r = req2 T p δ s'}

/-- The requirement `r` is satisfied at the tuple `y`, in the coordinates `L`. -/
def Pres (p : S → Q) (r : Req) (L : Set Ix) (y : Fin r.k → Q) : Prop :=
  ∀ H, IsOpen H → (fun j ↦ tr L (y j)) ∈ H →
    ∃ A ∈ r.D, ∀ a ∈ A, ∃ z ∈ a, (fun j ↦ tr L (p (z j))) ∈ H

/-- The requirements of the stages up to `s` are satisfied at the points of `F` and at the points of
`B`. -/
def Inv (P : S → Set Cond) (T : S → Set Q) (p : S → Q) (L : Set Ix) (s : S) (B : Set S)
    (F : Set Q) : Prop :=
  ∀ δ ≤ s, ∀ r ∈ Rq (P δ) T p δ, ∀ y : Fin r.k → Q,
    (∀ j, y j ∈ F ∨ ∃ b, δ ≤ b ∧ b ∈ B ∧ y j = tr L (p b)) → y ∈ r.U → Pres p r L y

/-- The points with an infinite coordinate. -/
def inft (i : Ix) : Set Q := {y | y i = ⊤ ∨ y i = ⊥}

/-- The properties of the set `T s`. -/
structure Full (P : S → Set Cond) (T : S → Set Q) (p : S → Q) (s : S) : Prop where
  /-- The set is not empty. -/
  nonempty : (T s).Nonempty
  /-- The set is compact. -/
  compact : IsCompact (T s)
  /-- The points are truncated. -/
  supp : ∀ y ∈ T s, tr (Lam s) y = y
  /-- The maps to the earlier sets. -/
  semi : ∀ δ ≤ s, Semi (T s) (T δ) (tr (Lam δ))
  /-- Infinite coordinates are rare. -/
  fin : ∀ i ∈ Lam s, Nwd (T s) (inft i)
  /-- Nonempty open sets are infinite. -/
  perf : Perf (T s)
  /-- The requirements. -/
  inv : Inv P T p (Lam s) s (Iio s) (T s)

/-- The coordinate of the function added at stage `s` before the point `s`. -/
abbrev cg (s : S) : Ix := some (s, false)

/-- The coordinate of the function added at stage `s` after the point `s`. -/
abbrev cc (s : S) : Ix := some (s, true)

/-- The coordinates before the point `s` is added. -/
def Mid (s : S) : Set Ix := insert (cg s) (Lam s)

/-- The points after adding the function `g`. -/
def col (p : S → Q) (g : S → ℝ) (s : S) (b : S) : Q :=
  open Classical in fun i ↦ if i = cg s then (g b : EReal) else p b i

/-- The set `F` is an extension of `T s` for the added function. -/
structure Ext (P : S → Set Cond) (T : S → Set Q) (p : S → Q) (s : S) (F : Set Q) : Prop where
  /-- The set is compact. -/
  compact : IsCompact F
  /-- The points are truncated. -/
  supp : ∀ y ∈ F, tr (Mid s) y = y
  /-- The map to `T s`. -/
  semi : Semi F (T s) (tr (Lam s))
  /-- Infinite values are rare. -/
  fin : Nwd F (inft (cg s))
  /-- The requirements. -/
  inv : Inv P T p (Mid s) s (Iio s) F

/-- All finite conditions before `δ` satisfied by `h` are in `P`. -/
def Adm (P : Set Cond) (δ : S) (h : S → EReal) : Prop :=
  ∀ c : Cond, (∀ e ∈ c, e.1 < δ) → Sat c h → c ∈ P

/-- A request: a finite condition for the added function, and finitely many open sets in which it
should attain given values. -/
structure Rqst where
  /-- The finite condition. -/
  c : Cond
  /-- The number of the open sets. -/
  k : ℕ
  /-- The open sets. -/
  I : Fin k → S × ℕ
  /-- The intervals for the values. -/
  J : Fin k → ℚ × ℚ

/-- The request is satisfied by the function `h` and the set `F`. -/
def Meets (R : Rqst) (δ s : S) (h : S → EReal) (F : Set Q) : Prop :=
  (∀ e ∈ R.c, e.1 < δ) ∧ Sat R.c h ∧ ∀ j, ∃ y ∈ F, y ∈ bas (R.I j).1 (R.I j).2 ∧
    (((R.J j).1 : ℝ) : EReal) ≤ y (cg s) ∧ y (cg s) ≤ (((R.J j).2 : ℝ) : EReal)

/-- The frontier of the set where `Ω` is dense. -/
def fr (Tδ : Set Q) (p : S → Q) (δ : S) {k : ℕ} (Ω : Set (Fin k → S)) : Set (Fin k → Q) :=
  closure (img p δ Ω) ∩ {y | ∃ O, IsOpen O ∧ y ∈ O ∧
    ∀ u ∈ O, (∀ j, u j ∈ Tδ) → u ∈ closure (img p δ Ω)}ᶜ

/-- The closed set of tuples outside given open boxes. -/
def bx (δ : S) (k : ℕ) (A : Set (Fin k → ℕ)) : Set (Fin k → Q) :=
  {y | ∀ n ∈ A, ∃ j, y j ∉ bas δ (n j)}

/-- The data that are fixed before the construction. -/
structure Book where
  /-- The guessed sets of finite conditions. -/
  P : S → Set Cond
  /-- The requests. -/
  ρ : S → ℕ → Rqst
  /-- An enumeration of codes of closed sets. -/
  en : S → Σ k : ℕ, Set (Fin k → ℕ)
  /-- An enumeration of the open sets which have to be visited. -/
  q : S → S × ℕ

/-- The closed sets of stage `δ` which are taken into account at stage `s`. -/
def Fam (B : Book) (T : S → Set Q) (p : S → Q) (δ s : S) : Set (Σ k : ℕ, Set (Fin k → Q)) :=
  {E | ∃ (k : ℕ) (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)), (∀ e ∈ c₀, e.1 < δ) ∧
    E = ⟨k, fr (T δ) p δ (omSet (B.P δ) δ c₀ dd)⟩} ∪
  {E | ∃ α < s, E = ⟨(B.en α).1, bx δ (B.en α).1 (B.en α).2⟩}

/-- The conditions on the stage `s` of the construction. -/
structure Stage (B : Book) (T : S → Set Q) (p : S → Q) (s : S) (F : Set Q) : Prop where
  /-- The added function. -/
  ext : Ext B.P T p s F
  /-- The requirements after the stage. -/
  inv : Inv B.P T p (Lam (succ s)) s (Iic s) F
  /-- If the request can be satisfied, then it is satisfied. -/
  greedy : ∀ δ n, IsLim δ → s = succ^[n] δ →
    (∃ g : S → ℝ, ∃ F', Ext B.P T (col p g s) s F' ∧ Adm (B.P δ) δ (fun b ↦ (g b : EReal)) ∧
      Meets (B.ρ δ n) δ s (fun b ↦ (g b : EReal)) F') →
    Adm (B.P δ) δ (fun b ↦ p b (cg s)) ∧ Meets (B.ρ δ n) δ s (fun b ↦ p b (cg s)) F
  /-- The new point is in the set. -/
  pt : tr (Mid s) (p s) ∈ F
  /-- The second function is `1` at the new point. -/
  one : p s (cc s) = 1
  /-- The new point is in the given open set. -/
  visit : (B.q s).1 ≤ s → (T (B.q s).1 ∩ bas (B.q s).1 (B.q s).2).Nonempty →
    p s ∈ bas (B.q s).1 (B.q s).2
  /-- The new point is generic. -/
  gen : ∀ δ ≤ s, ∀ E ∈ Fam B T p δ s, ∀ J : Finset (Fin E.1), ∀ j₀ ∈ J, ∀ a : Fin E.1 → S,
    (∀ j ∉ J, a j < s) → NwdJ (T δ) E.2 J (fun j ↦ tr (Lam δ) (p (a j))) →
    NwdJ (T δ) E.2 (J.erase j₀)
      (update (fun j ↦ tr (Lam δ) (p (a j))) j₀ (tr (Lam δ) (p s)))

/-! ### Dependence on the earlier stages -/

/-- The data agree up to stage `s`. -/
structure Agree (s : S) (T T' : S → Set Q) (p p' : S → Q) : Prop where
  /-- The sets agree. -/
  sets : ∀ t ≤ s, T t = T' t
  /-- The points agree. -/
  pts : ∀ b < s, tr (Lam s) (p b) = tr (Lam s) (p' b)

theorem Agree.symm {s : S} {T T' : S → Set Q} {p p' : S → Q} (h : Agree s T T' p p') :
    Agree s T' T p' p := ⟨fun t ht ↦ (h.sets t ht).symm, fun b hb ↦ (h.pts b hb).symm⟩

theorem Agree.mono {s t : S} {T T' : S → Set Q} {p p' : S → Q} (h : Agree s T T' p p')
    (hts : t ≤ s) : Agree t T T' p p' :=
  ⟨fun r hr ↦ h.sets r (hr.trans hts),
    fun b hb ↦ tr_eq_of_subset (Lam_mono hts) (h.pts b (hb.trans_le hts))⟩

theorem mem_bas_congr {s t : S} (h : s ≤ t) {y y' : Q} (he : tr (Lam t) y = tr (Lam t) y') {n : ℕ} :
    y ∈ bas s n ↔ y' ∈ bas s n := by
  rw [← tr_mem_bas h, he, tr_mem_bas h]

theorem Agree.img {δ : S} {T T' : S → Set Q} {p p' : S → Q} (h : Agree δ T T' p p') {k : ℕ}
    {Ω : Set (Fin k → S)} (hΩ : ∀ z ∈ Ω, ∀ j, z j < δ) : img p δ Ω = img p' δ Ω :=
  image_congr fun z hz ↦ funext fun j ↦ h.pts _ (hΩ z hz j)

theorem omSet_lt {P : Set Cond} {δ : S} {k : ℕ} {c₀ : Cond} {dd : Finset (Fin k × ℚ × ℚ)} :
    ∀ z ∈ omSet P δ c₀ dd, ∀ j, z j < δ := fun _ hz ↦ hz.2.1

theorem Agree.req2 {δ s' : S} {T T' : S → Set Q} {p p' : S → Q} (h : Agree δ T T' p p')
    (hs : s' < δ) : req2 T p δ s' = req2 T' p' δ s' := by
  have (m : ℕ) : {z : Fin 1 → S | s' ≤ z 0 ∧ z 0 < δ ∧ p (z 0) ∈ bas s' m} =
      {z : Fin 1 → S | s' ≤ z 0 ∧ z 0 < δ ∧ p' (z 0) ∈ bas s' m} := by
    ext z
    exact and_congr_right fun _ ↦ and_congr_right fun hz ↦ mem_bas_congr hs.le (h.pts _ hz)
  simp only [CpGrow.req2, this, h.sets s' hs.le]

theorem Agree.cl {δ : S} {T T' : S → Set Q} {p p' : S → Q} (h : Agree δ T T' p p')
    (hc : Cl T p δ) : Cl T' p' δ := by
  refine ⟨hc.1, fun s' hs n hn t ht ↦ ?_⟩
  obtain ⟨b, h1, h2, h3⟩ := hc.2 s' hs n (by rwa [h.sets s' hs.le]) t ht
  exact ⟨b, h1, h2, (mem_bas_congr hs.le (h.pts _ h2)).1 h3⟩

theorem Agree.rq_subset {P : Set Cond} {δ : S} {T T' : S → Set Q} {p p' : S → Q}
    (h : Agree δ T T' p p') : Rq P T p δ ⊆ Rq P T' p' δ := by
  rintro r (⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩)
  · refine Or.inl ⟨k, c₀, dd, hc, ?_⟩
    simp only [req1, inn, h.sets δ le_rfl, h.img omSet_lt]
  · exact Or.inr ⟨h.cl hc, s', hs, h.req2 hs⟩

theorem Agree.rq {P : Set Cond} {δ : S} {T T' : S → Set Q} {p p' : S → Q}
    (h : Agree δ T T' p p') : Rq P T p δ = Rq P T' p' δ :=
  h.rq_subset.antisymm h.symm.rq_subset

theorem Agree.fam {B : Book} {δ s : S} {T T' : S → Set Q} {p p' : S → Q}
    (h : Agree δ T T' p p') : Fam B T p δ s = Fam B T' p' δ s := by
  have (k : ℕ) (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)) :
      fr (T δ) p δ (omSet (B.P δ) δ c₀ dd) = fr (T' δ) p' δ (omSet (B.P δ) δ c₀ dd) := by
    simp only [fr, h.sets δ le_rfl, h.img omSet_lt]
  simp only [Fam, this]

/-- The ordinals that occur in a requirement of stage `δ` are smaller than `δ`. -/
theorem Rq.lt {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S} {r : Req} (hr : r ∈ Rq P T p δ)
    {A : Set (Set (Fin r.k → S))} (hA : A ∈ r.D) {a : Set (Fin r.k → S)} (ha : a ∈ A)
    {z : Fin r.k → S} (hz : z ∈ a) (j : Fin r.k) : z j < δ := by
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · obtain rfl := hA
    obtain ⟨e, rfl⟩ := ha
    exact hz.1.2.1 j
  · obtain ⟨n, hn, rfl⟩ := hA
    obtain ⟨m, hm, rfl⟩ := ha
    have hj : j = (0 : Fin 1) := Subsingleton.elim (α := Fin 1) _ _
    exact hj ▸ hz.2.1

theorem Pres.congr {P : Set Cond} {T : S → Set Q} {p₀ p p' : S → Q} {δ : S} {r : Req}
    (hr : r ∈ Rq P T p₀ δ) {L : Set Ix} (h : ∀ b < δ, tr L (p b) = tr L (p' b)) {y : Fin r.k → Q}
    (hp : Pres p r L y) : Pres p' r L y := by
  intro H hH hy
  obtain ⟨A, hA, h1⟩ := hp H hH hy
  refine ⟨A, hA, fun a ha ↦ ?_⟩
  obtain ⟨z, hz, h2⟩ := h1 a ha
  exact ⟨z, hz, by simpa only [h _ (Rq.lt hr hA ha hz _)] using h2⟩

theorem Inv.congr {P : S → Set Cond} {T T' : S → Set Q} {p p' : S → Q} {L : Set Ix} {s : S}
    {B : Set S} {F : Set Q} (h : Inv P T p L s B F) (hA : Agree s T T' p p')
    (hB : ∀ b ∈ B, tr L (p b) = tr L (p' b)) (hB' : Iio s ⊆ B) : Inv P T' p' L s B F := by
  intro δ hδ r hr y hy hyU
  refine Pres.congr hr (fun b hb ↦ hB b (hB' (hb.trans_le hδ))) (h δ hδ r ?_ y (fun j ↦ ?_) hyU)
  · rwa [(hA.mono hδ).rq]
  · rcases hy j with h | ⟨b, h1, h2, h3⟩
    · exact Or.inl h
    · exact Or.inr ⟨b, h1, h2, h3.trans (hB b h2).symm⟩

theorem Ext.congr {P : S → Set Cond} {T T' : S → Set Q} {p p' : S → Q} {s : S} {F : Set Q}
    (h : Ext P T p s F) (hT : ∀ t ≤ s, T t = T' t)
    (hp : ∀ b < s, tr (Mid s) (p b) = tr (Mid s) (p' b)) : Ext P T' p' s F where
  compact := h.compact
  supp := h.supp
  semi := hT s le_rfl ▸ h.semi
  fin := h.fin
  inv := h.inv.congr ⟨hT, fun b hb ↦ tr_eq_of_subset (subset_insert _ _) (hp b hb)⟩ hp le_rfl

theorem Lam_succ (s : S) : Lam (succ s) = insert (cc s) (Mid s) := by
  ext i
  rcases i with _ | ⟨t, e⟩
  · simp [none_mem_Lam, Mid]
  · rw [some_mem_Lam, lt_succ_iff, le_iff_lt_or_eq]
    cases e <;> simp [Mid, some_mem_Lam, or_comm]

theorem Mid_subset (s : S) : Mid s ⊆ Lam (succ s) := Lam_succ s ▸ subset_insert _ _

theorem Lam_subset_Mid (s : S) : Lam s ⊆ Mid s := subset_insert _ _

theorem countable_Mid (s : S) : (Mid s).Countable := (countable_Lam s).insert _

theorem col_cg (p : S → Q) (g : S → ℝ) (s b : S) : col p g s b (cg s) = g b := by simp [col]

theorem col_of_ne (p : S → Q) (g : S → ℝ) (s b : S) {i : Ix} (h : i ≠ cg s) :
    col p g s b i = p b i := by simp [col, h]

/-- The conditions on a stage depend only on the data up to this stage. -/
theorem Stage.congr {B : Book} {T T' : S → Set Q} {p p' : S → Q} {s : S} {F : Set Q}
    (h : Stage B T p s F) (hT : ∀ t ≤ s, T t = T' t)
    (hp : ∀ b ≤ s, tr (Lam (succ s)) (p b) = tr (Lam (succ s)) (p' b)) : Stage B T' p' s F := by
  have hm (b : S) (hb : b ≤ s) : tr (Mid s) (p b) = tr (Mid s) (p' b) :=
    tr_eq_of_subset (Mid_subset s) (hp b hb)
  have hl (b : S) (hb : b ≤ s) : tr (Lam s) (p b) = tr (Lam s) (p' b) :=
    tr_eq_of_subset (Lam_subset_Mid s) (hm b hb)
  have hA : Agree s T T' p p' := ⟨hT, fun b hb ↦ hl b hb.le⟩
  have hcg (b : S) (hb : b ≤ s) : p b (cg s) = p' b (cg s) :=
    eq_of_tr_eq (hm b hb) (mem_insert _ _)
  refine ⟨h.ext.congr hT fun b hb ↦ hm b hb.le,
    h.inv.congr hA hp fun b hb ↦ mem_Iic.2 (le_of_lt hb),
    fun δ n hδ hn hex ↦ ?_, ?_, ?_, fun hq hne ↦ ?_, fun δ hδ E hE J j₀ hj a ha hN ↦ ?_⟩
  · obtain ⟨g, F', h1, h2, h3⟩ := hex
    have hδs : δ ≤ s := hn ▸ le_succ_iterate n δ
    have hsat (c : Cond) (hc : ∀ e ∈ c, e.1 < δ) :
        Sat c (fun b ↦ p b (cg s)) ↔ Sat c (fun b ↦ p' b (cg s)) :=
      forall₂_congr fun e he ↦ by simp only [hcg _ ((hc e he).le.trans hδs)]
    have h1' : Ext B.P T (col p g s) s F' := h1.congr (fun t ht ↦ (hT t ht).symm)
      fun b hb ↦ tr_congr fun i hi ↦ by
        by_cases hic : i = cg s
        · rw [hic, col_cg, col_cg]
        · rw [col_of_ne _ _ _ _ hic, col_of_ne _ _ _ _ hic]
          exact (eq_of_tr_eq (hm b hb.le) hi).symm
    obtain ⟨h4, h5, h6, h7⟩ := h.greedy δ n hδ hn ⟨g, F', h1', h2, h3⟩
    exact ⟨fun c hc hs ↦ h4 c hc ((hsat c hc).2 hs), h5, (hsat _ h5).1 h6, h7⟩
  · rw [← hm s le_rfl]; exact h.pt
  · rw [← eq_of_tr_eq (hp s le_rfl) (Lam_succ s ▸ mem_insert _ _)]; exact h.one
  · rw [← hT _ hq] at hne
    exact (mem_bas_congr hq (hl s le_rfl)).1 (h.visit hq hne)
  · rw [← (hA.mono hδ).fam] at hE
    have hld (b : S) (hb : b ≤ s) : tr (Lam δ) (p b) = tr (Lam δ) (p' b) :=
      tr_eq_of_subset (Lam_mono hδ) (hl b hb)
    rw [← hT δ hδ] at hN ⊢
    refine (h.gen δ hδ E hE J j₀ hj a ha (hN.congr fun j hj ↦ (hld _ (ha j hj).le).symm)).congr
      fun j hj' ↦ ?_
    rcases eq_or_ne j j₀ with rfl | hne
    · rw [update_self, update_self, hld s le_rfl]
    · rw [update_of_ne hne, update_of_ne hne]
      exact hld _ (ha j fun h ↦ hj' (Finset.mem_erase.2 ⟨hne, h⟩)).le

end TopologyByExample.OpenProblems.Resolved.CpGrow
