/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.Probability.ProductMeasure
public import Mathlib.MeasureTheory.Measure.Dirac.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Separation.Regular
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Dyadic step functions

A dyadic step function on `[0, 1)` with values in `X` is the same thing as a locally constant map
from the Cantor space `ℕ → Bool` to `X`. These maps carry the topology of convergence in measure:
near `f` are the maps `g` with `g t` near `f t` for all `t` outside a set of small measure.

## Main definitions

* `TopologyByExample.DyadicSteps X`: the space of dyadic step functions with values in `X`.
* `TopologyByExample.DyadicSteps.near f U r`: the functions `g` such that `g t ∈ U (f t)` on a set
  of measure more than `r`.

## Main statements

* `TopologyByExample.DyadicSteps.isOpen_near`, `exists_near_subset`: these sets are open, and they
  form neighbourhood bases.
* `TopologyByExample.DyadicSteps.isPreconnected_near`, `preconnectedSpace_iff`,
  `locallyConnectedSpace`: if `X` is connected, the space of step functions is connected and
  locally connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory Filter

namespace TopologyByExample

universe u

/-- The dyadic step functions with values in `X`, as locally constant maps on the Cantor space. -/
def DyadicSteps (X : Type u) : Type u := LocallyConstant (ℕ → Bool) X

namespace DyadicSteps

variable {X : Type u}

instance : FunLike (DyadicSteps X) (ℕ → Bool) X :=
  inferInstanceAs (FunLike (LocallyConstant _ X) _ X)

@[ext] theorem ext {f g : DyadicSteps X} (h : ∀ t, f t = g t) : f = g := DFunLike.ext f g h

/-- The fair coin measure on two points. -/
noncomputable def coin : Measure Bool :=
  (ENNReal.ofNNReal 2⁻¹) • (Measure.dirac true + Measure.dirac false)

instance : IsProbabilityMeasure coin := ⟨by
  simp [coin, ENNReal.inv_two_add_inv_two]⟩

theorem coin_singleton (b : Bool) : coin {b} = 2⁻¹ := by
  cases b <;> simp [coin]

/-- The fair coin tossing measure on the Cantor space. -/
noncomputable def coins : Measure (ℕ → Bool) := Measure.infinitePi fun _ ↦ coin

instance : IsProbabilityMeasure coins :=
  inferInstanceAs (IsProbabilityMeasure (Measure.infinitePi _))

/-- The first `n` coordinates. -/
def initial (n : ℕ) (t : ℕ → Bool) : Fin n → Bool := fun i ↦ t i

theorem continuous_initial (n : ℕ) : Continuous (initial n) := by
  unfold initial
  fun_prop

theorem isClopen_cylinder (n : ℕ) (s : Set (Fin n → Bool)) : IsClopen (initial n ⁻¹' s) :=
  (isClopen_discrete s).preimage (continuous_initial n)

theorem coins_cylinder (n : ℕ) (a : Fin n → Bool) :
    coins.real (initial n ⁻¹' {a}) = (1 / 2) ^ n := by
  classical
  have h : initial n ⁻¹' {a} =
      Set.pi (Finset.range n : Set ℕ) fun i ↦ if h : i < n then {a ⟨i, h⟩} else univ := by
    ext t
    simp only [mem_preimage, mem_singleton_iff, funext_iff, initial, Set.mem_pi, Finset.coe_range,
      mem_Iio]
    refine ⟨fun h i hi ↦ by simp [hi, h ⟨i, hi⟩], fun h i ↦ by simpa using h i i.isLt⟩
  rw [h, measureReal_def, coins, Measure.infinitePi_pi _ fun _ _ ↦ .of_discrete,
    Finset.prod_congr rfl (g := fun _ ↦ (2 : ENNReal)⁻¹)]
  · simp
  · intro i hi
    simp [Finset.mem_range.mp hi, coin_singleton]

/-- Locally constant maps depend on finitely many coordinates. -/
theorem exists_level (f : DyadicSteps X) :
    ∃ n, ∀ s t, initial n s = initial n t → f s = f t := by
  let A : ℕ → Set (ℕ → Bool) := fun n ↦
    initial n ⁻¹' {a | ∀ s s', initial n s = a → initial n s' = a → f s = f s'}
  have hA : Monotone A := by
    intro m n hmn t ht s s' hs hs'
    refine ht s s' ?_ ?_
    · exact funext fun i ↦ congrFun hs ⟨i, i.isLt.trans_le hmn⟩
    · exact funext fun i ↦ congrFun hs' ⟨i, i.isLt.trans_le hmn⟩
  have hc : univ ⊆ ⋃ n, A n := by
    intro t _
    obtain ⟨_, ⟨x, n, rfl⟩, hx, hs⟩ := (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ Bool)
      |>.exists_subset_of_mem_open (show t ∈ f ⁻¹' {f t} from rfl)
        (LocallyConstant.isLocallyConstant f _)
    have key : ∀ s, initial n s = initial n t → f s = f t := fun s h ↦ hs <|
      PiNat.mem_cylinder_iff.mpr fun i hi ↦
        (congrFun h ⟨i, hi⟩).trans (PiNat.mem_cylinder_iff.mp hx i hi)
    exact mem_iUnion.mpr ⟨n, fun s s' h h' ↦ (key s h).trans (key s' h').symm⟩
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover A
    (fun n ↦ (isClopen_cylinder n _).isOpen) hc hA.directed_le
  exact ⟨n, fun s t h ↦ hn (mem_univ t) s t h rfl⟩

theorem isClopen_preimage (f : DyadicSteps X) (s : Set X) : IsClopen (f ⁻¹' s) :=
  ⟨⟨LocallyConstant.isLocallyConstant f sᶜ⟩, LocallyConstant.isLocallyConstant f s⟩

/-- Extend a finite binary word by zeros. -/
def extend {n : ℕ} (a : Fin n → Bool) (i : ℕ) : Bool := if h : i < n then a ⟨i, h⟩ else false

@[simp] theorem initial_extend {n : ℕ} (a : Fin n → Bool) : initial n (extend a) = a := by
  ext i
  simp [initial, extend]

/-- The measure of a set is the sum of its measures in the cylinders of one level. -/
theorem coins_eq_sum (n : ℕ) {A : Set (ℕ → Bool)} (hA : IsClopen A) :
    coins.real A = ∑ a : Fin n → Bool, coins.real (initial n ⁻¹' {a} ∩ A) := by
  rw [← measureReal_iUnion_fintype]
  · congr 1
    ext t
    simp
  · exact fun a b hab ↦ (disjoint_singleton.mpr hab).preimage _ |>.mono
      inter_subset_left inter_subset_left
  · exact fun a ↦ ((isClopen_cylinder n _).inter hA).isOpen.measurableSet

theorem isClopen_mem (f g : DyadicSteps X) (U : X → Set X) : IsClopen {t | g t ∈ U (f t)} := by
  obtain ⟨n, hn⟩ := f.exists_level
  have h : {t | g t ∈ U (f t)} =
      ⋃ a : Fin n → Bool, initial n ⁻¹' {a} ∩ g ⁻¹' U (f (extend a)) := by
    ext t
    have := hn (extend (initial n t)) t (by simp)
    simp [this]
  rw [h]
  exact isClopen_iUnion_of_finite fun a ↦ (isClopen_cylinder n _).inter (g.isClopen_preimage _)

/-- A nonempty clopen set of coin sequences has positive measure. -/
theorem coins_pos {A : Set (ℕ → Bool)} (hA : IsClopen A) (h : A.Nonempty) : 0 < coins.real A := by
  obtain ⟨t, ht⟩ := h
  obtain ⟨_, ⟨x, n, rfl⟩, hx, hs⟩ := (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ Bool)
    |>.exists_subset_of_mem_open ht hA.isOpen
  have h : initial n ⁻¹' {initial n t} ⊆ A := fun s h ↦ hs <|
    PiNat.mem_cylinder_iff.mpr fun i hi ↦
      (congrFun h ⟨i, hi⟩).trans (PiNat.mem_cylinder_iff.mp hx i hi)
  exact (by rw [coins_cylinder]; positivity : 0 < coins.real _).trans_le (measureReal_mono h)

section Topology

variable [TopologicalSpace X]

/-- The maps with values in `U` on more than `r` of the set `C`. -/
def many (C : Set (ℕ → Bool)) (U : Set X) (r : ℝ) : Set (DyadicSteps X) :=
  {g | r < coins.real (C ∩ g ⁻¹' U)}

/-- The topology of convergence in measure. -/
instance : TopologicalSpace (DyadicSteps X) :=
  .generateFrom {s | ∃ C U r, IsClopen C ∧ IsOpen U ∧ s = many C U r}

theorem isOpen_many {C : Set (ℕ → Bool)} (hC : IsClopen C) {U : Set X} (hU : IsOpen U) (r : ℝ) :
    IsOpen (many C U r) := .basic _ ⟨C, U, r, hC, hU, rfl⟩

/-- The maps `g` with `g t ∈ U (f t)` on a set of measure more than `r`. -/
def near (f : DyadicSteps X) (U : X → Set X) (r : ℝ) : Set (DyadicSteps X) :=
  {g | r < coins.real {t | g t ∈ U (f t)}}

theorem isOpen_near (f : DyadicSteps X) {U : X → Set X} (hU : ∀ x, IsOpen (U x)) (r : ℝ) :
    IsOpen (near f U r) := by
  obtain ⟨n, hn⟩ := f.exists_level
  have hp (a : Fin n → Bool) (h : DyadicSteps X) : initial n ⁻¹' {a} ∩ {t | h t ∈ U (f t)} =
      initial n ⁻¹' {a} ∩ h ⁻¹' U (f (extend a)) := by
    ext t
    refine and_congr_right fun ht ↦ ?_
    rw [mem_ofPred_eq, hn t (extend a) (by simpa using ht), mem_preimage]
  rw [isOpen_iff_forall_mem_open]
  intro g hg
  let m : (Fin n → Bool) → ℝ := fun a ↦ coins.real (initial n ⁻¹' {a} ∩ g ⁻¹' U (f (extend a)))
  let c : ℝ := Fintype.card (Fin n → Bool)
  have hc : 0 < c := Nat.cast_pos.mpr Fintype.card_pos
  let d : ℝ := (coins.real {t | g t ∈ U (f t)} - r) / c
  have hd : 0 < d := div_pos (sub_pos.mpr hg) hc
  refine ⟨⋂ a, many (initial n ⁻¹' {a}) (U (f (extend a))) (m a - d), fun h hh ↦ ?_,
    isOpen_iInter_of_finite fun a ↦ isOpen_many (isClopen_cylinder n _) (hU _) _,
    mem_iInter.mpr fun a ↦ sub_lt_self _ hd⟩
  have hs : ∑ a, (m a - d) < coins.real {t | h t ∈ U (f t)} := by
    rw [coins_eq_sum n (isClopen_mem f h U)]
    refine Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun a _ ↦ ?_
    rw [hp]
    exact mem_iInter.mp hh a
  have he : ∑ a, (m a - d) = r := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    have : ∑ a, m a = coins.real {t | g t ∈ U (f t)} := by
      rw [coins_eq_sum n (isClopen_mem f g U)]
      exact Finset.sum_congr rfl fun a _ ↦ by rw [hp]
    rw [this, mul_div_cancel₀ _ hc.ne']
    ring
  exact he ▸ hs

omit [TopologicalSpace X] in
theorem mem_near (f : DyadicSteps X) {U : X → Set X} (hU : ∀ x, x ∈ U x) {r : ℝ} (hr : r < 1) :
    f ∈ near f U r := by
  have : {t | f t ∈ U (f t)} = univ := eq_univ_of_forall fun t ↦ hU _
  simpa [near, this]

/-- The sets `near f U r` form a neighbourhood basis at `f`. -/
theorem exists_near_subset {f : DyadicSteps X} {W : Set (DyadicSteps X)} (hW : W ∈ 𝓝 f) :
    ∃ U : X → Set X, ∃ r < 1, (∀ x, x ∈ U x ∧ IsOpen (U x)) ∧ near f U r ⊆ W := by
  classical
  obtain ⟨V, hVW, hV, hf⟩ := mem_nhds_iff.mp hW
  suffices ∃ U : X → Set X, ∃ r < 1, (∀ x, x ∈ U x ∧ IsOpen (U x)) ∧ near f U r ⊆ V by
    obtain ⟨U, r, hr, hU, h⟩ := this
    exact ⟨U, r, hr, hU, h.trans hVW⟩
  clear hVW hW
  induction hV with
  | basic s hs =>
    obtain ⟨C, U, r, hC, hU, rfl⟩ := hs
    refine ⟨fun x ↦ if x ∈ U then U else univ, 1 - (coins.real (C ∩ f ⁻¹' U) - r),
      by linarith [show r < _ from hf], fun x ↦ ?_, fun g hg ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · exact ⟨h, hU⟩
      · exact ⟨mem_univ x, isOpen_univ⟩
    · let G := {t | g t ∈ if f t ∈ U then U else univ}
      have hG : MeasurableSet G :=
        (isClopen_mem f g fun x ↦ if x ∈ U then U else univ).isOpen.measurableSet
      have h1 : 1 - (coins.real (C ∩ f ⁻¹' U) - r) < coins.real G := hg
      have h2 : coins.real Gᶜ = 1 - coins.real G := probReal_compl_eq_one_sub hG
      have h3 : C ∩ f ⁻¹' U ⊆ (C ∩ g ⁻¹' U) ∪ Gᶜ := by
        rintro t ⟨ht, hu⟩
        by_cases hx : g t ∈ U
        · exact Or.inl ⟨ht, hx⟩
        · exact Or.inr (by simpa [G, show f t ∈ U from hu] using hx)
      have h4 := (measureReal_mono h3 (μ := coins)).trans (measureReal_union_le _ _)
      change r < coins.real (C ∩ g ⁻¹' U)
      linarith
  | univ => exact ⟨fun _ ↦ univ, 0, one_pos, fun x ↦ ⟨mem_univ x, isOpen_univ⟩, subset_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨U, r, hr, hU, h⟩ := hs hf.1
    obtain ⟨U', r', hr', hU', h'⟩ := ht hf.2
    have aux : ∀ g : DyadicSteps X, 1 - ((1 - r) ⊓ (1 - r')) <
        coins.real {t | g t ∈ U (f t) ∩ U' (f t)} → g ∈ s ∩ t := fun g hg ↦
      ⟨h <| show r < _ from (by linarith [inf_le_left (a := 1 - r) (b := 1 - r')] :
          r ≤ 1 - ((1 - r) ⊓ (1 - r'))).trans_lt <| hg.trans_le <| measureReal_mono fun t h ↦ h.1,
        h' <| show r' < _ from (by linarith [inf_le_right (a := 1 - r) (b := 1 - r')] :
          r' ≤ 1 - ((1 - r) ⊓ (1 - r'))).trans_lt <| hg.trans_le <| measureReal_mono fun t h ↦ h.2⟩
    exact ⟨fun x ↦ U x ∩ U' x, _, sub_lt_self _ (lt_inf_iff.mpr ⟨sub_pos.mpr hr, sub_pos.mpr hr'⟩),
      fun x ↦ ⟨⟨(hU x).1, (hU' x).1⟩, (hU x).2.inter (hU' x).2⟩, aux⟩
  | sUnion S _ hS =>
    obtain ⟨s, hs, hfs⟩ := hf
    obtain ⟨U, r, hr, hU, h⟩ := hS s hs hfs
    exact ⟨U, r, hr, hU, h.trans (subset_sUnion_of_mem hs)⟩

/-- All sets `near f U r` given by open sets `U x` are open, and those with `x ∈ U x` and `r < 1`
form a neighbourhood basis at `f`. -/
theorem isOpen_near_and_nhds_basis (f : DyadicSteps X) :
    (∀ U : X → Set X, (∀ x, IsOpen (U x)) → ∀ r, IsOpen (near f U r)) ∧
      ∀ W, W ∈ 𝓝 f ↔ ∃ U : X → Set X, ∃ r < 1, (∀ x, x ∈ U x ∧ IsOpen (U x)) ∧ near f U r ⊆ W :=
  ⟨fun _ hU r ↦ isOpen_near f hU r, fun _ ↦ ⟨exists_near_subset, fun ⟨_, r, hr, hU, h⟩ ↦
    mem_nhds_iff.mpr ⟨_, h, isOpen_near f (fun x ↦ (hU x).2) r, mem_near f (fun x ↦ (hU x).1) hr⟩⟩⟩

end Topology

/-- Replace the values of `g` on a clopen set `D` by the constant `x`. -/
noncomputable def patch {D : Set (ℕ → Bool)} (hD : IsClopen D) (g : DyadicSteps X) (x : X) :
    DyadicSteps X := by
  classical
  exact ⟨fun t ↦ if t ∈ D then x else g t, fun s ↦ by
    have : (fun t ↦ if t ∈ D then x else g t) ⁻¹' s =
        (D ∩ {_t | x ∈ s}) ∪ (Dᶜ ∩ g ⁻¹' s) := by
      ext t
      by_cases h : t ∈ D <;> simp [h]
    rw [this]
    exact (hD.isOpen.inter isOpen_const).union
      (hD.compl.isOpen.inter (g.isClopen_preimage s).isOpen)⟩

theorem patch_of_mem {D : Set (ℕ → Bool)} (hD : IsClopen D) (g : DyadicSteps X) (x : X)
    {t : ℕ → Bool} (h : t ∈ D) : patch hD g x t = x := ite_eq_left h

theorem patch_of_notMem {D : Set (ℕ → Bool)} (hD : IsClopen D) (g : DyadicSteps X) (x : X)
    {t : ℕ → Bool} (h : t ∉ D) : patch hD g x t = g t := ite_eq_right h

/-- The constant step functions. -/
def const (x : X) : DyadicSteps X := LocallyConstant.const _ x

@[simp] theorem const_apply (x : X) (t : ℕ → Bool) : const x t = x := rfl

instance [Nonempty X] : Nonempty (DyadicSteps X) := ‹Nonempty X›.map const

variable [TopologicalSpace X]

theorem continuous_patch {D : Set (ℕ → Bool)} (hD : IsClopen D) (g : DyadicSteps X) :
    Continuous (patch hD g) := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ ⟨C, U, r, hC, hU, rfl⟩
  have key (x : X) : C ∩ patch hD g x ⁻¹' U = (C ∩ D ∩ {_t | x ∈ U}) ∪ (C ∩ Dᶜ ∩ g ⁻¹' U) := by
    ext t
    by_cases h : t ∈ D
    · simp [patch_of_mem hD g x h, h]
    · simp [patch_of_notMem hD g x h, h]
  have h : patch hD g ⁻¹' many C U r =
      (U ∩ {_x | r < coins.real ((C ∩ D) ∪ (C ∩ Dᶜ ∩ g ⁻¹' U))}) ∪
        {_x | r < coins.real (C ∩ Dᶜ ∩ g ⁻¹' U)} := by
    ext x
    simp only [mem_preimage, many, mem_ofPred_eq, key, mem_union, mem_inter_iff]
    by_cases hx : x ∈ U
    · simp only [hx, true_and, ofPred_true, inter_univ]
      exact ⟨Or.inl, fun h ↦ h.elim id fun h ↦ h.trans_le <| measureReal_mono subset_union_right⟩
    · simp [hx]
  rw [h]
  exact (hU.inter isOpen_const).union isOpen_const

omit [TopologicalSpace X] in
/-- A property that survives a change of the constant value on one cylinder passes from `g` to `f`,
since `g` can be changed into `f` cylinder by cylinder. -/
theorem mix_induction {n : ℕ} {f g : DyadicSteps X} {p : DyadicSteps X → Prop}
    (hf : ∀ s t, initial n s = initial n t → f s = f t)
    (hg : ∀ s t, initial n s = initial n t → g s = g t) (hp : p g)
    (step : ∀ (h : DyadicSteps X) (a : Fin n → Bool),
      (∀ t, h t = f t ∨ h t = g t) → ∀ x y, p (patch (isClopen_cylinder n {a}) h x) →
        p (patch (isClopen_cylinder n {a}) h y)) : p f := by
  classical
  let mix (s : Finset (Fin n → Bool)) : DyadicSteps X :=
    ⟨fun t ↦ if initial n t ∈ s then f t else g t, fun V ↦ by
      have : (fun t ↦ if initial n t ∈ s then f t else g t) ⁻¹' V =
          (initial n ⁻¹' s ∩ f ⁻¹' V) ∪ (initial n ⁻¹' (s : Set (Fin n → Bool))ᶜ ∩ g ⁻¹' V) := by
        ext t
        by_cases h : initial n t ∈ s <;> simp [h]
      rw [this]
      exact ((isClopen_cylinder n _).isOpen.inter (f.isClopen_preimage V).isOpen).union
        ((isClopen_cylinder n _).isOpen.inter (g.isClopen_preimage V).isOpen)⟩
  have hmix (s : Finset (Fin n → Bool)) (t) : mix s t = if initial n t ∈ s then f t else g t := rfl
  suffices H : ∀ s, p (mix s) by
    have : mix Finset.univ = f := ext fun t ↦ by simp [hmix]
    exact this ▸ H Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty =>
    have : mix ∅ = g := ext fun t ↦ by simp [hmix]
    exact this ▸ hp
  | insert a s ha ih =>
    let P := patch (isClopen_cylinder n {a}) (mix s)
    have h1 : P (g (extend a)) = mix s := ext fun t ↦ by
      by_cases h : t ∈ initial n ⁻¹' {a}
      · have h' : initial n t = a := h
        simp only [P, patch_of_mem _ _ _ h]
        rw [hmix, h', ite_eq_right ha, hg t (extend a) (by simpa using h')]
      · simp only [P, patch_of_notMem _ _ _ h]
    have h2 : P (f (extend a)) = mix (insert a s) := ext fun t ↦ by
      by_cases h : t ∈ initial n ⁻¹' {a}
      · have h' : initial n t = a := h
        simp only [P, patch_of_mem _ _ _ h]
        rw [hmix, h', ite_eq_left (Finset.mem_insert_self a s), hf t (extend a) (by simpa using h')]
      · have h' : initial n t ≠ a := h
        simp only [P, patch_of_notMem _ _ _ h]
        rw [hmix, hmix]
        simp [h']
    refine h2 ▸ step (mix s) a (fun t ↦ ?_) _ _ (show p (P (g (extend a))) from h1 ▸ ih)
    rw [hmix]
    split_ifs
    · exact Or.inl rfl
    · exact Or.inr rfl

/-- Changing `g` into `f` cylinder by cylinder stays inside a preconnected subset of any set that
contains every map obtained by one change. -/
theorem exists_isPreconnected [PreconnectedSpace X] {N : Set (DyadicSteps X)} {n : ℕ}
    {f g : DyadicSteps X} (hf : ∀ s t, initial n s = initial n t → f s = f t)
    (hg : ∀ s t, initial n s = initial n t → g s = g t)
    (hN : ∀ (h : DyadicSteps X) (a : Fin n → Bool),
      (∀ t, initial n t ≠ a → h t = f t ∨ h t = g t) → h ∈ N) :
    ∃ T ⊆ N, f ∈ T ∧ g ∈ T ∧ IsPreconnected T := by
  refine mix_induction (p := fun h ↦ ∃ T ⊆ N, h ∈ T ∧ g ∈ T ∧ IsPreconnected T) hf hg
    ⟨{g}, singleton_subset_iff.mpr (hN g (fun _ ↦ false) fun t _ ↦ Or.inr rfl), rfl, rfl,
      isPreconnected_singleton⟩ ?_
  rintro h a hh x y ⟨T, hTN, hx, hgT, hT⟩
  refine ⟨T ∪ range (patch (isClopen_cylinder n {a}) h), union_subset hTN ?_, Or.inr ⟨y, rfl⟩,
    Or.inl hgT, hT.union _ hx ⟨x, rfl⟩ (isPreconnected_range (continuous_patch _ _))⟩
  rintro _ ⟨z, rfl⟩
  refine hN _ a fun t ht ↦ ?_
  rw [patch_of_notMem _ _ _ ht]
  exact hh t

omit [TopologicalSpace X] in
/-- Two step functions depend on the same finitely many coordinates. -/
theorem exists_common_level (f g : DyadicSteps X) (k : ℕ) : ∃ n, k ≤ n ∧
    (∀ s t, initial n s = initial n t → f s = f t) ∧
      ∀ s t, initial n s = initial n t → g s = g t := by
  obtain ⟨m, hm⟩ := f.exists_level
  obtain ⟨n, hn⟩ := g.exists_level
  have key {i j : ℕ} (h : i ≤ j) {s t : ℕ → Bool} (e : initial j s = initial j t) :
      initial i s = initial i t := funext fun l ↦ congrFun e ⟨l, l.isLt.trans_le h⟩
  exact ⟨k ⊔ m ⊔ n, le_sup_left.trans le_sup_left,
    fun s t h ↦ hm s t (key (le_sup_right.trans le_sup_left) h),
    fun s t h ↦ hn s t (key le_sup_right h)⟩

/-- The basic neighbourhoods are connected when the values lie in a connected space. -/
theorem isPreconnected_near [PreconnectedSpace X] (f : DyadicSteps X) {U : X → Set X}
    (hU : ∀ x, x ∈ U x) (r : ℝ) : IsPreconnected (near f U r) := by
  refine isPreconnected_of_forall f fun g hg ↦ ?_
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (sub_pos.mpr (show r < _ from hg))
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨n, hkn, hf, hg'⟩ := exists_common_level f g k
  refine exists_isPreconnected hf hg' fun h a hh ↦ ?_
  have h1 : {t | g t ∈ U (f t)} ⊆ {t | h t ∈ U (f t)} ∪ initial n ⁻¹' {a} := by
    intro t ht
    by_cases e : initial n t = a
    · exact Or.inr e
    · rcases hh t e with e | e
      · exact Or.inl (by rw [mem_ofPred_eq, e]; exact hU _)
      · exact Or.inl (by rwa [mem_ofPred_eq, e])
  have h2 := (measureReal_mono h1 (μ := coins)).trans (measureReal_union_le _ _)
  have h3 : (1 / 2 : ℝ) ^ n ≤ (1 / 2) ^ k := pow_le_pow_of_le_one (by norm_num) (by norm_num) hkn
  rw [coins_cylinder] at h2
  change r < coins.real {t | h t ∈ U (f t)}
  linarith

/-- Step functions with values in a connected space form a connected space. -/
theorem preconnectedSpace [PreconnectedSpace X] : PreconnectedSpace (DyadicSteps X) := by
  refine ⟨isPreconnected_of_forall_pair fun f _ g _ ↦ ?_⟩
  obtain ⟨n, _, hf, hg⟩ := exists_common_level f g 0
  exact exists_isPreconnected hf hg fun _ _ _ ↦ mem_univ _

/-- Step functions with values in a connected space form a locally connected space. -/
theorem locallyConnectedSpace [PreconnectedSpace X] : LocallyConnectedSpace (DyadicSteps X) := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun f W hW ↦ ?_
  obtain ⟨U, r, hr, hU, h⟩ := exists_near_subset hW
  exact ⟨near f U r,
    (isOpen_near f (fun x ↦ (hU x).2) r).mem_nhds (mem_near f (fun x ↦ (hU x).1) hr),
    isPreconnected_near f (fun x ↦ (hU x).1) r, h⟩

end DyadicSteps

end TopologyByExample
