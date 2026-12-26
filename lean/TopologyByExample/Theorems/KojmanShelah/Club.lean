/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.Theorems.KojmanShelah.Base

/-!
# Club guessing and designated predecessors

We assign at most `#K` predecessors to each element of a regular well-order `L`. For
every function `b : L → L` there will be a strictly increasing sequence of length `K`
in which each term is a designated predecessor of every later term and the sequence
grows faster than `b`. We first obtain a club guessing family by successive projections
onto smaller clubs, then code initial segments to designate the predecessors.

This is the part of the approachability argument in Kojman's *The A,B,C of pcf*
(arXiv:math/9512201) needed for an exact upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

/-! ## Guessing every club -/

open Cardinal Order Set

namespace TopologyByExample.KojmanShelah

section
variable {K J T : Type}
variable [LinearOrder K] [WellFoundedLT K]
variable [LinearOrder T] [WellFoundedLT T] [Nonempty T]

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

private theorem increasing_in_set (s : Set T)
    (h : ∀ i : K, ∀ f : Iio i → s, ∃ x : s, ∀ j, f j < x) :
    ∃ f : K → T, StrictMono f ∧ ∀ i, f i ∈ s := by
  let f : K → s := wellFounded_lt.fix fun i prev ↦
    (h i (fun j ↦ prev j.val j.property)).choose
  refine ⟨fun i ↦ f i, ?_, fun i ↦ (f i).property⟩
  intro i j hij
  change f i < f j
  have he : f j = (h j (fun k ↦ f k.val)).choose := by
    dsimp only [f]
    rw [WellFounded.fix_eq]
  rw [he]
  exact (h j (fun k ↦ f k.val)).choose_spec ⟨i, hij⟩

private theorem increasing_in_club (hkt : #K < cof T) {E : Set T} (hE : IsClub E) :
    ∃ f : K → T, StrictMono f ∧ ∀ i, f i ∈ E := by
  apply increasing_in_set
  intro i f
  obtain ⟨x, hx⟩ := exists_above ((mk_set_le (Iio i)).trans_lt hkt)
    (fun j ↦ (f j).val)
  obtain ⟨y, hy, hxy⟩ := hE.isCofinal x
  exact ⟨⟨y, hy⟩, fun j ↦ (hx j).trans_le hxy⟩

/-- Project down to the last point of a club, with a default bottom value. -/
private noncomputable def project (E : Set T) (x : T) : T := sSup (E ∩ Iic x)

private theorem project_le (E : Set T) (x : T) : project E x ≤ x :=
  csSup_le' fun _ h ↦ h.2

private theorem le_project {E : Set T} {x y : T} (hy : y ∈ E) (hyx : y ≤ x) :
    y ≤ project E x :=
  le_csSup ⟨x, fun _ h ↦ h.2⟩ ⟨hy, hyx⟩

private theorem project_mono {E F : Set T} (h : E ⊆ F) (x : T) :
    project E x ≤ project F x :=
  csSup_le_csSup' ⟨x, fun _ ht ↦ ht.2⟩ (inter_subset_inter h (Subset.refl _))

private theorem project_mem {E : Set T} (hE : IsClub E) {x : T}
    (h : ⊥ < project E x) : project E x ∈ E := by
  have hne : (E ∩ Iic x).Nonempty := by
    by_contra hn
    rw [project, not_nonempty_iff_eq_empty.1 hn, csSup_empty] at h
    exact lt_irrefl _ h
  exact hE.csSup_mem inter_subset_left hne ⟨x, fun _ ht ↦ ht.2⟩

variable [Nonempty K] [NoMaxOrder K] [IsRegularCardinalOrder K]

/-- Projecting a cofinal sequence into a club preserves enough of its range. -/
private theorem increasing_in_projection {e d : K → T} {δ : T}
    (he : StrictMono e) (heδ : IsLUB (range e) δ) (hd : StrictMono d)
    (hdδ : IsLUB (range d) δ) {E : Set T} (hE : ∀ i, e i ∈ E) :
    ∃ f : K → T, StrictMono f ∧ ∀ i, ⊥ < f i ∧ ∃ j, f i = project E (d j) := by
  let s : Set T := {x | ⊥ < x ∧ ∃ j, x = project E (d j)}
  apply increasing_in_set s
  intro i f
  have smaller (j : Iio i) : ∃ k, (f j).val < e k := by
    obtain ⟨k, hk⟩ := (f j).property.2
    have hlt : (f j).val < δ := by
      rw [hk]
      exact (project_le _ _).trans_lt (lt_of_strictMono_lub hd hdδ k)
    obtain ⟨_, ⟨l, rfl⟩, hl, _⟩ := heδ.exists_between hlt
    exact ⟨l, hl⟩
  choose k hk using smaller
  have hcard : #(Iio i) < cof K := by
    rw [cof_eq_cardinalMk]
    exact mk_Iio_lt i ord_cardinalMk
  obtain ⟨l, hl⟩ := exists_above hcard k
  obtain ⟨r, hr⟩ := exists_gt l
  obtain ⟨_, ⟨a, rfl⟩, ha, _⟩ := hdδ.exists_between (lt_of_strictMono_lub he heδ r)
  have hb := le_project (hE r) ha.le
  have hp : ⊥ < project E (d a) := bot_le.trans_lt ((he hr).trans_le hb)
  exact ⟨⟨_, hp, a, rfl⟩, fun j ↦
    (hk j).trans_le ((he ((hl j).trans hr)).le.trans hb)⟩

variable [LinearOrder J] [WellFoundedLT J]

/-- Decreasing families of projections stabilize simultaneously on a small set. -/
private theorem project_stable {A : Type} (hkj : #A < cof J) (E : J → Set T) (hE : Antitone E)
    (d : A → T) : ∃ j : J, ∀ k, j ≤ k → ∀ i, project (E j) (d i) = project (E k) (d i) := by
  have : Nonempty J := cof_ne_zero_iff.mp (ne_of_gt (zero_le.trans_lt hkj))
  have hs (i : A) : ∃ j, ∀ k, j ≤ k → project (E j) (d i) = project (E k) (d i) := by
    let p : J → T := fun j ↦ project (E j) (d i)
    obtain ⟨_, ⟨j, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range p) (range_nonempty _)
    exact ⟨j, fun k hjk ↦ (not_lt.mp (hmin _ (mem_range_self k))).antisymm
      (project_mono (hE hjk) _)⟩
  choose a ha using hs
  obtain ⟨j, hj⟩ := exists_above hkj a
  exact ⟨j, fun k hjk i ↦ (ha i j (hj i).le).symm.trans (ha i k ((hj i).le.trans hjk))⟩

/-- Guess every club of `T` by a family of increasing `K`-sequences indexed by `T`.
The intermediate well-order `J` separates the two cofinalities. -/
public theorem club_guessing [NoMaxOrder J] (hkj : #K < cof J) (hjt : #J < cof T) :
    ∃ c : T → K → T, (∀ t, StrictMono (c t)) ∧
      ∀ E : Set T, IsClub E → ∃ t, ∀ i, c t i ∈ E := by
  classical
  have hkt := hkj.trans_le (cof_le_cardinalMk J) |>.trans hjt
  have ht := (aleph0_le_cof.trans (cof_le_cardinalMk K)).trans_lt hkt
  obtain ⟨base, hbase, _⟩ := increasing_in_club hkt IsClub.univ
  have hd (δ : T) : ∃ d : K → T, (∃ e : K → T, StrictMono e ∧ IsLUB (range e) δ) →
      StrictMono d ∧ IsLUB (range d) δ := by
    by_cases h : ∃ e : K → T, StrictMono e ∧ IsLUB (range e) δ
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨base, fun H ↦ (h H).elim⟩
  choose d hd using hd
  let good (E : Set T) (δ : T) (f : K → T) :=
    StrictMono f ∧ ∀ i, ⊥ < f i ∧ ∃ k, f i = project E (d δ k)
  have guess (E : Set T) (δ : T) :
      ∃ f : K → T, StrictMono f ∧ ((∃ g, good E δ g) → good E δ f) := by
    by_cases h : ∃ g, good E δ g
    · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec⟩
    · exact ⟨base, hbase, fun H ↦ (h H).elim⟩
  choose c hc using guess
  by_contra! H
  have avoid (E : Set T) : ∃ F : {s : Set T // IsClub s},
      ∀ δ, ∃ i, c E δ i ∉ F.val := by
    obtain ⟨F, hF, h⟩ := H (c E) (fun δ ↦ (hc E δ).1)
    exact ⟨⟨F, hF⟩, h⟩
  let F : J → {s : Set T // IsClub s} := wellFounded_lt.fix fun j prev ↦
    (avoid (⋂ i : Iio j, (prev i.val i.property).val)).choose
  let E (j : J) := ⋂ i : Iio j, (F i.val).val
  have hF (j : J) (δ : T) : ∃ i, c (E j) δ i ∉ (F j).val := by
    have he : F j = (avoid (E j)).choose := by
      dsimp only [F, E]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (avoid _).choose_spec δ
  have hE (j : J) : IsClub (E j) :=
    IsClub.iInter ht.ne' (by simpa using (mk_set_le (Iio j)).trans_lt hjt)
      (fun i ↦ (F i.val).property)
  have hanti : Antitone E := by
    intro j k hjk x hx
    exact mem_iInter.2 fun i ↦ mem_iInter.1 hx ⟨i.val, i.property.trans_le hjk⟩
  have hcF : IsClub (⋂ j, (F j).val) :=
    IsClub.iInter ht.ne' (by simpa using hjt) (fun j ↦ (F j).property)
  obtain ⟨e, he, heF⟩ := increasing_in_club hkt hcF
  have hbd : BddAbove (range e) := by
    obtain ⟨x, hx⟩ := exists_above hkt e
    exact ⟨x, by rintro _ ⟨i, rfl⟩; exact (hx i).le⟩
  let δ := sSup (range e)
  have heδ : IsLUB (range e) δ := isLUB_csSup (range_nonempty _) hbd
  obtain ⟨hd', hdδ⟩ := hd δ ⟨e, he, heδ⟩
  obtain ⟨j, hj⟩ := project_stable hkj E hanti (d δ)
  have heE (i : K) : e i ∈ E j := mem_iInter.2 fun k ↦ mem_iInter.1 (heF i) k.val
  have hg : good (E j) δ (c (E j) δ) :=
    (hc _ _).2 (increasing_in_projection he heδ hd' hdδ heE)
  obtain ⟨i, hi⟩ := hF j δ
  obtain ⟨k, hk⟩ := exists_gt j
  apply hi
  obtain ⟨hp, a, ha⟩ := hg.2 i
  rw [ha, hj k hk.le a] at hp ⊢
  exact mem_iInter.1 (project_mem (hE k) hp) ⟨j, hk⟩

end

end TopologyByExample.KojmanShelah

/-! ## Coding initial segments -/

open Cardinal Order Set

namespace TopologyByExample.KojmanShelah

variable {K T L : Type}

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

section
variable [LinearOrder T] [LinearOrder L] [WellFoundedLT L] [Nonempty L]

/-- The supremum of the values strictly before a given stage. -/
private noncomputable def before (f : T → L) (x : T) : L := sSup (f '' Iio x)

private theorem le_before {f : T → L} (hf : BddAbove (range f)) {x y : T} (h : x < y) :
    f x ≤ before f y :=
  le_csSup (hf.mono (image_subset_range _ _)) ⟨x, h, rfl⟩

private theorem before_le {f g : T → L} {x : T} (hg : BddAbove (range g))
    (h : ∀ y < x, ∃ z < x, f y ≤ g z) : before f x ≤ before g x := by
  apply csSup_le'
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hyz⟩ := h y hy
  exact hyz.trans (le_before hg hz)

variable [WellFoundedLT T] [IsRegularCardinalOrder T] [NoMaxOrder T]

/-- Two increasing sequences with the same supremum agree on a club after taking
suprema of their initial segments. -/
private theorem before_agree (ht : cof T ≠ ℵ₀) {f g : T → L} {δ : L}
    (hf : StrictMono f) (hfδ : IsLUB (range f) δ)
    (hg : StrictMono g) (hgδ : IsLUB (range g) δ) :
    ∃ E : Set T, IsClub E ∧ ∀ x ∈ E, before f x = before g x := by
  have h (x : T) : ∃ y, f x ≤ g y ∧ g x ≤ f y := by
    obtain ⟨_, ⟨a, rfl⟩, ha, _⟩ := hgδ.exists_between (lt_of_strictMono_lub hf hfδ x)
    obtain ⟨_, ⟨b, rfl⟩, hb, _⟩ := hfδ.exists_between (lt_of_strictMono_lub hg hgδ x)
    exact ⟨max a b, ha.le.trans (hg.monotone (le_max_left _ _)),
      hb.le.trans (hf.monotone (le_max_right _ _))⟩
  choose u hu using h
  refine ⟨_, IsClub.diag ht (fun x ↦ isClub_Ioi (u x)), fun x hx ↦ le_antisymm ?_ ?_⟩
  · exact before_le ⟨δ, hgδ.1⟩ fun y hy ↦ ⟨u y, hx y hy, (hu y).1⟩
  · exact before_le ⟨δ, hfδ.1⟩ fun y hy ↦ ⟨u y, hx y hy, (hu y).2⟩

end

section
variable [LinearOrder K]

/-- Record the part of `f` read by `c` through stage `i`. -/
private def initial (f : T → L) (c : K → T) (i : K) : K → L :=
  fun j ↦ f (c (min j i))

private theorem initial_initial (f : T → L) (c : K → T) {i j : K} (hij : i < j) :
    initial (initial f c j) id i = initial f c i := by
  funext k
  simp only [initial, id_eq, min_eq_left ((min_le_right k i).trans hij.le)]

variable [LinearOrder L] [WellFoundedLT L] [IsRegularCardinalOrder L]
variable [Nonempty K] [Nonempty T] [Nonempty L] [NoMaxOrder L]

/-- A profile can be stored at a code above its last recorded value. The last coordinate
of the encoding is an auxiliary index providing cofinally many codes per profile. -/
private theorem profile_codes (hkt : #K ≤ #T) (htl : #T < #L)
    (G : L → T → L) (c : T → K → T) :
    ∃ (q : K → (K → L) → L) (read : L → K → L), ∀ δ t i,
      let p := initial (G δ) (c t) i
      G δ (c t i) ≤ q i p ∧ read (q i p) = p := by
  classical
  have hl := aleph0_le_cof.trans (cof_le_cardinalMk L)
  have hcard : #(L × T × K × L) ≤ #L := by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le hl le_rfl (mul_le_of_le hl htl.le
      (mul_le_of_le hl (hkt.trans htl.le) le_rfl))
  obtain ⟨e⟩ := hcard
  let read : L → K → L := fun α ↦
    let v := Function.invFun e α
    initial (G v.1) (c v.2.1) v.2.2.1
  let ok (i : K) (p : K → L) (α : L) := p i ≤ α ∧ read α = p
  let q (i : K) (p : K → L) := if h : ∃ α, ok i p α then h.choose else ⊥
  refine ⟨q, read, fun δ t i ↦ ?_⟩
  let p := initial (G δ) (c t) i
  have h : ∃ α, ok i p α := by
    have he : ∃ a, p i ≤ e (δ, t, i, a) := by
      by_contra! H
      have hle : #L ≤ #(Iio (p i)) := by
        refine mk_le_of_injective (f := fun a ↦ ⟨e (δ, t, i, a), H a⟩) ?_
        intro a b hab
        exact congrArg (fun x ↦ x.2.2.2) (e.injective (congrArg Subtype.val hab))
      exact (mk_Iio_lt (p i) ord_cardinalMk).not_ge hle
    obtain ⟨a, ha⟩ := he
    refine ⟨_, ha, ?_⟩
    dsimp only [read]
    rw [Function.leftInverse_invFun e.injective]
  have hq : ok i p (q i p) := by
    rw [show q i p = h.choose from dite_eq_left h]
    exact h.choose_spec
  exact ⟨by simpa only [p, initial, min_self] using hq.1, hq.2⟩

end

section
variable [LinearOrder K] [LinearOrder T] [WellFoundedLT T]
variable [LinearOrder L] [WellFoundedLT L] [Nonempty L]

/-- Close the sequence under all the relevant applications of the coding function
and the given function `b`. At a stage `x`, only the earlier values are needed. -/
private theorem grow (hkt : #K ≤ #T) (htl : #T < cof L) (ht : ℵ₀ ≤ #T)
    (c : T → K → T) (hc : ∀ t, StrictMono (c t)) (q : K → (K → L) → L) (b : L → L) :
    ∃ f : T → L, StrictMono f ∧ ∀ t i,
      let α := q i (initial (before f) (c t) i)
      α < f (c t i) ∧ b α < f (c t i) := by
  classical
  let extend (x : T) (p : ∀ y, y < x → L) (y : T) := if h : y < x then p y h else ⊥
  let req (x : T) (p : ∀ y, y < x → L) (t : T) (i : K) :=
    q i (initial (before (extend x p)) (c t) i)
  have stage (x : T) (p : ∀ y, y < x → L) :
      ∃ a, (∀ y (h : y < x), p y h < a) ∧
        ∀ t i, req x p t i < a ∧ b (req x p t i) < a := by
    obtain ⟨u, hu⟩ := exists_above ((mk_set_le (Iio x)).trans_lt htl)
      (fun y ↦ p y.val y.property)
    have hs : #(T × K) < cof L := by
      simp only [mk_prod, lift_id]
      exact (mul_le_of_le ht le_rfl hkt).trans_lt htl
    obtain ⟨v, hv⟩ := exists_above hs
      (fun y ↦ max (req x p y.1 y.2) (b (req x p y.1 y.2)))
    refine ⟨max u v, fun y hy ↦ (hu ⟨y, hy⟩).trans_le (le_max_left _ _), fun t i ↦ ?_⟩
    exact max_lt_iff.mp ((hv (t, i)).trans_le (le_max_right _ _))
  let f : T → L := wellFounded_lt.fix fun x p ↦ (stage x p).choose
  have hf (x : T) : (∀ y, y < x → f y < f x) ∧
      ∀ t i, req x (fun y _ ↦ f y) t i < f x ∧ b (req x (fun y _ ↦ f y) t i) < f x := by
    have he : f x = (stage x (fun y _ ↦ f y)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage x _).choose_spec
  refine ⟨f, fun _ x hy ↦ (hf x).1 _ hy, fun t i ↦ ?_⟩
  have he : req (c t i) (fun y _ ↦ f y) t i = q i (initial (before f) (c t) i) := by
    apply congrArg (q i)
    funext j
    apply congrArg sSup
    apply image_congr
    intro y hy
    exact dite_eq_left (hy.trans_le ((hc t).monotone (min_le_right j i)))
  rw [← he]
  exact (hf (c t i)).2 t i

end

variable [LinearOrder K] [Nonempty K]
variable [LinearOrder T] [WellFoundedLT T] [IsRegularCardinalOrder T] [NoMaxOrder T]
variable [LinearOrder L] [WellFoundedLT L] [IsRegularCardinalOrder L]
variable [Nonempty L] [NoMaxOrder L]

/-- Designate at most `#K` predecessors of each element of `L`, so that one can find
arbitrarily fast growing `K`-sequences consisting of designated predecessors. Only
values of `A α` strictly below `α` are treated as predecessors. -/
public theorem exists_predecessors (hkt : #K ≤ #T) (htl : #T < #L) (ht : ℵ₀ < #T)
    (hguess : ∃ c : T → K → T, (∀ t, StrictMono (c t)) ∧
      ∀ E : Set T, IsClub E → ∃ t, ∀ i, c t i ∈ E) :
    ∃ A : L → K → L, ∀ b : L → L, ∃ a : K → L, StrictMono a ∧
      ∀ i j, i < j → b (a i) < a j ∧ A (a j) i = a i := by
  classical
  have : Nonempty T := mk_ne_zero_iff.mp (ne_of_gt (zero_le.trans_lt ht))
  have htl' : #T < cof L := by rwa [cof_eq_cardinalMk]
  obtain ⟨c, hc, hE⟩ := hguess
  have cofinal (δ : L) : ∃ g : T → L, (∃ f : T → L, StrictMono f ∧ IsLUB (range f) δ) →
      StrictMono g ∧ IsLUB (range g) δ := by
    by_cases h : ∃ f : T → L, StrictMono f ∧ IsLUB (range f) δ
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨fun _ ↦ δ, fun H ↦ (h H).elim⟩
  choose g hg using cofinal
  obtain ⟨q, read, hq⟩ := profile_codes hkt htl (fun δ ↦ before (g δ)) c
  refine ⟨fun α i ↦ q i (initial (read α) id i), fun b ↦ ?_⟩
  obtain ⟨f, hf, hfast⟩ := grow hkt htl' ht.le c hc q b
  have hbd : BddAbove (range f) := by
    obtain ⟨x, hx⟩ := exists_above htl' f
    exact ⟨x, by rintro _ ⟨i, rfl⟩; exact (hx i).le⟩
  let δ := sSup (range f)
  have hfδ : IsLUB (range f) δ := isLUB_csSup (range_nonempty _) hbd
  obtain ⟨hg', hgδ⟩ := hg δ ⟨f, hf, hfδ⟩
  obtain ⟨E, he, heq⟩ := before_agree (by rw [cof_eq_cardinalMk]; exact ht.ne') hf hfδ hg' hgδ
  obtain ⟨t, ht'⟩ := hE E he
  let p (i : K) := initial (before f) (c t) i
  let a (i : K) := q i (p i)
  have ha (i : K) : before f (c t i) ≤ a i ∧ read (a i) = p i := by
    have h : p i = initial (before (g δ)) (c t) i := by
      funext j
      exact heq _ (ht' (min j i))
    dsimp only [a]
    rw [h, heq _ (ht' i)]
    exact hq δ t i
  have hle {i j : K} (hij : i < j) : f (c t i) ≤ a j :=
    (le_before hbd (hc t hij)).trans (ha j).1
  refine ⟨a, fun i j hij ↦ (hfast t i).1.trans_le (hle hij), fun i j hij ↦
    ⟨(hfast t i).2.trans_le (hle hij), ?_⟩⟩
  change q i (initial (read (a j)) id i) = a i
  rw [(ha j).2]
  exact congrArg (q i) (initial_initial (before f) (c t) hij)

end TopologyByExample.KojmanShelah
