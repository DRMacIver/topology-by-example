/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Fan
public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice

/-!
# Guides, and unions of names

Let `N` be a countable elementary submodel. A *guide* consists of a path `b` through the finite
sequences of `N`, generic over `N`, and of a sequence `v` of sets which almost contains each narrow
sequence of the form `n ↦ Φ (b n)` with `Φ` in `N`.

Two names for functions with finite sets as values can be joined: the values of the new name are
the unions of the values from some place on, and the values of the first name before this place. In
this way one name, whose values along the path are contained in `v` at all places, takes care of
any number of names whose values are contained in `v` from some places on.

We also prove that choices for a definable relation can be made in all elementary submodels which
contain one parameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b v : ℕ → ZFSet.{u}}
  {A B C D E F F₀ F' H K L N S T T₀ T' W X X' Y Y' Z Δ Θ Φ Ψ Ψ' c e i j k m n r s t w x y z z₀ θ σ :
    ZFSet.{u}}

/-! ### Reflection -/

/-- Choices for a definable relation can be made in elementary submodels which contain one
parameter. -/
theorem exists_reflecting {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) (hB : B ∈ V) :
    ∃ P ∈ V, ∀ θ N, Model V θ N → P ∈ N → ∀ x ∈ N, x ∈ B → (∃ y ∈ V, R x y) → ∃ y ∈ N, R x y := by
  let B' := ZFSet.sep (fun x ↦ ∃ y ∈ V, R x y) B
  have hB' : B' ∈ V := sep_mem_of_definable (by zfdef [hR]) hB
  obtain ⟨C, hC, h⟩ := collection_of_definable hR hB' fun x hx ↦ (ZFSet.mem_sep.mp hx).2
  let P := ZFSet.pairSep R B C
  have hP : P ∈ V := pairSep_mem hR hB hC
  refine ⟨_, pair_mem hC hP, fun θ N hm hPN x hx hxB hex ↦ ?_⟩
  obtain ⟨hCN, hPN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hPN
  obtain ⟨y, hy, hxy⟩ := h x (ZFSet.mem_sep.mpr ⟨hxB, hex⟩)
  obtain ⟨y', hy', h'⟩ := hm.pick (hm.section_mem hCN hPN hx)
    ⟨y, ZFSet.mem_sep.mpr ⟨hy, ZFSet.mem_pairSep.mpr ⟨x, hxB, y, hy, rfl, hxy⟩⟩⟩
  obtain ⟨_, _, _, _, he, h'⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp h').2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨y', hy', h'⟩

/-- Values of functions in a submodel belong to the submodel. -/
theorem value_mem (hm : Model V θ N) (hσ : σ ∈ N) (ht : t ∈ N) (hw : ZFSet.pair t w ∈ σ)
    (hu : ∀ w', ZFSet.pair t w' ∈ σ → w' = w) : w ∈ N := by
  have hh := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have h1 := hh _ (hm.elem.2.2.1 hσ) hw
  have h2 := hh _ (hh _ h1 (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
  obtain ⟨φ, _, hφ⟩ := PureDelta0.pair_mem.{u} 1 0 2
  let ρ := fun (i : ℕ) ↦ if i = 0 then t else σ
  have hρ (i) : ρ i ∈ N := by unfold ρ; split <;> assumption
  refine elemSubmodel_mem_of_unique_def hm.elem.2.2 (φ := φ) hρ h2 fun x hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact hm.elem.2.2.1 (hρ i))]
  exact ⟨fun h ↦ hu x h, fun h ↦ h ▸ hw⟩

/-! ### Guides -/

/-- The path `b` is generic over `N`, and the sequence `v` almost contains the narrow sequences
which are read from the path by functions in `N`. -/
structure Guide (V : Set ZFSet.{u}) [TransitiveModel V] (N A W : ZFSet.{u}) (b v : ℕ → ZFSet.{u}) :
    Prop where
  seq : ∀ n, b n ∈ finSeqs A
  inN : ∀ n, b n ∈ N
  length : ∀ n, dom (b n) = zfNat n
  mono : ∀ {m n}, m ≤ n → b m ⊆ b n
  path : ∃ β ∈ V, ∀ n x, ZFSet.pair n x ∈ β ↔ ∃ m : ℕ, n = zfNat m ∧ x = b m
  sets : ∃ γ ∈ V, ∀ n x, ZFSet.pair n x ∈ γ ↔ ∃ m : ℕ, n = zfNat m ∧ x = v m
  generic : ∀ D ∈ N, D ⊆ finSeqs A → (∀ s ∈ finSeqs A, ∃ t ∈ D, s ⊆ t) → ∃ n, b n ∈ D
  covers : ∀ Φ ∈ N, ∀ j ∈ ZFSet.omega.{u}, (∀ t X X', ZFSet.pair t X ∈ Φ → ZFSet.pair t X' ∈ Φ →
    X = X') → (∀ t ∈ finSeqs A, ∃ X, ZFSet.pair t X ∈ Φ ∧ ZFSet.pair j (ZFSet.pair t X) ∈ W) →
      ∃ m, ∀ n ≥ m, ∀ X, ZFSet.pair (b n) X ∈ Φ → X ⊆ v n

/-- The values of `Y'` at sequences of length at least `m` contain the values of `Z`. -/
def Above (V : Set ZFSet.{u}) (m Z Y' : ZFSet.{u}) : Prop :=
  ∀ r ∈ V, ∀ t ∈ V, ∀ X ∈ V, ZFSet.pair r (ZFSet.pair t X) ∈ Y' → m ⊆ dom t →
    ∃ X' ∈ V, X' ⊆ X ∧ ZFSet.pair r (ZFSet.pair t X') ∈ Z

/-! ### Joining two names -/

/-- The set `U` is the union of `X` and `X'` if `t` has length at least `m`, and otherwise `X`. -/
def Mix (m t X X' U : ZFSet.{u}) : Prop :=
  m ⊆ dom t ∧ (∀ a ∈ U, a ∈ X ∨ a ∈ X') ∧ X ⊆ U ∧ X' ⊆ U ∨ ¬m ⊆ dom t ∧ U = X

theorem Mix.left {U : ZFSet.{u}} (h : Mix m t X X' U) : X ⊆ U := by
  rcases h with ⟨-, -, h, -⟩ | ⟨-, rfl⟩
  · exact h
  · exact fun _ h ↦ h

theorem Mix.right {U : ZFSet.{u}} (h : Mix m t X X' U) (hm : m ⊆ dom t) : X' ⊆ U := by
  rcases h with ⟨-, -, -, h⟩ | ⟨h, -⟩
  · exact h
  · exact (h hm).elim

theorem Mix.eq_union {U : ZFSet.{u}} (h : Mix m t X X' U) (hm : m ⊆ dom t) : U = X ∪ X' := by
  rcases h with ⟨-, h1, h2, h3⟩ | ⟨h, -⟩
  · exact ZFSet.ext fun a ↦ ⟨fun h ↦ ZFSet.mem_union.mpr (h1 a h),
      fun h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ h2 h) fun h ↦ h3 h⟩
  · exact (h hm).elim

theorem Mix.unique {U U' : ZFSet.{u}} (h : Mix m t X X' U) (h' : Mix m t X X' U') : U = U' := by
  by_cases hm : m ⊆ dom t
  · rw [h.eq_union hm, h'.eq_union hm]
  · rcases h with ⟨h, -⟩ | ⟨-, rfl⟩
    · exact (hm h).elim
    rcases h' with ⟨h, -⟩ | ⟨-, rfl⟩
    · exact (hm h).elim
    rfl

theorem exists_mix (m t X X' : ZFSet.{u}) : ∃ U, Mix m t X X' U ∧ (U = X ∨ U = X ∪ X') := by
  by_cases h : m ⊆ dom t
  · exact ⟨X ∪ X', .inl ⟨h, fun a h ↦ ZFSet.mem_union.mp h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩, .inr rfl⟩
  · exact ⟨X, .inr ⟨h, rfl⟩, .inl rfl⟩

/-- The name `Y'` and the function `Ψ'` consist of the unions of the values from the place `m`
on. -/
def Joined (V : Set ZFSet.{u}) (E A Y Z Ψ Φ m Y' Ψ' : ZFSet.{u}) : Prop :=
  (∀ w ∈ Y', ∃ r ∈ E, ∃ t ∈ finSeqs A, ∃ X ∈ V, w = ZFSet.pair r (ZFSet.pair t X)) ∧
  (∀ r ∈ E, ∀ t ∈ finSeqs A, ∀ U ∈ V, ZFSet.pair r (ZFSet.pair t U) ∈ Y' ↔ ∃ X ∈ V, ∃ X' ∈ V,
    ZFSet.pair r (ZFSet.pair t X) ∈ Y ∧ ZFSet.pair r (ZFSet.pair t X') ∈ Z ∧ Mix m t X X' U) ∧
  (∀ w ∈ Ψ', ∃ t ∈ finSeqs A, ∃ X ∈ V, w = ZFSet.pair t X) ∧
  ∀ t ∈ finSeqs A, ∀ U ∈ V, ZFSet.pair t U ∈ Ψ' ↔ ∃ X ∈ V, ∃ X' ∈ V,
    ZFSet.pair t X ∈ Ψ ∧ ZFSet.pair t X' ∈ Φ ∧ Mix m t X X' U

private theorem Widths.raise (hW : Widths V A B K W) {k l : ℕ} (h : k ≤ l)
    (hX : ZFSet.pair (zfNat k) (ZFSet.pair t X) ∈ W) :
    ZFSet.pair (zfNat l) (ZFSet.pair t X) ∈ W := by
  induction h with
  | refl => exact hX
  | step _ ih => exact hW.mono ih

theorem Name.mem_parts (hY : Name V E A W j Y) (hYV : Y ∈ V)
    (h : ZFSet.pair r (ZFSet.pair t X) ∈ Y) : r ∈ E ∧ t ∈ finSeqs A ∧ X ∈ V := by
  obtain ⟨r', hr, t', ht, X', he⟩ := hY.sub _ h
  obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  have h1 := trans (trans hYV h) (ZFSet.mem_pair.mpr (.inr rfl))
  have h2 := trans h1 (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨hr, ht, trans (trans h2 (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))⟩

theorem pair_mem_parts (h : ZFSet.pair x y ∈ V) : x ∈ V ∧ y ∈ V := by
  have h' := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h' (ZFSet.mem_pair.mpr (.inl rfl)), trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- Joining two names gives a name. -/
theorem Joined.name (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u})
    (hYV : Y ∈ V) (hZV : Z ∈ V) (h : Joined V E A Y Z Ψ Φ m Y' Ψ') :
    ∃ k ∈ ZFSet.omega.{u}, Name V E A W k Y' := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨h1, h2, -, -⟩ := h
  have hparts {r t U} (h : ZFSet.pair r (ZFSet.pair t U) ∈ Y') :
      r ∈ E ∧ t ∈ finSeqs A ∧ U ∈ V := by
    obtain ⟨r', hr, t', ht, X', hX, he⟩ := h1 _ h
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨hr, ht, hX⟩
  have key {r t U} (h : ZFSet.pair r (ZFSet.pair t U) ∈ Y') : ∃ X ∈ V, ∃ X' ∈ V,
      ZFSet.pair r (ZFSet.pair t X) ∈ Y ∧ ZFSet.pair r (ZFSet.pair t X') ∈ Z ∧
        Mix m t X X' U := by
    obtain ⟨hr, ht, hU⟩ := hparts h
    exact (h2 r hr t ht U hU).mp h
  refine ⟨zfNat (max i j + 1), zfNat_mem_omega _, fun w hw ↦ ?_, fun {r t U} h ↦ ?_,
    fun r hr t ht ↦ ?_, fun {r r' t U} h hr' hle ↦ ?_, fun {r t U U'} h h' ↦ ?_⟩
  · obtain ⟨r, hr, t, ht, X, -, he⟩ := h1 w hw
    exact ⟨r, hr, t, ht, X, he⟩
  · obtain ⟨X, -, X', -, h3, h4, h5⟩ := key h
    have h6 := hW.raise (le_max_left i j) (hY.width h3)
    have h7 := hW.raise (le_max_right i j) (hZ.width h4)
    by_cases hm : m ⊆ dom t
    · exact h5.eq_union hm ▸ hW.union h6 h7
    · rcases h5 with ⟨h, -⟩ | ⟨-, rfl⟩
      · exact (hm h).elim
      · exact hW.mono h6
  · obtain ⟨r₁, hr₁, hle₁, X, hX⟩ := hY.dense r hr t ht
    obtain ⟨r₂, hr₂, hle₂, X', hX'⟩ := hZ.dense r₁ hr₁ t ht
    obtain ⟨U, hU, hU'⟩ := exists_mix m t X X'
    have h3 := (hY.mem_parts hYV hX).2.2
    have h4 := (hZ.mem_parts hZV hX').2.2
    have hUV : U ∈ V := by
      rcases hU' with rfl | rfl
      · exact h3
      · exact union_mem h3 h4
    exact ⟨r₂, hr₂, hle₂.trans hle₁, U, (h2 r₂ hr₂ t ht U hUV).mpr
      ⟨X, h3, X', h4, hY.down hX hr₂ hle₂, hX', hU⟩⟩
  · obtain ⟨X, h3, X', h4, h5, h6, h7⟩ := key h
    obtain ⟨-, ht, hU⟩ := hparts h
    exact (h2 r' hr' t ht U hU).mpr ⟨X, h3, X', h4, hY.down h5 hr' hle, hZ.down h6 hr' hle, h7⟩
  · obtain ⟨X₁, -, X₂, -, h3, h4, h5⟩ := key h
    obtain ⟨X₃, -, X₄, -, h6, h7, h8⟩ := key h'
    obtain rfl := hY.unique h3 h6
    obtain rfl := hZ.unique h4 h7
    exact h5.unique h8

omit [TransitiveModel V] in
/-- The joined name has values above the values of both names. -/
theorem Joined.above (h : Joined V E A Y Z Ψ Φ m Y' Ψ') : Above V ∅ Y Y' ∧ Above V m Z Y' := by
  obtain ⟨h1, h2, -, -⟩ := h
  have key {r t U} (h : ZFSet.pair r (ZFSet.pair t U) ∈ Y') : ∃ X ∈ V, ∃ X' ∈ V,
      ZFSet.pair r (ZFSet.pair t X) ∈ Y ∧ ZFSet.pair r (ZFSet.pair t X') ∈ Z ∧
        Mix m t X X' U := by
    obtain ⟨r', hr, t', ht, X', hX, he⟩ := h1 _ h
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact (h2 r hr t ht U hX).mp h
  refine ⟨fun r _ t _ U _ h _ ↦ ?_, fun r _ t _ U _ h hm ↦ ?_⟩
  · obtain ⟨X, hX, X', -, h3, -, h5⟩ := key h
    exact ⟨X, hX, h5.left, h3⟩
  · obtain ⟨X, -, X', hX', -, h4, h5⟩ := key h
    exact ⟨X', hX', h5.right hm, h4⟩

/-- A fan for two names is a fan for the joined name. -/
theorem Joined.fan (hY : Name V E A W i Y) (hYV : Y ∈ V) (hZ : Name V E A W j Z) (hZV : Z ∈ V)
    (hf : Fan V E A Y Z T F z Ψ Φ) (h : Joined V E A Y Z Ψ Φ m Y' Ψ') :
    Fan V E A Y' Y' T F z Ψ' Ψ' := by
  obtain ⟨-, h2, h3, h4⟩ := h
  have key {t U} (h : ZFSet.pair t U ∈ Ψ') : ∃ X ∈ V, ∃ X' ∈ V, ZFSet.pair t X ∈ Ψ ∧
      ZFSet.pair t X' ∈ Φ ∧ Mix m t X X' U := by
    obtain ⟨t', ht, X', hX, he⟩ := h3 _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (h4 t ht U hX).mp h
  have hfun {t U U'} (h : ZFSet.pair t U ∈ Ψ') (h' : ZFSet.pair t U' ∈ Ψ') : U = U' := by
    obtain ⟨X₁, -, X₂, -, h5, h6, h7⟩ := key h
    obtain ⟨X₃, -, X₄, -, h8, h9, h10⟩ := key h'
    obtain rfl := hf.func h5 h8
    obtain rfl := hf.func' h6 h9
    exact h7.unique h10
  have hsub (w) (hw : w ∈ Ψ') : ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X := by
    obtain ⟨t, ht, X, -, he⟩ := h3 w hw
    exact ⟨t, ht, X, he⟩
  refine ⟨hf.cond, hf.curve, hf.point, hf.branch, hfun, hfun, hsub, hsub, fun t ht ↦ ?_⟩
  obtain ⟨S, H, h5, h6, h7, h8⟩ := hf.decides t ht
  refine ⟨S, H, h5, h6, h7, fun s hs hst ↦ ?_⟩
  obtain ⟨⟨X, hX, hXY⟩, X', hX', hXZ⟩ := h8 s hs hst
  obtain ⟨U, hU, hU'⟩ := exists_mix m s X X'
  have h9 := (hY.mem_parts hYV hXY).2.2
  have h10 := (hZ.mem_parts hZV hXZ).2.2
  have hUV : U ∈ V := by
    rcases hU' with rfl | rfl
    · exact h9
    · exact union_mem h9 h10
  have : ∃ X, ZFSet.pair s X ∈ Ψ' ∧ ZFSet.pair (ZFSet.pair S H) (ZFSet.pair s X) ∈ Y' :=
    ⟨U, (h4 s hs U hUV).mpr ⟨X, h9, X', h10, hX, hX', hU⟩,
      (h2 _ h5 s hs U hUV).mpr ⟨X, h9, X', h10, hXY, hXZ, hU⟩⟩
  exact ⟨this, this⟩

/-- Names and functions can be joined in the model. -/
theorem exists_joined (hEV : E ∈ V) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hYV : Y ∈ V) (hZ : Name V E A W j Z) (hZV : Z ∈ V) (hf : Fan V E A Y Z T F z Ψ Φ)
    (hΨ : Ψ ∈ V) (hΦ : Φ ∈ V) (hm : m ∈ V) : ∃ Y' ∈ V, ∃ Ψ' ∈ V, Joined V E A Y Z Ψ Φ m Y' Ψ' := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  -- a set which contains all unions
  obtain ⟨C, hC, hCs⟩ := collection_of_definable (M := V) (a := ZFSet.prod B B)
    (P := fun c U ↦ ∃ X ∈ B, ∃ X' ∈ B, c = ZFSet.pair X X' ∧ (∀ a ∈ U, a ∈ X ∨ a ∈ X') ∧
      X ⊆ U ∧ X' ⊆ U) (by zfdef) (prod_mem hB hB) fun c hc ↦ by
      obtain ⟨X, hX, X', hX', rfl⟩ := ZFSet.mem_prod.mp hc
      exact ⟨X ∪ X', union_mem (trans hB hX) (trans hB hX'), X, hX, X', hX', rfl,
        fun a h ↦ ZFSet.mem_union.mp h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  have hBC := union_mem hB hC
  have hin {t X X' U} (hX : X ∈ B) (hX' : X' ∈ B) (h : Mix m t X X' U) : U ∈ B ∪ C := by
    by_cases hd : m ⊆ dom t
    · obtain ⟨U', hU', X₁, -, X₂, -, he, h1, h2, h3⟩ := hCs _ (ZFSet.pair_mem_prod.mpr ⟨hX, hX'⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := h.unique (.inl ⟨hd, h1, h2, h3⟩)
      exact ZFSet.mem_union.mpr (.inr hU')
    · rcases h with ⟨h, -⟩ | ⟨-, rfl⟩
      · exact (hd h).elim
      · exact ZFSet.mem_union.mpr (.inl hX)
  have hvalY {r t X} (h : ZFSet.pair r (ZFSet.pair t X) ∈ Y) : X ∈ B := by
    obtain ⟨_, -, _, -, _, hX, he⟩ := hW.sub _ (hY.width h)
    obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.pair_inj.mp he).2 ▸ hX
  have hvalZ {r t X} (h : ZFSet.pair r (ZFSet.pair t X) ∈ Z) : X ∈ B := by
    obtain ⟨_, -, _, -, _, hX, he⟩ := hW.sub _ (hZ.width h)
    obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.pair_inj.mp he).2 ▸ hX
  have hvalF {t X X'} (h : ZFSet.pair t X ∈ Ψ) (h' : ZFSet.pair t X' ∈ Φ) : X ∈ B ∧ X' ∈ B := by
    obtain ⟨t', ht, X₁, he⟩ := hf.sub _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨S, H, -, -, -, h1⟩ := hf.decides t ht
    obtain ⟨⟨X₂, h2, h3⟩, X₃, h4, h5⟩ := h1 t ht fun _ h ↦ h
    obtain rfl := hf.func h h2
    obtain rfl := hf.func' h' h4
    exact ⟨hvalY h3, hvalZ h5⟩
  have hBCV {X} (h : X ∈ B) : X ∈ V := trans hB h
  refine ⟨ZFSet.pairSep (fun r w ↦ ∃ t ∈ finSeqs A, ∃ U ∈ B ∪ C, w = ZFSet.pair t U ∧ ∃ X ∈ V,
      ∃ X' ∈ V, ZFSet.pair r (ZFSet.pair t X) ∈ Y ∧ ZFSet.pair r (ZFSet.pair t X') ∈ Z ∧
        Mix m t X X' U) E (ZFSet.prod (finSeqs A) (B ∪ C)),
    pairSep_mem (by unfold Mix; zfdef) hEV (prod_mem hS hBC),
    ZFSet.pairSep (fun t U ↦ ∃ X ∈ V, ∃ X' ∈ V, ZFSet.pair t X ∈ Ψ ∧ ZFSet.pair t X' ∈ Φ ∧
      Mix m t X X' U) (finSeqs A) (B ∪ C), pairSep_mem (by unfold Mix; zfdef) hS hBC,
    fun w hw ↦ ?_, fun r hr t ht U hU ↦ ⟨fun h ↦ ?_, ?_⟩, fun w hw ↦ ?_,
    fun t ht U hU ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨r, hr, _, -, rfl, t, ht, U, hU, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨r, hr, t, ht, U, trans hBC hU, rfl⟩
  · obtain ⟨r', -, _, -, he, t, ht, U, hU, rfl, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact h
  · rintro ⟨X, hX, X', hX', h1, h2, h3⟩
    have h4 := hin (hvalY h1) (hvalZ h2) h3
    exact ZFSet.mem_pairSep.mpr ⟨r, hr, _, ZFSet.pair_mem_prod.mpr ⟨ht, h4⟩, rfl, t, ht, U, h4,
      rfl, X, hX, X', hX', h1, h2, h3⟩
  · obtain ⟨t, ht, U, hU, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨t, ht, U, trans hBC hU, rfl⟩
  · obtain ⟨t, ht, U, hU, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · rintro ⟨X, hX, X', hX', h1, h2, h3⟩
    obtain ⟨h4, h5⟩ := hvalF h1 h2
    exact ZFSet.mem_pairSep.mpr ⟨t, ht, U, hin h4 h5 h3, rfl, X, hX, X', hX', h1, h2, h3⟩

end TopologyByExample.Forcing.PartitionPromise
