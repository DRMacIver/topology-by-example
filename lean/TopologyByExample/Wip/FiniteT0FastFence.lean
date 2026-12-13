/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastRigidSemi
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making finite orders rigid with a path

Place a zigzag path below the order. Each path point is labelled by its
least original upper bound. Every original point occurs as a label, and
each minimum occurs as a peak label. The
valleys are the minimal points, the peaks are exactly one level higher,
and the original points are above these two levels. An automorphism fixes
the path starting at the unique peak above just one valley, and hence fixes
all labels. Projection to the labels is a comparable retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Fence
open Decoration

variable {n : ℕ}

/-- A valley lies below its peak and the next peak, if present. -/
def edge (i j : Fin n) : Prop := i.val = j.val ∨ i.val + 1 = j.val

private theorem pathRigid (f g : Equiv.Perm (Fin n))
    (h : ∀ i j, edge (f i) (g j) ↔ edge i j) (i : Fin n) :
    g i = i ∧ f i = i := by
  have diag (j : Fin n) := (h j j).mpr (Or.inl rfl)
  have zero (j : Fin n) (hj : j.val = 0) : g j = j := by
    by_contra ne
    let k : Fin n := ⟨(g j).val - 1, by omega⟩
    obtain ⟨l, hl⟩ := f.surjective k
    have hit : edge l j := (h l j).mp (by rw [hl]; right; dsimp [k]; omega)
    unfold edge at hit
    have eq : l = j := by omega
    subst l
    have hfj : f j = g j := by
      obtain ⟨m, hm⟩ := f.surjective (g j)
      have hit' : edge m j := (h m j).mp (Or.inl (congrArg Fin.val hm))
      unfold edge at hit'
      have eq' : m = j := by omega
      exact eq' ▸ hm
    rw [hfj] at hl
    have eqk := congrArg Fin.val hl
    dsimp [k] at eqk
    omega
  suffices ∀ t : ℕ, ∀ j : Fin n, j.val = t → g j = j ∧ f j = j from this _ i rfl
  intro t
  induction t with
  | zero =>
    intro j hj
    have eq := zero j hj
    have d := diag j
    unfold edge at d
    exact ⟨eq, by omega⟩
  | succ t ih =>
    intro j hj
    let k : Fin n := ⟨t, by omega⟩
    have prev := ih k rfl
    have d := diag j
    have e := (h k j).mpr (Or.inr hj.symm)
    have kv : k.val = t := rfl
    have ne : j ≠ k := by omega
    have nf := f.injective.ne ne
    have ng := g.injective.ne ne
    unfold edge at d e
    constructor <;> omega

variable {X : Type} [PartialOrder X]

/-- A path visiting every point, with each minimum visited by a peak. -/
structure Walk (X : Type) [PartialOrder X] (n : ℕ) where
  /-- The label above each peak. -/
  peak : Fin n → X
  /-- A common lower bound for adjacent peak labels. -/
  valley : Fin n → X
  steps : ∀ i j, edge i j → valley i ≤ peak j
  covers : ∀ x, ∃ i j, peak i ≤ x ∧ (peak j = x ∨ valley j = x)

/-- The original order, with the two levels of the path underneath. -/
inductive Point (w : Walk X n)
  /-- An original point. -/
  | old (x : X)
  /-- A valley. -/
  | low (i : Fin n)
  /-- A peak. -/
  | high (i : Fin n)

variable {w : Walk X n}
open Point

/-- Each path point lies below exactly the old points above its label. -/
def rel : Point w → Point w → Prop
  | old x, old y => x ≤ y
  | low i, old y => w.valley i ≤ y
  | high i, old y => w.peak i ≤ y
  | low i, low j => i = j
  | high i, high j => i = j
  | low i, high j => edge i j
  | _, _ => False

instance : PartialOrder (Point w) where
  le := rel
  le_refl a := by cases a <;> simp [rel]
  le_antisymm a b := by
    cases a <;> cases b <;> simp only [rel, false_implies, implies_true, old.injEq,
      high.injEq, low.injEq] <;> first | exact le_antisymm | exact fun h _ ↦ h
  le_trans a b c := by
    cases a <;> cases b <;> cases c <;> simp only [rel, false_implies, implies_true] <;>
      first | exact le_trans | (intros; subst_vars; first | assumption | rfl) |
        (intro h k; exact le_trans (w.steps _ _ h) k)

private def tag : Point w → X
  | old x => x
  | high i => w.peak i
  | low i => w.valley i

private theorem le_old (a : Point w) (x : X) : a ≤ old x ↔ tag a ≤ x := by cases a <;> rfl

private theorem tag_mono : Monotone (tag (w := w)) := by
  intro a b h
  change rel a b at h
  cases a <;> cases b <;> simp only [rel] at h <;> simp only [tag] <;>
    first | exact h | (subst_vars; exact le_rfl) | exact w.steps _ _ h

private theorem low_min (i : Fin n) : IsMin (low i : Point w) := by
  intro a h
  change rel a _ at h
  cases a <;> simp only [rel] at h
  subst_vars
  exact le_rfl

theorem edge_lt (i : Fin n) : (low i : Point w) < high i :=
  lt_of_le_not_ge (show edge i i from Or.inl rfl) (fun h ↦ False.elim h)

theorem peak_lt (i : Fin n) : (high i : Point w) < old (w.peak i) :=
  lt_of_le_not_ge (show w.peak i ≤ w.peak i from le_rfl) (fun h ↦ False.elim h)

variable {e : Equiv.Perm (Point w)}

private theorem strict (h : PreservesOrder e) (x y : Point w) : e x < e y ↔ x < y := by
  rw [lt_iff_le_not_ge, lt_iff_le_not_ge, h, h]

private theorem belowPeak (w : Walk X n) (x : X) : ∃ j, (high j : Point w) < old x := by
  obtain ⟨i, _, le, _⟩ := w.covers x
  exact ⟨i, (peak_lt i).trans_le (show (old (w.peak i) : Point w) ≤ old x from le)⟩

private theorem abovePeak (w : Walk X n) (x : X) (hx : IsMax x) : ∃ i, w.peak i = x := by
  obtain ⟨_, i, _, h | h⟩ := w.covers x
  · exact ⟨i, h⟩
  · subst x
    exact ⟨i, (hx.eq_of_le (w.steps i i (Or.inl rfl))).symm⟩

private theorem mapsLow (h : PreservesOrder e) (i : Fin n) : ∃ j, e (low i) = low j := by
  have m : IsMin (e (low i)) := isMax_apply_iff_of_preservesOrder
    (P := (Point w)ᵒᵈ) (σ := e) (fun a b ↦ h b a) _ |>.mpr (low_min _)
  cases he : e (low i) with
  | low j => exact ⟨j,rfl⟩
  | high j =>
    rw [he] at m
    exact ((edge_lt j).not_ge (m (edge_lt j).le)).elim
  | old x =>
    obtain ⟨j, lt⟩ := belowPeak w x
    rw [he] at m
    exact (lt.not_ge (m lt.le)).elim

private theorem mapsHigh (h : PreservesOrder e) (i : Fin n) : ∃ j, e (high i) = high j := by
  have a := (strict h _ _).mpr (edge_lt i)
  cases he : e (high i) with
  | high j => exact ⟨j,rfl⟩
  | low j =>
    rw [he] at a
    exact (a.not_ge (low_min j a.le)).elim
  | old x =>
    obtain ⟨j, lt⟩ := belowPeak w x
    have t := (strict h.symm _ _).mpr lt
    rw [← he, e.symm_apply_apply] at t
    have u := (strict h.symm _ _).mpr (edge_lt j)
    generalize e.symm (high j) = z at t u
    cases z with
    | old x => exact False.elim t.le
    | low k => exact (u.not_ge (low_min k u.le)).elim
    | high k => exact (t.ne (congrArg high (show k = i from t.le))).elim

private theorem induce (h : PreservesOrder e) (a : Fin n → Point w) (inj : Function.Injective a)
    (maps : ∀ {f : Equiv.Perm (Point w)}, PreservesOrder f → ∀ i, ∃ j, f (a i) = a j) :
    ∃ b : Equiv.Perm (Fin n), ∀ i, e (a i) = a (b i) := by
  choose f hf using maps h
  choose g hg using maps h.symm
  exact ⟨⟨f, g, fun i ↦ inj (by rw [← hg, ← hf, e.symm_apply_apply]),
    fun i ↦ inj (by rw [← hf, ← hg, e.apply_symm_apply])⟩, hf⟩

private theorem rigid : OrderRigid (Point w) := by
  intro e h
  obtain ⟨f,hf⟩ := induce h low (fun _ _ eq ↦ low.inj eq) mapsLow
  obtain ⟨g,hg⟩ := induce h high (fun _ _ eq ↦ high.inj eq) mapsHigh
  have path := pathRigid f g (fun i j ↦ by
    have t := h (low i) (high j)
    rw [hf,hg] at t
    exact t)
  have fixed (i : Fin n) : e (high i) = high i := (hg i).trans (congrArg high (path i).1)
  have lows (i : Fin n) : e (low i) = low i := (hf i).trans (congrArg low (path i).2)
  have grows {e : Equiv.Perm (Point w)} (h : PreservesOrder e)
      (fixed : ∀ i, e (high i) = high i) (lows : ∀ i, e (low i) = low i)
      (x : X) : (old x : Point w) ≤ e (old x) := by
    obtain ⟨i, lt⟩ := belowPeak w x
    have t := (strict h _ _).mpr lt
    rw [fixed] at t
    obtain ⟨z, hz, ez⟩ : ∃ z : Point w, tag z = x ∧ e z = z := by
      obtain ⟨_, j, _, hj | hj⟩ := w.covers x
      · exact ⟨high j, hj, fixed j⟩
      · exact ⟨low j, hj, lows j⟩
    have le := (h _ _).mpr ((le_old z x).mpr hz.le)
    rw [ez] at le
    generalize e (old x) = u at t le ⊢
    cases u with
    | low j => exact False.elim t.le
    | old y => exact (le_old _ _).mpr (hz.ge.trans ((le_old z y).mp le))
    | high j => exact (t.ne (congrArg high (show i = j from t.le))).elim
  intro a
  cases a with
  | low i => exact lows i
  | high i => exact fixed i
  | old x =>
    have inv (i : Fin n) : e.symm (high i) = high i :=
      e.symm_apply_eq.mpr (fixed i).symm
    have le := (h _ _).mpr (grows h.symm inv (fun i ↦ e.symm_apply_eq.mpr (lows i).symm) x)
    rw [e.apply_symm_apply] at le
    exact le_antisymm le (grows h fixed lows x)

open FastCap FiniteT0 Rigidify Set

private def collapse : ComparableRetraction (Point w) X where
  r := tag
  i := old
  mr := tag_mono
  mi := fun _ _ h ↦ h
  fix _ := rfl
  comparable := Or.inr fun _ ↦ (le_old _ _).mpr le_rfl

theorem old_max (x : X) : IsMax (old x : Point w) ↔ IsMax x := by
  constructor
  · exact fun h y hy ↦ h (b := old y) hy
  · rintro h (y | i | i) hy
    · exact h (b := y) hy
    · exact False.elim hy
    · exact False.elim hy

private theorem noBeat (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ y : Point w, IsMax y → ¬ IsDownBeatPoint y := by
  rintro (x | i | i) hx
  · obtain ⟨i, rfl⟩ := abovePeak w x ((old_max _).mp hx)
    rintro ⟨z,hz,big⟩
    have hl := big _ (peak_lt i)
    apply hn _ ((old_max _).mp hx)
    intro a ha
    by_contra h
    have hb := big (old a) (lt_of_le_not_ge ha h)
    cases z with
    | old y => exact hz.not_ge hl
    | high j => exact False.elim hb
    | low j => exact False.elim hb
  · exact ((edge_lt i).not_ge (hx (edge_lt i).le)).elim
  · exact ((peak_lt i).not_ge (hx (peak_lt i).le)).elim

instance : TopologicalSpace (Point w) := Topology.upperSet _
instance : Topology.IsUpperSet (Point w) := ⟨rfl⟩

/-- Separate the original points, valleys and peaks. -/
def corresponding (w : Walk X n) : Point w ≃ X ⊕ Fin n ⊕ Fin n where
  toFun
    | Point.old x => .inl x
    | low i => .inr (.inl i)
    | high i => .inr (.inr i)
  invFun
    | .inl x => old x
    | .inr (.inl i) => low i
    | .inr (.inr i) => high i
  left_inv := by rintro (_ | _ | _) <;> rfl
  right_inv := by rintro (_ | _ | _) <;> rfl

instance [Finite X] : Finite (Point w) := Finite.of_injective _ (corresponding w).injective

variable [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
theorem agrees (w : Walk X n) {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false) (hc : r 13 = true) :
    ∀ i, (coordinate i).holds (Decoration (Point w) {x | ¬ IsMax x}) ↔
      decoratedRow r true true true true i = true := by
  classical
  choose f hf using (fun x ↦ (w.covers x).imp fun _ h ↦ h.choose_spec.1)
  let leaf (x : X) : Point w := low (f x)
  have inj {a b : X} (ma : IsMin a) (mb : IsMin b) (h : leaf a = leaf b) : a = b :=
    (ma.eq_of_ge (hf a)).trans ((congrArg w.peak (low.inj h)).trans (mb.eq_of_ge (hf b)).symm)
  have below {a x : X} (ha : a ≤ x) : leaf a ≤ old x :=
    le_trans (edge_lt (f a)).le ((le_old _ _).mpr ((hf a).trans ha))
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hh))
  have nn' : ¬ NormalSpace (Point w) := by
    intro hh
    apply nn
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b ma mb ax bx
    exact inj ma mb (normalSpace_iff_unique_minimum_below.mp hh (old x) _ _
      (low_min _) (low_min _) (below ax) (below bx))
  have ne : ¬ ExtremallyDisconnected (Point w) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    exact old.inj (extremallyDisconnected_iff_unique_maximum_above.mp hh (old x) _ _
      ((old_max a).mpr ma) ((old_max b).mpr mb) xa xb)
  have nd : ¬ DimAtMostOneSpace (Point w) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (old x))
    exact ncard_le_ncard_of_injOn leaf (fun a ha ↦ ⟨low_min _, below ha.2⟩)
      (fun _ ha _ hb ↦ inj ha.1 hb.1)
  have mid := (collapse (w := w)).row h nn' ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  have : PreconnectedSpace X := (h 13).mpr hc
  let m : Marking (Point w) true [] :=
    ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl, fun _ ↦ iff_of_true rfl rfl,
      by simp, fun e he _ x ↦ Or.inl (rigid e he x)⟩
  let final := m.semi (noBeat (noIsolated nn))
  let S := {x : Point w | ¬ IsMax x}
  have rig : OrderRigid (Decoration (Point w) S) := fun e he x ↦
    (final.orbit e he (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr rfl))
  have : Nonempty X := by
    by_contra! hem
    exact nn inferInstance
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Point w) S) :=
    fun e he ↦ ⟨of (old (Classical.arbitrary X)), rig e he _⟩
  have result := decorated (S := S) (rig := true) (ab := true) (semi := true) (hf := true)
    mid rfl rfl (iff_of_true rig rfl) (iff_of_true final.commutes rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) (iff_of_true fp rfl)
  exact result


instance [DecidableLE X] : DecidableLE (Point w) := by
  rintro (a | i | i) (b | j | j) <;> change Decidable (rel _ _) <;>
    simp only [rel, edge] <;> infer_instance

/-- Enumerate the original points and both levels of the path. -/
def model (p : Model) (t : Walk p.carrier n) : Model where
  carrier := Point t
  width := p.width + (n + n)
  label := (corresponding t).toEmbedding.trans
    ((p.label.sumMap finSumFinEquiv.toEmbedding).trans finSumFinEquiv.toEmbedding)
  points := p.points.map old ++ ((List.finRange n).map low ++ (List.finRange n).map high)
  nodup := by
    refine List.nodup_append.mpr ⟨p.nodup.map (fun _ _ e ↦ old.inj e),
      List.nodup_append.mpr ⟨(List.nodup_finRange _).map (fun _ _ e ↦ low.inj e),
        (List.nodup_finRange _).map (fun _ _ e ↦ high.inj e), ?_⟩, ?_⟩
    · simp
    · simp only [List.mem_map, List.mem_append, List.mem_finRange, true_and, ne_eq,
        forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]
      rintro a _ b (⟨i, rfl⟩ | ⟨i, rfl⟩) <;> simp
  complete z := by cases z <;> simp [p.complete]
  maxDec
    | Point.old x => @decidable_of_iff _ _ (old_max x).symm (p.maxDec x)
    | low i => isFalse fun h ↦ (edge_lt i).not_ge (h (edge_lt i).le)
    | high i => isFalse fun h ↦ (peak_lt i).not_ge (h (peak_lt i).le)

/-- A list of base labels for the peaks, the intervening valleys and a right inverse. -/
structure Data (c : Code) (n : ℕ) where
  /-- Labels for the peaks. -/
  peaks : List ℕ
  /-- Labels for the valleys. -/
  valleys : List ℕ
  /-- For each original point, an index where the path visits it. -/
  visits : List ℕ

variable {c : Code}

/-- Decode a label, mapping out-of-range values back into the carrier. -/
def readPoint (hc : 0 < c.n) (s : List ℕ) (i : ℕ) : c.Space :=
  ⟨s[i]?.getD 0 % c.n, Nat.mod_lt _ hc⟩

/-- Validate a path by checking adjacent comparisons and a right inverse. -/
def Data.walk (d : Data c n) (hc : 0 < c.n) (hn : 0 < n)
    (steps : ∀ i : Fin n, readPoint hc d.valleys i ≤ readPoint hc d.peaks i ∧
      (i.val + 1 < n → readPoint hc d.valleys i ≤ readPoint hc d.peaks (i.val + 1)))
    (covers : ∀ x : Fin c.n, (readPoint hc d.peaks (d.visits[x.val]?.getD 0 % n)).val = x.val) :
    Walk c.Space n where
  peak i := readPoint hc d.peaks i
  valley i := readPoint hc d.valleys i
  steps i j h := by
    rcases h with h | h
    · rw [← h]; exact (steps i).1
    · rw [← h]; exact (steps i).2 (h.symm ▸ j.isLt)
  covers x := by
    let i : Fin n := ⟨_, Nat.mod_lt (d.visits[x.val]?.getD 0) hn⟩
    have eq : readPoint hc d.peaks i = x :=
      Code.equivFin.injective (Fin.ext (covers (Code.equivFin x)))
    exact ⟨i, i, eq.le, Or.inl eq⟩

/-- A path below the input followed by leaves above the nonmaximal points. -/
def certified {u v : ℕ} (h : c.RealisesWord32 u) (d : Data c n)
    (hc : 0 < c.n) (hn : 0 < n)
    (steps : ∀ i : Fin n, readPoint hc d.valleys i ≤ readPoint hc d.peaks i ∧
      (i.val + 1 < n → readPoint hc d.valleys i ≤ readPoint hc d.peaks (i.val + 1)))
    (covers : ∀ x : Fin c.n, (readPoint hc d.peaks (d.visits[x.val]?.getD 0 % n)).val = x.val)
    (ok : u.testBit 8 = false ∧ u.testBit 11 = false ∧ u.testBit 12 = false ∧
      u.testBit 13 = true ∧ (1024 ||| Rigidify.word u) = v) : Certified v := by
  let w := d.walk hc hn steps covers
  let p := model (.ofCode c) w
  refine ⟨p.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (p.maxDec x)), ?_⟩
  obtain ⟨a,b,e,f,rfl⟩ := ok
  unfold Model.Realises
  rw [← Rigidify.semi_eq]
  exact agrees w h a b e f

assert_standard_axioms certified


/-- Read an index in the enumeration of a nonempty model. -/
def index (p : Model) (hp : 0 < p.size) (s : List ℕ) (i : ℕ) : Fin p.size :=
  ⟨s[i]?.getD 0 % p.size, Nat.mod_lt _ hp⟩

/-- Check a path against an arbitrary model using indices in its enumeration. -/
def flexibleWalk (p : Model) (peaks valleys visits below : List ℕ)
    (hp : 0 < p.size) (hn : 0 < n)
    (adj : ∀ i : Fin n, p.point (index p hp valleys i) ≤ p.point (index p hp peaks i) ∧
      (i.val + 1 < n → p.point (index p hp valleys i) ≤ p.point (index p hp peaks (i.val + 1))))
    (all : ∀ j : Fin p.size,
      (index p hp peaks (visits[j.val]?.getD 0 % n) = j ∨
        index p hp valleys (visits[j.val]?.getD 0 % n) = j) ∧
      p.point (index p hp peaks (below[j.val]?.getD 0 % n)) ≤ p.point j) :
    Walk p.carrier n where
  peak i := p.point (index p hp peaks i)
  valley i := p.point (index p hp valleys i)
  steps i j h := by
    rcases h with h | h
    · rw [← h]; exact (adj i).1
    · rw [← h]; exact (adj i).2 (h.symm ▸ j.isLt)
  covers x := by
    obtain ⟨j, rfl⟩ := p.bijective_point.surjective x
    let i : Fin n := ⟨_, Nat.mod_lt (visits[j.val]?.getD 0) hn⟩
    let k : Fin n := ⟨_, Nat.mod_lt (below[j.val]?.getD 0) hn⟩
    exact ⟨k, i, (all j).2, (all j).1.imp (congrArg p.point) (congrArg p.point)⟩

/-- Check a path against an arbitrary model using indices in its enumeration. -/
def modelWalk (p : Model) (peaks valleys visits : List ℕ) (hp : 0 < p.size) (hn : 0 < n)
    (adj : ∀ i : Fin n, p.point (index p hp valleys i) ≤ p.point (index p hp peaks i) ∧
      (i.val + 1 < n → p.point (index p hp valleys i) ≤ p.point (index p hp peaks (i.val + 1))))
    (all : ∀ j : Fin p.size, index p hp peaks (visits[j.val]?.getD 0 % n) = j) :
    Walk p.carrier n :=
  flexibleWalk p peaks valleys visits visits hp hn adj
    (fun j ↦ ⟨Or.inl (all j), (congrArg p.point (all j)).le⟩)

end TopologyByExample.FinitePoset.Fence
