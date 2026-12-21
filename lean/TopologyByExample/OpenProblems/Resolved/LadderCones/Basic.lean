/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.List.Infix
public import Mathlib.Order.WellFounded
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Interval.Set.Defs
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Tactic.Common

/-!
# Countable conditions for separating ladders of cones

This file defines the conditions of a forcing notion adding `ω₁` many tips, each with a ladder of
levels and a finite word on each level of its ladder, together with functions selecting
representatives for all sets of tips. A condition consists of a countable frame, carrying the
tips and their words, and of countably many coordinates. A coordinate carries a name for a set of
tips and a countable approximation to the function which selects its representatives. Coordinates
form a well-founded tree, since the name of a coordinate only refers to coordinates below it.
Each coordinate has its own height. As a consequence a condition can be glued to any extension of
its restriction to a downward closed set of coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

/-- A well order which behaves like the countable ordinals. -/
class Long (Ω : Type) extends LinearOrder Ω where
  /-- The order is a well order. -/
  wf : WellFounded (fun a b : Ω ↦ a < b)
  /-- Initial segments are countable. -/
  countable_Iic : ∀ a : Ω, (Set.Iic a).Countable
  /-- Sequences are strictly bounded. -/
  bounded : ∀ s : ℕ → Ω, ∃ b, ∀ n, s n < b

instance {Ω : Type} [Long Ω] : WellFoundedLT Ω := ⟨Long.wf.apply⟩

/-- The levels. The first coordinate is the height, the second bounds the length of words. -/
abbrev Lev (Ω : Type) : Type := Ω × ℕ

/-- Words of the tips on the levels of their ladders. -/
abbrev Frame (Ω : Type) : Type := Ω → Lev Ω → Option (List Ω)

/-- A partial selection of representatives with its height. -/
structure Fn (Ω : Type) where
  /-- The function is only specified on the levels below this height. -/
  h : Ω
  /-- The selected representative. -/
  f : Lev Ω → Option Ω

/-- Raw data of conditions with coordinates in `J`. -/
structure Raw (Ω J : Type) where
  /-- The height of the frame. -/
  ht : Ω
  /-- The words of the tips. -/
  fr : Frame Ω
  /-- The coordinates. -/
  val : J → Option (Fn Ω)

/-- The parameter set for names. -/
abbrev Par (Ω : Type) : Type := Set Ω

/-- Coordinates, given by a name referring to other coordinates. -/
inductive Crd (Ω : Type) : Type
  /-- The coordinate with the name of the empty set. -/
  | leaf : Crd Ω
  /-- A list of earlier coordinates and a predicate deciding membership. -/
  | mk (A : Par Ω → Crd Ω) (N : Raw Ω (Par Ω) → Ω → Bool → Prop) : Crd Ω

variable {Ω J : Type}

/-- End extension of partial selections. -/
def ValLe [LT Ω] [LE Ω] (x y : Option (Fn Ω)) : Prop :=
  ∀ y₀, y = some y₀ → ∃ x₀, x = some x₀ ∧ y₀.h ≤ x₀.h ∧ ∀ i : Lev Ω, i.1 < y₀.h → x₀.f i = y₀.f i

/-- End extension of frames. -/
def FrameLe [LE Ω] {J J' : Type} (r : Raw Ω J) (s : Raw Ω J') : Prop :=
  s.ht ≤ r.ht ∧ ∀ δ ≤ s.ht, r.fr δ = s.fr δ

/-- Extension on a set of coordinates. -/
def LeOn [LT Ω] [LE Ω] (S : Set J) (r s : Raw Ω J) : Prop :=
  FrameLe r s ∧ ∀ c ∈ S, ValLe (r.val c) (s.val c)

/-- Pull back the coordinates along a list. -/
def Raw.pull {J' : Type} (r : Raw Ω J) (A : J' → J) : Raw Ω J' := ⟨r.ht, r.fr, r.val ∘ A⟩

section Order

variable [Long Ω]

theorem ValLe.refl (x : Option (Fn Ω)) : ValLe x x :=
  fun y hy ↦ ⟨y, hy, le_rfl, fun _ _ ↦ rfl⟩

theorem ValLe.trans {x y z : Option (Fn Ω)} (h : ValLe x y) (h' : ValLe y z) : ValLe x z := by
  intro z₀ hz
  obtain ⟨y₀, hy, hh, hf⟩ := h' z₀ hz
  obtain ⟨x₀, hx, hh', hf'⟩ := h y₀ hy
  exact ⟨x₀, hx, hh.trans hh', fun i hi ↦ (hf' i (hi.trans_le hh)).trans (hf i hi)⟩

theorem ValLe.none (x : Option (Fn Ω)) : ValLe x none := fun _ h ↦ by cases h

theorem FrameLe.refl (r : Raw Ω J) : FrameLe r r := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem FrameLe.trans {J₁ J₂ J₃ : Type} {r : Raw Ω J₁} {s : Raw Ω J₂} {t : Raw Ω J₃}
    (h : FrameLe r s) (h' : FrameLe s t) : FrameLe r t :=
  ⟨h'.1.trans h.1, fun δ hδ ↦ (h.2 δ (hδ.trans h'.1)).trans (h'.2 δ hδ)⟩

theorem LeOn.refl (S : Set J) (r : Raw Ω J) : LeOn S r r := ⟨.refl r, fun _ _ ↦ .refl _⟩

theorem LeOn.trans {S : Set J} {r s t : Raw Ω J} (h : LeOn S r s) (h' : LeOn S s t) :
    LeOn S r t := ⟨h.1.trans h'.1, fun c hc ↦ (h.2 c hc).trans (h'.2 c hc)⟩

theorem LeOn.mono {S T : Set J} {r s : Raw Ω J} (h : LeOn S r s) (hT : T ⊆ S) : LeOn T r s :=
  ⟨h.1, fun c hc ↦ h.2 c (hT hc)⟩

instance : LE (Raw Ω J) := ⟨LeOn univ⟩

theorem le_def {r s : Raw Ω J} : r ≤ s ↔ FrameLe r s ∧ ∀ c, ValLe (r.val c) (s.val c) :=
  ⟨fun h ↦ ⟨h.1, fun c ↦ h.2 c trivial⟩, fun h ↦ ⟨h.1, fun c _ ↦ h.2 c⟩⟩

instance : Preorder (Raw Ω J) where
  le_refl r := LeOn.refl univ r
  le_trans _ _ _ h h' := LeOn.trans h h'

theorem leOn_of_le {r s : Raw Ω J} (h : r ≤ s) (S : Set J) : LeOn S r s :=
  LeOn.mono h (subset_univ S)

end Order

/-! ### Coordinates below a coordinate -/

/-- The strict tree order on coordinates. -/
inductive Below : Crd Ω → Crd Ω → Prop
  | base (A N b) : Below (A b) (.mk A N)
  | step (A N b e) : Below e (A b) → Below e (.mk A N)

theorem Below.trans {d e c : Crd Ω} (h : Below d e) (h' : Below e c) : Below d c := by
  induction h' with
  | base A N b => exact .step A N b _ h
  | step A N b e _ ih => exact .step A N b _ (ih h)

theorem below_acc (c : Crd Ω) : Acc Below c := by
  have h : ∀ c : Crd Ω, ∀ e, Below e c → Acc Below e := by
    intro c
    induction c with
    | leaf => intro e he; cases he
    | mk A N ih =>
      intro e he
      cases he with
      | base _ _ b => exact ⟨_, ih b⟩
      | step _ _ b _ h => exact ih b e h
  exact ⟨_, h c⟩

theorem below_wf : WellFounded (Below (Ω := Ω)) := ⟨below_acc⟩

theorem not_below_self (c : Crd Ω) : ¬ Below c c := fun h ↦
  below_wf.asymmetric c c h h

/-- The coordinates below `c`. -/
def bl (c : Crd Ω) : Set (Crd Ω) := {e | Below e c}

/-- The coordinates below or equal to `c`. -/
def cl (c : Crd Ω) : Set (Crd Ω) := {e | e = c ∨ Below e c}

theorem bl_subset_cl (c : Crd Ω) : bl c ⊆ cl c := fun _ h ↦ Or.inr h

theorem self_mem_cl (c : Crd Ω) : c ∈ cl c := Or.inl rfl

/-- Downward closed sets of coordinates. -/
def Closed (Y : Set (Crd Ω)) : Prop := ∀ c ∈ Y, bl c ⊆ Y

theorem Closed.cl_subset {Y : Set (Crd Ω)} (h : Closed Y) {c : Crd Ω} (hc : c ∈ Y) :
    cl c ⊆ Y := by
  rintro e (rfl | he)
  · exact hc
  · exact h c hc he

theorem closed_bl (c : Crd Ω) : Closed (bl c) := fun _ hd _ he ↦ Below.trans he hd

theorem closed_cl (c : Crd Ω) : Closed (cl c) := by
  rintro d (rfl | hd) e he
  · exact Or.inr he
  · exact Or.inr (Below.trans he hd)

theorem Closed.union {Y Z : Set (Crd Ω)} (h : Closed Y) (h' : Closed Z) : Closed (Y ∪ Z) := by
  rintro c (hc | hc)
  · exact (h c hc).trans subset_union_left
  · exact (h' c hc).trans subset_union_right

theorem cl_subset_cl {c d : Crd Ω} (h : d ∈ cl c) : cl d ⊆ cl c := (closed_cl c).cl_subset h

/-! ### Valid conditions -/

/-- The decision about membership of a tip in the set named by a coordinate. -/
def Dec : Crd Ω → Raw Ω (Crd Ω) → Ω → Bool → Prop
  | .leaf, _, _, v => v = false
  | .mk A N, r, δ, v => N (r.pull A) δ v

/-- A frame gives a word to every level of the ladder of a tip. -/
structure FrameOK [Long Ω] (γ : Ω) (W : Frame Ω) : Prop where
  /-- Tips are bounded by the height. -/
  le : ∀ δ i w, W δ i = some w → δ ≤ γ
  /-- The ladder of a tip lies below the tip. -/
  lt : ∀ δ i w, W δ i = some w → i.1 < δ
  /-- Each word ends in its tip. -/
  last : ∀ δ i w, W δ i = some w → w.getLast? = some δ
  /-- The level bounds the length of the word. -/
  len : ∀ δ i w, W δ i = some w → w.length ≤ i.2
  /-- A tip meets at most one level for each length bound. -/
  uniq : ∀ δ i j, W δ i ≠ none → W δ j ≠ none → i.2 = j.2 → i = j
  /-- Ladders are cofinal of order type `ω`. -/
  fin : ∀ δ β, β < δ → {i | W δ i ≠ none ∧ i.1 ≤ β}.Finite
  /-- Ladders are infinite. -/
  unb : ∀ δ, (∃ i, W δ i ≠ none) → ∀ l, ∃ i, l ≤ i.2 ∧ W δ i ≠ none

/-- The tips of a condition. -/
def Tip (r : Raw Ω J) (δ : Ω) : Prop := ∃ i, r.fr δ i ≠ none

/-- The support of a condition. -/
def supp (r : Raw Ω J) : Set J := {c | r.val c ≠ none}

theorem mem_supp {r : Raw Ω J} {c : J} {x : Fn Ω} (h : r.val c = some x) : c ∈ supp r :=
  fun h' ↦ by cases h.symm.trans h'

/-- The selection `x` obeys the name of `c` at the tip `δ`. -/
def Settled (c : Crd Ω) (x : Fn Ω) (r : Raw Ω (Crd Ω)) (δ : Ω) : Prop :=
  ∃ v, Dec c r δ v ∧ ∃ l, ∀ i w, r.fr δ i = some w → l ≤ i.2 →
    (v = true → ∃ b u, x.f i = some b ∧ r.fr b i = some u ∧ u <+: w ∧ Dec c r b true) ∧
    (v = false → x.f i = none)

/-- Validity of a condition, apart from the requirement on its coordinates. -/
structure OK [Long Ω] (r : Raw Ω (Crd Ω)) : Prop where
  /-- The frame is valid. -/
  frame : FrameOK r.ht r.fr
  /-- Only countably many coordinates are used. -/
  count : (supp r).Countable
  /-- Coordinates are not higher than the frame. -/
  h_le : ∀ c x, r.val c = some x → x.h ≤ r.ht
  /-- All tips up to the height of a coordinate are settled. -/
  settled : ∀ c x, r.val c = some x → ∀ δ, Tip r δ → δ ≤ x.h → Settled c x r δ

/-- Coordinates whose names are monotone, and decided densely by conditions below them. -/
inductive Good [Long Ω] : Crd Ω → Prop
  | leaf : Good .leaf
  | mk (A N) : (∀ b, Good (A b)) →
      (∀ r s : Raw Ω (Par Ω), r ≤ s → ∀ δ v, N s δ v → N r δ v) →
      (∀ r : Raw Ω (Crd Ω), OK r → supp r ⊆ bl (.mk A N) → ∀ δ, Tip r δ →
        ∃ s, s ≤ r ∧ OK s ∧ supp s ⊆ bl (.mk A N) ∧ ∃ v, N (s.pull A) δ v) → Good (.mk A N)

section Basic

variable [Long Ω]

theorem Good.of_below {c : Crd Ω} (h : Good c) : ∀ e, Below e c → Good e := by
  induction h with
  | leaf => intro e he; cases he
  | mk A N hA _ _ ih =>
    intro e he
    cases he with
    | base _ _ b => exact hA b
    | step _ _ b _ h => exact ih b e h

/-- The conditions of the forcing notion. -/
structure Cond (r : Raw Ω (Crd Ω)) : Prop extends OK r where
  /-- All coordinates are good. -/
  good : ∀ c ∈ supp r, Good c

theorem Good.dec_mono {c : Crd Ω} (hc : Good c) {r s : Raw Ω (Crd Ω)} (h : LeOn (bl c) r s)
    {δ : Ω} {v : Bool} (hs : Dec c s δ v) : Dec c r δ v := by
  cases hc with
  | leaf => exact hs
  | mk A N hA hm ht =>
    exact hm _ _ (le_def.2 ⟨h.1, fun b ↦ h.2 _ (.base A N b)⟩) δ v hs

omit [Long Ω] in
theorem dec_congr {c : Crd Ω} {r s : Raw Ω (Crd Ω)} (hh : r.ht = s.ht) (hf : r.fr = s.fr)
    (h : ∀ e ∈ bl c, r.val e = s.val e) {δ : Ω} {v : Bool} (hs : Dec c s δ v) :
    Dec c r δ v := by
  cases c with
  | leaf => exact hs
  | mk A N =>
    have : r.pull A = s.pull A := by
      simp only [Raw.pull, hh, hf, Raw.mk.injEq, true_and]
      exact funext fun b ↦ h _ (.base A N b)
    change N (r.pull A) δ v
    rw [this]
    exact hs

theorem Good.total {c : Crd Ω} (hc : Good c) {r : Raw Ω (Crd Ω)} (hr : OK r)
    (hs : supp r ⊆ bl c) {δ : Ω} (hδ : Tip r δ) :
    ∃ s, s ≤ r ∧ Cond s ∧ supp s ⊆ bl c ∧ ∃ v, Dec c s δ v := by
  have hg : ∀ {s : Raw Ω (Crd Ω)}, supp s ⊆ bl c → ∀ e ∈ supp s, Good e :=
    fun hs e he ↦ hc.of_below e (hs he)
  cases hc with
  | leaf => exact ⟨r, le_rfl, ⟨hr, hg hs⟩, hs, false, rfl⟩
  | mk A N hA hm ht =>
    obtain ⟨s, h₁, h₂, h₃, h₄⟩ := ht r hr hs δ hδ
    exact ⟨s, h₁, ⟨h₂, hg h₃⟩, h₃, h₄⟩

theorem tip_iff {J J' : Type} {r : Raw Ω J} {s : Raw Ω J'} (h : FrameLe r s) {δ : Ω}
    (hδ : δ ≤ s.ht) : Tip r δ ↔ Tip s δ := by
  simp only [Tip, h.2 δ hδ]

theorem Tip.mono {J J' : Type} {r : Raw Ω J} {s : Raw Ω J'} (hs : FrameOK s.ht s.fr)
    (h : FrameLe r s) {δ : Ω} (hδ : Tip s δ) : Tip r δ := by
  obtain ⟨i, hi⟩ := hδ
  obtain ⟨w, hw⟩ := Option.ne_none_iff_exists'.1 hi
  exact (tip_iff h (hs.le δ i w hw)).2 ⟨i, hi⟩

theorem fr_mono {J J' : Type} {r : Raw Ω J} {s : Raw Ω J'} (hs : FrameOK s.ht s.fr)
    (h : FrameLe r s) {δ : Ω} {i : Lev Ω} {w : List Ω} (hw : s.fr δ i = some w) :
    r.fr δ i = some w := by
  rw [h.2 δ (hs.le δ i w hw)]
  exact hw

/-- Settled tips stay settled in extensions. -/
theorem Settled.mono {c : Crd Ω} (hc : Good c) {x y : Fn Ω} {r s : Raw Ω (Crd Ω)}
    (hs : FrameOK s.ht s.fr) (h : LeOn (bl c) r s) {δ : Ω} (hδ : δ ≤ s.ht)
    (hxy : ∀ i : Lev Ω, i.1 < δ → x.f i = y.f i)
    (hd : Settled c y s δ) : Settled c x r δ := by
  obtain ⟨v, hv, l, hl⟩ := hd
  refine ⟨v, hc.dec_mono h hv, l, fun i w hw hi ↦ ?_⟩
  rw [h.1.2 δ hδ] at hw
  have hx := hxy i (hs.lt δ i w hw)
  obtain ⟨h₁, h₂⟩ := hl i w hw hi
  refine ⟨fun hv ↦ ?_, fun hv ↦ hx.trans (h₂ hv)⟩
  obtain ⟨b, u, hb, hu, hp, hd⟩ := h₁ hv
  exact ⟨b, u, hx.trans hb, fr_mono hs h.1 hu, hp, hc.dec_mono h hd⟩

/-- Validity can be checked at each coordinate against some valid condition. -/
theorem cond_of_local {g : Raw Ω (Crd Ω)} (hf : FrameOK g.ht g.fr) (hs : (supp g).Countable)
    (h : ∀ c x, g.val c = some x → Good c ∧
      ((x.h ≤ g.ht ∧ ∀ δ, Tip g δ → δ ≤ x.h → Settled c x g δ) ∨
        ∃ r, OK r ∧ r.val c = some x ∧ LeOn (bl c) g r)) : Cond g where
  frame := hf
  count := hs
  h_le c x hx := by
    obtain ⟨-, h | ⟨r, hr, hv, hle⟩⟩ := h c x hx
    · exact h.1
    · exact (hr.h_le c x hv).trans hle.1.1
  settled c x hx δ hδ hle := by
    obtain ⟨hc, h | ⟨r, hr, hv, hl⟩⟩ := h c x hx
    · exact h.2 δ hδ hle
    · have hh := hle.trans (hr.h_le c x hv)
      exact (hr.settled c x hv δ ((tip_iff hl.1 hh).1 hδ) hle).mono hc hr.frame hl hh
        fun _ _ ↦ rfl
  good c hc := by
    obtain ⟨x, hx⟩ := Option.ne_none_iff_exists'.1 hc
    exact (h c x hx).1

open Classical in
/-- Restriction to a set of coordinates. -/
noncomputable def Raw.res (r : Raw Ω J) (Y : Set J) : Raw Ω J :=
  ⟨r.ht, r.fr, fun c ↦ if c ∈ Y then r.val c else none⟩

omit [Long Ω] in
theorem res_val_mem {r : Raw Ω J} {Y : Set J} {c : J} (hc : c ∈ Y) :
    (r.res Y).val c = r.val c := by simp [Raw.res, hc]

omit [Long Ω] in
theorem res_val_notMem {r : Raw Ω J} {Y : Set J} {c : J} (hc : c ∉ Y) :
    (r.res Y).val c = none := by simp [Raw.res, hc]

omit [Long Ω] in
theorem supp_res (r : Raw Ω J) (Y : Set J) : supp (r.res Y) ⊆ Y := by
  intro c hc
  by_contra h
  exact hc (res_val_notMem h)

omit [Long Ω] in
theorem supp_res' (r : Raw Ω J) (Y : Set J) : supp (r.res Y) ⊆ supp r := by
  intro c hc h
  by_cases hY : c ∈ Y
  · exact hc ((res_val_mem hY).trans h)
  · exact hc (res_val_notMem hY)

theorem le_res (r : Raw Ω J) (Y : Set J) : r ≤ r.res Y := by
  refine le_def.2 ⟨.refl (J := J) r, fun c ↦ ?_⟩
  by_cases hc : c ∈ Y
  · rw [res_val_mem hc]; exact .refl _
  · rw [res_val_notMem hc]; exact .none _

theorem Cond.res {r : Raw Ω (Crd Ω)} (hr : Cond r) {Y : Set (Crd Ω)} (hY : Closed Y) :
    Cond (r.res Y) := by
  refine cond_of_local hr.frame (hr.count.mono (supp_res' r Y)) fun c x hx ↦ ?_
  have hc : c ∈ Y := supp_res r Y (mem_supp hx)
  rw [res_val_mem hc] at hx
  refine ⟨hr.good c (mem_supp hx), Or.inr ⟨r, hr.toOK, hx, .refl _,
    fun e he ↦ ?_⟩⟩
  rw [res_val_mem (hY c hc he)]
  exact .refl _

open Classical in
/-- Replace the frame and the coordinates in `Y` by those of `q`. -/
noncomputable def glue (Y : Set (Crd Ω)) (q r : Raw Ω (Crd Ω)) : Raw Ω (Crd Ω) :=
  ⟨q.ht, q.fr, fun c ↦ if c ∈ Y then q.val c else r.val c⟩

omit [Long Ω] in
theorem glue_mem {Y : Set (Crd Ω)} {q r : Raw Ω (Crd Ω)} {c : Crd Ω} (hc : c ∈ Y) :
    (glue Y q r).val c = q.val c := by simp [glue, hc]

omit [Long Ω] in
theorem glue_notMem {Y : Set (Crd Ω)} {q r : Raw Ω (Crd Ω)} {c : Crd Ω} (hc : c ∉ Y) :
    (glue Y q r).val c = r.val c := by simp [glue, hc]

theorem glue_le_right {Y : Set (Crd Ω)} {q r : Raw Ω (Crd Ω)} (h : q ≤ r.res Y) :
    glue Y q r ≤ r := by
  refine le_def.2 ⟨(le_def.1 h).1, fun c ↦ ?_⟩
  by_cases hc : c ∈ Y
  · rw [glue_mem hc, ← res_val_mem (r := r) hc]
    exact (le_def.1 h).2 c
  · rw [glue_notMem hc]; exact .refl _

theorem glue_le_left {Y : Set (Crd Ω)} {q r : Raw Ω (Crd Ω)} (h : supp q ⊆ Y) :
    glue Y q r ≤ q := by
  refine le_def.2 ⟨.refl (J := Crd Ω) q, fun c ↦ ?_⟩
  by_cases hc : c ∈ Y
  · rw [glue_mem hc]; exact .refl _
  · have : q.val c = none := by by_contra hq; exact hc (h hq)
    rw [this]; exact .none _

omit [Long Ω] in
theorem supp_glue (Y : Set (Crd Ω)) (q r : Raw Ω (Crd Ω)) :
    supp (glue Y q r) ⊆ supp q ∪ supp r := by
  intro c hc
  by_cases hY : c ∈ Y
  · exact Or.inl fun h ↦ hc ((glue_mem hY).trans h)
  · exact Or.inr fun h ↦ hc ((glue_notMem hY).trans h)

/-- A condition can be glued to an extension of its restriction to a closed set. -/
theorem Cond.glue {Y : Set (Crd Ω)} (hY : Closed Y) {q r : Raw Ω (Crd Ω)} (hq : Cond q)
    (hr : Cond r) (h : q ≤ r.res Y) : Cond (glue Y q r) := by
  refine cond_of_local hq.frame ((hq.count.union hr.count).mono (supp_glue Y q r))
    fun c x hx ↦ ?_
  by_cases hc : c ∈ Y
  · rw [glue_mem hc] at hx
    refine ⟨hq.good c (mem_supp hx), Or.inr ⟨q, hq.toOK, hx, .refl _,
      fun e he ↦ ?_⟩⟩
    rw [glue_mem (hY c hc he)]; exact .refl _
  · rw [glue_notMem hc] at hx
    exact ⟨hr.good c (mem_supp hx), Or.inr ⟨r, hr.toOK, hx,
      leOn_of_le (glue_le_right h) _⟩⟩

open Classical in
/-- Change the value of one coordinate. -/
noncomputable def Raw.set (r : Raw Ω (Crd Ω)) (c : Crd Ω) (x : Fn Ω) : Raw Ω (Crd Ω) :=
  ⟨r.ht, r.fr, fun d ↦ if d = c then some x else r.val d⟩

omit [Long Ω] in
theorem set_self (r : Raw Ω (Crd Ω)) (c : Crd Ω) (x : Fn Ω) : (r.set c x).val c = some x := by
  simp [Raw.set]

omit [Long Ω] in
theorem set_ne (r : Raw Ω (Crd Ω)) {c d : Crd Ω} (x : Fn Ω) (h : d ≠ c) :
    (r.set c x).val d = r.val d := by simp [Raw.set, h]

theorem set_le {r : Raw Ω (Crd Ω)} {c : Crd Ω} {x : Fn Ω} (h : ValLe (some x) (r.val c)) :
    r.set c x ≤ r := by
  refine le_def.2 ⟨.refl (J := Crd Ω) r, fun d ↦ ?_⟩
  by_cases hd : d = c
  · subst hd; rw [set_self]; exact h
  · rw [set_ne _ _ hd]; exact .refl _

/-- Extend one coordinate, provided that the tips are settled for its new value. -/
theorem Cond.set {r : Raw Ω (Crd Ω)} (hr : Cond r) {c : Crd Ω} (hc : Good c) {x : Fn Ω}
    (h : ValLe (some x) (r.val c)) (hh : x.h ≤ r.ht)
    (hs : ∀ δ, Tip r δ → δ ≤ x.h → Settled c x r δ) : Cond (r.set c x) := by
  refine cond_of_local hr.frame ((hr.count.insert c).mono fun d hd ↦ ?_) fun d y hy ↦ ?_
  · by_cases hdc : d = c
    · exact Or.inl hdc
    · exact Or.inr fun h ↦ hd ((set_ne _ _ hdc).trans h)
  · by_cases hdc : d = c
    · subst hdc
      rw [set_self] at hy
      cases hy
      refine ⟨hc, Or.inl ⟨hh, fun δ hδ hle ↦ ?_⟩⟩
      exact (hs δ hδ hle).mono hc hr.frame (leOn_of_le (set_le h) _) (hle.trans hh)
        fun _ _ ↦ rfl
    · rw [set_ne _ _ hdc] at hy
      exact ⟨hr.good d (mem_supp hy), Or.inr ⟨r, hr.toOK, hy,
        leOn_of_le (set_le h) _⟩⟩

/-- Increase the height of the frame without new tips. -/
theorem Cond.lift {r : Raw Ω (Crd Ω)} (hr : Cond r) {γ : Ω} (hγ : r.ht ≤ γ) :
    Cond ⟨γ, r.fr, r.val⟩ ∧ (⟨γ, r.fr, r.val⟩ : Raw Ω (Crd Ω)) ≤ r := by
  have hle : (⟨γ, r.fr, r.val⟩ : Raw Ω (Crd Ω)) ≤ r :=
    le_def.2 ⟨⟨hγ, fun _ _ ↦ rfl⟩, fun _ ↦ .refl _⟩
  refine ⟨cond_of_local { hr.frame with le := fun δ i w h ↦ (hr.frame.le δ i w h).trans hγ }
    hr.count fun c x hx ↦ ⟨hr.good c (mem_supp (r := r) hx),
      Or.inr ⟨r, hr.toOK, hx, leOn_of_le hle _⟩⟩, hle⟩

theorem exists_gt' (a : Ω) : ∃ b, a < b := by
  obtain ⟨b, hb⟩ := Long.bounded fun _ : ℕ ↦ a
  exact ⟨b, hb 0⟩

end Basic

end TopologyByExample.LadderCones
