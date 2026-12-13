/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Theorems.CountableEndomorphisms
public import Mathlib.Order.Ideal
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Homogeneity of the irrational slope topology

We build a bijection by matching finite sets of points and finite lists of open sets on
the projection line. A matched pair must have the same set of membership patterns on
its projections. For any point that is still unmatched we can realise its patterns on
the opposite side, preserving membership of the axis. Conversely we can add matched
open sets as small as desired about the projections of any matched pair. The latter
ensures continuity in both directions. Only the initial pair may change axis membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace IrrationalSlope

local notation "X" => IrrationalSlope
local notation "Cuts" => Set (Set ℝ × Set ℝ)

private def rev {α : Type} (s : Set (α × α)) : Set (α × α) := {p | p.swap ∈ s}

private theorem rev_rev {α : Type} (s : Set (α × α)) : rev (rev s) = s := rfl

private theorem rev_fin {α : Type} {s : Set (α × α)} (hs : s.Finite) : (rev s).Finite :=
  hs.preimage Prod.swap_injective.injOn

private def cell (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ U)

private def fits (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ V)

private def stable (U : Set ℝ) :=
  ∀ (x : X) i, ∀ᶠ r in 𝓝 (x.proj i), r ∈ U ↔ x.proj i ∈ U

private structure Side (a : X) (s : Set (X × X)) (c : Cuts) : Prop where
  single : ∀ {x y z}, (x, y) ∈ s → (x, z) ∈ s → y = z
  axis : ∀ {x y}, (x, y) ∈ s → x ≠ a → x.y = 0 → y.y = 0
  loc : ∀ {U V}, (U, V) ∈ c → stable U
  full : ∀ (x : X) i, ∃ (y : X) (j : Bool), fits c (x.proj i) (y.proj j)
  keep : ∀ {x y}, (x, y) ∈ s → ∀ i, ∃ j, fits c (x.proj i) (y.proj j)

private structure Stage (a b : X) where
  s : Set (X × X)
  c : Cuts
  fs : s.Finite
  fc : c.Finite
  start : (a, b) ∈ s
  l : Side a s c
  r : Side b (rev s) (rev c)

variable {a b : X}

private def Stage.flip (P : Stage a b) : Stage b a :=
  ⟨rev P.s, rev P.c, rev_fin P.fs, rev_fin P.fc, P.start, P.r, P.l⟩

private instance : Preorder (Stage a b) where
  le P Q := P.s ⊆ Q.s ∧ P.c ⊆ Q.c
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h g := ⟨h.1.trans g.1, h.2.trans g.2⟩

private def seed (a b : X) : Stage a b where
  s := {(a,b)}
  c := ∅
  fs := finite_singleton _
  fc := finite_empty
  start := rfl
  l := by constructor <;> simp [fits]
  r := by constructor <;> simp [fits, rev]

private theorem near (P : Stage a b) (x : X) (i : Bool) :
    ∀ᶠ r in 𝓝 (x.proj i), cell P.c r (x.proj i) := by
  have h := (eventually_all_finite (p := fun p r ↦ r ∈ p.1 ↔ x.proj i ∈ p.1) P.fc).mpr
    (fun p hp ↦ P.l.loc hp x i)
  exact h.mono fun _ hr U V huv ↦ hr (U, V) huv

private theorem fresh_rat {F : Set X} (hf : F.Finite) {r : ℝ} {p : ℝ → Prop}
    (hp : ∀ᶠ t in 𝓝 r, p t) : ∃ q : ℚ, p q ∧ mk q 0 le_rfl ∉ F := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  have hh := (hf.image (fun x ↦ (x.x : ℝ))).countable.dense_compl ℝ
  obtain ⟨t, ht, ht'⟩ := hh.exists_mem_open (Metric.isOpen_ball (x := r) (ε := δ))
    ⟨r, Metric.mem_ball_self hd⟩
  have ho := (hf.image (fun x ↦ (x.x : ℝ))).isClosed.isOpen_compl
  obtain ⟨q, hq, hq'⟩ := Rat.denseRange_cast.exists_mem_open
    (ho.inter Metric.isOpen_ball) ⟨t, ht, ht'⟩
  exact ⟨q, hs hq', fun h ↦ hq ⟨mk q 0 le_rfl, h, rfl⟩⟩

private theorem fresh_pair_aux {F : Set X} (hf : F.Finite) {r t : ℝ} (hrt : r ≤ t)
    {p q : ℝ → Prop} (hp : ∀ᶠ z in 𝓝 r, p z) (hq : ∀ᶠ z in 𝓝 t, q z) :
    ∃ y : X, y ∉ F ∧ y.y ≠ 0 ∧ p (y.proj false) ∧ q (y.proj true) := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨ε, he, hv⟩ := Metric.eventually_nhds_iff.mp hq
  have hh := (hf.image (fun x ↦ x.proj false)).countable.dense_compl ℝ
  obtain ⟨u, hu, hul, hur⟩ := hh.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  have ho := (hf.image (fun x ↦ x.proj false)).isClosed.isOpen_compl
  obtain ⟨d, hd', hd''⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds (show u ∈ _ from hu))
  let η := min d (min (u - (r - δ)) (min ((r - u)/2) ε))
  have hη : 0 < η := lt_min hd' (lt_min (sub_pos.mpr hul)
    (lt_min (by linarith) he))
  obtain ⟨y, hy, hy'⟩ := exists_proj_near (hur.le.trans hrt) hη
  have hh' : |y.proj false - u| < d ∧ |y.proj false - u| < u - (r - δ) ∧
      |y.proj false - u| < (r - u)/2 ∧ |y.proj false - u| < ε := by
    simpa only [η, lt_min_iff] using hy
  have hg : |y.proj true - t| < (r - u)/2 ∧ |y.proj true - t| < ε :=
    lt_min_iff.mp (lt_min_iff.mp (lt_min_iff.mp hy').2).2
  refine ⟨y, fun h ↦ hd'' (show y.proj false ∈ Metric.ball u d from ?_) ⟨y, h, rfl⟩, ?_,
    hs ?_, hv ?_⟩
  · simpa [Metric.mem_ball, Real.dist_eq] using hh'.1
  · intro ha
    have ht := (proj_of_y_eq_zero ha false).trans (proj_of_y_eq_zero ha true).symm
    linarith [abs_lt.mp hh'.2.2.1, abs_lt.mp hg.1]
  · rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [abs_lt.mp hh'.2.1, abs_lt.mp hh'.2.2.1]
  · simpa [Real.dist_eq] using hg.2

private theorem matching (P : Stage a b) (x z : X) :
    ∃ y : X, y ∉ insert z (Prod.snd '' P.s) ∧ (x.y = 0 ↔ y.y = 0) ∧
      (∀ i, ∃ j, fits P.c (x.proj i) (y.proj j)) ∧
      (∀ j, ∃ i, fits (rev P.c) (y.proj j) (x.proj i)) := by
  have h (i : Bool) : ∃ r : ℝ, ∀ᶠ t in 𝓝 r, fits P.c (x.proj i) t := by
    obtain ⟨y, j, hf⟩ := P.l.full x i
    refine ⟨_, (near P.flip y j).mono ?_⟩
    exact fun t ht U V huv ↦ (hf U V huv).trans (ht V U huv).symm
  obtain ⟨r, hr⟩ := h false
  have hf := (P.fs.image Prod.snd).insert z
  have hs {i : Bool} {t : ℝ} (hh : fits P.c (x.proj i) t) :
      fits (rev P.c) t (x.proj i) := fun V U h ↦ (hh U V h).symm
  by_cases hx : x.y = 0
  · obtain ⟨q, hq, hn⟩ := fresh_rat hf hr
    let y := mk q 0 le_rfl
    have hy : y.y = 0 := rfl
    have hfit (i j) : fits P.c (x.proj i) (y.proj j) := by
      rw [proj_of_y_eq_zero hx, proj_of_y_eq_zero hy]
      rwa [proj_of_y_eq_zero hx] at hq
    exact ⟨y, hn, iff_of_true hx hy, fun i ↦ ⟨false, hfit i false⟩,
      fun j ↦ ⟨false, hs (hfit false j)⟩⟩
  obtain ⟨t, ht⟩ := h true
  rcases le_total r t with hrt | htr
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf hrt hr ht
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨false, h0⟩
      · exact ⟨true, h1⟩
    · rintro (_ | _)
      · exact ⟨false, hs h0⟩
      · exact ⟨true, hs h1⟩
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf htr ht hr
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨true, h1⟩
      · exact ⟨false, h0⟩
    · rintro (_ | _)
      · exact ⟨true, hs h0⟩
      · exact ⟨false, hs h1⟩

private theorem Side.add {s : Set (X × X)} {c : Cuts} {x y : X}
    (h : Side a s c) (hn : ∀ z, (x, z) ∉ s) (hy : x.y = 0 → y.y = 0)
    (hk : ∀ i, ∃ j, fits c (x.proj i) (y.proj j)) : Side a (insert (x, y) s) c := by
  refine ⟨?_, ?_, h.loc, h.full, ?_⟩
  · intro u v w hv hw
    rcases hv with he | hv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      rcases hw with he | hw
      · exact (Prod.mk.inj he).2.symm
      · exact (hn _ hw).elim
    rcases hw with he | hw
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact (hn _ hv).elim
    exact h.single hv hw
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact fun _ ↦ hy
    exact h.axis huv
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hk
    exact h.keep huv

private theorem rev_insert {α : Type} (s : Set (α × α)) (x y : α) :
    rev (insert (x,y) s) = insert (y,x) (rev s) := by
  ext ⟨u,v⟩
  simp [rev, and_comm]

private theorem extend (P : Stage a b) (x z : X) (h : ∀ y, (x, y) ∉ P.s) :
    ∃ (Q : Stage a b) (y : X), P ≤ Q ∧ (x, y) ∈ Q.s ∧ y ≠ z := by
  obtain ⟨y, hn, hy, hk, hk'⟩ := matching P x z
  rw [mem_insert_iff, not_or] at hn
  refine ⟨⟨insert (x,y) P.s, P.c, P.fs.insert _, P.fc, Or.inr P.start,
    P.l.add h hy.mp hk, ?_⟩, y, ⟨subset_insert _ _, Subset.rfl⟩, Or.inl rfl, hn.1⟩
  rw [rev_insert]
  exact P.r.add (fun z hz ↦ hn.2 ⟨(z,y), hz, rfl⟩) hy.mpr hk'

private theorem add_point (P : Stage a b) (x : X) : ∃ (Q : Stage a b) (y : X),
    P ≤ Q ∧ (x, y) ∈ Q.s := by
  by_cases h : ∃ y, (x, y) ∈ P.s
  · obtain ⟨y, hy⟩ := h
    exact ⟨P, y, le_rfl, hy⟩
  push Not at h
  obtain ⟨Q, y, hq, hy, -⟩ := extend P x b h
  exact ⟨Q, y, hq, hy⟩

private theorem interval {r : ℝ} {p : ℝ → Prop} (hp : ∀ᶠ t in 𝓝 r, p t) :
    ∃ U : Set ℝ, stable U ∧ r ∈ U ∧ ∀ t ∈ U, p t := by
  let D := range (fun z : X × Bool ↦ z.1.proj z.2)
  have hd := (show D.Countable from countable_range _).dense_compl ℝ
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨l, hl, hl', hl''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  obtain ⟨u, hu, hu', hu''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r < r + δ by linarith))
  refine ⟨Ioo l u, ?_, ⟨hl'', hu'⟩, ?_⟩
  · intro x i
    rcases lt_or_gt_of_ne (show l ≠ x.proj i from
      fun he ↦ hl ⟨(x,i), he.symm⟩) with hlo | hlo
    · rcases lt_or_gt_of_ne (show u ≠ x.proj i from
        fun he ↦ hu ⟨(x,i), he.symm⟩) with hhi | hhi
      · filter_upwards [Ioi_mem_nhds hhi] with t ht
        exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.2)
          (fun h ↦ not_lt.mpr hhi.le h.2)
      · filter_upwards [Ioo_mem_nhds hlo hhi] with t ht
        exact iff_of_true ht ⟨hlo, hhi⟩
    · filter_upwards [Iio_mem_nhds hlo] with t ht
      exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.1)
        (fun h ↦ not_lt.mpr hlo.le h.1)
  · rintro t ⟨ht, ht'⟩
    apply h
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith

private structure Small (s : Set (X × X)) (c : Cuts) (x : X) (ε : ℝ) (U : Set ℝ) : Prop where
  loc : stable U
  here : ∀ i, x.proj i ∈ U
  avoid : ∀ {p q}, (p,q) ∈ s → ∀ i, p.proj i ∈ U → p = x
  bound : ∀ t ∈ U, ∃ i, |t - x.proj i| < ε ∧ cell c t (x.proj i)
  spare : ∀ i, ∃ (z : X) (j : Bool), z.proj j ∉ U ∧ cell c (x.proj i) (z.proj j)

private theorem make_small (P : Stage a b) (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, Small P.s P.c x ε U := by
  let F := insert x (Prod.fst '' P.s)
  have hf : F.Finite := (P.fs.image Prod.fst).insert _
  have fresh (i : Bool) : ∃ z : X, z ∉ F ∧ cell P.c (z.proj false) (x.proj i) := by
    obtain ⟨q, hq, hn⟩ := fresh_rat hf (near P x i)
    exact ⟨mk q 0 le_rfl, hn, by rwa [proj_of_y_eq_zero (by rfl)]⟩
  choose z hz hz' using fresh
  let G := (F ∪ range z) \ {x}
  have hg : G.Finite := (hf.union (finite_range z)).sdiff
  let A := (fun p : X × Bool ↦ p.1.proj p.2) '' (G ×ˢ univ)
  have ha : A.Finite := (hg.prod (finite_univ (α := Bool))).image _
  have hh (i : Bool) : x.proj i ∈ Aᶜ := by
    rintro ⟨⟨q,j⟩, hq, he⟩
    exact hq.1.2 (eq_of_proj_eq (p := q) (i := j) he)
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∉ A ∧
      |t - x.proj i| < ε ∧ cell P.c t (x.proj i) := by
    filter_upwards [ha.isClosed.isOpen_compl.mem_nhds (hh i), Metric.ball_mem_nhds _ hε,
      near P x i] with t ht ht' ht''
    exact ⟨ht, by simpa [Metric.mem_ball, Real.dist_eq] using ht', ht''⟩
  choose U hU hU' hU'' using fun i ↦ interval (nh i)
  let V := U false ∪ U true
  have av {q : X} (hq : q ∈ G) (j : Bool) : q.proj j ∉ V := by
    have hm : q.proj j ∈ A := ⟨(q,j), ⟨hq, trivial⟩, rfl⟩
    rintro (h | h)
    · exact (hU'' false _ h).1 hm
    · exact (hU'' true _ h).1 hm
  refine ⟨V, ?_, ?_, ?_, ?_, ?_⟩
  · intro p i
    filter_upwards [hU false p i, hU true p i] with t h0 h1
    exact or_congr h0 h1
  · rintro (_ | _)
    · exact Or.inl (hU' _)
    · exact Or.inr (hU' _)
  · intro p q hp i hi
    by_contra hn
    exact av (q := p) ⟨Or.inl (Or.inr ⟨(p,q), hp, rfl⟩), hn⟩ i hi
  · rintro t (ht | ht)
    · exact ⟨false, (hU'' _ _ ht).2⟩
    · exact ⟨true, (hU'' _ _ ht).2⟩
  · intro i
    have hn : z i ≠ x := fun he ↦ hz i (Or.inl he)
    exact ⟨z i, false, av ⟨Or.inr (mem_range_self i), hn⟩ false,
      fun R S h ↦ (hz' i R S h).symm⟩

private theorem Side.refine {s : Set (X × X)} {c : Cuts} {x y : X}
    {U V : Set ℝ} {ε : ℝ} (h : Side a s c) (h' : Side b (rev s) (rev c))
    (hm : (x, y) ∈ s) (hu : Small s c x ε U) (hv : Small (rev s) (rev c) y ε V) :
    Side a s (insert (U,V) c) := by
  refine ⟨h.single, h.axis, ?_, ?_, ?_⟩
  · intro R S hrs
    rcases hrs with he | hrs
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hu.loc
    exact h.loc hrs
  · intro p i
    by_cases hp : p.proj i ∈ U
    · obtain ⟨k, -, hk⟩ := hu.bound _ hp
      obtain ⟨j, hj⟩ := h.keep hm k
      refine ⟨y, j, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_true hp (hv.here j)
      exact (hk R S hrs).trans (hj R S hrs)
    obtain ⟨q, j, hj⟩ := h.full p i
    by_cases hq : q.proj j ∈ V
    · obtain ⟨k, -, hk⟩ := hv.bound _ hq
      obtain ⟨z, l, hl, hl'⟩ := hv.spare k
      refine ⟨z, l, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_false hp hl
      exact (hj R S hrs).trans ((hk S R hrs).trans (hl' S R hrs))
    refine ⟨q, j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact iff_of_false hp hq
    exact hj R S hrs
  · intro p q hp i
    obtain ⟨j, hj⟩ := h.keep hp i
    refine ⟨j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      constructor
      · intro hi
        obtain rfl := hu.avoid hp i hi
        rw [h.single hp hm]
        exact hv.here _
      · intro hj
        obtain rfl := hv.avoid (p := q) (q := p) hp j hj
        have heq : p = x := h'.single (x := q) hp hm
        rw [heq]
        exact hu.here _
    exact hj R S hrs

private def tight (x : X) (ε : ℝ) (U : Set ℝ) :=
  stable U ∧ (∀ i, x.proj i ∈ U) ∧ ∀ t ∈ U, ∃ i, |t - x.proj i| < ε

private theorem Small.tight {s : Set (X × X)} {c : Cuts} {x : X} {ε : ℝ} {U : Set ℝ}
    (h : Small s c x ε U) : tight x ε U := by
  refine ⟨h.loc, h.here, ?_⟩
  intro t ht
  obtain ⟨i, hi, -⟩ := h.bound t ht
  exact ⟨i, hi⟩

private def task (g : ℕ → X → X) (a b : X) (z : X × X × ℕ) : Order.Cofinal (Stage a b) where
  carrier := {P | (∃ x y, (x,y) ∈ P.s ∧ y ≠ g z.2.2 x) ∧ (∃ w, (w,z.2.1) ∈ P.s) ∧
    ∃ y U V, (z.1,y) ∈ P.s ∧ (U,V) ∈ P.c ∧
    tight z.1 ((z.2.2 : ℝ) + 1)⁻¹ U ∧ tight y ((z.2.2 : ℝ) + 1)⁻¹ V}
  isCofinal := by
    intro T
    obtain ⟨q, _, hq⟩ := fresh_rat (T.fs.image Prod.fst)
      (Eventually.of_forall (f := 𝓝 (0 : ℝ)) fun _ ↦ trivial)
    let x := mk q 0 le_rfl
    obtain ⟨P, v, ht, hpx, hvx⟩ := extend T x (g z.2.2 x)
      (fun u hu ↦ hq ⟨(x,u), hu, rfl⟩)
    obtain ⟨Q, w, hq, hw⟩ := add_point P.flip z.2.1
    obtain ⟨R, y, hr, hy⟩ := add_point Q.flip z.1
    have hε : 0 < ((z.2.2 : ℝ) + 1)⁻¹ := by positivity
    obtain ⟨U, hu⟩ := make_small R z.1 hε
    obtain ⟨V, hv⟩ := make_small R.flip y hε
    have hle : P ≤ Q.flip :=
      ⟨fun ⦃p⦄ hp ↦ hq.1 (show p.swap ∈ P.flip.s from hp),
       fun ⦃p⦄ hp ↦ hq.2 (show p.swap ∈ P.flip.c from hp)⟩
    refine ⟨⟨R.s, insert (U,V) R.c, R.fs, R.fc.insert _, R.start, R.l.refine R.r hy hu hv, ?_⟩,
      ⟨⟨x, v, hr.1 (hle.1 hpx), hvx⟩, ⟨w, hr.1 hw⟩, y, U, V, hy, Or.inl rfl, hu.tight, hv.tight⟩,
      ((ht.trans hle).trans hr).trans ⟨Subset.rfl, subset_insert _ _⟩⟩
    rw [rev_insert]
    exact R.flip.l.refine R.flip.r (x := y) (y := z.1) hy hv hu

private theorem continuous_match (f : X → X) (a : X)
    (h : ∀ x, ∀ ε : ℝ, 0 < ε → ∃ U V, tight x ε U ∧ tight (f x) ε V ∧
      ∀ p : X, p ≠ a → p.y = 0 → (p.x : ℝ) ∈ U → (f p).y = 0 ∧ ((f p).x : ℝ) ∈ V) :
    Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (hasBasis_nhds (f x)).tendsto_right_iff.mpr ?_
  intro ε hε
  obtain ⟨U, V, hu, hv, hm⟩ := h x ε hε
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∈ U :=
    (hu.1 x i).mono fun _ hi ↦ hi.mpr (hu.2.1 _)
  obtain ⟨d, hd, hs⟩ := Metric.eventually_nhds_iff.mp (nh false)
  obtain ⟨d', hd', hs'⟩ := Metric.eventually_nhds_iff.mp (nh true)
  have ht : ({a} \ {x} : Set X)ᶜ ∈ 𝓝 x :=
    ((finite_singleton a).sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [ht, (hasBasis_nhds x).mem_of_mem (lt_min hd hd')] with p hp hp'
  by_cases he : p = x
  · exact he.symm ▸ mem_nhd_self _ _
  have hne : p ≠ a := fun ha ↦ hp ⟨ha, he⟩
  obtain ⟨hy, i, hi⟩ := hp'.resolve_left he
  have hU : (p.x : ℝ) ∈ U := by
    cases i
    · apply hs
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).1
    · apply hs'
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).2
  obtain ⟨hy', hV⟩ := hm p hne hy hU
  exact Or.inr ⟨hy', hv.2.2 _ hV⟩

private theorem tight.mono {x : X} {δ ε : ℝ} {U : Set ℝ}
    (h : tight x δ U) (he : δ < ε) : tight x ε U := by
  refine ⟨h.1, h.2.1, fun t ht ↦ ?_⟩
  obtain ⟨i, hi⟩ := h.2.2 t ht
  exact ⟨i, hi.trans he⟩

private theorem avoiding (a b : X) (g : ℕ → X → X) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ n, ∃ x, e x ≠ g n x := by
  let : Encodable (X × X × ℕ) := Encodable.ofCountable _
  let I := Order.idealOfCofinals (seed a b) (task g a b)
  let R (x y : X) := ∃ P ∈ I, (x,y) ∈ P.s
  have tot (x : X) : ∃ y, R x y := by
    obtain ⟨P, ⟨-, -, y, _, _, hxy, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,0)
    exact ⟨y, P, hp, hxy⟩
  have unique {x y z : X} (h : R x y) (h' : R x z) : y = z := by
    obtain ⟨P, hp, hy⟩ := h
    obtain ⟨Q, hq, hz⟩ := h'
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    exact T.l.single (ht.1 hy) (ht'.1 hz)
  choose f hf using tot
  have bij : Function.Bijective f := by
    constructor
    · intro x y he
      obtain ⟨P, hp, hx⟩ := hf x
      obtain ⟨Q, hq, hy⟩ := hf y
      obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
      rw [he] at hx
      exact T.r.single (x := f y) (ht.1 hx) (ht'.1 hy)
    · intro y
      obtain ⟨P, ⟨-, ⟨x, hxy⟩, -⟩, hp⟩ :=
        Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,y,0)
      exact ⟨x, unique (hf x) ⟨P, hp, hxy⟩⟩
  let e := Equiv.ofBijective f bij
  have hr (x : X) : R x (e x) := hf x
  have hs (y : X) : R (e.symm y) y := by simpa using hr (e.symm y)
  have small (x : X) (ε : ℝ) (he : 0 < ε) :
      ∃ P ∈ I, ∃ U V, (U,V) ∈ P.c ∧ tight x ε U ∧ tight (e x) ε V := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    rw [one_div] at hn
    obtain ⟨P, ⟨-, -, y, U, V, hx, hc, hu, hv⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,n)
    rw [unique (hr x) ⟨P, hp, hx⟩]
    exact ⟨P, hp, U, V, hc, hu.mono hn, hv.mono hn⟩
  have ea : e a = b :=
    unique (hr a) ⟨seed a b, Order.mem_idealOfCofinals _ _, (seed a b).start⟩
  have avoid (n : ℕ) : ∃ x, e x ≠ g n x := by
    obtain ⟨P, ⟨⟨x, y, hxy, hn⟩, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,b,n)
    exact ⟨x, (unique (hr x) ⟨P, hp, hxy⟩).symm ▸ hn⟩
  refine ⟨⟨e, continuous_match e a ?_, continuous_match e.symm b ?_⟩, ea, avoid⟩
  · intro x ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small x ε he
    refine ⟨U, V, hu, hv, ?_⟩
    intro p hn hy hU
    obtain ⟨Q, hq, hyq⟩ := hr p
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hz := T.l.axis (ht'.1 hyq) hn hy
    obtain ⟨j, hj⟩ := T.l.keep (ht'.1 hyq) false
    have hm := hj U V (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hm
    exact ⟨hz, hm.mp hU⟩
  · intro y ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small (e.symm y) ε he
    rw [e.apply_symm_apply] at hv
    refine ⟨V, U, hv, hu, ?_⟩
    intro q hn hy hV
    obtain ⟨Q, hq, hyq⟩ := hs q
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hm : (q,e.symm q) ∈ rev T.s := ht'.1 hyq
    have hz := T.r.axis hm hn hy
    obtain ⟨j, hj⟩ := T.r.keep hm false
    have hk := hj V U (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hk
    exact ⟨hz, hk.mp hV⟩

/-- Any two points of the irrational slope space are related by a homeomorphism,
even if exactly one of them belongs to the axis. -/
theorem homogeneous : HomogeneousSpace X := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he, -⟩ := avoiding a b fun _ ↦ id
  exact ⟨e, he⟩

/-- A further point can be matched to diagonalise against each prescribed map. -/
theorem many_endomorphisms : ¬CountableEndomorphisms X := by
  intro h
  have := h.out
  have : Nonempty C(X, X) := ⟨ContinuousMap.id _⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat C(X, X)
  obtain ⟨e, _, he⟩ := avoiding top top (fun n ↦ g n)
  obtain ⟨n, hn⟩ := hg e.toContinuousMap
  obtain ⟨x, hx⟩ := he n
  exact hx (DFunLike.congr_fun hn x).symm

end IrrationalSlope

end TopologyByExample
