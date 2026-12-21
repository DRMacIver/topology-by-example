/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.LongRationalRay
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Basic

/-!
# The finite-history ray

Use the strict upper cones of a tree of finitely supported rational histories.
The countable tree has a proper dense subset and therefore fails countable dense
homogeneity. The tests on two different branches at each node still force the
stabilizer to be open in the compact-open topology.

Adapted from David R. MacIver's CountableActionsTree, CountableActionsTreeMotions
and CountableActionsTreeGroup, written with Codex.
This adaptation was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
The extraction and the proofs of connectedness, noncompactness and the fixed-point-free
translation were written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteHistoryRay

/-- A bounded history with a specified height. -/
structure Space (L : Type) [LinearOrder L] where
  /-- Height of this node. -/
  ht : L
  /-- Values of the history, padded with zeros. -/
  hist : L → ℚ
  /-- Padding past the end of the history. -/
  stop : ∀ i, ht ≤ i → hist i = 0
  /-- Histories are eventually zero towards the root. -/
  start : ∃ b, ∀ i < b, hist i = 0
  /-- Only finitely many nonzero marks occur. -/
  fin : (support hist).Finite

variable {L : Type} [LinearOrder L]

/-- A point of the common zero branch. -/
def root (t : L) : Space L :=
  ⟨t, fun _ ↦ 0, fun _ _ ↦ rfl, ⟨t, fun _ _ ↦ rfl⟩, by simp [support]⟩

instance [Nonempty L] : Nonempty (Space L) := ⟨root (Classical.arbitrary L)⟩

@[ext] theorem ext {x y : Space L} (h : x.ht = y.ht)
    (he : ∀ i < x.ht, x.hist i = y.hist i) : x = y := by
  have hh : x.hist = y.hist := by
    funext i
    rcases lt_or_ge i x.ht with hi | hi
    · exact he _ hi
    rw [x.stop _ hi, y.stop _ (h ▸ hi)]
  cases x; cases y; congr

instance : PartialOrder (Space L) where
  le x y := x.ht ≤ y.ht ∧ ∀ i < x.ht, x.hist i = y.hist i
  le_refl _ := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, fun i hi ↦
    (h.2 i hi).trans (k.2 i (hi.trans_le h.1))⟩
  le_antisymm _ _ h k := ext (le_antisymm h.1 k.1) h.2

theorem lt_iff {x y : Space L} :
    x < y ↔ x.ht < y.ht ∧ ∀ i < x.ht, x.hist i = y.hist i := by
  constructor
  · intro h
    exact ⟨h.le.1.lt_of_ne (fun he ↦ h.ne (ext he h.le.2)), h.le.2⟩
  rintro ⟨ht, h⟩
  exact lt_of_le_of_ne ⟨ht.le, h⟩ (fun he ↦ ht.ne (congrArg Space.ht he))

theorem chain {x y z : Space L} (hx : x ≤ z) (hy : y ≤ z) (h : x.ht ≤ y.ht) :
    x ≤ y := ⟨h, fun _ hi ↦ (hx.2 _ hi).trans (hy.2 _ (hi.trans_le h)).symm⟩

open Classical in
/-- Truncate a history at an earlier height. -/
def cut (x : Space L) (t : L) : Space L where
  ht := t
  hist i := if i < t then x.hist i else 0
  stop _ h := ite_eq_right (not_lt.mpr h)
  start := by
    obtain ⟨b, hb⟩ := x.start
    exact ⟨b, fun i hi ↦ by simp [hb i hi]⟩
  fin := x.fin.subset fun i hi hz ↦ hi (by simp [show x.hist i = 0 from hz])

theorem cut_lt (x : Space L) {t : L} (h : t < x.ht) : cut x t < x :=
  lt_iff.mpr ⟨h, fun _ hi ↦ ite_eq_left hi⟩

section

variable [DenselyOrdered L] [NoMinOrder L]

omit [DenselyOrdered L] in
theorem below (x : Space L) : ∃ y, y < x := by
  obtain ⟨a, ha⟩ := exists_lt x.ht
  exact ⟨_, cut_lt x ha⟩

instance : TopologicalSpace (Space L) where
  IsOpen U := ∀ x ∈ U, ∃ a, a < x ∧ Ioi a ⊆ U
  isOpen_univ x _ := (below x).imp fun a ha ↦ ⟨ha, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨a, ha, hs⟩ := hu x hx.1
    obtain ⟨b, hb, ht⟩ := hv x hx.2
    rcases le_total a.ht b.ht with h | h
    · exact ⟨b, hb, subset_inter ((Ioi_subset_Ioi (chain ha.le hb.le h)).trans hs) ht⟩
    exact ⟨a, ha, subset_inter hs ((Ioi_subset_Ioi (chain hb.le ha.le h)).trans ht)⟩
  isOpen_sUnion S ho x hx := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := ho U hu x h
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

omit [DenselyOrdered L] in
theorem basis {U : Set (Space L)} (hu : IsOpen U) {x : Space L} (hx : x ∈ U) :
    ∃ a, a < x ∧ Ioi a ⊆ U := hu x hx

theorem open_cone (x : Space L) : IsOpen (Ioi x) := by
  intro z h
  obtain ⟨t, ht, ht'⟩ := exists_between (lt_iff.mp h).1
  exact ⟨_, cut_lt z ht', Ioi_subset_Ioi (chain (show x < z from h).le (cut_lt z ht').le ht.le)⟩

theorem spec {x y : Space L} : y ⤳ x ↔ x ≤ y := by
  constructor
  · intro h
    have hm (t : L) (ht : t < x.ht) : cut x t < y :=
      h.mem_open (open_cone _) (cut_lt x ht)
    constructor
    · by_contra! ha
      obtain ⟨t, ht, ht'⟩ := exists_between ha
      exact ht.asymm (lt_iff.mp (hm t ht')).1
    intro i hi
    obtain ⟨t, ht, ht'⟩ := exists_between hi
    exact (ite_eq_left ht).symm.trans ((hm t ht').le.2 i ht)
  intro h
  apply specializes_iff_forall_open.mpr
  intro U hu hx
  obtain ⟨a, ha, hs⟩ := basis hu hx
  exact hs (ha.trans_le h)

instance : T0Space (Space L) :=
  ⟨fun _ _ h ↦ le_antisymm (spec.mp h.symm.specializes) (spec.mp h.specializes)⟩

theorem mono (g : Space L ≃ₜ Space L) : Monotone g :=
  fun _ _ h ↦ spec.mp ((spec.mpr h).map g.continuous)

theorem not_t1 [Nonempty L] : ¬T1Space (Space L) := by
  intro h
  let x := Classical.arbitrary (Space L)
  obtain ⟨y, hy⟩ := below x
  exact hy.ne' (specializes_iff_eq.mp (spec.mpr hy.le))

omit [DenselyOrdered L] [NoMinOrder L] in
private theorem common (x : Space L) : ∃ b, ∀ t ≤ b, root t ≤ x := by
  obtain ⟨b, hb⟩ := x.start
  exact ⟨min b x.ht, fun _ ht ↦ ⟨ht.trans (min_le_right _ _),
    fun i hi ↦ (hb i (hi.trans_le (ht.trans (min_le_left _ _)))).symm⟩⟩

/-- A common ancestor of two points cannot be separated from either by a clopen set. -/
theorem connected : PreconnectedSpace (Space L) := by
  constructor
  rintro U V hu hv hcover ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨b, hb⟩ := common x
  obtain ⟨c, hc⟩ := common y
  rcases hcover (mem_univ (root (min b c))) with h | h
  · exact ⟨y, trivial, (spec.mpr (hc _ (min_le_right b c))).mem_open hu h, hy⟩
  exact ⟨x, trivial, hx, (spec.mpr (hb _ (min_le_left b c))).mem_open hv h⟩

/-- No finite family of strict cones covers points of arbitrarily small height. -/
theorem noncompact [Nonempty L] : ¬CompactSpace (Space L) := by
  intro h
  have hcov : (univ : Set (Space L)) ⊆ ⋃ x, Ioi x := fun z _ ↦
    mem_iUnion.mpr (below z)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover Ioi open_cone hcov
  obtain ⟨b, hb⟩ := (s.finite_toSet.image Space.ht).bddBelow
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hs (mem_univ (root b)))
  obtain ⟨hxs, hlt⟩ := mem_iUnion.mp hx
  exact (lt_iff.mp hlt).1.not_ge (hb (mem_image_of_mem Space.ht hxs))

end

theorem fork [NoMaxOrder L] (x : Space L) (r : ℚ) :
    ∃ y, x < y ∧ y.hist x.ht = r := by
  obtain ⟨t, ht⟩ := exists_gt x.ht
  let y : Space L :=
    { ht := t
      hist := update x.hist x.ht r
      stop := fun i hi ↦ (update_of_ne (ht.trans_le hi).ne' _ _).trans
        (x.stop i (ht.le.trans hi))
      start := by
        obtain ⟨b, hb⟩ := x.start
        refine ⟨min b x.ht, fun i hi ↦ ?_⟩
        rw [update_of_ne (hi.trans_le (min_le_right _ _)).ne]
        exact hb i (hi.trans_le (min_le_left _ _))
      fin := by
        apply (x.fin.insert x.ht).subset
        intro i hi
        by_cases h : i = x.ht
        · exact Or.inl h
        exact Or.inr (fun hz ↦ hi ((update_of_ne h _ _).trans hz)) }
  exact ⟨y, lt_iff.mpr ⟨ht, fun _ hi ↦ (update_of_ne hi.ne _ _).symm⟩, update_self ..⟩

/-- Reparametrise the history and its endpoint. -/
def scale (e : L ≃o L) (x : Space L) : Space L where
  ht := e x.ht
  hist i := x.hist (e.symm i)
  stop _ h := x.stop _ (e.le_symm_apply.mpr h)
  start := by
    obtain ⟨b, hb⟩ := x.start
    exact ⟨e b, fun _ hi ↦ hb _ (e.symm_apply_lt.mpr hi)⟩
  fin := (x.fin.image e).subset fun i hi ↦ ⟨e.symm i, hi, e.apply_symm_apply i⟩

theorem scale_mono (e : L ≃o L) : Monotone (scale e) :=
  fun _ _ h ↦ ⟨e.monotone h.1, fun _ hi ↦ h.2 _ (e.symm_apply_lt.mpr hi)⟩

theorem scale_inverse (e : L ≃o L) : LeftInverse (scale e.symm) (scale e) :=
  fun x ↦ ext (e.symm_apply_apply _) fun i _ ↦ congrArg x.hist (e.symm_apply_apply i)

/-- A change of height order acts on the entire tree. -/
def rescale (e : L ≃o L) : Space L ≃o Space L where
  toFun := scale e
  invFun := scale e.symm
  left_inv := scale_inverse e
  right_inv := scale_inverse e.symm
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ scale_mono e h⟩
    have H := scale_mono e.symm (show scale e x ≤ scale e y from h)
    rwa [scale_inverse e x, scale_inverse e y] at H

/-- Add the same function along each history, starting at b. -/
def adjust (b : L) (d : L →₀ ℚ) (x : Space L) : Space L where
  ht := x.ht
  hist i := if b ≤ i ∧ i < x.ht then x.hist i + d i else x.hist i
  stop i hi := by simp [not_lt.mpr hi, x.stop i hi]
  start := by
    obtain ⟨a, ha⟩ := x.start
    refine ⟨min a b, fun i hi ↦ ?_⟩
    rw [ite_eq_right (fun h ↦ (hi.trans_le (min_le_right a b)).not_ge h.1)]
    exact ha _ (hi.trans_le (min_le_left a b))
  fin := by
    apply (x.fin.union d.support.finite_toSet).subset
    intro i hi
    by_contra h
    have hx : x.hist i = 0 := not_ne_iff.mp fun hn ↦ h (Or.inl hn)
    have hd : d i = 0 := Finsupp.notMem_support_iff.mp fun hn ↦ h (Or.inr hn)
    exact hi (by simp [hx, hd])

theorem adjust_mono (b : L) (d : L →₀ ℚ) : Monotone (adjust b d) := by
  intro x y h
  refine ⟨h.1, fun i hi ↦ ?_⟩
  change i < x.ht at hi
  simp [adjust, hi, hi.trans_le h.1, h.2 i hi]

theorem adjust_inverse (b : L) (d : L →₀ ℚ) : LeftInverse (adjust b (-d)) (adjust b d) := by
  intro x
  refine ext rfl fun i hi ↦ ?_
  change i < x.ht at hi
  by_cases h : b ≤ i <;> simp [adjust, hi, h]

/-- The tree automorphism obtained by translating histories. -/
def translate (b : L) (d : L →₀ ℚ) : Space L ≃o Space L where
  toFun := adjust b d
  invFun := adjust b (-d)
  left_inv := adjust_inverse b d
  right_inv := fun x ↦ by simpa only [neg_neg] using adjust_inverse b (-d) x
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ adjust_mono b d h⟩
    have H := adjust_mono b (-d) (show adjust b d x ≤ adjust b d y from h)
    rwa [adjust_inverse b d x, adjust_inverse b d y] at H

/-- Keep the action in just one cone. -/
def inside (a : Space L) (f : Space L ≃o Space L) (x : Space L) : Space L :=
  open Classical in if a < x then f x else x

theorem inside_mono {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    Monotone (inside a f) := by
  intro x y h
  by_cases hx : a < x
  · simpa only [inside, ite_eq_left hx, ite_eq_left (hx.trans_le h)] using f.monotone h
  by_cases hy : a < y
  · have ht : x.ht ≤ a.ht := le_of_not_gt fun ht ↦ hx
      (lt_of_le_of_ne (chain hy.le h ht.le) (fun he ↦ ht.ne (congrArg Space.ht he)))
    have h' := chain h hy.le ht
    simpa only [inside, ite_eq_right hx, ite_eq_left hy] using
      h'.trans (ha ▸ f.monotone hy.le : a ≤ f y)
  simpa only [inside, ite_eq_right hx, ite_eq_right hy] using h

theorem inside_inverse {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    LeftInverse (inside a f.symm) (inside a f) := by
  intro x
  by_cases hx : a < x
  · have hi : a < f x := ha ▸ f.strictMono hx
    rw [show inside a f x = f x from ite_eq_left hx, inside, ite_eq_left hi, f.symm_apply_apply]
  rw [show inside a f x = x from ite_eq_right hx, inside, ite_eq_right hx]

/-- A symmetry supported above a. -/
def localise {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    Space L ≃o Space L where
  toFun := inside a f
  invFun := inside a f.symm
  left_inv := inside_inverse ha
  right_inv := inside_inverse (f.symm_apply_eq.mpr ha.symm)
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ inside_mono ha h⟩
    have H := inside_mono (f.symm_apply_eq.mpr ha.symm)
      (show inside a f x ≤ inside a f y from h)
    rwa [inside_inverse ha x, inside_inverse ha y] at H

section

variable [DenselyOrdered L] [NoMinOrder L]

omit [DenselyOrdered L] in
theorem continuous_iso (e : Space L ≃o Space L) : Continuous e := by
  apply continuous_def.mpr
  intro U hu x hx
  obtain ⟨a, ha, hs⟩ := basis hu (show e x ∈ U from hx)
  exact ⟨e.symm a, e.symm_apply_lt.mpr ha, fun _ h ↦ hs (e.symm_apply_lt.mp h)⟩

/-- Every order automorphism is a homeomorphism. -/
def act (e : Space L ≃o Space L) : Space L ≃ₜ Space L :=
  ⟨e.toEquiv, continuous_iso e, continuous_iso e.symm⟩

variable [NoMaxOrder L]

omit [NoMinOrder L] in
private theorem heights (hc : ∀ a b : L, (Ioo a b).Countable) {a p q : L}
    (hp : a < p) (hq : a < q) :
    ∃ e : L ≃o L, e p = q ∧ ∀ i ≤ a, e i = i := by
  classical
  obtain ⟨b, hb⟩ := exists_gt (max p q)
  have hpb : p ∈ Ioo a b := ⟨hp, (le_max_left _ _).trans_lt hb⟩
  have hqb : q ∈ Ioo a b := ⟨hq, (le_max_right _ _).trans_lt hb⟩
  have : Countable (Ioo a b) := (hc a b).to_subtype
  have : Nonempty (Ioo a b) := ⟨⟨p, hpb⟩⟩
  let e := (Order.iso_of_countable_dense (Ioo a b) ℚ).some
  let g := e.trans ((OrderIso.addRight (e ⟨q, hqb⟩ - e ⟨p, hpb⟩)).trans e.symm)
  have hg : g ⟨p, hpb⟩ = ⟨q, hqb⟩ := by simp [g]
  let f := Equiv.Perm.ofSubtype g.toEquiv
  have inB (i) (h : i ∈ Ioo a b) : f i = g ⟨i, h⟩ := Equiv.Perm.ofSubtype_apply_of_mem _ h
  have outB (i) (h : i ∉ Ioo a b) : f i = i := Equiv.Perm.ofSubtype_apply_of_not_mem _ h
  have hmono : StrictMono f := by
    intro u v huv
    by_cases h : u ∈ Ioo a b
    · rw [inB u h]
      by_cases k : v ∈ Ioo a b
      · rw [inB v k]
        exact g.strictMono (show (⟨u, h⟩ : Ioo a b) < ⟨v, k⟩ from huv)
      rw [outB v k]
      exact (g ⟨u, h⟩).property.2.trans_le (le_of_not_gt fun hv ↦ k ⟨h.1.trans huv, hv⟩)
    rw [outB u h]
    by_cases k : v ∈ Ioo a b
    · rw [inB v k]
      exact (le_of_not_gt fun hu ↦ h ⟨hu, huv.trans k.2⟩).trans_lt (g ⟨v, k⟩).property.1
    rwa [outB v k]
  exact ⟨⟨f, hmono.le_iff_le⟩, (inB p hpb).trans (congrArg Subtype.val hg),
    fun i hi ↦ outB i fun h ↦ hi.not_gt h.1⟩

theorem slh (hc : ∀ a b : L, (Ioo a b).Countable) :
    StronglyLocallyHomogeneousSpace (Space L) := by
  classical
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨a, ha, hs⟩ := basis hu hx
  refine ⟨Ioi a, open_cone _, ha, hs, fun p hp q hq ↦ ?_⟩
  obtain ⟨e, he, hfix⟩ := heights hc (lt_iff.mp hp).1 (lt_iff.mp hq).1
  have hroot : rescale e a = a := by
    refine ext (hfix _ le_rfl) fun i hi ↦ ?_
    exact congrArg a.hist (e.symm_apply_eq.mpr (hfix _ (hi.le.trans_eq (hfix _ le_rfl))).symm)
  let d := Finsupp.ofSupportFinite q.hist q.fin -
    Finsupp.ofSupportFinite (rescale e p).hist (rescale e p).fin
  let f := (rescale e).trans (translate a.ht d)
  have fa : f a = a := by
    change adjust a.ht d (rescale e a) = _
    rw [hroot]
    refine ext rfl fun i hi ↦ ?_
    exact ite_eq_right fun h ↦ (show i < a.ht from hi).not_ge h.1
  have fp : f p = q := by
    change adjust a.ht d (rescale e p) = q
    refine ext he fun i hi ↦ ?_
    change i < (rescale e p).ht at hi
    by_cases hm : a.ht ≤ i
    · rw [show (adjust a.ht d (rescale e p)).hist i = _ from ite_eq_left ⟨hm, hi⟩]
      exact add_sub_cancel _ _
    have hpp : a < rescale e p := hroot ▸ (rescale e).strictMono (show a < p from hp)
    have ht : i < a.ht := lt_of_not_ge hm
    exact (ite_eq_right (fun h ↦ hm h.1)).trans
      ((hpp.le.2 _ ht).symm.trans ((show a < q from hq).le.2 _ ht))
  refine ⟨act (localise fa), ?_, fun z hz ↦ ?_⟩
  · exact (show inside a f p = f p from ite_eq_left hp).trans fp
  exact ite_eq_right hz

end

private theorem branch {x y z u v w : Space L} (hy : x < y) (hz : x < z)
    (hd : y.hist x.ht ≠ z.hist x.ht) (hu : y < u) (hv : z < v)
    (hw : w ≤ u) (hw' : w ≤ v) : w ≤ x := by
  apply chain hw (hy.trans hu).le
  by_contra! h
  apply hd
  exact (hu.le.2 _ (lt_iff.mp hy).1).trans (((hw.2 _ h).symm.trans (hw'.2 _ h)).trans
    (hv.le.2 _ (lt_iff.mp hz).1).symm)

variable [DenselyOrdered L] [NoMinOrder L]

private theorem fixes {x y z u v : Space L} (hy : x < y) (hz : x < z)
    (hd : y.hist x.ht ≠ z.hist x.ht) (hu : y < u) (hv : z < v)
    (f : Space L ≃ₜ Space L) (hu' : y < f u) (hv' : z < f v) : f x = x := by
  apply le_antisymm
  · exact branch hy hz hd hu' hv' (mono f (hy.trans hu).le) (mono f (hz.trans hv).le)
  have hm (a : Space L) (ha : x ≤ f a) : f.symm x ≤ a := by
    simpa only [Homeomorph.symm_apply_apply] using mono f.symm ha
  have hb := branch hy hz hd hu hv (hm u (hy.trans hu').le) (hm v (hz.trans hv').le)
  simpa only [Homeomorph.apply_symm_apply] using mono f hb

variable [NoMaxOrder L]

/-- Give the homeomorphism group the compact-open topology. -/
local instance : TopologicalSpace (Space L ≃ₜ Space L) := compactOpenHomeoTopology _

theorem eventually_equal (g : Space L ≃ₜ Space L) (x : Space L) :
    ∀ᶠ f : Space L ≃ₜ Space L in 𝓝 g, f x = g x := by
  have test (a b : Space L) (h : a < b) :
      ∀ᶠ f : Space L ≃ₜ Space L in 𝓝 g, a < g.symm (f b) := by
    have ev : Continuous (fun f : Space L ≃ₜ Space L ↦ f b) :=
      (continuous_eval_const (F := C(Space L, Space L)) b).comp
        (show Continuous (Homeomorph.toContinuousMap : (Space L ≃ₜ Space L) → C(_, _)) from
          continuous_induced_dom)
    exact ((open_cone a).preimage (g.symm.continuous.comp ev)).mem_nhds
      (show a < g.symm (g b) by rwa [g.symm_apply_apply])
  obtain ⟨y, hy, hy'⟩ := fork x 0
  obtain ⟨z, hz, hz'⟩ := fork x 1
  obtain ⟨u, hu, -⟩ := fork y 0
  obtain ⟨v, hv, -⟩ := fork z 0
  filter_upwards [test y u hu, test z v hv] with f hf hf'
  exact g.symm_apply_eq.mp (fixes hy hz (by rw [hy', hz']; exact zero_ne_one)
    hu hv (f.trans g.symm) hf hf')

omit [NoMaxOrder L] in
private theorem continuous_of_agreement {Y : Type} [TopologicalSpace Y]
    {g : Y → Space L ≃ₜ Space L}
    (h : ∀ y x, ∀ᶠ z in 𝓝 y, g z x = g y x) : Continuous g := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hk
  let A := (g y) ⁻¹' U
  have ha : IsOpen A := hu.preimage (g y).continuous
  have cov : K ⊆ ⋃ a : A, Ioi a.val := by
    intro x hx
    obtain ⟨a, ha', hsub⟩ := basis ha (show x ∈ A from hk hx)
    have hab : ∃ v, v ∈ A ∧ v < x := by
      obtain ⟨t, ht, ht'⟩ := exists_between (lt_iff.mp ha').1
      have hle := chain ha'.le (cut_lt x ht').le ht.le
      exact ⟨cut x t, hsub (lt_of_le_of_ne hle (fun e ↦ ht.ne (congrArg Space.ht e))),
        cut_lt x ht'⟩
    obtain ⟨v, hv, hlt⟩ := hab
    exact mem_iUnion.mpr ⟨⟨v, hv⟩, hlt⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover _ (fun a : A ↦ open_cone a.val) cov
  filter_upwards [(eventually_all_finite s.finite_toSet).mpr
    (fun a _ ↦ h y a.val)] with z hz
  intro x hx
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨has, hax⟩ := mem_iUnion.mp ha
  have ht : g z a.val ∈ U := (hz a has).symm ▸ a.property
  exact (spec.mpr (mono (g z) (show a.val < x from hax).le)).mem_open hu ht

theorem compactOpen : CompactOpenHomeoGroup (Space L) := by
  constructor
  · apply continuous_of_agreement
    intro p x
    filter_upwards [continuous_fst.continuousAt.tendsto (eventually_equal p.1 x),
      continuous_snd.continuousAt.tendsto (eventually_equal p.2 (p.1 x))] with q hq ht
    change q.2 (q.1 x) = p.2 (p.1 x)
    rw [show q.1 x = p.1 x from hq]
    exact ht
  apply continuous_of_agreement
  intro g x
  filter_upwards [eventually_equal g (g.symm x)] with f hf
  exact f.symm_apply_eq.mpr (by simpa only [g.apply_symm_apply] using hf.symm)

/-- Finite supports keep the rational-height tree countable. -/
instance : Countable (Space ℚ) := by
  let c : Space ℚ → ℚ × (ℚ →₀ ℚ) := fun x ↦ (x.ht, Finsupp.ofSupportFinite x.hist x.fin)
  apply Function.Injective.countable (f := c)
  intro x y h
  exact ext (congrArg Prod.fst h) fun i _ ↦ congrArg (fun z : ℚ × (ℚ →₀ ℚ) ↦ z.2 i) h

/-- Removing a node leaves a proper countable dense subset. -/
theorem not_cdh : ¬ CountableDenseHomogeneousSpace (Space ℚ) := by
  intro h
  let a := root (0 : ℚ)
  have hd : Dense ({a}ᶜ : Set (Space ℚ)) := by
    intro x
    obtain ⟨y, hy, -⟩ := fork a 0
    by_cases hx : x = a
    · subst x
      exact closure_mono (singleton_subset_iff.mpr hy.ne') (spec.mpr hy.le).mem_closure
    exact subset_closure hx
  obtain ⟨g, hg⟩ := h.out univ {a}ᶜ (to_countable _) dense_univ (to_countable _) hd
  have hm : a ∈ g '' univ := ⟨g.symm a, trivial, g.apply_symm_apply a⟩
  exact (show a ∈ ({a}ᶜ : Set (Space ℚ)) from hg ▸ hm) rfl

/-- On rational heights there are supported motions in every strict cone. -/
theorem rational_slh : StronglyLocallyHomogeneousSpace (Space ℚ) :=
  slh fun _ _ ↦ to_countable _

/-- Translating all rational heights by one gives a fixed-point-free homeomorphism. -/
theorem free : ¬HomeomorphismFixedPointProperty (Space ℚ) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (act (rescale (OrderIso.addRight (1 : ℚ))))
  have hht : x.ht + 1 = x.ht := congrArg Space.ht hx
  exact one_ne_zero (add_eq_left.mp hht)

end TopologyByExample.FiniteHistoryRay
