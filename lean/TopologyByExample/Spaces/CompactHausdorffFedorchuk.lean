/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.TypeStar

/-!
# Fedorchuk's 1975 compactum under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), we construct Fedorchuk's 1975
zero-dimensional, completely normal, hereditarily separable compact Hausdorff space
`TopologyByExample.Fedorchuk.Space h : Type` of cardinality `2 ^ 𝔠` in which every infinite closed
subset has cardinality `2 ^ 𝔠` (hence it has no nontrivial convergent sequences and is not
sequentially compact, while still having countable tightness, hereditary separability, complete
normality, weight at most `𝔠`, and no topological copy of `βℕ`).

The space is constructed as a closed subspace of `OrdinalCombinatorics.OmegaOne → (ℕ → Bool)` via a
transfinite inverse system of single-point Cantor-set splittings: at each stage `α < ω₁`, a
scheduled point `p α` of the stage-`α` projection `X α` is replaced by a Cantor set `ℕ → Bool` via
a locally constant map `g α` defined on the complement of the `p α`-fibre, chosen so that:

1. For every earlier diamond-guessed countable set accumulating at `p α` whose projection fibre
   over `p α` is still a singleton, every fibre of its nearby points is sent to every point of a
   countable dense subset of `ℕ → Bool`.
2. For every earlier split fibre containing `p α`, points of that fibre near `p α` are likewise
   sent to every point of the countable dense subset of `ℕ → Bool`.

Consequently, for any countable subset `C` of the inverse limit `X`, whenever diamond guesses the
`lam`-projection of `C`, the entire fibre over every accumulation point of the `lam`-projection of
`C` lies in `closure C`. Combined with the fact that every fibre has cardinality `2 ^ ℵ₁ = 2 ^ 𝔠`,
this yields all 28 properties of the Compact Hausdorff spaces study.

In the sequential variant, each splitting reserves one nonconstant child
which is never split again. Both constant children remain available for
the binary tree. Any sequence without a constant subsequence clusters
on an entire projection fibre, thus at a point determined by countably
many coordinates. This gives a convergent subsequence.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's
AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.Fedorchuk

open OrdinalCombinatorics

/-- Local alias for the first uncountable ordinal from `OrdinalCombinatorics`, avoiding shadowing
with `TopologyByExample.OmegaOne`. -/
private abbrev StageOrd : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `StageOrd` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successor order on `StageOrd` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-! ### Ambient space, projections, agreement, and Cantor dense sequence -/

/-- The Cantor space `ℕ → Bool`. -/
private abbrev Cantor : Type := ℕ → Bool

/-- The ambient Cantor cube `ω₁ → (ℕ → Bool)` (`Type 0`). -/
private abbrev Ambient : Type := StageOrd → Cantor

/-- Coordinate projection onto coordinates strictly below `α`. -/
private def proj (α : StageOrd) (x : Ambient) : Iio α → Cantor :=
  fun ξ ↦ x ξ.val

/-- Two points of `Ambient` agree strictly below `α`. -/
private def Agree (α : StageOrd) (x y : Ambient) : Prop :=
  ∀ ξ < α, x ξ = y ξ

/-- A subset of `Ambient` depends only on coordinates strictly below `α`. -/
private def SatBelow (α : StageOrd) (S : Set Ambient) : Prop :=
  ∀ ⦃x y : Ambient⦄, Agree α x y → (x ∈ S ↔ y ∈ S)

private theorem cof_stageOrd_ne_aleph0 : Order.cof StageOrd ≠ ℵ₀ := by
  simpa only [StageOrd, OrdinalCombinatorics.OmegaOne, RudinDowker.cof_index,
    Nat.cast_zero, zero_add] using Cardinal.aleph0_lt_aleph_one.ne'

private theorem cardinal_stageOrd : #StageOrd = ℵ₁ := by
  simpa only [StageOrd, OrdinalCombinatorics.OmegaOne, Nat.cast_zero, zero_add] using
    RudinDowker.cardinal_index 0

private theorem countable_Iio_stageOrd (α : StageOrd) : (Iio α).Countable :=
  Set.to_countable (Iio α)

private theorem countable_Iic_stageOrd (α : StageOrd) : (Iic α).Countable :=
  (countable_Iio_stageOrd (Order.succ α)).mono fun _ hx ↦
    mem_Iio.2 (Order.lt_succ_of_le (mem_Iic.1 hx))

private theorem finset_sup_lt {ι : Type*} {F : Finset ι} {f : ι → StageOrd} {b : StageOrd}
    (hb : ⊥ < b) (h : ∀ a ∈ F, f a < b) : F.sup f < b :=
  (Finset.sup_lt_iff hb).2 h

private theorem agree_refl (α : StageOrd) (x : Ambient) : Agree α x x :=
  fun _ _ ↦ rfl

private theorem agree_symm {α : StageOrd} {x y : Ambient} (h : Agree α x y) : Agree α y x :=
  fun ξ hξ ↦ (h ξ hξ).symm

private theorem agree_trans {α : StageOrd} {x y z : Ambient}
    (h1 : Agree α x y) (h2 : Agree α y z) : Agree α x z :=
  fun ξ hξ ↦ (h1 ξ hξ).trans (h2 ξ hξ)

private theorem agree_mono {β α : StageOrd} (hβα : β ≤ α) {x y : Ambient}
    (h : Agree α x y) : Agree β x y :=
  fun ξ hξ ↦ h ξ (lt_of_lt_of_le hξ hβα)

private theorem agree_iff_proj_eq {α : StageOrd} {x y : Ambient} :
    Agree α x y ↔ proj α x = proj α y := by
  constructor
  · intro h; funext ξ; exact h ξ.val ξ.property
  · intro h ξ hξ; exact congrFun h ⟨ξ, hξ⟩

private theorem continuous_proj (α : StageOrd) : Continuous (proj α) :=
  continuous_pi fun ξ ↦ continuous_apply ξ.val

private theorem satBelow_mono {β α : StageOrd} (hβα : β ≤ α) {S : Set Ambient}
    (hS : SatBelow β S) : SatBelow α S :=
  fun _ _ hxy ↦ hS (agree_mono hβα hxy)

private theorem satBelow_inter {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∩ T) :=
  fun _ _ hxy ↦ and_congr (hS hxy) (hT hxy)

private theorem satBelow_compl {α : StageOrd} {S : Set Ambient} (hS : SatBelow α S) :
    SatBelow α Sᶜ :=
  fun _ _ hxy ↦ not_congr (hS hxy)

private theorem satBelow_not_agree (α : StageOrd) (p : Ambient) :
    SatBelow α {y : Ambient | ¬ Agree α y p} :=
  fun _ _ hxy ↦ not_congr ⟨fun h ↦ agree_trans (agree_symm hxy) h, fun h ↦ agree_trans hxy h⟩

private theorem satBelow_iUnion {α : StageOrd} {ι : Sort*} {S : ι → Set Ambient}
    (hS : ∀ i, SatBelow α (S i)) : SatBelow α (⋃ i, S i) :=
  fun _ _ hxy ↦ by
    simp only [mem_iUnion]
    exact exists_congr fun i ↦ hS i hxy

private theorem isClosed_agree (α : StageOrd) (p : Ambient) :
    IsClosed {x : Ambient | Agree α x p} := by
  have hEq : {x : Ambient | Agree α x p} = proj α ⁻¹' {proj α p} := by
    ext x
    simp only [agree_iff_proj_eq, mem_ofPred_eq, mem_preimage, mem_singleton_iff]
  rw [hEq]
  exact isClosed_singleton.preimage (continuous_proj α)

/-- A countable dense sequence in `Cantor = ℕ → Bool`, obtained by enumerating finite binary
prefixes padded with `false`. -/
private def denseCantor (k : ℕ) : Cantor :=
  let e : ℕ → Σ m : ℕ, Fin m → Bool :=
    Classical.choose (exists_surjective_nat (Σ m : ℕ, Fin m → Bool))
  fun n ↦ if h : n < (e k).1 then (e k).2 ⟨n, h⟩ else false

private theorem dense_range_denseCantor : Dense (range denseCantor) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨b, hbU⟩
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo b hbU
  let m : ℕ := I.sup id + 1
  let p : Σ m : ℕ, Fin m → Bool := ⟨m, fun i ↦ b i.val⟩
  have hsurj : Surjective (Classical.choose (exists_surjective_nat (Σ m : ℕ, Fin m → Bool))) :=
    Classical.choose_spec (exists_surjective_nat (Σ m : ℕ, Fin m → Bool))
  obtain ⟨k, hk⟩ := hsurj p
  refine ⟨denseCantor k, hIU fun i hi ↦ ?_, ⟨k, rfl⟩⟩
  have him : i < m := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  have hki : denseCantor k i = b i := by
    dsimp only [denseCantor]
    rw [hk]
    exact dite_eq_left_of_eq_true (eq_true him)
  rw [hki]
  exact (hu i hi).2

/-- Every open neighbourhood of `x` in `Ambient` contains a basic clopen cylinder fixing finitely
many `(ξ, n)` coordinates. -/
private theorem exists_clopen_cyl_subset {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ F : Finset (StageOrd × ℕ),
      {y : Ambient | ∀ p ∈ F, y p.1 p.2 = x p.1 p.2} ⊆ U := by
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo x hxU
  have hcoord : ∀ ξ : I, ∃ J : Finset ℕ,
      {c : Cantor | ∀ n ∈ J, c n = x ξ.val n} ⊆ u ξ.val := by
    intro ξ
    obtain ⟨h1, h2⟩ := hu ξ.val ξ.property
    rw [isOpen_pi_iff] at h1
    obtain ⟨J, v, hv, hJv⟩ := h1 (x ξ.val) h2
    refine ⟨J, fun c hc ↦ hJv ?_⟩
    intro n hn
    rw [hc n hn]
    exact (hv n hn).2
  choose J hJ using hcoord
  let F : Finset (StageOrd × ℕ) :=
    I.attach.biUnion fun ξ ↦ (J ξ).image fun n ↦ (ξ.val, n)
  refine ⟨F, fun y hy ↦ hIU ?_⟩
  intro ξ hξ
  apply hJ ⟨ξ, hξ⟩
  intro n hn
  exact hy (ξ, n) (Finset.mem_biUnion.2 ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _,
    Finset.mem_image.2 ⟨n, hn, rfl⟩⟩)

/-- Every open neighbourhood of `x` that is saturated below `α` contains a clopen cylinder
depending only on finitely many coordinates strictly below `α`. -/
private theorem exists_clopen_cyl_below {α : StageOrd} {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ F : Finset (Iio α × ℕ),
      {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x p.1.val p.2} ⊆ U := by
  classical
  obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_subset hUo hxU
  let F : Finset (Iio α × ℕ) :=
    F₀.attach.biUnion fun p ↦
      if h : p.val.1 < α then {(⟨p.val.1, h⟩, p.val.2)} else ∅
  refine ⟨F, fun y hy ↦ ?_⟩
  let z : Ambient := fun ξ ↦ if ξ < α then y ξ else x ξ
  have hzy : Agree α z y := fun ξ hξ ↦ by simp only [hξ, ↓reduceIte, z]
  rw [← hUsat hzy]
  apply hF₀
  intro p hp
  dsimp only [z]
  split_ifs with hlt
  · exact hy (⟨p.1, hlt⟩, p.2) (Finset.mem_biUnion.2 ⟨⟨p, hp⟩, Finset.mem_attach _ _, by
      simp only [hlt, ↓reduceDIte, Finset.mem_singleton]⟩)
  · rfl

private theorem isClopen_cyl {α : StageOrd} (F : Finset (Iio α × ℕ)) (x : Ambient) :
    IsClopen {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x p.1.val p.2} := by
  have hEq : {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x p.1.val p.2} =
      ⋂ p ∈ F, (fun y : Ambient ↦ y p.1.val p.2) ⁻¹' {x p.1.val p.2} := by
    ext y; simp only [Prod.forall, Subtype.forall, mem_Iio, mem_ofPred_eq, mem_iInter,
        mem_preimage, mem_singleton_iff]
  rw [hEq]
  exact F.finite_toSet.isClopen_biInter fun p _ ↦
    (isClopen_discrete _).preimage ((continuous_apply p.2).comp (continuous_apply p.1.val))

private theorem satBelow_cyl {α : StageOrd} (F : Finset (Iio α × ℕ)) (x : Ambient) :
    SatBelow α {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x p.1.val p.2} := by
  intro y₁ y₂ hy
  simp only [mem_ofPred_eq]
  exact forall₂_congr fun p _ ↦ by rw [hy p.1.val p.1.property]

/-- A fixed surjection `ℕ → Iio α × ℕ` whenever `⊥ < α`. -/
private def enumCoords (α : StageOrd) (hα : ⊥ < α) : ℕ → Iio α × ℕ :=
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Iio α × ℕ) := ⟨(⟨⊥, hα⟩, 0)⟩
  Classical.choose (exists_surjective_nat (Iio α × ℕ))

private theorem enumCoords_surjective (α : StageOrd) (hα : ⊥ < α) :
    Surjective (enumCoords α hα) := by
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Iio α × ℕ) := ⟨(⟨⊥, hα⟩, 0)⟩
  exact Classical.choose_spec (exists_surjective_nat (Iio α × ℕ))

/-- Decreasing clopen neighbourhood base of the `α`-fibre of `p` (`⊥ < α`). -/
private def cylBase (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (m : ℕ) : Set Ambient :=
  {y : Ambient | ∀ i < m,
    y (enumCoords α hα i).1.val (enumCoords α hα i).2 =
      p (enumCoords α hα i).1.val (enumCoords α hα i).2}

private theorem mem_cylBase_self (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (m : ℕ) :
    p ∈ cylBase α hα p m :=
  fun _ _ ↦ rfl

private theorem cylBase_anti (α : StageOrd) (hα : ⊥ < α) (p : Ambient) {m n : ℕ} (h : m ≤ n) :
    cylBase α hα p n ⊆ cylBase α hα p m :=
  fun _ hy i hi ↦ hy i (lt_of_lt_of_le hi h)

private theorem isClopen_cylBase (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (m : ℕ) :
    IsClopen (cylBase α hα p m) := by
  have hEq : cylBase α hα p m =
      ⋂ i ∈ Finset.range m,
        (fun y : Ambient ↦ y (enumCoords α hα i).1.val (enumCoords α hα i).2) ⁻¹'
          {p (enumCoords α hα i).1.val (enumCoords α hα i).2} := by
    ext y; simp only [cylBase, mem_ofPred_eq, Finset.mem_range, mem_iInter, mem_preimage,
        mem_singleton_iff]
  rw [hEq]
  exact (Finset.range m).finite_toSet.isClopen_biInter fun i _ ↦
    (isClopen_discrete _).preimage
      ((continuous_apply (enumCoords α hα i).2).comp
        (continuous_apply (enumCoords α hα i).1.val))

private theorem satBelow_cylBase (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (m : ℕ) :
    SatBelow α (cylBase α hα p m) := by
  intro y₁ y₂ hy
  simp only [cylBase, mem_ofPred_eq]
  exact forall₂_congr fun i _ ↦ by
    rw [hy (enumCoords α hα i).1.val (enumCoords α hα i).1.property]

private theorem agree_iff_forall_mem_cylBase (α : StageOrd) (hα : ⊥ < α) (p y : Ambient) :
    Agree α y p ↔ ∀ m : ℕ, y ∈ cylBase α hα p m := by
  constructor
  · intro h m i _
    rw [h (enumCoords α hα i).1.val (enumCoords α hα i).1.property]
  · intro h ξ hξ
    funext n
    obtain ⟨i, hi⟩ := enumCoords_surjective α hα (⟨ξ, hξ⟩, n)
    have h1 := h (i + 1) i (Nat.lt_succ_self i)
    rw [hi] at h1
    exact h1

private theorem exists_cylBase_subset_of_isOpen {α : StageOrd} (hα : ⊥ < α) {p : Ambient}
    {W : Set Ambient} (hWo : IsOpen W) (hsub : {y : Ambient | Agree α y p} ⊆ W) :
    ∃ m : ℕ, cylBase α hα p m ⊆ W := by
  have hK : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
  have hcov : Wᶜ ⊆ ⋃ m : ℕ, (cylBase α hα p m)ᶜ := by
    intro y hy
    by_contra hnot
    simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
    exact hy (hsub ((agree_iff_forall_mem_cylBase α hα p y).2 hnot))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun m ↦ (cylBase α hα p m)ᶜ)
    (fun m ↦ (isClopen_cylBase α hα p m).isClosed.isOpen_compl) hcov
  refine ⟨s.sup id, fun y hy ↦ ?_⟩
  by_contra hyW
  have hyU : y ∈ ⋃ m ∈ s, (cylBase α hα p m)ᶜ := hs hyW
  simp only [mem_iUnion, mem_compl_iff] at hyU
  rcases hyU with ⟨m, hms, hym⟩
  exact hym (cylBase_anti α hα p (Finset.le_sup (f := id) hms) hy)

/-! ### Combinatorial data from diamond -/

/-- Fixed combinatorial data extracted from `Diamond`: a diamond sequence, a coding bijection for
tagged `ω₁ × ω₁`-arrays of Cantor points, a cofinal point-scheduling function, and stage
enumerations of all partial projections. -/
private structure FedorchukData where
  /-- Reserve a terminal child at every split. -/
  freeze : Bool
  /-- The underlying diamond guessing sequence on `StageOrd`. -/
  d : DiamondSequence
  /-- Bijection coding tagged coordinates into `StageOrd`. -/
  code : Bool × StageOrd × StageOrd × Cantor ≃ StageOrd
  /-- Cofinal schedule of `(stage, index)` pairs. -/
  sched : StageOrd → StageOrd × StageOrd
  /-- Every `(β, γ)` is scheduled unboundedly often. -/
  sched_cofinal : ∀ β γ μ, ∃ α, μ < α ∧ sched α = (β, γ)
  /-- Surjection enumerating `Iio β → Cantor` by `StageOrd`. -/
  enumProj : ∀ β : StageOrd, StageOrd → (Iio β → Cantor)
  /-- Each `enumProj β` is surjective. -/
  enumProj_surj : ∀ β, Surjective (enumProj β)

/-- `Diamond` supplies `FedorchukData`. -/
private theorem exists_fedorchukData (h : Diamond) : Nonempty FedorchukData := by
  obtain ⟨d⟩ := h
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis ⟨d⟩
  have hmkO : #StageOrd = ℵ₁ := cardinal_stageOrd
  have hmkC : #Cantor = ℵ₁ := by
    calc #Cantor = 2 ^ ℵ₀ := by simp only [Cantor, Cardinal.mk_pi, Cardinal.mk_fintype,
        Fintype.card_bool, Nat.cast_ofNat, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
        Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
      _ = 𝔠 := Cardinal.two_power_aleph0
      _ = ℵ₁ := hCH
  have h1ne : (ℵ₁ : Cardinal.{0}) ≠ 0 :=
    (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne'
  have hmkCode : #(Bool × StageOrd × StageOrd × Cantor) = ℵ₁ := by
    have hle : #(Bool × StageOrd × StageOrd × Cantor) ≤ ℵ₁ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_bool, hmkO, hmkC]
      rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
      have h2le : (2 : Cardinal.{0}) ≤ ℵ₁ :=
        Cardinal.mk_bool ▸ (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le)
      exact (mul_le_mul' h2le le_rfl).trans
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le).le
    have hge : ℵ₁ ≤ #(Bool × StageOrd × StageOrd × Cantor) := by
      rw [← hmkO]
      exact Cardinal.mk_le_of_injective
        (f := fun α : StageOrd ↦ (false, α, ⊥, fun _ ↦ false))
        fun _ _ h ↦ congrArg (fun t ↦ t.2.1) h
    exact le_antisymm hle hge
  obtain ⟨code⟩ := Cardinal.eq.1 (hmkCode.trans hmkO.symm)
  have hmkSched : #((StageOrd × StageOrd) × StageOrd) = ℵ₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hmkO]
    rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨eSched⟩ := Cardinal.eq.1 (hmkO.trans hmkSched.symm)
  have hsched_cof : ∀ β γ μ, ∃ α, μ < α ∧ (eSched α).1 = (β, γ) := by
    intro β γ μ
    by_contra hnot
    push Not at hnot
    let S : Set StageOrd := {α | (eSched α).1 = (β, γ)}
    have hSsub : S ⊆ Iic μ := fun α hα ↦ not_lt.1 fun hlt ↦ hnot α hlt hα
    have hScnt : S.Countable := (countable_Iic_stageOrd μ).mono hSsub
    have hinj : Injective (fun δ : StageOrd ↦ (⟨eSched.symm ((β, γ), δ), by
        simp only [mem_ofPred_eq, Equiv.apply_symm_apply, S]⟩ : S)) := fun δ₁ δ₂ h ↦
      congrArg Prod.snd (eSched.symm.injective (congrArg Subtype.val h))
    have hle : ℵ₁ ≤ ℵ₀ := by
      rw [← hmkO]
      exact (Cardinal.mk_le_of_injective hinj).trans
        (Cardinal.mk_le_aleph0_iff.2 hScnt.to_subtype)
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have henum : ∀ β : StageOrd, ∃ f : StageOrd → (Iio β → Cantor), Surjective f := by
    intro β
    have hle : #(Iio β → Cantor) ≤ ℵ₁ := by
      have hIio : #(Iio β) ≤ ℵ₀ :=
        Cardinal.mk_le_aleph0_iff.2 (countable_Iio_stageOrd β).to_subtype
      calc #(Iio β → Cantor) = #Cantor ^ #(Iio β) := by
            rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ = ℵ₁ ^ #(Iio β) := by rw [hmkC]
        _ ≤ ℵ₁ ^ ℵ₀ := Cardinal.power_le_power_left h1ne hIio
        _ = (2 ^ ℵ₀) ^ ℵ₀ := by rw [← hCH, Cardinal.two_power_aleph0]
        _ = 2 ^ (ℵ₀ * ℵ₀) := (Cardinal.power_mul (a := 2) (b := ℵ₀) (c := ℵ₀)).symm
        _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
        _ = ℵ₁ := by rw [Cardinal.two_power_aleph0, hCH]
    have hne : Nonempty (Iio β → Cantor) := ⟨fun _ _ ↦ false⟩
    have hle' : #(Iio β → Cantor) ≤ #StageOrd := hmkO ▸ hle
    obtain ⟨g⟩ := (Cardinal.le_def _ _).1 hle'
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  choose enumProj henumProj using henum
  exact ⟨⟨false, d, code, fun α ↦ (eSched α).1, hsched_cof, enumProj, henumProj⟩⟩

/-- The `b`-tagged countable set decoded from `D.d.guess β`, saturated below `β`. -/
private def decodeSet (D : FedorchukData) (b : Bool) (β : StageOrd) : Set Ambient :=
  {y : Ambient | ∃ η < β, ∀ ξ : Iio β,
    D.code (b, η, ξ.val, y ξ.val) ∈ D.d.guess β ∧
    ∀ v : Cantor, D.code (b, η, ξ.val, v) ∈ D.d.guess β → v = y ξ.val}

private theorem satBelow_decodeSet (D : FedorchukData) (b : Bool) (β : StageOrd) :
    SatBelow β (decodeSet D b β) := by
  intro y₁ y₂ hy
  simp only [decodeSet, mem_ofPred_eq]
  exact exists_congr fun η ↦ and_congr_right fun _ ↦ forall_congr' fun ξ ↦ by
    rw [hy ξ.val ξ.property]

/-- Simultaneous diamond guessing for two `ω₁`-sequences of points in `Ambient` inside any club. -/
private theorem exists_stage_decode_pair (D : FedorchukData)
    (x₀ x₁ : StageOrd → Ambient) {K : Set StageOrd} (hK : IsClub K) :
    ∃ lam ∈ K, IsSuccLimit lam ∧
      decodeSet D false lam = {y : Ambient | ∃ η < lam, Agree lam y (x₀ η)} ∧
      decodeSet D true lam = {y : Ambient | ∃ η < lam, Agree lam y (x₁ η)} := by
  let E : Set StageOrd :=
    {D.code (false, η, ξ, x₀ η ξ) | (η : StageOrd) (ξ : StageOrd)} ∪
    {D.code (true, η, ξ, x₁ η ξ) | (η : StageOrd) (ξ : StageOrd)}
  have hbd : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ η < β, ∀ ξ < β,
        D.code (false, η, ξ, x₀ η ξ) < γ ∧ D.code (true, η, ξ, x₁ η ξ) < γ := by
    intro β
    let S : Set StageOrd :=
      (⋃ η : Iio β, ⋃ ξ : Iio β, {D.code (false, η.val, ξ.val, x₀ η.val ξ.val)}) ∪
      (⋃ η : Iio β, ⋃ ξ : Iio β, {D.code (true, η.val, ξ.val, x₁ η.val ξ.val)})
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    have hSc : S.Countable :=
      (Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ countable_singleton _).union
        (Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ countable_singleton _)
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable hSc
    refine ⟨γ, fun η hη ξ hξ ↦ ⟨?_, ?_⟩⟩
    · exact hγ (Or.inl (mem_iUnion.2 ⟨⟨η, hη⟩, mem_iUnion.2 ⟨⟨ξ, hξ⟩, rfl⟩⟩))
    · exact hγ (Or.inr (mem_iUnion.2 ⟨⟨η, hη⟩, mem_iUnion.2 ⟨⟨ξ, hξ⟩, rfl⟩⟩))
  choose f hf using hbd
  let C₁ : Set StageOrd := {lam | ∀ β < lam, f β < lam}
  have hC₁ : IsClub C₁ := IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (f β)
  let C : Set StageOrd := (K ∩ {lam | IsSuccLimit lam}) ∩ C₁
  have hC : IsClub C :=
    (hK.inter cof_stageOrd_ne_aleph0 isClub_limitStages).inter cof_stageOrd_ne_aleph0 hC₁
  obtain ⟨lam, hlamg, ⟨hlamK, hlamlim⟩, hlamC₁⟩ := D.d.stationary E hC
  have hcode_lt : ∀ (b : Bool), ∀ η < lam, ∀ ξ < lam,
      D.code (b, η, ξ, (if b then x₁ else x₀) η ξ) < lam := by
    intro b η hη ξ hξ
    let β := Order.succ (max η ξ)
    have hβlam : β < lam := hlamlim.succ_lt (max_lt hη hξ)
    have hηβ : η < β := Order.lt_succ_of_le (le_max_left η ξ)
    have hξβ : ξ < β := Order.lt_succ_of_le (le_max_right η ξ)
    cases b with
    | false => exact (hf β η hηβ ξ hξβ).1.trans (hlamC₁ β hβlam)
    | true => exact (hf β η hηβ ξ hξβ).2.trans (hlamC₁ β hβlam)
  have hdec : ∀ b : Bool,
      decodeSet D b lam = {y : Ambient | ∃ η < lam, Agree lam y ((if b then x₁ else x₀) η)} := by
    intro b
    ext y
    simp only [decodeSet, mem_ofPred_eq]
    constructor
    · rintro ⟨η, hη, hy⟩
      refine ⟨η, hη, fun ξ hξ ↦ ?_⟩
      have hmem : D.code (b, η, ξ, y ξ) ∈ E := by
        have h1 := (hy ⟨ξ, hξ⟩).1
        rw [hlamg] at h1
        exact h1.1
      rcases hmem with ⟨η', ξ', heq⟩ | ⟨η', ξ', heq⟩
      · have hinj := D.code.injective heq
        cases b with
        | false =>
          have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
          have hξeq : ξ' = ξ := congrArg (fun t ↦ t.2.2.1) hinj
          have hveq : x₀ η' ξ' = y ξ := congrArg (fun t ↦ t.2.2.2) hinj
          simpa only [Bool.false_eq_true, ↓reduceIte, hηeq, hξeq] using hveq.symm
        | true => exact (Bool.false_ne_true (congrArg Prod.fst hinj)).elim
      · have hinj := D.code.injective heq
        cases b with
        | false => exact (Bool.false_ne_true (congrArg Prod.fst hinj).symm).elim
        | true =>
          have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
          have hξeq : ξ' = ξ := congrArg (fun t ↦ t.2.2.1) hinj
          have hveq : x₁ η' ξ' = y ξ := congrArg (fun t ↦ t.2.2.2) hinj
          simpa only [↓reduceIte, hηeq, hξeq] using hveq.symm
    · rintro ⟨η, hη, hagree⟩
      refine ⟨η, hη, fun ξ ↦ ⟨?_, ?_⟩⟩
      · rw [hlamg, hagree ξ.val ξ.property]
        refine ⟨?_, hcode_lt b η hη ξ.val ξ.property⟩
        cases b with
        | false => exact Or.inl ⟨η, ξ.val, rfl⟩
        | true => exact Or.inr ⟨η, ξ.val, rfl⟩
      · intro v hv
        rw [hlamg] at hv
        rw [hagree ξ.val ξ.property]
        rcases hv.1 with ⟨η', ξ', heq⟩ | ⟨η', ξ', heq⟩
        · have hinj := D.code.injective heq
          cases b with
          | false =>
            have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
            have hξeq : ξ' = ξ.val := congrArg (fun t ↦ t.2.2.1) hinj
            have hveq : x₀ η' ξ' = v := congrArg (fun t ↦ t.2.2.2) hinj
            simpa only [Bool.false_eq_true, ↓reduceIte, hηeq, hξeq] using hveq.symm
          | true => exact (Bool.false_ne_true (congrArg Prod.fst hinj)).elim
        · have hinj := D.code.injective heq
          cases b with
          | false => exact (Bool.false_ne_true (congrArg Prod.fst hinj).symm).elim
          | true =>
            have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
            have hξeq : ξ' = ξ.val := congrArg (fun t ↦ t.2.2.1) hinj
            have hveq : x₁ η' ξ' = v := congrArg (fun t ↦ t.2.2.2) hinj
            simpa only [↓reduceIte, hηeq, hξeq] using hveq.symm
  exact ⟨lam, hlamK, hlamlim, hdec false, hdec true⟩

/-- Simultaneous diamond guessing for two nonempty countable subsets of `Ambient` above a bound. -/
private theorem exists_stage_decode_countable_pair (D : FedorchukData)
    {C₀ C₁ : Set Ambient} (hC₀c : C₀.Countable) (hC₀ne : C₀.Nonempty)
    (hC₁c : C₁.Countable) (hC₁ne : C₁.Nonempty) (μ : StageOrd) :
    ∃ lam > μ,
      decodeSet D false lam = {y : Ambient | ∃ c ∈ C₀, Agree lam y c} ∧
      decodeSet D true lam = {y : Ambient | ∃ c ∈ C₁, Agree lam y c} := by
  classical
  have : Countable C₀ := hC₀c.to_subtype
  have : Nonempty C₀ := hC₀ne.to_subtype
  have : Countable C₁ := hC₁c.to_subtype
  have : Nonempty C₁ := hC₁ne.to_subtype
  obtain ⟨e₀, he₀⟩ := exists_surjective_nat C₀
  obtain ⟨e₁, he₁⟩ := exists_surjective_nat C₁
  have : Infinite StageOrd := Cardinal.aleph0_le_mk_iff.1 (by
    rw [cardinal_stageOrd]; exact Cardinal.aleph0_le_aleph 1)
  let emb : ℕ ↪ StageOrd := Infinite.natEmbedding StageOrd
  obtain ⟨μ₀, hμ₀⟩ := exists_bound_of_countable (countable_range emb)
  let x₀ : StageOrd → Ambient := fun η ↦
    if h : ∃ n : ℕ, emb n = η then (e₀ (Classical.choose h)).val else hC₀ne.some
  let x₁ : StageOrd → Ambient := fun η ↦
    if h : ∃ n : ℕ, emb n = η then (e₁ (Classical.choose h)).val else hC₁ne.some
  have hx₀_mem : ∀ η, x₀ η ∈ C₀ := fun η ↦ by
    dsimp only [x₀]
    split_ifs
    · exact (e₀ _).property
    · exact hC₀ne.some_mem
  have hx₁_mem : ∀ η, x₁ η ∈ C₁ := fun η ↦ by
    dsimp only [x₁]
    split_ifs
    · exact (e₁ _).property
    · exact hC₁ne.some_mem
  obtain ⟨lam, hlamgt, _, hdec0, hdec1⟩ :=
    exists_stage_decode_pair D x₀ x₁ (isClub_Ioi (max μ μ₀))
  change max μ μ₀ < lam at hlamgt
  refine ⟨lam, lt_of_le_of_lt (le_max_left _ _) hlamgt, ?_, ?_⟩
  · rw [hdec0]
    ext y
    constructor
    · rintro ⟨η, _, hy⟩; exact ⟨x₀ η, hx₀_mem η, hy⟩
    · rintro ⟨c, hc, hy⟩
      obtain ⟨n, hn⟩ := he₀ ⟨c, hc⟩
      have hlt : emb n < lam :=
        (hμ₀ (mem_range_self n)).trans (lt_of_le_of_lt (le_max_right _ _) hlamgt)
      refine ⟨emb n, hlt, ?_⟩
      have hx : x₀ (emb n) = c := by
        dsimp only [x₀]
        have hex : ∃ m : ℕ, emb m = emb n := ⟨n, rfl⟩
        rw [dite_eq_left_of_eq_true (eq_true hex)]
        have hch : Classical.choose hex = n := emb.injective (Classical.choose_spec hex)
        rw [hch, hn]
      rwa [hx]
  · rw [hdec1]
    ext y
    constructor
    · rintro ⟨η, _, hy⟩; exact ⟨x₁ η, hx₁_mem η, hy⟩
    · rintro ⟨c, hc, hy⟩
      obtain ⟨n, hn⟩ := he₁ ⟨c, hc⟩
      have hlt : emb n < lam :=
        (hμ₀ (mem_range_self n)).trans (lt_of_le_of_lt (le_max_right _ _) hlamgt)
      refine ⟨emb n, hlt, ?_⟩
      have hx : x₁ (emb n) = c := by
        dsimp only [x₁]
        have hex : ∃ m : ℕ, emb m = emb n := ⟨n, rfl⟩
        rw [dite_eq_left_of_eq_true (eq_true hex)]
        have hch : Classical.choose hex = n := emb.injective (Classical.choose_spec hex)
        rw [hch, hn]
      rwa [hx]

/-! ### Stage partial systems and one-step Cantor-set splitting -/

/-- The stage-`β` closed subset defined by partial stage data `F` defined below `α` (for `β ≤ α`).
-/
private def partialX {α : StageOrd} (F : ∀ β, β < α → Ambient × (Ambient → Cantor))
    (β : StageOrd) (hβα : β ≤ α) : Set Ambient :=
  {x : Ambient | ∀ (γ : StageOrd) (hγ : γ < β),
    Agree γ x (F γ (lt_of_lt_of_le hγ hβα)).1 ∨
      x γ = (F γ (lt_of_lt_of_le hγ hβα)).2 x}

/-- Invariant satisfied by the partial transfinite construction strictly below stage `α`. -/
private structure ValidBefore {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) : Prop where
  /-- Each split point lies in its stage space. -/
  p_mem : ∀ (β : StageOrd) (hβ : β < α), (F β hβ).1 ∈ partialX F β hβ.le
  /-- Each splitting map depends only on coordinates strictly below its stage. -/
  g_sat : ∀ (β : StageOrd) (hβ : β < α) (x y : Ambient),
    Agree β x y → (F β hβ).2 x = (F β hβ).2 y
  /-- Each splitting map is locally constant away from the `p_β`-fibre. -/
  g_locConst : ∀ (β : StageOrd) (hβ : β < α) (x : Ambient), ¬ Agree β x (F β hβ).1 →
    ∃ U : Set Ambient, IsOpen U ∧ SatBelow β U ∧ x ∈ U ∧
      ∀ y ∈ U, (F β hβ).2 y = (F β hβ).2 x

private theorem satBelow_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : SatBelow β (partialX F β hβα) := by
  intro x y hxy
  simp only [partialX, mem_ofPred_eq]
  refine forall₂_congr fun γ hγ ↦ ?_
  have hxyγ : Agree γ x y := agree_mono hγ.le hxy
  have h1 : Agree γ x (F γ (lt_of_lt_of_le hγ hβα)).1 ↔
      Agree γ y (F γ (lt_of_lt_of_le hγ hβα)).1 :=
    ⟨fun h ↦ agree_trans (agree_symm hxyγ) h, fun h ↦ agree_trans hxyγ h⟩
  have h2 : x γ = (F γ (lt_of_lt_of_le hγ hβα)).2 x ↔
      y γ = (F γ (lt_of_lt_of_le hγ hβα)).2 y := by
    rw [hxy γ hγ, hV.g_sat γ (lt_of_lt_of_le hγ hβα) x y hxyγ]
  exact or_congr h1 h2

private theorem isClosed_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : IsClosed (partialX F β hβα) := by
  have hEq : partialX F β hβα =
      ⋂ γ : Iio β, {x : Ambient |
        Agree γ.val x (F γ.val (lt_of_lt_of_le γ.property hβα)).1 ∨
        x γ.val = (F γ.val (lt_of_lt_of_le γ.property hβα)).2 x} := by
    ext x
    simp only [partialX, mem_ofPred_eq, iInter_coe_set, mem_Iio, mem_iInter]
  rw [hEq]
  refine isClosed_iInter fun γ ↦ ?_
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [mem_compl_iff, mem_ofPred_eq, not_or] at hx
  obtain ⟨hnotAg, hne⟩ := hx
  obtain ⟨U, hUo, _, hxU, hUconst⟩ := hV.g_locConst γ.val (lt_of_lt_of_le γ.property hβα) x hnotAg
  let W' : Set Ambient :=
    U ∩ {y : Ambient | ¬ Agree γ.val y (F γ.val (lt_of_lt_of_le γ.property hβα)).1} ∩
      (fun y : Ambient ↦ y γ.val) ⁻¹' {(F γ.val (lt_of_lt_of_le γ.property hβα)).2 x}ᶜ
  refine ⟨W', ?_, ?_, ?_⟩
  · intro y ⟨⟨hyU, hyNot⟩, hyNe⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_or]
    refine ⟨hyNot, ?_⟩
    rw [hUconst y hyU]
    exact hyNe
  · exact (hUo.inter (isClosed_agree γ.val _).isOpen_compl).inter
      (isClosed_singleton.isOpen_compl.preimage (continuous_apply γ.val))
  · exact ⟨⟨hxU, hnotAg⟩, hne⟩

private theorem partialX_anti {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)}
    {δ β : StageOrd} (hδβ : δ ≤ β) (hβα : β ≤ α) :
    partialX F β hβα ⊆ partialX F δ (hδβ.trans hβα) :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hδβ)

/-- Every point of `partialX F δ` lifts to a point of `partialX F β` agreeing below `δ`. -/
private theorem partialX_surj {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {δ β : StageOrd} (hδβ : δ ≤ β) (hβα : β ≤ α) {y : Ambient}
    (hy : y ∈ partialX F δ (hδβ.trans hβα)) :
    ∃ x ∈ partialX F β hβα, Agree δ x y := by
  revert hδβ hβα hy
  refine wellFounded_lt.induction
    (C := fun β ↦ (hδβ : δ ≤ β) → (hβα : β ≤ α) →
      y ∈ partialX F δ (hδβ.trans hβα) → ∃ x ∈ partialX F β hβα, Agree δ x y) β
    fun β ih hδβ hβα hy ↦ ?_
  rcases eq_or_lt_of_le hδβ with rfl | hδlt
  · exact ⟨y, hy, agree_refl δ y⟩
  · by_cases hlim : IsSuccLimit β
    · let K : Ico δ β → Set Ambient := fun γ ↦
        partialX F γ.val (γ.property.2.le.trans hβα) ∩ {x : Ambient | Agree δ x y}
      have hKclosed : ∀ γ : Ico δ β, IsClosed (K γ) := fun γ ↦
        (isClosed_partialX hV (γ.property.2.le.trans hβα)).inter (isClosed_agree δ y)
      have hKcomp : ∀ γ : Ico δ β, IsCompact (K γ) := fun γ ↦ (hKclosed γ).isCompact
      have hKne : ∀ γ : Ico δ β, (K γ).Nonempty := fun γ ↦ by
        obtain ⟨x, hx, hxy⟩ := ih γ.val γ.property.2 γ.property.1 (γ.property.2.le.trans hβα) hy
        exact ⟨x, hx, hxy⟩
      have hdir : Directed (· ⊇ ·) K := fun γ₁ γ₂ ↦ by
        refine ⟨⟨max γ₁.val γ₂.val, le_max_of_le_left γ₁.property.1,
            max_lt γ₁.property.2 γ₂.property.2⟩, ?_, ?_⟩
        · exact inter_subset_inter_left _ (partialX_anti (le_max_left _ _) _)
        · exact inter_subset_inter_left _ (partialX_anti (le_max_right _ _) _)
      have : Nonempty (Ico δ β) := ⟨⟨δ, le_rfl, hδlt⟩⟩
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        K hdir hKne hKcomp hKclosed
      refine ⟨x, fun γ hγ ↦ ?_, (mem_iInter.1 hx ⟨δ, le_rfl, hδlt⟩).2⟩
      let γ' : StageOrd := max δ (Order.succ γ)
      have hγ'β : γ' < β := max_lt hδlt (hlim.succ_lt hγ)
      have hxγ' := (mem_iInter.1 hx ⟨γ', le_max_left _ _, hγ'β⟩).1
      exact hxγ' γ ((Order.lt_succ γ).trans_le (le_max_right _ _))
    · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδlt)
        ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
      have hex : ∃ γ, CovBy γ β := by
        by_contra hall
        push Not at hall
        exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
      obtain ⟨γ, hγβ⟩ := hex
      have hδγ : δ ≤ γ := by
        by_contra h
        exact hγβ.2 (not_le.1 h) hδlt
      have hγα : γ < α := lt_of_lt_of_le hγβ.lt hβα
      obtain ⟨z, hz, hzy⟩ := ih γ hγβ.lt hδγ hγα.le hy
      let x : Ambient := Function.update z γ ((F γ hγα).2 z)
      have hxz : Agree γ x z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hxXγ : x ∈ partialX F γ hγα.le := (satBelow_partialX hV hγα.le hxz).2 hz
      refine ⟨x, fun θ hθ ↦ ?_, agree_trans (agree_mono hδγ hxz) hzy⟩
      rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with hEq | hθγ
      · subst hEq
        right
        dsimp only [x]
        rw [Function.update_self, hV.g_sat θ hγα x z hxz]
      · exact hxXγ θ hθγ

private theorem nonempty_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : (partialX F β hβα).Nonempty := by
  have h0 : (fun _ _ ↦ false : Ambient) ∈ partialX F ⊥ (bot_le.trans hβα) :=
    fun γ hγ ↦ (not_lt_bot hγ).elim
  obtain ⟨x, hx, _⟩ := partialX_surj hV bot_le hβα h0
  exact ⟨x, hx⟩

/-- For every `δ < β ≤ α`, the `p_δ`-fibre inside `partialX F β` has no isolated points
in the `β`-projection. -/
private theorem no_isolated_in_split_fiber {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {δ β : StageOrd} (hδβ : δ < β) (hβα : β ≤ α) {z : Ambient}
    (hz : z ∈ partialX F β hβα) (hzδ : Agree δ z (F δ (lt_of_lt_of_le hδβ hβα)).1)
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow β U) (hzU : z ∈ U) :
    ∃ z' ∈ U ∩ partialX F β hβα,
      Agree δ z' (F δ (lt_of_lt_of_le hδβ hβα)).1 ∧ ¬ Agree β z' z := by
  revert hδβ hβα z hz hzδ U hUo hUsat hzU
  refine wellFounded_lt.induction
    (C := fun β ↦ (hδβ : δ < β) → (hβα : β ≤ α) → ∀ {z : Ambient},
      z ∈ partialX F β hβα → Agree δ z (F δ (lt_of_lt_of_le hδβ hβα)).1 →
      ∀ {U : Set Ambient}, IsOpen U → SatBelow β U → z ∈ U →
      ∃ z' ∈ U ∩ partialX F β hβα,
        Agree δ z' (F δ (lt_of_lt_of_le hδβ hβα)).1 ∧ ¬ Agree β z' z) β
    fun β ih hδβ hβα z hz hzδ U hUo hUsat hzU ↦ ?_
  by_cases hlim : IsSuccLimit β
  · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
    let μ : StageOrd := max (Order.succ δ) (Order.succ (F₀.sup (fun p ↦ p.1.val)))
    have hμβ : μ < β :=
      max_lt (hlim.succ_lt hδβ) (hlim.succ_lt (finset_sup_lt (bot_le.trans_lt hδβ)
        fun p _ ↦ p.1.property))
    have hδμ : δ < μ := (Order.lt_succ δ).trans_le (le_max_left _ _)
    let C : Set Ambient := {y : Ambient | ∀ p ∈ F₀, y p.1.val p.2 = z p.1.val p.2}
    have hCsat : SatBelow μ C := by
      intro y₁ y₂ hy
      simp only [C, mem_ofPred_eq]
      refine forall₂_congr fun p hp ↦ ?_
      have hpμ : p.1.val < μ :=
        (Order.lt_succ_of_le (Finset.le_sup (f := fun p : Iio β × ℕ ↦ p.1.val) hp)).trans_le
          (le_max_right _ _)
      rw [hy p.1.val hpμ]
    have hCo : IsOpen C := (isClopen_cyl F₀ z).isOpen
    obtain ⟨w, ⟨hwC, hwX⟩, hwδ, hwne⟩ :=
      ih μ hμβ hδμ (hμβ.le.trans hβα) (partialX_anti hμβ.le hβα hz) hzδ hCo hCsat
        (fun _ _ ↦ rfl)
    obtain ⟨z', hz'X, hz'w⟩ := partialX_surj hV hμβ.le hβα hwX
    refine ⟨z', ⟨hF₀ ((hCsat hz'w).2 hwC), hz'X⟩,
      agree_trans (agree_mono hδμ.le hz'w) hwδ,
      fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono hμβ.le h))⟩
  · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδβ)
      ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
    have hex : ∃ γ, CovBy γ β := by
      by_contra hall
      push Not at hall
      exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
    obtain ⟨γ, hγβ⟩ := hex
    have hγα : γ < α := lt_of_lt_of_le hγβ.lt hβα
    have hδγ : δ ≤ γ := hγβ.le_of_lt hδβ
    by_cases hzp : Agree γ z (F γ hγα).1
    · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
      let n₀ : ℕ := F₀.sup Prod.snd + 1
      let c' : Cantor := Function.update (z γ) n₀ (!(z γ n₀))
      let z' : Ambient := Function.update z γ c'
      have hz'zγ : Agree γ z' z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hz'Xγ : z' ∈ partialX F γ hγα.le :=
        (satBelow_partialX hV hγα.le hz'zγ).2 (partialX_anti hγβ.lt.le hβα hz)
      have hz'X : z' ∈ partialX F β hβα := by
        intro θ hθ
        rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with rfl | hθγ
        · exact Or.inl (agree_trans hz'zγ hzp)
        · exact hz'Xγ θ hθγ
      have hz'U : z' ∈ U := by
        apply hF₀
        intro p hp
        have hpγ : p.1.val ≤ γ := hγβ.le_of_lt p.1.property
        rcases eq_or_lt_of_le hpγ with hpeq | hplt
        · have hne : p.2 ≠ n₀ := by
            have hle : p.2 ≤ F₀.sup Prod.snd := Finset.le_sup (f := Prod.snd) hp
            omega
          dsimp only [z', c']
          rw [hpeq, Function.update_self, Function.update_of_ne hne]
        · exact congrFun (hz'zγ p.1.val hplt) p.2
      refine ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδγ hz'zγ) hzδ, fun h ↦ ?_⟩
      have h1 : z' γ n₀ = z γ n₀ := congrFun (h γ hγβ.lt) n₀
      dsimp only [z', c'] at h1
      rw [Function.update_self, Function.update_self] at h1
      exact Bool.not_ne_self (z γ n₀) h1
    · have hδltγ : δ < γ := lt_of_le_of_ne hδγ fun h ↦ by
        subst h; exact hzp hzδ
      obtain ⟨V, hVo, hVsat, hzV, hVconst⟩ := hV.g_locConst γ hγα z hzp
      obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
      let F₁ : Finset (Iio γ × ℕ) :=
        F₀.attach.biUnion fun p ↦
          if h : p.val.1.val < γ then {(⟨p.val.1.val, h⟩, p.val.2)} else ∅
      let W : Set Ambient :=
        V ∩ {y : Ambient | ¬ Agree γ y (F γ hγα).1} ∩
          {y : Ambient | ∀ p ∈ F₁, y p.1.val p.2 = z p.1.val p.2}
      have hWo : IsOpen W :=
        (hVo.inter (isClosed_agree γ _).isOpen_compl).inter (isClopen_cyl F₁ z).isOpen
      have hWsat : SatBelow γ W :=
        satBelow_inter (satBelow_inter hVsat (satBelow_not_agree γ _)) (satBelow_cyl F₁ z)
      have hzW : z ∈ W := ⟨⟨hzV, hzp⟩, fun _ _ ↦ rfl⟩
      obtain ⟨w, ⟨hwW, hwX⟩, hwδ, hwne⟩ :=
        ih γ hγβ.lt hδltγ hγα.le (partialX_anti hγβ.lt.le hβα hz) hzδ hWo hWsat hzW
      let z' : Ambient := Function.update w γ ((F γ hγα).2 w)
      have hz'w : Agree γ z' w := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hz'Xγ : z' ∈ partialX F γ hγα.le := (satBelow_partialX hV hγα.le hz'w).2 hwX
      have hz'X : z' ∈ partialX F β hβα := by
        intro θ hθ
        rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with hEq | hθγ
        · subst hEq
          right
          dsimp only [z']
          rw [Function.update_self, hV.g_sat θ hγα z' w hz'w]
        · exact hz'Xγ θ hθγ
      have hzγ_eq : z γ = (F γ hγα).2 z := (hz γ hγβ.lt).resolve_left hzp
      have hz'U : z' ∈ U := by
        apply hF₀
        intro p hp
        rcases eq_or_lt_of_le (hγβ.le_of_lt p.1.property) with hpeq | hplt
        · dsimp only [z']
          rw [hpeq, Function.update_self, hVconst w hwW.1.1, hzγ_eq]
        · have h1 := hwW.2 (⟨p.1.val, hplt⟩, p.2) (Finset.mem_biUnion.2
            ⟨⟨p, hp⟩, Finset.mem_attach _ _, by simp [hplt]⟩)
          rw [congrFun (hz'w p.1.val hplt) p.2]
          exact h1
      refine ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδltγ.le hz'w) hwδ,
        fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono hγβ.lt.le h))⟩

/-! ### Constructing the single-stage step `(p_α, g_α)` -/

/-- A point `p` is an accumulation point of a set `S` in the `β`-projection. -/
private def IsAccBelow (β : StageOrd) (S : Set Ambient) (p : Ambient) : Prop :=
  ∀ U : Set Ambient, IsOpen U → SatBelow β U → p ∈ U →
    ∃ x ∈ U ∩ S, ¬ Agree β x p

/-- The `β`-fibre of `p` inside `partialX F α` is a singleton up to `Agree α`. -/
private def IsSingletonFiber {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (β : StageOrd) (p : Ambient) : Prop :=
  ∀ z ∈ partialX F α le_rfl, Agree β z p → Agree α z p

/-- In the sequential variant one child of each splitting is terminal. -/
private def terminal : Cantor := fun n ↦ decide (n = 0)

private theorem const_ne_terminal (b : Bool) : (fun _ : ℕ ↦ b) ≠ terminal := by
  intro he
  have h0 := congrFun he 0
  have h1 := congrFun he 1
  change b = true at h0
  change b = false at h1
  exact Bool.false_ne_true (h1.symm.trans h0)

private def Active (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (β : StageOrd) (h : β ≤ α)
    (x : Ambient) : Prop :=
  D.freeze = true → ∀ γ (hg : γ < β), Agree γ x (F γ (hg.trans_le h)).1 → x γ ≠ terminal

private theorem active_extend (D : FedorchukData) {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → Cantor)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) {y : Ambient} (hy : y ∈ partialX F β hβα)
    (ha : Active D F β hβα y) :
    ∃ x ∈ partialX F α le_rfl, Active D F α le_rfl x ∧ Agree β x y := by
  classical
  let step (γ : StageOrd) (f : ∀ δ : StageOrd, δ < γ → Cantor) : Cantor :=
    let w : Ambient := fun δ ↦ if h : δ < γ then f δ h else terminal
    if γ < β then y γ else if h : γ < α then
      if Agree γ w (F γ h).1 then fun _ ↦ false else (F γ h).2 w
    else terminal
  let x : Ambient := wellFounded_lt.fix step
  have he (γ : StageOrd) : x γ = step γ (fun δ _ ↦ x δ) := wellFounded_lt.fix_eq step γ
  have hag : Agree β x y := fun γ hg ↦ by rw [he]; simp only [hg, ↓reduceIte, step]
  have hs (γ : StageOrd) (hg : γ < α) (hb : ¬ γ < β) :
      x γ = if Agree γ x (F γ hg).1 then fun _ ↦ false else (F γ hg).2 x := by
    let w : Ambient := fun δ ↦ if δ < γ then x δ else terminal
    have hw : Agree γ w x := fun δ hd ↦ ite_eq_left hd
    have hi : Agree γ w (F γ hg).1 ↔ Agree γ x (F γ hg).1 :=
      ⟨agree_trans (agree_symm hw), agree_trans hw⟩
    rw [he]
    simp only [step, ite_eq_right hb, dite_eq_left hg]
    change (if Agree γ w _ then _ else _) = _
    exact if_congr hi rfl (hV.g_sat γ hg w x hw)
  refine ⟨x, ?_, ?_, hag⟩
  · intro γ hg
    by_cases hb : γ < β
    · exact ((satBelow_partialX hV hβα hag).2 hy) γ hb
    by_cases h : Agree γ x (F γ hg).1
    · exact Or.inl h
    exact Or.inr ((hs γ hg hb).trans (ite_eq_right h))
  · intro hd γ hg h
    by_cases hb : γ < β
    · rw [hag γ hb]
      exact ha hd γ hb (agree_trans (agree_symm (agree_mono hb.le hag)) h)
    rw [hs γ hg hb, ite_eq_left h]
    exact const_ne_terminal _

private theorem exists_active_split (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F) :
    ∃ x ∈ partialX F α le_rfl, Active D F α le_rfl x ∧
      ∀ {β γ} (hb : β ≤ α), D.sched α = (β, γ) →
        ∀ y ∈ partialX F β hb, Active D F β hb y →
          proj β y = D.enumProj β γ → Agree β x y := by
  by_cases h : ∃ β γ, ∃ hb : β ≤ α, D.sched α = (β, γ) ∧
      ∃ y ∈ partialX F β hb, Active D F β hb y ∧ proj β y = D.enumProj β γ
  · obtain ⟨β, γ, hb, he, y, hy, ha, hp⟩ := h
    obtain ⟨x, hx, hax, hag⟩ := active_extend D hV hb hy ha
    refine ⟨x, hx, hax, ?_⟩
    intro β' γ' _ he' z _ _ hz
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (he.symm.trans he')
    exact agree_trans hag (agree_iff_proj_eq.mpr (hp.trans hz.symm))
  · obtain ⟨y, hy⟩ := nonempty_partialX hV (bot_le : (⊥ : StageOrd) ≤ α)
    obtain ⟨x, hx, ha, _⟩ := active_extend D hV bot_le hy
      (fun _ _ hg ↦ (not_lt_bot hg).elim)
    exact ⟨x, hx, ha, fun hb he y hy ha hp ↦ (h ⟨_, _, hb, he, y, hy, ha, hp⟩).elim⟩

private def chooseSplitPoint (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F) : Ambient :=
  (exists_active_split D F hV).choose

private theorem chooseSplitPoint_mem (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F) :
    chooseSplitPoint D F hV ∈ partialX F α le_rfl :=
  (exists_active_split D F hV).choose_spec.1

/-- Task type at stage `α > ⊥`: either a Type 1 task `(b, β)` with `β ≤ α` or a Type 2 task
`δ < α`. -/
private abbrev StageTask (α : StageOrd) : Type := (Bool × Iic α) ⊕ Iio α

/-- Data returned by one `ℕ`-step of the locally finite clopen construction at stage `α > ⊥`. -/
private structure StepPiece (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (r : ℕ) where
  /-- The clopen piece `O_r ⊆ cylBase α hα p r`, saturated below `α` and avoiding `p`. -/
  set : Set Ambient
  /-- The constant value index `k_r : ℕ` assigned on `O_r`. -/
  valIdx : ℕ
  /-- `O_r` is clopen in `Ambient`. -/
  isClopen : IsClopen set
  /-- `O_r` depends only on coordinates strictly below `α`. -/
  sat : SatBelow α set
  /-- `O_r` lies inside the `r`-th basic neighbourhood `cylBase α hα p r`. -/
  subBase : set ⊆ cylBase α hα p r
  /-- `O_r` does not contain `p`. -/
  notMem : p ∉ set

/-- Existence of one disjoint clopen piece inside `cylBase α hα p N` serving a single `(task, k)`.
-/
private theorem exists_stepPiece (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    (task : StageTask α) (N : ℕ) :
    ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα p N ∧ p ∉ O ∧
      (match task with
        | Sum.inl (b, β) =>
            (IsAccBelow β.val (decodeSet D b β.val ∩ partialX F β.val β.property) p ∧
             IsSingletonFiber F β.val p) →
            ∃ x ∈ decodeSet D b β.val ∩ partialX F β.val β.property,
              ¬ Agree β.val x p ∧
              ∀ z ∈ partialX F α le_rfl, Agree β.val z x → z ∈ O
        | Sum.inr δ =>
            Agree δ.val p (F δ.val δ.property).1 →
            ∃ z ∈ O ∩ partialX F α le_rfl,
              Agree δ.val z (F δ.val δ.property).1 ∧ ¬ Agree α z p) := by
  classical
  cases task with
  | inl bβ =>
    rcases bβ with ⟨b, β⟩
    by_cases hact :
        IsAccBelow β.val (decodeSet D b β.val ∩ partialX F β.val β.property) p ∧
        IsSingletonFiber F β.val p
    · rcases hact with ⟨hacc, hsing⟩
      let K : Set Ambient := partialX F α le_rfl ∩ (cylBase α hα p N)ᶜ
      have hKc : IsCompact K :=
        ((isClosed_partialX hV le_rfl).inter
          (isClopen_cylBase α hα p N).isOpen.isClosed_compl).isCompact
      have hKdisj : ∀ z ∈ K, ¬ Agree β.val z p := fun z ⟨hzX, hzN⟩ hzp ↦
        hzN ((satBelow_cylBase α hα p N (hsing z hzX hzp)).2 (mem_cylBase_self α hα p N))
      have hsep : ∀ z ∈ K, ∃ Fz : Finset (Iio β.val × ℕ),
          let Cz := {y : Ambient | ∀ q ∈ Fz, y q.1.val q.2 = z q.1.val q.2}
          z ∈ Cz ∧ p ∉ Cz := by
        intro z hzK
        have hne : ¬ Agree β.val z p := hKdisj z hzK
        unfold Agree at hne
        push Not at hne
        obtain ⟨ξ, hξβ, hξne⟩ := hne
        have hbit : ∃ n : ℕ, z ξ n ≠ p ξ n := by
          by_contra hall
          push Not at hall
          exact hξne (funext hall)
        obtain ⟨n, hn⟩ := hbit
        refine ⟨{(⟨ξ, hξβ⟩, n)}, fun _ _ ↦ rfl,
          fun hpC ↦ hn (hpC _ (Finset.mem_singleton_self _)).symm⟩
      let Cfun : K → Set Ambient := fun z ↦
        {y : Ambient | ∀ q ∈ Classical.choose (hsep z.val z.property),
          y q.1.val q.2 = z.val q.1.val q.2}
      obtain ⟨s, hs⟩ := hKc.elim_finite_subcover Cfun
        (fun z ↦ (isClopen_cyl (Classical.choose (hsep z.val z.property)) z.val).isOpen)
        (fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, (Classical.choose_spec (hsep z hz)).1⟩)
      let W : Set Ambient := (⋃ z ∈ s, Cfun z)ᶜ
      have hWo : IsOpen W :=
        (s.finite_toSet.isClosed_biUnion fun z _ ↦
          (isClopen_cyl _ z.val).isClosed).isOpen_compl
      have hWsat : SatBelow β.val W :=
        satBelow_compl (satBelow_iUnion fun z ↦ satBelow_iUnion fun _ ↦ satBelow_cyl _ z.val)
      have hpW : p ∈ W := by
        intro hpU
        simp only [mem_iUnion] at hpU
        rcases hpU with ⟨z, _, hpz⟩
        exact (Classical.choose_spec (hsep z.val z.property)).2 hpz
      have hWsub : ∀ z ∈ W ∩ partialX F α le_rfl, z ∈ cylBase α hα p N := by
        intro z ⟨hzW, hzX⟩
        by_contra hzN
        exact hzW (hs ⟨hzX, hzN⟩)
      obtain ⟨x, ⟨hxW, hxS⟩, hxne⟩ := hacc W hWo hWsat hpW
      have hWx : IsOpen (W ∩ {y : Ambient | ¬ Agree β.val y p}) :=
        hWo.inter (isClosed_agree β.val p).isOpen_compl
      have hWxsat : SatBelow β.val (W ∩ {y : Ambient | ¬ Agree β.val y p}) :=
        satBelow_inter hWsat (satBelow_not_agree β.val p)
      obtain ⟨Fx, hFx⟩ := exists_clopen_cyl_below hWx hWxsat ⟨hxW, hxne⟩
      let Cx : Set Ambient := {y : Ambient | ∀ q ∈ Fx, y q.1.val q.2 = x q.1.val q.2}
      let O : Set Ambient := Cx ∩ cylBase α hα p N
      refine ⟨O, (isClopen_cyl Fx x).inter (isClopen_cylBase α hα p N),
        satBelow_inter (satBelow_mono β.property (satBelow_cyl Fx x))
          (satBelow_cylBase α hα p N),
        inter_subset_right,
        fun hpO ↦ (hFx hpO.1).2 (agree_refl β.val p),
        fun _ ↦ ⟨x, hxS, hxne, fun z hzX hzx ↦ ?_⟩⟩
      have hzCx : z ∈ Cx := (satBelow_cyl Fx x hzx).2 (fun _ _ ↦ rfl)
      exact ⟨hzCx, hWsub z ⟨(hFx hzCx).1, hzX⟩⟩
    · refine ⟨∅, isClopen_empty, fun _ _ _ ↦ Iff.rfl, empty_subset _, notMem_empty p,
        fun h ↦ (hact h).elim⟩
  | inr δ =>
    by_cases hact : Agree δ.val p (F δ.val δ.property).1
    · obtain ⟨z, ⟨hzN, hzX⟩, hzδ, hzne⟩ :=
        no_isolated_in_split_fiber hV δ.property le_rfl hp hact
          (isClopen_cylBase α hα p N).isOpen (satBelow_cylBase α hα p N)
          (mem_cylBase_self α hα p N)
      have hWo : IsOpen (cylBase α hα p N ∩ {y : Ambient | ¬ Agree α y p}) :=
        (isClopen_cylBase α hα p N).isOpen.inter (isClosed_agree α p).isOpen_compl
      have hWsat : SatBelow α (cylBase α hα p N ∩ {y : Ambient | ¬ Agree α y p}) :=
        satBelow_inter (satBelow_cylBase α hα p N) (satBelow_not_agree α p)
      obtain ⟨Fz, hFz⟩ := exists_clopen_cyl_below hWo hWsat ⟨hzN, hzne⟩
      let O : Set Ambient := {y : Ambient | ∀ q ∈ Fz, y q.1.val q.2 = z q.1.val q.2}
      refine ⟨O, isClopen_cyl Fz z, satBelow_cyl Fz z,
        fun y hy ↦ (hFz hy).1,
        fun hpO ↦ (hFz hpO).2 (agree_refl α p),
        fun _ ↦ ⟨z, ⟨fun _ _ ↦ rfl, hzX⟩, hzδ, hzne⟩⟩
    · refine ⟨∅, isClopen_empty, fun _ _ _ ↦ Iff.rfl, empty_subset _, notMem_empty p,
        fun h ↦ (hact h).elim⟩

private theorem countable_stageTask (α : StageOrd) : Countable (StageTask α × ℕ) := by
  let : Countable (Iic α) := (countable_Iic_stageOrd α).to_subtype
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  infer_instance

/-- Surjection enumerating `StageTask α × ℕ` infinitely often (via `Nat.unpair`). -/
private def enumTasks (α : StageOrd) : ℕ → StageTask α × ℕ :=
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (false, ⟨⊥, mem_Iic.2 bot_le⟩), 0)⟩
  let e : ℕ → StageTask α × ℕ := Classical.choose (exists_surjective_nat (StageTask α × ℕ))
  fun r ↦ e (Nat.unpair r).1

private theorem enumTasks_infinite (α : StageOrd) (t : StageTask α × ℕ) (M : ℕ) :
    ∃ r ≥ M, enumTasks α r = t := by
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (false, ⟨⊥, mem_Iic.2 bot_le⟩), 0)⟩
  have hsurj : Surjective (Classical.choose (exists_surjective_nat (StageTask α × ℕ))) :=
    Classical.choose_spec (exists_surjective_nat (StageTask α × ℕ))
  obtain ⟨a, ha⟩ := hsurj t
  refine ⟨Nat.pair a M, Nat.right_le_pair a M, ?_⟩
  dsimp only [enumTasks]
  rw [Nat.unpair_pair, ha]

/-- State for the `ℕ`-recursion building pairwise disjoint clopen pieces `O_r ⊆ cylBase r`. -/
private structure PieceRecState (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (r : ℕ) where
  /-- The clopen piece chosen at step `r`. -/
  piece : StepPiece α hα p r
  /-- The cumulative clopen union `⋃ j ≤ r, O_j`, saturated below `α` and avoiding `p`. -/
  cumUnion : Set Ambient
  /-- `cumUnion` is clopen. -/
  cumClopen : IsClopen cumUnion
  /-- `cumUnion` is saturated below `α`. -/
  cumSat : SatBelow α cumUnion
  /-- `p ∉ cumUnion`. -/
  cumNotMem : p ∉ cumUnion
  /-- `piece.set ⊆ cumUnion`. -/
  pieceSub : piece.set ⊆ cumUnion

/-- One step of the `ℕ`-recursion for `PieceRecState`. -/
private def nextPieceState (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (r : ℕ)
    (prev : PieceRecState α hα p r) :
    PieceRecState α hα p (r + 1) := by
  have hsub : {y : Ambient | Agree α y p} ⊆ prev.cumUnionᶜ := fun y hy hyU ↦
    prev.cumNotMem ((prev.cumSat hy).1 hyU)
  have hexN := exists_cylBase_subset_of_isOpen hα prev.cumClopen.isClosed.isOpen_compl hsub
  let N : ℕ := max (r + 1) (Classical.choose hexN)
  let tk := enumTasks α (r + 1)
  have hexO := exists_stepPiece D hα F hV hp tk.1 N
  let O := Classical.choose hexO
  have hO := Classical.choose_spec hexO
  let pc : StepPiece α hα p (r + 1) :=
    ⟨O, tk.2, hO.1, hO.2.1, hO.2.2.1.trans (cylBase_anti α hα p (le_max_left _ _)), hO.2.2.2.1⟩
  exact
    ⟨pc, prev.cumUnion ∪ O, prev.cumClopen.union hO.1,
      fun _ _ hxy ↦ or_congr (prev.cumSat hxy) (hO.2.1 hxy),
      fun h ↦ h.elim prev.cumNotMem hO.2.2.2.1,
      subset_union_right⟩

/-- Full `ℕ`-recursion of `PieceRecState`. -/
private def pieceRec (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) :
    ∀ r : ℕ, PieceRecState α hα p r :=
  Nat.rec
    (let tk := enumTasks α 0
     let hexO := exists_stepPiece D hα F hV hp tk.1 0
     let O := Classical.choose hexO
     let hO := Classical.choose_spec hexO
     ⟨⟨O, tk.2, hO.1, hO.2.1, hO.2.2.1, hO.2.2.2.1⟩,
       O, hO.1, hO.2.1, hO.2.2.2.1, Subset.rfl⟩)
    (nextPieceState D hα F hV hp)

private theorem pieceRec_cumUnion_mono (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {i j : ℕ} (hij : i ≤ j) :
    (pieceRec D hα F hV hp i).cumUnion ⊆ (pieceRec D hα F hV hp j).cumUnion := by
  induction hij with
  | refl => exact Subset.rfl
  | step _ ih => exact ih.trans subset_union_left

private theorem pieceRec_disjoint (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {i j : ℕ} (hij : i < j) :
    Disjoint (pieceRec D hα F hV hp i).piece.set (pieceRec D hα F hV hp j).piece.set := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hij
  have hi_le : i ≤ i + r := Nat.le_add_right i r
  have hsub_i : (pieceRec D hα F hV hp i).piece.set ⊆
      (pieceRec D hα F hV hp (i + r)).cumUnion :=
    (pieceRec D hα F hV hp i).pieceSub.trans (pieceRec_cumUnion_mono D hα F hV hp hi_le)
  have hdisj : Disjoint (pieceRec D hα F hV hp (i + r)).cumUnion
      (pieceRec D hα F hV hp (i + r + 1)).piece.set := by
    dsimp only [pieceRec, nextPieceState]
    set prev := pieceRec D hα F hV hp (i + r)
    have hexN := exists_cylBase_subset_of_isOpen hα prev.cumClopen.isClosed.isOpen_compl
      (fun y hy hyU ↦ prev.cumNotMem ((prev.cumSat hy).1 hyU))
    have hNsub : cylBase α hα p (max (i + r + 1) (Classical.choose hexN)) ⊆ prev.cumUnionᶜ :=
      (cylBase_anti α hα p (le_max_right _ _)).trans (Classical.choose_spec hexN)
    have hOsub := (Classical.choose_spec (exists_stepPiece D hα F hV hp
      (enumTasks α (i + r + 1)).1 (max (i + r + 1) (Classical.choose hexN)))).2.2.1
    exact disjoint_left.2 fun y hyU hyO ↦ hNsub (hOsub hyO) hyU
  exact hdisj.mono_left hsub_i

/-- The stage-`α` splitting map `g_α : Ambient → Cantor` (for `⊥ < α`), locally constant away from
the `p`-fibre. -/
private def stageMapPos (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (x : Ambient) : Cantor := by
  classical
  exact if h : ∃ r : ℕ, x ∈ (pieceRec D hα F hV hp r).piece.set then
    denseCantor (pieceRec D hα F hV hp (Classical.choose h)).piece.valIdx
  else denseCantor 0

private theorem stageMapPos_eq_of_mem (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {r : ℕ} {x : Ambient}
    (hx : x ∈ (pieceRec D hα F hV hp r).piece.set) :
    stageMapPos D hα F hV hp x = denseCantor (pieceRec D hα F hV hp r).piece.valIdx := by
  classical
  dsimp only [stageMapPos]
  have hex : ∃ s : ℕ, x ∈ (pieceRec D hα F hV hp s).piece.set := ⟨r, hx⟩
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  have huniq : Classical.choose hex = r := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact disjoint_left.1 (pieceRec_disjoint D hα F hV hp hlt) (Classical.choose_spec hex) hx
    · exact disjoint_left.1 (pieceRec_disjoint D hα F hV hp hgt) hx (Classical.choose_spec hex)
  rw [huniq]

private theorem stageMapPos_sat (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {x y : Ambient} (hxy : Agree α x y) :
    stageMapPos D hα F hV hp x = stageMapPos D hα F hV hp y := by
  classical
  by_cases hx : ∃ r : ℕ, x ∈ (pieceRec D hα F hV hp r).piece.set
  · obtain ⟨r, hr⟩ := hx
    have hry : y ∈ (pieceRec D hα F hV hp r).piece.set :=
      ((pieceRec D hα F hV hp r).piece.sat hxy).1 hr
    rw [stageMapPos_eq_of_mem D hα F hV hp hr, stageMapPos_eq_of_mem D hα F hV hp hry]
  · have hy : ¬ ∃ r : ℕ, y ∈ (pieceRec D hα F hV hp r).piece.set := by
      rintro ⟨r, hr⟩
      exact hx ⟨r, ((pieceRec D hα F hV hp r).piece.sat hxy).2 hr⟩
    simp only [stageMapPos, dite_eq_right_of_eq_false (eq_false hx),
      dite_eq_right_of_eq_false (eq_false hy)]

private theorem pieceRec_mem_cumUnion (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {R : ℕ} {y : Ambient}
    (hy : y ∈ (pieceRec D hα F hV hp R).cumUnion) :
    ∃ r ≤ R, y ∈ (pieceRec D hα F hV hp r).piece.set := by
  induction R with
  | zero => exact ⟨0, le_rfl, hy⟩
  | succ n ih =>
    rcases hy with hyPrev | hyNew
    · obtain ⟨r, hr, hyr⟩ := ih hyPrev
      exact ⟨r, Nat.le_succ_of_le hr, hyr⟩
    · exact ⟨n + 1, le_rfl, hyNew⟩

private theorem stageMapPos_locConst (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {x : Ambient} (hxp : ¬ Agree α x p) :
    ∃ U : Set Ambient, IsOpen U ∧ SatBelow α U ∧ x ∈ U ∧
      ∀ y ∈ U, stageMapPos D hα F hV hp y = stageMapPos D hα F hV hp x := by
  classical
  by_cases hx : ∃ r : ℕ, x ∈ (pieceRec D hα F hV hp r).piece.set
  · obtain ⟨r, hr⟩ := hx
    refine ⟨(pieceRec D hα F hV hp r).piece.set,
      (pieceRec D hα F hV hp r).piece.isClopen.isOpen,
      (pieceRec D hα F hV hp r).piece.sat, hr, fun y hy ↦ ?_⟩
    rw [stageMapPos_eq_of_mem D hα F hV hp hy, stageMapPos_eq_of_mem D hα F hV hp hr]
  · have hnotAll : ∃ R : ℕ, x ∉ cylBase α hα p R := by
      by_contra hall
      push Not at hall
      exact hxp ((agree_iff_forall_mem_cylBase α hα p x).2 hall)
    obtain ⟨R, hR⟩ := hnotAll
    let U : Set Ambient :=
      (cylBase α hα p R)ᶜ ∩ ((pieceRec D hα F hV hp R).cumUnion)ᶜ
    have hUo : IsOpen U :=
      (isClopen_cylBase α hα p R).isClosed.isOpen_compl.inter
        (pieceRec D hα F hV hp R).cumClopen.isClosed.isOpen_compl
    have hUsat : SatBelow α U :=
      satBelow_inter (satBelow_compl (satBelow_cylBase α hα p R))
        (satBelow_compl (pieceRec D hα F hV hp R).cumSat)
    have hxU : x ∈ U := ⟨hR, fun hxC ↦ by
      obtain ⟨r, _, hyr⟩ := pieceRec_mem_cumUnion D hα F hV hp hxC
      exact hx ⟨r, hyr⟩⟩
    refine ⟨U, hUo, hUsat, hxU, fun y hyU ↦ ?_⟩
    have hyNo : ¬ ∃ r : ℕ, y ∈ (pieceRec D hα F hV hp r).piece.set := by
      rintro ⟨r, hyr⟩
      rcases le_or_gt r R with hle | hgt
      · exact hyU.2 (pieceRec_cumUnion_mono D hα F hV hp hle
          ((pieceRec D hα F hV hp r).pieceSub hyr))
      · exact hyU.1 (cylBase_anti α hα p hgt.le ((pieceRec D hα F hV hp r).piece.subBase hyr))
    simp only [stageMapPos, dite_eq_right_of_eq_false (eq_false hyNo),
      dite_eq_right_of_eq_false (eq_false hx)]

private theorem pieceRec_succ_spec (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (r' : ℕ) :
    match (enumTasks α (r' + 1)).1 with
    | Sum.inl (b, β) =>
        (IsAccBelow β.val (decodeSet D b β.val ∩ partialX F β.val β.property) p ∧
         IsSingletonFiber F β.val p) →
        ∃ x ∈ decodeSet D b β.val ∩ partialX F β.val β.property,
          ¬ Agree β.val x p ∧
          ∀ z ∈ partialX F α le_rfl, Agree β.val z x →
            z ∈ (pieceRec D hα F hV hp (r' + 1)).piece.set
    | Sum.inr δ =>
        Agree δ.val p (F δ.val δ.property).1 →
        ∃ z ∈ (pieceRec D hα F hV hp (r' + 1)).piece.set ∩ partialX F α le_rfl,
          Agree δ.val z (F δ.val δ.property).1 ∧ ¬ Agree α z p := by
  dsimp only [pieceRec, nextPieceState]
  exact (Classical.choose_spec (exists_stepPiece D hα F hV hp (enumTasks α (r' + 1)).1
    (max (r' + 1) (Classical.choose (exists_cylBase_subset_of_isOpen hα
      (pieceRec D hα F hV hp r').cumClopen.isClosed.isOpen_compl
      (fun y hy hyU ↦ (pieceRec D hα F hV hp r').cumNotMem
        (((pieceRec D hα F hV hp r').cumSat hy).1 hyU))))))).2.2.2.2

private theorem stageMapPos_spec1 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    {b : Bool} {β : StageOrd} (hβα : β ≤ α)
    (hacc : IsAccBelow β (decodeSet D b β ∩ partialX F β hβα) p)
    (hsing : IsSingletonFiber F β p)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : p ∈ U) :
    ∃ x ∈ decodeSet D b β ∩ partialX F β hβα,
      ¬ Agree β x p ∧
      ∀ z ∈ partialX F α le_rfl, Agree β z x →
        z ∈ U ∧ ¬ Agree α z p ∧ stageMapPos D hα F hV hp z = denseCantor k := by
  have hsub : {y : Ambient | Agree α y p} ⊆ U := fun y hy ↦ (hUsat hy).2 hpU
  obtain ⟨M, hM⟩ := exists_cylBase_subset_of_isOpen hα hUo hsub
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inl (b, ⟨β, hβα⟩), k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := pieceRec_succ_spec D hα F hV hp r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inl (b, ⟨β, hβα⟩) := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨x, hxS, hxne, hxfib⟩ := hspec' ⟨hacc, hsing⟩
  refine ⟨x, hxS, hxne, fun z hzX hzx ↦ ?_⟩
  have hzO : z ∈ (pieceRec D hα F hV hp (r' + 1)).piece.set := hxfib z hzX hzx
  have hzU : z ∈ U :=
    hM (cylBase_anti α hα p (by omega : M ≤ r' + 1)
      ((pieceRec D hα F hV hp (r' + 1)).piece.subBase hzO))
  have hznep : ¬ Agree α z p := fun h ↦
    (pieceRec D hα F hV hp (r' + 1)).piece.notMem
      (((pieceRec D hα F hV hp (r' + 1)).piece.sat h).1 hzO)
  have hzg : stageMapPos D hα F hV hp z = denseCantor k := by
    rw [stageMapPos_eq_of_mem D hα F hV hp hzO]
    change denseCantor (enumTasks α (r' + 1)).2 = denseCantor k
    rw [h2]
  exact ⟨hzU, hznep, hzg⟩

private theorem stageMapPos_spec2 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    {δ : StageOrd} (hδα : δ < α) (hpδ : Agree δ p (F δ hδα).1)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : p ∈ U) :
    ∃ z ∈ U ∩ partialX F α le_rfl,
      Agree δ z (F δ hδα).1 ∧ ¬ Agree α z p ∧
      stageMapPos D hα F hV hp z = denseCantor k := by
  have hsub : {y : Ambient | Agree α y p} ⊆ U := fun y hy ↦ (hUsat hy).2 hpU
  obtain ⟨M, hM⟩ := exists_cylBase_subset_of_isOpen hα hUo hsub
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inr ⟨δ, hδα⟩, k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := pieceRec_succ_spec D hα F hV hp r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inr ⟨δ, hδα⟩ := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨z, ⟨hzO, hzX⟩, hzδ, hznep⟩ := hspec' hpδ
  have hzU : z ∈ U :=
    hM (cylBase_anti α hα p (by omega : M ≤ r' + 1)
      ((pieceRec D hα F hV hp (r' + 1)).piece.subBase hzO))
  have hzg : stageMapPos D hα F hV hp z = denseCantor k := by
    rw [stageMapPos_eq_of_mem D hα F hV hp hzO]
    change denseCantor (enumTasks α (r' + 1)).2 = denseCantor k
    rw [h2]
  exact ⟨z, ⟨hzU, hzX⟩, hzδ, hznep, hzg⟩

/-- Single-stage step constructor producing `(p_α, g_α)` from valid prior stages. -/
private def buildStep (D : FedorchukData) (α : StageOrd)
    (F : ∀ β, β < α → Ambient × (Ambient → Cantor)) :
    Ambient × (Ambient → Cantor) := by
  classical
  exact if hV : ValidBefore F then
    let p := chooseSplitPoint D F hV
    if hα : ⊥ < α then
      (p, stageMapPos D hα F hV (chooseSplitPoint_mem D F hV))
    else
      (p, fun _ ↦ denseCantor 0)
  else
    (fun _ _ ↦ false, fun _ ↦ denseCantor 0)

/-! ### Transfinite recursion and the Fedorchuk compactum -/

/-- The transfinite sequence of `(p_α, g_α)` pairs indexed by `StageOrd`. -/
private def stage (D : FedorchukData) : StageOrd → Ambient × (Ambient → Cantor) :=
  wellFounded_lt.fix fun α F ↦ buildStep D α F

/-- The split point at stage `α`. -/
private def splitPt (D : FedorchukData) (α : StageOrd) : Ambient :=
  (stage D α).1

/-- The splitting map at stage `α`. -/
private def splitMap (D : FedorchukData) (α : StageOrd) : Ambient → Cantor :=
  (stage D α).2

/-- The stage-`α` closed subset `X_α ⊆ Ambient`. -/
private def XStage (D : FedorchukData) (α : StageOrd) : Set Ambient :=
  {x : Ambient | ∀ β < α, Agree β x (splitPt D β) ∨ x β = splitMap D β x}

/-- The inverse-limit closed subset `X ⊆ Ambient`. -/
private def XSet (D : FedorchukData) : Set Ambient :=
  {x : Ambient | ∀ β : StageOrd, Agree β x (splitPt D β) ∨ x β = splitMap D β x}

private theorem stage_eq_buildStep (D : FedorchukData) (α : StageOrd) :
    stage D α = buildStep D α (fun β _ ↦ stage D β) := by
  unfold stage
  rw [wellFounded_lt.fix_eq]

/-- Every initial segment of `stage D` satisfies `ValidBefore`. -/
private theorem validBefore_stage (D : FedorchukData) (α : StageOrd) :
    ValidBefore (fun β (_ : β < α) ↦ stage D β) := by
  refine wellFounded_lt.induction
    (C := fun α ↦ ValidBefore (fun β (_ : β < α) ↦ stage D β)) α fun α ih ↦ ?_
  refine ⟨fun β hβ ↦ ?_, fun β hβ x y hxy ↦ ?_, fun β hβ x hxp ↦ ?_⟩
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change (stage D β).1 ∈ XStage D β
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    split_ifs
    · exact chooseSplitPoint_mem D _ hVβ
    · exact chooseSplitPoint_mem D _ hVβ
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change (stage D β).2 x = (stage D β).2 y
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    split_ifs with hβpos
    · exact stageMapPos_sat D hβpos _ hVβ (chooseSplitPoint_mem D _ hVβ) hxy
    · rfl
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change ¬ Agree β x (stage D β).1 at hxp
    rw [hst] at hxp ⊢
    dsimp only [buildStep] at hxp ⊢
    rw [dite_eq_left_of_eq_true (eq_true hVβ)] at hxp ⊢
    by_cases hβpos : ⊥ < β
    · rw [dite_eq_left_of_eq_true (eq_true hβpos)] at hxp ⊢
      exact stageMapPos_locConst D hβpos _ hVβ (chooseSplitPoint_mem D _ hVβ) hxp
    · exfalso
      have hβbot : β = ⊥ := le_antisymm (not_lt.1 hβpos) bot_le
      subst hβbot
      exact hxp fun ξ hξ ↦ (not_lt_bot hξ).elim

private theorem splitPt_mem (D : FedorchukData) (α : StageOrd) :
    splitPt D α ∈ XStage D α :=
  (validBefore_stage D (Order.succ α)).p_mem α (Order.lt_succ α)

private theorem splitMap_sat (D : FedorchukData) (α : StageOrd) {x y : Ambient}
    (hxy : Agree α x y) : splitMap D α x = splitMap D α y :=
  (validBefore_stage D (Order.succ α)).g_sat α (Order.lt_succ α) x y hxy

private theorem splitMap_locConst (D : FedorchukData) (α : StageOrd) {x : Ambient}
    (hxp : ¬ Agree α x (splitPt D α)) :
    ∃ U : Set Ambient, IsOpen U ∧ SatBelow α U ∧ x ∈ U ∧
      ∀ y ∈ U, splitMap D α y = splitMap D α x :=
  (validBefore_stage D (Order.succ α)).g_locConst α (Order.lt_succ α) x hxp

private theorem satBelow_XStage (D : FedorchukData) (α : StageOrd) :
    SatBelow α (XStage D α) :=
  satBelow_partialX (validBefore_stage D α) le_rfl

private theorem isClosed_XStage (D : FedorchukData) (α : StageOrd) :
    IsClosed (XStage D α) :=
  isClosed_partialX (validBefore_stage D α) le_rfl

private theorem XStage_anti (D : FedorchukData) {β α : StageOrd} (hβα : β ≤ α) :
    XStage D α ⊆ XStage D β :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hβα)

private theorem XStage_surj (D : FedorchukData) {δ β : StageOrd} (hδβ : δ ≤ β) {y : Ambient}
    (hy : y ∈ XStage D δ) : ∃ x ∈ XStage D β, Agree δ x y :=
  partialX_surj (validBefore_stage D β) hδβ le_rfl hy

private theorem isClosed_XSet (D : FedorchukData) : IsClosed (XSet D) := by
  have hEq : XSet D = ⋂ α : StageOrd, XStage D α := by
    ext x
    simp only [XSet, XStage, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h _ β _ ↦ h β, fun h β ↦ h (Order.succ β) β (Order.lt_succ β)⟩
  rw [hEq]
  exact isClosed_iInter fun α ↦ isClosed_XStage D α

private theorem XSet_subset_XStage (D : FedorchukData) (α : StageOrd) :
    XSet D ⊆ XStage D α :=
  fun _ hx β _ ↦ hx β

/-- Every point of `XStage D α` lifts to a point of `XSet D` agreeing below `α`. -/
private theorem XSet_surj (D : FedorchukData) (α : StageOrd) {y : Ambient}
    (hy : y ∈ XStage D α) : ∃ x ∈ XSet D, Agree α x y := by
  let K : Ici α → Set Ambient := fun β ↦ XStage D β.val ∩ {x : Ambient | Agree α x y}
  have hKclosed : ∀ β : Ici α, IsClosed (K β) := fun β ↦
    (isClosed_XStage D β.val).inter (isClosed_agree α y)
  have hKcomp : ∀ β : Ici α, IsCompact (K β) := fun β ↦ (hKclosed β).isCompact
  have hKne : ∀ β : Ici α, (K β).Nonempty := fun β ↦ by
    obtain ⟨x, hx, hxy⟩ := XStage_surj D β.property hy
    exact ⟨x, hx, hxy⟩
  have hdir : Directed (· ⊇ ·) K := fun β₁ β₂ ↦
    ⟨⟨max β₁.val β₂.val, mem_Ici.2 (le_max_of_le_left β₁.property)⟩,
      inter_subset_inter_left _ (XStage_anti D (le_max_left _ _)),
      inter_subset_inter_left _ (XStage_anti D (le_max_right _ _))⟩
  have : Nonempty (Ici α) := ⟨⟨α, mem_Ici.2 le_rfl⟩⟩
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKne hKcomp hKclosed
  refine ⟨x, fun β ↦ ?_, (mem_iInter.1 hx ⟨α, mem_Ici.2 le_rfl⟩).2⟩
  let γ := max α (Order.succ β)
  exact (mem_iInter.1 hx ⟨γ, mem_Ici.2 (le_max_left _ _)⟩).1 β
    ((Order.lt_succ β).trans_le (le_max_right _ _))

private def Live (D : FedorchukData) (β : StageOrd) (x : Ambient) : Prop :=
  D.freeze = true → ∀ γ < β, Agree γ x (splitPt D γ) → x γ ≠ terminal

private theorem split_live (D : FedorchukData) (α : StageOrd) : Live D α (splitPt D α) := by
  have hV := validBefore_stage D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]
    rw [stage_eq_buildStep]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV)]
    split_ifs <;> rfl
  rw [hpt]
  exact (exists_active_split D _ hV).choose_spec.2.1

/-- Every live point of `XStage D β` is eventually split at some stage `α ≥ β`. -/
private theorem exists_split_above (D : FedorchukData) {β : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D β) (ha : Live D β y) : ∃ α ≥ β, Agree β (splitPt D α) y := by
  obtain ⟨γ, hγ⟩ := D.enumProj_surj β (proj β y)
  obtain ⟨α, hβα, hsched⟩ := D.sched_cofinal β γ β
  refine ⟨α, hβα.le, ?_⟩
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV)]
    split_ifs <;> rfl
  rw [hpt]
  exact (exists_active_split D _ hV).choose_spec.2.2 hβα.le hsched y hy ha hγ.symm

private theorem splitMap_spec1 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    {b : Bool} {β : StageOrd} (hβα : β ≤ α)
    (hacc : IsAccBelow β (decodeSet D b β ∩ XStage D β) (splitPt D α))
    (hsing : ∀ z ∈ XStage D α, Agree β z (splitPt D α) → Agree α z (splitPt D α))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : splitPt D α ∈ U) :
    ∃ x ∈ decodeSet D b β ∩ XStage D β,
      ¬ Agree β x (splitPt D α) ∧
      ∀ z ∈ XStage D α, Agree β z x →
        z ∈ U ∧ ¬ Agree α z (splitPt D α) ∧ splitMap D α z = denseCantor k := by
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ stage D ξ) hV
      (chooseSplitPoint_mem D _ hV) := by
    dsimp only [splitMap]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hpt] at hacc hsing hpU ⊢
  rw [hmp]
  exact stageMapPos_spec1 D hα (fun ξ _ ↦ stage D ξ) hV (chooseSplitPoint_mem D _ hV)
    hβα hacc hsing k hUo hUsat hpU

private theorem splitMap_spec2 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    {δ : StageOrd} (hδα : δ < α) (hpδ : Agree δ (splitPt D α) (splitPt D δ))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : splitPt D α ∈ U) :
    ∃ z ∈ U ∩ XStage D α,
      Agree δ z (splitPt D δ) ∧ ¬ Agree α z (splitPt D α) ∧
      splitMap D α z = denseCantor k := by
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ stage D ξ) hV
      (chooseSplitPoint_mem D _ hV) := by
    dsimp only [splitMap]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hpt] at hpδ hpU ⊢
  rw [hmp]
  exact stageMapPos_spec2 D hα (fun ξ _ ↦ stage D ξ) hV (chooseSplitPoint_mem D _ hV)
    hδα hpδ k hUo hUsat hpU

/-! ### Master Closure Theorem -/

/-- Helper for `fiber_subset_closure_of_decode`: if `α₀ ≥ lam` is the least stage whose split
point lies over `y`, then the `lam`-fibre of `y` in `XStage D α₀` is a singleton. -/
private theorem fiber_singleton_of_min_split (D : FedorchukData) {lam α₀ : StageOrd}
    {y : Ambient} (hα₀_ge : lam ≤ α₀) (hα₀_ag : Agree lam (splitPt D α₀) y)
    (hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ Agree lam (splitPt D β) y)) :
    ∀ z ∈ XStage D α₀, Agree lam z (splitPt D α₀) → Agree α₀ z (splitPt D α₀) := by
  have hsing_all : ∀ β ≤ α₀, lam ≤ β → ∀ z₁ ∈ XStage D β, ∀ z₂ ∈ XStage D β,
      Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂ := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ β ≤ α₀ → lam ≤ β → ∀ z₁ ∈ XStage D β, ∀ z₂ ∈ XStage D β,
        Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂) β
      fun β ih hβα₀ hlamβ z₁ hz₁ z₂ hz₂ h1 h2 ↦ ?_
    intro ξ hξβ
    rcases lt_or_ge ξ lam with hξlam | hlamξ
    · exact (h1 ξ hξlam).trans (h2 ξ hξlam).symm
    · have hξα₀ : ξ < α₀ := lt_of_lt_of_le hξβ hβα₀
      have hIH : Agree ξ z₁ z₂ :=
        ih ξ hξβ hξα₀.le hlamξ z₁ (XStage_anti D hξβ.le hz₁) z₂ (XStage_anti D hξβ.le hz₂) h1 h2
      have h1ne : ¬ Agree ξ z₁ (splitPt D ξ) := fun h ↦
        hα₀_min ξ hξα₀ ⟨hlamξ, agree_trans (agree_mono hlamξ (agree_symm h)) h1⟩
      have h2ne : ¬ Agree ξ z₂ (splitPt D ξ) := fun h ↦
        hα₀_min ξ hξα₀ ⟨hlamξ, agree_trans (agree_mono hlamξ (agree_symm h)) h2⟩
      have heq1 : z₁ ξ = splitMap D ξ z₁ := (hz₁ ξ hξβ).resolve_left h1ne
      have heq2 : z₂ ξ = splitMap D ξ z₂ := (hz₂ ξ hξβ).resolve_left h2ne
      rw [heq1, heq2, splitMap_sat D ξ hIH]
  exact fun z hz hzp ↦ hsing_all α₀ le_rfl hα₀_ge z hz (splitPt D α₀) (splitPt_mem D α₀)
    (agree_trans hzp hα₀_ag) hα₀_ag

private theorem eq_of_no_split (D : FedorchukData) {lam : StageOrd} {x y : XSet D}
    (hag : Agree lam x.val y.val)
    (hn : ¬ ∃ α ≥ lam, Agree lam (splitPt D α) y.val) : x = y := by
  apply Subtype.ext
  funext ξ
  refine wellFounded_lt.induction (C := fun ξ ↦ x.val ξ = y.val ξ) ξ fun γ ih ↦ ?_
  rcases lt_or_ge γ lam with h | h
  · exact hag γ h
  have hy : ¬ Agree γ y.val (splitPt D γ) :=
    fun he ↦ hn ⟨γ, h, agree_mono h (agree_symm he)⟩
  have hx : ¬ Agree γ x.val (splitPt D γ) := fun he ↦ hy (agree_trans (agree_symm ih) he)
  exact ((x.property γ).resolve_left hx).trans
    ((splitMap_sat D γ ih).trans ((y.property γ).resolve_left hy).symm)

private theorem unsplit_fiber_closure (D : FedorchukData)
    {C : Set (XSet D)} {b : Bool} {lam : StageOrd}
    (hdec : ∀ x ∈ decodeSet D b lam ∩ XStage D lam, ∃ c ∈ C, Agree lam x c.val)
    {y : Ambient}
    (hexSplit : ¬ ∃ α ≥ lam, Agree lam (splitPt D α) y)
    (hyAcc : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) y) :
    {x : XSet D | Agree lam x.val y} ⊆ closure C := by
  intro x hx
  let π : XSet D → (Iio lam → Cantor) := fun z ↦ proj lam z.val
  have hp : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact
  have hc := hp.isClosedMap (closure C) isClosed_closure
  by_cases h : π x ∈ π '' closure C
  · obtain ⟨z, hz, he⟩ := h
    have heq : z = x := eq_of_no_split D (agree_iff_proj_eq.mpr he)
      (fun ⟨α, hα, ha⟩ ↦ hexSplit ⟨α, hα, agree_trans ha hx⟩)
    exact heq ▸ hz
  have hy : proj lam y ∈ (π '' closure C)ᶜ := by
    rw [← agree_iff_proj_eq.mp (show Agree lam x.val y from hx)]
    exact h
  obtain ⟨u, ⟨hu, hd⟩, _⟩ := hyAcc _ (hc.isOpen_compl.preimage (continuous_proj lam))
    (fun _ _ ha ↦ by simp only [mem_preimage, agree_iff_proj_eq.mp ha]) hy
  obtain ⟨c, hc, hag⟩ := hdec u hd
  exact (hu ⟨c, subset_closure hc, (agree_iff_proj_eq.mp hag).symm⟩).elim

/-- If a subset `C ⊆ XSet D` has its `lam`-projection captured by `decodeSet D b lam`, then for
every accumulation point `y ∈ XStage D lam` of `C` below `lam`, the entire `lam`-fibre over `y`
lies in `closure C`. -/
private theorem fiber_subset_closure_of_decode (D : FedorchukData)
    {C : Set (XSet D)} {b : Bool} {lam : StageOrd}
    (hdec : ∀ x ∈ decodeSet D b lam ∩ XStage D lam, ∃ c ∈ C, Agree lam x c.val)
    {y : Ambient} (hyX : y ∈ XStage D lam)
    (hyAcc : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) y) :
    {x : XSet D | Agree lam x.val y} ⊆ closure C := by
  by_cases hexSplit : ∃ α ≥ lam, Agree lam (splitPt D α) y
  case neg =>
    exact unsplit_fiber_closure D hdec hexSplit hyAcc
  change ({α : StageOrd | lam ≤ α ∧ Agree lam (splitPt D α) y}).Nonempty at hexSplit
  let α₀ : StageOrd := wellFounded_lt.min {α | lam ≤ α ∧ Agree lam (splitPt D α) y} hexSplit
  have hα₀_mem : lam ≤ α₀ ∧ Agree lam (splitPt D α₀) y := wellFounded_lt.min_mem _ hexSplit
  have hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ Agree lam (splitPt D β) y) := fun β hβ hmem ↦
    wellFounded_lt.not_lt_min _ hmem hβ
  have hlampos : ⊥ < lam := by
    by_contra h
    have hlambot : lam = ⊥ := le_antisymm (not_lt.1 h) bot_le
    subst hlambot
    obtain ⟨x, _, hne⟩ := hyAcc Set.univ isOpen_univ (fun _ _ _ ↦ Iff.rfl) trivial
    exact hne fun ξ hξ ↦ (not_lt_bot hξ).elim
  have hα₀pos : ⊥ < α₀ := lt_of_lt_of_le hlampos hα₀_mem.1
  have hsing : ∀ z ∈ XStage D α₀, Agree lam z (splitPt D α₀) → Agree α₀ z (splitPt D α₀) :=
    fiber_singleton_of_min_split D hα₀_mem.1 hα₀_mem.2 hα₀_min
  have hacc_p : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) (splitPt D α₀) := by
    intro U hUo hUsat hpU
    have hyU : y ∈ U := (hUsat hα₀_mem.2).1 hpU
    obtain ⟨x, ⟨hxU, hxS⟩, hxne⟩ := hyAcc U hUo hUsat hyU
    exact ⟨x, ⟨hxU, hxS⟩, fun h ↦ hxne (agree_trans h hα₀_mem.2)⟩
  have hstageCl : ∀ β : StageOrd, Order.succ α₀ ≤ β → ∀ w ∈ XStage D β,
      Agree α₀ w (splitPt D α₀) →
      ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U →
      ∃ c ∈ C, c.val ∈ U := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ Order.succ α₀ ≤ β → ∀ w ∈ XStage D β, Agree α₀ w (splitPt D α₀) →
        ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U → ∃ c ∈ C, c.val ∈ U) β
      fun β ih hβge w hwX hwα₀ U hUo hUsat hwU ↦ ?_
    rcases eq_or_lt_of_le hβge with rfl | hβgt
    · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hwU
      let F_lt : Finset (Iio α₀ × ℕ) :=
        F₀.attach.biUnion fun q ↦
          if h : q.val.1.val < α₀ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
      let F_eq : Finset ℕ :=
        F₀.attach.biUnion fun q ↦ if q.val.1.val = α₀ then {q.val.2} else ∅
      let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
      let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w α₀ n}
      have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
      have hU_lt_sat : SatBelow α₀ U_lt := satBelow_cyl F_lt w
      have hpU_lt : splitPt D α₀ ∈ U_lt := (hU_lt_sat (agree_symm hwα₀)).2 (fun _ _ ↦ rfl)
      have hV_eq_o : IsOpen V_eq := by
        have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w α₀ n} := by
          ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
        rw [hEq]
        exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
      obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
        ⟨w α₀, fun _ _ ↦ rfl⟩
      obtain ⟨x, hxS, _, hxfib⟩ := splitMap_spec1 D hα₀pos hα₀_mem.1 hacc_p hsing k
        hU_lt_o hU_lt_sat hpU_lt
      obtain ⟨c, hcC, hcx⟩ := hdec x hxS
      have hcXα₀ : c.val ∈ XStage D α₀ := XSet_subset_XStage D α₀ c.property
      have ⟨hcU_lt, hcne, hcg⟩ := hxfib c.val hcXα₀ (agree_symm hcx)
      have hcα₀ : c.val α₀ = denseCantor k :=
        (c.property α₀).resolve_left hcne |> fun h ↦ h.trans hcg
      refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
      rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
      · have hmem : q.2 ∈ F_eq := Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, by
          simp only [hqeq, ↓reduceIte, Finset.mem_singleton]⟩
        rw [hqeq, hcα₀]
        exact hkV q.2 hmem
      · exact hcU_lt (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
          ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp only [hqlt, ↓reduceDIte, Finset.mem_singleton]⟩)
    · by_cases hlim : IsSuccLimit β
      · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hwU
        let μ : StageOrd := max (Order.succ α₀) (Order.succ (F₀.sup (fun q ↦ q.1.val)))
        have hμβ : μ < β :=
          max_lt hβgt (hlim.succ_lt (finset_sup_lt (bot_le.trans_lt hβgt)
            fun q _ ↦ q.1.property))
        let C_cyl : Set Ambient := {z : Ambient | ∀ q ∈ F₀, z q.1.val q.2 = w q.1.val q.2}
        have hCsat : SatBelow μ C_cyl := by
          intro y₁ y₂ hy
          simp only [C_cyl, mem_ofPred_eq]
          refine forall₂_congr fun q hq ↦ ?_
          have hqμ : q.1.val < μ :=
            (Order.lt_succ_of_le (Finset.le_sup (f := fun q : Iio β × ℕ ↦ q.1.val) hq)).trans_le
              (le_max_right _ _)
          rw [hy q.1.val hqμ]
        obtain ⟨c, hcC, hcCyl⟩ :=
          ih μ hμβ (le_max_left _ _) w (XStage_anti D hμβ.le hwX) hwα₀
            C_cyl (isClopen_cyl F₀ w).isOpen hCsat (fun _ _ ↦ rfl)
        exact ⟨c, hcC, hF₀ hcCyl⟩
      · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hβgt)
          ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
        have hex : ∃ γ, CovBy γ β := by
          by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
        obtain ⟨γ, hγβ⟩ := hex
        have hγge : Order.succ α₀ ≤ γ := hγβ.le_of_lt hβgt
        have hα₀ltγ : α₀ < γ := lt_of_lt_of_le (Order.lt_succ α₀) hγge
        have hγpos : ⊥ < γ := lt_trans hα₀pos hα₀ltγ
        obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hwU
        let F_lt : Finset (Iio γ × ℕ) :=
          F₀.attach.biUnion fun q ↦
            if h : q.val.1.val < γ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
        let F_eq : Finset ℕ :=
          F₀.attach.biUnion fun q ↦ if q.val.1.val = γ then {q.val.2} else ∅
        let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
        let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w γ n}
        have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
        have hU_lt_sat : SatBelow γ U_lt := satBelow_cyl F_lt w
        have hV_eq_o : IsOpen V_eq := by
          have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w γ n} := by
            ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
          rw [hEq]
          exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
        by_cases hwp : Agree γ w (splitPt D γ)
        · have hpα₀ : Agree α₀ (splitPt D γ) (splitPt D α₀) :=
            agree_trans (agree_mono hα₀ltγ.le (agree_symm hwp)) hwα₀
          have hpU_lt : splitPt D γ ∈ U_lt := (hU_lt_sat (agree_symm hwp)).2 (fun _ _ ↦ rfl)
          obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
            ⟨w γ, fun _ _ ↦ rfl⟩
          obtain ⟨u, ⟨huU_lt, huX⟩, huα₀, hune, hug⟩ :=
            splitMap_spec2 D hγpos hα₀ltγ hpα₀ k hU_lt_o hU_lt_sat hpU_lt
          obtain ⟨V_u, hV_uo, hV_usat, huV_u, hV_uconst⟩ := splitMap_locConst D γ hune
          let W' : Set Ambient := U_lt ∩ V_u ∩ {z : Ambient | ¬ Agree γ z (splitPt D γ)}
          have hW'o : IsOpen W' :=
            (hU_lt_o.inter hV_uo).inter (isClosed_agree γ _).isOpen_compl
          have hW'sat : SatBelow γ W' :=
            satBelow_inter (satBelow_inter hU_lt_sat hV_usat) (satBelow_not_agree γ _)
          obtain ⟨c, hcC, hcW'⟩ := ih γ hγβ.lt hγge u huX huα₀ W' hW'o hW'sat
            ⟨⟨huU_lt, huV_u⟩, hune⟩
          have hcγ : c.val γ = denseCantor k := by
            have h1 : c.val γ = splitMap D γ c.val := (c.property γ).resolve_left hcW'.2
            rw [h1, hV_uconst c.val hcW'.1.2, hug]
          refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
          rcases eq_or_lt_of_le (hγβ.le_of_lt q.1.property) with hqeq | hqlt
          · have hmem : q.2 ∈ F_eq := Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, by
              simp only [hqeq, ↓reduceIte, Finset.mem_singleton]⟩
            rw [hqeq, hcγ]
            exact hkV q.2 hmem
          · exact hcW'.1.1 (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
              ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
        · obtain ⟨V_w, hV_wo, hV_wsat, hwV_w, hV_wconst⟩ := splitMap_locConst D γ hwp
          let W' : Set Ambient := U_lt ∩ V_w ∩ {z : Ambient | ¬ Agree γ z (splitPt D γ)}
          have hW'o : IsOpen W' :=
            (hU_lt_o.inter hV_wo).inter (isClosed_agree γ _).isOpen_compl
          have hW'sat : SatBelow γ W' :=
            satBelow_inter (satBelow_inter hU_lt_sat hV_wsat) (satBelow_not_agree γ _)
          obtain ⟨c, hcC, hcW'⟩ := ih γ hγβ.lt hγge w (XStage_anti D hγβ.lt.le hwX) hwα₀
            W' hW'o hW'sat ⟨⟨fun _ _ ↦ rfl, hwV_w⟩, hwp⟩
          have hwγ : w γ = splitMap D γ w := (hwX γ hγβ.lt).resolve_left hwp
          have hcγ : c.val γ = w γ := by
            have h1 : c.val γ = splitMap D γ c.val := (c.property γ).resolve_left hcW'.2
            rw [h1, hV_wconst c.val hcW'.1.2, hwγ]
          refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
          rcases eq_or_lt_of_le (hγβ.le_of_lt q.1.property) with hqeq | hqlt
          · rw [hqeq, hcγ]
          · exact hcW'.1.1 (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
              ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
  intro x hxy
  rw [mem_closure_iff]
  intro O hOo hxO
  rw [isOpen_induced_iff] at hOo
  rcases hOo with ⟨U, hUo, rfl⟩
  change x.val ∈ U at hxO
  obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_subset hUo hxO
  let β : StageOrd := max (Order.succ α₀) (Order.succ (F₀.sup Prod.fst))
  let C_cyl : Set Ambient := {z : Ambient | ∀ q ∈ F₀, z q.1 q.2 = x.val q.1 q.2}
  have hCo : IsOpen C_cyl := by
    have hEq : C_cyl = ⋂ q ∈ F₀, (fun z : Ambient ↦ z q.1 q.2) ⁻¹' {x.val q.1 q.2} := by
      ext z; simp only [Prod.forall, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff,
          C_cyl]
    rw [hEq]
    exact isOpen_biInter_finset fun q _ ↦
      (isOpen_discrete _).preimage ((continuous_apply q.2).comp (continuous_apply q.1))
  have hCsat : SatBelow β C_cyl := by
    intro y₁ y₂ hy
    simp only [C_cyl, mem_ofPred_eq]
    refine forall₂_congr fun q hq ↦ ?_
    have hqβ : q.1 < β :=
      (Order.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hq)).trans_le (le_max_right _ _)
    rw [hy q.1 hqβ]
  have hxα₀ : Agree α₀ x.val (splitPt D α₀) :=
    hsing x.val (XSet_subset_XStage D α₀ x.property) (agree_trans hxy (agree_symm hα₀_mem.2))
  obtain ⟨c, hcC, hcCyl⟩ :=
    hstageCl β (le_max_left _ _) x.val (XSet_subset_XStage D β x.property) hxα₀
      C_cyl hCo hCsat (fun _ _ ↦ rfl)
  exact ⟨c, hF₀ hcCyl, hcC⟩

/-! ### Every live fibre has cardinality at least `2 ^ ℵ₁` -/

/-- Tree recursion state along `s : StageOrd → Bool` inside a fibre over `y ∈ XStage D lam`. -/
private structure BranchState (D : FedorchukData) (lam : StageOrd) (y : Ambient) where
  /-- Current stage ordinal `≥ lam`. -/
  ord : StageOrd
  /-- Current partial point in `XStage D ord`. -/
  pt : Ambient

/-- Least upper bound of a countable family in `StageOrd`. -/
private def omegaSup {ι : Type} [Countable ι] (f : ι → StageOrd) : StageOrd :=
  have hex : ({γ : StageOrd | ∀ i : ι, f i ≤ γ}).Nonempty := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range f)
    exact ⟨b, fun i ↦ (hb (mem_range_self i)).le⟩
  wellFounded_lt.min {γ : StageOrd | ∀ i : ι, f i ≤ γ} hex

private theorem le_omegaSup {ι : Type} [Countable ι] (f : ι → StageOrd) (i : ι) :
    f i ≤ omegaSup f := by
  have hex : ({γ : StageOrd | ∀ j : ι, f j ≤ γ}).Nonempty := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range f)
    exact ⟨b, fun j ↦ (hb (mem_range_self j)).le⟩
  exact wellFounded_lt.min_mem {γ : StageOrd | ∀ j : ι, f j ≤ γ} hex i

private theorem omegaSup_le {ι : Type} [Countable ι] {f : ι → StageOrd} {b : StageOrd}
    (h : ∀ i, f i ≤ b) : omegaSup f ≤ b :=
  le_of_not_gt fun hlt ↦ wellFounded_lt.not_lt_min {γ : StageOrd | ∀ i : ι, f i ≤ γ} h hlt

/-- One successor step in the binary-tree branch recursion inside a fibre. -/
private def branchStep (D : FedorchukData) {lam : StageOrd} {y : Ambient}
    (st : BranchState D lam y) (b : Bool) : BranchState D lam y := by
  classical
  exact if h : st.pt ∈ XStage D st.ord ∧ Live D st.ord st.pt then
    let hex : ({α : StageOrd | st.ord ≤ α ∧ Agree st.ord (splitPt D α) st.pt}).Nonempty :=
      exists_split_above D h.1 h.2
    let α := wellFounded_lt.min {α | st.ord ≤ α ∧ Agree st.ord (splitPt D α) st.pt} hex
    ⟨Order.succ α, Function.update (splitPt D α) α (fun _ ↦ b)⟩
  else st

/-- Transfinite branch recursion along `s : StageOrd → Bool` inside the `lam`-fibre over `y`. -/
private def branchRec (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : StageOrd → BranchState D lam y := by
  classical
  exact wellFounded_lt.fix fun ξ prev ↦
    if hbot : ξ = ⊥ then ⟨lam, y⟩
    else if hlim : IsSuccLimit ξ then
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (prev τ.val τ.property).ord)
      let K : Set Ambient := ⋂ τ : Iio ξ,
        (XStage D (prev τ.val τ.property).ord ∩
          {x : Ambient | Agree (prev τ.val τ.property).ord x (prev τ.val τ.property).pt})
      ⟨μ, if hK : K.Nonempty then hK.some else y⟩
    else
      have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      let τ := Classical.choose hex
      branchStep D (prev τ (Classical.choose_spec hex).lt) (s τ)

private theorem branchRec_bot (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : branchRec D lam y s ⊥ = ⟨lam, y⟩ := by
  unfold branchRec
  rw [wellFounded_lt.fix_eq]
  simp only [↓reduceDIte]

private theorem branchRec_limit (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) {ξ : StageOrd} (hlim : IsSuccLimit ξ) :
    let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
    let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
    let K : Set Ambient := ⋂ τ : Iio ξ,
      (XStage D (branchRec D lam y s τ.val).ord ∩
        {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt})
    branchRec D lam y s ξ = ⟨μ, @dite _ K.Nonempty (Classical.propDecidable _)
      (fun hK ↦ hK.some) (fun _ ↦ y)⟩ := by
  dsimp only
  conv_lhs => unfold branchRec
  rw [wellFounded_lt.fix_eq]
  have hnbot : ξ ≠ ⊥ := ne_of_gt hlim.bot_lt
  rw [dite_eq_right_of_eq_false (eq_false hnbot), dite_eq_left_of_eq_true (eq_true hlim)]
  rfl

private theorem branchRec_covBy (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) {τ ξ : StageOrd} (hτξ : CovBy τ ξ) :
    branchRec D lam y s ξ = branchStep D (branchRec D lam y s τ) (s τ) := by
  conv_lhs => unfold branchRec
  rw [wellFounded_lt.fix_eq]
  have hnbot : ξ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hτξ.lt)
  have hnlim : ¬ IsSuccLimit ξ := fun hlim ↦ hlim.isSuccPrelimit τ hτξ
  rw [dite_eq_right_of_eq_false (eq_false hnbot), dite_eq_right_of_eq_false (eq_false hnlim)]
  dsimp only
  have huniq : ∀ h : ∃ τ', CovBy τ' ξ, Classical.choose h = τ := fun h ↦ by
    have hc := Classical.choose_spec h
    exact le_antisymm (hτξ.le_of_lt hc.lt) (hc.le_of_lt hτξ.lt)
  congr 1
  · exact congrArg (branchRec D lam y s) (huniq _)
  · exact congrArg s (huniq _)

private theorem branchRec_inv (D : FedorchukData) {lam : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D lam) (ha : Live D lam y) (s : StageOrd → Bool) (ξ : StageOrd) :
    lam ≤ (branchRec D lam y s ξ).ord ∧
    ((branchRec D lam y s ξ).pt ∈ XStage D (branchRec D lam y s ξ).ord ∧
      Live D (branchRec D lam y s ξ).ord (branchRec D lam y s ξ).pt) ∧
    (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
      Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt (branchRec D lam y s τ).pt) := by
  refine wellFounded_lt.induction
    (C := fun ξ ↦ lam ≤ (branchRec D lam y s ξ).ord ∧
      ((branchRec D lam y s ξ).pt ∈ XStage D (branchRec D lam y s ξ).ord ∧
      Live D (branchRec D lam y s ξ).ord (branchRec D lam y s ξ).pt) ∧
      (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
        Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt
          (branchRec D lam y s τ).pt)) ξ fun ξ ih ↦ ?_
  by_cases hbot : ξ = ⊥
  · subst hbot
    rw [branchRec_bot]
    exact ⟨le_rfl, ⟨hy, ha⟩, fun τ hτ ↦ (not_lt_bot hτ).elim⟩
  · by_cases hlim : IsSuccLimit ξ
    · rw [branchRec_limit D lam y s hlim]
      dsimp only
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let Fk : Iio ξ → Set Ambient := fun τ ↦
        XStage D (branchRec D lam y s τ.val).ord ∩
          {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt}
      have hdir : Directed (· ⊇ ·) Fk := fun τ₁ τ₂ ↦ by
        rcases le_total τ₁.val τ₂.val with hle | hle
        · refine ⟨τ₂, ?_, Subset.rfl⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₂.val τ₂.property).2.2 τ₁.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨XStage_anti D hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
        · refine ⟨τ₁, Subset.rfl, ?_⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq.symm; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₁.val τ₁.property).2.2 τ₂.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨XStage_anti D hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      have hKne : ∀ τ : Iio ξ, (Fk τ).Nonempty := fun τ ↦
        ⟨(branchRec D lam y s τ.val).pt, (ih τ.val τ.property).2.1.1, agree_refl _ _⟩
      have hKclosed : ∀ τ : Iio ξ, IsClosed (Fk τ) := fun τ ↦
        (isClosed_XStage D _).inter (isClosed_agree _ _)
      have : Nonempty (Iio ξ) := ⟨⟨⊥, hlim.bot_lt⟩⟩
      have hInterNe : (⋂ τ : Iio ξ, Fk τ).Nonempty :=
        IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed Fk hdir hKne
          (fun τ ↦ (hKclosed τ).isCompact) hKclosed
      rw [dite_eq_left_of_eq_true (eq_true hInterNe)]
      have hmem := mem_iInter.1 hInterNe.some_mem
      refine ⟨(ih ⊥ hlim.bot_lt).1.trans
          (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord) ⟨⊥, hlim.bot_lt⟩),
        ?_, fun τ hτ ↦ ?_⟩
      · have hexτ : ∀ β < omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord),
            ∃ τ : Iio ξ, β < (branchRec D lam y s τ.val).ord := by
          intro β hβμ
          by_contra hall
          push Not at hall
          exact not_le_of_gt hβμ (omegaSup_le fun τ ↦ hall τ)
        constructor
        · intro β hβμ
          obtain ⟨τ, hτβ⟩ := hexτ β hβμ
          exact (hmem τ).1 β hτβ
        · intro hd β hb hag
          obtain ⟨τ, hτβ⟩ := hexτ β hb
          have he := (hmem τ).2
          rw [he β hτβ]
          exact (ih τ.val τ.property).2.1.2 hd β hτβ
            (agree_trans (agree_symm (agree_mono hτβ.le he)) hag)
      · have hsucc : Order.succ τ < ξ := hlim.succ_lt hτ
        have hlt := ((ih (Order.succ τ) hsucc).2.2 τ (Order.lt_succ τ)).1
        exact ⟨lt_of_lt_of_le hlt
          (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord) ⟨Order.succ τ, hsucc⟩),
          (hmem ⟨τ, hτ⟩).2⟩
    · have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      obtain ⟨τ, hτξ⟩ := hex
      rw [branchRec_covBy D lam y s hτξ]
      obtain ⟨hτlam, hτX, hτcoh⟩ := ih τ hτξ.lt
      dsimp only [branchStep]
      rw [dite_eq_left_of_eq_true (eq_true hτX)]
      have hexS : ({α : StageOrd | (branchRec D lam y s τ).ord ≤ α ∧
          Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt}).Nonempty :=
        exists_split_above D hτX.1 hτX.2
      let α := wellFounded_lt.min {α | (branchRec D lam y s τ).ord ≤ α ∧
        Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt} hexS
      have hα_mem : (branchRec D lam y s τ).ord ≤ α ∧
          Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt :=
        wellFounded_lt.min_mem _ hexS
      have hupdAg : Agree α (Function.update (splitPt D α) α (fun _ ↦ s τ)) (splitPt D α) :=
        fun θ hθ ↦ Function.update_of_ne (ne_of_lt hθ) _ _
      have hupdX : Function.update (splitPt D α) α (fun _ ↦ s τ) ∈ XStage D (Order.succ α) := by
        intro θ hθ
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hθ) with rfl | hθα
        · exact Or.inl hupdAg
        · exact (satBelow_XStage D α hupdAg).2 (splitPt_mem D α) θ hθα
      have hl : Live D (Order.succ α) (Function.update (splitPt D α) α (fun _ ↦ s τ)) := by
        intro hd β hb hag
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hb) with rfl | hlt
        · rw [Function.update_self]
          exact const_ne_terminal _
        rw [hupdAg β hlt]
        exact split_live D α hd β hlt (agree_trans (agree_symm (agree_mono hlt.le hupdAg)) hag)
      refine ⟨hτlam.trans (hα_mem.1.trans (Order.lt_succ α).le), ⟨hupdX, hl⟩, fun θ hθ ↦ ?_⟩
      rcases eq_or_lt_of_le (hτξ.le_of_lt hθ) with rfl | hθτ
      · exact ⟨lt_of_le_of_lt hα_mem.1 (Order.lt_succ α),
          agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2⟩
      · obtain ⟨hord, hcoh⟩ := hτcoh θ hθτ
        exact ⟨hord.trans (lt_of_le_of_lt hα_mem.1 (Order.lt_succ α)),
          agree_trans (agree_mono hord.le (agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2))
            hcoh⟩

private theorem branchRec_loc (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s₁ s₂ : StageOrd → Bool) (ξ : StageOrd) (hs : ∀ τ < ξ, s₁ τ = s₂ τ) :
    branchRec D lam y s₁ ξ = branchRec D lam y s₂ ξ := by
  revert hs
  refine wellFounded_lt.induction
    (C := fun ξ ↦ (∀ τ < ξ, s₁ τ = s₂ τ) → branchRec D lam y s₁ ξ = branchRec D lam y s₂ ξ) ξ
    fun ξ ih hs ↦ ?_
  by_cases hbot : ξ = ⊥
  · subst hbot; rw [branchRec_bot, branchRec_bot]
  · by_cases hlim : IsSuccLimit ξ
    · rw [branchRec_limit D lam y s₁ hlim, branchRec_limit D lam y s₂ hlim]
      have heqPrev : (fun τ : Iio ξ ↦ branchRec D lam y s₁ τ.val) =
          (fun τ : Iio ξ ↦ branchRec D lam y s₂ τ.val) :=
        funext fun τ ↦ ih τ.val τ.property fun θ hθ ↦ hs θ (hθ.trans τ.property)
      have hordEq : (fun τ : Iio ξ ↦ (branchRec D lam y s₁ τ.val).ord) =
          (fun τ : Iio ξ ↦ (branchRec D lam y s₂ τ.val).ord) :=
        funext fun τ ↦ congrArg (·.ord) (congrFun heqPrev τ)
      have hKeq : (⋂ τ : Iio ξ, XStage D (branchRec D lam y s₁ τ.val).ord ∩
            {x : Ambient | Agree (branchRec D lam y s₁ τ.val).ord x
              (branchRec D lam y s₁ τ.val).pt}) =
          (⋂ τ : Iio ξ, XStage D (branchRec D lam y s₂ τ.val).ord ∩
            {x : Ambient | Agree (branchRec D lam y s₂ τ.val).ord x
              (branchRec D lam y s₂ τ.val).pt}) := by
        congr 1; funext τ; rw [congrFun heqPrev τ]
      congr 1
      · exact congrArg omegaSup hordEq
      · exact congrArg
          (fun K : Set Ambient ↦ @dite _ K.Nonempty (Classical.propDecidable _)
            (fun hK ↦ hK.some) (fun _ ↦ y)) hKeq
    · have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      obtain ⟨τ, hτξ⟩ := hex
      rw [branchRec_covBy D lam y s₁ hτξ, branchRec_covBy D lam y s₂ hτξ,
        ih τ hτξ.lt (fun θ hθ ↦ hs θ (hθ.trans hτξ.lt)), hs τ hτξ.lt]

/-- Every live fibre over a point of `XStage D lam` has cardinality at least
`2 ^ ℵ₁`. -/
private theorem two_pow_aleph_one_le_mk_fiber (D : FedorchukData) {lam : StageOrd}
    {y : Ambient} (hy : y ∈ XStage D lam) (ha : Live D lam y) :
    (2 : Cardinal.{0}) ^ ℵ₁ ≤ #{x : XSet D | Agree lam x.val y} := by
  classical
  have hexLim : ∀ s : StageOrd → Bool, ∃ x : XSet D,
      ∀ ξ : StageOrd, Agree (branchRec D lam y s ξ).ord x.val (branchRec D lam y s ξ).pt := by
    intro s
    let K : StageOrd → Set Ambient := fun ξ ↦
      XSet D ∩ {x : Ambient | Agree (branchRec D lam y s ξ).ord x (branchRec D lam y s ξ).pt}
    have hKclosed : ∀ ξ, IsClosed (K ξ) := fun ξ ↦ (isClosed_XSet D).inter (isClosed_agree _ _)
    have hKne : ∀ ξ, (K ξ).Nonempty := fun ξ ↦ by
      obtain ⟨x, hxX, hxA⟩ :=
        XSet_surj D (branchRec D lam y s ξ).ord (branchRec_inv D hy ha s ξ).2.1.1
      exact ⟨x, hxX, hxA⟩
    have hdir : Directed (· ⊇ ·) K := fun ξ₁ ξ₂ ↦ by
      rcases le_total ξ₁ ξ₂ with hle | hle
      · refine ⟨ξ₂, ?_, Subset.rfl⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy ha s ξ₂).2.2 ξ₁ hlt
          exact fun x ⟨hxX, hxA⟩ ↦ ⟨hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      · refine ⟨ξ₁, Subset.rfl, ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy ha s ξ₁).2.2 ξ₂ hlt
          exact fun x ⟨hxX, hxA⟩ ↦ ⟨hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
    obtain ⟨x, hx⟩ :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKne
        (fun ξ ↦ (hKclosed ξ).isCompact) hKclosed
    exact ⟨⟨x, (mem_iInter.1 hx ⊥).1⟩, fun ξ ↦ (mem_iInter.1 hx ξ).2⟩
  choose Φ hΦ using hexLim
  have hΦmem : ∀ s : StageOrd → Bool, Φ s ∈ {x : XSet D | Agree lam x.val y} := fun s ↦ by
    have h0 := hΦ s ⊥
    rw [branchRec_bot] at h0
    exact h0
  have hΦinj : Injective (fun s : StageOrd → Bool ↦ (⟨Φ s, hΦmem s⟩ :
      {x : XSet D | Agree lam x.val y})) := by
    intro s₁ s₂ hEq
    by_contra hne
    have hexDiff : ({ξ : StageOrd | s₁ ξ ≠ s₂ ξ}).Nonempty := by
      by_contra h
      exact hne (funext fun ξ ↦ by_contra fun hn ↦ h ⟨ξ, hn⟩)
    let ξ₀ := wellFounded_lt.min {ξ : StageOrd | s₁ ξ ≠ s₂ ξ} hexDiff
    have hξ₀ne : s₁ ξ₀ ≠ s₂ ξ₀ := wellFounded_lt.min_mem _ hexDiff
    have hagree : ∀ τ < ξ₀, s₁ τ = s₂ τ := fun τ hτ ↦
      by_contra fun h ↦ wellFounded_lt.not_lt_min _ h hτ
    have hstEq : branchRec D lam y s₁ ξ₀ = branchRec D lam y s₂ ξ₀ :=
      branchRec_loc D lam y s₁ s₂ ξ₀ hagree
    have hX := (branchRec_inv D hy ha s₁ ξ₀).2.1
    have hexS : ({α : StageOrd | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧
        Agree (branchRec D lam y s₁ ξ₀).ord (splitPt D α)
          (branchRec D lam y s₁ ξ₀).pt}).Nonempty :=
      exists_split_above D hX.1 hX.2
    let α := wellFounded_lt.min {α | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧
      Agree (branchRec D lam y s₁ ξ₀).ord (splitPt D α) (branchRec D lam y s₁ ξ₀).pt} hexS
    have hval1 : (Φ s₁).val α 0 = s₁ ξ₀ := by
      have hag := hΦ s₁ (Order.succ ξ₀)
      rw [branchRec_covBy D lam y s₁ (Order.covBy_succ ξ₀)] at hag
      dsimp only [branchStep] at hag
      rw [dite_eq_left_of_eq_true (eq_true hX)] at hag
      have h1' := congrFun (hag α (Order.lt_succ α)) 0
      simpa only [α, Function.update_self] using h1'
    have hval2 : (Φ s₂).val α 0 = s₂ ξ₀ := by
      have hag := hΦ s₂ (Order.succ ξ₀)
      rw [branchRec_covBy D lam y s₂ (Order.covBy_succ ξ₀), ← hstEq] at hag
      dsimp only [branchStep] at hag
      rw [dite_eq_left_of_eq_true (eq_true hX)] at hag
      have h2' := congrFun (hag α (Order.lt_succ α)) 0
      simpa only [α, Function.update_self] using h2'
    have hΦeq : (Φ s₁).val = (Φ s₂).val := congrArg (fun t ↦ t.val.val) hEq
    exact hξ₀ne (hval1.symm.trans ((congrFun (congrFun hΦeq α) 0).trans hval2))
  calc (2 : Cardinal.{0}) ^ ℵ₁
      = #(StageOrd → Bool) := by
        rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
          cardinal_stageOrd]
    _ ≤ #{x : XSet D | Agree lam x.val y} := Cardinal.mk_le_of_injective hΦinj

/-! ### Hereditary separability, complete normality, and no convergent sequences -/

/-- `XSet D` is hereditarily separable. -/
private theorem hereditarilySeparableSpace_XSet (D : FedorchukData) :
    HereditarilySeparableSpace (XSet D) := ⟨fun A ↦ by
  classical
  by_contra hnotSep
  have hnextA : ∀ (ξ : StageOrd) (prev : ∀ η < ξ, A),
      ∃ a : A, a.val ∉ closure {y : XSet D | ∃ η, ∃ (_ : η < ξ), y = (prev η ‹_›).val} := by
    intro ξ prev
    by_contra hall
    push Not at hall
    let C : Set A := range fun η : Iio ξ ↦ prev η.val η.property
    have : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
    have hCc : C.Countable := countable_range _
    have hCd : Dense C := by
      rw [dense_iff_inter_open]
      intro U hUo ⟨a, haU⟩
      rw [isOpen_induced_iff] at hUo
      rcases hUo with ⟨V, hVo, rfl⟩
      obtain ⟨y, hyV, η, hη, rfl⟩ := mem_closure_iff.1 (hall a) V hVo haU
      exact ⟨prev η hη, hyV, ⟨⟨η, hη⟩, rfl⟩⟩
    exact hnotSep ⟨⟨C, hCc, hCd⟩⟩
  let xA : StageOrd → A := wellFounded_lt.fix fun ξ prev ↦ Classical.choose (hnextA ξ prev)
  have hxA_left : ∀ ξ : StageOrd,
      (xA ξ).val ∉ closure {y : XSet D | ∃ η < ξ, y = (xA η).val} := fun ξ ↦ by
    have h1 := Classical.choose_spec (hnextA ξ (fun η _ ↦ xA η))
    have h2 : xA ξ = Classical.choose (hnextA ξ (fun η _ ↦ xA η)) :=
      wellFounded_lt.fix_eq _ ξ
    rw [← h2] at h1
    simpa only [exists_prop] using h1
  have hxA_inj : Injective (fun ξ ↦ (xA ξ).val.val) := by
    intro η₁ η₂ hEq
    rcases lt_trichotomy η₁ η₂ with hlt | rfl | hgt
    · exfalso
      apply hxA_left η₂
      apply subset_closure
      exact ⟨η₁, hlt, Subtype.ext hEq.symm⟩
    · rfl
    · exfalso
      apply hxA_left η₁
      apply subset_closure
      exact ⟨η₂, hgt, Subtype.ext hEq⟩
  have hf1 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ U : Set (Iio β → Cantor), U ∈ countableBasis (Iio β → Cantor) →
        (∃ η : StageOrd, proj β (xA η).val.val ∈ U) →
        ∃ η < γ, proj β (xA η).val.val ∈ U := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    let B := countableBasis (Iio β → Cantor)
    let pick : B → StageOrd := fun U ↦
      if h : ∃ η : StageOrd, proj β (xA η).val.val ∈ U.val then Classical.choose h else ⊥
    have : Countable B := (countable_countableBasis (Iio β → Cantor)).to_subtype
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun U hUB hex ↦ ?_⟩
    refine ⟨pick ⟨U, hUB⟩, hγ (mem_range_self (⟨U, hUB⟩ : B)), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact Classical.choose_spec hex
  have hf2 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ η₁ < β, ∀ η₂ < β, η₁ ≠ η₂ →
        ∃ ξ < γ, (xA η₁).val.val ξ ≠ (xA η₂).val.val ξ := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    have hdiff : ∀ p : Iio β × Iio β, p.1.val ≠ p.2.val →
        ∃ ξ : StageOrd, (xA p.1.val).val.val ξ ≠ (xA p.2.val).val.val ξ := fun p h ↦
      by_contra fun hall ↦ by
        push Not at hall
        exact h (hxA_inj (funext hall))
    let pick : Iio β × Iio β → StageOrd := fun p ↦
      if h : p.1.val ≠ p.2.val then Classical.choose (hdiff p h) else ⊥
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun η₁ hη₁ η₂ hη₂ hne ↦ ?_⟩
    refine ⟨pick (⟨η₁, hη₁⟩, ⟨η₂, hη₂⟩), hγ (mem_range_self _), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hne)]
    exact Classical.choose_spec (hdiff (⟨η₁, hη₁⟩, ⟨η₂, hη₂⟩) hne)
  have hf3 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ δ < β, ∀ η < β,
        (∃ ζ : StageOrd, ζ ≠ η ∧ Agree δ (xA ζ).val.val (xA η).val.val) →
        ∃ ζ < γ, ζ ≠ η ∧ Agree δ (xA ζ).val.val (xA η).val.val := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    let pick : Iio β × Iio β → StageOrd := fun p ↦
      if h : ∃ ζ : StageOrd, ζ ≠ p.2.val ∧
          Agree p.1.val (xA ζ).val.val (xA p.2.val).val.val then
        Classical.choose h
      else ⊥
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun δ hδ η hη hex ↦ ?_⟩
    refine ⟨pick (⟨δ, hδ⟩, ⟨η, hη⟩), hγ (mem_range_self _), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact Classical.choose_spec hex
  choose f1 hf1 using hf1
  choose f2 hf2 using hf2
  choose f3 hf3 using hf3
  let K : Set StageOrd := {lam | ∀ β < lam, max (f1 β) (max (f2 β) (f3 β)) < lam}
  have hK : IsClub K :=
    IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (max (f1 β) (max (f2 β) (f3 β)))
  obtain ⟨lam, hlamK, hlamlim, hdec0, _⟩ :=
    exists_stage_decode_pair D (fun η ↦ (xA η).val.val) (fun η ↦ (xA η).val.val) hK
  let C : Set (XSet D) := {z : XSet D | ∃ η < lam, z = (xA η).val}
  have hdecC : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdec0] at hzD
    obtain ⟨η, hη, hagree⟩ := hzD
    exact ⟨(xA η).val, ⟨η, hη, rfl⟩, hagree⟩
  have hyAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) (xA lam).val.val := by
    intro U hUo hUsat hyU
    obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hyU
    let δ : StageOrd := Order.succ (F₀.sup (fun q ↦ q.1.val))
    have hδlam : δ < lam :=
      hlamlim.succ_lt (finset_sup_lt hlamlim.bot_lt fun q _ ↦ q.1.property)
    let V : Set (Iio δ → Cantor) :=
      {v | ∀ q : F₀, v ⟨q.val.1.val, Order.lt_succ_of_le
        (Finset.le_sup (f := fun p : Iio lam × ℕ ↦ p.1.val) q.property)⟩ q.val.2 =
          (xA lam).val.val q.val.1.val q.val.2}
    have hVo : IsOpen V := by
      have hEq : V = ⋂ q : F₀,
          (fun v : Iio δ → Cantor ↦ v ⟨q.val.1.val, Order.lt_succ_of_le
            (Finset.le_sup (f := fun p : Iio lam × ℕ ↦ p.1.val) q.property)⟩ q.val.2) ⁻¹'
            {(xA lam).val.val q.val.1.val q.val.2} := by
        ext v; simp only [Subtype.forall, Prod.forall, mem_Iio, mem_ofPred_eq, mem_iInter,
            mem_preimage, mem_singleton_iff, V]
      rw [hEq]
      exact isOpen_iInter_of_finite fun q ↦
        (isOpen_discrete _).preimage ((continuous_apply q.val.2).comp (continuous_apply _))
    have : Countable (Iio δ) := (countable_Iio_stageOrd δ).to_subtype
    obtain ⟨B₀, hB₀, hmemB₀, hB₀sub⟩ :=
      (isBasis_countableBasis (Iio δ → Cantor)).exists_subset_of_mem_open
        (show proj δ (xA lam).val.val ∈ V from fun _ ↦ rfl) hVo
    obtain ⟨η₀, hη₀f1, hη₀B₀⟩ := hf1 δ B₀ hB₀ ⟨lam, hmemB₀⟩
    have hη₀lam : η₀ < lam := hη₀f1.trans ((le_max_left _ _).trans_lt (hlamK δ hδlam))
    have hη₀U : (xA η₀).val.val ∈ U := by
      apply hF₀
      intro q hq
      exact hB₀sub hη₀B₀ ⟨q, hq⟩
    have hη₀in : (xA η₀).val.val ∈ decodeSet D false lam ∩ XStage D lam := by
      refine ⟨?_, XSet_subset_XStage D lam (xA η₀).val.property⟩
      rw [hdec0]
      exact ⟨η₀, hη₀lam, agree_refl _ _⟩
    by_cases hne : ¬ Agree lam (xA η₀).val.val (xA lam).val.val
    · exact ⟨(xA η₀).val.val, ⟨hη₀U, hη₀in⟩, hne⟩
    · push Not at hne
      let β := Order.succ (max δ η₀)
      have hβlam : β < lam := hlamlim.succ_lt (max_lt hδlam hη₀lam)
      have hδβ : δ < β := Order.lt_succ_of_le (le_max_left _ _)
      have hη₀β : η₀ < β := Order.lt_succ_of_le (le_max_right _ _)
      obtain ⟨η₁, hη₁f3, hη₁ne, hη₁ag⟩ := hf3 β δ hδβ η₀ hη₀β
        ⟨lam, ne_of_gt hη₀lam, agree_mono hδlam.le (agree_symm hne)⟩
      have hη₁lam : η₁ < lam :=
        hη₁f3.trans (((le_max_right (f2 β) (f3 β)).trans
          (le_max_right (f1 β) _)).trans_lt (hlamK β hβlam))
      let β' := Order.succ (max η₀ η₁)
      have hβ'lam : β' < lam := hlamlim.succ_lt (max_lt hη₀lam hη₁lam)
      obtain ⟨ξ, hξf2, hξne⟩ := hf2 β' η₀ (Order.lt_succ_of_le (le_max_left _ _))
        η₁ (Order.lt_succ_of_le (le_max_right _ _)) hη₁ne.symm
      have hξlam : ξ < lam :=
        hξf2.trans (((le_max_left (f2 β') (f3 β')).trans
          (le_max_right (f1 β') _)).trans_lt (hlamK β' hβ'lam))
      have hη₁U : (xA η₁).val.val ∈ U := by
        apply hF₀
        intro q hq
        have hqδ : q.1.val < δ :=
          Order.lt_succ_of_le (Finset.le_sup (f := fun p : Iio lam × ℕ ↦ p.1.val) hq)
        rw [hη₁ag q.1.val hqδ]
        exact hB₀sub hη₀B₀ ⟨q, hq⟩
      have hη₁in : (xA η₁).val.val ∈ decodeSet D false lam ∩ XStage D lam := by
        refine ⟨?_, XSet_subset_XStage D lam (xA η₁).val.property⟩
        rw [hdec0]
        exact ⟨η₁, hη₁lam, agree_refl _ _⟩
      refine ⟨(xA η₁).val.val, ⟨hη₁U, hη₁in⟩, fun h ↦ hξne ?_⟩
      exact (hne ξ hξlam).trans (h ξ hξlam).symm
  have hcl := fiber_subset_closure_of_decode D hdecC
    (XSet_subset_XStage D lam (xA lam).val.property) hyAcc
  exact hxA_left lam (hcl (agree_refl lam (xA lam).val.val))⟩

/-- Helper for `completelyNormalSpace_XSet`: if `A` and `B` are separated with dense countable
subsets `C ⊆ A` and `E ⊆ B` captured at stage `lam` with disjoint `lam`-projections, then
`closure (π '' A)` is disjoint from `π '' B`. -/
private theorem disjoint_closure_proj_of_separated (D : FedorchukData)
    {A B C E : Set (XSet D)} {bC bE : Bool} {lam : StageOrd}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    (hCA : C ⊆ A) (hEB : E ⊆ B) (hAcl : A ⊆ closure C) (hBcl : B ⊆ closure E)
    (hdecC : decodeSet D bC lam = {y : Ambient | ∃ c ∈ Subtype.val '' C, Agree lam y c})
    (hdecE : decodeSet D bE lam = {y : Ambient | ∃ e ∈ Subtype.val '' E, Agree lam y e})
    (hCEdisj_lam : ∀ c ∈ C, ∀ e ∈ E, ¬ Agree lam c.val e.val) :
    Disjoint (closure ((fun x : XSet D ↦ proj lam x.val) '' A))
      ((fun x : XSet D ↦ proj lam x.val) '' B) := by
  let π : XSet D → (Iio lam → Cantor) := fun x ↦ proj lam x.val
  have hπcont : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
  have hdecC' : ∀ z ∈ decodeSet D bC lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hdecE' : ∀ z ∈ decodeSet D bE lam ∩ XStage D lam, ∃ e ∈ E, Agree lam z e.val := by
    intro z ⟨hzD, _⟩
    rw [hdecE] at hzD
    rcases hzD with ⟨_, ⟨e, heE, rfl⟩, hag⟩
    exact ⟨e, heE, hag⟩
  have hnotAcc_mem : ∀ {S : Set (XSet D)} {bS : Bool}
      (_ : decodeSet D bS lam = {y : Ambient | ∃ s ∈ Subtype.val '' S, Agree lam y s})
      {x : XSet D}, π x ∈ closure (π '' S) →
      ¬ IsAccBelow lam (decodeSet D bS lam ∩ XStage D lam) x.val →
      ∃ s ∈ S, Agree lam s.val x.val := by
    intro S bS hdecS x hxCl hnotAcc
    unfold IsAccBelow at hnotAcc
    push Not at hnotAcc
    obtain ⟨U, hUo, hUsat, hxU, hno⟩ := hnotAcc
    obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hxU
    let V : Set (Iio lam → Cantor) := {v | ∀ p ∈ F₀, v p.1 p.2 = x.val p.1.val p.2}
    have hVo : IsOpen V := by
      have hEq : V = ⋂ p ∈ F₀,
          (fun v : Iio lam → Cantor ↦ v p.1 p.2) ⁻¹' {x.val p.1.val p.2} := by
        ext v; simp only [Prod.forall, Subtype.forall, mem_Iio, mem_ofPred_eq, mem_iInter,
            mem_preimage, mem_singleton_iff, V]
      rw [hEq]
      exact isOpen_biInter_finset fun p _ ↦
        (isOpen_discrete _).preimage ((continuous_apply p.2).comp (continuous_apply p.1))
    obtain ⟨_, hvV, ⟨s, hsS, rfl⟩⟩ := mem_closure_iff.1 hxCl V hVo (fun _ _ ↦ rfl)
    have hsU : s.val ∈ U := hF₀ hvV
    have hsIn : s.val ∈ decodeSet D bS lam ∩ XStage D lam := by
      refine ⟨?_, XSet_subset_XStage D lam s.property⟩
      rw [hdecS]
      exact ⟨s.val, ⟨s, hsS, rfl⟩, agree_refl _ _⟩
    exact ⟨s, hsS, hno s.val ⟨hsU, hsIn⟩⟩
  rw [disjoint_left]
  rintro q hqCl ⟨b, hbB, rfl⟩
  have hqClC : π b ∈ closure (π '' C) :=
    closure_minimal ((image_mono hAcl).trans (image_closure_subset_closure_image hπcont))
      isClosed_closure hqCl
  by_cases haccC : IsAccBelow lam (decodeSet D bC lam ∩ XStage D lam) b.val
  · have hbClC : b ∈ closure C :=
      fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam b.property) haccC
        (agree_refl lam b.val)
    exact disjoint_left.1 hAB (closure_mono hCA hbClC) hbB
  · obtain ⟨c, hcC, hcb⟩ := hnotAcc_mem hdecC hqClC haccC
    have hqClE : π c ∈ closure (π '' E) := by
      have hEq : π c = π b := agree_iff_proj_eq.1 hcb
      rw [hEq]
      exact image_closure_subset_closure_image hπcont (mem_image_of_mem π (hBcl hbB))
    by_cases haccE : IsAccBelow lam (decodeSet D bE lam ∩ XStage D lam) c.val
    · have hcClE : c ∈ closure E :=
        fiber_subset_closure_of_decode D hdecE' (XSet_subset_XStage D lam c.property) haccE
          (agree_refl lam c.val)
      exact disjoint_left.1 hBA (hCA hcC) (closure_mono hEB hcClE)
    · obtain ⟨e, heE, hec⟩ := hnotAcc_mem hdecE hqClE haccE
      exact hCEdisj_lam c hcC e heE (agree_symm hec)

/-- `XSet D` is completely normal (`T₅*`). -/
private theorem completelyNormalSpace_XSet (D : FedorchukData) :
    CompletelyNormalSpace (XSet D) where
  completely_normal {A B} hAB hBA := by
    rw [← separatedNhds_iff_disjoint]
    by_cases hA : A = ∅
    · subst hA
      exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
    by_cases hB : B = ∅
    · subst hB
      exact ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
    have hAne : A.Nonempty := Set.ne_empty_iff_nonempty.1 hA
    have hBne : B.Nonempty := Set.ne_empty_iff_nonempty.1 hB
    have hHS := hereditarilySeparableSpace_XSet D
    have : SeparableSpace A := hHS.out A
    have : SeparableSpace B := hHS.out B
    obtain ⟨Csub, hCsub_c, hCsub_d⟩ := exists_countable_dense A
    obtain ⟨Dsub, hDsub_c, hDsub_d⟩ := exists_countable_dense B
    let C : Set (XSet D) := Subtype.val '' Csub
    let E : Set (XSet D) := Subtype.val '' Dsub
    have hCA : C ⊆ A := Subtype.coe_image_subset A Csub
    have hEB : E ⊆ B := Subtype.coe_image_subset B Dsub
    have hCc : C.Countable := hCsub_c.image _
    have hEc : E.Countable := hDsub_c.image _
    have hAcl : A ⊆ closure C := fun a ha ↦ by
      have : (⟨a, ha⟩ : A) ∈ closure Csub := by rw [hCsub_d.closure_eq]; trivial
      exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ this)
    have hBcl : B ⊆ closure E := fun b hb ↦ by
      have : (⟨b, hb⟩ : B) ∈ closure Dsub := by rw [hDsub_d.closure_eq]; trivial
      exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ this)
    have hCne : C.Nonempty := by
      by_contra h
      have hCe : C = ∅ := not_nonempty_iff_eq_empty.1 h
      obtain ⟨a, ha⟩ := hAne
      have := hAcl ha
      rw [hCe, closure_empty] at this
      exact this
    have hEne : E.Nonempty := by
      by_contra h
      have hEe : E = ∅ := not_nonempty_iff_eq_empty.1 h
      obtain ⟨b, hb⟩ := hBne
      have := hBcl hb
      rw [hEe, closure_empty] at this
      exact this
    have hCEdisj : Disjoint C E := (hAB.mono_left subset_closure).mono hCA hEB
    have hsepCoord : ∀ p : C × E, ∃ ξ : StageOrd, p.1.val.val ξ ≠ p.2.val.val ξ := fun p ↦ by
      by_contra hall
      push Not at hall
      have heq : p.1.val = p.2.val := Subtype.ext (funext hall)
      exact disjoint_left.1 hCEdisj p.1.property (heq ▸ p.2.property)
    choose sepCoord hsepCoord using hsepCoord
    have : Countable C := hCc.to_subtype
    have : Countable E := hEc.to_subtype
    obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepCoord)
    obtain ⟨lam, hlamgt, hdecC, hdecE⟩ := exists_stage_decode_countable_pair D
      (hCc.image Subtype.val) (hCne.image Subtype.val)
      (hEc.image Subtype.val) (hEne.image Subtype.val) μ
    have hCEdisj_lam : ∀ c ∈ C, ∀ e ∈ E, ¬ Agree lam c.val e.val := by
      intro c hc e he hag
      let ξ := sepCoord (⟨c, hc⟩, ⟨e, he⟩)
      have hξlam : ξ < lam := (hμ (mem_range_self _)).trans hlamgt
      exact hsepCoord (⟨c, hc⟩, ⟨e, he⟩) (hag ξ hξlam)
    let π : XSet D → (Iio lam → Cantor) := fun x ↦ proj lam x.val
    have hπcont : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
    have hsep1 : Disjoint (closure (π '' A)) (π '' B) :=
      disjoint_closure_proj_of_separated D hAB hBA hCA hEB hAcl hBcl hdecC hdecE hCEdisj_lam
    have hsep2 : Disjoint (π '' A) (closure (π '' B)) :=
      (disjoint_closure_proj_of_separated D hBA.symm hAB.symm hEB hCA hBcl hAcl hdecE hdecC
        fun e he c hc hag ↦ hCEdisj_lam c hc e he (agree_symm hag)).symm
    have : Countable (Iio lam) := (countable_Iio_stageOrd lam).to_subtype
    let _ : MetrizableSpace (Iio lam → Cantor) :=
      TopologicalSpace.metrizableSpace_of_t3_secondCountable (Iio lam → Cantor)
    have hsep := separatedNhds_iff_disjoint.2
      (CompletelyNormalSpace.completely_normal hsep1 hsep2)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ := hsep
    exact ⟨π ⁻¹' U₀, π ⁻¹' V₀, hU₀.preimage hπcont, hV₀.preimage hπcont,
      fun a ha ↦ hAU₀ (mem_image_of_mem π ha),
      fun b hb ↦ hBV₀ (mem_image_of_mem π hb),
      hUV₀.preimage π⟩

/-- `XSet D` has no nontrivial convergent sequence: the closure of any countably infinite subset
contains a full fibre of cardinality at least `2 ^ ℵ₁`. -/
private theorem not_hasNontrivialConvergentSequence_XSet (D : FedorchukData)
    (hd : D.freeze = false) :
    ¬ HasNontrivialConvergentSequence (XSet D) := by
  rintro ⟨f, x, hfinj, htend⟩
  let C : Set (XSet D) := range f \ {x}
  have hCc : C.Countable := (countable_range f).mono sdiff_subset
  have hCinf : C.Infinite := (infinite_range_of_injective hfinj).sdiff (finite_singleton x)
  have hCne : C.Nonempty := hCinf.nonempty
  have hsepX : ∀ c : C, ∃ ξ : StageOrd, c.val.val ξ ≠ x.val ξ := fun c ↦ by
    by_contra hall
    push Not at hall
    exact c.property.2 (Subtype.ext (funext hall))
  choose sepX hsepX using hsepX
  have : Countable C := hCc.to_subtype
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepX)
  obtain ⟨lam, hlamgt, hdecC, _⟩ := exists_stage_decode_countable_pair D
    (hCc.image Subtype.val) (hCne.image Subtype.val)
    (hCc.image Subtype.val) (hCne.image Subtype.val) μ
  have hdecC' : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hxneC : ∀ c ∈ C, ¬ Agree lam c.val x.val := fun c hc hag ↦
    hsepX ⟨c, hc⟩ (hag (sepX ⟨c, hc⟩) ((hμ (mem_range_self _)).trans hlamgt))
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) x.val := by
    intro U hUo _ hxU
    have hUsub : Subtype.val ⁻¹' U ∈ 𝓝 x := (hUo.preimage continuous_subtypeVal).mem_nhds hxU
    obtain ⟨N, hN⟩ := eventually_atTop.1 (htend hUsub)
    have hexn : ∃ n ≥ N, f n ≠ x := by
      by_cases h1 : f N = x
      · exact ⟨N + 1, Nat.le_succ N, fun h2 ↦ Nat.succ_ne_self N (hfinj (h2.trans h1.symm))⟩
      · exact ⟨N, le_rfl, h1⟩
    obtain ⟨n, hnN, hnNe⟩ := hexn
    have hfnC : f n ∈ C := ⟨⟨n, rfl⟩, hnNe⟩
    refine ⟨(f n).val, ⟨hN n hnN, ?_, XSet_subset_XStage D lam (f n).property⟩, hxneC (f n) hfnC⟩
    rw [hdecC]
    exact ⟨(f n).val, ⟨f n, hfnC, rfl⟩, agree_refl _ _⟩
  have hfib_sub : {z : XSet D | Agree lam z.val x.val} ⊆ closure C :=
    fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam x.property) hxAcc
  have hcl_sub : closure C ⊆ insert x (range f) := by
    refine closure_minimal (sdiff_subset.trans (subset_insert x (range f))) ?_
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    have hzx : z ≠ x := fun h ↦ hz (Or.inl h)
    obtain ⟨U, V, hUo, hVo, hzU, hxV, hUV⟩ := t2_separation hzx
    obtain ⟨N, hN⟩ := eventually_atTop.1 (htend (hVo.mem_nhds hxV))
    let F : Set (XSet D) := f '' {n : ℕ | n < N}
    have hFc : IsClosed F := ((finite_lt_nat N).image f).isClosed
    have hzF : z ∉ F := fun ⟨n, _, hfn⟩ ↦ hz (Or.inr ⟨n, hfn⟩)
    refine ⟨U \ F, ?_, hUo.sdiff hFc, hzU, hzF⟩
    intro w ⟨hwU, hwF⟩ hwIn
    rcases hwIn with rfl | ⟨n, rfl⟩
    · exact disjoint_left.1 hUV hwU hxV
    · rcases lt_or_ge n N with hlt | hge
      · exact hwF ⟨n, hlt, rfl⟩
      · exact disjoint_left.1 hUV hwU (hN n hge)
  have hfib_cnt : ({z : XSet D | Agree lam z.val x.val}).Countable :=
    ((countable_range f).insert x).mono (hfib_sub.trans hcl_sub)
  have hle : (2 : Cardinal.{0}) ^ ℵ₁ ≤ ℵ₀ :=
    (two_pow_aleph_one_le_mk_fiber D (XSet_subset_XStage D lam x.property)
      (by simp only [Live, hd, Bool.false_eq_true, ne_eq, IsEmpty.forall_iff])).trans
      (Cardinal.mk_le_aleph0_iff.2 hfib_cnt.to_subtype)
  have hlt : (ℵ₀ : Cardinal.{0}) < 2 ^ ℵ₁ :=
    Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor ℵ₁)
  exact hlt.not_ge hle

/-! ### Fedorchuk's 1975 space (`Type 0`) and all 28 Compact Hausdorff properties -/

/-- Each fibre has an extension which no later splitting can touch. -/
private theorem terminal_extension (D : FedorchukData) (hd : D.freeze = true)
    (lam : StageOrd) (x : XSet D) :
    ∃ y : XSet D, Agree lam y.val x.val ∧
      ∃ μ : StageOrd, ¬ ∃ α ≥ μ, Agree μ (splitPt D α) y.val := by
  by_cases h : ∃ α ≥ lam, Agree lam (splitPt D α) x.val
  · obtain ⟨α, hα, ha⟩ := h
    let z := Function.update (splitPt D α) α terminal
    have hz : Agree α z (splitPt D α) := fun β hb ↦ Function.update_of_ne hb.ne _ _
    have hzX : z ∈ XStage D (Order.succ α) := by
      intro β hb
      rcases eq_or_lt_of_le (Order.le_of_lt_succ hb) with rfl | hlt
      · exact Or.inl hz
      exact (satBelow_XStage D α hz).2 (splitPt_mem D α) β hlt
    obtain ⟨y, hy, hag⟩ := XSet_surj D _ hzX
    refine ⟨⟨y, hy⟩, agree_trans (agree_mono hα
      (agree_trans (agree_mono (Order.lt_succ α).le hag) hz)) ha, Order.succ α, ?_⟩
    rintro ⟨β, hβ, hb⟩
    have he := agree_trans hb hag
    apply split_live D β hd α ((Order.lt_succ α).trans_le hβ)
      (agree_trans (agree_mono (Order.lt_succ α).le he) hz)
    exact (he α (Order.lt_succ α)).trans (Function.update_self _ _ _)
  exact ⟨x, agree_refl _ _, lam, h⟩

private theorem seqCompact_XSet (D : FedorchukData) (hd : D.freeze = true) :
    SeqCompactSpace (XSet D) := by
  classical
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact
  apply isSeqCompact_univ_iff.mp
  intro f _
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, f n ∈ univ from Frequently.of_forall fun _ ↦ trivial)
  by_cases hf : ∃ᶠ n in atTop, f n = x
  · obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hf
    exact ⟨x, trivial, φ, hφ, tendsto_const_nhds.congr (fun n ↦ (he n).symm)⟩
  have hne := not_frequently.mp hf
  let C : Set (XSet D) := range f \ {x}
  have hCc : C.Countable := (countable_range f).mono sdiff_subset
  obtain ⟨n, hn⟩ := hne.exists
  have hCne : C.Nonempty := ⟨f n, mem_range_self _, hn⟩
  have hsepX : ∀ c : C, ∃ ξ : StageOrd, c.val.val ξ ≠ x.val ξ := fun c ↦ by
    by_contra hall
    push Not at hall
    exact c.property.2 (Subtype.ext (funext hall))
  choose sepX hsepX using hsepX
  have : Countable C := hCc.to_subtype
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepX)
  obtain ⟨lam, hlamgt, hdecC, _⟩ := exists_stage_decode_countable_pair D
    (hCc.image Subtype.val) (hCne.image Subtype.val)
    (hCc.image Subtype.val) (hCne.image Subtype.val) μ
  have hdecC' : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hxneC : ∀ c ∈ C, ¬ Agree lam c.val x.val := fun c hc hag ↦
    hsepX ⟨c, hc⟩ (hag (sepX ⟨c, hc⟩) ((hμ (mem_range_self _)).trans hlamgt))
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) x.val := by
    intro U hUo _ hxU
    have hUsub : Subtype.val ⁻¹' U ∈ 𝓝 x := (hUo.preimage continuous_subtypeVal).mem_nhds hxU
    obtain ⟨m, hm, hmx⟩ := ((mapClusterPt_iff_frequently.mp hx _ hUsub).and_eventually hne).exists
    refine ⟨(f m).val, ⟨hm, ?_, XSet_subset_XStage D lam (f m).property⟩,
      hxneC (f m) ⟨mem_range_self _, hmx⟩⟩
    rw [hdecC]
    exact ⟨(f m).val, ⟨f m, ⟨mem_range_self _, hmx⟩, rfl⟩, agree_refl _ _⟩
  obtain ⟨y, hag, ν, hns⟩ := terminal_extension D hd lam x
  have hy : y ∈ closure C :=
    fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam x.property) hxAcc hag
  have hycl : MapClusterPt y atTop f := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hU
    apply frequently_atTop.mpr
    intro N
    have hf : y ∉ C ∩ (f '' Iio N) := fun h ↦ hxneC y h.1 hag
    have ho := ((finite_Iio N).image f).inter_of_right C
    obtain ⟨z, ⟨hz, hz'⟩, hc⟩ := mem_closure_iff_nhds.mp hy _
      (inter_mem hU (ho.isClosed.isOpen_compl.mem_nhds hf))
    obtain ⟨m, rfl⟩ := hc.1
    exact ⟨m, le_of_not_gt fun h ↦ hz' ⟨hc, m, h, rfl⟩, hz⟩
  let π : XSet D → (Iio ν → Cantor) := fun z ↦ proj ν z.val
  have hp : Continuous π := (continuous_proj ν).comp continuous_subtypeVal
  let : Countable (Iio ν) := (countable_Iio_stageOrd ν).to_subtype
  obtain ⟨φ, hφ, ht⟩ := (hycl.continuousAt_comp hp.continuousAt).tendsto_subseq
  refine ⟨y, trivial, φ, hφ, ?_⟩
  apply tendsto_nhds.mpr
  intro U hU hyU
  have ho := (hp.isClosedMap _ hU.isClosed_compl).isOpen_compl
  have hm : π y ∈ (π '' Uᶜ)ᶜ := by
    rintro ⟨z, hz, he⟩
    exact hz ((eq_of_no_split D (agree_iff_proj_eq.mpr he) hns).symm ▸ hyU)
  filter_upwards [ht (ho.mem_nhds hm)] with m h
  exact by_contra fun hn ↦ h ⟨_, hn, rfl⟩

/-- Fixed `FedorchukData` extracted from `Diamond`. -/
private def chosenData (h : Diamond) : FedorchukData :=
  { Classical.choice (exists_fedorchukData h) with freeze := false }

/-- Fedorchuk's 1975 compactum (`Type 0`), defined under `OrdinalCombinatorics.Diamond` as a
closed subspace of `OrdinalCombinatorics.OmegaOne → (ℕ → Bool)`. -/
def Space (h : Diamond) : Type := XSet (chosenData h)

/-- The subspace topology on `Space h`, inherited from
`OrdinalCombinatorics.OmegaOne → (ℕ → Bool)`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (XSet (chosenData h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact (ambient, theorem form). -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  isCompact_iff_compactSpace.1 (isClosed_XSet (chosenData h)).isCompact

/-- `Space h` is compact (ambient). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) :=
  compactSpace

/-- `Space h` is Hausdorff (ambient, theorem form). -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (XSet (chosenData h)))

/-- `Space h` is Hausdorff (ambient). -/
instance instT2Space (h : Diamond) : T2Space (Space h) :=
  t2Space

/-- `Space h` is zero-dimensional (property 21, theorem form). -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_of_isInducing
    (X := XSet (chosenData h)) (Y := Ambient) IsEmbedding.subtypeVal.isInducing

/-- `Space h` is zero-dimensional (property 21). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is hereditarily separable (property 19, theorem form). -/
theorem hereditarilySeparableSpace {h : Diamond} : HereditarilySeparableSpace (Space h) :=
  hereditarilySeparableSpace_XSet (chosenData h)

/-- `Space h` is hereditarily separable (property 19). -/
instance instHereditarilySeparableSpace (h : Diamond) : HereditarilySeparableSpace (Space h) :=
  hereditarilySeparableSpace

/-- `Space h` is completely normal (property 18, theorem form). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace_XSet (chosenData h)

/-- `Space h` is completely normal (property 18). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has cardinality at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_cardinal (h : Diamond) :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ #(Space h) := by
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis h
  have h0 : (fun _ _ ↦ false : Ambient) ∈ XStage (chosenData h) ⊥ :=
    fun β hβ ↦ (not_lt_bot hβ).elim
  rw [hCH]
  exact (two_pow_aleph_one_le_mk_fiber (chosenData h) h0
    (fun _ _ hb ↦ (not_lt_bot hb).elim)).trans (Cardinal.mk_subtype_le _)

/-- `Space h` does not have cardinality at most `𝔠` (property 3: false). -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  (Cardinal.cantor 𝔠).not_ge ((two_pow_continuum_le_cardinal h).trans hle)

/-- `Space h` is uncountable (property 2: `countable` = false). -/
theorem not_countable (h : Diamond) : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite (property 1: `finite` = false). -/
theorem not_finite (h : Diamond) : ¬ Finite (Space h) := fun _ ↦
  not_countable h inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := by
  by_contra hne
  have : IsEmpty (Space h) := not_nonempty_iff.1 hne
  exact not_finite h inferInstance

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite h inferInstance

/-- `Space h` is separable (property 6). -/
theorem separableSpace (h : Diamond) : SeparableSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` satisfies the countable chain condition (property 7). -/
theorem ccc (h : Diamond) :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace h
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠` (property 4). -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := separableSpace h
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- `Space h` has countable tightness (property 11). -/
theorem countablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- `Space h` has no nontrivial convergent sequence (property 14: false). -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_XSet (chosenData h) rfl

/-- `Space h` is not sequentially compact (property 13: false). -/
theorem not_seqCompactSpace (h : Diamond) : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite h))

/-- `Space h` is not sequential (property 10: false). -/
theorem not_sequentialSpace (h : Diamond) : ¬ SequentialSpace (Space h) := by
  intro _
  have : SequentiallyDiscreteSpace (Space h) :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      not_hasNontrivialConvergentSequence
  have hdisc : DiscreteTopology (Space h) := by
    rw [discreteTopology_iff_forall_isClosed]
    intro S
    refine IsSeqClosed.isClosed fun u x hu htend ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
    exact hN N le_rfl ▸ hu N
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Space h ↦ ({x} : Set (Space h)))
    (fun _ ↦ isOpen_discrete _)
    (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩)
  have hfin : (Set.univ : Set (Space h)).Finite :=
    (s.finite_toSet.biUnion fun x _ ↦ finite_singleton x).subset hs
  exact not_finite h (Set.finite_univ_iff.1 hfin)

/-- `Space h` is not Fréchet–Urysohn (property 9: false). -/
theorem not_frechetUrysohnSpace (h : Diamond) : ¬ FrechetUrysohnSpace (Space h) := fun _ ↦
  not_sequentialSpace h inferInstance

/-- `Space h` is not first countable (property 8: false). -/
theorem not_firstCountableTopology (h : Diamond) : ¬ FirstCountableTopology (Space h) := fun _ ↦
  not_frechetUrysohnSpace h inferInstance

/-- `Space h` is not metrizable (property 5: false). -/
theorem not_metrizableSpace (h : Diamond) : ¬ MetrizableSpace (Space h) := fun _ ↦
  not_firstCountableTopology h inferInstance

/-- `Space h` is not radial (property 12: false). -/
theorem not_radialSpace (h : Diamond) : ¬ RadialSpace (Space h) := by
  intro _
  have := countablyTightSpace h
  exact not_frechetUrysohnSpace h CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- `Space h` does not contain a copy of `βℕ` (property 15: false). -/
theorem not_containsBetaNat (h : Diamond) : ¬ ContainsBetaNat (Space h) := by
  intro _
  have := countablyTightSpace h
  exact CompactHausdorff.containsBetaNat_not_countablyTight this

/-- `Space h` is not perfectly normal (property 16: false). -/
theorem not_perfectlyNormalSpace (h : Diamond) : ¬ PerfectlyNormalSpace (Space h) := fun _ ↦
  not_firstCountableTopology h
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `Space h` is not hereditarily paracompact (property 17: false). -/
theorem not_hereditarilyParacompactSpace (h : Diamond) :
    ¬ HereditarilyParacompactSpace (Space h) := fun _ ↦
  not_perfectlyNormalSpace h
    (CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal (ccc h))

/-- `Space h` is not scattered (property 20: false). -/
theorem not_scatteredSpace (h : Diamond) : ¬ ScatteredSpace (Space h) := fun _ ↦
  not_seqCompactSpace h CompactHausdorff.compact_t2_scattered_seqCompact

/-- `Space h` is not an F-space (property 23: false). -/
theorem not_fSpace (h : Diamond) : ¬ FSpace (Space h) := fun _ ↦
  not_containsBetaNat h (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (not_finite h))

/-- `Space h` is not extremally disconnected (property 22: false). -/
theorem not_extremallyDisconnected (h : Diamond) : ¬ ExtremallyDisconnected (Space h) := fun _ ↦
  not_fSpace h CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space h` is not linearly orderable (property 24: false). -/
theorem not_linearlyOrderable (h : Diamond) :
    ¬ ∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦
  not_radialSpace h (CompactHausdorff.linearlyOrderable_radial ho)

/-- `Space h` is not dyadic (property 25: false). -/
theorem not_dyadicSpace (h : Diamond) : ¬ DyadicSpace (Space h) := by
  intro _
  have := countablyTightSpace h
  exact not_metrizableSpace h CompactHausdorff.dyadic_countableTightness_metrizable

/-- `Space h` is not Corson compact (property 27: false). -/
theorem not_corsonCompactSpace (h : Diamond) : ¬ CorsonCompactSpace (Space h) := fun _ ↦
  not_frechetUrysohnSpace h CompactHausdorff.corsonCompact_frechetUrysohn

/-- `Space h` is not Eberlein compact (property 26: false). -/
theorem not_eberleinCompactSpace (h : Diamond) : ¬ EberleinCompactSpace (Space h) := fun _ ↦
  not_corsonCompactSpace h CompactHausdorff.eberleinCompact_corsonCompact

/-- `Space h` is not connected (property 28: false). -/
theorem not_preconnectedSpace {h : Diamond} : ¬ PreconnectedSpace (Space h) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Space h)
  have hdiff : ∃ (ξ : StageOrd) (n : ℕ), x.val ξ n ≠ y.val ξ n := by
    by_contra hall
    push Not at hall
    exact hxy (Subtype.ext (funext fun ξ ↦ funext fun n ↦ hall ξ n))
  obtain ⟨ξ, n, hne⟩ := hdiff
  let U : Set (Space h) := (fun z : Space h ↦ z.val ξ n) ⁻¹' {x.val ξ n}
  have hcont : Continuous (fun z : Space h ↦ z.val ξ n) :=
    (continuous_apply n : Continuous fun c : Cantor ↦ c n).comp
      ((continuous_apply ξ : Continuous fun z : Ambient ↦ z ξ).comp
        (continuous_subtypeVal : Continuous (Subtype.val : XSet (chosenData h) → Ambient)))
  have hUclop : IsClopen U := (isClopen_discrete _).preimage hcont
  rcases isClopen_iff.1 hUclop with hU | hU
  · have hxU : x ∈ U := rfl
    rw [hU] at hxU
    exact hxU
  · have hyU : y ∈ U := by rw [hU]; trivial
    exact hne hyU.symm

/-- Under diamond, reserving one terminal point in each new Cantor fibre gives
a large hereditarily separable sequentially compact space. -/
theorem exists_large_seqCompact (h : Diamond) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ZeroDimensionalSpace X ∧ HereditarilySeparableSpace X ∧ CompletelyNormalSpace X ∧
      SeqCompactSpace X ∧ ¬ #X ≤ 𝔠 := by
  let D : FedorchukData := { chosenData h with freeze := true }
  refine ⟨XSet D, inferInstance, isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact,
    inferInstance, zeroDimensionalSpace_of_isInducing (X := XSet D) (Y := Ambient)
      IsEmbedding.subtypeVal.isInducing, hereditarilySeparableSpace_XSet D,
    completelyNormalSpace_XSet D, seqCompact_XSet D rfl, ?_⟩
  have h0 : (fun _ _ ↦ false : Ambient) ∈ XStage D ⊥ :=
    fun β hβ ↦ (not_lt_bot hβ).elim
  have hbig : (2 : Cardinal.{0}) ^ ℵ₁ ≤ #(XSet D) :=
    (two_pow_aleph_one_le_mk_fiber D h0 (fun _ _ hb ↦ (not_lt_bot hb).elim)).trans
      (Cardinal.mk_subtype_le _)
  rw [Diamond.continuum_hypothesis h]
  exact fun he ↦ (Cardinal.cantor ℵ₁).not_ge (hbig.trans he)

end TopologyByExample.Fedorchuk
