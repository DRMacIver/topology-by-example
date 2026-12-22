/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# Limits of conditions and raising coordinates

Descending sequences of conditions have lower bounds as soon as all their coordinates are raised
cofinally. A bookkeeping argument then gives lower bounds meeting countably many dense sets.
Each coordinate can be raised to the height of the frame: decide the tips below the coordinate and
let each new tip represent itself on a tail of its ladder, using that ladders are almost disjoint.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

/-! ### Bookkeeping -/

theorem exists_enum {C : Type*} {S : Set C} (hS : S.Countable) :
    ∃ e : ℕ → Option C, (∀ x ∈ S, ∃ k, e k = some x) ∧ ∀ k x, e k = some x → x ∈ S := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ none, fun x hx ↦ hx.elim, fun k x h ↦ by cases h⟩
  · obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    refine ⟨fun k ↦ some (f k), ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact ⟨k, rfl⟩
    · intro k x h
      cases h
      exact mem_range_self k

/-- A sequence of steps which attends to every member of the countable sets `S z` infinitely
often. -/
theorem exists_bookkeeping {Z C : Type*} (S : Z → Set C) (hS : ∀ z, (S z).Countable)
    (R : ℕ → Z → Option C → Z → Prop) (hmono : ∀ n z c z', R n z c z' → S z ⊆ S z')
    (step : ∀ n z (c : Option C), (∀ x, c = some x → x ∈ S z) → ∃ z', R n z c z') (z₀ : Z) :
    ∃ (z : ℕ → Z) (c : ℕ → Option C), z 0 = z₀ ∧ (∀ n, R n (z n) (c n) (z (n + 1))) ∧
      ∀ j, ∀ x ∈ S (z j), ∀ m, ∃ n ≥ m, c n = some x := by
  classical
  choose e he he' using fun z ↦ exists_enum (hS z)
  let upd : ℕ → Z × (ℕ → ℕ → Option C) → (ℕ → ℕ → Option C) := fun n p ↦
    Function.update p.2 n (e p.1)
  let pick : ℕ → Z × (ℕ → ℕ → Option C) → Option C := fun n p ↦
    let c := upd n p (Nat.unpair (Nat.unpair n).1).1 (Nat.unpair (Nat.unpair n).1).2
    if ∀ x, c = some x → x ∈ S p.1 then c else none
  have hpick : ∀ n p x, pick n p = some x → x ∈ S p.1 := by
    intro n p x hx
    simp only [pick] at hx
    split_ifs at hx with h
    exact h x hx
  choose nxt hnxt using fun n (p : Z × (ℕ → ℕ → Option C)) ↦ step n p.1 (pick n p) (hpick n p)
  let σ : ℕ → Z × (ℕ → ℕ → Option C) := fun n ↦
    Nat.rec (z₀, fun _ _ ↦ none) (fun n p ↦ (nxt n p, upd n p)) n
  have hσ : ∀ n, σ (n + 1) = (nxt n (σ n), upd n (σ n)) := fun _ ↦ rfl
  have hR : ∀ n, R n (σ n).1 (pick n (σ n)) (σ (n + 1)).1 := fun n ↦ by
    rw [hσ]; exact hnxt n (σ n)
  have hS' : ∀ m n, m ≤ n → S (σ m).1 ⊆ S (σ n).1 := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans (hmono _ _ _ _ (hR _))
  have hF : ∀ j n, j < n → (σ n).2 j = e (σ j).1 := by
    intro j n hn
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hσ]
      change Function.update (σ n).2 n (e (σ n).1) j = _
      by_cases h : j = n
      · subst h; simp
      · rw [Function.update_of_ne h]; exact ih (by omega)
  refine ⟨fun n ↦ (σ n).1, fun n ↦ pick n (σ n), rfl, hR, fun j x hx m ↦ ?_⟩
  obtain ⟨k, hk⟩ := he _ x hx
  let n := Nat.pair (Nat.pair j k) m
  have hjn : j ≤ n := (Nat.left_le_pair j k).trans (Nat.left_le_pair _ m)
  refine ⟨n, Nat.right_le_pair _ m, ?_⟩
  have hu : upd n (σ n) j k = some x := by
    have := hF j (n + 1) (by omega)
    rw [hσ] at this
    exact (congrFun this k).trans hk
  have hn : (Nat.unpair (Nat.unpair n).1).1 = j ∧ (Nat.unpair (Nat.unpair n).1).2 = k := by
    simp [n]
  simp only [pick, hn.1, hn.2, hu]
  refine ite_eq_left ?_
  intro y hy
  cases hy
  exact hS' j n hjn hx

/-! ### Limits -/

variable {Ω : Type} [Long Ω]

open Classical in
/-- The limit of a sequence of values of one coordinate. -/
noncomputable def limVal (δ : Ω) (u : ℕ → Option (Fn Ω)) : Option (Fn Ω) :=
  if ∃ n, u n ≠ none then
    some ⟨δ, fun i ↦ if h : ∃ x : Fn Ω, (∃ n, u n = some x) ∧ i.1 < x.h then h.choose.f i else none⟩
  else none

theorem limVal_ne {δ : Ω} {u : ℕ → Option (Fn Ω)} : limVal δ u ≠ none ↔ ∃ n, u n ≠ none := by
  simp only [limVal]
  split_ifs with h <;> simp [h]

theorem limVal_h {δ : Ω} {u : ℕ → Option (Fn Ω)} {x : Fn Ω} (h : limVal δ u = some x) :
    x.h = δ := by
  simp only [limVal] at h
  split_ifs at h with h'
  cases h
  rfl

theorem limVal_f {δ : Ω} {u : ℕ → Option (Fn Ω)} (hu : ∀ m n, m ≤ n → ValLe (u n) (u m))
    {x y : Fn Ω} (h : limVal δ u = some x) {n : ℕ} (hn : u n = some y) {i : Lev Ω}
    (hi : i.1 < y.h) : x.f i = y.f i := by
  have hex : ∃ x : Fn Ω, (∃ n, u n = some x) ∧ i.1 < x.h := ⟨y, ⟨n, hn⟩, hi⟩
  simp only [limVal] at h
  split_ifs at h with h'
  cases h
  simp only [hex, ↓reduceDIte]
  obtain ⟨⟨m, hm⟩, hi'⟩ := hex.choose_spec
  obtain ⟨a, ha, -, haf⟩ := hu m (max m n) (le_max_left _ _) _ hm
  obtain ⟨b, hb, -, hbf⟩ := hu n (max m n) (le_max_right _ _) _ hn
  cases ha.symm.trans hb
  exact (haf i hi').symm.trans (hbf i hi)

open Classical in
/-- The limit of a descending sequence of conditions, with a prescribed ladder at the top. -/
noncomputable def lim (δ : Ω) (T : Lev Ω → Option (List Ω)) (r : ℕ → Raw Ω (Crd Ω)) :
    Raw Ω (Crd Ω) where
  ht := δ
  fr η := if h : ∃ n, η ≤ (r n).ht then (r (Nat.find h)).fr η else if η = δ then T else fun _ ↦ none
  val c := limVal δ fun n ↦ (r n).val c

/-- The conditions on a sequence for the limit of its heights. -/
structure LimSeq (δ : Ω) (r : ℕ → Raw Ω (Crd Ω)) : Prop where
  /-- The sequence descends. -/
  anti : ∀ m n, m ≤ n → r n ≤ r m
  /-- The heights stay below the limit. -/
  lt : ∀ n, (r n).ht < δ
  /-- The heights are cofinal. -/
  cof : ∀ β < δ, ∃ n, β ≤ (r n).ht

/-- Validity of the ladder placed on top of a limit. -/
structure TopOK (δ : Ω) (T : Lev Ω → Option (List Ω)) : Prop where
  /-- The ladder lies below the tip. -/
  lt : ∀ i w, T i = some w → i.1 < δ
  /-- Words end in the tip. -/
  last : ∀ i w, T i = some w → w.getLast? = some δ
  /-- Words are short. -/
  len : ∀ i w, T i = some w → w.length ≤ i.2
  /-- One level for each bound. -/
  uniq : ∀ i j, T i ≠ none → T j ≠ none → i.2 = j.2 → i = j
  /-- The ladder is cofinal. -/
  fin : ∀ β, β < δ → {i | T i ≠ none ∧ i.1 ≤ β}.Finite
  /-- The ladder is infinite. -/
  unb : (∃ i, T i ≠ none) → ∀ l, ∃ i, l ≤ i.2 ∧ T i ≠ none

theorem topOK_none (δ : Ω) : TopOK δ fun _ ↦ none where
  lt _ _ h := by cases h
  last _ _ h := by cases h
  len _ _ h := by cases h
  uniq _ _ h := (h rfl).elim
  fin _ _ := by simp
  unb h := by simp at h

section Lim

variable {δ : Ω} {T : Lev Ω → Option (List Ω)} {r : ℕ → Raw Ω (Crd Ω)}

theorem LimSeq.lim_fr (h : LimSeq δ r) {η : Ω} {n : ℕ} (hn : η ≤ (r n).ht) :
    (lim δ T r).fr η = (r n).fr η := by
  classical
  have hex : ∃ n, η ≤ (r n).ht := ⟨n, hn⟩
  simp only [lim, hex, ↓reduceDIte]
  exact ((h.anti _ _ (Nat.find_min' hex hn)).1.2 η (Nat.find_spec hex)).symm

theorem LimSeq.lim_fr_top (h : LimSeq δ r) : (lim δ T r).fr δ = T := by
  have hex : ¬ ∃ n, δ ≤ (r n).ht := fun ⟨n, hn⟩ ↦ (h.lt n).not_ge hn
  simp [lim, hex]

theorem LimSeq.lim_fr_above {η : Ω} (h : LimSeq δ r) (hη : δ < η) :
    (lim δ T r).fr η = fun _ ↦ none := by
  have hex : ¬ ∃ n, η ≤ (r n).ht := fun ⟨n, hn⟩ ↦ ((h.lt n).trans hη).not_ge hn
  simp [lim, hex, hη.ne']

theorem LimSeq.lim_le (h : LimSeq δ r) (hr : ∀ n, OK (r n)) (n : ℕ) : lim δ T r ≤ r n := by
  refine le_def.2 ⟨⟨(h.lt n).le, fun η hη ↦ h.lim_fr hη⟩, fun c y hy ↦ ?_⟩
  have hne : limVal δ (fun n ↦ (r n).val c) ≠ none := limVal_ne.2 ⟨n, by simp [hy]⟩
  obtain ⟨x, hx⟩ := Option.ne_none_iff_exists'.1 hne
  refine ⟨x, hx, ?_, fun i hi ↦ ?_⟩
  · rw [limVal_h hx]
    exact ((hr n).h_le c y hy).trans (h.lt n).le
  · exact limVal_f (fun m n hmn ↦ (le_def.1 (h.anti m n hmn)).2 c) hx hy hi

theorem LimSeq.frameOK (h : LimSeq δ r) (hr : ∀ n, OK (r n)) (hT : TopOK δ T) :
    FrameOK δ (lim δ T r).fr := by
  have key : ∀ η, (∃ n, (lim δ T r).fr η = (r n).fr η) ∨ (η = δ ∧ (lim δ T r).fr η = T) ∨
      (lim δ T r).fr η = fun _ ↦ none := by
    intro η
    rcases lt_trichotomy η δ with hη | rfl | hη
    · obtain ⟨n, hn⟩ := h.cof η hη
      exact Or.inl ⟨n, h.lim_fr hn⟩
    · exact Or.inr (Or.inl ⟨rfl, h.lim_fr_top⟩)
    · exact Or.inr (Or.inr (h.lim_fr_above hη))
  constructor
  · intro η i w hw
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn] at hw
    · exact ((hr n).frame.le η i w hw).trans (h.lt n).le
    · cases hw
  · intro η i w hw
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn] at hw
    · exact (hr n).frame.lt η i w hw
    · exact hT.lt i w hw
    · cases hw
  · intro η i w hw
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn] at hw
    · exact (hr n).frame.last η i w hw
    · exact hT.last i w hw
    · cases hw
  · intro η i w hw
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn] at hw
    · exact (hr n).frame.len η i w hw
    · exact hT.len i w hw
    · cases hw
  · intro η i j hi hj
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn] at hi hj
    · exact (hr n).frame.uniq η i j hi hj
    · exact hT.uniq i j hi hj
    · exact (hi rfl).elim
  · intro η β hβ
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn]
    · exact (hr n).frame.fin η β hβ
    · exact hT.fin β hβ
    · simp
  · intro η
    rcases key η with ⟨n, hn⟩ | ⟨rfl, hn⟩ | hn <;> rw [hn]
    · exact (hr n).frame.unb η
    · exact hT.unb
    · intro hi
      simp at hi

theorem LimSeq.cond (h : LimSeq δ r) (hr : ∀ n, Cond (r n)) (hT : TopOK δ T)
    (hcof : ∀ n, ∀ c ∈ supp (r n), ∀ β < δ, ∃ m y, (r m).val c = some y ∧ β ≤ y.h)
    (htop : ∀ c x, (lim δ T r).val c = some x → (∃ i, T i ≠ none) →
      Settled c x (lim δ T r) δ) : Cond (lim δ T r) := by
  have hle := h.lim_le (T := T) fun n ↦ (hr n).toOK
  have hsupp : ∀ c ∈ supp (lim δ T r), ∃ n, c ∈ supp (r n) := fun c hc ↦ limVal_ne.1 hc
  refine cond_of_local (h.frameOK (fun n ↦ (hr n).toOK) hT)
    ((countable_iUnion fun n ↦ (hr n).count).mono fun c hc ↦ mem_iUnion.2 (hsupp c hc))
    fun c x hx ↦ ?_
  obtain ⟨n, hn⟩ := hsupp c (mem_supp hx)
  refine ⟨(hr n).good c hn, Or.inl ⟨(limVal_h hx).le, fun η hη hle' ↦ ?_⟩⟩
  rw [limVal_h hx] at hle'
  rcases hle'.lt_or_eq with hlt | rfl
  · obtain ⟨m, y, hy, hηy⟩ := hcof n c hn η hlt
    have hηm := hηy.trans ((hr m).h_le c y hy)
    refine ((hr m).settled c y hy η ((tip_iff (hle m).1 hηm).1 hη) hηy).mono
      ((hr n).good c hn) (hr m).frame (leOn_of_le (hle m) _) hηm fun i hi ↦ ?_
    exact limVal_f (fun m n hmn ↦ (le_def.1 (h.anti m n hmn)).2 c) hx hy (hi.trans_le hηy)
  · refine htop c x hx ?_
    rwa [Tip, h.lim_fr_top] at hη

end Lim

/-- Sequences have a least strict upper bound. -/
theorem exists_sup (s : ℕ → Ω) :
    ∃ δ, (∀ n, s n < δ) ∧ ∀ β < δ, ∃ n, β ≤ s n := by
  obtain ⟨b, hb⟩ := Long.bounded s
  obtain ⟨δ, hδ, hmin⟩ := (Long.wf (Ω := Ω)).has_min {b | ∀ n, s n < b} ⟨b, hb⟩
  refine ⟨δ, hδ, fun β hβ ↦ ?_⟩
  by_contra hn
  push Not at hn
  exact hmin β hn hβ

theorem supp_mono {J : Type} {r s : Raw Ω J} (h : r ≤ s) : supp s ⊆ supp r := by
  intro c hc
  obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 hc
  obtain ⟨x, hx, -⟩ := (le_def.1 h).2 c y hy
  exact mem_supp hx

/-- Lower bounds for sequences of states, raising all coordinates cofinally. -/
theorem fusion {Z : Type*} (v : Z → Raw Ω (Crd Ω)) (hv : ∀ z, Cond (v z)) (E : Z → Z → Prop)
    (hE : ∀ x y z, E x y → E y z → E x z) (hle : ∀ x y, E x y → v y ≤ v x)
    (D : ℕ → Z → Prop) (step : ∀ n z, ∃ z', E z z' ∧ D n z')
    (raise : ∀ z, ∀ c ∈ supp (v z), ∃ z', E z z' ∧ ∃ y, (v z').val c = some y ∧ (v z).ht ≤ y.h)
    (grow : ∀ z, ∃ z', E z z' ∧ (v z).ht < (v z').ht) (z₀ : Z) :
    ∃ z : ℕ → Z, z 0 = z₀ ∧ (∀ n, E (z n) (z (n + 1))) ∧
      (∀ n, ∃ z', D n z' ∧ E (z n) z' ∧ E z' (z (n + 1))) ∧
      ∃ q, Cond q ∧ (∀ n, q ≤ v (z n)) ∧ ∀ c ∈ supp q, ∃ n, c ∈ supp (v (z n)) := by
  obtain ⟨z, c, hz, hR, hc⟩ := exists_bookkeeping (fun z ↦ supp (v z)) (fun z ↦ (hv z).count)
    (fun n z c z' ↦ ∃ z₁, D n z₁ ∧ E z z₁ ∧ E z₁ z' ∧ (v z).ht < (v z').ht ∧
      ∀ x, c = some x → ∃ y, (v z').val x = some y ∧ (v z).ht ≤ y.h)
    (fun n z c z' ⟨z₁, _, h₁, h₂, _⟩ ↦ supp_mono (hle _ _ (hE _ _ _ h₁ h₂)))
    (fun n z c hc ↦ by
      obtain ⟨z₁, h₁, hd⟩ := step n z
      obtain ⟨z₂, h₂, hlt⟩ := grow z₁
      have hz₁ := (hle _ _ h₁).1.1
      cases c with
      | none => exact ⟨z₂, z₁, hd, h₁, h₂, hz₁.trans_lt hlt, fun x hx ↦ by cases hx⟩
      | some x =>
        have hx := supp_mono (hle _ _ (hE _ _ _ h₁ h₂)) (hc x rfl)
        obtain ⟨z₃, h₃, y, hy, hh⟩ := raise z₂ x hx
        refine ⟨z₃, z₁, hd, h₁, hE _ _ _ h₂ h₃, (hz₁.trans_lt hlt).trans_le (hle _ _ h₃).1.1,
          fun x' hx' ↦ ?_⟩
        cases hx'
        exact ⟨y, hy, (hz₁.trans_lt hlt).le.trans hh⟩) z₀
  have hE' : ∀ n, E (z n) (z (n + 1)) := fun n ↦
    let ⟨_, _, h₁, h₂, _⟩ := hR n; hE _ _ _ h₁ h₂
  refine ⟨z, hz, hE', fun n ↦ (let ⟨z₁, hd, h₁, h₂, _⟩ := hR n; ⟨z₁, hd, h₁, h₂⟩), ?_⟩
  have hlt : ∀ n, (v (z n)).ht < (v (z (n + 1))).ht := fun n ↦
    let ⟨_, _, _, _, h, _⟩ := hR n; h
  obtain ⟨δ, hδ, hcof⟩ := exists_sup fun n ↦ (v (z n)).ht
  have hL : LimSeq δ fun n ↦ v (z n) := by
    refine ⟨fun m n hmn ↦ ?_, hδ, hcof⟩
    induction hmn with
    | refl => exact le_rfl
    | step _ ih => exact (hle _ _ (hE' _)).trans ih
  refine ⟨lim δ (fun _ ↦ none) fun n ↦ v (z n), hL.cond (fun n ↦ hv _) (topOK_none δ) ?_ ?_,
    hL.lim_le fun n ↦ (hv _).toOK, fun c hc ↦ limVal_ne.1 hc⟩
  · intro n d hd β hβ
    obtain ⟨m, hm⟩ := hcof β hβ
    obtain ⟨k, hk, hck⟩ := hc n d hd m
    obtain ⟨_, _, _, _, _, h⟩ := hR k
    obtain ⟨y, hy, hh⟩ := h d hck
    exact ⟨k + 1, y, hy, hm.trans ((hL.anti m k hk).1.1.trans hh)⟩
  · rintro c x hx ⟨i, hi⟩
    exact (hi rfl).elim

/-- The conclusion of the raising lemma for one coordinate. -/
def Raises (c : Crd Ω) : Prop :=
  ∀ r, Cond r → ∀ (i₀ : Lev Ω) (z₀ : Option Ω), (∀ x, r.val c = some x → x.h ≤ i₀.1) →
    ∃ s, Cond s ∧ s ≤ r ∧ (∀ d, d ∉ cl c → s.val d = r.val d) ∧
      ∃ y, s.val c = some y ∧ r.ht ≤ y.h ∧ (i₀.1 < r.ht → y.f i₀ = z₀)

/-- Meet countably many dense open sets with coordinates in a closed set. -/
theorem dist {Y : Set (Crd Ω)} (hY : Closed Y) (hR : ∀ c ∈ Y, Raises c)
    (D : ℕ → Set (Raw Ω (Crd Ω))) {r₀ : Raw Ω (Crd Ω)} (hr₀ : Cond r₀) (hs₀ : supp r₀ ⊆ Y)
    (hD : ∀ n r, Cond r → supp r ⊆ Y → r ≤ r₀ → ∃ s, s ≤ r ∧ Cond s ∧ supp s ⊆ Y ∧ s ∈ D n)
    (ho : ∀ n r s, r ∈ D n → s ≤ r → s ∈ D n) :
    ∃ q, q ≤ r₀ ∧ Cond q ∧ supp q ⊆ Y ∧ ∀ n, q ∈ D n := by
  let Z := {r : Raw Ω (Crd Ω) // Cond r ∧ supp r ⊆ Y ∧ r ≤ r₀}
  obtain ⟨z, hz, -, hd, q, hq, hqz, hqs⟩ := fusion (Z := Z) (fun z ↦ z.val) (fun z ↦ z.property.1)
    (fun x y ↦ y.val ≤ x.val) (fun _ _ _ h h' ↦ h'.trans h) (fun _ _ h ↦ h) (fun n z ↦ z.val ∈ D n)
    (fun n z ↦ by
      obtain ⟨s, h₁, h₂, h₃, h₄⟩ := hD n z.val z.property.1 z.property.2.1 z.property.2.2
      exact ⟨⟨s, h₂, h₃, h₁.trans z.property.2.2⟩, h₁, h₄⟩)
    (fun z c hc ↦ by
      obtain ⟨s, h₁, h₂, h₃, y, hy, hh, -⟩ :=
        hR c (z.property.2.1 hc) z.val z.property.1 (z.val.ht, 0) none
        fun x hx ↦ z.property.1.h_le c x hx
      refine ⟨⟨s, h₁, fun d hd ↦ ?_, h₂.trans z.property.2.2⟩, h₂, y, hy, hh⟩
      by_cases hdc : d ∈ cl c
      · exact hY.cl_subset (z.property.2.1 hc) hdc
      · exact z.property.2.1 fun h ↦ hd ((h₃ d hdc).trans h))
    (fun z ↦ by
      obtain ⟨γ, hγ⟩ := exists_gt' z.val.ht
      obtain ⟨h₁, h₂⟩ := z.property.1.lift hγ.le
      exact ⟨⟨_, h₁, z.property.2.1, h₂.trans z.property.2.2⟩, h₂, hγ⟩)
    ⟨r₀, hr₀, hs₀, le_rfl⟩
  refine ⟨q, by simpa [hz] using hqz 0, hq, fun c hc ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hqs c hc
    exact (z n).property.2.1 hn
  · obtain ⟨z', hd', -, hz'⟩ := hd n
    exact ho n _ _ hd' ((hqz (n + 1)).trans hz')

/-- Ladders of different tips are almost disjoint. -/
theorem FrameOK.ad {γ : Ω} {W : Frame Ω} (h : FrameOK γ W) {δ η : Ω} (hne : δ ≠ η) :
    {i | W δ i ≠ none ∧ W η i ≠ none}.Finite := by
  have key : ∀ {δ η : Ω}, δ < η → {i | W δ i ≠ none ∧ W η i ≠ none}.Finite := by
    intro δ η hlt
    refine (h.fin η δ hlt).subset fun i hi ↦ ⟨hi.2, ?_⟩
    obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 hi.1
    exact (h.lt δ i w hw).le
  rcases hne.lt_or_gt with hlt | hlt
  · exact key hlt
  · exact (key hlt).subset fun i hi ↦ ⟨hi.2, hi.1⟩

/-- Every good coordinate can be raised to the height of the frame, with a prescribed value. -/
theorem Good.raises {c : Crd Ω} (hc : Good c) : Raises c := by
  classical
  induction c using below_wf.induction with
  | _ c ih =>
  intro r hr i₀ z₀ hi₀
  have hcY : c ∉ bl c := not_below_self c
  have hcount : {δ | Tip r δ}.Countable := by
    refine (Long.countable_Iic r.ht).mono fun δ hδ ↦ ?_
    obtain ⟨i, hi⟩ := hδ
    obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 hi
    exact hr.frame.le δ i w hw
  obtain ⟨e, he, he'⟩ := exists_enum hcount
  -- decide all tips below the coordinate
  obtain ⟨q, hqr, hq, hqs, hqD⟩ := dist (closed_bl c) (fun d hd ↦ ih d hd (hc.of_below d hd))
    (fun n ↦ {q | ∀ δ, e n = some δ → ∃ v, Dec c q δ v}) (hr.res (closed_bl c)) (supp_res _ _)
    (fun n s hs hss hsr ↦ by
      cases hn : e n with
      | none => exact ⟨s, le_rfl, hs, hss, fun δ hδ ↦ by cases hδ⟩
      | some δ =>
        have hδ : Tip s δ := Tip.mono (s := r.res (bl c)) hr.frame hsr.1 (he' n δ hn)
        obtain ⟨t, h₁, h₂, h₃, v, hv⟩ := hc.total hs.toOK hss hδ
        exact ⟨t, h₁, h₂, h₃, fun δ' hδ' ↦ by cases hδ'; exact ⟨v, hv⟩⟩)
    (fun n s t hs ht δ hδ ↦ by
      obtain ⟨v, hv⟩ := hs δ hδ
      exact ⟨v, hc.dec_mono (leOn_of_le ht _) hv⟩)
  set g := glue (bl c) q r
  have hg : Cond g := hq.glue (closed_bl c) hr hqr
  have hgr : g ≤ r := glue_le_right hqr
  have hgq : g ≤ q := glue_le_left hqs
  have hgc : g.val c = r.val c := glue_notMem hcY
  have hdec : ∀ δ, ∃ v, Tip r δ → Dec c g δ v := by
    intro δ
    by_cases hδ : Tip r δ
    · obtain ⟨k, hk⟩ := he δ hδ
      obtain ⟨v, hv⟩ := hqD k δ hk
      exact ⟨v, fun _ ↦ hc.dec_mono (leOn_of_le hgq _) hv⟩
    · exact ⟨true, fun h ↦ (hδ h).elim⟩
  choose v hv using hdec
  let Q : Lev Ω → ℕ → Prop := fun i k ↦ ∃ δ, e k = some δ ∧ r.fr δ i ≠ none
  let f : Lev Ω → Option Ω := fun i ↦
    if h : ∃ x, r.val c = some x ∧ i.1 < x.h then h.choose.f i
    else if i = i₀ then z₀
    else if h : ∃ k, Q i k then
      if v (Nat.find_spec h).choose = true then some (Nat.find_spec h).choose else none
    else none
  have hold : ∀ x, r.val c = some x → ∀ i : Lev Ω, i.1 < x.h → f i = x.f i := by
    intro x hx i hi
    have hex : ∃ x, r.val c = some x ∧ i.1 < x.h := ⟨x, hx, hi⟩
    simp only [f, hex, ↓reduceDIte]
    exact congrArg (fun z : Fn Ω ↦ z.f i)
      (Option.some_injective _ (hex.choose_spec.1.symm.trans hx))
  have hnew : ∀ δ, Tip r δ → (∀ x, r.val c = some x → x.h < δ) →
      {i | r.fr δ i ≠ none ∧ f i ≠ if v δ = true then some δ else none}.Finite := by
    intro δ hδ hlt
    obtain ⟨k, hk⟩ := he δ hδ
    have h₁ : {i : Lev Ω | r.fr δ i ≠ none ∧ ∃ x, r.val c = some x ∧ i.1 < x.h}.Finite := by
      cases hx : r.val c with
      | none => simp
      | some x =>
        refine (hr.frame.fin δ x.h (hlt x hx)).subset fun i hi ↦ ⟨hi.1, ?_⟩
        obtain ⟨y, hy, hi'⟩ := hi.2
        cases hy
        exact hi'.le
    have h₂ : (⋃ j ∈ {j | j < k}, {i | ∃ η, e j = some η ∧ η ≠ δ ∧ r.fr δ i ≠ none ∧
        r.fr η i ≠ none}).Finite := by
      refine (finite_lt_nat k).biUnion fun j _ ↦ ?_
      cases hj : e j with
      | none => simp
      | some η =>
        by_cases hne : η = δ
        · refine finite_empty.subset ?_
          rintro i ⟨η', h, h', -⟩
          cases h
          exact h' hne
        · refine (hr.frame.ad (δ := δ) (η := η) (Ne.symm hne)).subset ?_
          rintro i ⟨η', h, -, h'⟩
          cases h
          exact h'
    refine ((h₁.union (finite_singleton i₀)).union h₂).subset fun i hi ↦ ?_
    by_contra hn
    simp only [mem_union, not_or, mem_singleton_iff] at hn
    obtain ⟨⟨hn₁, hn₂⟩, hn₃⟩ := hn
    have hn₁' : ¬ ∃ x, r.val c = some x ∧ i.1 < x.h := fun h ↦ hn₁ ⟨hi.1, h⟩
    have hex : ∃ k, Q i k := ⟨k, δ, hk, hi.1⟩
    have hsp := (Nat.find_spec hex).choose_spec
    have heq : (Nat.find_spec hex).choose = δ := by
      by_contra hne
      rcases (Nat.find_min' hex (⟨δ, hk, hi.1⟩ : Q i k)).lt_or_eq with hlt' | heq
      · exact hn₃ (mem_iUnion₂.2 ⟨_, hlt', _, hsp.1, hne, hi.1, hsp.2⟩)
      · exact hne (Option.some_injective _
          (hsp.1.symm.trans ((congrArg e heq).trans hk)))
    apply hi.2
    simp only [f, hn₁', hn₂, hex, ↓reduceDIte, ↓reduceIte, heq]
  let y : Fn Ω := ⟨r.ht, f⟩
  have hyv : ValLe (some y) (g.val c) := by
    rw [hgc]
    intro x hx
    exact ⟨y, rfl, hr.h_le c x hx, hold x hx⟩
  refine ⟨g.set c y, hg.set hc hyv hgr.1.1 fun δ hδ hle ↦ ?_, (set_le hyv).trans hgr,
    fun d hd ↦ ?_, y, set_self _ _ _, le_rfl, fun hi ↦ ?_⟩
  · have hδr : Tip r δ := (tip_iff hgr.1 hle).1 hδ
    by_cases hlt : ∀ x, r.val c = some x → x.h < δ
    · obtain ⟨l, hl⟩ := ((hnew δ hδr hlt).image Prod.snd).bddAbove
      refine ⟨v δ, hv δ hδr, l + 1, fun i w hw hi ↦ ?_⟩
      rw [hgr.1.2 δ hle] at hw
      have hfi : f i = if v δ = true then some δ else none := by
        by_contra hne
        have := hl (mem_image_of_mem Prod.snd (show i ∈ {i | r.fr δ i ≠ none ∧
          f i ≠ if v δ = true then some δ else none} from ⟨by simp [hw], hne⟩))
        omega
      refine ⟨fun hvt ↦ ⟨δ, w, by simpa [hvt] using hfi, ?_, List.prefix_rfl, ?_⟩,
        fun hvf ↦ by simpa [hvf] using hfi⟩
      · rw [hgr.1.2 δ hle]; exact hw
      · rw [← hvt]; exact hv δ hδr
    · push Not at hlt
      obtain ⟨x, hx, hδx⟩ := hlt
      exact (hr.settled c x hx δ hδr hδx).mono hc hr.frame (leOn_of_le hgr _) hle
        fun i hi ↦ hold x hx i (hi.trans_le hδx)
  · rw [set_ne _ _ (fun h ↦ hd (Or.inl h))]
    exact glue_notMem fun h ↦ hd (Or.inr h)
  · have hn : ¬ ∃ x, r.val c = some x ∧ i₀.1 < x.h := fun ⟨x, hx, h⟩ ↦ (hi₀ x hx).not_gt h
    simp only [y, f, hn, ↓reduceDIte, ↓reduceIte]

end TopologyByExample.LadderCones
