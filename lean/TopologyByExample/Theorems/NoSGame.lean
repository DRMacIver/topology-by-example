/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
import TopologyByExample.Theorems.NoSModels
import TopologyByExample.Theorems.NoSTrees

/-!
# The properness game for a right-separated space

We adapt Todorčević's side-condition argument, following T. Yorioka's
slides on killing S-spaces with a coherent Suslin tree, slides 12 onward.
We retain only the data needed to select a compatible condition. Each
point carries a countable set recording earlier points, codes for their
side conditions and relations on finite lists of points. The successive
responses in the properness game collect witnesses to these relations.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal
open TopologyByExample.SetTheory

noncomputable section

namespace TopologyByExample.NoS

variable {I : Type}

private abbrev Box (I : Type) := Set (Datum I)
private def pt (x : I) : Datum I := .inl x
private def rel (R : Set (List I)) : Datum I := .inr (.inl R)
private def codeOf (A : Box I) : Datum I := .inr (.inr (tag A))

private def points (A : Box I) : Set I := pt ⁻¹' A
private def tests (A : Box I) : Set (Set (List I)) := rel ⁻¹' A

private theorem count_points {A : Box I} (h : A.Countable) : (points A).Countable :=
  h.preimage_of_injOn fun _ _ _ _ e ↦ Sum.inl.inj e

private theorem count_tests {A : Box I} (h : A.Countable) : (tests A).Countable :=
  h.preimage_of_injOn fun _ _ _ _ e ↦ Sum.inl.inj (Sum.inr.inj e)

variable [LinearOrder I]

private structure Mark (U : I → Set I) where
  x : I
  A : Box I
  small : A.Countable
  above : ∀ y ∈ points A, y < x
  closed : req U (tests A) (points A) ⊆ points A

variable {U : I → Set I}

private def Mark.key (a : Mark U) : Datum I × Datum I := (pt a.x, codeOf a.A)

private theorem Mark.key_inj : Function.Injective (Mark.key (U := U)) := by
  intro a b e
  have hx : a.x = b.x := Sum.inl.inj (congrArg Prod.fst e)
  have ha : a.A = b.A := tag_inj a.small b.small
    (Sum.inr.inj (Sum.inr.inj (congrArg Prod.snd e)))
  cases a
  cases b
  congr

private def Mark.info (a : Mark U) : Box I := insert (pt a.x) (insert (codeOf a.A) a.A)

private theorem Mark.lt {a b : Mark U} (h : a.info ⊆ b.A) : a.x < b.x :=
  b.above _ (h (mem_insert _ _))

private def before (a b : Mark U) : Prop := a.info ⊆ b.A ∧ a.x ∉ U b.x

private def Good (s : Finset (Mark U)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a ≠ b → before a b ∨ before b a

private abbrev Pos (U : I → Set I) := {s : Finset (Mark U) // Good s}

private instance : Nonempty (Pos U) := ⟨⟨∅, by simp [Good]⟩⟩

private theorem ordered {p : Pos U} {a b : Mark U}
    (ha : a ∈ p.val) (hb : b ∈ p.val) (h : a.x < b.x) : before a b :=
  (p.property a ha b hb (ne_of_apply_ne Mark.x h.ne)).resolve_right
    fun e ↦ h.asymm (Mark.lt e.1)

private def stash (p : Pos U) : Box I := ⋃ a ∈ (p.val : Set (Mark U)), a.info

private theorem stash_small (p : Pos U) : (stash p).Countable :=
  p.val.countable_toSet.biUnion fun a _ ↦ (a.small.insert _).insert _

private def seen (U : I → Set I) (A : Box I) : Set (Pos U) :=
  {p | ∀ a ∈ p.val, a.key ∈ A ×ˢ A}

private theorem count_seen (U : I → Set I) {A : Box I} (h : A.Countable) :
    (seen U A).Countable := by
  let f (p : Pos U) : Set (Mark U) := ↑p.val
  have hm : MapsTo f (seen U A) {t | t.Finite ∧ t ⊆ Mark.key ⁻¹' (A ×ˢ A)} :=
    fun p hp ↦ ⟨p.val.finite_toSet, fun a ha ↦ hp a ha⟩
  exact hm.countable_of_injOn (fun _ _ _ _ e ↦ Subtype.ext (Finset.coe_injective e))
    (countable_ofPred_finite_subset ((h.prod h).preimage_of_injOn Mark.key_inj.injOn))

private def Replays (D : Set (Pos U)) (p : Pos U) (l : List I) (s : Pos U) : Prop :=
  s ∈ D ∧ p ≤ s ∧ ∀ a ∈ s.val, a ∉ p.val → a.x ∈ l

private def optionsFor (D : Set (Pos U)) (p : Pos U) : Set (List I) :=
  {l | ∃ s, Replays D p l s}

private def play (D : Set (Pos U)) (p : Pos U) (l : List I) : Pos U := by
  classical
  exact if h : l ∈ optionsFor D p then Classical.choose h else p

private theorem play_spec {D : Set (Pos U)} {p : Pos U} {l : List I}
    (h : l ∈ optionsFor D p) : Replays D p l (play D p l) := by
  classical
  rw [play, dite_eq_left h]
  exact Classical.choose_spec h

private def nextData (L : List (Set (Pos U))) (A : Box I) : Box I :=
  (pt '' req U (tests A) (points A)) ∪
    ⋃ D ∈ {D | D ∈ L}, ⋃ p ∈ seen U A, insert (rel (optionsFor D p))
      (⋃ l : List (points A), stash (play D p (l.map Subtype.val)))

private theorem count_next (L : List (Set (Pos U))) (A : Box I) (h : A.Countable) :
    (nextData L A).Countable := by
  have : Countable (points A) := count_points h
  exact ((req_countable U (count_tests h) (count_points h)).image pt).union
    ((List.finite_toSet L).countable.biUnion fun _ _ ↦ (count_seen U h).biUnion fun _ _ ↦
      (countable_iUnion fun _ ↦ stash_small _).insert _)

private def step (L : List (Set (Pos U))) (A : Box I) : Box I :=
  A ∪ ⋃ F ∈ {s | s.Finite ∧ s ⊆ A}, nextData L F

private theorem count_step (L : List (Set (Pos U))) {A : Box I} (h : A.Countable) :
    (step L A).Countable :=
  h.union ((countable_ofPred_finite_subset h).biUnion fun F hf ↦ count_next L F hf.1.countable)

/-- At round n use the tests from all the dense sets already played. -/
private def tower (p : Pos U) (D : ℕ → Set (Pos U)) : ℕ → Box I
  | 0 => stash p
  | n + 1 => step ((List.range (n+1)).map D) (tower p D n)

private theorem count_tower (p : Pos U) (D : ℕ → Set (Pos U)) (n : ℕ) :
    (tower p D n).Countable := by
  induction n with
  | zero => exact stash_small _
  | succ n ih => exact count_step _ ih

private theorem tower_mono (p : Pos U) (D : ℕ → Set (Pos U)) : Monotone (tower p D) :=
  monotone_nat_of_le_succ fun _ _ h ↦ Or.inl h

private theorem tower_eq (p : Pos U) {D E : ℕ → Set (Pos U)} {n : ℕ}
    (h : ∀ i < n, D i = E i) : tower p D n = tower p E n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tower, tower, ih (fun i hi ↦ h i (by omega))]
    congr 1
    exact List.map_congr_left fun i hi ↦ h i (List.mem_range.mp hi)

private def response (p : Pos U) (L : List (Set (Pos U))) : Set (Pos U) :=
  seen U (tower p (fun i ↦ L[i]?.getD ∅) L.length)

private theorem response_eq (p : Pos U) (D : ℕ → Set (Pos U)) (n : ℕ) :
    response p ((List.range n).map D) = seen U (tower p D n) := by
  unfold response
  rw [List.length_map, List.length_range]
  congr 1
  exact tower_eq p (fun i hi ↦ by simp [List.getElem?_range hi])

private def unionBox (p : Pos U) (D : ℕ → Set (Pos U)) : Box I :=
  ⋃ n, tower p D n

private theorem at_stage {p : Pos U} {D : ℕ → Set (Pos U)} {F : Box I}
    (hf : F.Finite) (hs : F ⊆ unionBox p D) (n : ℕ) :
    ∃ m ≥ n, F ⊆ tower p D m := by
  have he : ∀ a : F, ∃ k, a.val ∈ tower p D k := fun a ↦ mem_iUnion.mp (hs a.property)
  choose k hk using he
  have : Finite F := hf
  obtain ⟨m, hm⟩ := (finite_range k).bddAbove
  exact ⟨max n m, le_max_left _ _, fun a ha ↦ tower_mono p D
    ((hm (mem_range_self (⟨a, ha⟩ : F))).trans (le_max_right _ _)) (hk ⟨a, ha⟩)⟩

private theorem add_data {p : Pos U} {D : ℕ → Set (Pos U)} {F : Box I}
    (hf : F.Finite) (hs : F ⊆ unionBox p D) (n : ℕ)
    {z : Datum I} (h : ∀ L : List (Set (Pos U)), D n ∈ L → z ∈ nextData L F) :
    z ∈ unionBox p D := by
  obtain ⟨m, hnm, hm⟩ := at_stage hf hs n
  exact mem_iUnion.mpr ⟨m+1, Or.inr (mem_iUnion₂.mpr ⟨F, ⟨hf, hm⟩,
    h _ (List.mem_map.mpr ⟨n, List.mem_range.mpr (by omega), rfl⟩)⟩)⟩

private theorem req_union (p : Pos U) (D : ℕ → Set (Pos U)) :
    req U (tests (unionBox p D)) (points (unionBox p D)) ⊆ points (unionBox p D) := by
  classical
  intro x hx
  obtain ⟨R, F, hR, hF, h⟩ := req_finite U hx
  let S := insert (rel R) (pt '' (F : Set I))
  have hs : S ⊆ unionBox p D := insert_subset hR (image_subset_iff.mpr hF)
  refine add_data ((F.finite_toSet.image pt).insert _) hs 0 fun L _ ↦
    Or.inl ⟨x, ?_, rfl⟩
  have he : tests S = {R} := by
    ext T
    simp [tests, S, rel, pt]
  have he' : points S = (↑F : Set I) := by
    ext y
    simp [points, S, rel, pt]
  rw [he, he']
  exact h

private def keys (p : Pos U) : Box I :=
  ⋃ a ∈ (p.val : Set (Mark U)), ({pt a.x, codeOf a.A} : Box I)

private theorem keys_finite (p : Pos U) : (keys p).Finite :=
  p.val.finite_toSet.biUnion fun _ _ ↦ (finite_singleton _).insert _

private theorem keys_seen {p : Pos U} {A : Box I} : keys p ⊆ A ↔ p ∈ seen U A := by
  constructor
  · intro h a ha
    exact ⟨h (mem_iUnion₂.mpr ⟨a, ha, Or.inl rfl⟩),
      h (mem_iUnion₂.mpr ⟨a, ha, Or.inr rfl⟩)⟩
  · intro h z hz
    obtain ⟨a, ha, hmem⟩ := mem_iUnion₂.mp hz
    rcases hmem with rfl | h'
    · exact (h a ha).1
    · rw [mem_singleton_iff.mp h']
      exact (h a ha).2

private theorem keys_stash (p : Pos U) : keys p ⊆ stash p :=
  keys_seen.mpr fun a ha ↦ ⟨mem_iUnion₂.mpr ⟨a, ha, Or.inl rfl⟩,
    mem_iUnion₂.mpr ⟨a, ha, Or.inr (Or.inl rfl)⟩⟩

private theorem add_test {p s : Pos U} {D : ℕ → Set (Pos U)}
    (hs : keys s ⊆ unionBox p D) (n : ℕ) :
    optionsFor (D n) s ∈ tests (unionBox p D) :=
  add_data (keys_finite s) hs n fun _ hn ↦ Or.inr (mem_iUnion₂.mpr ⟨D n, hn,
    mem_iUnion₂.mpr ⟨s, keys_seen.mp (Subset.refl _), Or.inl rfl⟩⟩)

private theorem add_play {p s : Pos U} {D : ℕ → Set (Pos U)}
    (hs : keys s ⊆ unionBox p D) (n : ℕ) (l : List I)
    (hl : ∀ x ∈ l, x ∈ points (unionBox p D)) :
    stash (play (D n) s l) ⊆ unionBox p D := by
  classical
  let F := keys s ∪ (pt '' (l.toFinset : Set I))
  have hf : F.Finite := (keys_finite s).union (l.toFinset.finite_toSet.image _)
  have hm : F ⊆ unionBox p D :=
    union_subset hs (image_subset_iff.mpr fun a ha ↦ hl a (List.mem_toFinset.mp ha))
  have hp : ∀ x ∈ l, x ∈ points F :=
    fun x hx ↦ Or.inr ⟨x, List.mem_toFinset.mpr hx, rfl⟩
  let w := l.pmap (fun x h ↦ (⟨x, h⟩ : points F)) hp
  have hw : w.map Subtype.val = l := by simp [w, List.map_pmap]
  intro z hz
  refine add_data hf hm n fun _ hn ↦ Or.inr (mem_iUnion₂.mpr ⟨D n, hn,
    mem_iUnion₂.mpr ⟨s, keys_seen.mp subset_union_left, Or.inr (mem_iUnion.mpr ⟨w, ?_⟩)⟩⟩)
  rwa [hw]

private theorem eventually_seen {p s : Pos U} {D : ℕ → Set (Pos U)}
    (hs : stash s ⊆ unionBox p D) :
    s ∈ ⋃ k : ℕ, response p ((List.range (k+1)).map D) := by
  obtain ⟨m, _, hm⟩ := at_stage (keys_finite s) ((keys_stash s).trans hs) 0
  exact mem_iUnion.mpr ⟨m, by
    rw [response_eq]
    exact keys_seen.mp (hm.trans (tower_mono p D (Nat.le_succ _)))⟩

private def Fresh (U : I → Set I) : Prop :=
  ∀ A : Set I, A.Countable → ∀ F : Finset I, ∃ x ∉ A, ∀ f ∈ F, f ∉ U x

private def Sample (U : I → Set I) : Prop :=
  ∀ A : Set I, ¬A.Countable → ∃ B : Set I, B ⊆ A ∧ B.Countable ∧
    ∀ F : Finset I, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f

private theorem fresh_mark (hI : ∀ i : I, (Iic i).Countable) (hf : Fresh U)
    (p : Pos U) (D : ℕ → Set (Pos U)) (T : Set I) (ht : T.Countable) :
    ∃ b : Mark U, b.A = unionBox p D ∧ b.x ∉ T ∧
      ∃ q : Pos U, p ≤ q ∧ b ∈ q.val := by
  classical
  let M := unionBox p D
  have hm : M.Countable := countable_iUnion (count_tower p D)
  obtain ⟨x, hx, hex⟩ := hf _ (ht.union ((count_points hm).biUnion fun i _ ↦ hI i))
    (p.val.image Mark.x)
  have hbig : ∀ y ∈ points M, y < x := fun y hy ↦ lt_of_not_ge fun h ↦
    hx (Or.inr (mem_iUnion₂.mpr ⟨y, hy, h⟩))
  let b : Mark U := ⟨x, M, hm, hbig, req_union p D⟩
  have hb : ∀ a ∈ p.val, before a b := fun a ha ↦
    ⟨fun _ hz ↦ mem_iUnion.mpr ⟨0, mem_iUnion₂.mpr ⟨a, ha, hz⟩⟩,
     hex _ (Finset.mem_image_of_mem _ ha)⟩
  have hg : Good (insert b p.val) := by
    intro a ha c hc hne
    rcases Finset.mem_insert.mp ha with rfl | ha <;>
      rcases Finset.mem_insert.mp hc with rfl | hc
    · exact False.elim (hne rfl)
    · exact Or.inr (hb _ hc)
    · exact Or.inl (hb _ ha)
    · exact p.property _ ha _ hc hne
  exact ⟨b, rfl, fun h ↦ hx (Or.inl h), ⟨_, hg⟩,
    Finset.subset_insert _ _, Finset.mem_insert_self _ _⟩

private theorem predense (hs : Sample U) (p : Pos U) (D : ℕ → Set (Pos U))
    (b : Mark U) (hb : b.A = unionBox p D) (n : ℕ)
    (r : Pos U) (hr : r ∈ D n) (hb' : b ∈ r.val) :
    ∃ s ∈ D n, stash s ⊆ unionBox p D ∧ Compatible r s := by
  classical
  let low : Pos U := ⟨r.val.filter (fun a ↦ a.x < b.x), fun a ha c hc ↦
    r.property a (Finset.mem_filter.mp ha).1 c (Finset.mem_filter.mp hc).1⟩
  have low_in : low ≤ r := Finset.filter_subset _ _
  have hsm : stash low ⊆ unionBox p D := by
    intro z hz
    obtain ⟨a, ha, hz⟩ := mem_iUnion₂.mp hz
    obtain ⟨ha, hlt⟩ := Finset.mem_filter.mp ha
    rw [← hb]
    exact (ordered (p := r) ha hb' hlt).1 hz
  let R := optionsFor (D n) low
  have hkeys := (keys_stash low).trans hsm
  have hR : R ∈ tests (unionBox p D) := add_test hkeys n
  let upper := r.val.filter fun a ↦ b.x ≤ a.x
  let J := upper.image Mark.x
  let l := J.sort
  have hlist : l ∈ R := by
    refine ⟨r, hr, low_in, fun a ha h ↦ (Finset.mem_sort _).mpr ?_⟩
    exact Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨ha, le_of_not_gt
      fun e ↦ h (Finset.mem_filter.mpr ⟨ha, e⟩)⟩)
  have hupper (a : Mark U) (ha : a ∈ upper) : unionBox p D ⊆ a.A := by
    rw [← hb]
    by_cases e : b = a
    · exact e ▸ Subset.refl _
    have h := (r.property _ hb' _ (Finset.mem_filter.mp ha).1 e).resolve_right
      fun k ↦ (not_lt_of_ge (Finset.mem_filter.mp ha).2) (Mark.lt k.1)
    exact fun z hz ↦ h.1 (Or.inr (Or.inr hz))
  have hlarge : large R l.length := by
    apply large_of_splits hlist
    intro v x w e hsmall hx
    have hx' : x ∈ J := (Finset.mem_sort _).mp (by rw [e]; simp : x ∈ l)
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx'
    have hprev : ∀ y ∈ v, y ∈ points a.A := by
      intro y hy
      have hy' : y ∈ J := (Finset.mem_sort _).mp (by rw [e]; simp [hy] : y ∈ l)
      obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hy'
      have hp : l.Pairwise (· < ·) := J.sortedLT_sort.pairwise
      rw [e] at hp
      have hlt := (List.pairwise_append.mp hp).2.2 _ hy _ List.mem_cons_self
      exact (ordered (p := r) (Finset.mem_filter.mp hc).1 (Finset.mem_filter.mp ha).1
        hlt).1 (mem_insert _ _)
    have hrel : R ∈ tests a.A := hupper a ha hR
    exact (lt_irrefl a.x) (a.above _ (a.closed (small_succ U hrel hprev hsmall hx)))
  obtain ⟨w, _, hw, hwa⟩ := avoid hs (req_union p D) hR hlarge J
  let s := play (D n) low w
  have hs' : Replays (D n) low w s := play_spec hw
  have hss : stash s ⊆ unionBox p D := add_play hkeys n w fun _ h ↦ (hwa _ h).1
  have mixed {a c : Mark U} (ha : a ∈ s.val) (hc : c ∈ r.val) (e : a ≠ c) :
      before a c ∨ before c a := by
    by_cases he : a ∈ low.val
    · exact r.property _ (low_in he) _ hc e
    by_cases hd : c.x < b.x
    · exact s.property _ ha _ (hs'.2.1 (Finset.mem_filter.mpr ⟨hc, hd⟩)) e
    have hcu : c ∈ upper := Finset.mem_filter.mpr ⟨hc, le_of_not_gt hd⟩
    exact Or.inl ⟨fun _ hz ↦ hupper c hcu (hss (mem_iUnion₂.mpr ⟨a, ha, hz⟩)),
      (hwa _ (hs'.2.2 a ha he)).2 c.x (Finset.mem_image_of_mem _ hcu)⟩
  have hg : Good (r.val ∪ s.val) := by
    intro a ha c hc e
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hc with hc | hc
    · exact r.property _ ha _ hc e
    · exact (mixed hc ha e.symm).symm
    · exact mixed ha hc e
    · exact s.property _ ha _ hc e
  exact ⟨s, hs'.1, hss, ⟨_, hg⟩, Finset.subset_union_left, Finset.subset_union_right⟩

private theorem proper (hI : ∀ i : I, (Iic i).Countable) (hs : Sample U) (hf : Fresh U) :
    IsProper (Pos U) := by
  intro p
  refine ⟨response p, fun _ ↦ count_seen _ (count_tower _ _ _), ?_⟩
  intro D hd
  obtain ⟨b, hb, _, q, hq, hqb⟩ := fresh_mark hI hf p D ∅ countable_empty
  refine ⟨q, hq, fun n r hr ↦ ?_⟩
  obtain ⟨t, ht, hrt⟩ := hd n r
  obtain ⟨s, hsD, hss, u, htu, hsu⟩ := predense hs p D b hb n t ht (hrt (hr hqb))
  exact ⟨s, ⟨hsD, eventually_seen hss⟩, u, hrt.trans htu, hsu⟩

/-- The selection step in Todorčević's proof under PFA. A countable sample
from each uncountable set must escape every finite union of tests. -/
public theorem free_set (hPFA : PFA) (hI : ∀ i : I, (Iic i).Countable)
    (hcard : #I ≤ ℵ₁) (hbdd : ∀ A : Set I, A.Countable → BddAbove A)
    (U : I → Set I)
    (hs : ∀ A : Set I, ¬A.Countable → ∃ B : Set I, B ⊆ A ∧ B.Countable ∧
      ∀ F : Finset I, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f)
    (hf : ∀ A : Set I, A.Countable → ∀ F : Finset I, ∃ x ∉ A, ∀ f ∈ F, f ∉ U x) :
    ∃ B : Set I, ¬B.Countable ∧ ∀ x ∈ B, ∀ y ∈ B, x < y → x ∉ U y := by
  let D (i : I) := {p : Pos U | ∃ a ∈ p.val, i < a.x}
  have hd (i : I) : IsCofinal (D i) := by
    intro p
    obtain ⟨b, _, h, q, hq, hb⟩ := fresh_mark (U := U) hI hf p (fun _ ↦ ∅) (Iic i) (hI i)
    exact ⟨q, ⟨b, hb, lt_of_not_ge h⟩, hq⟩
  obtain ⟨G, hG, hm⟩ := (pfa_iff_cofinal.mp hPFA) (Pos U) (proper (U := U) hI hs hf)
    (range D) (forall_mem_range.mpr hd) (mk_range_le.trans hcard)
  let B := {x | ∃ p ∈ G, ∃ a ∈ p.val, a.x = x}
  refine ⟨B, ?_, ?_⟩
  · intro hc
    obtain ⟨i, hi⟩ := hbdd _ hc
    obtain ⟨p, hp, a, ha, hia⟩ := hm (D i) (mem_range_self _)
    exact hia.not_ge (hi (show a.x ∈ B from ⟨p, hp, a, ha, rfl⟩))
  · rintro _ ⟨p, hp, a, ha, rfl⟩ _ ⟨q, hq, b, hb, rfl⟩ hab
    obtain ⟨r, _, hpr, hqr⟩ := hG.2.1 p hp q hq
    exact (ordered (p := r) (hpr ha) (hqr hb) hab).2

end TopologyByExample.NoS
