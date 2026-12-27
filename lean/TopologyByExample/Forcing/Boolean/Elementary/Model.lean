/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.Elementary
public import TopologyByExample.Forcing.Boolean.Elementary.Size
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Elementary submodels of `H(θ)^V`

Defines the hierarchy of elementary submodels of `H(θ)^V`:
- `ElemModel V θ K`: any internal elementary submodel `K ≺ H(θ)^V` (no `ω₁^V ⊆ K`).
- `CountableElemModel V θ K`: countable `K ≺ H(θ)^V` (wraps `IsCountableElemSubmodel`).
- `Pane V θ K`: `K ≺ H(θ)^V` containing every countable ordinal (`ω₁^V ⊆ K`).

Shared closure and reflection helpers (`find`, `unique`, `sep`, `lookup`, `entry`,
`pair`, `unpair`, `empty`, `omega`, `first`, `listed`) live on `ElemModel`, while
`list` and `small` (for `ℵ₁`-sized sets) live on `Pane`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- Surjectivity `IsSurjection (ρ a) (ρ b) (ρ f)` is `PureDelta0`. -/
theorem pure_surj (a b f : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsSurjection (ρ a) (ρ b) (ρ f) :=
  (PureDelta0.isFunc a b f).and
    (PureDelta0.ball b (PureDelta0.bex (a + 1) (PureDelta0.pair_mem 0 1 (f + 2))))

/-- Function application `ρ y = apply (ρ f) (ρ x)` is `PureDelta0`. -/
theorem pure_apply (f x y : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ y = apply (ρ f) (ρ x) := by
  have hraw : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ s ∈ p, ∃ b ∈ s, p = ZFSet.pair (ρ 1) b ∧ z ∈ b) ∧
      (∀ p ∈ ρ 0, ∀ s ∈ p, ∀ b ∈ s, p = ZFSet.pair (ρ 1) b →
        ∀ z ∈ b, z ∈ ρ 2) := by
    pure_delta0
  refine (hraw.reindex (fun | 0 => f | 1 => x | _ => y)).of_iff fun ρ ↦ ?_
  simp only [Function.comp_apply]
  have hmem (z : ZFSet.{u}) :
      z ∈ apply (ρ f) (ρ x) ↔
        ∃ p ∈ ρ f, ∃ s ∈ p, ∃ b ∈ s, p = ZFSet.pair (ρ x) b ∧ z ∈ b := by
    unfold apply
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨b, hb, hzb⟩
      have hpr := (ZFSet.mem_sep.mp hb).2
      exact ⟨ZFSet.pair (ρ x) b, hpr, {ρ x, b}, ZFSet.mem_pair.mpr (.inr rfl),
        b, ZFSet.mem_pair.mpr (.inr rfl), rfl, hzb⟩
    · rintro ⟨p, hp, _, _, b, _, rfl, hzb⟩
      exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ x, hp⟩, hp⟩, hzb⟩
  constructor
  · rintro ⟨h1, h2⟩; ext z
    exact ⟨fun hz ↦ (hmem z).mpr (h1 z hz),
      fun hz ↦ let ⟨p, hp, s, hs, b, hb, he, hzb⟩ := (hmem z).mp hz; h2 p hp s hs b hb he z hzb⟩
  · intro he; rw [he]
    exact ⟨fun z hz ↦ (hmem z).mp hz,
      fun p hp s hs b hb he' z hzb ↦ (hmem z).mpr ⟨p, hp, s, hs, b, hb, he', hzb⟩⟩

/-- An internal elementary submodel `K ≺ H(θ)^V` (with no `ω₁^V ⊆ K` requirement). -/
structure ElemModel (V : Set ZFSet.{u}) [TransitiveModel V] (θ K : ZFSet.{u}) : Prop
    extends HThetaSize V θ where
  /-- `K` belongs to `V`. -/
  internal : K ∈ V
  /-- `K` is an elementary submodel of `H(θ)^V`. -/
  elem : IsElemSubmodel (heredCardLtIn V θ) K
  /-- `K` is nonempty. -/
  nonempty : ∃ a, a ∈ K

/-- A countable elementary submodel `K ≺ H(θ)^V`. -/
structure CountableElemModel (V : Set ZFSet.{u}) [TransitiveModel V] (θ K : ZFSet.{u}) : Prop
    extends ElemModel V θ K where
  /-- `K` is countable in `V`. -/
  countable : IsCountableIn V K

/-- An elementary submodel `K ≺ H(θ)^V` containing every countable ordinal. -/
structure Pane (V : Set ZFSet.{u}) [TransitiveModel V] (θ K : ZFSet.{u}) : Prop
    extends ElemModel V θ K where
  /-- Every countable ordinal belongs to `K`. -/
  all : aleph1In V ⊆ K

namespace ElemModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A f x y : ZFSet.{u}}
  (h : ElemModel V θ K)
include h

/-- Every element of `K` belongs to `H(θ)^V`. -/
theorem member (hx : x ∈ K) : x ∈ HThetaSpace V θ := h.elem.1 hx

/-- Every element of `K` belongs to `V`. -/
theorem inside (hx : x ∈ K) : x ∈ V := trans h.internal hx

/-- `∅ ∈ K`. -/
theorem empty : (∅ : ZFSet.{u}) ∈ K :=
  elemSubmodel_empty_mem h.mem h.regular h.omega h.elem h.nonempty

/-- `ω ∈ K`. -/
theorem omega_in : ZFSet.omega.{u} ∈ K :=
  elemSubmodel_omega_mem h.mem h.regular h.omega h.elem h.nonempty

/-- `ω ⊆ K`. -/
theorem omega_sub : ZFSet.omega.{u} ⊆ K :=
  elemSubmodel_omega_subset h.mem h.regular h.omega h.elem h.nonempty

/-- `ω₁^V ∈ K`. -/
theorem first : aleph1In V ∈ K :=
  elemSubmodel_aleph1In_mem h.mem h.regular h.large h.elem h.nonempty

/-- Closure under unordered pairs. -/
theorem upair (hx : x ∈ K) (hy : y ∈ K) : ({x, y} : ZFSet.{u}) ∈ K :=
  elemSubmodel_upair_mem h.mem h.regular h.omega h.elem hx hy

/-- Closure under singletons. -/
theorem singleton (hx : x ∈ K) : ({x} : ZFSet.{u}) ∈ K := by
  simpa only [ZFSet.pair_eq_singleton] using h.upair hx hx

/-- Closure under ordered pairs. -/
theorem pair (hx : x ∈ K) (hy : y ∈ K) : ZFSet.pair x y ∈ K :=
  elemSubmodel_pair_mem h.mem h.regular h.omega h.elem hx hy

/-- Closure under projections from ordered pairs. -/
theorem unpair (hxy : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
  elemSubmodel_pair_proj_mem h.mem h.regular h.elem hxy

/-- Closure under binary unions. -/
theorem union (hx : x ∈ K) (hy : y ∈ K) : x ∪ y ∈ K :=
  elemSubmodel_union_mem h.mem h.regular h.omega h.elem hx hy

/-- Closure under `insert`. -/
theorem insert (hx : x ∈ K) (hy : y ∈ K) : insert x y ∈ K :=
  elemSubmodel_insert_mem h.mem h.regular h.omega h.elem hx hy

/-- Any finite list of elements of `K` yields an environment valued in `K`. -/
theorem listed {l : List ZFSet.{u}} (hl : ∀ z ∈ l, z ∈ K) (j : ℕ) : envOfList l j ∈ K := by
  unfold envOfList
  by_cases hj : j < l.length
  · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
  simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
    using h.empty

/-- Find a witness in `K` for a `PureDelta0` predicate with parameters in `K`. -/
theorem find {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ z ∈ l, z ∈ K)
    {P : ZFSet.{u} → Prop} (he : ∀ z ∈ HThetaSpace V θ, R (envCons z (envOfList l)) ↔ P z)
    (hw : ∃ z ∈ HThetaSpace V θ, P z) : ∃ z ∈ K, P z := by
  obtain ⟨φ, -, hφ⟩ := hr
  have hv (z) (hz : z ∈ HThetaSpace V θ) :
      Realize (HThetaSpace V θ) φ (envCons z (envOfList l)) ↔ P z :=
    (hφ _ (fun _ _ ha hb ↦ h.down ha hb) _ (fun i ↦ by
      cases i <;> [exact hz; exact h.member (h.listed hl _)])).trans (he z hz)
  obtain ⟨z, hz, hp⟩ := hw
  obtain ⟨w, hwK, hreal⟩ := elemSubmodel_witness h.elem (h.listed hl)
    (φ := φ) ⟨z, hz, (hv z hz).mpr hp⟩
  exact ⟨w, hwK, (hv w (h.member hwK)).mp hreal⟩

/-- Unique-definition reflection for a `PureDelta0` predicate with parameters in `K`. -/
theorem unique {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ z ∈ l, z ∈ K)
    {d : ZFSet.{u}} (hd : d ∈ HThetaSpace V θ)
    (he : ∀ z ∈ HThetaSpace V θ, R (envCons z (envOfList l)) ↔ z = d) : d ∈ K := by
  obtain ⟨w, hwK, hw⟩ := h.find hr l hl he ⟨d, hd, rfl⟩
  exact hw ▸ hwK

/-- Separation by a `PureDelta0` predicate with parameters in `K`. -/
theorem sep {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ z ∈ l, z ∈ K)
    (ha : A ∈ K) {P : ZFSet.{u} → Prop}
    (he : ∀ z ∈ A, R (envCons z (envOfList l)) ↔ P z) : ZFSet.sep P A ∈ K := by
  have hm := hr.toDefinable1 (M := V) l fun z hz ↦ h.inside (hl z hz)
  have heq : ZFSet.sep (fun z ↦ R (envCons z (envOfList l))) A = ZFSet.sep P A := by
    ext z; rw [ZFSet.mem_sep, ZFSet.mem_sep]; exact and_congr_right (he z)
  have hmem : ZFSet.sep P A ∈ V := heq ▸ sep_mem_of_definable hm (h.inside ha)
  have hH : ZFSet.sep P A ∈ HThetaSpace V θ := h.subset hmem (h.member ha) ZFSet.sep_subset
  obtain ⟨φ, -, hφ⟩ := hr
  refine elemSubmodel_sep_mem h.elem (heredCardLtIn_isTransitive h.mem h.regular.1)
    (φ := φ) (h.listed hl) ha hH ZFSet.sep_subset fun z hz ↦ ?_
  rw [hφ _ (fun _ _ hu hv ↦ h.down hu hv) _ (fun i ↦ by
    cases i <;> [exact h.down (h.member ha) hz; exact h.member (h.listed hl _)])]
  rw [ZFSet.mem_sep, he z hz, and_iff_right hz]

/-- Every element of a countable set in `K` belongs to `K`. -/
theorem countable_sub (ha : A ∈ K) (hc : IsCountableIn V A) : A ⊆ K :=
  elemSubmodel_countable_subset h.mem h.regular h.omega h.elem ha hc

/-- Reading a value of an internal function at a model parameter. -/
theorem entry (hf : f ∈ K) (hn : IsFunction f) (hx : x ∈ K) (hp : ZFSet.pair x y ∈ f) :
    y ∈ K := by
  have hpair := h.down (h.member hf) hp
  have hyH := h.down (h.down hpair (show ({x, y} : ZFSet) ∈ ZFSet.pair x y by
    simp [ZFSet.pair])) (show y ∈ ({x, y} : ZFSet) by simp)
  obtain ⟨z, hz, he⟩ := h.find (PureDelta0.pair_mem 1 0 2) [x, f] (by simp [hx, hf])
    (P := fun z ↦ ZFSet.pair x z ∈ f) (fun _ _ ↦ Iff.rfl) ⟨y, hyH, hp⟩
  exact hn.2 _ _ _ he hp ▸ hz

/-- Function application `apply f x` stays in `K` (with `∅` default off `dom f`). -/
theorem lookup (hf : f ∈ K) (hx : x ∈ K) : apply f x ∈ K := by
  have hH : apply f x ∈ HThetaSpace V θ :=
    h.subset (apply_mem (h.inside hf) (h.inside hx))
      (h.sUnion (h.sUnion (h.sUnion (h.member hf)))) fun z hz ↦ by
        obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
        have hpair := (ZFSet.mem_sep.mp hy).2
        exact ZFSet.mem_sUnion.mpr ⟨y,
          ZFSet.mem_sUnion.mpr ⟨({x, y} : ZFSet.{u}),
            ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x y, hpair, ZFSet.mem_pair.mpr (.inr rfl)⟩,
            ZFSet.mem_pair.mpr (.inr rfl)⟩, hzy⟩
  exact h.unique (pure_apply 1 2 0) [f, x] (by simp [hf, hx]) hH (fun _ _ ↦ Iff.rfl)

/-- Every `ElemModel` gives a `CountableElemModel` when `K` is countable in `V`. -/
theorem toCountable (hc : IsCountableIn V K) : CountableElemModel V θ K :=
  ⟨h, hc⟩

end ElemModel

namespace CountableElemModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- Convert to `Forcing.IsCountableElemSubmodel`. -/
theorem toIsCountableElemSubmodel (h : CountableElemModel V θ K) :
    IsCountableElemSubmodel V K (heredCardLtIn V θ) :=
  ⟨h.internal, h.countable, h.elem⟩

/-- Construct from `HThetaSize` and `IsCountableElemSubmodel` (assuming `K` nonempty). -/
theorem ofIsCountableElemSubmodel (s : HThetaSize V θ)
    (hc : IsCountableElemSubmodel V K (heredCardLtIn V θ)) (hne : ∃ a, a ∈ K) :
    CountableElemModel V θ K :=
  ⟨⟨s, hc.1, hc.2.2, hne⟩, hc.2.1⟩

/-- `K ∩ ω₁^V` is a countable ordinal strictly below `ω₁^V`. -/
theorem inter_aleph1_isOrdinal (h : CountableElemModel V θ K) :
    ZFSet.IsOrdinal (K ∩ aleph1In V) ∧ K ∩ aleph1In V ∈ aleph1In V :=
  elemSubmodel_inter_aleph1In_isOrdinal h.mem h.regular h.large h.toIsCountableElemSubmodel

end CountableElemModel

namespace Pane

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A x : ZFSet.{u}} (h : Pane V θ K)
include h

/-- Enumerate a nonempty set of size `≤ ℵ₁` in `K` by a surjection from `ω₁^V` in `K`. -/
theorem list (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) (hx : x ∈ A) :
    ∃ f ∈ K, IsSurjection (aleph1In V) A f := by
  obtain ⟨f, hf, he⟩ := hasSurjectionIn_of_hasInjectionIn (h.inside ha) aleph1In_mem hx hs
  have hfH := h.subset hf (h.prod (h.member h.first) (h.member ha)) he.1.1
  exact h.find (pure_surj 1 2 0) [aleph1In V, A] (by simp [h.first, ha])
    (fun _ _ ↦ Iff.rfl) ⟨f, hfH, he⟩

/-- Every element of a set of size `≤ ℵ₁` belonging to `K` lies in `K`. -/
theorem small (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) : A ⊆ K := by
  intro y hy
  obtain ⟨f, hf, he⟩ := h.list ha hs hy
  obtain ⟨j, hj, hjp⟩ := he.2 y hy
  exact h.entry hf (isFunction_of_isFunc he.1) (h.all hj) hjp

end Pane

end TopologyByExample.Forcing.Elementary
