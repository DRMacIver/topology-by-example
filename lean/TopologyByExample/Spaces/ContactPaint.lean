/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactAvoidance
import Mathlib.Order.Ideal

/-!
# Colouring the contact graph

We meet countably many requirements by extending finite colourings. Colour 1 is
neutral. Two vertices without contact can be assigned opposite colours 0 and 2.
On the leaves, we insert every finite pattern of legal colour sets.

We have two choices. In the marked version, only the group identity receives
colour 3 among the points. Alternatively, we ask that every finite window be
replicated at two central translates whose product changes the identity colour.

This file was written by Codex (OpenAI GPT-6.3 Astra and GPT-6) under the direction of
Evgenii Pavlov.
-/

open Set Order

namespace TopologyByExample.Spaces.ContactGraph

open V
open Incidence (Model)

variable {M : Model} {A : Type}

private def Ordinary (x : V M A) : Prop := ∀ a, x ≠ apex a

private theorem diag (x : V M A) : Touch x x := by cases x <;> simp [Touch]

/-- A finite partial assignment, extended by the neutral colour outside its domain. -/
private structure Stage (M : Model) (A : Type) (mark : Bool) where
  D : Set (V M A)
  fin : D.Finite
  ordinary : ∀ x ∈ D, Ordinary x
  root : pt 1 ∈ D
  c : V M A → Set (Fin 4)
  valid : Valid c
  anchor : c (pt 1) = {3}
  marker : mark = true → ∀ g, 3 ∈ c (pt g) ↔ g = 1
  off : ∀ x ∉ D, c x = {1}

variable {mark : Bool}

local instance : Preorder (Stage M A mark) where
  le p q := p.D ⊆ q.D ∧ ∀ x ∈ p.D, q.c x = p.c x
  le_refl _ := ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun x hx ↦ (k.2 x (h.1 hx)).trans (h.2 x hx)⟩

private noncomputable def initial (M : Model) (A : Type) (mark : Bool) : Stage M A mark := by
  classical
  let c (x : V M A) : Set (Fin 4) := if x = pt 1 then {3} else {1}
  refine ⟨{pt 1}, finite_singleton _, ?_, mem_singleton _, c, ?_, ?_, ?_, ?_⟩
  · rintro _ rfl a
    simp
  · constructor
    · intro x
      unfold c
      split <;> simp [Legal]
    · intro x y _ h
      unfold c at h
      split at h <;> simp at h
    · simp [c]
  · simp [c]
  · intro _ g
    by_cases h : g = 1 <;> simp [c, h]
  · intro x h
    simp [c, show x ≠ pt 1 from h]

private theorem extend (p : Stage M A mark) (E : Set (V M A)) (he : E.Finite)
    (far : ∀ x ∈ E, ∀ y ∈ p.D, ¬ Touch x y) (d : V M A → Set (Fin 4))
    (legal : ∀ x ∈ E, Legal (d x))
    (marker : mark = true → ∀ g, pt g ∈ E → 3 ∉ d (pt g))
    (compat : ∀ x ∈ E, ∀ y ∈ E, Touch x y → 0 ∈ d x → 2 ∉ d y) :
    ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ E, x ∈ q.D ∧ q.c x = d x := by
  classical
  let c (x : V M A) := if x ∈ E then d x else p.c x
  have outside (x) (hx : x ∈ p.D) : x ∉ E := fun h ↦ far x h x hx (diag x)
  have ordinary (x) (hx : x ∈ E) : Ordinary x := by
    rintro a rfl
    exact far _ hx _ p.root trivial
  have hv : Valid c := by
    constructor
    · intro x
      unfold c
      split
      · exact legal _ ‹_›
      · exact p.valid.legal _
    · intro x y hxy
      unfold c
      split <;> rename_i hx <;> split <;> rename_i hy
      · exact compat x hx y hy hxy
      · rw [p.off y (fun h ↦ far x hx y h hxy)]
        simp
      · rw [p.off x (fun h ↦ far y hy x h (symm hxy))]
        simp
      · exact p.valid.compatible x y hxy
    · intro a
      have h : apex a ∉ E := fun ha ↦ ordinary _ ha a rfl
      simp [c, h, p.valid.apex]
  have hm (hmark : mark = true) (g) : 3 ∈ c (pt g) ↔ g = 1 := by
    by_cases h : pt g ∈ E
    · have hn : g ≠ 1 := fun heq ↦ outside _ p.root (heq ▸ h)
      simp [c, h, hn, marker hmark g h]
    · simpa only [c, h, ↓reduceIte] using p.marker hmark g
  let q : Stage M A mark := ⟨p.D ∪ E, p.fin.union he, fun x h ↦ h.elim (p.ordinary x) (ordinary x),
    Or.inl p.root, c, hv, by simp [c, outside _ p.root, p.anchor], hm, fun x h ↦ by
      have : x ∉ p.D ∧ x ∉ E := not_or.mp h
      simp [c, this.2, p.off _ this.1]⟩
  exact ⟨q, ⟨subset_union_left, fun x h ↦ by simp [q, c, outside _ h]⟩,
    fun x h ↦ ⟨Or.inr h, by simp [q, c, h]⟩⟩

private def PairGoal (u v : V M A) (p : Stage M A mark) : Prop :=
  ∃ g : M.G, shift g u ∈ p.D ∧ shift g v ∈ p.D ∧ p.c (shift g u) = {0} ∧
    (u ≠ v → Disjoint (p.c (shift g u)) (p.c (shift g v))) ∧
    (¬ Touch u v → p.c (shift g v) = {2})

private theorem pair_extend (p : Stage M A mark) (u v : V M A) (hu : Ordinary u) (hv : Ordinary v) :
    ∃ q, PairGoal u v q ∧ p ≤ q := by
  classical
  let D : Set (V M A) := {u, v}
  have hd : D.Finite := (finite_singleton v).insert _
  have ha (a : A) : apex a ∉ D := by simp [D, Ne.symm (hu a), Ne.symm (hv a)]
  obtain ⟨g, hg⟩ := avoid D p.D hd p.fin ha (fun a h ↦ p.ordinary _ h a rfl)
  let x := shift g u
  let y := shift g v
  have hf : ∀ z ∈ ({x, y} : Set (V M A)), ∀ t ∈ p.D, ¬ Touch z t := by
    rintro _ (rfl | rfl)
    · exact hg u (Or.inl rfl)
    · exact hg v (Or.inr rfl)
  let d (z : V M A) : Set (Fin 4) := if z = x then {0} else if Touch u v then {1} else {2}
  have hl (z) (_ : z ∈ ({x, y} : Set (V M A))) : Legal (d z) := by
    unfold d
    split_ifs <;> simp [Legal]
  have hm (a) (_ : pt a ∈ ({x, y} : Set (V M A))) : 3 ∉ d (pt a) := by
    unfold d
    split_ifs <;> simp
  have hc : ∀ a ∈ ({x, y} : Set (V M A)), ∀ b ∈ ({x, y} : Set (V M A)),
      Touch a b → 0 ∈ d a → 2 ∉ d b := by
    rintro a ha b hb hab h0 h2
    have hx : a = x := by
      by_contra h
      by_cases ht : Touch u v <;> simp [d, h, ht] at h0
    have hy : b = y := hb.resolve_left (fun h ↦ by simp [d, h] at h2)
    rw [hx, hy] at hab
    have ht := (touch_shift g u v).mp hab
    by_cases h : b = x <;> simp [d, h, ht] at h2
  obtain ⟨q, hq, h⟩ := extend p {x, y} ((finite_singleton _).insert _) hf d hl (fun _ ↦ hm) hc
  obtain ⟨h₁, hx⟩ := h x (Or.inl rfl)
  obtain ⟨h₂, hy⟩ := h y (Or.inr rfl)
  have hs (hne : u ≠ v) : y ≠ x := by
    intro he
    have := congrArg (shift g⁻¹) he
    simp only [x, y, ← shift_mul, inv_mul_cancel, shift_one] at this
    exact hne this.symm
  refine ⟨q, ⟨g, h₁, h₂, ?_, ?_, ?_⟩, hq⟩
  · exact hx.trans (by simp [d])
  · intro hn
    change Disjoint (q.c x) (q.c y)
    by_cases ht : Touch u v <;> simp [hx, hy, d, hs hn, ht]
  · intro ht
    exact hy.trans (by simp [d, hs (fun h ↦ ht (h ▸ diag u)), ht])

private def coord : V M A → M.G
  | pt x | block x | leaf x => x
  | apex _ => 1

private abbrev Pattern (M : Model) := Σ T : Finset M.G, ↥T → {s // Legal s}

private def LeafGoal (w : Pattern M) (p : Stage M A mark) : Prop :=
  ∃ b : M.G, ∀ t : w.1, leaf (t.val * b) ∈ p.D ∧ p.c (leaf (t.val * b)) = (w.2 t).val

private theorem leaf_extend (p : Stage M A mark) (w : Pattern M) :
    ∃ q, LeafGoal w q ∧ p ≤ q := by
  classical
  let bad := ⋃ t : w.1, (fun y ↦ t.val⁻¹ * coord y) '' p.D
  have hbad : bad.Finite := finite_iUnion fun _ ↦ p.fin.image _
  obtain ⟨b, hb⟩ := hbad.exists_notMem
  let f : ↥w.1 → V M A := fun t ↦ leaf (t.val * b)
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (mul_right_cancel (leaf.inj h))
  have hfar : ∀ x ∈ range f, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨t, rfl⟩ y hy ht
    have he : t.val * b = coord y := by
      cases y with
      | apex a => exact (p.ordinary _ hy a rfl).elim
      | leaf x => exact ht
      | block i => exact ht.elim
      | pt x => exact Eq.symm ht
    exact hb (mem_iUnion.mpr ⟨t, y, hy, by simp [← he]⟩)
  let d := Function.extend f (fun t ↦ (w.2 t).val) (fun _ ↦ {1})
  have hd (t) : d (f t) = (w.2 t).val := hi.extend_apply _ _ _
  have hl : ∀ x ∈ range f, Legal (d x) := by
    rintro _ ⟨t, rfl⟩
    rw [hd]
    exact (w.2 t).property
  have hm : ∀ g, pt g ∈ range f → 3 ∉ d (pt g) := by
    rintro g ⟨t, h⟩
    cases h
  have hc : ∀ x ∈ range f, ∀ y ∈ range f, Touch x y → 0 ∈ d x → 2 ∉ d y := by
    rintro _ ⟨t, rfl⟩ _ ⟨u, rfl⟩ h h0 h2
    have he : f t = f u := congrArg leaf (show t.val * b = u.val * b from h)
    exact (hl _ (mem_range_self t)).2 ⟨h0, he.symm ▸ h2⟩
  obtain ⟨q, hq, h⟩ := extend p _ (finite_range f) hfar d hl (fun _ ↦ hm) hc
  exact ⟨q, ⟨b, fun t ↦ ⟨(h _ (mem_range_self t)).1,
    (h _ (mem_range_self t)).2.trans (hd t)⟩⟩, hq⟩

/-- Copy an older colouring on the whole current domain, including the neutral
colours at vertices outside the older domain. -/
private theorem copy [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (p : Stage M A mark) (F : Finset M.G) (d : V M A → Set (Fin 4)) (hd : Valid d) :
    ∃ a : M.G, (∀ g, a * g = g * a) ∧ a ∉ F ∧ shift a (pt 1) ∉ p.D ∧
      ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ p.D, shift a x ∈ q.D ∧ q.c (shift a x) = d x := by
  have no (u : A) : apex u ∉ p.D := fun h ↦ p.ordinary _ h u rfl
  obtain ⟨a, ha, hf, far⟩ := avoid_center p.D p.D p.fin p.fin no no F F.finite_toSet
  have inv (x : V M A) : shift a⁻¹ (shift a x) = x := by
    rw [← shift_mul, inv_mul_cancel, shift_one]
  let e (x : V M A) := d (shift a⁻¹ x)
  have he (x : V M A) : e (shift a x) = d x := by simp only [e, inv]
  have away : ∀ x ∈ shift a '' p.D, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨x, hx, rfl⟩
    exact far x hx
  obtain ⟨q, hq, h⟩ := extend p _ (p.fin.image (shift a)) away e
    (fun x _ ↦ hd.legal _) (fun h ↦ by simp [hm] at h)
    (fun x _ y _ h ↦ hd.compatible _ _ ((touch_shift a⁻¹ x y).mpr h))
  refine ⟨a, fun g ↦ ((Subgroup.mem_center_iff.mp ha) g).symm, hf,
    fun h ↦ far _ p.root _ h (diag _), q, hq, fun x hx ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := h _ (mem_image_of_mem _ hx)
  exact ⟨h₁, h₂.trans (he x)⟩

private def CopyGoal (T : Finset (V M A)) (F : Finset M.G) (p : Stage M A mark) : Prop :=
  ∃ a b : M.G, (∀ g, a * g = g * a) ∧ (∀ g, b * g = g * b) ∧ a ∉ F ∧ b ∉ F ∧
    (∀ x ∈ T, Ordinary x →
      x ∈ p.D ∧ shift a x ∈ p.D ∧ shift b x ∈ p.D ∧
      p.c (shift a x) = p.c x ∧ p.c (shift b x) = p.c x) ∧
    shift (a * b) (pt 1) ∈ p.D ∧ p.c (shift (a * b) (pt 1)) = {1}

private theorem copy_extend [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (s : Stage M A mark) (T : Finset (V M A)) (F : Finset M.G) :
    ∃ r, CopyGoal T F r ∧ s ≤ r := by
  let p : Stage M A mark := { s with
    D := s.D ∪ {x | x ∈ T ∧ Ordinary x}
    fin := s.fin.union (T.finite_toSet.subset fun _ h ↦ h.1)
    ordinary := fun x h ↦ h.elim (s.ordinary x) (fun h ↦ h.2)
    root := Or.inl s.root
    off := fun y hy ↦ s.off y (fun h ↦ hy (Or.inl h)) }
  have hsp : s ≤ p := ⟨subset_union_left, fun _ _ ↦ rfl⟩
  obtain ⟨a, ha, haf, hfar, q, hpq, hq⟩ := copy hm p F p.c p.valid
  obtain ⟨b, hb, hbf, _, r, hqr, hr⟩ := copy hm q F p.c p.valid
  have hpr := le_trans hpq hqr
  refine ⟨r, ⟨a, b, ha, hb, haf, hbf, ?_, ?_⟩, le_trans hsp hpr⟩
  · intro x hx ho
    have hx' : x ∈ p.D := Or.inr ⟨hx, ho⟩
    obtain ⟨h₁, e₁⟩ := hq x hx'
    obtain ⟨h₂, e₂⟩ := hr x (hpq.1 hx')
    exact ⟨hpr.1 hx', hqr.1 h₁, h₂, (hqr.2 _ h₁).trans (e₁.trans (hpr.2 _ hx').symm),
      e₂.trans (hpr.2 _ hx').symm⟩
  · rw [ha b, shift_mul]
    obtain ⟨h, e⟩ := hr _ (hq _ p.root).1
    exact ⟨h, e.trans (p.off _ hfar)⟩

/-- A countable group and at most one apex give a countable space. -/
public theorem vertices_countable [Subsingleton A] : Countable (V M A) := by
  let f : M.G ⊕ M.G ⊕ M.G ⊕ A → V M A :=
    Sum.elim pt (Sum.elim block (Sum.elim leaf apex))
  apply Function.Surjective.countable (f := f)
  rintro (x | x | x | a)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr (.inl x), rfl⟩
  · exact ⟨.inr (.inr (.inl x)), rfl⟩
  · exact ⟨.inr (.inr (.inr a)), rfl⟩

private abbrev Request (M : Model) (A : Type) :=
  V M A ⊕ ({x : V M A // Ordinary x} × {x : V M A // Ordinary x}) ⊕
    Pattern M ⊕ Finset (V M A) × Finset M.G

private def requests (hi : mark = false → Infinite (Subgroup.center M.G)) :
    Request M A → Cofinal (Stage M A mark)
  | .inl x => ⟨{p | Ordinary x → x ∈ p.D}, by
      intro p
      by_cases h : Ordinary x
      · let q : Stage M A mark := { p with
          D := insert x p.D
          fin := p.fin.insert x
          ordinary := by
            rintro y (rfl | hy)
            · exact h
            · exact p.ordinary y hy
          root := Or.inr p.root
          off := fun y hy ↦ p.off y (fun h ↦ hy (Or.inr h)) }
        exact ⟨q, fun _ ↦ Or.inl rfl, subset_insert _ _, fun _ _ ↦ rfl⟩
      · exact ⟨p, fun ho ↦ (h ho).elim, le_rfl⟩⟩
  | .inr (.inl (x, y)) => ⟨{p | PairGoal x.val y.val p},
      fun p ↦ pair_extend p _ _ x.property y.property⟩
  | .inr (.inr (.inl w)) => ⟨{p | LeafGoal w p}, fun p ↦ leaf_extend p w⟩
  | .inr (.inr (.inr (T, F))) => ⟨{p | mark = false → CopyGoal T F p}, by
      intro p
      by_cases h : mark = false
      · let := hi h
        obtain ⟨q, hq, hp⟩ := copy_extend h p T F
        exact ⟨q, fun _ ↦ hq, hp⟩
      · exact ⟨p, fun he ↦ (h he).elim, le_rfl⟩⟩

private theorem make (M : Model) (A : Type) [Subsingleton A] (mark : Bool)
    (hi : mark = false → Infinite (Subgroup.center M.G)) :
    ∃ P : Paint M A, (mark = true → P.Marked) ∧ (mark = false → P.Recurrent) := by
  classical
  have : Countable (V M A) := vertices_countable
  let : Encodable (Request M A) := Encodable.nonempty_encodable.mpr inferInstance |>.some
  let I := idealOfCofinals (initial M A mark) (requests hi)
  have meet (r : Request M A) : ∃ p : Stage M A mark, p ∈ requests hi r ∧ p ∈ I :=
    cofinal_meets_idealOfCofinals _ _ _
  choose stage goal mem using meet
  let c (x : V M A) := (stage (.inl x)).c x
  have agree (x : V M A) (p : Stage M A mark) (hp : p ∈ I) (hx : x ∈ p.D) : c x = p.c x := by
    obtain ⟨q, _, h, k⟩ := I.directed _ (mem (.inl x)) _ hp
    have hh : Ordinary x → x ∈ (stage (.inl x)).D := goal (.inl x)
    exact (h.2 x (hh (p.ordinary x hx))).symm.trans (k.2 x hx)
  have hv : Valid c := by
    constructor
    · intro x
      exact (stage (.inl x)).valid.legal x
    · intro x y hxy
      obtain ⟨q, hq, h, k⟩ := I.directed _ (mem (.inl x)) _ (mem (.inl y))
      have aux (z : V M A) (hz : stage (.inl z) ≤ q) : c z = q.c z := by
        by_cases ho : Ordinary z
        · exact agree z q hq (hz.1 ((show Ordinary z → z ∈ (stage (.inl z)).D from
            goal (.inl z)) ho))
        · unfold Ordinary at ho
          push Not at ho
          obtain ⟨a, rfl⟩ := ho
          exact ((stage (.inl (apex a))).valid.apex a).trans (q.valid.apex a).symm
      rw [aux x h, aux y k]
      exact q.valid.compatible _ _ hxy
    · intro a
      exact (stage (.inl (apex a))).valid.apex a
  have pair (x y : V M A) (hx : Ordinary x) (hy : Ordinary y) :
      ∃ g : M.G, c (shift g x) = {0} ∧
        (x ≠ y → Disjoint (c (shift g x)) (c (shift g y))) ∧
        (¬ Touch x y → c (shift g y) = {2}) := by
    let r : Request M A := .inr (.inl (⟨x, hx⟩, ⟨y, hy⟩))
    obtain ⟨g, h, k, hp⟩ := (show PairGoal x y (stage r) from goal r)
    refine ⟨g, ?_⟩
    rw [agree _ _ (mem r) h, agree _ _ (mem r) k]
    exact hp
  have sep (x y : V M A) (hne : x ≠ y) :
      ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y)) := by
    by_cases hx : Ordinary x
    · by_cases hy : Ordinary y
      · obtain ⟨g, _, h, _⟩ := pair _ _ hx hy
        exact ⟨g, h hne⟩
      · unfold Ordinary at hy
        push Not at hy
        obtain ⟨a, rfl⟩ := hy
        obtain ⟨g, h, _⟩ := pair _ _ hx hx
        exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
    · unfold Ordinary at hx
      push Not at hx
      obtain ⟨a, rfl⟩ := hx
      have hy : Ordinary y := fun b he ↦ hne (by rw [he, Subsingleton.elim a b])
      obtain ⟨g, h, _⟩ := pair _ _ hy hy
      exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
  refine ⟨⟨c, hv, sep, ?_, ?_⟩, ?_, ?_⟩
  · intro x y hn
    have hx : Ordinary x := by rintro a rfl; exact hn trivial
    have hy : Ordinary y := by rintro a rfl; exact hn (symm trivial)
    obtain ⟨g, h, _, k⟩ := pair _ _ hx hy
    exact ⟨g, h, k hn⟩
  · intro T ht d hd
    let w : Pattern M := ⟨ht.toFinset, fun t ↦ ⟨d t, hd t (ht.mem_toFinset.mp t.property)⟩⟩
    let r : Request M A := .inr (.inr (.inl w))
    obtain ⟨b, hb⟩ := (show LeafGoal w (stage r) from goal r)
    refine ⟨b, fun t h ↦ ?_⟩
    obtain ⟨hm, he⟩ := hb ⟨t, ht.mem_toFinset.mpr h⟩
    exact (agree _ _ (mem r) hm).trans he
  · intro h
    exact ⟨fun g ↦ (stage (.inl (pt g))).marker h g, (stage (.inl (pt 1))).anchor⟩
  · intro h
    refine ⟨(stage (.inl (pt 1))).anchor, ?_⟩
    intro T ht F hf
    let r : Request M A := .inr (.inr (.inr (ht.toFinset, hf.toFinset)))
    obtain ⟨a, b, ha, hb, haf, hbf, hT, hd, hc⟩ :=
      (show mark = false → CopyGoal ht.toFinset hf.toFinset (stage r) from goal r) h
    refine ⟨a, b, ha, hb, fun h ↦ haf (hf.mem_toFinset.mpr h),
      fun h ↦ hbf (hf.mem_toFinset.mpr h), ?_, (agree _ _ (mem r) hd).trans hc⟩
    intro x hx
    change c (shift a x) = c x ∧ c (shift b x) = c x
    by_cases ho : Ordinary x
    · obtain ⟨h₀, h₁, h₂, h₃⟩ := hT x (ht.mem_toFinset.mpr hx) ho
      rw [agree _ _ (mem r) h₁, agree _ _ (mem r) h₂, agree _ _ (mem r) h₀]
      exact h₃
    · unfold Ordinary at ho
      push Not at ho
      obtain ⟨u, rfl⟩ := ho
      exact ⟨rfl, rfl⟩

/-- A colouring with a unique marker among point vertices. -/
public theorem paint_exists (M : Model) (A : Type) [Subsingleton A] :
    ∃ P : Paint M A, P.Marked := by
  obtain ⟨P, h, _⟩ := make M A true (by simp)
  exact ⟨P, h rfl⟩

/-- Finite windows recur under pairs of shifts whose products change the root colour. -/
public theorem recurrent_exists (M : Model) (A : Type) [Subsingleton A]
    [Infinite (Subgroup.center M.G)] : ∃ P : Paint M A, P.Recurrent := by
  obtain ⟨P, _, h⟩ := make M A false (fun _ ↦ inferInstance)
  exact ⟨P, h rfl⟩

end TopologyByExample.Spaces.ContactGraph
