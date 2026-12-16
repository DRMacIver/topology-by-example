/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.KannanPropagation

/-!
# A Kannan grid with countably many self-maps and a translation of infinite order

Glue copies along three families of parallels in the integer grid. Kannan rigidity and
propagation force a nonconstant self-map to act on the grid preserving each parallelism.
Its action is therefore a common integral dilation (possibly zero) followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.KannanGrid

open Kannan.Space

/-- The space used in each copy. -/
abbrev Base := Kannan.Space

/-- The integer grid indexing the copies. -/
abbrev Index := ℤ × ℤ

open scoped Classical in
/-- At two roots per family, retain only the appropriate invariant. -/
def canon (x : Base) (a : Index) : Index :=
  if x = pt 0 [] ∨ x = pt 1 [] then (a.1, 0)
  else if x = pt 2 [] ∨ x = pt 3 [] then (0, a.2)
  else if x = pt 4 [] ∨ x = pt 5 [] then (a.1 + a.2, 0)
  else a

/-- Canonical labels are fixed on a second reduction. -/
theorem idem (x : Base) (a : Index) : canon x (canon x a) = canon x a := by
  unfold canon
  split_ifs <;> simp

private def marks : Set Base := {pt 0 [], pt 1 [], pt 2 [], pt 3 [], pt 4 [], pt 5 []}

private theorem fin : marks.Finite := by simp [marks]

private theorem free {x : Base} (h : x ∉ marks) (a : Index) : canon x a = a := by
  simp [marks] at h
  simp [canon, h]

/-- A point records its position and the canonical label at that position. -/
@[ext]
structure Space where
  /-- Position in the Kannan space. -/
  base : Base
  /-- Label of the copy, reduced at the six marked positions. -/
  label : Index
  /-- At a marked position, the label has already been reduced. -/
  fixed : canon base label = label

/-- Include one copy of the Kannan space. -/
def chart (a : Index) (x : Base) : Space := ⟨x, canon x a, idem x a⟩

private theorem chart_self (z : Space) : chart z.label z.base = z :=
  Space.ext rfl z.fixed

private theorem chart_eq {a b : Index} {x : Base} :
    chart a x = chart b x ↔ canon x a = canon x b :=
  ⟨fun h ↦ congrArg Space.label h, fun h ↦ Space.ext rfl h⟩

instance : Nontrivial Space :=
  ⟨chart 0 top, chart 0 bot, fun h ↦ by simpa [chart] using congrArg Space.base h⟩

instance : Countable Space :=
  Function.Injective.countable (f := fun z : Space ↦ (z.base, z.label))
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ a, IsOpen (chart a ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun a ↦ (hu a).inter (hv a)
  isOpen_sUnion S hs := by
    intro a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu a

private theorem op {U : Set Space} : IsOpen U ↔ ∀ a, IsOpen (chart a ⁻¹' U) := Iff.rfl

private theorem cont (a : Index) : Continuous (chart a) :=
  continuous_def.mpr fun _ hu ↦ (op.mp hu) a

private theorem along {Y : Type*} [TopologicalSpace Y] {f : Space → Y}
    (h : ∀ a, Continuous (f ∘ chart a)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ op.mpr fun a ↦ hu.preimage (h a)

private theorem proj : Continuous Space.base :=
  along fun _ ↦ continuous_id

private def window (x : Base) (a : Index) : Set Space :=
  {z | z.base ∈ (marks \ {x})ᶜ ∧ canon x z.label = a}

private theorem window_open (x : Base) (a : Index) : IsOpen (window x a) := by
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' window x a =
      if canon x b = a then (marks \ {x})ᶜ else ∅ := by
    ext y
    change (y ∈ (marks \ {x})ᶜ ∧ canon x (canon y b) = a) ↔ _
    by_cases hy : y ∈ (marks \ {x})ᶜ
    · have h : canon x (canon y b) = canon x b := by
        by_cases eq : y = x
        · rw [eq, idem]
        rw [free (fun hm ↦ hy ⟨hm, eq⟩)]
      split_ifs <;> simp_all
    split_ifs <;> simp [hy]
  rw [he]
  split_ifs
  · exact (fin.sdiff (t := {x})).isClosed.isOpen_compl
  exact isOpen_empty

private theorem window_mem (z : Space) : z ∈ window z.base z.label :=
  ⟨by simp, z.fixed⟩

instance : T2Space Space := by
  constructor
  intro z w h
  by_cases e : z.base = w.base
  · refine ⟨_, _, window_open _ _, window_open _ _, window_mem z, window_mem w,
      disjoint_left.mpr fun y h1 h2 ↦ h (Space.ext e ?_)⟩
    exact h1.2.symm.trans (e.symm ▸ h2.2)
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage proj, hv.preimage proj, hz, hw, hd.preimage _⟩

private theorem free_open (P : Index → Prop) :
    IsOpen {z : Space | z.base ∉ marks ∧ P z.label} := by
  classical
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' {z : Space | z.base ∉ marks ∧ P z.label} =
      if P b then marksᶜ else ∅ := by
    ext y
    change (y ∉ marks ∧ P (canon y b)) ↔ _
    by_cases hy : y ∈ marks
    · split_ifs <;> simp [hy]
    rw [free hy]
    split_ifs <;> simp_all
  rw [he]
  split_ifs
  · exact fin.isClosed.isOpen_compl
  exact isOpen_empty

private theorem const_of_proj (f : Base → Space) (hf : Continuous f)
    (x : Base) (h : ∀ y, (f y).base = x) : ∃ z, ∀ y, f y = z := by
  have h0 : IsOpen {y | f y = f top} := by
    have he : {y | f y = f top} = f ⁻¹' window (f top).base (f top).label := by
      ext y
      constructor
      · intro hy
        change f y = f top at hy
        rw [mem_preimage, hy]
        exact window_mem _
      intro hy
      have eq := (h y).trans (h top).symm
      have hl : canon (f top).base (f y).label = (f top).label := hy.2
      rw [← eq, (f y).fixed] at hl
      exact Space.ext eq hl
    rw [he]
    exact (window_open _ _).preimage hf
  have hc : IsClopen {y | f y = f top} := ⟨isClosed_eq hf continuous_const, h0⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with he | he
  · exact absurd he <| ne_empty_iff_nonempty.mpr ⟨top, rfl⟩
  exact ⟨f top, fun y ↦ show y ∈ {y | f y = f top} by rw [he]; trivial⟩

private theorem dense_free : Dense (marksᶜ) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  cases x with
  | top => exact ⟨_, hx, by simp [marks]⟩
  | bot => exact ⟨_, hx, by simp [marks]⟩
  | pt i s =>
    obtain ⟨d, hd⟩ := ((Kannan.open_iff.mp hu).tree i s hx).exists
    exact ⟨_, hd, by simp [marks]⟩

private theorem copy_of_proj (f : Base → Space) (hf : Continuous f)
    (h : ∀ x, (f x).base = x) : ∃ b, ∀ x, f x = chart b x := by
  have ho (P : Index → Prop) : IsOpen {x | x ∉ marks ∧ P (f x).label} := by
    simpa only [preimage_ofPred_eq, h] using (free_open P).preimage hf
  refine ⟨(f top).label, fun x ↦ closure_minimal (s := marksᶜ) ?_
    (isClosed_eq hf (cont (f top).label)) (dense_free x)⟩
  intro x hx
  let a := (f x).label
  let U : Set Base := {y | y ∉ marks ∧ (f y).label = a}
  have hu : IsOpen U := ho (· = a)
  have hcl {z : Base} (hz : z ∉ marks) (hc : z ∈ closure U) : (f z).label = a := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ a)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ marks := by simp [marks, hy']
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  have he : (f top).label = a := hcl (by simp [marks]) (Kannan.ends hr).1
  exact Space.ext (h x) (by change a = canon x _; rw [free hx, he])

private theorem classify (f : Base → Space) (hf : Continuous f) :
    (∃ b, ∀ x, f x = chart b x) ∨ (∃ z, ∀ x, f x = z) := by
  rcases Kannan.rigid _ (proj.comp hf) with he | ⟨x, hx⟩
  · exact .inl (copy_of_proj f hf fun x ↦ congrFun he x)
  exact .inr (const_of_proj f hf x hx)

private def Adj (a b : Index) : Prop := a.1 = b.1 ∨ a.2 = b.2

private theorem share {a b : Index} (h : Adj a b) :
    ∃ x y, x ≠ y ∧ chart a x = chart b x ∧ chart a y = chart b y := by
  rcases h with h | h
  · exact ⟨pt 0 [], pt 1 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩
  exact ⟨pt 2 [], pt 3 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩

private theorem global (f : Space → Space) (hf : Continuous f) :
    (∃ F : Index → Index, ∀ a x, f (chart a x) = chart (F a) x) ∨
    (∃ z, ∀ y, f y = z) := by
  let P (a : Index) := ∃ b, ∀ x, f (chart a x) = chart b x
  have cases' (a) : P a ∨ ∃ z, ∀ x, f (chart a x) = z :=
    classify _ (hf.comp (cont a))
  by_cases h : ∃ a, P a
  · obtain ⟨a, ha⟩ := h
    have step (u v : Index) (hu : P u) (he : Adj u v) : P v := by
      rcases cases' v with hv | ⟨z, hz⟩
      · exact hv
      obtain ⟨b, hb⟩ := hu
      obtain ⟨x, y, hxy, hx, hy⟩ := share he
      have : chart b x = chart b y := by rw [← hb, ← hb, hx, hy, hz, hz]
      exact absurd (congrArg Space.base this) hxy
    have hall (v : Index) : P v :=
      step (a.1, v.2) v (step a _ ha (.inl rfl)) (.inr rfl)
    choose F hF using hall
    exact .inl ⟨F, hF⟩
  push Not at h
  choose Z hZ using fun a ↦ (cases' a).resolve_left (h a)
  have step (a b : Index) (hab : Adj a b) : Z a = Z b := by
    obtain ⟨x, _, _, he, _⟩ := share hab
    rw [← hZ a x, ← hZ b x, he]
  refine .inr ⟨Z 0, fun z ↦ ?_⟩
  calc
    f z = Z z.label := by rw [← hZ z.label z.base, chart_self]
    _ = Z (z.label.1, 0) := step _ _ (.inl rfl)
    _ = Z 0 := step _ _ (.inr rfl)

/-- A common integral scaling followed by a translation. -/
def affine (k : ℤ) (c a : Index) : Index :=
  (a.1 * k + c.1, a.2 * k + c.2)

private theorem arithmetic (F : Index → Index)
    (h₁ : ∀ a b : Index, a.1 = b.1 → (F a).1 = (F b).1)
    (h₂ : ∀ a b : Index, a.2 = b.2 → (F a).2 = (F b).2)
    (h₃ : ∀ a b : Index, a.1 + a.2 = b.1 + b.2 → (F a).1 + (F a).2 = (F b).1 + (F b).2) :
    ∃ k c, F = affine k c := by
  let u (x : ℤ) := (F (x, 0)).1
  let v (y : ℤ) := (F (0, y)).2
  have e (x y : ℤ) : F (x, y) = (u x, v y) :=
    Prod.ext (h₁ _ (x, 0) rfl) (h₂ _ (0, y) rfl)
  have eq (x y : ℤ) : u x + v y = u (x + y) + v 0 := by
    simpa only [e] using h₃ (x, y) (x + y, 0) (by simp)
  have eq' (y : ℤ) : u 0 + v y = u y + v 0 := by simpa using eq 0 y
  let A : ℤ →+ ℤ :=
    { toFun := fun x ↦ u x - u 0
      map_zero' := sub_self _
      map_add' := fun x y ↦ by linarith [eq x y, eq' y] }
  have ha (x : ℤ) : u x - u 0 = x * A 1 := by
    change A x = _
    simpa only [zsmul_eq_mul, Int.cast_id, mul_one] using A.map_zsmul x (1 : ℤ)
  refine ⟨A 1, (u 0, v 0), ?_⟩
  funext ⟨x, y⟩
  rw [e]
  exact Prod.ext (by simp only [affine]; linarith [ha x])
    (by simp only [affine]; linarith [ha y, eq' y])

/-- Act by the given affine map on the grid of copies. -/
def act (k : ℤ) (c : Index) (z : Space) : Space := chart (affine k c z.label) z.base

/-- The affine maps respect all six identifications. -/
theorem act_chart (k : ℤ) (c a : Index) (x : Base) :
    act k c (chart a x) = chart (affine k c a) x := by
  change chart (affine k c (canon x a)) x = chart (affine k c a) x
  rw [chart_eq]
  unfold canon
  split_ifs <;> simp [affine]
  ring

/-- The maps induced by affine index maps are continuous. -/
theorem act_continuous (k : ℤ) (c : Index) : Continuous (act k c) := by
  refine along fun a ↦ ?_
  have e : act k c ∘ chart a = chart (affine k c a) := funext (act_chart k c a)
  rw [e]
  exact cont _

/-- Every continuous self-map is a constant or is induced by an affine index map. -/
theorem classify_maps (f : Space → Space) (hf : Continuous f) :
    (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  rcases global f hf with ⟨F, hF⟩ | h
  · right
    have step (a b : Index) (x : Base) (he : canon x a = canon x b) :
        canon x (F a) = canon x (F b) := by
      rw [← chart_eq, ← hF, ← hF, chart_eq.mpr he]
    have h₁ (a b : Index) (h : a.1 = b.1) : (F a).1 = (F b).1 := by
      simpa [canon] using step a b (pt 0 []) (by simp [canon, h])
    have h₂ (a b : Index) (h : a.2 = b.2) : (F a).2 = (F b).2 := by
      simpa [canon] using step a b (pt 2 []) (by simp [canon, h])
    have h₃ (a b : Index) (h : a.1 + a.2 = b.1 + b.2) :
        (F a).1 + (F a).2 = (F b).1 + (F b).2 := by
      simpa [canon] using step a b (pt 4 []) (by simp [canon, h])
    obtain ⟨k, c, rfl⟩ := arithmetic F h₁ h₂ h₃
    refine ⟨k, c, funext fun z ↦ ?_⟩
    exact (congrArg f (chart_self z)).symm.trans (hF z.label z.base)
  exact .inl h

/-- Characterisation of continuous self-maps of the grid. -/
theorem continuous_iff (f : Space → Space) :
    Continuous f ↔ (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  refine ⟨classify_maps f, ?_⟩
  rintro (⟨z, hz⟩ | ⟨k, c, rfl⟩)
  · rw [show f = fun _ ↦ z from funext hz]
    exact continuous_const
  exact act_continuous _ _

/-- The integer parameters together with the constants suffice to enumerate all self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let decode : Space ⊕ (ℤ × Index) → Space → Space :=
    Sum.elim (fun z _ ↦ z) (fun p ↦ act p.1 p.2)
  have exists_code (f : C(Space, Space)) : ∃ p, (f : Space → Space) = decode p := by
    rcases classify_maps _ f.continuous with ⟨z, hz⟩ | ⟨k, c, h⟩
    · exact ⟨.inl z, funext hz⟩
    exact ⟨.inr (k, c), h⟩
  choose encode h using exists_code
  refine ⟨Function.Injective.countable (f := encode) fun f g he ↦ DFunLike.coe_injective ?_⟩
  rw [h f, h g, he]

/-- Subtracting a translation recovers the original point. -/
theorem shift_cancel (k : ℤ) (z : Space) :
    act 1 (-k, 0) (act 1 (k, 0) z) = z := by
  conv_lhs => rw [← chart_self z, act_chart, act_chart]
  simpa [affine] using chart_self z

/-- Unit translation on the first grid coordinate. -/
def shift : Space ≃ₜ Space where
  toFun := act 1 (1, 0)
  invFun := act 1 (-1, 0)
  left_inv := shift_cancel 1
  right_inv := fun z ↦ by simpa using shift_cancel (-1) z
  continuous_toFun := act_continuous _ _
  continuous_invFun := act_continuous _ _

/-- The orbit of a point at the upper end witnesses infinite order. -/
theorem not_torsion : ¬ TorsionHomeomorphismGroup Space := by
  have he (n : ℕ) : (shift : Space → Space)^[n] (chart 0 top) = chart (n, 0) top := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      change act 1 (1, 0) (chart (n, 0) top) = _
      rw [act_chart]
      simp [affine]
  intro h
  obtain ⟨n, hn, eq⟩ := h.out shift
  have hh := he n
  rw [eq, id_eq] at hh
  simp only [chart_eq, canon, reduceCtorEq, or_self, ↓reduceIte] at hh
  have hn' : (0 : ℤ) = (n : ℤ) := congrArg Prod.fst hh
  omega

end TopologyByExample.KannanGrid
