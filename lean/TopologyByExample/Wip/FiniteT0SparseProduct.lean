/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0FastProductLayers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sparse rigid semiregular products

Over each maximal point of the second factor add a leaf at every nonmaximal
level point of the first factor. Now the maximal upper bounds detect both
coordinates. To remove the remaining symmetries, choose just one nonmaximal
point of the second factor and add a leaf above one point of each pair in
that fibre. An automorphism can only exchange the two points at a given
level, and its choice is constant along chains of comparable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open FiniteT0 Rigidify Decoration Pi1Cert.Examples

variable {A Y : Type} [PartialOrder A] [PartialOrder Y]

/-- The anchors over maxima separate the first coordinates. The selected
half of the fibre over `p` breaks the level symmetries. -/
@[expose] def anchors (p : Y) (choose : A → Bool) : Set (A × Y) :=
  {x | (¬ IsMax x.1 ∧ IsMax x.2) ∨ (x.2 = p ∧ choose x.1 = true)}

/-- An old product maximum remains maximal because no leaf is attached there. -/
theorem oldMax {p : Y} (hp : ¬ IsMax p) {choose : A → Bool}
    {x : A × Y} (hx : IsMax x) :
    IsMax (of x : Decoration (A × Y) (anchors p choose)) := by
  rintro (y | t) h
  · exact of_le_of.mpr (hx (of_le_of.mp h))
  · obtain ⟨ma, my⟩ := Prod.isMax_iff.mp (hx.mono (of_le_top.mp h))
    exact (t.property.elim (fun e ↦ e.1 ma) (fun e ↦ hp (e.1 ▸ my))).elim

variable [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite A] [Finite Y]

private theorem sparseSemi (hs : SemiregularSpace Y) {p : Y} (hp : ¬ IsMax p)
    (choose : A → Bool) : SemiregularSpace (Decoration (A × Y) (anchors p choose)) := by
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro x y h
  have great {z} (hz : IsMax z) (hy : y ≤ z) : x ≤ z := by
    obtain ⟨w, hw, hw'⟩ := h _ hy
    exact hw.trans (hz hw')
  cases y with
  | top t => exact great (isMax_top t) le_rfl
  | of q =>
    obtain ⟨m, qm, hm⟩ := Finite.exists_le_maximal (p := fun _ : A × Y ↦ True)
      (a := q) trivial
    have mx : IsMax m := fun _ he ↦ hm.2 trivial he
    have xm := great (oldMax hp mx) (of_le_of.mpr qm)
    cases x with
    | top t => exact (not_top_le_of t m xm).elim
    | of r =>
      have below (n : Y) (qn : q.2 ≤ n) (hn : IsMax n) : r ≤ (q.1, n) := by
        have le : q ≤ (q.1, n) := ⟨le_rfl, qn⟩
        by_cases ha : IsMax q.1
        · exact of_le_of.mp (great (oldMax hp (Prod.isMax_iff.mpr ⟨ha, hn⟩))
            (of_le_of.mpr le))
        · let t : anchors p choose := ⟨(q.1, n), Or.inl ⟨ha, hn⟩⟩
          exact of_le_top.mp (great (isMax_top t) (of_le_top.mpr le))
      refine of_le_of.mpr ⟨(below m.2 qm.2 (Prod.isMax_iff.mp mx).2).1, ?_⟩
      apply semiregularSpace_iff_common_upper_bounds.mp hs
      intro z hz
      obtain ⟨n, zn, hn⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := z) trivial
      exact ⟨n, (below n (hz.trans zn) (fun _ he ↦ hn.2 trivial he)).2, zn⟩

variable {F : Frame A}

private theorem fixedOnProduct (l : Layers F) (hs : SemiregularSpace Y) (hr : OrderRigid Y)
    (hc : PreconnectedSpace Y) {p : Y} (hp : ¬ IsMax p) {choose : A → Bool}
    (swap : ∀ a, choose (F.swap a) = true ↔ choose a ≠ true)
    {f : Equiv.Perm (A × Y)} (hf : PreservesOrder f)
    (keep : ∀ x, f x ∈ anchors p choose ↔ x ∈ anchors p choose) (a : A) (y : Y) :
    f (a, y) = (a, y) := by
  have orbit (u : Y) : f (a, u) = (a, u) ∨ f (a, u) = (F.swap a, u) :=
    by simpa only [marking_e] using (marking l hs hr).orbit f hf (by simp) (a, u)
  have fixed : f (a, p) = (a, p) := by
    rcases orbit p with h | h
    · exact h
    have h' := keep (a, p)
    rw [h] at h'
    simp only [anchors, Set.mem_ofPred_eq, hp, and_false, false_or, eq_self, true_and, swap] at h'
    exact (not_iff_self h').elim
  have rel (u v : Y) (le : u ≤ v) : (f (a, u)).1 = (f (a, v)).1 := by
    have cmp := ((hf (a, u) (a, v)).mpr ⟨le_rfl, le⟩).1
    rcases orbit u with hu | hu <;> rcases orbit v with hv | hv <;>
      rw [hu, hv] at cmp ⊢
    · exact le_antisymm cmp ((F.order (F.swap a) a).mp (by rw [F.twice]; exact cmp))
    · exact le_antisymm cmp ((F.order a (F.swap a)).mp (by rw [F.twice]; exact cmp))
  have same (u v : Y) (path : Relation.EqvGen (· ≤ ·) u v) :
      (f (a, u)).1 = (f (a, v)).1 := by
    induction path with
    | rel u v le => exact rel u v le
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih jh => exact ih.trans jh
  refine Prod.ext ((same y p (preconnectedSpace_iff_comparability.mp hc y p)).trans
    (show (f (a, p)).1 = a from congrArg Prod.fst fixed)) ?_
  rcases orbit y with h | h <;> rw [h]

private theorem sparseRigid (l : Layers F) (hs : SemiregularSpace Y) (hr : OrderRigid Y)
    (hc : PreconnectedSpace Y) {p : Y} (hp : ¬ IsMax p) {choose : A → Bool}
    (swap : ∀ a, choose (F.swap a) = true ↔ choose a ≠ true) :
    OrderRigid (Decoration (A × Y) (anchors p choose)) := by
  intro e he x
  obtain ⟨f, hf, ho, keep⟩ := Rigidify.restrict (semi_old (noBeat l)) he
  have fixed (z : A × Y) : f z = z :=
    fixedOnProduct l hs hr hc hp swap hf keep z.1 z.2
  cases x with
  | of z => rw [ho, fixed]
  | top t =>
    obtain ⟨u, hu, h⟩ := leaves he hf ho t
    exact hu.trans (congrArg top (Subtype.ext (h.symm.trans (fixed _))))

/-- Find the first nonmaximal point in the enumeration. -/
@[expose] def anchorPoint (y : Model) (nn : ¬ NormalSpace y.carrier) :
    {p : y.carrier // ¬ IsMax p} := by
  let test (x : y.carrier) := @decide (¬ IsMax x) (@instDecidableNot _ (y.maxDec x))
  match h : y.points.find? test with
  | some p =>
    letI := y.maxDec p
    have yes := List.find?_some h
    exact ⟨p, of_decide_eq_true yes⟩
  | none =>
    have mx (x : y.carrier) : IsMax x := by
      let := y.maxDec x
      by_contra hn
      exact List.find?_eq_none.mp h x (y.complete x) (decide_eq_true hn)
    exact (nn (normalSpace_iff_unique_minimum_below.mpr fun _ a b _ _ ha hb ↦
      ((mx a).eq_of_le ha).trans ((mx b).eq_of_le hb).symm)).elim

/-- Attach one leaf at each anchor of the enumerated product. -/
@[expose] def sparseProduct (a y : Model) (p : y.carrier) (choose : a.carrier → Bool) : Model :=
  (product a y).decorate (anchors p choose) fun x ↦ by
    letI := a.maxDec x.1
    letI := y.maxDec x.2
    letI : DecidableEq y.carrier := fun u v ↦
      decidable_of_iff (y.label u = y.label v) y.label.injective.eq_iff
    exact inferInstanceAs (Decidable ((¬ IsMax x.1 ∧ IsMax x.2) ∨
      (x.2 = p ∧ choose x.1 = true)))

/-- The decorated product preserves the raw profile except for the four symmetry and
semiregularity coordinates. -/
theorem sparse_agrees (a y : Model) (f : Frame a.carrier) (l : Layers f)
    (choose : a.carrier → Bool) (swap : ∀ x, choose (f.swap x) = true ↔ choose x ≠ true)
    (hs : SemiregularSpace y.carrier) (hr : OrderRigid y.carrier)
    (hc : PreconnectedSpace y.carrier) {p : y.carrier} (hp : ¬ IsMax p)
    {u : ℕ} (h : (product a y).Realises u)
    (ok : u.testBit 8 = false ∧ u.testBit 11 = false) :
    (sparseProduct a y p choose).Realises (1024 ||| Rigidify.word u) := by
  have rig := sparseRigid l hs hr hc hp swap
  have comm : OrderAutomorphismsCommute (Decoration _ (anchors p choose)) := by
    intro e g he hg x
    rw [rig e he, rig g hg, rig g hg, rig e he]
  have fp : OrderAutomorphismFixedPointProperty (Decoration _ (anchors p choose)) :=
    fun e he ↦ ⟨of (f.a, p), rig e he _⟩
  unfold Model.Realises
  rw [← semi_eq]
  exact FastCap.decorated (S := anchors p choose) h ok.1 ok.2 (iff_of_true rig rfl)
    (iff_of_true comm rfl) (iff_of_true (sparseSemi hs hp choose) rfl) (iff_of_true fp rfl)

/-- Use the circle or sphere and one distinguished fibre. -/
@[expose] def sparseSeparated (circle : Bool) (y : Model) (p : y.carrier) : Model :=
  if circle then sparseProduct (.ofCode circle4Code) y p (fun x ↦ !(x.val.testBit 0))
  else sparseProduct (.ofCode sphereCode) y p (fun x ↦ !(x.val.testBit 0))

/-- A rigid semiregular product obtained by adding leaves over the maxima and
one additional nonmaximal point of the second factor. -/
@[expose] def sparseSeparatedCertified (circle : Bool) {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 10 = true ∧ w.testBit 8 = false ∧
      w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      (1024 ||| Rigidify.word (layerWord circle true false w)) = v) : Certified v := by
  have nn : ¬ NormalSpace h.model.carrier := fun hn ↦
    Bool.false_ne_true (hc.2.2.1.symm.trans ((h.correct 8).mp hn))
  let p := anchorPoint h.model nn
  refine ⟨sparseSeparated circle h.model p.val, ?_⟩
  obtain ⟨rig, semi, hn, pc, hw, rfl⟩ := hc
  have hr := rigidSpace_iff.mp ((h.correct 6).mpr rig)
  have hs : SemiregularSpace h.model.carrier := (h.correct 10).mpr semi
  have conn : PreconnectedSpace h.model.carrier := (h.correct 13).mpr pc
  have raw := layer_agrees circle true false h.model h.correct ⟨rig, semi⟩ ⟨hn, pc, hw, rfl⟩
  let u := layerWord circle true false w
  have ok : u.testBit 8 = false ∧ u.testBit 11 = false := by
    cases circle <;> simp only [u, layerWord, Bool.false_eq_true, ite_true, ite_false,
      Nat.testBit_or, Nat.testBit_and] <;> exact ⟨rfl, rfl⟩
  cases circle
  · exact sparse_agrees (.ofCode sphereCode) h.model sphereFrame sphereLayers
      (fun x ↦ !(x.val.testBit 0))
      (show ∀ x : sphereCode.Space, (!(sphereFrame.swap x).val.testBit 0) = true ↔
        (!x.val.testBit 0) ≠ true by decide +kernel) hs hr conn p.property raw ok
  · exact sparse_agrees (.ofCode circle4Code) h.model circleFrame circleLayers
      (fun x ↦ !(x.val.testBit 0))
      (show ∀ x : circle4Code.Space, (!(circleFrame.swap x).val.testBit 0) = true ↔
        (!x.val.testBit 0) ≠ true by decide +kernel) hs hr conn p.property raw ok

assert_standard_axioms sparseSeparatedCertified

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite A] [Finite Y] in
private theorem reflectCommute (a : A) (p : Y)
    (hc : OrderAutomorphismsCommute (Decoration (A × Y) (anchors p fun _ ↦ false))) :
    OrderAutomorphismsCommute Y := by
  let lift (e : Equiv.Perm Y) := Equiv.prodCongr (Equiv.refl A) e
  have order {e : Equiv.Perm Y} (he : PreservesOrder e) : PreservesOrder (lift e) :=
    fun u v ↦ and_congr Iff.rfl (he u.2 v.2)
  have keep {e : Equiv.Perm Y} (he : PreservesOrder e) (x : A × Y) :
      lift e x ∈ anchors p (fun _ ↦ false) ↔ x ∈ anchors p (fun _ ↦ false) := by
    simp only [anchors, Set.mem_ofPred_eq, Bool.false_eq_true, and_false, or_false]
    exact and_congr Iff.rfl (isMax_apply_iff_of_preservesOrder he _)
  intro e f he hf y
  have h := hc (extend _ (keep he)) (extend _ (keep hf))
    (preservesOrder_extend _ (order he)) (preservesOrder_extend _ (order hf)) (of (a, y))
  exact congrArg Prod.snd (of_injective h)

private theorem unmarked_agrees (a y : Model) (f : Frame a.carrier) (l : Layers f)
    (hs : SemiregularSpace y.carrier) {p : y.carrier} (hp : ¬ IsMax p)
    {ab : Bool} (sym : if ab then OrderRigid y.carrier else ¬ OrderAutomorphismsCommute y.carrier)
    {u : ℕ} (h : (product a y).Realises u)
    (ok : u.testBit 8 = false ∧ u.testBit 11 = false) :
    ∀ i, (coordinate i).holds (sparseProduct a y p fun _ ↦ false).carrier ↔
      FastCap.decoratedRow (wordRow32 u) false ab true false i = true := by
  let P := a.carrier × y.carrier
  let S : Set P := anchors p fun _ ↦ false
  have comm : OrderAutomorphismsCommute (Decoration P S) ↔ ab = true := by
    cases ab
    · exact iff_of_false (fun h ↦ sym (reflectCommute f.a p h)) Bool.false_ne_true
    · exact iff_of_true (commute_decoration (noBeat l) (marking l hs sym).commutes) rfl
  let turn : Equiv.Perm P := turnFirst a y f
  have ho : PreservesOrder turn := fun x y ↦ and_congr (f.order x.1 y.1) Iff.rfl
  have free (x : P) : turn x ≠ x := fun h ↦ f.free x.1 (congrArg Prod.fst h)
  have keep (x : P) : turn x ∈ S ↔ x ∈ S := by
    let g : Equiv.Perm a.carrier := ⟨f.swap, f.swap, f.twice, f.twice⟩
    have hg : PreservesOrder g := f.order
    exact or_congr (and_congr (not_congr (isMax_apply_iff_of_preservesOrder hg x.1))
      Iff.rfl) Iff.rfl
  have nf : ¬ OrderAutomorphismFixedPointProperty (Decoration P S) := by
    intro h
    obtain ⟨x, hx⟩ := h (extend turn keep) (preservesOrder_extend _ ho)
    cases x with
    | of x => exact free x (of_injective hx)
    | top t => exact free t.val (congrArg Subtype.val (top.inj hx))
  have nr : ¬ OrderRigid (Decoration P S) := fun h ↦
    nf (fun e he ↦ ⟨of (f.a, p), h e he _⟩)
  exact FastCap.decorated (S := S) h ok.1 ok.2 (iff_of_false nr Bool.false_ne_true)
    comm (iff_of_true (sparseSemi hs hp _) rfl) (iff_of_false nf Bool.false_ne_true)

/-- Add only the leaves over maxima of the second factor, keeping the free involution. -/
@[expose] def sparseLayered (circle : Bool) (y : Model) (p : y.carrier) : Model :=
  if circle then sparseProduct (.ofCode circle4Code) y p (fun _ ↦ false)
  else sparseProduct (.ofCode sphereCode) y p (fun _ ↦ false)

theorem sparseLayered_agrees (circle abelian : Bool) {w : ℕ} (h : Certified w)
    (semi : w.testBit 10 = true)
    (cond : if abelian then w.testBit 6 = true ∧ w.testBit 10 = true else w.testBit 7 = false)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false))
    {p : h.model.carrier} (hp : ¬ IsMax p) :
    (sparseLayered circle h.model p).Realises (layerWord circle abelian true w) := by
  have hs : SemiregularSpace h.model.carrier := (h.correct 10).mpr semi
  have sym : if abelian then OrderRigid h.model.carrier
      else ¬ OrderAutomorphismsCommute h.model.carrier := by
    cases abelian with
    | true =>
      simp only [ite_true] at cond
      exact rigidSpace_iff.mp ((h.correct 6).mpr cond.1)
    | false =>
      simp only [Bool.false_eq_true, ite_false] at cond
      exact fun e ↦ Bool.false_ne_true (cond.symm.trans
        ((h.correct 7).mp (abelianHomeomorphismGroup_iff.mpr e)))
  have raw := layer_agrees circle abelian false h.model h.correct cond ⟨hc.1, hc.2.1, hc.2.2, rfl⟩
  let u := layerWord circle abelian false w
  have ok : u.testBit 8 = false ∧ u.testBit 11 = false := by
    cases circle <;> cases abelian <;> simp only [u, layerWord, Bool.false_eq_true,
      ite_true, ite_false, Nat.testBit_or, Nat.testBit_and] <;> exact ⟨rfl, rfl⟩
  have eq : FastCap.decoratedRow (wordRow32 u) false abelian true false =
      wordRow32 (layerWord circle abelian true w) := by
    funext i
    unfold u wordRow32 layerWord
    cases circle <;> cases abelian
    all_goals simp only [Nat.testBit_or, Nat.testBit_and, ite_true, Bool.false_eq_true, ite_false]
    all_goals fin_cases i <;> rfl
  unfold Model.Realises
  rw [← eq]
  cases circle
  · exact unmarked_agrees (.ofCode sphereCode) h.model sphereFrame sphereLayers hs hp sym raw ok
  · exact unmarked_agrees (.ofCode circle4Code) h.model circleFrame circleLayers hs hp sym raw ok

/-- For a semiregular seed the unmarked sparse product suffices for a
semiregular output. Use the raw product when regularity is switched off. -/
@[expose] def sparseLayeredCertified (circle abelian regular : Bool) {w v : ℕ} (h : Certified w)
    (hc : w.testBit 10 = true ∧
      (if abelian then w.testBit 6 = true ∧ w.testBit 10 = true else w.testBit 7 = false) ∧
      w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      layerWord circle abelian regular w = v) : Certified v := by
  cases regular
  · exact layeredCertified circle abelian false h hc.2
  · have nn : ¬ NormalSpace h.model.carrier := fun hn ↦
      Bool.false_ne_true (hc.2.2.1.symm.trans ((h.correct 8).mp hn))
    let p := anchorPoint h.model nn
    refine ⟨sparseLayered circle h.model p.val, ?_⟩
    obtain ⟨semi, cond, hn, pc, hw, rfl⟩ := hc
    exact sparseLayered_agrees circle abelian h semi cond ⟨hn, pc, hw⟩ p.property

assert_standard_axioms sparseLayeredCertified

end TopologyByExample.FinitePoset.SphereProduct
