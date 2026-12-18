/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
import Mathlib.Tactic.TypeStar

/-!
# Measure-carrying Fedorchuk compacta under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), we construct three compact
Hausdorff spaces resolving non-separable ccc countably tight Efimov profiles:

1. **`TopologyByExample.MeasureFedorchukZd.Space h : Type`**: a zero-dimensional, non-separable,
   ccc, countably tight compact Hausdorff space of weight at most `𝔠` and cardinality `2 ^ 𝔠`
   with no nontrivial convergent sequences (and hence no copy of `βℕ`). It is constructed inside
   `OrdinalCombinatorics.OmegaOne → (ℕ → Bool)` by interleaving Kunen's measure-splitting
   two-valued steps at positive even stages (killing separability while preserving a strictly
   positive clopen probability content `ν_α` and keeping each base Cantor fibre unsplit after its
   enumeration stage) with Fedorchuk's single-point Cantor-set splittings at odd stages (sealing
   countable subsets via `◇` to establish countable tightness and ensuring every fibre has size
   `2 ^ ℵ₁ = 2 ^ 𝔠` while extending `ν_α` by pushing forward along the locally constant splitting
   map off the null singleton fibre).
2. **`TopologyByExample.MeasureFedorchukZdProd.Space h : Type`**: the product
   `MeasureFedorchukZd.Space h × Fedorchuk.Space h`, retaining compactness, Hausdorffness,
   zero-dimensionality, weight at most `𝔠`, cardinality `> 𝔠`, ccc, non-separability, countable
   tightness, no nontrivial convergent sequences, and no copy of `βℕ`, while failing complete
   normality (`¬T₅*`) by Katětov's product obstruction.
3. **`TopologyByExample.MeasureFedorchukCone.Space h : Type`**: the pointed cone
   `PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)`,
   which is connected, compact, Hausdorff, ccc, non-separable, countably tight, of weight at most
   `𝔠` and cardinality `> 𝔠`, with no nontrivial convergent sequences, no copy of `βℕ`, and
   failing complete normality (`¬T₅*`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.MeasureFedorchukZd

open OrdinalCombinatorics

/-- Local alias for the first uncountable ordinal from `OrdinalCombinatorics`. -/
private abbrev StageOrd : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `StageOrd` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successor order on `StageOrd` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-- Parity on `StageOrd`: `false` (even) at `⊥` and limit ordinals, toggling at every successor. -/
private def stageParity : StageOrd → Bool :=
  open Classical in
  wellFounded_lt.fix fun α rec ↦
    if h : ∃ γ : StageOrd, CovBy γ α then
      !(rec h.choose h.choose_spec.lt)
    else
      false

private theorem stageParity_bot : stageParity ⊥ = false := by
  unfold stageParity
  rw [wellFounded_lt.fix_eq]
  have h : ¬ ∃ γ : StageOrd, CovBy γ ⊥ := fun ⟨γ, hγ⟩ ↦ not_lt_bot hγ.lt
  rw [dite_eq_right_of_eq_false (eq_false h)]

private theorem stageParity_succ (γ : StageOrd) :
    stageParity (Order.succ γ) = !(stageParity γ) := by
  classical
  conv_lhs => unfold stageParity
  rw [wellFounded_lt.fix_eq]
  have hex : ∃ δ : StageOrd, CovBy δ (Order.succ γ) := ⟨γ, Order.covBy_succ γ⟩
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  have huniq : hex.choose = γ := by
    have hc := hex.choose_spec
    exact le_antisymm (Order.le_of_lt_succ hc.lt) (hc.le_of_lt (Order.lt_succ γ))
  change (!(stageParity hex.choose)) = !(stageParity γ)
  rw [huniq]

private theorem bot_lt_of_stageParity_true {α : StageOrd} (h : stageParity α = true) :
    ⊥ < α := by
  refine lt_of_le_of_ne bot_le fun hEq ↦ ?_
  rw [← hEq, stageParity_bot] at h
  exact Bool.false_ne_true h

/-! ### Ambient space, projections, agreement, cylinders, and countable clopen bases -/

/-- The Cantor space `ℕ → Bool`. -/
private abbrev Cantor : Type := ℕ → Bool

/-- Constant Cantor sequence taking value `b` at every coordinate. -/
private def constCantor (b : Bool) : Cantor := fun _ ↦ b

private theorem constCantor_false_ne_true : constCantor false ≠ constCantor true :=
  fun h ↦ Bool.false_ne_true (congrFun h 0)

/-- The ambient Cantor cube `StageOrd → (ℕ → Bool)` (`Type 0`). -/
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

/-- A clopen subset of `Ambient` saturated below `α`. -/
private def IsClopenBelow (α : StageOrd) (S : Set Ambient) : Prop :=
  IsClopen S ∧ SatBelow α S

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

private theorem isClopenBelow_mono {β α : StageOrd} (hβα : β ≤ α) {S : Set Ambient}
    (hS : IsClopenBelow β S) : IsClopenBelow α S :=
  ⟨hS.1, satBelow_mono hβα hS.2⟩

private theorem satBelow_empty (α : StageOrd) : SatBelow α ∅ := fun _ _ _ ↦ Iff.rfl

private theorem satBelow_univ (α : StageOrd) : SatBelow α Set.univ := fun _ _ _ ↦ Iff.rfl

private theorem satBelow_compl {α : StageOrd} {S : Set Ambient} (hS : SatBelow α S) :
    SatBelow α Sᶜ :=
  fun _ _ hxy ↦ not_congr (hS hxy)

private theorem satBelow_union {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∪ T) :=
  fun _ _ hxy ↦ or_congr (hS hxy) (hT hxy)

private theorem satBelow_inter {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∩ T) :=
  fun _ _ hxy ↦ and_congr (hS hxy) (hT hxy)

private theorem satBelow_sdiff {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S \ T) :=
  satBelow_inter hS (satBelow_compl hT)

private theorem satBelow_iUnion {α : StageOrd} {ι : Sort*} {S : ι → Set Ambient}
    (hS : ∀ i, SatBelow α (S i)) : SatBelow α (⋃ i, S i) :=
  fun _ _ hxy ↦ by
    simp only [mem_iUnion]
    exact exists_congr fun i ↦ hS i hxy

private theorem satBelow_iInter {α : StageOrd} {ι : Sort*} {S : ι → Set Ambient}
    (hS : ∀ i, SatBelow α (S i)) : SatBelow α (⋂ i, S i) :=
  fun _ _ hxy ↦ by
    simp only [mem_iInter]
    exact forall_congr' fun i ↦ hS i hxy

private theorem satBelow_not_agree (α : StageOrd) (p : Ambient) :
    SatBelow α {y : Ambient | ¬ Agree α y p} :=
  fun _ _ hxy ↦ not_congr ⟨fun h ↦ agree_trans (agree_symm hxy) h, fun h ↦ agree_trans hxy h⟩

private theorem isClosed_agree (α : StageOrd) (p : Ambient) :
    IsClosed {x : Ambient | Agree α x p} := by
  have hEq : {x : Ambient | Agree α x p} = proj α ⁻¹' {proj α p} := by
    ext x
    simp only [agree_iff_proj_eq, mem_ofPred_eq, mem_preimage, mem_singleton_iff]
  rw [hEq]
  exact isClosed_singleton.preimage (continuous_proj α)

private theorem isClopenBelow_empty (α : StageOrd) : IsClopenBelow α ∅ :=
  ⟨isClopen_empty, satBelow_empty α⟩

private theorem isClopenBelow_univ (α : StageOrd) : IsClopenBelow α Set.univ :=
  ⟨isClopen_univ, satBelow_univ α⟩

private theorem isClopenBelow_compl {α : StageOrd} {S : Set Ambient} (hS : IsClopenBelow α S) :
    IsClopenBelow α Sᶜ :=
  ⟨hS.1.compl, satBelow_compl hS.2⟩

private theorem isClopenBelow_union {α : StageOrd} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S ∪ T) :=
  ⟨hS.1.union hT.1, satBelow_union hS.2 hT.2⟩

private theorem isClopenBelow_inter {α : StageOrd} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S ∩ T) :=
  ⟨hS.1.inter hT.1, satBelow_inter hS.2 hT.2⟩

private theorem isClopenBelow_sdiff {α : StageOrd} {S T : Set Ambient}
    (hS : IsClopenBelow α S) (hT : IsClopenBelow α T) : IsClopenBelow α (S \ T) :=
  isClopenBelow_inter hS (isClopenBelow_compl hT)

private theorem isClopenBelow_biUnion_finset {α : StageOrd} {ι : Type*} (F : Finset ι)
    {S : ι → Set Ambient} (hS : ∀ i ∈ F, IsClopenBelow α (S i)) :
    IsClopenBelow α (⋃ i ∈ F, S i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty,
      iUnion_empty] using isClopenBelow_empty α
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert]
    exact isClopenBelow_union (hS a (Finset.mem_insert_self a s))
      (ih fun i hi ↦ hS i (Finset.mem_insert_of_mem hi))

/-- The `c`-slice of a subset of `Ambient` at coordinate `α`. -/
private def sliceVal (α : StageOrd) (c : Cantor) (S : Set Ambient) : Set Ambient :=
  {x : Ambient | Function.update x α c ∈ S}

private theorem continuous_updateCoord (α : StageOrd) (c : Cantor) :
    Continuous (fun x : Ambient ↦ Function.update x α c) := by
  refine continuous_pi fun ξ ↦ ?_
  by_cases h : ξ = α
  · subst h
    simpa only [Function.update_self] using (continuous_const : Continuous fun _ : Ambient ↦ c)
  · simp_rw [Function.update_of_ne h]
    exact continuous_apply ξ

private theorem isClopen_sliceVal (α : StageOrd) (c : Cantor) {S : Set Ambient} (hS : IsClopen S) :
    IsClopen (sliceVal α c S) :=
  hS.preimage (continuous_updateCoord α c)

private theorem satBelow_sliceVal {α : StageOrd} (c : Cantor) {S : Set Ambient}
    (hS : SatBelow (Order.succ α) S) : SatBelow α (sliceVal α c S) := by
  intro x y hxy
  apply hS
  intro ξ hξ
  rcases eq_or_lt_of_le (Order.le_of_lt_succ hξ) with rfl | hlt
  · simp only [update_self]
  · simp only [Function.update_of_ne (ne_of_lt hlt), hxy ξ hlt]

private theorem isClopenBelow_sliceVal {α : StageOrd} (c : Cantor) {S : Set Ambient}
    (hS : IsClopenBelow (Order.succ α) S) : IsClopenBelow α (sliceVal α c S) :=
  ⟨isClopen_sliceVal α c hS.1, satBelow_sliceVal c hS.2⟩

private theorem sliceVal_eq_self {α : StageOrd} (c : Cantor) {S : Set Ambient} (hS : SatBelow α S) :
    sliceVal α c S = S := by
  ext x
  apply hS
  intro ξ hξ
  exact Function.update_of_ne (ne_of_lt hξ) c x

private theorem sliceVal_empty (α : StageOrd) (c : Cantor) : sliceVal α c ∅ = ∅ := rfl

private theorem sliceVal_univ (α : StageOrd) (c : Cantor) : sliceVal α c Set.univ = Set.univ := rfl

private theorem sliceVal_union (α : StageOrd) (c : Cantor) (S T : Set Ambient) :
    sliceVal α c (S ∪ T) = sliceVal α c S ∪ sliceVal α c T := rfl

private theorem sliceVal_disjoint (α : StageOrd) (c : Cantor) {S T : Set Ambient}
    (h : Disjoint S T) : Disjoint (sliceVal α c S) (sliceVal α c T) :=
  h.preimage _

/-- A countable dense sequence in `Cantor = ℕ → Bool`. -/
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

/-- A finite cylinder fixing finitely many `(ξ, n)` coordinates to specified booleans. -/
private def cylSpec (F : Finset (StageOrd × ℕ × Bool)) : Set Ambient :=
  {y : Ambient | ∀ p ∈ F, y p.1 p.2.1 = p.2.2}

private theorem isClopen_cylSpec (F : Finset (StageOrd × ℕ × Bool)) : IsClopen (cylSpec F) := by
  have hEq : cylSpec F = ⋂ p ∈ F, (fun y : Ambient ↦ y p.1 p.2.1) ⁻¹' {p.2.2} := by
    ext y; simp only [cylSpec, Prod.forall, Bool.forall_bool, mem_ofPred_eq, mem_iInter,
        mem_preimage, mem_singleton_iff]
  rw [hEq]
  exact F.finite_toSet.isClopen_biInter fun p _ ↦
    (isClopen_discrete _).preimage ((continuous_apply p.2.1).comp (continuous_apply p.1))

private theorem satBelow_cylSpec {α : StageOrd} (F : Finset (StageOrd × ℕ × Bool))
    (hF : ∀ p ∈ F, p.1 < α) : SatBelow α (cylSpec F) := by
  intro y₁ y₂ hy
  simp only [cylSpec, mem_ofPred_eq]
  exact forall₂_congr fun p hp ↦ by rw [hy p.1 (hF p hp)]

/-- Every open neighbourhood of `x` in `Ambient` contains a basic clopen cylinder. -/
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

/-- Every open neighbourhood of `x` saturated below `α` contains a clopen cylinder below `α`. -/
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

/-- At a limit stage `lam`, every `IsClopenBelow lam` set is already `IsClopenBelow β` for some
`β < lam`. -/
private theorem exists_lt_isClopenBelow_of_isSuccLimit {lam : StageOrd} (hlim : IsSuccLimit lam)
    {C : Set Ambient} (hC : IsClopenBelow lam C) :
    ∃ β < lam, IsClopenBelow β C := by
  classical
  have hcov : ∀ x : C, ∃ F : Finset (Iio lam × ℕ),
      {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x.val p.1.val p.2} ⊆ C :=
    fun x ↦ exists_clopen_cyl_below hC.1.isOpen hC.2 x.property
  choose F hF using hcov
  let U : C → Set Ambient := fun x ↦
    {y : Ambient | ∀ p ∈ F x, y p.1.val p.2 = x.val p.1.val p.2}
  have hUopen : ∀ x : C, IsOpen (U x) := fun x ↦ (isClopen_cyl (F x) x.val).isOpen
  have hCcov : C ⊆ ⋃ x : C, U x := fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
  obtain ⟨s, hs⟩ := hC.1.isClosed.isCompact.elim_finite_subcover U hUopen hCcov
  let allCoords : Finset (Iio lam × ℕ) := s.biUnion F
  have hlam_pos : ⊥ < lam := hlim.bot_lt
  let m : StageOrd := allCoords.sup fun p ↦ p.1.val
  have hm_lt : m < lam := finset_sup_lt hlam_pos fun p _ ↦ p.1.property
  let β : StageOrd := Order.succ m
  have hβ_lt : β < lam := hlim.succ_lt hm_lt
  refine ⟨β, hβ_lt, hC.1, fun x y hxy ↦ ?_⟩
  have hdir : ∀ {a b : Ambient}, Agree β a b → a ∈ C → b ∈ C := by
    intro a b hab haC
    obtain ⟨c, hcs, hac⟩ := mem_iUnion₂.1 (hs haC)
    refine hF c fun p hp ↦ ?_
    have hpm : p.1.val ≤ m :=
      Finset.le_sup (f := fun q : Iio lam × ℕ ↦ q.1.val) (Finset.mem_biUnion.2 ⟨c, hcs, hp⟩)
    rw [← hab p.1.val (Order.lt_succ_of_le hpm)]
    exact hac p hp
  exact ⟨hdir hxy, hdir (agree_symm hxy)⟩

/-- Surjective enumeration of all finite cylinder specifications strictly below `α`. -/
private def enumCylSpec (α : StageOrd) : ℕ → Finset (Iio α × ℕ × Bool) :=
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Finset (Iio α × ℕ × Bool)) := ⟨∅⟩
  Classical.choose (exists_surjective_nat (Finset (Iio α × ℕ × Bool)))

private theorem enumCylSpec_surjective (α : StageOrd) : Surjective (enumCylSpec α) := by
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Finset (Iio α × ℕ × Bool)) := ⟨∅⟩
  exact Classical.choose_spec (exists_surjective_nat (Finset (Iio α × ℕ × Bool)))

/-- A fixed countable clopen basis for all open subsets of `Ambient` saturated below `α`. -/
private def basisBelow (α : StageOrd) (n : ℕ) : Set Ambient :=
  open Classical in
  cylSpec ((enumCylSpec α n).image fun q ↦ (q.1.val, q.2.1, q.2.2))

private theorem isClopenBelow_basisBelow (α : StageOrd) (n : ℕ) :
    IsClopenBelow α (basisBelow α n) := by
  classical
  refine ⟨isClopen_cylSpec _, satBelow_cylSpec _ ?_⟩
  intro q hq
  rcases Finset.mem_image.1 hq with ⟨p, _, rfl⟩
  exact p.1.property

private theorem exists_basisBelow_subset {α : StageOrd} {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ n : ℕ, x ∈ basisBelow α n ∧ basisBelow α n ⊆ U := by
  classical
  obtain ⟨F, hF⟩ := exists_clopen_cyl_below hUo hUsat hxU
  let p : Finset (Iio α × ℕ × Bool) := F.image fun q ↦ (q.1, q.2, x q.1.val q.2)
  obtain ⟨n, hn⟩ := enumCylSpec_surjective α p
  have hEq : basisBelow α n = {y : Ambient | ∀ q ∈ F, y q.1.val q.2 = x q.1.val q.2} := by
    ext y
    simp only [basisBelow, cylSpec, hn, p, mem_ofPred_eq, Finset.mem_image]
    constructor
    · intro hy q hq
      exact hy (q.1.val, q.2, x q.1.val q.2) ⟨(q.1, q.2, x q.1.val q.2), ⟨q, hq, rfl⟩, rfl⟩
    · rintro hy _ ⟨⟨ξ, m, b⟩, ⟨q, hq, hEq1⟩, rfl⟩
      rcases Prod.mk.inj hEq1 with ⟨rfl, hEq2⟩
      rcases Prod.mk.inj hEq2 with ⟨rfl, rfl⟩
      exact hy q hq
  refine ⟨n, ?_, hEq.symm ▸ hF⟩
  rw [hEq]
  exact fun _ _ ↦ rfl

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

private theorem isClopenBelow_cylBase (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (m : ℕ) :
    IsClopenBelow α (cylBase α hα p m) :=
  ⟨isClopen_cylBase α hα p m, satBelow_cylBase α hα p m⟩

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

/-! ### Clopen probability contents and elementary Carathéodory outer measures -/

/-- A finitely additive probability content on the clopen algebra below `α`, supported on `Y`. -/
private structure IsContentBelow (α : StageOrd) (Y : Set Ambient) (ν : Set Ambient → ℝ) : Prop where
  nonneg : ∀ C, IsClopenBelow α C → 0 ≤ ν C
  empty : ν ∅ = 0
  univ : ν Set.univ = 1
  add_disjoint : ∀ C₁ C₂, IsClopenBelow α C₁ → IsClopenBelow α C₂ → Disjoint C₁ C₂ →
    ν (C₁ ∪ C₂) = ν C₁ + ν C₂
  support : ∀ C, IsClopenBelow α C → (0 < ν C ↔ (C ∩ Y).Nonempty)

private theorem IsContentBelow.mono {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C₁ C₂ : Set Ambient}
    (hC₁ : IsClopenBelow α C₁) (hC₂ : IsClopenBelow α C₂) (hsub : C₁ ⊆ C₂) :
    ν C₁ ≤ ν C₂ := by
  have hEq : C₁ ∪ (C₂ \ C₁) = C₂ := union_sdiff_cancel hsub
  rw [← hEq, hν.add_disjoint C₁ (C₂ \ C₁) hC₁ (isClopenBelow_sdiff hC₂ hC₁)
    disjoint_sdiff_self_right]
  linarith [hν.nonneg (C₂ \ C₁) (isClopenBelow_sdiff hC₂ hC₁)]

private theorem IsContentBelow.le_one {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C : Set Ambient} (hC : IsClopenBelow α C) : ν C ≤ 1 :=
  (hν.mono hC (isClopenBelow_univ α) (subset_univ C)).trans_eq hν.univ

private theorem IsContentBelow.union_le {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C₁ C₂ : Set Ambient}
    (hC₁ : IsClopenBelow α C₁) (hC₂ : IsClopenBelow α C₂) :
    ν (C₁ ∪ C₂) ≤ ν C₁ + ν C₂ := by
  have hEq : C₁ ∪ C₂ = C₁ ∪ (C₂ \ C₁) := by ext x; by_cases hx : x ∈ C₁ <;> simp [hx]
  rw [hEq, hν.add_disjoint C₁ (C₂ \ C₁) hC₁ (isClopenBelow_sdiff hC₂ hC₁)
    disjoint_sdiff_self_right]
  linarith [hν.mono (isClopenBelow_sdiff hC₂ hC₁) hC₂ sdiff_subset]

private theorem IsContentBelow.biUnion_finset_le {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {ι : Type*} (F : Finset ι)
    {C : ι → Set Ambient} (hC : ∀ i ∈ F, IsClopenBelow α (C i)) :
    ν (⋃ i ∈ F, C i) ≤ ∑ i ∈ F, ν (C i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, hν.empty,
      Finset.sum_empty, Std.le_refl]
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert has]
    have h1 := hν.union_le (hC a (Finset.mem_insert_self a s))
      (isClopenBelow_biUnion_finset s fun i hi ↦ hC i (Finset.mem_insert_of_mem hi))
    have h2 := ih fun i hi ↦ hC i (Finset.mem_insert_of_mem hi)
    linarith

private theorem IsContentBelow.biUnion_finset_eq {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {ι : Type*} (F : Finset ι)
    {C : ι → Set Ambient} (hC : ∀ i ∈ F, IsClopenBelow α (C i))
    (hdisj : (F : Set ι).PairwiseDisjoint C) :
    ν (⋃ i ∈ F, C i) = ∑ i ∈ F, ν (C i) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, hν.empty,
      Finset.sum_empty]
  | insert a s has ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert has]
    have hdisj_a : Disjoint (C a) (⋃ i ∈ s, C i) := by
      rw [disjoint_iUnion₂_right]
      intro i his
      exact hdisj (Finset.mem_coe.2 (Finset.mem_insert_self a s))
        (Finset.mem_coe.2 (Finset.mem_insert_of_mem his)) (fun h ↦ has (h ▸ his))
    rw [hν.add_disjoint (C a) (⋃ i ∈ s, C i) (hC a (Finset.mem_insert_self a s))
      (isClopenBelow_biUnion_finset s fun i hi ↦ hC i (Finset.mem_insert_of_mem hi)) hdisj_a,
      ih (fun i hi ↦ hC i (Finset.mem_insert_of_mem hi))
        (hdisj.subset (by intro i hi; exact Finset.mem_coe.2 (Finset.mem_insert_of_mem hi)))]

/-- Elementary Carathéodory outer measure generated by a clopen content `ν` below `α`. -/
private def outerMeasure (α : StageOrd) (ν : Set Ambient → ℝ) (S : Set Ambient) : ℝ :=
  sInf {r : ℝ | ∃ C : ℕ → Set Ambient,
    (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
    r = ∑' n, ν (C n)}

private theorem outerMeasure_bddBelow {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) :
    BddBelow {r : ℝ | ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      r = ∑' n, ν (C n)} := by
  refine ⟨0, ?_⟩
  rintro r ⟨C, hC, _, _, rfl⟩
  exact tsum_nonneg fun n ↦ hν.nonneg (C n) (hC n)

private theorem outerMeasure_nonempty {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) :
    {r : ℝ | ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      r = ∑' n, ν (C n)}.Nonempty := by
  let C : ℕ → Set Ambient := fun n ↦ if n = 0 then Set.univ else ∅
  have hC : ∀ n, IsClopenBelow α (C n) := fun n ↦ by
    dsimp only [C]; split_ifs
    · exact isClopenBelow_univ α
    · exact isClopenBelow_empty α
  have hcov : S ⊆ ⋃ n, C n := fun x _ ↦ mem_iUnion.2 ⟨0, by simp only [↓reduceIte, mem_univ, C]⟩
  have hsum : Summable (fun n ↦ ν (C n)) := by
    refine summable_of_ne_finset_zero (s := {0}) fun n hn ↦ ?_
    simp only [Finset.mem_singleton] at hn
    simp only [hn, ↓reduceIte, hν.empty, C]
  exact ⟨∑' n, ν (C n), C, hC, hcov, hsum, rfl⟩

private theorem outerMeasure_nonneg {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) : 0 ≤ outerMeasure α ν S :=
  le_csInf (outerMeasure_nonempty hν S) fun _ ⟨C, hC, _, _, hr⟩ ↦
    hr ▸ tsum_nonneg fun n ↦ hν.nonneg (C n) (hC n)

private theorem outerMeasure_le_tsum {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {S : Set Ambient} {C : ℕ → Set Ambient}
    (hC : ∀ n, IsClopenBelow α (C n)) (hcov : S ⊆ ⋃ n, C n) (hsum : Summable (fun n ↦ ν (C n))) :
    outerMeasure α ν S ≤ ∑' n, ν (C n) :=
  csInf_le (outerMeasure_bddBelow hν S) ⟨C, hC, hcov, hsum, rfl⟩

private theorem outerMeasure_mono {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {S T : Set Ambient} (hST : S ⊆ T) :
    outerMeasure α ν S ≤ outerMeasure α ν T :=
  le_csInf (outerMeasure_nonempty hν T) fun _ ⟨_, hC, hcov, hsum, hr⟩ ↦
    hr ▸ outerMeasure_le_tsum hν hC (hST.trans hcov) hsum

private theorem outerMeasure_clopen {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {C : Set Ambient} (hC : IsClopenBelow α C) :
    outerMeasure α ν C = ν C := by
  apply le_antisymm
  · let D : ℕ → Set Ambient := fun n ↦ if n = 0 then C else ∅
    have hD : ∀ n, IsClopenBelow α (D n) := fun n ↦ by
      dsimp only [D]; split_ifs
      · exact hC
      · exact isClopenBelow_empty α
    have hcov : C ⊆ ⋃ n, D n := fun x hx ↦ mem_iUnion.2 ⟨0, by simpa only [↓reduceIte, D] using hx⟩
    have hsum : Summable (fun n ↦ ν (D n)) := by
      refine summable_of_ne_finset_zero (s := {0}) fun n hn ↦ ?_
      simp only [Finset.mem_singleton] at hn
      simp only [hn, ↓reduceIte, hν.empty, D]
    have hval : ∑' n, ν (D n) = ν C := by
      rw [tsum_eq_single 0]
      · simp only [↓reduceIte, D]
      · intro n hn; simp only [hn, ↓reduceIte, hν.empty, D]
    exact (outerMeasure_le_tsum hν hD hcov hsum).trans_eq hval
  · refine le_csInf (outerMeasure_nonempty hν C) ?_
    rintro _ ⟨D, hD, hcov, hsum, rfl⟩
    obtain ⟨F, hF⟩ := hC.1.isClosed.isCompact.elim_finite_subcover D (fun n ↦ (hD n).1.isOpen) hcov
    calc ν C ≤ ν (⋃ n ∈ F, D n) :=
          hν.mono hC (isClopenBelow_biUnion_finset F fun n _ ↦ hD n) hF
      _ ≤ ∑ n ∈ F, ν (D n) := hν.biUnion_finset_le F fun n _ ↦ hD n
      _ ≤ ∑' n, ν (D n) := hsum.sum_le_tsum F fun n _ ↦ hν.nonneg (D n) (hD n)

private theorem outerMeasure_empty {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) : outerMeasure α ν ∅ = 0 := by
  rw [outerMeasure_clopen hν (isClopenBelow_empty α), hν.empty]

private theorem exists_cover_lt {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : Set Ambient) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      ∑' n, ν (C n) < outerMeasure α ν S + ε := by
  obtain ⟨r, ⟨C, hC, hcov, hsum, rfl⟩, hlt⟩ :=
    exists_lt_of_csInf_lt (outerMeasure_nonempty hν S) (lt_add_of_pos_right _ hε)
  exact ⟨C, hC, hcov, hsum, hlt⟩

/-- Countable subadditivity of `outerMeasure`. -/
private theorem outerMeasure_iUnion_le {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S : ℕ → Set Ambient)
    (hS : Summable (fun k ↦ outerMeasure α ν (S k))) :
    outerMeasure α ν (⋃ k, S k) ≤ ∑' k, outerMeasure α ν (S k) := by
  classical
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  have hcov_k : ∀ k : ℕ, ∃ C : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (C n)) ∧ S k ⊆ ⋃ n, C n ∧ Summable (fun n ↦ ν (C n)) ∧
      ∑' n, ν (C n) < outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1) := fun k ↦
    exists_cover_lt hν (S k) (by positivity)
  choose C hC hCcov hCsum hClt using hcov_k
  let g : ℕ × ℕ → ℝ := fun p ↦ ν (C p.1 p.2)
  have hg_nonneg : ∀ p, 0 ≤ g p := fun p ↦ hν.nonneg _ (hC p.1 p.2)
  have hgeo_sum : Summable (fun k : ℕ ↦ ε * (1 / 2 : ℝ) ^ (k + 1)) :=
    (summable_geometric_two.comp_injective (fun _ _ h ↦ by omega)).mul_left ε
  have hgeo_val : ∑' k : ℕ, ε * (1 / 2 : ℝ) ^ (k + 1) = ε := by
    have h1 : (fun k : ℕ ↦ ε * (1 / 2 : ℝ) ^ (k + 1)) =
        fun k ↦ (ε * (1 / 2 : ℝ)) * (1 / 2 : ℝ) ^ k := by
      ext k; ring
    rw [h1, tsum_mul_left, tsum_geometric_two]
    ring
  have hg_fin : ∀ F : Finset (ℕ × ℕ), ∑ p ∈ F, g p ≤ (∑' k, outerMeasure α ν (S k)) + ε := by
    intro F
    let K : ℕ := F.sup Prod.fst + 1
    let N : ℕ := F.sup Prod.snd + 1
    have hFsub : F ⊆ Finset.range K ×ˢ Finset.range N := fun p hp ↦
      Finset.mem_product.2
        ⟨Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp)),
         Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hp))⟩
    calc ∑ p ∈ F, g p
        ≤ ∑ p ∈ Finset.range K ×ˢ Finset.range N, g p :=
          Finset.sum_le_sum_of_subset_of_nonneg hFsub fun p _ _ ↦ hg_nonneg p
      _ = ∑ k ∈ Finset.range K, ∑ n ∈ Finset.range N, ν (C k n) := Finset.sum_product _ _ _
      _ ≤ ∑ k ∈ Finset.range K, ∑' n, ν (C k n) :=
          Finset.sum_le_sum fun k _ ↦
            (hCsum k).sum_le_tsum (Finset.range N) fun n _ ↦ hν.nonneg _ (hC k n)
      _ ≤ ∑ k ∈ Finset.range K, (outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1)) :=
          Finset.sum_le_sum fun k _ ↦ (hClt k).le
      _ ≤ ∑' k, (outerMeasure α ν (S k) + ε * (1 / 2 : ℝ) ^ (k + 1)) :=
          (hS.add hgeo_sum).sum_le_tsum (Finset.range K) fun k _ ↦
            add_nonneg (outerMeasure_nonneg hν (S k)) (by positivity)
      _ = (∑' k, outerMeasure α ν (S k)) + ε := by rw [hS.tsum_add hgeo_sum, hgeo_val]
  have hg_sum : Summable g := summable_of_sum_le hg_nonneg hg_fin
  have hg_tsum : ∑' p, g p ≤ (∑' k, outerMeasure α ν (S k)) + ε :=
    Real.tsum_le_of_sum_le hg_nonneg hg_fin
  let D : ℕ → Set Ambient := fun m ↦ C (Nat.pairEquiv.symm m).1 (Nat.pairEquiv.symm m).2
  have hD : ∀ m, IsClopenBelow α (D m) := fun m ↦ hC _ _
  have hDcov : (⋃ k, S k) ⊆ ⋃ m, D m := by
    intro x hx
    rcases mem_iUnion.1 hx with ⟨k, hxk⟩
    rcases mem_iUnion.1 (hCcov k hxk) with ⟨n, hxn⟩
    refine mem_iUnion.2 ⟨Nat.pairEquiv (k, n), ?_⟩
    simpa only [D, Equiv.symm_apply_apply] using hxn
  have hDsum : Summable (fun m ↦ ν (D m)) :=
    (Nat.pairEquiv.symm.summable_iff (f := g)).2 hg_sum
  have hDval : ∑' m, ν (D m) = ∑' p, g p :=
    Equiv.tsum_eq Nat.pairEquiv.symm g
  exact (outerMeasure_le_tsum hν hD hDcov hDsum).trans (hDval ▸ hg_tsum)

private theorem outerMeasure_union_le {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) (S T : Set Ambient) :
    outerMeasure α ν (S ∪ T) ≤ outerMeasure α ν S + outerMeasure α ν T := by
  let U : ℕ → Set Ambient := fun k ↦ match k with | 0 => S | 1 => T | _ + 2 => ∅
  have hEq : S ∪ T = ⋃ k, U k := by
    ext x
    simp only [mem_union, mem_iUnion]
    constructor
    · rintro (h | h)
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
    · rintro ⟨_ | _ | k, h⟩
      · exact Or.inl h
      · exact Or.inr h
      · exact False.elim h
  have hsum : Summable (fun k ↦ outerMeasure α ν (U k)) := by
    refine summable_of_ne_finset_zero (s := {0, 1}) fun k hk ↦ ?_
    match k with
    | 0 => simp only [Finset.mem_insert, Finset.mem_singleton, zero_ne_one, or_false,
        not_true_eq_false] at hk
    | 1 => simp only [Finset.mem_insert, one_ne_zero, Finset.mem_singleton, or_true,
        not_true_eq_false] at hk
    | _ + 2 => exact outerMeasure_empty hν
  have hval : ∑' k, outerMeasure α ν (U k) = outerMeasure α ν S + outerMeasure α ν T := by
    rw [tsum_eq_sum (s := {0, 1})]
    · simp only [Finset.mem_singleton, zero_ne_one, not_false_eq_true, Finset.sum_insert,
        Finset.sum_singleton, U]
    · intro k hk
      match k with
      | 0 => simp only [Finset.mem_insert, Finset.mem_singleton, zero_ne_one, or_false,
          not_true_eq_false] at hk
      | 1 => simp only [Finset.mem_insert, one_ne_zero, Finset.mem_singleton, or_true,
          not_true_eq_false] at hk
      | _ + 2 => exact outerMeasure_empty hν
  rw [hEq, ← hval]
  exact outerMeasure_iUnion_le hν U hsum

private theorem outerMeasure_iUnion_eq_zero {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hν : IsContentBelow α Y ν) {ι : Type*} [Countable ι] {S : ι → Set Ambient}
    (hS : ∀ i, outerMeasure α ν (S i) = 0) :
    outerMeasure α ν (⋃ i, S i) = 0 := by
  by_cases hne : Nonempty ι
  · obtain ⟨e, he⟩ := exists_surjective_nat ι
    have hsub : (⋃ i, S i) ⊆ ⋃ n : ℕ, S (e n) := by
      intro x hx
      rcases mem_iUnion.1 hx with ⟨i, hxi⟩
      obtain ⟨n, rfl⟩ := he i
      exact mem_iUnion.2 ⟨n, hxi⟩
    apply le_antisymm _ (outerMeasure_nonneg hν _)
    have hsum : Summable (fun n : ℕ ↦ outerMeasure α ν (S (e n))) := by
      simp only [hS, summable_zero]
    calc outerMeasure α ν (⋃ i, S i)
        ≤ outerMeasure α ν (⋃ n : ℕ, S (e n)) := outerMeasure_mono hν hsub
      _ ≤ ∑' n : ℕ, outerMeasure α ν (S (e n)) := outerMeasure_iUnion_le hν _ hsum
      _ = 0 := by simp only [hS, tsum_zero]
  · have : IsEmpty ι := not_nonempty_iff.1 hne
    simp only [iUnion_of_empty, outerMeasure_empty hν]

/-- Every clopen set below `α` is Carathéodory-measurable for `outerMeasure α ν`. -/
private theorem outerMeasure_caratheodory_clopen {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) (S : Set Ambient)
    {A : Set Ambient} (hA : IsClopenBelow α A) :
    outerMeasure α ν S = outerMeasure α ν (S ∩ A) + outerMeasure α ν (S \ A) := by
  apply le_antisymm
  · have hEq : S = (S ∩ A) ∪ (S \ A) := (inter_union_sdiff S A).symm
    conv_lhs => rw [hEq]
    exact outerMeasure_union_le hν (S ∩ A) (S \ A)
  · refine le_csInf (outerMeasure_nonempty hν S) ?_
    rintro _ ⟨C, hC, hcov, hsum, rfl⟩
    have h1 : ∀ n, IsClopenBelow α (C n ∩ A) := fun n ↦ isClopenBelow_inter (hC n) hA
    have h2 : ∀ n, IsClopenBelow α (C n \ A) := fun n ↦ isClopenBelow_sdiff (hC n) hA
    have hadd : ∀ n, ν (C n) = ν (C n ∩ A) + ν (C n \ A) := fun n ↦ by
      have hEq : (C n ∩ A) ∪ (C n \ A) = C n := inter_union_sdiff (C n) A
      rw [← hν.add_disjoint _ _ (h1 n) (h2 n)
        (disjoint_sdiff_self_right.mono_left inter_subset_right), hEq]
    have hsum1 : Summable (fun n ↦ ν (C n ∩ A)) :=
      Summable.of_nonneg_of_le (fun n ↦ hν.nonneg _ (h1 n))
        (fun n ↦ hν.mono (h1 n) (hC n) inter_subset_left) hsum
    have hsum2 : Summable (fun n ↦ ν (C n \ A)) :=
      Summable.of_nonneg_of_le (fun n ↦ hν.nonneg _ (h2 n))
        (fun n ↦ hν.mono (h2 n) (hC n) sdiff_subset) hsum
    have hcov1 : S ∩ A ⊆ ⋃ n, (C n ∩ A) := by
      rintro x ⟨hxS, hxA⟩
      rcases mem_iUnion.1 (hcov hxS) with ⟨n, hxn⟩
      exact mem_iUnion.2 ⟨n, hxn, hxA⟩
    have hcov2 : S \ A ⊆ ⋃ n, (C n \ A) := by
      rintro x ⟨hxS, hxA⟩
      rcases mem_iUnion.1 (hcov hxS) with ⟨n, hxn⟩
      exact mem_iUnion.2 ⟨n, hxn, hxA⟩
    calc outerMeasure α ν (S ∩ A) + outerMeasure α ν (S \ A)
        ≤ (∑' n, ν (C n ∩ A)) + (∑' n, ν (C n \ A)) :=
          add_le_add (outerMeasure_le_tsum hν h1 hcov1 hsum1)
            (outerMeasure_le_tsum hν h2 hcov2 hsum2)
      _ = ∑' n, (ν (C n ∩ A) + ν (C n \ A)) := (hsum1.tsum_add hsum2).symm
      _ = ∑' n, ν (C n) := tsum_congr fun n ↦ (hadd n).symm

/-- Disjoint clopen sets below `α` add on intersections with any subset `S`. -/
private theorem outerMeasure_inter_union_clopen {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) (S : Set Ambient)
    {A B : Set Ambient} (hA : IsClopenBelow α A) (hAB : Disjoint A B) :
    outerMeasure α ν ((A ∪ B) ∩ S) = outerMeasure α ν (A ∩ S) + outerMeasure α ν (B ∩ S) := by
  have h1 : ((A ∪ B) ∩ S) ∩ A = A ∩ S := by
    ext x; simp only [mem_inter_iff, mem_union]; tauto
  have h2 : ((A ∪ B) ∩ S) \ A = B ∩ S := by
    ext x
    simp only [Set.mem_sdiff, mem_inter_iff]
    constructor
    · rintro ⟨⟨hxA | hxB, hxS⟩, hnotA⟩
      · exact False.elim (hnotA hxA)
      · exact ⟨hxB, hxS⟩
    · rintro ⟨hxB, hxS⟩
      exact ⟨⟨Or.inr hxB, hxS⟩, fun hxA ↦ disjoint_left.1 hAB hxA hxB⟩
  rw [outerMeasure_caratheodory_clopen hν ((A ∪ B) ∩ S) hA, h1, h2]

/-- Every open `SatBelow α` set decomposes into pairwise disjoint `IsClopenBelow α` sets whose
contents sum to its outer measure. -/
private theorem exists_disjoint_clopen_decomp_open {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) :
    ∃ D : ℕ → Set Ambient,
      (∀ n, IsClopenBelow α (D n)) ∧
      Pairwise (Disjoint on D) ∧
      U = ⋃ n, D n ∧
      Summable (fun n ↦ ν (D n)) ∧
      outerMeasure α ν U = ∑' n, ν (D n) := by
  classical
  let B : ℕ → Set Ambient := fun n ↦ if basisBelow α n ⊆ U then basisBelow α n else ∅
  have hB : ∀ n, IsClopenBelow α (B n) := fun n ↦ by
    dsimp only [B]; split_ifs
    · exact isClopenBelow_basisBelow α n
    · exact isClopenBelow_empty α
  have hBsub : ∀ n, B n ⊆ U := fun n ↦ by
    dsimp only [B]; split_ifs with h
    · exact h
    · exact empty_subset _
  have hBcov : U = ⋃ n, B n := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hUo hUsat hx
      exact mem_iUnion.2 ⟨n, by simp only [hnsub, ↓reduceIte, hxn, B]⟩
    · intro hx
      rcases mem_iUnion.1 hx with ⟨n, hxn⟩
      exact hBsub n hxn
  let D : ℕ → Set Ambient := fun n ↦ B n \ ⋃ k ∈ Finset.range n, B k
  have hD : ∀ n, IsClopenBelow α (D n) := fun n ↦
    isClopenBelow_sdiff (hB n) (isClopenBelow_biUnion_finset (Finset.range n) fun k _ ↦ hB k)
  have hDsub : ∀ n, D n ⊆ U := fun n ↦ sdiff_subset.trans (hBsub n)
  have hDdisj : Pairwise (Disjoint on D) := by
    intro m n hmn
    wlog hlt : m < n generalizing m n
    · exact (this hmn.symm (lt_of_le_of_ne (not_lt.1 hlt) hmn.symm)).symm
    change Disjoint (D m) (D n)
    rw [disjoint_left]
    intro x hxm hxn
    exact hxn.2 (mem_iUnion₂.2 ⟨m, Finset.mem_range.2 hlt, hxm.1⟩)
  have hDeq : U = ⋃ n, D n := by
    apply Subset.antisymm
    · intro x hx
      rw [hBcov] at hx
      have hex : ∃ n, x ∈ B n := mem_iUnion.1 hx
      let n := Nat.find hex
      refine mem_iUnion.2 ⟨n, Nat.find_spec hex, ?_⟩
      intro hmem
      rcases mem_iUnion₂.1 hmem with ⟨k, hk, hxk⟩
      exact Nat.find_min hex (Finset.mem_range.1 hk) hxk
    · exact iUnion_subset hDsub
  have hbound : ∀ N : ℕ, ∑ n ∈ Finset.range N, ν (D n) ≤ outerMeasure α ν U := by
    intro N
    let E : Set Ambient := ⋃ n ∈ Finset.range N, D n
    have hE : IsClopenBelow α E := isClopenBelow_biUnion_finset (Finset.range N) fun n _ ↦ hD n
    have hEsub : E ⊆ U := iUnion₂_subset fun n _ ↦ hDsub n
    rw [← hν.biUnion_finset_eq (Finset.range N) (fun n _ ↦ hD n) (hDdisj.set_pairwise _),
      ← outerMeasure_clopen hν hE]
    exact outerMeasure_mono hν hEsub
  have hDsum : Summable (fun n ↦ ν (D n)) :=
    summable_of_sum_range_le (fun n ↦ hν.nonneg _ (hD n)) hbound
  have hDtsum_le : ∑' n, ν (D n) ≤ outerMeasure α ν U :=
    Real.tsum_le_of_sum_range_le (fun n ↦ hν.nonneg _ (hD n)) hbound
  have hle_tsum : outerMeasure α ν U ≤ ∑' n, ν (D n) :=
    outerMeasure_le_tsum hν hD hDeq.subset hDsum
  exact ⟨D, hD, hDdisj, hDeq, hDsum, le_antisymm hle_tsum hDtsum_le⟩

/-- Additivity of `outerMeasure` on disjoint open `SatBelow α` sets. -/
private theorem outerMeasure_union_open_eq {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {U₁ U₂ : Set Ambient}
    (hU₁o : IsOpen U₁) (hU₁sat : SatBelow α U₁)
    (hU₂o : IsOpen U₂) (hU₂sat : SatBelow α U₂) (hdisj : Disjoint U₁ U₂) :
    outerMeasure α ν (U₁ ∪ U₂) = outerMeasure α ν U₁ + outerMeasure α ν U₂ := by
  apply le_antisymm (outerMeasure_union_le hν U₁ U₂)
  obtain ⟨D₁, hD₁, hD₁disj, hD₁eq, hD₁sum, hD₁val⟩ :=
    exists_disjoint_clopen_decomp_open hν hU₁o hU₁sat
  obtain ⟨D₂, hD₂, hD₂disj, hD₂eq, hD₂sum, hD₂val⟩ :=
    exists_disjoint_clopen_decomp_open hν hU₂o hU₂sat
  have hbound : ∀ N : ℕ,
      ∑ n ∈ Finset.range N, (ν (D₁ n) + ν (D₂ n)) ≤ outerMeasure α ν (U₁ ∪ U₂) := by
    intro N
    let E₁ : Set Ambient := ⋃ n ∈ Finset.range N, D₁ n
    let E₂ : Set Ambient := ⋃ n ∈ Finset.range N, D₂ n
    have hE₁ : IsClopenBelow α E₁ := isClopenBelow_biUnion_finset (Finset.range N) fun n _ ↦ hD₁ n
    have hE₂ : IsClopenBelow α E₂ := isClopenBelow_biUnion_finset (Finset.range N) fun n _ ↦ hD₂ n
    have hE₁sub : E₁ ⊆ U₁ := iUnion₂_subset fun n _ ↦ hD₁eq.symm ▸ subset_iUnion D₁ n
    have hE₂sub : E₂ ⊆ U₂ := iUnion₂_subset fun n _ ↦ hD₂eq.symm ▸ subset_iUnion D₂ n
    have hEdisj : Disjoint E₁ E₂ := hdisj.mono hE₁sub hE₂sub
    rw [Finset.sum_add_distrib,
      ← hν.biUnion_finset_eq (Finset.range N) (fun n _ ↦ hD₁ n) (hD₁disj.set_pairwise _),
      ← hν.biUnion_finset_eq (Finset.range N) (fun n _ ↦ hD₂ n) (hD₂disj.set_pairwise _),
      ← hν.add_disjoint E₁ E₂ hE₁ hE₂ hEdisj,
      ← outerMeasure_clopen hν (isClopenBelow_union hE₁ hE₂)]
    exact outerMeasure_mono hν (union_subset_union hE₁sub hE₂sub)
  have htsum := Real.tsum_le_of_sum_range_le
    (fun n ↦ add_nonneg (hν.nonneg _ (hD₁ n)) (hν.nonneg _ (hD₂ n))) hbound
  rw [hD₁val, hD₂val, ← hD₁sum.tsum_add hD₂sum]
  exact htsum

/-- Additivity on the splitting of a clopen set below `α` by a closed set saturated below `α`. -/
private theorem outerMeasure_sdiff_add_inter_closed {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hν : IsContentBelow α Y ν) {A K : Set Ambient}
    (hA : IsClopenBelow α A) (hKc : IsClosed K) (hKsat : SatBelow α K) :
    outerMeasure α ν (A \ K) + outerMeasure α ν (A ∩ K) = ν A := by
  apply le_antisymm
  · obtain ⟨D, hD, hDdisj, hDeq, _, hDval⟩ :=
      exists_disjoint_clopen_decomp_open hν (hA.1.isOpen.sdiff hKc) (satBelow_sdiff hA.2 hKsat)
    have hbound : ∀ N : ℕ, ∑ n ∈ Finset.range N, ν (D n) ≤ ν A - outerMeasure α ν (A ∩ K) := by
      intro N
      let E : Set Ambient := ⋃ n ∈ Finset.range N, D n
      have hE : IsClopenBelow α E := isClopenBelow_biUnion_finset (Finset.range N) fun n _ ↦ hD n
      have hEsub : E ⊆ A \ K := iUnion₂_subset fun n _ ↦ hDeq.symm ▸ subset_iUnion D n
      have hEA : A ∩ E = E := inter_eq_right.2 (hEsub.trans sdiff_subset)
      have hAK : A ∩ K ⊆ A \ E := fun x ⟨hxA, hxK⟩ ↦ ⟨hxA, fun hxE ↦ (hEsub hxE).2 hxK⟩
      have hsumE : ν E = ∑ n ∈ Finset.range N, ν (D n) :=
        hν.biUnion_finset_eq (Finset.range N) (fun n _ ↦ hD n) (hDdisj.set_pairwise _)
      have hcar := outerMeasure_caratheodory_clopen hν A hE
      rw [outerMeasure_clopen hν hA, hEA, outerMeasure_clopen hν hE, hsumE] at hcar
      have hle := outerMeasure_mono hν hAK
      linarith
    have hDtsum : ∑' n, ν (D n) ≤ ν A - outerMeasure α ν (A ∩ K) :=
      Real.tsum_le_of_sum_range_le (fun n ↦ hν.nonneg _ (hD n)) hbound
    rw [hDval]
    linarith
  · rw [← outerMeasure_clopen hν hA]
    have hsub : A ⊆ (A \ K) ∪ (A ∩ K) := fun x hx ↦ by
      by_cases hxK : x ∈ K
      · exact Or.inr ⟨hx, hxK⟩
      · exact Or.inl ⟨hx, hxK⟩
    exact (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν _ _)

/-- If `ν_α` extends `ν_β` on `IsClopenBelow β`, then `outerMeasure α ν_α S ≤ outerMeasure β ν_β S`.
-/
private theorem outerMeasure_le_of_extends {β α : StageOrd} (hβα : β ≤ α)
    {Yβ Yα : Set Ambient} {νβ να : Set Ambient → ℝ}
    (hνβ : IsContentBelow β Yβ νβ) (hνα : IsContentBelow α Yα να)
    (hext : ∀ C, IsClopenBelow β C → να C = νβ C) (S : Set Ambient) :
    outerMeasure α να S ≤ outerMeasure β νβ S := by
  refine le_csInf (outerMeasure_nonempty hνβ S) ?_
  rintro _ ⟨C, hC, hcov, hsum, rfl⟩
  have hCα : ∀ n, IsClopenBelow α (C n) := fun n ↦ isClopenBelow_mono hβα (hC n)
  have hEq : (fun n ↦ να (C n)) = fun n ↦ νβ (C n) := funext fun n ↦ hext (C n) (hC n)
  rw [← hEq] at hsum ⊢
  exact outerMeasure_le_tsum hνα hCα hcov hsum

/-- The complement of the support `Y` of `ν` has outer measure `0`. -/
private theorem outerMeasure_compl_support_eq_zero {α : StageOrd} {Y : Set Ambient}
    {ν : Set Ambient → ℝ} (hYc : IsClosed Y) (hYsat : SatBelow α Y) (hν : IsContentBelow α Y ν) :
    outerMeasure α ν Yᶜ = 0 := by
  let idx : Set ℕ := {n : ℕ | basisBelow α n ⊆ Yᶜ}
  have hcov : Yᶜ ⊆ ⋃ n : idx, basisBelow α n.val := by
    intro x hx
    obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hYc.isOpen_compl (satBelow_compl hYsat) hx
    exact mem_iUnion.2 ⟨⟨n, hnsub⟩, hxn⟩
  have hzero : ∀ n : idx, outerMeasure α ν (basisBelow α n.val) = 0 := by
    intro n
    rw [outerMeasure_clopen hν (isClopenBelow_basisBelow α n.val)]
    apply le_antisymm _ (hν.nonneg _ (isClopenBelow_basisBelow α n.val))
    by_contra hlt
    push Not at hlt
    obtain ⟨x, hxb, hxY⟩ := (hν.support _ (isClopenBelow_basisBelow α n.val)).1 hlt
    exact n.property hxb hxY
  apply le_antisymm _ (outerMeasure_nonneg hν Yᶜ)
  exact (outerMeasure_mono hν hcov).trans_eq (outerMeasure_iUnion_eq_zero hν hzero)

/-- Support-subset selection lemma at stage `α`: avoiding any outer-measure-zero set `N`, there is
a closed `SatBelow α` subset `C ⊆ Y \ N` of positive outer measure such that every clopen-below-`α`
set meeting `C` meets `C` in positive outer measure. -/
private theorem exists_support_subset {α : StageOrd} {Y : Set Ambient} {ν : Set Ambient → ℝ}
    (hYc : IsClosed Y) (hYsat : SatBelow α Y) (hν : IsContentBelow α Y ν)
    {N : Set Ambient} (hNzero : outerMeasure α ν N = 0) :
    ∃ C : Set Ambient,
      IsClosed C ∧ SatBelow α C ∧ C ⊆ Y \ N ∧ 0 < outerMeasure α ν C ∧
      ∀ B, IsClopenBelow α B → (B ∩ C).Nonempty → 0 < outerMeasure α ν (B ∩ C) := by
  classical
  have hYc_zero : outerMeasure α ν Yᶜ = 0 := outerMeasure_compl_support_eq_zero hYc hYsat hν
  have hYpos : 0 < outerMeasure α ν Y := by
    have hsub : (Set.univ : Set Ambient) ⊆ Y ∪ Yᶜ := fun x _ ↦ em (x ∈ Y)
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν Y Yᶜ)
    rw [outerMeasure_clopen hν (isClopenBelow_univ α), hν.univ, hYc_zero] at hle
    linarith
  obtain ⟨D, hD, hNcov, hDsum, hDlt⟩ := exists_cover_lt hν N (half_pos hYpos)
  rw [hNzero, zero_add] at hDlt
  let U : Set Ambient := ⋃ n, D n
  have hUo : IsOpen U := isOpen_iUnion fun n ↦ (hD n).1.isOpen
  have hUsat : SatBelow α U := satBelow_iUnion fun n ↦ (hD n).2
  have hUle : outerMeasure α ν U ≤ ∑' n, ν (D n) := outerMeasure_le_tsum hν hD Subset.rfl hDsum
  let K : Set Ambient := Y \ U
  have hKc : IsClosed K := hYc.sdiff hUo
  have hKsat : SatBelow α K := satBelow_sdiff hYsat hUsat
  have hKsub : K ⊆ Y \ N := fun x ⟨hxY, hxU⟩ ↦ ⟨hxY, fun hxN ↦ hxU (hNcov hxN)⟩
  have hKpos : 0 < outerMeasure α ν K := by
    have hsub : Y ⊆ K ∪ U := fun x hx ↦ by
      by_cases hxU : x ∈ U
      · exact Or.inr hxU
      · exact Or.inl ⟨hx, hxU⟩
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν K U)
    linarith
  let NullIdx : Set ℕ := {n : ℕ | outerMeasure α ν (K ∩ basisBelow α n) = 0}
  let Z : Set Ambient := ⋃ n ∈ NullIdx, basisBelow α n
  have hZo : IsOpen Z := isOpen_biUnion fun n _ ↦ (isClopenBelow_basisBelow α n).1.isOpen
  have hZsat : SatBelow α Z :=
    satBelow_iUnion fun n ↦ satBelow_iUnion fun _ ↦ (isClopenBelow_basisBelow α n).2
  let C : Set Ambient := K \ Z
  have hCc : IsClosed C := hKc.sdiff hZo
  have hCsat : SatBelow α C := satBelow_sdiff hKsat hZsat
  have hCsub : C ⊆ Y \ N := sdiff_subset.trans hKsub
  have hKdiff_zero : outerMeasure α ν (K \ C) = 0 := by
    have hsub : K \ C ⊆ ⋃ n : NullIdx, (K ∩ basisBelow α n.val) := by
      rintro x ⟨hxK, hxC⟩
      have hxZ : x ∈ Z := by
        by_contra hnot
        exact hxC ⟨hxK, hnot⟩
      rcases mem_iUnion₂.1 hxZ with ⟨n, hn, hxn⟩
      exact mem_iUnion.2 ⟨⟨n, hn⟩, hxK, hxn⟩
    apply le_antisymm _ (outerMeasure_nonneg hν _)
    exact (outerMeasure_mono hν hsub).trans_eq
      (outerMeasure_iUnion_eq_zero hν fun n : NullIdx ↦ n.property)
  have hCpos : 0 < outerMeasure α ν C := by
    have hsub : K ⊆ C ∪ (K \ C) := fun x hxK ↦ by
      by_cases hxC : x ∈ C
      · exact Or.inl hxC
      · exact Or.inr ⟨hxK, hxC⟩
    have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν C (K \ C))
    linarith
  refine ⟨C, hCc, hCsat, hCsub, hCpos, fun B hB ⟨x, hxB, hxC⟩ ↦ ?_⟩
  obtain ⟨n, hxn, hnsub⟩ := exists_basisBelow_subset hB.1.isOpen hB.2 hxB
  have hnpos : 0 < outerMeasure α ν (K ∩ basisBelow α n) := by
    apply lt_of_le_of_ne (outerMeasure_nonneg hν _)
    intro heq
    exact hxC.2 (mem_iUnion₂.2 ⟨n, heq.symm, hxn⟩)
  have hsub : K ∩ basisBelow α n ⊆ (B ∩ C) ∪ (K \ C) := by
    rintro y ⟨hyK, hyn⟩
    by_cases hyC : y ∈ C
    · exact Or.inl ⟨hnsub hyn, hyC⟩
    · exact Or.inr ⟨hyK, hyC⟩
  have hle := (outerMeasure_mono hν hsub).trans (outerMeasure_union_le hν (B ∩ C) (K \ C))
  linarith

/-! ### Base stages (`⊥` and `Order.succ ⊥`): trivial and fair-coin clopen contents -/

/-- Trivial probability content on the 2-element clopen algebra below `⊥`. -/
private def trivialContent (C : Set Ambient) : ℝ :=
  open Classical in
  if C.Nonempty then 1 else 0

private theorem isClopenBelow_bot_eq_empty_or_univ {C : Set Ambient} (hC : IsClopenBelow ⊥ C) :
    C = ∅ ∨ C = Set.univ := by
  by_cases hne : C.Nonempty
  · right
    obtain ⟨x, hx⟩ := hne
    ext y
    exact ⟨fun _ ↦ trivial, fun _ ↦ (hC.2 (fun _ h ↦ (not_lt_bot h).elim)).1 hx⟩
  · left
    exact not_nonempty_iff_eq_empty.1 hne

private theorem isContentBelow_trivialContent : IsContentBelow ⊥ Set.univ trivialContent where
  nonneg C _ := by
    dsimp only [trivialContent]
    split_ifs <;> norm_num
  empty := by simp only [trivialContent, Set.not_nonempty_empty, ↓reduceIte]
  univ := by
    have hne : (Set.univ : Set Ambient).Nonempty := ⟨fun _ _ ↦ false, trivial⟩
    simp only [trivialContent, hne, ↓reduceIte]
  add_disjoint C₁ C₂ hC₁ hC₂ hdisj := by
    rcases isClopenBelow_bot_eq_empty_or_univ hC₁ with rfl | rfl
    · rw [empty_union]; simp only [trivialContent, Set.not_nonempty_empty, ↓reduceIte, zero_add]
    · rcases isClopenBelow_bot_eq_empty_or_univ hC₂ with rfl | rfl
      · simp only [trivialContent, subset_univ, sup_of_le_left, univ_nonempty, ↓reduceIte,
          Set.not_nonempty_empty, add_zero]
      · exact False.elim (disjoint_left.1 hdisj (mem_univ (fun _ _ ↦ false : Ambient)) trivial)
  support C _ := by
    rw [inter_univ]
    dsimp only [trivialContent]
    split_ifs with h <;> simp [h]

/-- A subset of `Ambient` depends only on the first `N` bits of coordinate `⊥`. -/
private def DependsOnFirst (N : ℕ) (C : Set Ambient) : Prop :=
  ∀ ⦃x y : Ambient⦄, (∀ i < N, x ⊥ i = y ⊥ i) → (x ∈ C ↔ y ∈ C)

private theorem exists_dependsOnFirst {C : Set Ambient} (hC : IsClopenBelow (Order.succ ⊥) C) :
    ∃ N : ℕ, DependsOnFirst N C := by
  classical
  have hcov : ∀ x : C, ∃ F : Finset (Iio (Order.succ ⊥) × ℕ),
      {y : Ambient | ∀ p ∈ F, y p.1.val p.2 = x.val p.1.val p.2} ⊆ C :=
    fun x ↦ exists_clopen_cyl_below hC.1.isOpen hC.2 x.property
  choose F hF using hcov
  let U : C → Set Ambient := fun x ↦
    {y : Ambient | ∀ p ∈ F x, y p.1.val p.2 = x.val p.1.val p.2}
  have hUopen : ∀ x : C, IsOpen (U x) := fun x ↦ (isClopen_cyl (F x) x.val).isOpen
  have hCcov : C ⊆ ⋃ x : C, U x := fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
  obtain ⟨s, hs⟩ := hC.1.isClosed.isCompact.elim_finite_subcover U hUopen hCcov
  let N : ℕ := (s.biUnion F).sup Prod.snd + 1
  refine ⟨N, fun x y hxy ↦ ?_⟩
  have hdir : ∀ {a b : Ambient}, (∀ i < N, a ⊥ i = b ⊥ i) → a ∈ C → b ∈ C := by
    intro a b hab haC
    obtain ⟨c, hcs, hac⟩ := mem_iUnion₂.1 (hs haC)
    refine hF c fun p hp ↦ ?_
    have hpbot : p.1.val = ⊥ := le_antisymm (Order.le_of_lt_succ (mem_Iio.1 p.1.property)) bot_le
    have hpN : p.2 < N := Nat.lt_succ_of_le
      (Finset.le_sup (f := Prod.snd) (Finset.mem_biUnion.2 ⟨c, hcs, hp⟩))
    have h1 : a p.1.val p.2 = c.val p.1.val p.2 := hac p hp
    rw [hpbot] at h1 ⊢
    exact (hab p.2 hpN).symm.trans h1
  exact ⟨hdir hxy, hdir fun i hi ↦ (hxy i hi).symm⟩

private def padFin (N : ℕ) (w : Fin N → Bool) : Ambient :=
  fun ξ i ↦ if ξ = ⊥ then (if h : i < N then w ⟨i, h⟩ else false) else false

private def coinCount (N : ℕ) (C : Set Ambient) : ℕ :=
  open Classical in
  (Finset.univ.filter fun w : Fin N → Bool ↦ padFin N w ∈ C).card

private def coinRatio (N : ℕ) (C : Set Ambient) : ℝ :=
  (coinCount N C : ℝ) / (2 : ℝ) ^ N

private theorem coinCount_succ {N : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C) :
    coinCount (N + 1) C = 2 * coinCount N C := by
  classical
  let e : (Fin (N + 1) → Bool) ≃ (Fin N → Bool) × Bool :=
    { toFun := fun w ↦ (fun i ↦ w i.castSucc, w (Fin.last N))
      invFun := fun p i ↦ Fin.lastCases p.2 p.1 i
      left_inv := fun w ↦ by
        funext i
        refine Fin.lastCases ?_ (fun j ↦ ?_) i <;> simp
      right_inv := fun ⟨v, b⟩ ↦ by
        ext i <;> simp }
  have hmem : ∀ w : Fin (N + 1) → Bool, padFin (N + 1) w ∈ C ↔ padFin N (e w).1 ∈ C := by
    intro w
    apply hN
    intro i hi
    have hi' : i < N + 1 := Nat.lt_succ_of_lt hi
    simp only [padFin, ↓reduceIte, dite_eq_left hi, dite_eq_left hi', e, Equiv.coe_fn_mk,
      Fin.castSucc_mk]
  let S₁ : Finset (Fin (N + 1) → Bool) := Finset.univ.filter fun w ↦ padFin (N + 1) w ∈ C
  let S₂ : Finset (Fin N → Bool) := Finset.univ.filter fun v ↦ padFin N v ∈ C
  have hcard : S₁.card = (S₂ ×ˢ (Finset.univ : Finset Bool)).card := by
    refine Finset.card_bij (fun w _ ↦ e w) ?_ ?_ ?_
    · intro w hw
      rw [Finset.mem_filter] at hw
      exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_univ _, (hmem w).1 hw.2⟩,
        Finset.mem_univ _⟩
    · intro w₁ _ w₂ _ h
      exact e.injective h
    · intro p hp
      rcases Finset.mem_product.1 hp with ⟨hp1, _⟩
      rw [Finset.mem_filter] at hp1
      refine ⟨e.symm p, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩, e.apply_symm_apply p⟩
      rw [hmem, e.apply_symm_apply]
      exact hp1.2
  have hS₁ : coinCount (N + 1) C = S₁.card := by unfold coinCount; convert rfl
  have hS₂ : coinCount N C = S₂.card := by unfold coinCount; convert rfl
  rw [hS₁, hS₂, hcard, Finset.card_product]
  simp only [Fintype.univ_bool, Finset.mem_singleton, Bool.true_eq_false, not_false_eq_true,
      Finset.card_insert_of_notMem, Finset.card_singleton, Nat.reduceAdd, mul_comm]

private theorem coinRatio_eq_of_le {N M : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C)
    (hNM : N ≤ M) : coinRatio M C = coinRatio N C := by
  induction hNM with
  | refl => rfl
  | @step k hNk ih =>
    have hk : DependsOnFirst k C := fun x y hxy ↦ hN fun i hi ↦ hxy i (lt_of_lt_of_le hi hNk)
    have hsucc : coinRatio (k + 1) C = coinRatio k C := by
      dsimp only [coinRatio]
      rw [coinCount_succ hk, Nat.cast_mul, Nat.cast_ofNat, pow_succ']
      field_simp
    exact hsucc.trans ih

/-- Fair coin clopen content at stage `Order.succ ⊥` on coordinate `⊥`. -/
private def fairCoinContent (C : Set Ambient) : ℝ :=
  open Classical in
  if h : ∃ N : ℕ, DependsOnFirst N C then coinRatio h.choose C else 0

private theorem fairCoinContent_eq {N : ℕ} {C : Set Ambient} (hN : DependsOnFirst N C) :
    fairCoinContent C = coinRatio N C := by
  classical
  have hex : ∃ M : ℕ, DependsOnFirst M C := ⟨N, hN⟩
  dsimp only [fairCoinContent]
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  have h1 := coinRatio_eq_of_le hex.choose_spec (le_max_left hex.choose N)
  have h2 := coinRatio_eq_of_le hN (le_max_right hex.choose N)
  exact h1.symm.trans h2

private theorem isContentBelow_fairCoinContent :
    IsContentBelow (Order.succ ⊥) Set.univ fairCoinContent where
  nonneg C hC := by
    obtain ⟨N, hN⟩ := exists_dependsOnFirst hC
    rw [fairCoinContent_eq hN]
    dsimp only [coinRatio]
    positivity
  empty := by
    have h0 : DependsOnFirst 0 ∅ := fun _ _ _ ↦ Iff.rfl
    rw [fairCoinContent_eq h0]
    simp only [coinRatio, coinCount, Finset.univ_unique, mem_empty_iff_false, Finset.filter_false,
        Finset.card_empty, CharP.cast_eq_zero, pow_zero, div_one]
  univ := by
    have h0 : DependsOnFirst 0 Set.univ := fun _ _ _ ↦ Iff.rfl
    rw [fairCoinContent_eq h0]
    simp only [coinRatio, coinCount, Finset.univ_unique, mem_univ, Finset.filter_true,
        Finset.card_singleton, Nat.cast_one, pow_zero, ne_eq, one_ne_zero, not_false_eq_true,
        div_self]
  add_disjoint C₁ C₂ hC₁ hC₂ hdisj := by
    classical
    obtain ⟨N₁, hN₁⟩ := exists_dependsOnFirst hC₁
    obtain ⟨N₂, hN₂⟩ := exists_dependsOnFirst hC₂
    let N := max N₁ N₂
    have h1 : DependsOnFirst N C₁ :=
      fun x y hxy ↦ hN₁ fun i hi ↦ hxy i (lt_of_lt_of_le hi (le_max_left N₁ N₂))
    have h2 : DependsOnFirst N C₂ :=
      fun x y hxy ↦ hN₂ fun i hi ↦ hxy i (lt_of_lt_of_le hi (le_max_right N₁ N₂))
    have h12 : DependsOnFirst N (C₁ ∪ C₂) := fun x y hxy ↦ or_congr (h1 hxy) (h2 hxy)
    rw [fairCoinContent_eq h12, fairCoinContent_eq h1, fairCoinContent_eq h2]
    dsimp only [coinRatio]
    rw [← add_div, ← Nat.cast_add]
    congr 2
    let f1 : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C₁
    let f2 : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C₂
    have hdj : Disjoint f1 f2 := by
      rw [Finset.disjoint_left]
      intro w hw1 hw2
      exact disjoint_left.1 hdisj (Finset.mem_filter.1 hw1).2 (Finset.mem_filter.1 hw2).2
    have hun : (Finset.univ.filter fun w : Fin N → Bool ↦ padFin N w ∈ C₁ ∪ C₂) = f1 ∪ f2 := by
      ext w; simp only [mem_union, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
          f1, f2]
    have hc1 : coinCount N C₁ = f1.card := by unfold coinCount; convert rfl
    have hc2 : coinCount N C₂ = f2.card := by unfold coinCount; convert rfl
    have hc12 : coinCount N (C₁ ∪ C₂) = (f1 ∪ f2).card := by
      rw [← hun]; unfold coinCount; convert rfl
    rw [hc12, hc1, hc2, Finset.card_union_of_disjoint hdj]
  support C hC := by
    classical
    obtain ⟨N, hN⟩ := exists_dependsOnFirst hC
    rw [fairCoinContent_eq hN, inter_univ]
    dsimp only [coinRatio]
    have hpow : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    rw [div_pos_iff_of_pos_right hpow, Nat.cast_pos]
    let f : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C
    have hcf : coinCount N C = f.card := by unfold coinCount; convert rfl
    rw [hcf, Finset.card_pos]
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨padFin N w, (Finset.mem_filter.1 hw).2⟩
    · rintro ⟨x, hx⟩
      refine ⟨fun i : Fin N ↦ x ⊥ i.val, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩⟩
      exact (hN (x := padFin N (fun i : Fin N ↦ x ⊥ i.val)) (y := x)
        (fun i hi ↦ by simp only [padFin, ↓reduceIte, hi, ↓reduceDIte])).2 hx

private theorem fairCoinContent_extends_trivial {C : Set Ambient} (hC : IsClopenBelow ⊥ C) :
    fairCoinContent C = trivialContent C := by
  rcases isClopenBelow_bot_eq_empty_or_univ hC with rfl | rfl
  · rw [isContentBelow_fairCoinContent.empty, isContentBelow_trivialContent.empty]
  · rw [isContentBelow_fairCoinContent.univ, isContentBelow_trivialContent.univ]

/-- Every base Cantor fibre `{x | x ⊥ = c}` has fair-coin outer measure `0`. -/
private theorem outerMeasure_cantorFiber_eq_zero (c : Cantor) :
    outerMeasure (Order.succ ⊥) fairCoinContent {x : Ambient | x ⊥ = c} = 0 := by
  classical
  apply le_antisymm _ (outerMeasure_nonneg isContentBelow_fairCoinContent _)
  have hle : ∀ N : ℕ,
      outerMeasure (Order.succ ⊥) fairCoinContent {x : Ambient | x ⊥ = c} ≤ (1 / 2 : ℝ) ^ N := by
    intro N
    let C : Set Ambient := {x : Ambient | ∀ i < N, x ⊥ i = c i}
    have hCcl : IsClopenBelow (Order.succ ⊥) C := by
      have hEq : C = cylSpec ((Finset.range N).image fun i ↦ (⊥, i, c i)) := by
        ext x
        simp only [C, cylSpec, mem_ofPred_eq, Finset.mem_image, Finset.mem_range]
        constructor
        · rintro h _ ⟨i, hi, rfl⟩; exact h i hi
        · intro h i hi; exact h (⊥, i, c i) ⟨i, hi, rfl⟩
      rw [hEq]
      refine ⟨isClopen_cylSpec _, satBelow_cylSpec _ ?_⟩
      intro p hp
      rcases Finset.mem_image.1 hp with ⟨i, _, rfl⟩
      exact Order.lt_succ ⊥
    have hdep : DependsOnFirst N C := fun x y hxy ↦ by
      simp only [C, mem_ofPred_eq]
      exact forall₂_congr fun i hi ↦ by rw [hxy i hi]
    have hsub : {x : Ambient | x ⊥ = c} ⊆ C := fun x hx i _ ↦ congrFun hx i
    have hcnt : coinCount N C = 1 := by
      let f : Finset (Fin N → Bool) := Finset.univ.filter fun w ↦ padFin N w ∈ C
      have hcf : coinCount N C = f.card := by unfold coinCount; convert rfl
      rw [hcf]
      have hf : f = {fun i : Fin N ↦ c i.val} := by
        ext w
        simp only [f, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, C,
          mem_ofPred_eq]
        constructor
        · intro hw
          funext i
          simpa only [padFin, ↓reduceIte, i.isLt, ↓reduceDIte, Fin.eta] using hw i.val i.isLt
        · rintro rfl i hi
          simp only [padFin, ↓reduceIte, hi, ↓reduceDIte]
      rw [hf, Finset.card_singleton]
    calc outerMeasure (Order.succ ⊥) fairCoinContent {x : Ambient | x ⊥ = c}
        ≤ outerMeasure (Order.succ ⊥) fairCoinContent C :=
          outerMeasure_mono isContentBelow_fairCoinContent hsub
      _ = fairCoinContent C := outerMeasure_clopen isContentBelow_fairCoinContent hCcl
      _ = coinRatio N C := fairCoinContent_eq hdep
      _ = (1 / 2 : ℝ) ^ N := by simp only [coinRatio, hcnt, Nat.cast_one, one_div, inv_pow]
  by_contra hnot
  have hpos : 0 < outerMeasure (Order.succ ⊥) fairCoinContent {x : Ambient | x ⊥ = c} :=
    lt_of_not_ge hnot
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
  linarith [hle N]

/-! ### Combinatorial data from diamond -/

/-- Fixed combinatorial data extracted from `Diamond`: a diamond sequence, a coding bijection for
tagged `ω₁ × ω₁`-arrays of Cantor points, a surjection `StageOrd → Cantor`, a cofinal odd-stage
schedule of `(stage, index)` pairs, and stage enumerations of partial projections. -/
private structure MFData where
  /-- The underlying diamond guessing sequence on `StageOrd`. -/
  d : DiamondSequence
  /-- Bijection coding tagged coordinates into `StageOrd`. -/
  code : Bool × StageOrd × StageOrd × Cantor ≃ StageOrd
  /-- Surjection enumerating `Cantor = ℕ → Bool` by `StageOrd`. -/
  enumC : StageOrd → Cantor
  /-- `enumC` is surjective. -/
  enumC_surj : Surjective enumC
  /-- Cofinal schedule of `(stage, index)` pairs on odd stages. -/
  sched : StageOrd → StageOrd × StageOrd
  /-- Every `(β, γ)` is scheduled at unboundedly many odd stages. -/
  sched_cofinal : ∀ β γ μ, ∃ α, μ < α ∧ stageParity α = true ∧ sched α = (β, γ)
  /-- Surjection enumerating `Iio β → Cantor` by `StageOrd`. -/
  enumProj : ∀ β : StageOrd, StageOrd → (Iio β → Cantor)
  /-- Each `enumProj β` is surjective. -/
  enumProj_surj : ∀ β, Surjective (enumProj β)

/-- `Diamond` supplies `MFData`. -/
private theorem exists_mfData (h : Diamond) : Nonempty MFData := by
  classical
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
  obtain ⟨eC⟩ := Cardinal.eq.1 (hmkO.trans hmkC.symm)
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
  let OddStage : Set StageOrd := {α : StageOrd | stageParity α = true}
  have hmkOdd : #OddStage = ℵ₁ := by
    apply le_antisymm
    · exact (Cardinal.mk_subtype_le _).trans_eq hmkO
    · by_contra hlt
      have hle : #OddStage ≤ ℵ₀ :=
        Cardinal.lt_aleph_one_iff.1 (lt_of_not_ge hlt)
      have hcnt : OddStage.Countable := Cardinal.mk_le_aleph0_iff.1 hle
      obtain ⟨μ, hμ⟩ := exists_bound_of_countable hcnt
      by_cases hpar : stageParity μ = true
      · exact (lt_irrefl μ) (hμ hpar)
      · have hpar' : stageParity (Order.succ μ) = true := by
          rw [stageParity_succ, Bool.eq_false_iff.2 hpar]
          rfl
        exact (Order.lt_succ μ).not_gt (hμ hpar')
  have hmkSched : #((StageOrd × StageOrd) × StageOrd) = ℵ₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hmkO]
    rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨eSched⟩ := Cardinal.eq.1 (hmkOdd.trans hmkSched.symm)
  let sched : StageOrd → StageOrd × StageOrd := fun α ↦
    if h : stageParity α = true then (eSched ⟨α, h⟩).1 else (⊥, ⊥)
  have hsched_cof : ∀ β γ μ, ∃ α, μ < α ∧ stageParity α = true ∧ sched α = (β, γ) := by
    intro β γ μ
    by_contra hnot
    push Not at hnot
    let S : Set StageOrd := {α | ∃ hα : stageParity α = true, (eSched ⟨α, hα⟩).1 = (β, γ)}
    have hSsub : S ⊆ Iic μ := by
      rintro α ⟨hα, hEq⟩
      refine not_lt.1 fun hlt ↦ hnot α hlt hα ?_
      dsimp only [sched]
      rw [dite_eq_left_of_eq_true (eq_true hα), hEq]
    have hScnt : S.Countable := (countable_Iic_stageOrd μ).mono hSsub
    have hinj : Injective (fun δ : StageOrd ↦
        (⟨(eSched.symm ((β, γ), δ)).val, ⟨(eSched.symm ((β, γ), δ)).property, by
          simp only [Subtype.coe_eta, Equiv.apply_symm_apply]⟩⟩ : S)) := fun δ₁ δ₂ hEq ↦ by
      have h1 : eSched.symm ((β, γ), δ₁) = eSched.symm ((β, γ), δ₂) :=
        Subtype.ext (congrArg (Subtype.val : S → StageOrd) hEq)
      exact congrArg Prod.snd (eSched.symm.injective h1)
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
  exact ⟨⟨d, code, eC, eC.surjective, sched, hsched_cof, enumProj, henumProj⟩⟩

/-- The `b`-tagged countable set decoded from `D.d.guess β`, saturated below `β`. -/
private def decodeSet (D : MFData) (b : Bool) (β : StageOrd) : Set Ambient :=
  {y : Ambient | ∃ η < β, ∀ ξ : Iio β,
    D.code (b, η, ξ.val, y ξ.val) ∈ D.d.guess β ∧
    ∀ v : Cantor, D.code (b, η, ξ.val, v) ∈ D.d.guess β → v = y ξ.val}

/-- Simultaneous diamond guessing for two `ω₁`-sequences of points in `Ambient` inside any club. -/
private theorem exists_stage_decode_pair (D : MFData)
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

/-- Diamond guessing for a single nonempty countable subset of `Ambient` above a bound `μ`. -/
private theorem exists_stage_decode_countable (D : MFData)
    {C₀ : Set Ambient} (hC₀c : C₀.Countable) (hC₀ne : C₀.Nonempty) (μ : StageOrd) :
    ∃ lam > μ, IsSuccLimit lam ∧
      decodeSet D false lam = {y : Ambient | ∃ c ∈ C₀, Agree lam y c} := by
  classical
  have : Countable C₀ := hC₀c.to_subtype
  have : Nonempty C₀ := hC₀ne.to_subtype
  obtain ⟨e₀, he₀⟩ := exists_surjective_nat C₀
  have : Infinite StageOrd := Cardinal.aleph0_le_mk_iff.1 (by
    rw [cardinal_stageOrd]; exact Cardinal.aleph0_le_aleph 1)
  let emb : ℕ ↪ StageOrd := Infinite.natEmbedding StageOrd
  obtain ⟨μ₀, hμ₀⟩ := exists_bound_of_countable (countable_range emb)
  let x₀ : StageOrd → Ambient := fun η ↦
    if h : ∃ n : ℕ, emb n = η then (e₀ (Classical.choose h)).val else hC₀ne.some
  have hx₀_mem : ∀ η, x₀ η ∈ C₀ := fun η ↦ by
    dsimp only [x₀]
    split_ifs
    · exact (e₀ _).property
    · exact hC₀ne.some_mem
  obtain ⟨lam, hlamgt, hlamlim, hdec0, _⟩ :=
    exists_stage_decode_pair D x₀ x₀ (isClub_Ioi (max μ μ₀))
  change max μ μ₀ < lam at hlamgt
  refine ⟨lam, lt_of_le_of_lt (le_max_left _ _) hlamgt, hlamlim, ?_⟩
  rw [hdec0]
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

/-! ### One-step Kunen (even) and Fedorchuk (odd) transitions -/

/-- Kunen successor space: allow `constCantor true` at coordinate `γ` on `Cγ`. -/
private def succY_kunen (γ : StageOrd) (Yγ Cγ : Set Ambient) : Set Ambient :=
  (Yγ ∩ {x : Ambient | x γ = constCantor false}) ∪
    (Cγ ∩ {x : Ambient | x γ = constCantor true})

/-- Kunen successor content: split the weight on `Cγ` equally between `false` and `true`. -/
private def succNu_kunen (γ : StageOrd) (νγ : Set Ambient → ℝ) (Cγ : Set Ambient)
    (B : Set Ambient) : ℝ :=
  outerMeasure γ νγ (sliceVal γ (constCantor false) B \ Cγ) +
    (1 / 2 : ℝ) * outerMeasure γ νγ (sliceVal γ (constCantor false) B ∩ Cγ) +
    (1 / 2 : ℝ) * outerMeasure γ νγ (sliceVal γ (constCantor true) B ∩ Cγ)

private theorem isClosed_succY_kunen {γ : StageOrd} {Yγ Cγ : Set Ambient}
    (hY : IsClosed Yγ) (hC : IsClosed Cγ) : IsClosed (succY_kunen γ Yγ Cγ) := by
  have hf : IsClosed {x : Ambient | x γ = constCantor false} :=
    isClosed_eq (continuous_apply γ) continuous_const
  have ht : IsClosed {x : Ambient | x γ = constCantor true} :=
    isClosed_eq (continuous_apply γ) continuous_const
  exact (hY.inter hf).union (hC.inter ht)

private theorem satBelow_succY_kunen {γ : StageOrd} {Yγ Cγ : Set Ambient}
    (hY : SatBelow γ Yγ) (hC : SatBelow γ Cγ) :
    SatBelow (Order.succ γ) (succY_kunen γ Yγ Cγ) := by
  intro x y hxy
  have hxyγ : Agree γ x y := agree_mono (Order.le_succ γ) hxy
  have hγeq : x γ = y γ := hxy γ (Order.lt_succ γ)
  simp only [succY_kunen, mem_union, mem_inter_iff, mem_ofPred_eq, hγeq]
  exact or_congr (and_congr (hY hxyγ) Iff.rfl) (and_congr (hC hxyγ) Iff.rfl)

private theorem succY_kunen_subset {γ : StageOrd} {Yγ Cγ : Set Ambient} (hCY : Cγ ⊆ Yγ) :
    succY_kunen γ Yγ Cγ ⊆ Yγ := by
  rintro x (⟨hxY, _⟩ | ⟨hxC, _⟩)
  · exact hxY
  · exact hCY hxC

private theorem isContentBelow_succ_kunen {γ : StageOrd} {Yγ Cγ : Set Ambient}
    {νγ : Set Ambient → ℝ} (hYsat : SatBelow γ Yγ) (hνγ : IsContentBelow γ Yγ νγ)
    (hCc : IsClosed Cγ) (hCsat : SatBelow γ Cγ)
    (hCsupp : ∀ B, IsClopenBelow γ B → (B ∩ Cγ).Nonempty → 0 < outerMeasure γ νγ (B ∩ Cγ)) :
    IsContentBelow (Order.succ γ) (succY_kunen γ Yγ Cγ) (succNu_kunen γ νγ Cγ) where
  nonneg B _ := by
    dsimp only [succNu_kunen]
    have h1 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor false) B \ Cγ)
    have h2 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor false) B ∩ Cγ)
    have h3 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor true) B ∩ Cγ)
    linarith
  empty := by
    simp only [succNu_kunen, sliceVal_empty, empty_sdiff, outerMeasure_empty hνγ, one_div,
        empty_subset, inf_of_le_left, mul_zero, add_zero]
  univ := by
    dsimp only [succNu_kunen]
    rw [sliceVal_univ, sliceVal_univ]
    have h1 := outerMeasure_sdiff_add_inter_closed hνγ (isClopenBelow_univ γ) hCc hCsat
    rw [hνγ.univ] at h1
    linarith
  add_disjoint B₁ B₂ hB₁ hB₂ hdisj := by
    dsimp only [succNu_kunen]
    rw [sliceVal_union, sliceVal_union]
    have hB₁f := isClopenBelow_sliceVal (constCantor false) hB₁
    have hB₁t := isClopenBelow_sliceVal (constCantor true) hB₁
    have hdjf := sliceVal_disjoint γ (constCantor false) hdisj
    have hdjt := sliceVal_disjoint γ (constCantor true) hdisj
    have h1 : outerMeasure γ νγ ((sliceVal γ (constCantor false) B₁ ∪
        sliceVal γ (constCantor false) B₂) \ Cγ) =
        outerMeasure γ νγ (sliceVal γ (constCantor false) B₁ \ Cγ) +
          outerMeasure γ νγ (sliceVal γ (constCantor false) B₂ \ Cγ) := by
      simpa only [sdiff_eq] using outerMeasure_inter_union_clopen hνγ Cγᶜ hB₁f hdjf
    have h2 := outerMeasure_inter_union_clopen hνγ Cγ hB₁f hdjf
    have h3 := outerMeasure_inter_union_clopen hνγ Cγ hB₁t hdjt
    linarith
  support B hB := by
    have hBf := isClopenBelow_sliceVal (constCantor false) hB
    have hBt := isClopenBelow_sliceVal (constCantor true) hB
    have h1 := outerMeasure_sdiff_add_inter_closed hνγ hBf hCc hCsat
    have hnn1 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor false) B \ Cγ)
    have hnn2 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor false) B ∩ Cγ)
    have hnn3 := outerMeasure_nonneg hνγ (sliceVal γ (constCantor true) B ∩ Cγ)
    constructor
    · intro hpos
      dsimp only [succNu_kunen] at hpos
      by_cases hf : 0 < νγ (sliceVal γ (constCantor false) B)
      · obtain ⟨y, hyB, hyY⟩ := (hνγ.support _ hBf).1 hf
        let x : Ambient := Function.update y γ (constCantor false)
        have hxy : Agree γ x y := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
        exact ⟨x, hyB, Or.inl ⟨(hYsat hxy).2 hyY, Function.update_self γ (constCantor false) y⟩⟩
      · have hν0 : νγ (sliceVal γ (constCantor false) B) = 0 :=
          le_antisymm (not_lt.1 hf) (hνγ.nonneg _ hBf)
        have htpos : 0 < outerMeasure γ νγ (sliceVal γ (constCantor true) B ∩ Cγ) := by linarith
        have htne : (sliceVal γ (constCantor true) B ∩ Cγ).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty] at hempty
          rw [hempty, outerMeasure_empty hνγ] at htpos
          exact lt_irrefl 0 htpos
        obtain ⟨y, hyB, hyC⟩ := htne
        let x : Ambient := Function.update y γ (constCantor true)
        have hxy : Agree γ x y := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
        exact ⟨x, hyB, Or.inr ⟨(hCsat hxy).2 hyC, Function.update_self γ (constCantor true) y⟩⟩
    · rintro ⟨x, hxB, ⟨hxY, hxf⟩ | ⟨hxC, hxt⟩⟩
      · have hxf_mem : x ∈ sliceVal γ (constCantor false) B := by
          change Function.update x γ (constCantor false) ∈ B
          have hupd : Function.update x γ (constCantor false) = x :=
            Function.update_eq_self_iff.2 hxf.symm
          rw [hupd]
          exact hxB
        have hfpos : 0 < νγ (sliceVal γ (constCantor false) B) :=
          (hνγ.support _ hBf).2 ⟨x, hxf_mem, hxY⟩
        dsimp only [succNu_kunen]
        linarith
      · have hxt_mem : x ∈ sliceVal γ (constCantor true) B := by
          change Function.update x γ (constCantor true) ∈ B
          have hupd : Function.update x γ (constCantor true) = x :=
            Function.update_eq_self_iff.2 hxt.symm
          rw [hupd]
          exact hxB
        have htpos : 0 < outerMeasure γ νγ (sliceVal γ (constCantor true) B ∩ Cγ) :=
          hCsupp (sliceVal γ (constCantor true) B) hBt ⟨x, hxt_mem, hxC⟩
        dsimp only [succNu_kunen]
        linarith

private theorem succNu_kunen_extends {γ : StageOrd} {Yγ Cγ : Set Ambient} {νγ : Set Ambient → ℝ}
    (hνγ : IsContentBelow γ Yγ νγ) (hCc : IsClosed Cγ) (hCsat : SatBelow γ Cγ)
    {B : Set Ambient} (hB : IsClopenBelow γ B) :
    succNu_kunen γ νγ Cγ B = νγ B := by
  dsimp only [succNu_kunen]
  rw [sliceVal_eq_self (constCantor false) hB.2, sliceVal_eq_self (constCantor true) hB.2]
  have h1 := outerMeasure_sdiff_add_inter_closed hνγ hB hCc hCsat
  linarith

/-- Fedorchuk successor space: replace the `pγ`-fibre by a Cantor set via `gγ`. -/
private def succY_fed (γ : StageOrd) (Yγ : Set Ambient) (pγ : Ambient) (gγ : Ambient → Cantor) :
    Set Ambient :=
  Yγ ∩ {x : Ambient | Agree γ x pγ ∨ x γ = gγ x}

/-- Graph preimage of `W` off the `pγ`-fibre under the splitting map `gγ`. -/
private def fedPreimage (γ : StageOrd) (pγ : Ambient) (gγ : Ambient → Cantor) (W : Set Ambient) :
    Set Ambient :=
  {x : Ambient | ¬ Agree γ x pγ ∧ Function.update x γ (gγ x) ∈ W}

/-- Fedorchuk successor content: push forward `outerMeasure γ νγ` along `x ↦ update x γ (gγ x)`. -/
private def succNu_fed (γ : StageOrd) (νγ : Set Ambient → ℝ) (pγ : Ambient) (gγ : Ambient → Cantor)
    (W : Set Ambient) : ℝ :=
  outerMeasure γ νγ (fedPreimage γ pγ gγ W)

private theorem isClosed_succY_fed {γ : StageOrd} {Yγ : Set Ambient} {pγ : Ambient}
    {gγ : Ambient → Cantor} (hY : IsClosed Yγ)
    (hg_loc : ∀ x, ¬ Agree γ x pγ → ∃ U, IsOpen U ∧ SatBelow γ U ∧ x ∈ U ∧ ∀ y ∈ U, gγ y = gγ x) :
    IsClosed (succY_fed γ Yγ pγ gγ) := by
  refine hY.inter ?_
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [mem_compl_iff, mem_ofPred_eq, not_or] at hx
  obtain ⟨hnotAg, hne⟩ := hx
  obtain ⟨U, hUo, _, hxU, hUconst⟩ := hg_loc x hnotAg
  let W' : Set Ambient :=
    U ∩ {y : Ambient | ¬ Agree γ y pγ} ∩ (fun y : Ambient ↦ y γ) ⁻¹' {gγ x}ᶜ
  refine ⟨W', ?_, ?_, ?_⟩
  · intro y ⟨⟨hyU, hyNot⟩, hyNe⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_or]
    refine ⟨hyNot, ?_⟩
    rw [hUconst y hyU]
    exact hyNe
  · exact (hUo.inter (isClosed_agree γ pγ).isOpen_compl).inter
      (isClosed_singleton.isOpen_compl.preimage (continuous_apply γ))
  · exact ⟨⟨hxU, hnotAg⟩, hne⟩

private theorem satBelow_succY_fed {γ : StageOrd} {Yγ : Set Ambient} {pγ : Ambient}
    {gγ : Ambient → Cantor} (hY : SatBelow γ Yγ)
    (hg_sat : ∀ x y, Agree γ x y → gγ x = gγ y) :
    SatBelow (Order.succ γ) (succY_fed γ Yγ pγ gγ) := by
  intro x y hxy
  have hxyγ : Agree γ x y := agree_mono (Order.le_succ γ) hxy
  have h1 : Agree γ x pγ ↔ Agree γ y pγ :=
    ⟨fun h ↦ agree_trans (agree_symm hxyγ) h, fun h ↦ agree_trans hxyγ h⟩
  have h2 : x γ = gγ x ↔ y γ = gγ y := by
    rw [hxy γ (Order.lt_succ γ), hg_sat x y hxyγ]
  exact and_congr (hY hxyγ) (or_congr h1 h2)

private theorem isOpen_fedPreimage {γ : StageOrd} {pγ : Ambient} {gγ : Ambient → Cantor}
    (hg_loc : ∀ x, ¬ Agree γ x pγ → ∃ U, IsOpen U ∧ SatBelow γ U ∧ x ∈ U ∧ ∀ y ∈ U, gγ y = gγ x)
    {W : Set Ambient} (hWo : IsOpen W) :
    IsOpen (fedPreimage γ pγ gγ W) := by
  rw [isOpen_iff_forall_mem_open]
  intro x ⟨hxne, hxW⟩
  obtain ⟨U, hUo, _, hxU, hUconst⟩ := hg_loc x hxne
  let V : Set Ambient := U ∩ {y : Ambient | ¬ Agree γ y pγ} ∩ sliceVal γ (gγ x) W
  refine ⟨V, ?_, ?_, ?_⟩
  · rintro y ⟨⟨hyU, hyne⟩, hyW⟩
    refine ⟨hyne, ?_⟩
    change Function.update y γ (gγ y) ∈ W
    rw [hUconst y hyU]
    exact hyW
  · exact (hUo.inter (isClosed_agree γ pγ).isOpen_compl).inter
      (hWo.preimage (continuous_updateCoord γ (gγ x)))
  · exact ⟨⟨hxU, hxne⟩, hxW⟩

private theorem satBelow_fedPreimage {γ : StageOrd} {pγ : Ambient} {gγ : Ambient → Cantor}
    (hg_sat : ∀ x y, Agree γ x y → gγ x = gγ y)
    {W : Set Ambient} (hWsat : SatBelow (Order.succ γ) W) :
    SatBelow γ (fedPreimage γ pγ gγ W) := by
  intro x y hxy
  have h1 : ¬ Agree γ x pγ ↔ ¬ Agree γ y pγ :=
    not_congr ⟨fun h ↦ agree_trans (agree_symm hxy) h, fun h ↦ agree_trans hxy h⟩
  have h2 : Function.update x γ (gγ x) ∈ W ↔ Function.update y γ (gγ y) ∈ W := by
    apply hWsat
    intro ξ hξ
    rcases eq_or_lt_of_le (Order.le_of_lt_succ hξ) with rfl | hlt
    · simp only [hg_sat x y hxy, update_self]
    · simp only [Function.update_of_ne (ne_of_lt hlt), hxy ξ hlt]
  exact and_congr h1 h2

private theorem succNu_fed_extends {γ : StageOrd} {Yγ : Set Ambient} {νγ : Set Ambient → ℝ}
    {pγ : Ambient} {gγ : Ambient → Cantor} (hνγ : IsContentBelow γ Yγ νγ)
    (hp_null : outerMeasure γ νγ {x : Ambient | Agree γ x pγ} = 0)
    {B : Set Ambient} (hB : IsClopenBelow γ B) :
    succNu_fed γ νγ pγ gγ B = νγ B := by
  have hEq : fedPreimage γ pγ gγ B = B \ {x : Ambient | Agree γ x pγ} := by
    ext x
    simp only [fedPreimage, Set.mem_sdiff, mem_ofPred_eq]
    have hupd : Agree γ (Function.update x γ (gγ x)) x :=
      fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
    rw [hB.2 hupd]
    tauto
  dsimp only [succNu_fed]
  rw [hEq]
  apply le_antisymm
  · rw [← outerMeasure_clopen hνγ hB]
    exact outerMeasure_mono hνγ sdiff_subset
  · rw [← outerMeasure_clopen hνγ hB]
    have hsub : B ⊆ (B \ {x : Ambient | Agree γ x pγ}) ∪ {x : Ambient | Agree γ x pγ} :=
      fun x hx ↦ by
        by_cases h : Agree γ x pγ
        · exact Or.inr h
        · exact Or.inl ⟨hx, h⟩
    have hle := (outerMeasure_mono hνγ hsub).trans (outerMeasure_union_le hνγ _ _)
    linarith

private theorem isContentBelow_succ_fed {γ : StageOrd} {Yγ : Set Ambient} {νγ : Set Ambient → ℝ}
    {pγ : Ambient} {gγ : Ambient → Cantor}
    (hYc : IsClosed Yγ) (hYsat : SatBelow γ Yγ) (hνγ : IsContentBelow γ Yγ νγ)
    (hp_null : outerMeasure γ νγ {x : Ambient | Agree γ x pγ} = 0)
    (hg_sat : ∀ x y, Agree γ x y → gγ x = gγ y)
    (hg_loc : ∀ x, ¬ Agree γ x pγ → ∃ U, IsOpen U ∧ SatBelow γ U ∧ x ∈ U ∧ ∀ y ∈ U, gγ y = gγ x)
    (hg_dense : ∀ k : ℕ, ∀ U : Set Ambient, IsOpen U → SatBelow γ U → pγ ∈ U →
      ∃ z ∈ U ∩ Yγ, ¬ Agree γ z pγ ∧ gγ z = denseCantor k) :
    IsContentBelow (Order.succ γ) (succY_fed γ Yγ pγ gγ) (succNu_fed γ νγ pγ gγ) where
  nonneg W _ := outerMeasure_nonneg hνγ _
  empty := by
    have hEq : fedPreimage γ pγ gγ ∅ = ∅ := by ext x; simp only [fedPreimage, mem_empty_iff_false,
        and_false, ofPred_false]
    dsimp only [succNu_fed]
    rw [hEq, outerMeasure_empty hνγ]
  univ := by
    rw [succNu_fed_extends hνγ hp_null (isClopenBelow_univ γ), hνγ.univ]
  add_disjoint W₁ W₂ hW₁ hW₂ hdisj := by
    have hun : fedPreimage γ pγ gγ (W₁ ∪ W₂) =
        fedPreimage γ pγ gγ W₁ ∪ fedPreimage γ pγ gγ W₂ := by
      ext x; simp only [fedPreimage, mem_union, mem_ofPred_eq]; tauto
    have hdj : Disjoint (fedPreimage γ pγ gγ W₁) (fedPreimage γ pγ gγ W₂) := by
      rw [disjoint_left]
      rintro x ⟨_, hx1⟩ ⟨_, hx2⟩
      exact disjoint_left.1 hdisj hx1 hx2
    dsimp only [succNu_fed]
    rw [hun]
    exact outerMeasure_union_open_eq hνγ
      (isOpen_fedPreimage hg_loc hW₁.1.isOpen) (satBelow_fedPreimage hg_sat hW₁.2)
      (isOpen_fedPreimage hg_loc hW₂.1.isOpen) (satBelow_fedPreimage hg_sat hW₂.2) hdj
  support W hW := by
    have hpreO : IsOpen (fedPreimage γ pγ gγ W) := isOpen_fedPreimage hg_loc hW.1.isOpen
    have hpreSat : SatBelow γ (fedPreimage γ pγ gγ W) := satBelow_fedPreimage hg_sat hW.2
    constructor
    · intro hpos
      dsimp only [succNu_fed] at hpos
      have hne : (fedPreimage γ pγ gγ W ∩ Yγ).Nonempty := by
        by_contra hemp
        rw [not_nonempty_iff_eq_empty] at hemp
        have hsub : fedPreimage γ pγ gγ W ⊆ Yγᶜ := fun x hx hxY ↦ by
          have : x ∈ fedPreimage γ pγ gγ W ∩ Yγ := ⟨hx, hxY⟩
          rw [hemp] at this
          exact this
        have hle := (outerMeasure_mono hνγ hsub).trans_eq
          (outerMeasure_compl_support_eq_zero hYc hYsat hνγ)
        linarith
      obtain ⟨x, ⟨_, hxW⟩, hxY⟩ := hne
      let z : Ambient := Function.update x γ (gγ x)
      have hzx : Agree γ z x := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      refine ⟨z, hxW, (hYsat hzx).2 hxY, Or.inr ?_⟩
      dsimp only [z]
      rw [Function.update_self, hg_sat z x hzx]
    · rintro ⟨w, hwW, hwY, hwAg | hwg⟩
      · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hW.1.isOpen hW.2 hwW
        classical
        let F_lt : Finset (Iio γ × ℕ) :=
          F₀.attach.biUnion fun q ↦
            if h : q.val.1.val < γ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
        let F_eq : Finset ℕ :=
          F₀.attach.biUnion fun q ↦ if q.val.1.val = γ then {q.val.2} else ∅
        let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
        let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w γ n}
        have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
        have hU_lt_sat : SatBelow γ U_lt := satBelow_cyl F_lt w
        have hpU_lt : pγ ∈ U_lt := (hU_lt_sat (agree_symm hwAg)).2 (fun _ _ ↦ rfl)
        have hV_eq_o : IsOpen V_eq := by
          have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w γ n} := by
            ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
          rw [hEq]
          exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
        obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
          ⟨w γ, fun _ _ ↦ rfl⟩
        obtain ⟨z, ⟨hzU, hzY⟩, hzne, hzg⟩ := hg_dense k U_lt hU_lt_o hU_lt_sat hpU_lt
        have hzPre : z ∈ fedPreimage γ pγ gγ W := by
          refine ⟨hzne, hF₀ fun q hq ↦ ?_⟩
          rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
          · have hmem : q.2 ∈ F_eq := Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, by
              simp only [hqeq, ↓reduceIte, Finset.mem_singleton]⟩
            rw [hqeq, Function.update_self, hzg]
            exact hkV q.2 hmem
          · rw [Function.update_of_ne (ne_of_lt hqlt)]
            exact hzU (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
              ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
        obtain ⟨n, hzn, hnsub⟩ := exists_basisBelow_subset hpreO hpreSat hzPre
        have hpos : 0 < νγ (basisBelow γ n) :=
          (hνγ.support _ (isClopenBelow_basisBelow γ n)).2 ⟨z, hzn, hzY⟩
        dsimp only [succNu_fed]
        calc (0 : ℝ) < νγ (basisBelow γ n) := hpos
          _ = outerMeasure γ νγ (basisBelow γ n) :=
              (outerMeasure_clopen hνγ (isClopenBelow_basisBelow γ n)).symm
          _ ≤ outerMeasure γ νγ (fedPreimage γ pγ gγ W) := outerMeasure_mono hνγ hnsub
      · by_cases hwAg : Agree γ w pγ
        · -- Same as the `Agree γ w pγ` branch above.
          obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hW.1.isOpen hW.2 hwW
          classical
          let F_lt : Finset (Iio γ × ℕ) :=
            F₀.attach.biUnion fun q ↦
              if h : q.val.1.val < γ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
          let F_eq : Finset ℕ :=
            F₀.attach.biUnion fun q ↦ if q.val.1.val = γ then {q.val.2} else ∅
          let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
          let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w γ n}
          have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
          have hU_lt_sat : SatBelow γ U_lt := satBelow_cyl F_lt w
          have hpU_lt : pγ ∈ U_lt := (hU_lt_sat (agree_symm hwAg)).2 (fun _ _ ↦ rfl)
          have hV_eq_o : IsOpen V_eq := by
            have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w γ n} := by
              ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
            rw [hEq]
            exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
          obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
            ⟨w γ, fun _ _ ↦ rfl⟩
          obtain ⟨z, ⟨hzU, hzY⟩, hzne, hzg⟩ := hg_dense k U_lt hU_lt_o hU_lt_sat hpU_lt
          have hzPre : z ∈ fedPreimage γ pγ gγ W := by
            refine ⟨hzne, hF₀ fun q hq ↦ ?_⟩
            rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
            · have hmem : q.2 ∈ F_eq := Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, by
                simp only [hqeq, ↓reduceIte, Finset.mem_singleton]⟩
              rw [hqeq, Function.update_self, hzg]
              exact hkV q.2 hmem
            · rw [Function.update_of_ne (ne_of_lt hqlt)]
              exact hzU (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
                ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
          obtain ⟨n, hzn, hnsub⟩ := exists_basisBelow_subset hpreO hpreSat hzPre
          have hpos : 0 < νγ (basisBelow γ n) :=
            (hνγ.support _ (isClopenBelow_basisBelow γ n)).2 ⟨z, hzn, hzY⟩
          dsimp only [succNu_fed]
          calc (0 : ℝ) < νγ (basisBelow γ n) := hpos
            _ = outerMeasure γ νγ (basisBelow γ n) :=
                (outerMeasure_clopen hνγ (isClopenBelow_basisBelow γ n)).symm
            _ ≤ outerMeasure γ νγ (fedPreimage γ pγ gγ W) := outerMeasure_mono hνγ hnsub
        · have hwPre : w ∈ fedPreimage γ pγ gγ W := by
            refine ⟨hwAg, ?_⟩
            have hupd : Function.update w γ (gγ w) = w :=
              Function.update_eq_self_iff.2 hwg.symm
            rw [hupd]
            exact hwW
          obtain ⟨n, hwn, hnsub⟩ := exists_basisBelow_subset hpreO hpreSat hwPre
          have hpos : 0 < νγ (basisBelow γ n) :=
            (hνγ.support _ (isClopenBelow_basisBelow γ n)).2 ⟨w, hwn, hwY⟩
          dsimp only [succNu_fed]
          calc (0 : ℝ) < νγ (basisBelow γ n) := hpos
            _ = outerMeasure γ νγ (basisBelow γ n) :=
                (outerMeasure_clopen hνγ (isClopenBelow_basisBelow γ n)).symm
            _ ≤ outerMeasure γ νγ (fedPreimage γ pγ gγ W) := outerMeasure_mono hνγ hnsub

/-! ### Proof-free locally constant splitting map at odd stages -/

/-- Task type at stage `α > ⊥`: Type 0 (`Unit`, denseness on `Y_α \ {p_α}`), Type 1 (`Bool × Iic α`,
diamond sealing), or Type 2 (`Iio α`, earlier split fibres). -/
private abbrev StageTask (α : StageOrd) : Type := Unit ⊕ (Bool × Iic α) ⊕ Iio α

private theorem countable_stageTask (α : StageOrd) : Countable (StageTask α × ℕ) := by
  let : Countable (Iic α) := (countable_Iic_stageOrd α).to_subtype
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  infer_instance

/-- Surjection enumerating `StageTask α × ℕ` infinitely often. -/
private def enumTasks (α : StageOrd) : ℕ → StageTask α × ℕ :=
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (), 0)⟩
  let e : ℕ → StageTask α × ℕ := Classical.choose (exists_surjective_nat (StageTask α × ℕ))
  fun r ↦ e (Nat.unpair r).1

private theorem enumTasks_infinite (α : StageOrd) (t : StageTask α × ℕ) (M : ℕ) :
    ∃ r ≥ M, enumTasks α r = t := by
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (), 0)⟩
  have hsurj : Surjective (Classical.choose (exists_surjective_nat (StageTask α × ℕ))) :=
    Classical.choose_spec (exists_surjective_nat (StageTask α × ℕ))
  obtain ⟨a, ha⟩ := hsurj t
  refine ⟨Nat.pair a M, Nat.right_le_pair a M, ?_⟩
  dsimp only [enumTasks]
  rw [Nat.unpair_pair, ha]

/-- Goal predicate for a clopen piece `O` serving `task` at stage `α > ⊥`. -/
private def TaskGoal (D : MFData) {α : StageOrd} (Yprev : Iic α → Set Ambient)
    (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (task : StageTask α) (O : Set Ambient) : Prop :=
  match task with
  | Sum.inl () =>
      ∃ z ∈ O ∩ Yα, ¬ Agree α z p
  | Sum.inr (Sum.inl (b, β)) =>
      ∃ x ∈ decodeSet D b β.val ∩ Yprev β,
        ¬ Agree β.val x p ∧ ∀ z ∈ Yα, Agree β.val z x → z ∈ O
  | Sum.inr (Sum.inr δ) =>
      ∃ z ∈ O ∩ Yα, Agree δ.val z (pprev δ) ∧ ¬ Agree α z p

/-- Data returned by one `ℕ`-step of the locally finite clopen construction at stage `α > ⊥`. -/
private structure StepPiece (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (r : ℕ) where
  set : Set Ambient
  valIdx : ℕ
  isClopen : IsClopen set
  sat : SatBelow α set
  subBase : set ⊆ cylBase α hα p r
  notMem : p ∉ set

/-- State for the `ℕ`-recursion building pairwise disjoint clopen pieces `O_r ⊆ cylBase r`. -/
private structure PieceRecState (α : StageOrd) (hα : ⊥ < α) (p : Ambient) (r : ℕ) where
  piece : StepPiece α hα p r
  cumUnion : Set Ambient
  cumClopen : IsClopen cumUnion
  cumSat : SatBelow α cumUnion
  cumNotMem : p ∉ cumUnion
  pieceSub : piece.set ⊆ cumUnion

/-- Proof-free choice of a clopen piece inside `cylBase α hα p N` serving `task` if possible. -/
private def choosePieceSet (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (task : StageTask α) (N : ℕ) : Set Ambient := by
  classical
  exact if h : ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα p N ∧ p ∉ O ∧
      TaskGoal D Yprev pprev Yα p task O then
    h.choose
  else ∅

private theorem choosePieceSet_props (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (task : StageTask α) (N : ℕ) :
    IsClopen (choosePieceSet D hα Yprev pprev Yα p task N) ∧
    SatBelow α (choosePieceSet D hα Yprev pprev Yα p task N) ∧
    choosePieceSet D hα Yprev pprev Yα p task N ⊆ cylBase α hα p N ∧
    p ∉ choosePieceSet D hα Yprev pprev Yα p task N := by
  classical
  dsimp only [choosePieceSet]
  split_ifs with h
  · exact ⟨h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1, h.choose_spec.2.2.2.1⟩
  · exact ⟨isClopen_empty, satBelow_empty α, empty_subset _, notMem_empty p⟩

private theorem choosePieceSet_goal (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (task : StageTask α) (N : ℕ)
    (hex : ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα p N ∧ p ∉ O ∧
      TaskGoal D Yprev pprev Yα p task O) :
    TaskGoal D Yprev pprev Yα p task (choosePieceSet D hα Yprev pprev Yα p task N) := by
  classical
  dsimp only [choosePieceSet]
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  exact hex.choose_spec.2.2.2.2

/-- One step of the `ℕ`-recursion for `PieceRecState`. -/
private def nextPieceState (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (r : ℕ) (prev : PieceRecState α hα p r) : PieceRecState α hα p (r + 1) :=
  let hsub : {y : Ambient | Agree α y p} ⊆ prev.cumUnionᶜ := fun _ hy hyU ↦
    prev.cumNotMem ((prev.cumSat hy).1 hyU)
  let hexN := exists_cylBase_subset_of_isOpen hα prev.cumClopen.isClosed.isOpen_compl hsub
  let N : ℕ := max (r + 1) (Classical.choose hexN)
  let tk := enumTasks α (r + 1)
  let O := choosePieceSet D hα Yprev pprev Yα p tk.1 N
  let hO := choosePieceSet_props D hα Yprev pprev Yα p tk.1 N
  let pc : StepPiece α hα p (r + 1) :=
    ⟨O, tk.2, hO.1, hO.2.1, hO.2.2.1.trans (cylBase_anti α hα p (le_max_left _ _)), hO.2.2.2⟩
  ⟨pc, prev.cumUnion ∪ O, prev.cumClopen.union hO.1,
    satBelow_union prev.cumSat hO.2.1,
    fun h ↦ h.elim prev.cumNotMem hO.2.2.2,
    subset_union_right⟩

/-- Full `ℕ`-recursion of `PieceRecState`. -/
private def pieceRec (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient) :
    ∀ r : ℕ, PieceRecState α hα p r :=
  Nat.rec
    (let tk := enumTasks α 0
     let O := choosePieceSet D hα Yprev pprev Yα p tk.1 0
     let hO := choosePieceSet_props D hα Yprev pprev Yα p tk.1 0
     ⟨⟨O, tk.2, hO.1, hO.2.1, hO.2.2.1, hO.2.2.2⟩,
       O, hO.1, hO.2.1, hO.2.2.2, Subset.rfl⟩)
    (nextPieceState D hα Yprev pprev Yα p)

private theorem pieceRec_cumUnion_mono (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {i j : ℕ} (hij : i ≤ j) :
    (pieceRec D hα Yprev pprev Yα p i).cumUnion ⊆ (pieceRec D hα Yprev pprev Yα p j).cumUnion := by
  induction hij with
  | refl => exact Subset.rfl
  | step _ ih => exact ih.trans subset_union_left

private theorem pieceRec_disjoint (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {i j : ℕ} (hij : i < j) :
    Disjoint (pieceRec D hα Yprev pprev Yα p i).piece.set
      (pieceRec D hα Yprev pprev Yα p j).piece.set := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_lt hij
  have hi_le : i ≤ i + r := Nat.le_add_right i r
  have hsub_i : (pieceRec D hα Yprev pprev Yα p i).piece.set ⊆
      (pieceRec D hα Yprev pprev Yα p (i + r)).cumUnion :=
    (pieceRec D hα Yprev pprev Yα p i).pieceSub.trans
      (pieceRec_cumUnion_mono D hα Yprev pprev Yα p hi_le)
  have hdisj : Disjoint (pieceRec D hα Yprev pprev Yα p (i + r)).cumUnion
      (pieceRec D hα Yprev pprev Yα p (i + r + 1)).piece.set := by
    dsimp only [pieceRec, nextPieceState]
    set prev := pieceRec D hα Yprev pprev Yα p (i + r)
    have hexN := exists_cylBase_subset_of_isOpen hα prev.cumClopen.isClosed.isOpen_compl
      (fun y hy hyU ↦ prev.cumNotMem ((prev.cumSat hy).1 hyU))
    have hNsub : cylBase α hα p (max (i + r + 1) (Classical.choose hexN)) ⊆ prev.cumUnionᶜ :=
      (cylBase_anti α hα p (le_max_right _ _)).trans (Classical.choose_spec hexN)
    have hOsub := (choosePieceSet_props D hα Yprev pprev Yα p
      (enumTasks α (i + r + 1)).1 (max (i + r + 1) (Classical.choose hexN))).2.2.1
    exact disjoint_left.2 fun y hyU hyO ↦ hNsub (hOsub hyO) hyU
  exact hdisj.mono_left hsub_i

/-- The stage-`α` splitting map `g_α : Ambient → Cantor` (`⊥ < α`). -/
private def stageMapPos (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (x : Ambient) : Cantor := by
  classical
  exact if h : ∃ r : ℕ, x ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set then
    denseCantor (pieceRec D hα Yprev pprev Yα p (Classical.choose h)).piece.valIdx
  else denseCantor 0

private theorem stageMapPos_eq_of_mem (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {r : ℕ} {x : Ambient} (hx : x ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set) :
    stageMapPos D hα Yprev pprev Yα p x =
      denseCantor (pieceRec D hα Yprev pprev Yα p r).piece.valIdx := by
  classical
  dsimp only [stageMapPos]
  have hex : ∃ s : ℕ, x ∈ (pieceRec D hα Yprev pprev Yα p s).piece.set := ⟨r, hx⟩
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  have huniq : Classical.choose hex = r := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact disjoint_left.1 (pieceRec_disjoint D hα Yprev pprev Yα p hlt)
        (Classical.choose_spec hex) hx
    · exact disjoint_left.1 (pieceRec_disjoint D hα Yprev pprev Yα p hgt)
        hx (Classical.choose_spec hex)
  rw [huniq]

private theorem stageMapPos_sat (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {x y : Ambient} (hxy : Agree α x y) :
    stageMapPos D hα Yprev pprev Yα p x = stageMapPos D hα Yprev pprev Yα p y := by
  classical
  by_cases hx : ∃ r : ℕ, x ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set
  · obtain ⟨r, hr⟩ := hx
    have hry : y ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set :=
      ((pieceRec D hα Yprev pprev Yα p r).piece.sat hxy).1 hr
    rw [stageMapPos_eq_of_mem D hα Yprev pprev Yα p hr,
      stageMapPos_eq_of_mem D hα Yprev pprev Yα p hry]
  · have hy : ¬ ∃ r : ℕ, y ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set := by
      rintro ⟨r, hr⟩
      exact hx ⟨r, ((pieceRec D hα Yprev pprev Yα p r).piece.sat hxy).2 hr⟩
    simp only [stageMapPos, dite_eq_right_of_eq_false (eq_false hx),
      dite_eq_right_of_eq_false (eq_false hy)]

private theorem pieceRec_mem_cumUnion (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {R : ℕ} {y : Ambient} (hy : y ∈ (pieceRec D hα Yprev pprev Yα p R).cumUnion) :
    ∃ r ≤ R, y ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set := by
  induction R with
  | zero => exact ⟨0, le_rfl, hy⟩
  | succ n ih =>
    rcases hy with hyPrev | hyNew
    · obtain ⟨r, hr, hyr⟩ := ih hyPrev
      exact ⟨r, Nat.le_succ_of_le hr, hyr⟩
    · exact ⟨n + 1, le_rfl, hyNew⟩

private theorem stageMapPos_locConst (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    {x : Ambient} (hxp : ¬ Agree α x p) :
    ∃ U : Set Ambient, IsOpen U ∧ SatBelow α U ∧ x ∈ U ∧
      ∀ y ∈ U, stageMapPos D hα Yprev pprev Yα p y = stageMapPos D hα Yprev pprev Yα p x := by
  classical
  by_cases hx : ∃ r : ℕ, x ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set
  · obtain ⟨r, hr⟩ := hx
    refine ⟨(pieceRec D hα Yprev pprev Yα p r).piece.set,
      (pieceRec D hα Yprev pprev Yα p r).piece.isClopen.isOpen,
      (pieceRec D hα Yprev pprev Yα p r).piece.sat, hr, fun y hy ↦ ?_⟩
    rw [stageMapPos_eq_of_mem D hα Yprev pprev Yα p hy,
      stageMapPos_eq_of_mem D hα Yprev pprev Yα p hr]
  · have hnotAll : ∃ R : ℕ, x ∉ cylBase α hα p R := by
      by_contra hall
      push Not at hall
      exact hxp ((agree_iff_forall_mem_cylBase α hα p x).2 hall)
    obtain ⟨R, hR⟩ := hnotAll
    let U : Set Ambient :=
      (cylBase α hα p R)ᶜ ∩ ((pieceRec D hα Yprev pprev Yα p R).cumUnion)ᶜ
    have hUo : IsOpen U :=
      (isClopen_cylBase α hα p R).isClosed.isOpen_compl.inter
        (pieceRec D hα Yprev pprev Yα p R).cumClopen.isClosed.isOpen_compl
    have hUsat : SatBelow α U :=
      satBelow_inter (satBelow_compl (satBelow_cylBase α hα p R))
        (satBelow_compl (pieceRec D hα Yprev pprev Yα p R).cumSat)
    have hxU : x ∈ U := ⟨hR, fun hxC ↦ by
      obtain ⟨r, _, hyr⟩ := pieceRec_mem_cumUnion D hα Yprev pprev Yα p hxC
      exact hx ⟨r, hyr⟩⟩
    refine ⟨U, hUo, hUsat, hxU, fun y hyU ↦ ?_⟩
    have hyNo : ¬ ∃ r : ℕ, y ∈ (pieceRec D hα Yprev pprev Yα p r).piece.set := by
      rintro ⟨r, hyr⟩
      rcases le_or_gt r R with hle | hgt
      · exact hyU.2 (pieceRec_cumUnion_mono D hα Yprev pprev Yα p hle
          ((pieceRec D hα Yprev pprev Yα p r).pieceSub hyr))
      · exact hyU.1 (cylBase_anti α hα p hgt.le
          ((pieceRec D hα Yprev pprev Yα p r).piece.subBase hyr))
    simp only [stageMapPos, dite_eq_right_of_eq_false (eq_false hyNo),
      dite_eq_right_of_eq_false (eq_false hx)]

/-- Whenever a task's goal is realizable at arbitrarily small basic neighbourhoods of `p`,
`stageMapPos` achieves that task's goal inside any open `SatBelow α` neighbourhood `U ∋ p` with
constant value `denseCantor k`. -/
private theorem stageMapPos_achieve (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    (Yprev : Iic α → Set Ambient) (pprev : Iio α → Ambient) (Yα : Set Ambient) (p : Ambient)
    (task : StageTask α) (k : ℕ)
    (hex : ∀ N : ℕ, ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα p N ∧ p ∉ O ∧
      TaskGoal D Yprev pprev Yα p task O)
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : p ∈ U) :
    ∃ O : Set Ambient,
      O ⊆ U ∧ (∀ z ∈ O, ¬ Agree α z p ∧ stageMapPos D hα Yprev pprev Yα p z = denseCantor k) ∧
      TaskGoal D Yprev pprev Yα p task O := by
  have hsub : {y : Ambient | Agree α y p} ⊆ U := fun y hy ↦ (hUsat hy).2 hpU
  obtain ⟨M, hM⟩ := exists_cylBase_subset_of_isOpen hα hUo hsub
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (task, k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have h1 : (enumTasks α (r' + 1)).1 = task := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  let O := (pieceRec D hα Yprev pprev Yα p (r' + 1)).piece.set
  refine ⟨O, ?_, ?_, ?_⟩
  · exact (pieceRec D hα Yprev pprev Yα p (r' + 1)).piece.subBase.trans
      ((cylBase_anti α hα p (by omega : M ≤ r' + 1)).trans hM)
  · intro z hzO
    refine ⟨fun hag ↦ (pieceRec D hα Yprev pprev Yα p (r' + 1)).piece.notMem
        (((pieceRec D hα Yprev pprev Yα p (r' + 1)).piece.sat hag).1 hzO), ?_⟩
    rw [stageMapPos_eq_of_mem D hα Yprev pprev Yα p hzO]
    change denseCantor (enumTasks α (r' + 1)).2 = denseCantor k
    rw [h2]
  · dsimp only [O, pieceRec, nextPieceState]
    set prev := pieceRec D hα Yprev pprev Yα p r'
    set N := max (r' + 1) (Classical.choose (exists_cylBase_subset_of_isOpen hα
      prev.cumClopen.isClosed.isOpen_compl
      (fun y hy hyU ↦ prev.cumNotMem ((prev.cumSat hy).1 hyU))))
    rw [← h1]
    exact choosePieceSet_goal D hα Yprev pprev Yα p (enumTasks α (r' + 1)).1 N (h1.symm ▸ hex N)

/-! ### Transfinite recursion of the interleaved Kunen–Fedorchuk system -/

/-- State produced at each stage `α : StageOrd`. -/
private structure StageState where
  Y : Set Ambient
  ν : Set Ambient → ℝ
  C : Set Ambient
  p : Ambient
  g : Ambient → Cantor

/-- Choose the Kunen splitting subset `C ⊆ Y \ N` at stage `α`. -/
private def chooseKunenSplit (α : StageOrd) (Y : Set Ambient) (ν : Set Ambient → ℝ)
    (N : Set Ambient) : Set Ambient := by
  classical
  exact if h : ∃ C : Set Ambient,
      IsClosed C ∧ SatBelow α C ∧ C ⊆ Y \ N ∧ 0 < outerMeasure α ν C ∧
      ∀ B, IsClopenBelow α B → (B ∩ C).Nonempty → 0 < outerMeasure α ν (B ∩ C) then
    h.choose
  else ∅

/-- Choose the Fedorchuk split point `p ∈ Yα` following `D.sched α`. -/
private def chooseSplitPt (D : MFData) (α : StageOrd) (Yα : Set Ambient) : Ambient := by
  classical
  let β := (D.sched α).1
  let q := D.enumProj β (D.sched α).2
  exact if h : ∃ x ∈ Yα, proj β x = q then
    h.choose
  else if hne : Yα.Nonempty then
    hne.some
  else fun _ _ ↦ false

/-- Helper computing `(Y α, ν α)` from earlier stage states `rec`. -/
private def stagePair (α : StageOrd) (rec : ∀ β, β < α → StageState) :
    Set Ambient × (Set Ambient → ℝ) :=
  open Classical in
  if α = ⊥ then
    (Set.univ, trivialContent)
  else if α = Order.succ ⊥ then
    (Set.univ, fairCoinContent)
  else if hsucc : ∃ γ : StageOrd, α = Order.succ γ then
    let γ := hsucc.choose
    have hγα : γ < α := hsucc.choose_spec ▸ Order.lt_succ γ
    let st := rec γ hγα
    if stageParity γ = false then
      (succY_kunen γ st.Y st.C, succNu_kunen γ st.ν st.C)
    else
      (succY_fed γ st.Y st.p st.g, succNu_fed γ st.ν st.p st.g)
  else
    let Ylim : Set Ambient := ⋂ β : Iio α, (rec β.val β.property).Y
    let νlim : Set Ambient → ℝ := fun B ↦
      if h : ∃ β : Iio α, IsClopenBelow β.val B then
        (rec h.choose.val h.choose.property).ν B
      else 0
    (Ylim, νlim)

/-- Well-founded recursion building `stage D α : StageState` along `StageOrd`. -/
private def stage (D : MFData) : StageOrd → StageState :=
  open Classical in
  wellFounded_lt.fix fun α rec ↦
    let pair := stagePair α rec
    let N : Set Ambient :=
      (⋃ β : Iio α, {x : Ambient | x ⊥ = D.enumC β.val}) ∪
      (⋃ δ : Iio α, if stageParity δ.val = true then
        {x : Ambient | x ⊥ = (rec δ.val δ.property).p ⊥} else ∅)
    let C := chooseKunenSplit α pair.1 pair.2 N
    let p := chooseSplitPt D α pair.1
    let g : Ambient → Cantor :=
      if hα : ⊥ < α then
        let Yprev : Iic α → Set Ambient := fun β ↦
          if hlt : β.val < α then (rec β.val hlt).Y else pair.1
        let pprev : Iio α → Ambient := fun δ ↦ (rec δ.val δ.property).p
        stageMapPos D hα Yprev pprev pair.1 p
      else fun _ ↦ denseCantor 0
    ⟨pair.1, pair.2, C, p, g⟩

private abbrev stageY (D : MFData) (α : StageOrd) : Set Ambient := (stage D α).Y
private abbrev stageNu (D : MFData) (α : StageOrd) : Set Ambient → ℝ := (stage D α).ν
private abbrev stageC (D : MFData) (α : StageOrd) : Set Ambient := (stage D α).C
private abbrev stageP (D : MFData) (α : StageOrd) : Ambient := (stage D α).p
private abbrev stageG (D : MFData) (α : StageOrd) : Ambient → Cantor := (stage D α).g

/-- The countable union of base Cantor fibres avoided by `stageC D α`. -/
private def nullSet (D : MFData) (α : StageOrd) : Set Ambient :=
  (⋃ β : Iio α, {x : Ambient | x ⊥ = D.enumC β.val}) ∪
  (⋃ δ : Iio α, if stageParity δ.val = true then
    {x : Ambient | x ⊥ = stageP D δ.val ⊥} else ∅)

private theorem stageY_eq_pair (D : MFData) (α : StageOrd) :
    stageY D α = (stagePair α (fun β _ ↦ stage D β)).1 := by
  dsimp only [stageY]
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  rfl

private theorem stageNu_eq_pair (D : MFData) (α : StageOrd) :
    stageNu D α = (stagePair α (fun β _ ↦ stage D β)).2 := by
  dsimp only [stageNu]
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  rfl

private theorem stageY_bot (D : MFData) : stageY D ⊥ = Set.univ := by
  rw [stageY_eq_pair]; simp only [stagePair, ↓reduceIte]

private theorem stageNu_bot (D : MFData) : stageNu D ⊥ = trivialContent := by
  rw [stageNu_eq_pair]; simp only [stagePair, ↓reduceIte]

private theorem stageY_succ_bot (D : MFData) : stageY D (Order.succ ⊥) = Set.univ := by
  have h0 : Order.succ (⊥ : StageOrd) ≠ ⊥ := (Order.lt_succ ⊥).ne_bot
  rw [stageY_eq_pair]; simp only [stagePair, h0, ↓reduceIte]

private theorem stageNu_succ_bot (D : MFData) : stageNu D (Order.succ ⊥) = fairCoinContent := by
  have h0 : Order.succ (⊥ : StageOrd) ≠ ⊥ := (Order.lt_succ ⊥).ne_bot
  rw [stageNu_eq_pair]; simp only [stagePair, h0, ↓reduceIte]

private theorem stageY_succ_kunen (D : MFData) {γ : StageOrd} (hγ : ⊥ < γ)
    (hpar : stageParity γ = false) :
    stageY D (Order.succ γ) = succY_kunen γ (stageY D γ) (stageC D γ) := by
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have h1 : Order.succ γ ≠ Order.succ ⊥ := fun h ↦ hγ.ne' (Order.succ_injective h)
  have hsucc : ∃ δ : StageOrd, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  rw [stageY_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  rw [hδ, hpar]; simp only [↓reduceIte]

private theorem stageNu_succ_kunen (D : MFData) {γ : StageOrd} (hγ : ⊥ < γ)
    (hpar : stageParity γ = false) :
    stageNu D (Order.succ γ) = succNu_kunen γ (stageNu D γ) (stageC D γ) := by
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have h1 : Order.succ γ ≠ Order.succ ⊥ := fun h ↦ hγ.ne' (Order.succ_injective h)
  have hsucc : ∃ δ : StageOrd, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  rw [stageNu_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  rw [hδ, hpar]; simp only [↓reduceIte]

private theorem stageY_succ_fed (D : MFData) {γ : StageOrd} (hpar : stageParity γ = true) :
    stageY D (Order.succ γ) = succY_fed γ (stageY D γ) (stageP D γ) (stageG D γ) := by
  have hγ : ⊥ < γ := bot_lt_of_stageParity_true hpar
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have h1 : Order.succ γ ≠ Order.succ ⊥ := fun h ↦ hγ.ne' (Order.succ_injective h)
  have hsucc : ∃ δ : StageOrd, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  rw [stageY_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  rw [hδ, hpar]; simp only [Bool.true_eq_false, ↓reduceIte]

private theorem stageNu_succ_fed (D : MFData) {γ : StageOrd} (hpar : stageParity γ = true) :
    stageNu D (Order.succ γ) = succNu_fed γ (stageNu D γ) (stageP D γ) (stageG D γ) := by
  have hγ : ⊥ < γ := bot_lt_of_stageParity_true hpar
  have h0 : Order.succ γ ≠ ⊥ := (Order.lt_succ γ).ne_bot
  have h1 : Order.succ γ ≠ Order.succ ⊥ := fun h ↦ hγ.ne' (Order.succ_injective h)
  have hsucc : ∃ δ : StageOrd, Order.succ γ = Order.succ δ := ⟨γ, rfl⟩
  have hδ : hsucc.choose = γ := Order.succ_injective hsucc.choose_spec.symm
  rw [stageNu_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_left_of_eq_true (eq_true hsucc)]
  rw [hδ, hpar]; simp only [Bool.true_eq_false, ↓reduceIte]

private theorem stageY_limit (D : MFData) {lam : StageOrd} (hlim : IsSuccLimit lam) :
    stageY D lam = ⋂ β : Iio lam, stageY D β.val := by
  have h0 : lam ≠ ⊥ := hlim.bot_lt.ne'
  have h1 : lam ≠ Order.succ ⊥ := fun h ↦ Order.not_isSuccLimit_succ ⊥ (h ▸ hlim)
  have hns : ¬ ∃ γ : StageOrd, lam = Order.succ γ := by
    rintro ⟨γ, rfl⟩
    exact Order.not_isSuccLimit_succ γ hlim
  rw [stageY_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_right_of_eq_false (eq_false hns)]

private theorem stageNu_limit (D : MFData) {lam : StageOrd} (hlim : IsSuccLimit lam)
    (B : Set Ambient) :
    stageNu D lam B =
      open Classical in
      if h : ∃ β : Iio lam, IsClopenBelow β.val B then stageNu D h.choose.val B else 0 := by
  have h0 : lam ≠ ⊥ := hlim.bot_lt.ne'
  have h1 : lam ≠ Order.succ ⊥ := fun h ↦ Order.not_isSuccLimit_succ ⊥ (h ▸ hlim)
  have hns : ¬ ∃ γ : StageOrd, lam = Order.succ γ := by
    rintro ⟨γ, rfl⟩
    exact Order.not_isSuccLimit_succ γ hlim
  rw [stageNu_eq_pair]
  dsimp only [stagePair]
  rw [ite_eq_right_iff.2 (fun h ↦ False.elim (h0 h)),
    ite_eq_right_iff.2 (fun h ↦ False.elim (h1 h)),
    dite_eq_right_of_eq_false (eq_false hns)]

private theorem stageC_eq (D : MFData) (α : StageOrd) :
    stageC D α = chooseKunenSplit α (stageY D α) (stageNu D α) (nullSet D α) := by
  rw [stageY_eq_pair, stageNu_eq_pair]
  dsimp only [stageC, nullSet]
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  rfl

private theorem stageP_eq (D : MFData) (α : StageOrd) :
    stageP D α = chooseSplitPt D α (stageY D α) := by
  rw [stageY_eq_pair]
  dsimp only [stageP]
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  rfl

private theorem stageG_eq_pos (D : MFData) {α : StageOrd} (hα : ⊥ < α) :
    stageG D α = stageMapPos D hα (fun β : Iic α ↦ stageY D β.val)
      (fun δ : Iio α ↦ stageP D δ.val) (stageY D α) (stageP D α) := by
  classical
  have hYprev : (fun β : Iic α ↦
      if hlt : β.val < α then stageY D β.val else (stagePair α (fun β _ ↦ stage D β)).1) =
      (fun β : Iic α ↦ stageY D β.val) := by
    funext β
    split_ifs with hlt
    · rfl
    · have hEq : β.val = α := le_antisymm β.property (not_lt.1 hlt)
      rw [hEq, stageY_eq_pair]
  dsimp only [stageG]
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  dsimp only
  rw [dite_eq_left_of_eq_true (eq_true hα)]
  change stageMapPos D hα
      (fun β : Iic α ↦ if hlt : β.val < α then stageY D β.val
        else (stagePair α (fun β _ ↦ stage D β)).1)
      (fun δ : Iio α ↦ stageP D δ.val)
      (stagePair α (fun β _ ↦ stage D β)).1
      (chooseSplitPt D α (stagePair α (fun β _ ↦ stage D β)).1) = _
  rw [hYprev, ← stageY_eq_pair D α, ← stageP_eq D α]

private theorem stageG_bot (D : MFData) : stageG D ⊥ = fun _ ↦ denseCantor 0 := by
  dsimp only [stageG, stage]
  rw [WellFounded.fix_eq]
  simp only [lt_self_iff_false, ↓reduceDIte]

/-! ### Master transfinite invariant -/

private structure StageInv (D : MFData) (α : StageOrd) : Prop where
  Y_closed : IsClosed (stageY D α)
  Y_sat : SatBelow α (stageY D α)
  nu_content : IsContentBelow α (stageY D α) (stageNu D α)
  Y_anti : ∀ β ≤ α, stageY D α ⊆ stageY D β
  Y_surj : ∀ β ≤ α, ∀ y ∈ stageY D β, ∃ x ∈ stageY D α, Agree β x y
  nu_extends : ∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B
  C_closed : IsClosed (stageC D α)
  C_sat : SatBelow α (stageC D α)
  C_sub : stageC D α ⊆ stageY D α \ nullSet D α
  C_supp : ∀ B, IsClopenBelow α B → (B ∩ stageC D α).Nonempty →
    0 < outerMeasure α (stageNu D α) (B ∩ stageC D α)
  C_nonempty : ⊥ < α → (stageC D α).Nonempty
  p_mem : stageP D α ∈ stageY D α
  g_sat : ∀ x y, Agree α x y → stageG D α x = stageG D α y
  g_locConst : ⊥ < α → ∀ x, ¬ Agree α x (stageP D α) →
    ∃ U, IsOpen U ∧ SatBelow α U ∧ x ∈ U ∧ ∀ y ∈ U, stageG D α y = stageG D α x
  g_dense_near_p : ⊥ < α → ∀ k : ℕ, ∀ U : Set Ambient,
    IsOpen U → SatBelow α U → stageP D α ∈ U →
    ∃ z ∈ U ∩ stageY D α, ¬ Agree α z (stageP D α) ∧ stageG D α z = denseCantor k

private theorem stageInv_base_step (D : MFData) (α : StageOrd)
    (ih : ∀ β < α, StageInv D β) :
    IsClosed (stageY D α) ∧
    SatBelow α (stageY D α) ∧
    IsContentBelow α (stageY D α) (stageNu D α) ∧
    (∀ β ≤ α, stageY D α ⊆ stageY D β) ∧
    (∀ β ≤ α, ∀ y ∈ stageY D β, ∃ x ∈ stageY D α, Agree β x y) ∧
    (∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B) := by
  by_cases h0 : α = ⊥
  · subst h0
    rw [stageY_bot, stageNu_bot]
    refine ⟨isClosed_univ, satBelow_univ ⊥, isContentBelow_trivialContent, ?_, ?_, ?_⟩
    · intro β hβ; rw [le_bot_iff.1 hβ, stageY_bot]
    · intro β hβ y _; exact ⟨y, trivial, agree_refl β y⟩
    · intro β hβ B _; rw [le_bot_iff.1 hβ, stageNu_bot]
  · by_cases h1 : α = Order.succ ⊥
    · subst h1
      rw [stageY_succ_bot, stageNu_succ_bot]
      refine ⟨isClosed_univ, satBelow_univ _, isContentBelow_fairCoinContent, ?_, ?_, ?_⟩
      · intro β hβ
        rcases hβ.eq_or_lt with rfl | hlt
        · rw [stageY_succ_bot]
        · rw [le_bot_iff.1 (Order.le_of_lt_succ hlt), stageY_bot]
      · intro β _ y _; exact ⟨y, trivial, agree_refl β y⟩
      · intro β hβ B hB
        rcases hβ.eq_or_lt with rfl | hlt
        · rw [stageNu_succ_bot]
        · rw [le_bot_iff.1 (Order.le_of_lt_succ hlt)] at hB ⊢
          rw [stageNu_bot]
          exact fairCoinContent_extends_trivial hB
    · by_cases hsucc : ∃ γ : StageOrd, α = Order.succ γ
      · rcases hsucc with ⟨γ, rfl⟩
        have hγpos : ⊥ < γ := lt_of_le_of_ne bot_le fun hEq ↦ h1 (hEq ▸ rfl)
        have hγ := ih γ (Order.lt_succ γ)
        by_cases hpar : stageParity γ = false
        · have hCY : stageC D γ ⊆ stageY D γ := hγ.C_sub.trans sdiff_subset
          rw [stageY_succ_kunen D hγpos hpar, stageNu_succ_kunen D hγpos hpar]
          refine ⟨isClosed_succY_kunen hγ.Y_closed hγ.C_closed,
            satBelow_succY_kunen hγ.Y_sat hγ.C_sat,
            isContentBelow_succ_kunen hγ.Y_sat hγ.nu_content hγ.C_closed hγ.C_sat hγ.C_supp,
            ?_, ?_, ?_⟩
          · intro β hβ
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ_kunen D hγpos hpar]
            · exact (succY_kunen_subset hCY).trans (hγ.Y_anti β (Order.le_of_lt_succ hlt))
          · intro β hβ y hy
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ_kunen D hγpos hpar] at hy
              exact ⟨y, hy, agree_refl _ y⟩
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              obtain ⟨z, hz, hzy⟩ := hγ.Y_surj β hβγ y hy
              let x : Ambient := Function.update z γ (constCantor false)
              have hxz : Agree γ x z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
              refine ⟨x, Or.inl ⟨(hγ.Y_sat hxz).2 hz, Function.update_self _ _ _⟩,
                agree_trans (agree_mono hβγ hxz) hzy⟩
          · intro β hβ B hB
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageNu_succ_kunen D hγpos hpar]
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              rw [succNu_kunen_extends hγ.nu_content hγ.C_closed hγ.C_sat
                (isClopenBelow_mono hβγ hB), hγ.nu_extends β hβγ B hB]
        · have hpart : stageParity γ = true := Bool.eq_true_of_not_eq_false hpar
          have hle1 : Order.succ (⊥ : StageOrd) ≤ γ := Order.succ_le_of_lt hγpos
          have hp_null : outerMeasure γ (stageNu D γ) {x : Ambient | Agree γ x (stageP D γ)} =
              0 := by
            have hsub : {x : Ambient | Agree γ x (stageP D γ)} ⊆
                {x : Ambient | x ⊥ = stageP D γ ⊥} := fun x hx ↦ hx ⊥ hγpos
            apply le_antisymm _ (outerMeasure_nonneg hγ.nu_content _)
            calc outerMeasure γ (stageNu D γ) {x : Ambient | Agree γ x (stageP D γ)}
                ≤ outerMeasure γ (stageNu D γ) {x : Ambient | x ⊥ = stageP D γ ⊥} :=
                  outerMeasure_mono hγ.nu_content hsub
              _ ≤ outerMeasure (Order.succ ⊥) (stageNu D (Order.succ ⊥))
                    {x : Ambient | x ⊥ = stageP D γ ⊥} :=
                  outerMeasure_le_of_extends hle1
                    (stageNu_succ_bot D ▸ isContentBelow_fairCoinContent) hγ.nu_content
                    (fun C hC ↦ hγ.nu_extends (Order.succ ⊥) hle1 C hC) _
              _ = 0 := by rw [stageNu_succ_bot]; exact outerMeasure_cantorFiber_eq_zero _
          rw [stageY_succ_fed D hpart, stageNu_succ_fed D hpart]
          refine ⟨isClosed_succY_fed hγ.Y_closed (hγ.g_locConst hγpos),
            satBelow_succY_fed hγ.Y_sat hγ.g_sat,
            isContentBelow_succ_fed hγ.Y_closed hγ.Y_sat hγ.nu_content hp_null hγ.g_sat
              (hγ.g_locConst hγpos) (hγ.g_dense_near_p hγpos),
            ?_, ?_, ?_⟩
          · intro β hβ
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ_fed D hpart]
            · exact inter_subset_left.trans (hγ.Y_anti β (Order.le_of_lt_succ hlt))
          · intro β hβ y hy
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageY_succ_fed D hpart] at hy
              exact ⟨y, hy, agree_refl _ y⟩
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              obtain ⟨z, hz, hzy⟩ := hγ.Y_surj β hβγ y hy
              let x : Ambient := Function.update z γ (stageG D γ z)
              have hxz : Agree γ x z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
              refine ⟨x, ⟨(hγ.Y_sat hxz).2 hz, Or.inr ?_⟩,
                agree_trans (agree_mono hβγ hxz) hzy⟩
              dsimp only [x]
              rw [Function.update_self, hγ.g_sat x z hxz]
          · intro β hβ B hB
            rcases hβ.eq_or_lt with rfl | hlt
            · rw [stageNu_succ_fed D hpart]
            · have hβγ : β ≤ γ := Order.le_of_lt_succ hlt
              rw [succNu_fed_extends hγ.nu_content hp_null (isClopenBelow_mono hβγ hB),
                hγ.nu_extends β hβγ B hB]
      · have hlim : IsSuccLimit α :=
          ⟨fun hmin ↦ h0 (le_antisymm (hmin bot_le) bot_le),
            fun γ hcov ↦ hsucc ⟨γ, hcov.succ_eq.symm⟩⟩
        have hYeq : stageY D α = ⋂ β : Iio α, stageY D β.val := stageY_limit D hlim
        have hYcl : IsClosed (stageY D α) :=
          hYeq ▸ isClosed_iInter fun β ↦ (ih β.val β.property).Y_closed
        have hYsat : SatBelow α (stageY D α) :=
          hYeq ▸ satBelow_iInter fun β ↦ satBelow_mono β.property.le (ih β.val β.property).Y_sat
        have hYanti : ∀ β ≤ α, stageY D α ⊆ stageY D β := by
          intro β hβ
          rcases hβ.eq_or_lt with rfl | hlt
          · exact Subset.rfl
          · rw [hYeq]
            exact iInter_subset (fun δ : Iio α ↦ stageY D δ.val) ⟨β, hlt⟩
        have hYsurj : ∀ β ≤ α, ∀ y ∈ stageY D β, ∃ x ∈ stageY D α, Agree β x y := by
          intro β hβ y hy
          rcases hβ.eq_or_lt with rfl | hlt
          · exact ⟨y, hy, agree_refl β y⟩
          · let K : Ico β α → Set Ambient := fun γ ↦
              stageY D γ.val ∩ {x : Ambient | Agree β x y}
            have hKclosed : ∀ γ : Ico β α, IsClosed (K γ) := fun γ ↦
              (ih γ.val γ.property.2).Y_closed.inter (isClosed_agree β y)
            have hKne : ∀ γ : Ico β α, (K γ).Nonempty := fun γ ↦ by
              obtain ⟨x, hx, hxy⟩ := (ih γ.val γ.property.2).Y_surj β γ.property.1 y hy
              exact ⟨x, hx, hxy⟩
            have hdir : Directed (· ⊇ ·) K := fun γ₁ γ₂ ↦
              ⟨⟨max γ₁.val γ₂.val, le_max_of_le_left γ₁.property.1,
                  max_lt γ₁.property.2 γ₂.property.2⟩,
                inter_subset_inter_left _ ((ih _ (max_lt γ₁.property.2 γ₂.property.2)).Y_anti
                  γ₁.val (le_max_left _ _)),
                inter_subset_inter_left _ ((ih _ (max_lt γ₁.property.2 γ₂.property.2)).Y_anti
                  γ₂.val (le_max_right _ _))⟩
            have : Nonempty (Ico β α) := ⟨⟨β, le_rfl, hlt⟩⟩
            obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
              K hdir hKne (fun γ ↦ (hKclosed γ).isCompact) hKclosed
            refine ⟨x, ?_, (mem_iInter.1 hx ⟨β, le_rfl, hlt⟩).2⟩
            rw [hYeq, mem_iInter]
            intro δ
            rcases le_total β δ.val with hβδ | hδβ
            · exact (mem_iInter.1 hx ⟨δ.val, hβδ, δ.property⟩).1
            · exact (ih β hlt).Y_anti δ.val hδβ (mem_iInter.1 hx ⟨β, le_rfl, hlt⟩).1
        have hnu_ext : ∀ β ≤ α, ∀ B, IsClopenBelow β B → stageNu D α B = stageNu D β B := by
          intro β hβ B hB
          rcases hβ.eq_or_lt with rfl | hlt
          · rfl
          · rw [stageNu_limit D hlim]
            have hex : ∃ δ : Iio α, IsClopenBelow δ.val B := ⟨⟨β, hlt⟩, hB⟩
            rw [dite_eq_left_of_eq_true (eq_true hex)]
            let δ := hex.choose
            have hδB : IsClopenBelow δ.val B := hex.choose_spec
            rcases le_total δ.val β with hδβ | hβδ
            · exact ((ih β hlt).nu_extends δ.val hδβ B hδB).symm
            · exact (ih δ.val δ.property).nu_extends β hβδ B hB
        have hnu_content : IsContentBelow α (stageY D α) (stageNu D α) := by
          refine ⟨?_, ?_, ?_, ?_, ?_⟩
          · intro B hB
            obtain ⟨β, hβα, hBβ⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB
            rw [hnu_ext β hβα.le B hBβ]
            exact (ih β hβα).nu_content.nonneg B hBβ
          · rw [hnu_ext ⊥ hlim.bot_lt.le ∅ (isClopenBelow_empty ⊥)]
            exact (ih ⊥ hlim.bot_lt).nu_content.empty
          · rw [hnu_ext ⊥ hlim.bot_lt.le Set.univ (isClopenBelow_univ ⊥)]
            exact (ih ⊥ hlim.bot_lt).nu_content.univ
          · intro B₁ B₂ hB₁ hB₂ hdisj
            obtain ⟨β₁, hβ₁, h1⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB₁
            obtain ⟨β₂, hβ₂, h2⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB₂
            let β := max β₁ β₂
            have hβα : β < α := max_lt hβ₁ hβ₂
            have h1' := isClopenBelow_mono (le_max_left β₁ β₂) h1
            have h2' := isClopenBelow_mono (le_max_right β₁ β₂) h2
            rw [hnu_ext β hβα.le (B₁ ∪ B₂) (isClopenBelow_union h1' h2'),
              hnu_ext β hβα.le B₁ h1', hnu_ext β hβα.le B₂ h2']
            exact (ih β hβα).nu_content.add_disjoint B₁ B₂ h1' h2' hdisj
          · intro B hB
            obtain ⟨β, hβα, hBβ⟩ := exists_lt_isClopenBelow_of_isSuccLimit hlim hB
            rw [hnu_ext β hβα.le B hBβ, (ih β hβα).nu_content.support B hBβ]
            constructor
            · rintro ⟨y, hyB, hyY⟩
              obtain ⟨x, hxY, hxy⟩ := hYsurj β hβα.le y hyY
              exact ⟨x, (hBβ.2 hxy).2 hyB, hxY⟩
            · rintro ⟨x, hxB, hxY⟩
              exact ⟨x, hxB, hYanti β hβα.le hxY⟩
        exact ⟨hYcl, hYsat, hnu_content, hYanti, hYsurj, hnu_ext⟩

private theorem stageInv_all (D : MFData) : ∀ α : StageOrd, StageInv D α := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rcases stageInv_base_step D α ih with ⟨hYcl, hYsat, hnu, hYanti, hYsurj, hnu_ext⟩
    have hYne : (stageY D α).Nonempty := by
      have hpos : 0 < stageNu D α Set.univ := by rw [hnu.univ]; norm_num
      obtain ⟨x, _, hxY⟩ := (hnu.support Set.univ (isClopenBelow_univ α)).1 hpos
      exact ⟨x, hxY⟩
    have hp_mem : stageP D α ∈ stageY D α := by
      classical
      rw [stageP_eq]
      dsimp only [chooseSplitPt]
      by_cases h1 : ∃ x ∈ stageY D α, proj (D.sched α).1 x = D.enumProj (D.sched α).1 (D.sched α).2
      · rw [dite_eq_left_of_eq_true (eq_true h1)]
        exact h1.choose_spec.1
      · rw [dite_eq_right_of_eq_false (eq_false h1), dite_eq_left_of_eq_true (eq_true hYne)]
        exact hYne.some_mem
    have hC_props :
        IsClosed (stageC D α) ∧ SatBelow α (stageC D α) ∧
        stageC D α ⊆ stageY D α \ nullSet D α ∧
        (∀ B, IsClopenBelow α B → (B ∩ stageC D α).Nonempty →
          0 < outerMeasure α (stageNu D α) (B ∩ stageC D α)) ∧
        (⊥ < α → (stageC D α).Nonempty) := by
      classical
      rw [stageC_eq]
      dsimp only [chooseKunenSplit]
      by_cases hpos : ⊥ < α
      · have hle1 : Order.succ (⊥ : StageOrd) ≤ α := Order.succ_le_of_lt hpos
        have hfiber_zero : ∀ c : Cantor,
            outerMeasure α (stageNu D α) {x : Ambient | x ⊥ = c} = 0 := fun c ↦ by
          apply le_antisymm _ (outerMeasure_nonneg hnu _)
          calc outerMeasure α (stageNu D α) {x : Ambient | x ⊥ = c}
              ≤ outerMeasure (Order.succ ⊥) (stageNu D (Order.succ ⊥))
                  {x : Ambient | x ⊥ = c} :=
                outerMeasure_le_of_extends hle1
                  (stageNu_succ_bot D ▸ isContentBelow_fairCoinContent) hnu
                  (fun C hC ↦ hnu_ext (Order.succ ⊥) hle1 C hC) _
            _ = 0 := by rw [stageNu_succ_bot]; exact outerMeasure_cantorFiber_eq_zero c
        have hNzero : outerMeasure α (stageNu D α) (nullSet D α) = 0 := by
          have : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
          have h1 : outerMeasure α (stageNu D α)
              (⋃ β : Iio α, {x : Ambient | x ⊥ = D.enumC β.val}) = 0 :=
            outerMeasure_iUnion_eq_zero hnu fun β ↦ hfiber_zero (D.enumC β.val)
          have h2 : outerMeasure α (stageNu D α)
              (⋃ δ : Iio α, if stageParity δ.val = true then
                {x : Ambient | x ⊥ = stageP D δ.val ⊥} else ∅) = 0 :=
            outerMeasure_iUnion_eq_zero hnu fun δ ↦ by
              split_ifs
              · exact hfiber_zero (stageP D δ.val ⊥)
              · exact outerMeasure_empty hnu
          apply le_antisymm _ (outerMeasure_nonneg hnu _)
          have hle := outerMeasure_union_le hnu
            (⋃ β : Iio α, {x : Ambient | x ⊥ = D.enumC β.val})
            (⋃ δ : Iio α, if stageParity δ.val = true then
              {x : Ambient | x ⊥ = stageP D δ.val ⊥} else ∅)
          change outerMeasure α (stageNu D α) (nullSet D α) ≤ _ at hle
          linarith
        have hex : ∃ C : Set Ambient,
            IsClosed C ∧ SatBelow α C ∧ C ⊆ stageY D α \ nullSet D α ∧
            0 < outerMeasure α (stageNu D α) C ∧
            ∀ B, IsClopenBelow α B → (B ∩ C).Nonempty →
              0 < outerMeasure α (stageNu D α) (B ∩ C) :=
          exists_support_subset hYcl hYsat hnu hNzero
        rw [dite_eq_left_of_eq_true (eq_true hex)]
        refine ⟨hex.choose_spec.1, hex.choose_spec.2.1, hex.choose_spec.2.2.1,
          hex.choose_spec.2.2.2.2, fun _ ↦ ?_⟩
        by_contra hemp
        rw [not_nonempty_iff_eq_empty] at hemp
        have hposC := hex.choose_spec.2.2.2.1
        rw [hemp, outerMeasure_empty hnu] at hposC
        exact lt_irrefl 0 hposC
      · split_ifs with hex
        · exact ⟨hex.choose_spec.1, hex.choose_spec.2.1, hex.choose_spec.2.2.1,
            hex.choose_spec.2.2.2.2, fun h ↦ (hpos h).elim⟩
        · exact ⟨isClosed_empty, satBelow_empty α, empty_subset _,
            fun _ _ ⟨_, _, hx⟩ ↦ hx.elim, fun h ↦ (hpos h).elim⟩
    have hg_sat : ∀ x y, Agree α x y → stageG D α x = stageG D α y := by
      by_cases hα : ⊥ < α
      · intro x y hxy
        rw [stageG_eq_pos D hα]
        exact stageMapPos_sat D hα _ _ _ _ hxy
      · have hαbot : α = ⊥ := le_antisymm (not_lt.1 hα) bot_le
        subst hαbot
        intro _ _ _
        rw [stageG_bot]
    have hg_loc : ⊥ < α → ∀ x, ¬ Agree α x (stageP D α) →
        ∃ U, IsOpen U ∧ SatBelow α U ∧ x ∈ U ∧ ∀ y ∈ U, stageG D α y = stageG D α x := by
      intro hα x hxp
      rw [stageG_eq_pos D hα]
      exact stageMapPos_locConst D hα _ _ _ _ hxp
    have hg_dense : ⊥ < α → ∀ k : ℕ, ∀ U : Set Ambient,
        IsOpen U → SatBelow α U → stageP D α ∈ U →
        ∃ z ∈ U ∩ stageY D α, ¬ Agree α z (stageP D α) ∧ stageG D α z = denseCantor k := by
      intro hα k U hUo hUsat hpU
      have hle1 : Order.succ (⊥ : StageOrd) ≤ α := Order.succ_le_of_lt hα
      have hp_null : outerMeasure α (stageNu D α) {x : Ambient | Agree α x (stageP D α)} = 0 := by
        have hsub : {x : Ambient | Agree α x (stageP D α)} ⊆
            {x : Ambient | x ⊥ = stageP D α ⊥} := fun x hx ↦ hx ⊥ hα
        apply le_antisymm _ (outerMeasure_nonneg hnu _)
        calc outerMeasure α (stageNu D α) {x : Ambient | Agree α x (stageP D α)}
            ≤ outerMeasure α (stageNu D α) {x : Ambient | x ⊥ = stageP D α ⊥} :=
              outerMeasure_mono hnu hsub
          _ ≤ outerMeasure (Order.succ ⊥) (stageNu D (Order.succ ⊥))
                {x : Ambient | x ⊥ = stageP D α ⊥} :=
              outerMeasure_le_of_extends hle1
                (stageNu_succ_bot D ▸ isContentBelow_fairCoinContent) hnu
                (fun C hC ↦ hnu_ext (Order.succ ⊥) hle1 C hC) _
          _ = 0 := by rw [stageNu_succ_bot]; exact outerMeasure_cantorFiber_eq_zero _
      have hexTask0 : ∀ N : ℕ, ∃ O : Set Ambient,
          IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα (stageP D α) N ∧ stageP D α ∉ O ∧
          TaskGoal D (fun β : Iic α ↦ stageY D β.val) (fun δ : Iio α ↦ stageP D δ.val)
            (stageY D α) (stageP D α) (Sum.inl ()) O := by
        intro N
        have hposN : 0 < stageNu D α (cylBase α hα (stageP D α) N) :=
          (hnu.support _ (isClopenBelow_cylBase α hα (stageP D α) N)).2
            ⟨stageP D α, mem_cylBase_self α hα (stageP D α) N, hp_mem⟩
        have hexz : ∃ z ∈ cylBase α hα (stageP D α) N ∩ stageY D α,
            ¬ Agree α z (stageP D α) := by
          by_contra hno
          push Not at hno
          have hsub : cylBase α hα (stageP D α) N ⊆
              {x : Ambient | Agree α x (stageP D α)} ∪ (stageY D α)ᶜ := fun x hx ↦ by
            by_cases hxY : x ∈ stageY D α
            · exact Or.inl (hno x ⟨hx, hxY⟩)
            · exact Or.inr hxY
          have hle := (outerMeasure_mono hnu hsub).trans (outerMeasure_union_le hnu _ _)
          rw [outerMeasure_clopen hnu (isClopenBelow_cylBase α hα (stageP D α) N),
            hp_null, outerMeasure_compl_support_eq_zero hYcl hYsat hnu] at hle
          linarith
        obtain ⟨z, ⟨hzN, hzY⟩, hzne⟩ := hexz
        have hWo : IsOpen
            (cylBase α hα (stageP D α) N ∩ {y : Ambient | ¬ Agree α y (stageP D α)}) :=
          (isClopen_cylBase α hα (stageP D α) N).isOpen.inter (isClosed_agree α _).isOpen_compl
        have hWsat : SatBelow α
            (cylBase α hα (stageP D α) N ∩ {y : Ambient | ¬ Agree α y (stageP D α)}) :=
          satBelow_inter (satBelow_cylBase α hα (stageP D α) N) (satBelow_not_agree α _)
        obtain ⟨Fz, hFz⟩ := exists_clopen_cyl_below hWo hWsat ⟨hzN, hzne⟩
        let O : Set Ambient := {y : Ambient | ∀ q ∈ Fz, y q.1.val q.2 = z q.1.val q.2}
        exact ⟨O, isClopen_cyl Fz z, satBelow_cyl Fz z, fun y hy ↦ (hFz hy).1,
          fun hpO ↦ (hFz hpO).2 (agree_refl α _), ⟨z, ⟨fun _ _ ↦ rfl, hzY⟩, hzne⟩⟩
      rw [stageG_eq_pos D hα]
      obtain ⟨O, hOU, hOg, ⟨z, ⟨hzO, hzY⟩, hzne⟩⟩ :=
        stageMapPos_achieve D hα (fun β : Iic α ↦ stageY D β.val)
          (fun δ : Iio α ↦ stageP D δ.val) (stageY D α) (stageP D α) (Sum.inl ()) k
          hexTask0 hUo hUsat hpU
      exact ⟨z, ⟨hOU hzO, hzY⟩, hzne, (hOg z hzO).2⟩
    exact ⟨hYcl, hYsat, hnu, hYanti, hYsurj, hnu_ext,
      hC_props.1, hC_props.2.1, hC_props.2.2.1, hC_props.2.2.2.1, hC_props.2.2.2.2,
      hp_mem, hg_sat, hg_loc, hg_dense⟩

/-! ### The inverse limit `XSet D` -/

/-- The inverse-limit closed subset `X ⊆ Ambient`. -/
private def XSet (D : MFData) : Set Ambient :=
  ⋂ α : StageOrd, stageY D α

private theorem isClosed_XSet (D : MFData) : IsClosed (XSet D) :=
  isClosed_iInter fun α ↦ (stageInv_all D α).Y_closed

private theorem XSet_subset_stageY (D : MFData) (α : StageOrd) : XSet D ⊆ stageY D α :=
  iInter_subset (stageY D) α

/-- Every point of `stageY D α` lifts to a point of `XSet D` agreeing below `α`. -/
private theorem XSet_surj (D : MFData) (α : StageOrd) {y : Ambient} (hy : y ∈ stageY D α) :
    ∃ x ∈ XSet D, Agree α x y := by
  let K : Ici α → Set Ambient := fun β ↦ stageY D β.val ∩ {x : Ambient | Agree α x y}
  have hKclosed : ∀ β : Ici α, IsClosed (K β) := fun β ↦
    (stageInv_all D β.val).Y_closed.inter (isClosed_agree α y)
  have hKne : ∀ β : Ici α, (K β).Nonempty := fun β ↦ by
    obtain ⟨x, hx, hxy⟩ := (stageInv_all D β.val).Y_surj α β.property y hy
    exact ⟨x, hx, hxy⟩
  have hdir : Directed (· ⊇ ·) K := fun β₁ β₂ ↦
    ⟨⟨max β₁.val β₂.val, mem_Ici.2 (le_max_of_le_left β₁.property)⟩,
      inter_subset_inter_left _ ((stageInv_all D _).Y_anti β₁.val (le_max_left _ _)),
      inter_subset_inter_left _ ((stageInv_all D _).Y_anti β₂.val (le_max_right _ _))⟩
  have : Nonempty (Ici α) := ⟨⟨α, mem_Ici.2 le_rfl⟩⟩
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKne
      (fun β ↦ (hKclosed β).isCompact) hKclosed
  refine ⟨x, mem_iInter.2 fun β ↦ ?_, (mem_iInter.1 hx ⟨α, mem_Ici.2 le_rfl⟩).2⟩
  rcases le_total α β with hαβ | hβα
  · exact (mem_iInter.1 hx ⟨β, mem_Ici.2 hαβ⟩).1
  · exact (stageInv_all D α).Y_anti β hβα (mem_iInter.1 hx ⟨α, mem_Ici.2 le_rfl⟩).1

/-- Every point of `stageY D β` is eventually split at some odd stage `α ≥ β`. -/
private theorem exists_split_above (D : MFData) {β : StageOrd} {y : Ambient}
    (hy : y ∈ stageY D β) :
    ∃ α ≥ β, stageParity α = true ∧ Agree β (stageP D α) y := by
  classical
  obtain ⟨γ, hγ⟩ := D.enumProj_surj β (proj β y)
  obtain ⟨α, hβα, hpar, hsched⟩ := D.sched_cofinal β γ β
  refine ⟨α, hβα.le, hpar, ?_⟩
  obtain ⟨x, hxY, hxy⟩ := (stageInv_all D α).Y_surj β hβα.le y hy
  have hxproj : proj β x = D.enumProj β γ :=
    (agree_iff_proj_eq.1 hxy).trans hγ.symm
  rw [stageP_eq, agree_iff_proj_eq]
  dsimp only [chooseSplitPt]
  rw [hsched]
  have hex : ∃ z ∈ stageY D α, proj β z = D.enumProj β γ := ⟨x, hxY, hxproj⟩
  rw [dite_eq_left_of_eq_true (eq_true hex)]
  exact hex.choose_spec.2.trans hγ

/-! ### No isolated points in split fibres, task specifications, and Master Closure Theorem -/

/-- A point `p` is an accumulation point of a set `S` in the `β`-projection. -/
private def IsAccBelow (β : StageOrd) (S : Set Ambient) (p : Ambient) : Prop :=
  ∀ U : Set Ambient, IsOpen U → SatBelow β U → p ∈ U →
    ∃ x ∈ U ∩ S, ¬ Agree β x p

/-- For every odd (Fedorchuk) stage `δ < β`, the `stageP D δ`-fibre inside `stageY D β` has no
isolated points in the `β`-projection. -/
private theorem no_isolated_in_split_fiber (D : MFData) {δ β : StageOrd}
    (hδpar : stageParity δ = true) (hδβ : δ < β) {z : Ambient}
    (hz : z ∈ stageY D β) (hzδ : Agree δ z (stageP D δ))
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow β U) (hzU : z ∈ U) :
    ∃ z' ∈ U ∩ stageY D β, Agree δ z' (stageP D δ) ∧ ¬ Agree β z' z := by
  have hδpos : ⊥ < δ := bot_lt_of_stageParity_true hδpar
  revert hδβ z hz hzδ U hUo hUsat hzU
  refine wellFounded_lt.induction
    (C := fun β ↦ δ < β → ∀ {z : Ambient}, z ∈ stageY D β → Agree δ z (stageP D δ) →
      ∀ {U : Set Ambient}, IsOpen U → SatBelow β U → z ∈ U →
      ∃ z' ∈ U ∩ stageY D β, Agree δ z' (stageP D δ) ∧ ¬ Agree β z' z) β
    fun β ih hδβ z hz hzδ U hUo hUsat hzU ↦ ?_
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
    obtain ⟨w, ⟨hwC, hwX⟩, hwδ, hwne⟩ :=
      ih μ hμβ hδμ ((stageInv_all D β).Y_anti μ hμβ.le hz) hzδ
        (isClopen_cyl F₀ z).isOpen hCsat (fun _ _ ↦ rfl)
    obtain ⟨z', hz'X, hz'w⟩ := (stageInv_all D β).Y_surj μ hμβ.le w hwX
    refine ⟨z', ⟨hF₀ ((hCsat hz'w).2 hwC), hz'X⟩,
      agree_trans (agree_mono hδμ.le hz'w) hwδ,
      fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono hμβ.le h))⟩
  · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδβ)
      ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
    have hex : ∃ γ, CovBy γ β := by
      by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
    obtain ⟨γ, hγβ⟩ := hex
    have hβeq : β = Order.succ γ := hγβ.succ_eq.symm
    subst hβeq
    have hδγ : δ ≤ γ := Order.le_of_lt_succ hδβ
    have hγpos : ⊥ < γ := lt_of_lt_of_le hδpos hδγ
    by_cases hpar : stageParity γ = false
    · -- Kunen stage: `δ < γ` and `z ∉ stageC D γ`, so `z γ = constCantor false`.
      have hδltγ : δ < γ := lt_of_le_of_ne hδγ fun hEq ↦ by
        rw [hEq, hpar] at hδpar
        exact Bool.false_ne_true hδpar
      have hz_null : z ∈ nullSet D γ := by
        right
        refine mem_iUnion.2 ⟨⟨δ, hδltγ⟩, ?_⟩
        rw [ite_eq_left_iff.2 (fun h ↦ False.elim (h hδpar))]
        exact hzδ ⊥ hδpos
      have hz_notC : z ∉ stageC D γ := fun hzC ↦ ((stageInv_all D γ).C_sub hzC).2 hz_null
      rw [stageY_succ_kunen D hγpos hpar] at hz
      have hzγ : z γ = constCantor false := by
        rcases hz with ⟨_, hzf⟩ | ⟨hzC, _⟩
        · exact hzf
        · exact (hz_notC hzC).elim
      obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
      classical
      let F₁ : Finset (Iio γ × ℕ) :=
        F₀.attach.biUnion fun p ↦
          if h : p.val.1.val < γ then {(⟨p.val.1.val, h⟩, p.val.2)} else ∅
      let W : Set Ambient := {y : Ambient | ∀ p ∈ F₁, y p.1.val p.2 = z p.1.val p.2}
      obtain ⟨w, ⟨hwW, hwX⟩, hwδ, hwne⟩ :=
        ih γ (Order.lt_succ γ) hδltγ
          ((stageInv_all D (Order.succ γ)).Y_anti γ (Order.le_succ γ)
            (stageY_succ_kunen D hγpos hpar ▸ hz))
          hzδ (isClopen_cyl F₁ z).isOpen (satBelow_cyl F₁ z) (fun _ _ ↦ rfl)
      let z' : Ambient := Function.update w γ (constCantor false)
      have hz'w : Agree γ z' w := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hz'X : z' ∈ stageY D (Order.succ γ) := by
        rw [stageY_succ_kunen D hγpos hpar]
        exact Or.inl ⟨((stageInv_all D γ).Y_sat hz'w).2 hwX, Function.update_self _ _ _⟩
      have hz'U : z' ∈ U := by
        apply hF₀
        intro p hp
        rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 p.1.property)) with hpeq | hplt
        · dsimp only [z']
          rw [hpeq, Function.update_self, hzγ]
        · rw [congrFun (hz'w p.1.val hplt) p.2]
          exact hwW (⟨p.1.val, hplt⟩, p.2) (Finset.mem_biUnion.2
            ⟨⟨p, hp⟩, Finset.mem_attach _ _, by simp [hplt]⟩)
      exact ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδltγ.le hz'w) hwδ,
        fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono (Order.le_succ γ) h))⟩
    · -- Fedorchuk stage.
      have hpart : stageParity γ = true := Bool.eq_true_of_not_eq_false hpar
      by_cases hzp : Agree γ z (stageP D γ)
      · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
        let n₀ : ℕ := F₀.sup Prod.snd + 1
        let c' : Cantor := Function.update (z γ) n₀ (!(z γ n₀))
        let z' : Ambient := Function.update z γ c'
        have hz'zγ : Agree γ z' z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
        have hz'X : z' ∈ stageY D (Order.succ γ) := by
          rw [stageY_succ_fed D hpart]
          exact ⟨((stageInv_all D γ).Y_sat hz'zγ).2
              ((stageInv_all D (Order.succ γ)).Y_anti γ (Order.le_succ γ) hz),
            Or.inl (agree_trans hz'zγ hzp)⟩
        have hz'U : z' ∈ U := by
          apply hF₀
          intro p hp
          rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 p.1.property)) with hpeq | hplt
          · have hne : p.2 ≠ n₀ := by
              have hle : p.2 ≤ F₀.sup Prod.snd := Finset.le_sup (f := Prod.snd) hp
              omega
            dsimp only [z', c']
            rw [hpeq, Function.update_self, Function.update_of_ne hne]
          · exact congrFun (hz'zγ p.1.val hplt) p.2
        refine ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδγ hz'zγ) hzδ, fun h ↦ ?_⟩
        have h1 : z' γ n₀ = z γ n₀ := congrFun (h γ (Order.lt_succ γ)) n₀
        dsimp only [z', c'] at h1
        rw [Function.update_self, Function.update_self] at h1
        exact Bool.not_ne_self (z γ n₀) h1
      · have hδltγ : δ < γ := lt_of_le_of_ne hδγ fun hEq ↦ by subst hEq; exact hzp hzδ
        obtain ⟨V, hVo, hVsat, hzV, hVconst⟩ := (stageInv_all D γ).g_locConst hγpos z hzp
        obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hzU
        classical
        let F₁ : Finset (Iio γ × ℕ) :=
          F₀.attach.biUnion fun p ↦
            if h : p.val.1.val < γ then {(⟨p.val.1.val, h⟩, p.val.2)} else ∅
        let W : Set Ambient :=
          V ∩ {y : Ambient | ¬ Agree γ y (stageP D γ)} ∩
            {y : Ambient | ∀ p ∈ F₁, y p.1.val p.2 = z p.1.val p.2}
        have hWo : IsOpen W :=
          (hVo.inter (isClosed_agree γ _).isOpen_compl).inter (isClopen_cyl F₁ z).isOpen
        have hWsat : SatBelow γ W :=
          satBelow_inter (satBelow_inter hVsat (satBelow_not_agree γ _)) (satBelow_cyl F₁ z)
        obtain ⟨w, ⟨hwW, hwX⟩, hwδ, hwne⟩ :=
          ih γ (Order.lt_succ γ) hδltγ
            ((stageInv_all D (Order.succ γ)).Y_anti γ (Order.le_succ γ) hz) hzδ
            hWo hWsat ⟨⟨hzV, hzp⟩, fun _ _ ↦ rfl⟩
        let z' : Ambient := Function.update w γ (stageG D γ w)
        have hz'w : Agree γ z' w := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
        have hz'X : z' ∈ stageY D (Order.succ γ) := by
          rw [stageY_succ_fed D hpart]
          refine ⟨((stageInv_all D γ).Y_sat hz'w).2 hwX, Or.inr ?_⟩
          dsimp only [z']
          rw [Function.update_self, (stageInv_all D γ).g_sat z' w hz'w]
        have hzγ_eq : z γ = stageG D γ z := by
          rw [stageY_succ_fed D hpart] at hz
          exact hz.2.resolve_left hzp
        have hz'U : z' ∈ U := by
          apply hF₀
          intro p hp
          rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 p.1.property)) with hpeq | hplt
          · dsimp only [z']
            rw [hpeq, Function.update_self, hVconst w hwW.1.1, hzγ_eq]
          · rw [congrFun (hz'w p.1.val hplt) p.2]
            exact hwW.2 (⟨p.1.val, hplt⟩, p.2) (Finset.mem_biUnion.2
              ⟨⟨p, hp⟩, Finset.mem_attach _ _, by simp [hplt]⟩)
        exact ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδltγ.le hz'w) hwδ,
          fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono (Order.le_succ γ) h))⟩

private theorem splitMap_spec1 (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    {b : Bool} {β : StageOrd} (hβα : β ≤ α)
    (hacc : IsAccBelow β (decodeSet D b β ∩ stageY D β) (stageP D α))
    (hsing : ∀ z ∈ stageY D α, Agree β z (stageP D α) → Agree α z (stageP D α))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : stageP D α ∈ U) :
    ∃ x ∈ decodeSet D b β ∩ stageY D β,
      ¬ Agree β x (stageP D α) ∧
      ∀ z ∈ stageY D α, Agree β z x →
        z ∈ U ∧ ¬ Agree α z (stageP D α) ∧ stageG D α z = denseCantor k := by
  classical
  have hex : ∀ N : ℕ, ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα (stageP D α) N ∧ stageP D α ∉ O ∧
      TaskGoal D (fun γ : Iic α ↦ stageY D γ.val) (fun δ : Iio α ↦ stageP D δ.val)
        (stageY D α) (stageP D α) (Sum.inr (Sum.inl (b, ⟨β, hβα⟩))) O := by
    intro N
    let K : Set Ambient := stageY D α ∩ (cylBase α hα (stageP D α) N)ᶜ
    have hKc : IsCompact K :=
      ((stageInv_all D α).Y_closed.inter
        (isClopen_cylBase α hα (stageP D α) N).isOpen.isClosed_compl).isCompact
    have hKdisj : ∀ z ∈ K, ¬ Agree β z (stageP D α) := fun z ⟨hzX, hzN⟩ hzp ↦
      hzN ((satBelow_cylBase α hα (stageP D α) N (hsing z hzX hzp)).2
        (mem_cylBase_self α hα (stageP D α) N))
    have hsep : ∀ z ∈ K, ∃ Fz : Finset (Iio β × ℕ),
        let Cz := {y : Ambient | ∀ q ∈ Fz, y q.1.val q.2 = z q.1.val q.2}
        z ∈ Cz ∧ stageP D α ∉ Cz := by
      intro z hzK
      have hne : ¬ Agree β z (stageP D α) := hKdisj z hzK
      unfold Agree at hne
      push Not at hne
      obtain ⟨ξ, hξβ, hξne⟩ := hne
      have hbit : ∃ n : ℕ, z ξ n ≠ stageP D α ξ n := by
        by_contra hall; push Not at hall; exact hξne (funext hall)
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
    have hWsat : SatBelow β W :=
      satBelow_compl (satBelow_iUnion fun z ↦ satBelow_iUnion fun _ ↦ satBelow_cyl _ z.val)
    have hpW : stageP D α ∈ W := by
      intro hpU'
      simp only [mem_iUnion] at hpU'
      rcases hpU' with ⟨z, _, hpz⟩
      exact (Classical.choose_spec (hsep z.val z.property)).2 hpz
    have hWsub : ∀ z ∈ W ∩ stageY D α, z ∈ cylBase α hα (stageP D α) N := by
      intro z ⟨hzW, hzX⟩
      by_contra hzN
      exact hzW (hs ⟨hzX, hzN⟩)
    obtain ⟨x, ⟨hxW, hxS⟩, hxne⟩ := hacc W hWo hWsat hpW
    have hWx : IsOpen (W ∩ {y : Ambient | ¬ Agree β y (stageP D α)}) :=
      hWo.inter (isClosed_agree β (stageP D α)).isOpen_compl
    have hWxsat : SatBelow β (W ∩ {y : Ambient | ¬ Agree β y (stageP D α)}) :=
      satBelow_inter hWsat (satBelow_not_agree β (stageP D α))
    obtain ⟨Fx, hFx⟩ := exists_clopen_cyl_below hWx hWxsat ⟨hxW, hxne⟩
    let Cx : Set Ambient := {y : Ambient | ∀ q ∈ Fx, y q.1.val q.2 = x q.1.val q.2}
    let O : Set Ambient := Cx ∩ cylBase α hα (stageP D α) N
    refine ⟨O, (isClopen_cyl Fx x).inter (isClopen_cylBase α hα (stageP D α) N),
      satBelow_inter (satBelow_mono hβα (satBelow_cyl Fx x))
        (satBelow_cylBase α hα (stageP D α) N),
      inter_subset_right,
      fun hpO ↦ (hFx hpO.1).2 (agree_refl β _),
      ⟨x, hxS, hxne, fun z hzX hzx ↦ ?_⟩⟩
    have hzCx : z ∈ Cx := (satBelow_cyl Fx x hzx).2 (fun _ _ ↦ rfl)
    exact ⟨hzCx, hWsub z ⟨(hFx hzCx).1, hzX⟩⟩
  rw [stageG_eq_pos D hα]
  obtain ⟨O, hOU, hOg, ⟨x, hxS, hxne, hxfib⟩⟩ :=
    stageMapPos_achieve D hα (fun γ : Iic α ↦ stageY D γ.val)
      (fun δ : Iio α ↦ stageP D δ.val) (stageY D α) (stageP D α)
      (Sum.inr (Sum.inl (b, ⟨β, hβα⟩))) k hex hUo hUsat hpU
  exact ⟨x, hxS, hxne, fun z hzX hzx ↦
    ⟨hOU (hxfib z hzX hzx), (hOg z (hxfib z hzX hzx)).1, (hOg z (hxfib z hzX hzx)).2⟩⟩

private theorem splitMap_spec2 (D : MFData) {α : StageOrd} (hα : ⊥ < α)
    {δ : StageOrd} (hδpar : stageParity δ = true) (hδα : δ < α)
    (hpδ : Agree δ (stageP D α) (stageP D δ))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : stageP D α ∈ U) :
    ∃ z ∈ U ∩ stageY D α,
      Agree δ z (stageP D δ) ∧ ¬ Agree α z (stageP D α) ∧ stageG D α z = denseCantor k := by
  have hex : ∀ N : ℕ, ∃ O : Set Ambient,
      IsClopen O ∧ SatBelow α O ∧ O ⊆ cylBase α hα (stageP D α) N ∧ stageP D α ∉ O ∧
      TaskGoal D (fun γ : Iic α ↦ stageY D γ.val) (fun δ' : Iio α ↦ stageP D δ'.val)
        (stageY D α) (stageP D α) (Sum.inr (Sum.inr ⟨δ, hδα⟩)) O := by
    intro N
    obtain ⟨z, ⟨hzN, hzX⟩, hzδ, hzne⟩ :=
      no_isolated_in_split_fiber D hδpar hδα (stageInv_all D α).p_mem hpδ
        (isClopen_cylBase α hα (stageP D α) N).isOpen
        (satBelow_cylBase α hα (stageP D α) N)
        (mem_cylBase_self α hα (stageP D α) N)
    have hWo : IsOpen (cylBase α hα (stageP D α) N ∩ {y : Ambient | ¬ Agree α y (stageP D α)}) :=
      (isClopen_cylBase α hα (stageP D α) N).isOpen.inter (isClosed_agree α _).isOpen_compl
    have hWsat : SatBelow α
        (cylBase α hα (stageP D α) N ∩ {y : Ambient | ¬ Agree α y (stageP D α)}) :=
      satBelow_inter (satBelow_cylBase α hα (stageP D α) N) (satBelow_not_agree α _)
    obtain ⟨Fz, hFz⟩ := exists_clopen_cyl_below hWo hWsat ⟨hzN, hzne⟩
    let O : Set Ambient := {y : Ambient | ∀ q ∈ Fz, y q.1.val q.2 = z q.1.val q.2}
    exact ⟨O, isClopen_cyl Fz z, satBelow_cyl Fz z, fun y hy ↦ (hFz hy).1,
      fun hpO ↦ (hFz hpO).2 (agree_refl α _), ⟨z, ⟨fun _ _ ↦ rfl, hzX⟩, hzδ, hzne⟩⟩
  rw [stageG_eq_pos D hα]
  obtain ⟨O, hOU, hOg, ⟨z, ⟨hzO, hzX⟩, hzδ, hzne⟩⟩ :=
    stageMapPos_achieve D hα (fun γ : Iic α ↦ stageY D γ.val)
      (fun δ' : Iio α ↦ stageP D δ'.val) (stageY D α) (stageP D α)
      (Sum.inr (Sum.inr ⟨δ, hδα⟩)) k hex hUo hUsat hpU
  exact ⟨z, ⟨hOU hzO, hzX⟩, hzδ, hzne, (hOg z hzO).2⟩

/-- If `y ⊥ = D.enumC τ` for some `τ < lam` and `α₀ ≥ lam` is the least odd stage whose split point
lies over `y`, then the `lam`-fibre of `y` in `stageY D α₀` is a singleton. -/
private theorem fiber_singleton_of_min_split (D : MFData) {lam α₀ : StageOrd}
    (hlampos : ⊥ < lam) {y : Ambient} (hyNull : ∃ τ < lam, y ⊥ = D.enumC τ)
    (hα₀_ge : lam ≤ α₀) (hα₀_ag : Agree lam (stageP D α₀) y)
    (hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ stageParity β = true ∧ Agree lam (stageP D β) y)) :
    ∀ z ∈ stageY D α₀, Agree lam z (stageP D α₀) → Agree α₀ z (stageP D α₀) := by
  have hsing_all : ∀ β ≤ α₀, lam ≤ β → ∀ z₁ ∈ stageY D β, ∀ z₂ ∈ stageY D β,
      Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂ := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ β ≤ α₀ → lam ≤ β → ∀ z₁ ∈ stageY D β, ∀ z₂ ∈ stageY D β,
        Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂) β
      fun β ih hβα₀ hlamβ z₁ hz₁ z₂ hz₂ h1 h2 ↦ ?_
    intro ξ hξβ
    rcases lt_or_ge ξ lam with hξlam | hlamξ
    · exact (h1 ξ hξlam).trans (h2 ξ hξlam).symm
    · have hξpos : ⊥ < ξ := lt_of_lt_of_le hlampos hlamξ
      have hξα₀ : ξ < α₀ := lt_of_lt_of_le hξβ hβα₀
      have hIH : Agree ξ z₁ z₂ :=
        ih ξ hξβ hξα₀.le hlamξ z₁ ((stageInv_all D β).Y_anti ξ hξβ.le hz₁)
          z₂ ((stageInv_all D β).Y_anti ξ hξβ.le hz₂) h1 h2
      have hz₁s : z₁ ∈ stageY D (Order.succ ξ) :=
        (stageInv_all D β).Y_anti (Order.succ ξ) (Order.succ_le_of_lt hξβ) hz₁
      have hz₂s : z₂ ∈ stageY D (Order.succ ξ) :=
        (stageInv_all D β).Y_anti (Order.succ ξ) (Order.succ_le_of_lt hξβ) hz₂
      by_cases hpar : stageParity ξ = false
      · obtain ⟨τ, hτlam, hyτ⟩ := hyNull
        have hτξ : τ < ξ := lt_of_lt_of_le hτlam hlamξ
        have hnull1 : z₁ ∈ nullSet D ξ := Or.inl (mem_iUnion.2 ⟨⟨τ, hτξ⟩, (h1 ⊥ hlampos).trans hyτ⟩)
        have hnull2 : z₂ ∈ nullSet D ξ := Or.inl (mem_iUnion.2 ⟨⟨τ, hτξ⟩, (h2 ⊥ hlampos).trans hyτ⟩)
        rw [stageY_succ_kunen D hξpos hpar] at hz₁s hz₂s
        have heq1 : z₁ ξ = constCantor false := by
          rcases hz₁s with ⟨_, hzf⟩ | ⟨hzC, _⟩
          · exact hzf
          · exact False.elim (((stageInv_all D ξ).C_sub hzC).2 hnull1)
        have heq2 : z₂ ξ = constCantor false := by
          rcases hz₂s with ⟨_, hzf⟩ | ⟨hzC, _⟩
          · exact hzf
          · exact False.elim (((stageInv_all D ξ).C_sub hzC).2 hnull2)
        exact heq1.trans heq2.symm
      · have hpart : stageParity ξ = true := Bool.eq_true_of_not_eq_false hpar
        have h1ne : ¬ Agree ξ z₁ (stageP D ξ) := fun h ↦
          hα₀_min ξ hξα₀ ⟨hlamξ, hpart, agree_trans (agree_mono hlamξ (agree_symm h)) h1⟩
        have h2ne : ¬ Agree ξ z₂ (stageP D ξ) := fun h ↦
          hα₀_min ξ hξα₀ ⟨hlamξ, hpart, agree_trans (agree_mono hlamξ (agree_symm h)) h2⟩
        rw [stageY_succ_fed D hpart] at hz₁s hz₂s
        have heq1 : z₁ ξ = stageG D ξ z₁ := hz₁s.2.resolve_left h1ne
        have heq2 : z₂ ξ = stageG D ξ z₂ := hz₂s.2.resolve_left h2ne
        rw [heq1, heq2, (stageInv_all D ξ).g_sat z₁ z₂ hIH]
  exact fun z hz hzp ↦ hsing_all α₀ le_rfl hα₀_ge z hz (stageP D α₀) (stageInv_all D α₀).p_mem
    (agree_trans hzp hα₀_ag) hα₀_ag

/-- Stagewise induction step for `fiber_subset_closure_of_decode`: once `stageP D α₀` splits an
isolated `lam`-fibre over an accumulation point of a decoded set `C`, every stage-`β` open
neighbourhood (`β ≥ Order.succ α₀`) of any point in the `α₀`-fibre meets `C`. -/
private theorem fiber_stage_closure (D : MFData) {C : Set (XSet D)} {b : Bool}
    {lam α₀ : StageOrd} (hlampos : ⊥ < lam)
    (hdec : ∀ x ∈ decodeSet D b lam ∩ stageY D lam, ∃ c ∈ C, Agree lam x c.val)
    (hα₀_ge : lam ≤ α₀) (hα₀_par : stageParity α₀ = true)
    (hsing : ∀ z ∈ stageY D α₀, Agree lam z (stageP D α₀) → Agree α₀ z (stageP D α₀))
    (hacc_p : IsAccBelow lam (decodeSet D b lam ∩ stageY D lam) (stageP D α₀)) :
    ∀ β : StageOrd, Order.succ α₀ ≤ β →
      ∀ w ∈ stageY D β, Agree α₀ w (stageP D α₀) →
      ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U →
      ∃ c ∈ C, c.val ∈ U := by
  have hα₀pos : ⊥ < α₀ := lt_of_lt_of_le hlampos hα₀_ge
  intro β
  refine wellFounded_lt.induction
    (C := fun β ↦ Order.succ α₀ ≤ β → ∀ w ∈ stageY D β, Agree α₀ w (stageP D α₀) →
      ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U → ∃ c ∈ C, c.val ∈ U) β
    fun β ih hβge w hwX hwα₀ U hUo hUsat hwU ↦ ?_
  rcases eq_or_lt_of_le hβge with rfl | hβgt
  · obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hwU
    classical
    let F_lt : Finset (Iio α₀ × ℕ) :=
      F₀.attach.biUnion fun q ↦
        if h : q.val.1.val < α₀ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
    let F_eq : Finset ℕ :=
      F₀.attach.biUnion fun q ↦ if q.val.1.val = α₀ then {q.val.2} else ∅
    let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
    let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w α₀ n}
    have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
    have hU_lt_sat : SatBelow α₀ U_lt := satBelow_cyl F_lt w
    have hpU_lt : stageP D α₀ ∈ U_lt := (hU_lt_sat (agree_symm hwα₀)).2 (fun _ _ ↦ rfl)
    have hV_eq_o : IsOpen V_eq := by
      have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w α₀ n} := by
        ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
      rw [hEq]
      exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
    obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
      ⟨w α₀, fun _ _ ↦ rfl⟩
    obtain ⟨x, hxS, _, hxfib⟩ := splitMap_spec1 D hα₀pos hα₀_ge hacc_p hsing k
      hU_lt_o hU_lt_sat hpU_lt
    obtain ⟨c, hcC, hcx⟩ := hdec x hxS
    have hcXα₀ : c.val ∈ stageY D α₀ := XSet_subset_stageY D α₀ c.property
    have ⟨hcU_lt, hcne, hcg⟩ := hxfib c.val hcXα₀ (agree_symm hcx)
    have hcα₀ : c.val α₀ = denseCantor k := by
      have hcS : c.val ∈ stageY D (Order.succ α₀) :=
        XSet_subset_stageY D (Order.succ α₀) c.property
      rw [stageY_succ_fed D hα₀_par] at hcS
      exact (hcS.2.resolve_left hcne).trans hcg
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
        ih μ hμβ (le_max_left _ _) w ((stageInv_all D β).Y_anti μ hμβ.le hwX) hwα₀
          C_cyl (isClopen_cyl F₀ w).isOpen hCsat (fun _ _ ↦ rfl)
      exact ⟨c, hcC, hF₀ hcCyl⟩
    · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hβgt)
        ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
      have hex : ∃ γ, CovBy γ β := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
      obtain ⟨γ, hγβ⟩ := hex
      have hβeq : β = Order.succ γ := hγβ.succ_eq.symm
      subst hβeq
      have hγge : Order.succ α₀ ≤ γ := Order.le_of_lt_succ hβgt
      have hα₀ltγ : α₀ < γ := lt_of_lt_of_le (Order.lt_succ α₀) hγge
      have hγpos : ⊥ < γ := lt_trans hα₀pos hα₀ltγ
      obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hwU
      classical
      let F_lt : Finset (Iio γ × ℕ) :=
        F₀.attach.biUnion fun q ↦
          if h : q.val.1.val < γ then {(⟨q.val.1.val, h⟩, q.val.2)} else ∅
      let F_eq : Finset ℕ :=
        F₀.attach.biUnion fun q ↦ if q.val.1.val = γ then {q.val.2} else ∅
      let U_lt : Set Ambient := {z : Ambient | ∀ q ∈ F_lt, z q.1.val q.2 = w q.1.val q.2}
      have hU_lt_o : IsOpen U_lt := (isClopen_cyl F_lt w).isOpen
      have hU_lt_sat : SatBelow γ U_lt := satBelow_cyl F_lt w
      by_cases hpar : stageParity γ = false
      · -- Kunen stage `γ > α₀`: `w ∉ stageC D γ`, so coordinate `γ` is constant `false` nearby.
        have hw_null : w ∈ nullSet D γ := by
          right
          refine mem_iUnion.2 ⟨⟨α₀, hα₀ltγ⟩, ?_⟩
          rw [ite_eq_left_iff.2 (fun h ↦ False.elim (h hα₀_par))]
          exact hwα₀ ⊥ hα₀pos
        have hw_notC : w ∉ stageC D γ := fun hwC ↦ ((stageInv_all D γ).C_sub hwC).2 hw_null
        have hwγ : w γ = constCantor false := by
          rw [stageY_succ_kunen D hγpos hpar] at hwX
          rcases hwX with ⟨_, hzf⟩ | ⟨hwC, _⟩
          · exact hzf
          · exact (hw_notC hwC).elim
        let W' : Set Ambient := U_lt ∩ (stageC D γ)ᶜ
        have hW'o : IsOpen W' := hU_lt_o.inter (stageInv_all D γ).C_closed.isOpen_compl
        have hW'sat : SatBelow γ W' :=
          satBelow_inter hU_lt_sat (satBelow_compl (stageInv_all D γ).C_sat)
        obtain ⟨c, hcC, hcW'⟩ := ih γ (Order.lt_succ γ) hγge w
          ((stageInv_all D (Order.succ γ)).Y_anti γ (Order.le_succ γ) hwX) hwα₀
          W' hW'o hW'sat ⟨fun _ _ ↦ rfl, hw_notC⟩
        have hcγ : c.val γ = w γ := by
          have hcS : c.val ∈ stageY D (Order.succ γ) :=
            XSet_subset_stageY D (Order.succ γ) c.property
          rw [stageY_succ_kunen D hγpos hpar] at hcS
          rcases hcS with ⟨_, hcf⟩ | ⟨hcInC, _⟩
          · exact hcf.trans hwγ.symm
          · exact (hcW'.2 hcInC).elim
        refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
        rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
        · rw [hqeq, hcγ]
        · exact hcW'.1 (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
            ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
      · have hpart : stageParity γ = true := Bool.eq_true_of_not_eq_false hpar
        let V_eq : Set Cantor := {v : Cantor | ∀ n ∈ F_eq, v n = w γ n}
        have hV_eq_o : IsOpen V_eq := by
          have hEq : V_eq = ⋂ n ∈ F_eq, (fun v : Cantor ↦ v n) ⁻¹' {w γ n} := by
            ext v; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V_eq]
          rw [hEq]
          exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
        by_cases hwp : Agree γ w (stageP D γ)
        · have hpα₀ : Agree α₀ (stageP D γ) (stageP D α₀) :=
            agree_trans (agree_mono hα₀ltγ.le (agree_symm hwp)) hwα₀
          have hpU_lt : stageP D γ ∈ U_lt := (hU_lt_sat (agree_symm hwp)).2 (fun _ _ ↦ rfl)
          obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseCantor.inter_open_nonempty V_eq hV_eq_o
            ⟨w γ, fun _ _ ↦ rfl⟩
          obtain ⟨u, ⟨huU_lt, huX⟩, huα₀, hune, hug⟩ :=
            splitMap_spec2 D hγpos hα₀_par hα₀ltγ hpα₀ k hU_lt_o hU_lt_sat hpU_lt
          obtain ⟨V_u, hV_uo, hV_usat, huV_u, hV_uconst⟩ :=
            (stageInv_all D γ).g_locConst hγpos u hune
          let W' : Set Ambient := U_lt ∩ V_u ∩ {z : Ambient | ¬ Agree γ z (stageP D γ)}
          have hW'o : IsOpen W' :=
            (hU_lt_o.inter hV_uo).inter (isClosed_agree γ _).isOpen_compl
          have hW'sat : SatBelow γ W' :=
            satBelow_inter (satBelow_inter hU_lt_sat hV_usat) (satBelow_not_agree γ _)
          obtain ⟨c, hcC, hcW'⟩ := ih γ (Order.lt_succ γ) hγge u huX huα₀ W' hW'o hW'sat
            ⟨⟨huU_lt, huV_u⟩, hune⟩
          have hcγ : c.val γ = denseCantor k := by
            have hcS : c.val ∈ stageY D (Order.succ γ) :=
              XSet_subset_stageY D (Order.succ γ) c.property
            rw [stageY_succ_fed D hpart] at hcS
            have h1 : c.val γ = stageG D γ c.val := hcS.2.resolve_left hcW'.2
            rw [h1, hV_uconst c.val hcW'.1.2, hug]
          refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
          rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
          · have hmem : q.2 ∈ F_eq := Finset.mem_biUnion.2 ⟨⟨q, hq⟩, Finset.mem_attach _ _, by
              simp only [hqeq, ↓reduceIte, Finset.mem_singleton]⟩
            rw [hqeq, hcγ]
            exact hkV q.2 hmem
          · exact hcW'.1.1 (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
              ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)
        · obtain ⟨V_w, hV_wo, hV_wsat, hwV_w, hV_wconst⟩ :=
            (stageInv_all D γ).g_locConst hγpos w hwp
          let W' : Set Ambient := U_lt ∩ V_w ∩ {z : Ambient | ¬ Agree γ z (stageP D γ)}
          have hW'o : IsOpen W' :=
            (hU_lt_o.inter hV_wo).inter (isClosed_agree γ _).isOpen_compl
          have hW'sat : SatBelow γ W' :=
            satBelow_inter (satBelow_inter hU_lt_sat hV_wsat) (satBelow_not_agree γ _)
          obtain ⟨c, hcC, hcW'⟩ := ih γ (Order.lt_succ γ) hγge w
            ((stageInv_all D (Order.succ γ)).Y_anti γ (Order.le_succ γ) hwX) hwα₀
            W' hW'o hW'sat ⟨⟨fun _ _ ↦ rfl, hwV_w⟩, hwp⟩
          have hwγ : w γ = stageG D γ w := by
            rw [stageY_succ_fed D hpart] at hwX
            exact hwX.2.resolve_left hwp
          have hcγ : c.val γ = w γ := by
            have hcS : c.val ∈ stageY D (Order.succ γ) :=
              XSet_subset_stageY D (Order.succ γ) c.property
            rw [stageY_succ_fed D hpart] at hcS
            have h1 : c.val γ = stageG D γ c.val := hcS.2.resolve_left hcW'.2
            rw [h1, hV_wconst c.val hcW'.1.2, hwγ]
          refine ⟨c, hcC, hF₀ fun q hq ↦ ?_⟩
          rcases eq_or_lt_of_le (Order.le_of_lt_succ (mem_Iio.1 q.1.property)) with hqeq | hqlt
          · rw [hqeq, hcγ]
          · exact hcW'.1.1 (⟨q.1.val, hqlt⟩, q.2) (Finset.mem_biUnion.2
              ⟨⟨q, hq⟩, Finset.mem_attach _ _, by simp [hqlt]⟩)

/-- Master Closure Theorem: if `y ⊥ = D.enumC τ` for some `τ < lam`, a subset `C ⊆ XSet D` has its
`lam`-projection captured by `decodeSet D b lam`, and `y ∈ stageY D lam` is an accumulation point
of `C` below `lam`, then the entire `lam`-fibre over `y` lies in `closure C`. -/
private theorem fiber_subset_closure_of_decode (D : MFData)
    {C : Set (XSet D)} {b : Bool} {lam : StageOrd} (hlampos : ⊥ < lam)
    (hdec : ∀ x ∈ decodeSet D b lam ∩ stageY D lam, ∃ c ∈ C, Agree lam x c.val)
    {y : Ambient} (hyX : y ∈ stageY D lam) (hyNull : ∃ τ < lam, y ⊥ = D.enumC τ)
    (hyAcc : IsAccBelow lam (decodeSet D b lam ∩ stageY D lam) y) :
    {x : XSet D | Agree lam x.val y} ⊆ closure C := by
  have hexSplit : ({α : StageOrd | lam ≤ α ∧ stageParity α = true ∧
      Agree lam (stageP D α) y}).Nonempty :=
    exists_split_above D hyX
  let α₀ : StageOrd :=
    wellFounded_lt.min {α | lam ≤ α ∧ stageParity α = true ∧ Agree lam (stageP D α) y} hexSplit
  have hα₀_mem : lam ≤ α₀ ∧ stageParity α₀ = true ∧ Agree lam (stageP D α₀) y :=
    wellFounded_lt.min_mem _ hexSplit
  have hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ stageParity β = true ∧ Agree lam (stageP D β) y) :=
    fun β hβ hmem ↦ wellFounded_lt.not_lt_min _ hmem hβ
  have hsing : ∀ z ∈ stageY D α₀, Agree lam z (stageP D α₀) → Agree α₀ z (stageP D α₀) :=
    fiber_singleton_of_min_split D hlampos hyNull hα₀_mem.1 hα₀_mem.2.2 hα₀_min
  have hacc_p : IsAccBelow lam (decodeSet D b lam ∩ stageY D lam) (stageP D α₀) := by
    intro U hUo hUsat hpU
    obtain ⟨x, ⟨hxU, hxS⟩, hxy⟩ := hyAcc U hUo hUsat ((hUsat hα₀_mem.2.2).1 hpU)
    exact ⟨x, ⟨hxU, hxS⟩, fun hxp ↦ hxy (agree_trans hxp hα₀_mem.2.2)⟩
  have hstageCl := fiber_stage_closure D hlampos hdec hα₀_mem.1 hα₀_mem.2.1 hsing hacc_p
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
  have hxα₀ : Agree α₀ x.val (stageP D α₀) :=
    hsing x.val (XSet_subset_stageY D α₀ x.property) (agree_trans hxy (agree_symm hα₀_mem.2.2))
  obtain ⟨c, hcC, hcCyl⟩ :=
    hstageCl β (le_max_left _ _) x.val (XSet_subset_stageY D β x.property) hxα₀
      C_cyl hCo hCsat (fun _ _ ↦ rfl)
  exact ⟨c, hF₀ hcCyl, hcC⟩

/-! ### Every fibre has cardinality at least `2 ^ ℵ₁` -/

private structure BranchState where
  ord : StageOrd
  pt : Ambient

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

private def branchStep (D : MFData) (st : BranchState) (b : Bool) : BranchState := by
  classical
  exact if h : st.pt ∈ stageY D st.ord then
    let hex : ({α : StageOrd | st.ord ≤ α ∧ stageParity α = true ∧
        Agree st.ord (stageP D α) st.pt}).Nonempty :=
      exists_split_above D h
    let α := wellFounded_lt.min {α | st.ord ≤ α ∧ stageParity α = true ∧
      Agree st.ord (stageP D α) st.pt} hex
    ⟨Order.succ α, Function.update (stageP D α) α (fun _ ↦ b)⟩
  else st

private def branchRec (D : MFData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : StageOrd → BranchState := by
  classical
  exact wellFounded_lt.fix fun ξ prev ↦
    if hbot : ξ = ⊥ then ⟨lam, y⟩
    else if hlim : IsSuccLimit ξ then
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (prev τ.val τ.property).ord)
      let K : Set Ambient := ⋂ τ : Iio ξ,
        (stageY D (prev τ.val τ.property).ord ∩
          {x : Ambient | Agree (prev τ.val τ.property).ord x (prev τ.val τ.property).pt})
      ⟨μ, if hK : K.Nonempty then hK.some else y⟩
    else
      have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      let τ := Classical.choose hex
      branchStep D (prev τ (Classical.choose_spec hex).lt) (s τ)

private theorem branchRec_bot (D : MFData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : branchRec D lam y s ⊥ = ⟨lam, y⟩ := by
  unfold branchRec; rw [wellFounded_lt.fix_eq]; simp only [↓reduceDIte]

private theorem branchRec_limit (D : MFData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) {ξ : StageOrd} (hlim : IsSuccLimit ξ) :
    let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
    let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
    let K : Set Ambient := ⋂ τ : Iio ξ,
      (stageY D (branchRec D lam y s τ.val).ord ∩
        {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt})
    branchRec D lam y s ξ = ⟨μ, @dite _ K.Nonempty (Classical.propDecidable _)
      (fun hK ↦ hK.some) (fun _ ↦ y)⟩ := by
  dsimp only
  conv_lhs => unfold branchRec
  rw [wellFounded_lt.fix_eq]
  have hnbot : ξ ≠ ⊥ := ne_of_gt hlim.bot_lt
  rw [dite_eq_right_of_eq_false (eq_false hnbot), dite_eq_left_of_eq_true (eq_true hlim)]
  rfl

private theorem branchRec_covBy (D : MFData) (lam : StageOrd) (y : Ambient)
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

private theorem branchRec_inv (D : MFData) {lam : StageOrd} {y : Ambient}
    (hy : y ∈ stageY D lam) (s : StageOrd → Bool) (ξ : StageOrd) :
    lam ≤ (branchRec D lam y s ξ).ord ∧
    (branchRec D lam y s ξ).pt ∈ stageY D (branchRec D lam y s ξ).ord ∧
    (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
      Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt (branchRec D lam y s τ).pt) := by
  refine wellFounded_lt.induction
    (C := fun ξ ↦ lam ≤ (branchRec D lam y s ξ).ord ∧
      (branchRec D lam y s ξ).pt ∈ stageY D (branchRec D lam y s ξ).ord ∧
      (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
        Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt
          (branchRec D lam y s τ).pt)) ξ fun ξ ih ↦ ?_
  by_cases hbot : ξ = ⊥
  · subst hbot
    rw [branchRec_bot]
    exact ⟨le_rfl, hy, fun τ hτ ↦ (not_lt_bot hτ).elim⟩
  · by_cases hlim : IsSuccLimit ξ
    · rw [branchRec_limit D lam y s hlim]
      dsimp only
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let Fk : Iio ξ → Set Ambient := fun τ ↦
        stageY D (branchRec D lam y s τ.val).ord ∩
          {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt}
      have hdir : Directed (· ⊇ ·) Fk := fun τ₁ τ₂ ↦ by
        rcases le_total τ₁.val τ₂.val with hle | hle
        · refine ⟨τ₂, ?_, Subset.rfl⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₂.val τ₂.property).2.2 τ₁.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨(stageInv_all D _).Y_anti _ hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
        · refine ⟨τ₁, Subset.rfl, ?_⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq.symm; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₁.val τ₁.property).2.2 τ₂.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨(stageInv_all D _).Y_anti _ hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      have hKne : ∀ τ : Iio ξ, (Fk τ).Nonempty := fun τ ↦
        ⟨(branchRec D lam y s τ.val).pt, (ih τ.val τ.property).2.1, agree_refl _ _⟩
      have hKclosed : ∀ τ : Iio ξ, IsClosed (Fk τ) := fun τ ↦
        (stageInv_all D _).Y_closed.inter (isClosed_agree _ _)
      have : Nonempty (Iio ξ) := ⟨⟨⊥, hlim.bot_lt⟩⟩
      have hInterNe : (⋂ τ : Iio ξ, Fk τ).Nonempty :=
        IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed Fk hdir hKne
          (fun τ ↦ (hKclosed τ).isCompact) hKclosed
      rw [dite_eq_left_of_eq_true (eq_true hInterNe)]
      have hmem := mem_iInter.1 hInterNe.some_mem
      let μ := omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
      have hμ_mem : hInterNe.some ∈ stageY D μ := by
        have hμ_lim : IsSuccLimit μ := by
          refine ⟨fun hmin ↦ ?_, fun γ hcov ↦ ?_⟩
          · have hsucc0 : Order.succ (⊥ : StageOrd) < ξ := hlim.succ_lt hlim.bot_lt
            have hlt0 := ((ih (Order.succ ⊥) hsucc0).2.2 ⊥ (Order.lt_succ ⊥)).1
            have hbotlt : ⊥ < μ := lt_of_le_of_lt bot_le
              (lt_of_lt_of_le hlt0 (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
                ⟨Order.succ ⊥, hsucc0⟩))
            exact hbotlt.not_ge (hmin bot_le)
          · have hexτ : ∃ τ : Iio ξ, γ < (branchRec D lam y s τ.val).ord := by
              by_contra hall; push Not at hall
              exact hcov.lt.not_ge (omegaSup_le fun τ ↦ hall τ)
            obtain ⟨τ, hτγ⟩ := hexτ
            have hsuccτ : Order.succ τ.val < ξ := hlim.succ_lt τ.property
            have hlt1 := ((ih (Order.succ τ.val) hsuccτ).2.2 τ.val (Order.lt_succ τ.val)).1
            have hlt2 : (branchRec D lam y s τ.val).ord < μ :=
              lt_of_lt_of_le hlt1 (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
                ⟨Order.succ τ.val, hsuccτ⟩)
            exact hcov.2 hτγ hlt2
        rw [stageY_limit D hμ_lim, mem_iInter]
        intro β
        have hexτ : ∃ τ : Iio ξ, β.val < (branchRec D lam y s τ.val).ord := by
          by_contra hall; push Not at hall
          exact β.property.not_ge (omegaSup_le fun τ ↦ hall τ)
        obtain ⟨τ, hτβ⟩ := hexτ
        exact (stageInv_all D _).Y_anti β.val hτβ.le (hmem τ).1
      refine ⟨(ih ⊥ hlim.bot_lt).1.trans
          (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord) ⟨⊥, hlim.bot_lt⟩),
        hμ_mem, fun τ hτ ↦ ?_⟩
      have hsucc : Order.succ τ < ξ := hlim.succ_lt hτ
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
      have hexS : ({α : StageOrd | (branchRec D lam y s τ).ord ≤ α ∧ stageParity α = true ∧
          Agree (branchRec D lam y s τ).ord (stageP D α) (branchRec D lam y s τ).pt}).Nonempty :=
        exists_split_above D hτX
      let α := wellFounded_lt.min {α | (branchRec D lam y s τ).ord ≤ α ∧ stageParity α = true ∧
        Agree (branchRec D lam y s τ).ord (stageP D α) (branchRec D lam y s τ).pt} hexS
      have hα_mem : (branchRec D lam y s τ).ord ≤ α ∧ stageParity α = true ∧
          Agree (branchRec D lam y s τ).ord (stageP D α) (branchRec D lam y s τ).pt :=
        wellFounded_lt.min_mem _ hexS
      have hupdAg : Agree α (Function.update (stageP D α) α (fun _ ↦ s τ)) (stageP D α) :=
        fun θ hθ ↦ Function.update_of_ne (ne_of_lt hθ) _ _
      have hupdX : Function.update (stageP D α) α (fun _ ↦ s τ) ∈ stageY D (Order.succ α) := by
        rw [stageY_succ_fed D hα_mem.2.1]
        exact ⟨((stageInv_all D α).Y_sat hupdAg).2 (stageInv_all D α).p_mem, Or.inl hupdAg⟩
      refine ⟨hτlam.trans (hα_mem.1.trans (Order.lt_succ α).le), hupdX, fun θ hθ ↦ ?_⟩
      rcases eq_or_lt_of_le (hτξ.le_of_lt hθ) with rfl | hθτ
      · exact ⟨lt_of_le_of_lt hα_mem.1 (Order.lt_succ α),
          agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2.2⟩
      · obtain ⟨hord, hcoh⟩ := hτcoh θ hθτ
        exact ⟨hord.trans (lt_of_le_of_lt hα_mem.1 (Order.lt_succ α)),
          agree_trans (agree_mono hord.le (agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2.2))
            hcoh⟩

private theorem branchRec_loc (D : MFData) (lam : StageOrd) (y : Ambient)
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
      have hKeq : (⋂ τ : Iio ξ, stageY D (branchRec D lam y s₁ τ.val).ord ∩
            {x : Ambient | Agree (branchRec D lam y s₁ τ.val).ord x
              (branchRec D lam y s₁ τ.val).pt}) =
          (⋂ τ : Iio ξ, stageY D (branchRec D lam y s₂ τ.val).ord ∩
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

/-- Every fibre `{x : XSet D | Agree lam x.val y}` (`y ∈ stageY D lam`) has cardinality at least
`2 ^ ℵ₁`. -/
private theorem two_pow_aleph_one_le_mk_fiber (D : MFData) {lam : StageOrd}
    {y : Ambient} (hy : y ∈ stageY D lam) :
    (2 : Cardinal.{0}) ^ ℵ₁ ≤ #{x : XSet D | Agree lam x.val y} := by
  classical
  have hexLim : ∀ s : StageOrd → Bool, ∃ x : XSet D,
      ∀ ξ : StageOrd, Agree (branchRec D lam y s ξ).ord x.val (branchRec D lam y s ξ).pt := by
    intro s
    let K : StageOrd → Set Ambient := fun ξ ↦
      XSet D ∩ {x : Ambient | Agree (branchRec D lam y s ξ).ord x (branchRec D lam y s ξ).pt}
    have hKclosed : ∀ ξ, IsClosed (K ξ) := fun ξ ↦ (isClosed_XSet D).inter (isClosed_agree _ _)
    have hKne : ∀ ξ, (K ξ).Nonempty := fun ξ ↦ by
      obtain ⟨x, hxX, hxA⟩ := XSet_surj D (branchRec D lam y s ξ).ord (branchRec_inv D hy s ξ).2.1
      exact ⟨x, hxX, hxA⟩
    have hdir : Directed (· ⊇ ·) K := fun ξ₁ ξ₂ ↦ by
      rcases le_total ξ₁ ξ₂ with hle | hle
      · refine ⟨ξ₂, ?_, Subset.rfl⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy s ξ₂).2.2 ξ₁ hlt
          exact fun x ⟨hxX, hxA⟩ ↦ ⟨hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      · refine ⟨ξ₁, Subset.rfl, ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy s ξ₁).2.2 ξ₂ hlt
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
    have hX := (branchRec_inv D hy s₁ ξ₀).2.1
    have hexS : ({α : StageOrd | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧ stageParity α = true ∧
        Agree (branchRec D lam y s₁ ξ₀).ord (stageP D α)
          (branchRec D lam y s₁ ξ₀).pt}).Nonempty :=
      exists_split_above D hX
    let α := wellFounded_lt.min {α | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧ stageParity α = true ∧
      Agree (branchRec D lam y s₁ ξ₀).ord (stageP D α) (branchRec D lam y s₁ ξ₀).pt} hexS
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

/-! ### Topological properties of `XSet D` -/

/-- `XSet D` satisfies the countable chain condition via its coherent clopen probability content. -/
private theorem ccc_XSet (D : MFData) :
    ∀ S : Set (Set (XSet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hSo hSdisj
  have hpick : ∀ s : S, ∃ (β : StageOrd) (C : Set Ambient),
      IsClopenBelow β C ∧ (C ∩ stageY D β).Nonempty ∧ Subtype.val ⁻¹' C ⊆ s.val := by
    intro s
    obtain ⟨x, hx⟩ := (hSo s.val s.property).2
    obtain ⟨U, hUo, hUs⟩ := isOpen_induced_iff.1 (hSo s.val s.property).1
    have hxU : x.val ∈ U := by rw [← hUs] at hx; exact hx
    obtain ⟨F, hF⟩ := exists_clopen_cyl_subset hUo hxU
    let β : StageOrd := Order.succ (F.sup Prod.fst)
    let C : Set Ambient := {y : Ambient | ∀ p ∈ F, y p.1 p.2 = x.val p.1 p.2}
    have hCcl : IsClopenBelow β C := by
      have hEq : C = ⋂ p ∈ F, (fun y : Ambient ↦ y p.1 p.2) ⁻¹' {x.val p.1 p.2} := by
        ext y; simp only [Prod.forall, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff,
            C]
      refine ⟨hEq ▸ F.finite_toSet.isClopen_biInter fun p _ ↦
        (isClopen_discrete _).preimage ((continuous_apply p.2).comp (continuous_apply p.1)), ?_⟩
      intro y₁ y₂ hy
      simp only [C, mem_ofPred_eq]
      exact forall₂_congr fun p hp ↦ by
        rw [hy p.1 (Order.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp))]
    refine ⟨β, C, hCcl, ⟨x.val, fun _ _ ↦ rfl, XSet_subset_stageY D β x.property⟩, ?_⟩
    intro z hz
    rw [← hUs]
    exact hF hz
  choose β C hCcl hCne hCsub using hpick
  let w : S → ℝ := fun s ↦ stageNu D (β s) (C s)
  have hw_pos : ∀ s : S, 0 < w s := fun s ↦
    ((stageInv_all D (β s)).nu_content.support (C s) (hCcl s)).2 (hCne s)
  have hw_fin_sum : ∀ T : Finset S, ∑ s ∈ T, w s ≤ 1 := by
    intro T
    let μ : StageOrd := T.sup β
    have hCμ : ∀ s ∈ T, IsClopenBelow μ (C s) := fun s hs ↦
      isClopenBelow_mono (Finset.le_sup (f := β) hs) (hCcl s)
    have hwμ : ∀ s ∈ T, stageNu D μ (C s) = w s := fun s hs ↦
      (stageInv_all D μ).nu_extends (β s) (Finset.le_sup (f := β) hs) (C s) (hCcl s)
    have hpair0 : ∀ s₁ ∈ T, ∀ s₂ ∈ T, s₁ ≠ s₂ → stageNu D μ (C s₁ ∩ C s₂) = 0 := by
      intro s₁ hs₁ s₂ hs₂ hne
      have hcl12 : IsClopenBelow μ (C s₁ ∩ C s₂) := isClopenBelow_inter (hCμ s₁ hs₁) (hCμ s₂ hs₂)
      apply le_antisymm _ ((stageInv_all D μ).nu_content.nonneg _ hcl12)
      by_contra hpos
      push Not at hpos
      obtain ⟨y, ⟨hy1, hy2⟩, hyY⟩ := ((stageInv_all D μ).nu_content.support _ hcl12).1 hpos
      obtain ⟨x, hxX, hxy⟩ := XSet_surj D μ hyY
      have hx1 : (⟨x, hxX⟩ : XSet D) ∈ s₁.val := hCsub s₁ (((hCμ s₁ hs₁).2 hxy).2 hy1)
      have hx2 : (⟨x, hxX⟩ : XSet D) ∈ s₂.val := hCsub s₂ (((hCμ s₂ hs₂).2 hxy).2 hy2)
      exact disjoint_left.1 (hSdisj s₁.property s₂.property (fun h ↦ hne (Subtype.ext h))) hx1 hx2
    have hsum_eq : ∀ F : Finset S, F ⊆ T →
        stageNu D μ (⋃ s ∈ F, C s) = ∑ s ∈ F, stageNu D μ (C s) := by
      intro F
      induction F using Finset.induction_on with
      | empty => intro _; simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
          (stageInv_all D μ).nu_content.empty, Finset.sum_empty]
      | insert a s has ih =>
        intro hFT
        have haT : a ∈ T := hFT (Finset.mem_insert_self a s)
        have hsT : s ⊆ T := (Finset.subset_insert a s).trans hFT
        rw [Finset.set_biUnion_insert, Finset.sum_insert has, ← ih hsT]
        let A := C a
        let B := ⋃ t ∈ s, C t
        have hA : IsClopenBelow μ A := hCμ a haT
        have hB : IsClopenBelow μ B := isClopenBelow_biUnion_finset s fun t ht ↦ hCμ t (hsT ht)
        have hAB0 : stageNu D μ (A ∩ B) = 0 := by
          have hEq : A ∩ B = ⋃ t ∈ s, (C a ∩ C t) := by ext x; simp [A, B]
          apply le_antisymm _ ((stageInv_all D μ).nu_content.nonneg _ (isClopenBelow_inter hA hB))
          rw [hEq]
          calc stageNu D μ (⋃ t ∈ s, (C a ∩ C t))
              ≤ ∑ t ∈ s, stageNu D μ (C a ∩ C t) :=
                (stageInv_all D μ).nu_content.biUnion_finset_le s fun t ht ↦
                  isClopenBelow_inter hA (hCμ t (hsT ht))
            _ = 0 := Finset.sum_eq_zero fun t ht ↦
                hpair0 a haT t (hsT ht) (fun hEq' ↦ has (hEq' ▸ ht))
        have hUn : A ∪ B = A ∪ (B \ A) := by ext x; by_cases hx : x ∈ A <;> simp [hx]
        have hBsp : (B ∩ A) ∪ (B \ A) = B := inter_union_sdiff B A
        have hBadd : stageNu D μ B = stageNu D μ (B ∩ A) + stageNu D μ (B \ A) := by
          rw [← (stageInv_all D μ).nu_content.add_disjoint _ _ (isClopenBelow_inter hB hA)
            (isClopenBelow_sdiff hB hA) (disjoint_sdiff_self_right.mono_left inter_subset_right),
            hBsp]
        rw [inter_comm] at hAB0
        rw [hUn, (stageInv_all D μ).nu_content.add_disjoint A (B \ A) hA
          (isClopenBelow_sdiff hB hA) disjoint_sdiff_self_right]
        linarith
    calc ∑ s ∈ T, w s = ∑ s ∈ T, stageNu D μ (C s) :=
          Finset.sum_congr rfl fun s hs ↦ (hwμ s hs).symm
      _ = stageNu D μ (⋃ s ∈ T, C s) := (hsum_eq T Subset.rfl).symm
      _ ≤ 1 := (stageInv_all D μ).nu_content.le_one
          (isClopenBelow_biUnion_finset T fun s hs ↦ hCμ s hs)
  let Sn : ℕ → Set S := fun n ↦ {s : S | 1 / ((n : ℝ) + 1) ≤ w s}
  have hSn_fin : ∀ n : ℕ, (Sn n).Finite := by
    intro n
    by_contra hinf
    obtain ⟨T, hTsub, hTcard⟩ := (Set.Infinite.exists_subset_card_eq hinf (n + 2))
    have hsum1 : ∑ s ∈ T, w s ≤ 1 := hw_fin_sum T
    have hsum2 : ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) ≤ ∑ s ∈ T, w s := by
      calc ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1))
          = (T.card : ℝ) * (1 / ((n : ℝ) + 1)) := by rw [hTcard]
        _ = ∑ _s ∈ T, (1 / ((n : ℝ) + 1)) := by simp only [one_div, Finset.sum_const, nsmul_eq_mul]
        _ ≤ ∑ s ∈ T, w s := Finset.sum_le_sum fun s hs ↦ hTsub hs
    have hgt : (1 : ℝ) < ((n + 2 : ℕ) : ℝ) * (1 / ((n : ℝ) + 1)) := by
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      rw [mul_one_div, one_lt_div hpos]
      push_cast
      linarith
    linarith
  have hcov : (Set.univ : Set S) = ⋃ n : ℕ, Sn n := by
    ext s
    simp only [mem_univ, mem_iUnion, Sn, mem_ofPred_eq, true_iff]
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hw_pos s)
    exact ⟨n, hn.le⟩
  have : Countable S :=
    Set.countable_univ_iff.1 (hcov ▸ countable_iUnion fun n ↦ (hSn_fin n).countable)
  exact Set.to_countable S

/-- `XSet D` is not separable. -/
private theorem not_separableSpace_XSet (D : MFData) : ¬ SeparableSpace (XSet D) := by
  classical
  rintro ⟨⟨E, hEcnt, hEdense⟩⟩
  have hidx : ∀ d : E, ∃ β : StageOrd, D.enumC β = d.val.val ⊥ := fun d ↦
    D.enumC_surj (d.val.val ⊥)
  choose β hβ using hidx
  have : Countable E := hEcnt.to_subtype
  obtain ⟨μ₀, hμ₀⟩ := exists_bound_of_countable (countable_range β)
  let μ : StageOrd := max (Order.succ ⊥) μ₀
  let α : StageOrd := if stageParity μ = false then μ else Order.succ μ
  have hαpar : stageParity α = false := by
    dsimp only [α]
    split_ifs with h
    · exact h
    · rw [stageParity_succ, Bool.eq_true_of_not_eq_false h]; rfl
  have hμα : μ ≤ α := by
    dsimp only [α]
    split_ifs
    · exact le_rfl
    · exact Order.le_succ μ
  have hαpos : ⊥ < α := lt_of_lt_of_le (Order.lt_succ ⊥) ((le_max_left _ _).trans hμα)
  obtain ⟨y, hyC⟩ := (stageInv_all D α).C_nonempty hαpos
  let y' : Ambient := Function.update y α (constCantor true)
  have hy'X : y' ∈ stageY D (Order.succ α) := by
    rw [stageY_succ_kunen D hαpos hαpar]
    have hy'y : Agree α y' y := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
    exact Or.inr ⟨((stageInv_all D α).C_sat hy'y).2 hyC, Function.update_self _ _ _⟩
  obtain ⟨x, hxX, hxy'⟩ := XSet_surj D (Order.succ α) hy'X
  let U : Set (XSet D) := {z : XSet D | z.val α 0 = true}
  have hUo : IsOpen U := by
    have hEq : U = (fun z : XSet D ↦ z.val α 0) ⁻¹' {true} := by ext z; simp only [mem_ofPred_eq,
        mem_preimage, mem_singleton_iff, U]
    rw [hEq]
    exact (isOpen_discrete _).preimage
      ((continuous_apply (0 : ℕ) : Continuous fun c : Cantor ↦ c 0).comp
        ((continuous_apply α : Continuous fun z : Ambient ↦ z α).comp continuous_subtypeVal))
  have hxU : (⟨x, hxX⟩ : XSet D) ∈ U := by
    change x α 0 = true
    rw [hxy' α (Order.lt_succ α)]
    simp only [update_self, constCantor, y']
  obtain ⟨d, hdU, hdE⟩ := hEdense.inter_open_nonempty U hUo ⟨⟨x, hxX⟩, hxU⟩
  have hdS : d.val ∈ stageY D (Order.succ α) := XSet_subset_stageY D (Order.succ α) d.property
  rw [stageY_succ_kunen D hαpos hαpar] at hdS
  have hdC : d.val ∈ stageC D α := by
    rcases hdS with ⟨_, hdf⟩ | ⟨hdC, _⟩
    · have h0 : d.val α 0 = false := congrFun hdf 0
      exact False.elim (Bool.false_ne_true (h0.symm.trans hdU))
    · exact hdC
  have hd_null : d.val ∈ nullSet D α := by
    left
    have hlt : β ⟨d, hdE⟩ < α :=
      (hμ₀ (mem_range_self ⟨d, hdE⟩)).trans_le ((le_max_right _ _).trans hμα)
    exact mem_iUnion.2 ⟨⟨β ⟨d, hdE⟩, hlt⟩, (hβ ⟨d, hdE⟩).symm⟩
  exact ((stageInv_all D α).C_sub hdC).2 hd_null

/-- `XSet D` has countable tightness (`t ≤ ω`). -/
private theorem countablyTightSpace_XSet (D : MFData) :
    CountablyTightSpace (XSet D) := ⟨fun A x hx ↦ by
  classical
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.2 hxA, countable_singleton x, subset_closure rfl⟩
  have hAne : A.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    rw [hemp, closure_empty] at hx
    exact hx
  obtain ⟨a₀, ha₀A⟩ := hAne
  obtain ⟨τ₀, hτ₀⟩ := D.enumC_surj (x.val ⊥)
  have hdiff_ex : ∀ a : A, ∃ δ : StageOrd, ¬ Agree δ a.val.val x.val := fun a ↦ by
    have hne : a.val.val ≠ x.val := fun h ↦ hxA (Subtype.ext h ▸ a.property)
    have hex : ∃ ξ : StageOrd, a.val.val ξ ≠ x.val ξ := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨ξ, hξ⟩ := hex
    exact ⟨Order.succ ξ, fun h ↦ hξ (h ξ (Order.lt_succ ξ))⟩
  choose diffOrd hdiffOrd using hdiff_ex
  let BType : StageOrd → Type := fun β ↦
    {U : Set (Iio β → Cantor) // U ∈ countableBasis (Iio β → Cantor)}
  have hBcnt : ∀ β : StageOrd, Countable (BType β) := fun β ↦ by
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    exact (countable_countableBasis (Iio β → Cantor)).to_subtype
  have hmkSigma : #(Σ β : StageOrd, BType β) = ℵ₁ := by
    apply le_antisymm
    · rw [Cardinal.mk_sigma]
      calc Cardinal.sum (fun β : StageOrd ↦ #(BType β))
          ≤ Cardinal.sum (fun _ : StageOrd ↦ (ℵ₀ : Cardinal.{0})) :=
            Cardinal.sum_le_sum _ _ fun β ↦ Cardinal.mk_le_aleph0_iff.2 (hBcnt β)
        _ = #StageOrd * ℵ₀ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id,
            Cardinal.mk_toType, CharP.cast_eq_zero, zero_add, Ordinal.card_omega, id_eq,
            Cardinal.aleph0_le_aleph, Cardinal.mul_aleph0_eq]
        _ = ℵ₁ * ℵ₀ := by rw [cardinal_stageOrd]
        _ ≤ ℵ₁ * ℵ₁ := mul_le_mul_right Cardinal.aleph0_lt_aleph_one.le _
        _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
    · have hneB : ∀ β : StageOrd, Nonempty (BType β) := fun β ↦ by
        have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
        obtain ⟨U, hUB, _, _⟩ :=
          (isBasis_countableBasis (Iio β → Cantor)).exists_subset_of_mem_open
            (show proj β x.val ∈ Set.univ from trivial) isOpen_univ
        exact ⟨⟨U, hUB⟩⟩
      rw [← cardinal_stageOrd]
      exact Cardinal.mk_le_of_injective (f := fun β : StageOrd ↦ (⟨β, (hneB β).some⟩ :
        Σ β : StageOrd, BType β)) fun _ _ h ↦ congrArg Sigma.fst h
  obtain ⟨idx⟩ := Cardinal.eq.1 (hmkSigma.trans cardinal_stageOrd.symm)
  let pickA : (Σ β : StageOrd, BType β) → A := fun p ↦
    if h : ∃ a : A, proj p.1 a.val.val ∈ p.2.val then h.choose else ⟨a₀, ha₀A⟩
  let seq : StageOrd → Ambient := fun η ↦ (pickA (idx.symm η)).val.val
  have hseqA : ∀ η : StageOrd, ∃ a ∈ A, a.val = seq η := fun η ↦
    ⟨(pickA (idx.symm η)).val, (pickA (idx.symm η)).property, rfl⟩
  have hbd : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ U : BType β, idx ⟨β, U⟩ < γ ∧ diffOrd (pickA ⟨β, U⟩) < γ := by
    intro β
    have : Countable (BType β) := hBcnt β
    let S : Set StageOrd :=
      range (fun U : BType β ↦ idx ⟨β, U⟩) ∪ range (fun U : BType β ↦ diffOrd (pickA ⟨β, U⟩))
    have hSc : S.Countable := (countable_range _).union (countable_range _)
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable hSc
    exact ⟨γ, fun U ↦ ⟨hγ (Or.inl (mem_range_self U)), hγ (Or.inr (mem_range_self U))⟩⟩
  choose f hf using hbd
  let K : Set StageOrd := Ioi (max ⊥ τ₀) ∩ {lam | ∀ β < lam, f β < lam}
  have hK : IsClub K :=
    (isClub_Ioi (max ⊥ τ₀)).inter cof_stageOrd_ne_aleph0
      (IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (f β))
  obtain ⟨lam, ⟨hlamgt, hlamf⟩, hlamlim, hdec0, _⟩ := exists_stage_decode_pair D seq seq hK
  change max ⊥ τ₀ < lam at hlamgt
  have hlampos : ⊥ < lam := lt_of_le_of_lt (le_max_left _ _) hlamgt
  have hτ₀lam : τ₀ < lam := lt_of_le_of_lt (le_max_right _ _) hlamgt
  let C : Set (XSet D) := {z : XSet D | ∃ η < lam, z.val = seq η}
  have hCA : C ⊆ A := by
    rintro z ⟨η, _, hz⟩
    obtain ⟨a, haA, haeq⟩ := hseqA η
    have hza : z = a := Subtype.ext (hz.trans haeq.symm)
    exact hza ▸ haA
  have hCc : C.Countable := by
    have : Countable (Iio lam) := (countable_Iio_stageOrd lam).to_subtype
    have hsub : C ⊆ range (fun η : Iio lam ↦ (pickA (idx.symm η.val)).val) := by
      rintro z ⟨η, hη, hz⟩
      exact ⟨⟨η, hη⟩, Subtype.ext hz.symm⟩
    exact (countable_range _).mono hsub
  have hdecC : ∀ z ∈ decodeSet D false lam ∩ stageY D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdec0] at hzD
    obtain ⟨η, hη, hag⟩ := hzD
    exact ⟨(pickA (idx.symm η)).val, ⟨η, hη, rfl⟩, hag⟩
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ stageY D lam) x.val := by
    intro U hUo hUsat hxU
    obtain ⟨F₀, hF₀⟩ := exists_clopen_cyl_below hUo hUsat hxU
    let β : StageOrd := Order.succ (F₀.sup fun q ↦ q.1.val)
    have hβlam : β < lam :=
      hlamlim.succ_lt (finset_sup_lt hlamlim.bot_lt fun q _ ↦ q.1.property)
    let V : Set (Iio β → Cantor) :=
      {v | ∀ q : F₀, v ⟨q.val.1.val, Order.lt_succ_of_le
        (Finset.le_sup (f := fun p : Iio lam × ℕ ↦ p.1.val) q.property)⟩ q.val.2 =
          x.val q.val.1.val q.val.2}
    have hVo : IsOpen V := by
      have hEq : V = ⋂ q : F₀,
          (fun v : Iio β → Cantor ↦ v ⟨q.val.1.val, Order.lt_succ_of_le
            (Finset.le_sup (f := fun p : Iio lam × ℕ ↦ p.1.val) q.property)⟩ q.val.2) ⁻¹'
            {x.val q.val.1.val q.val.2} := by
        ext v; simp only [Subtype.forall, Prod.forall, mem_Iio, mem_ofPred_eq, mem_iInter,
            mem_preimage, mem_singleton_iff, V]
      rw [hEq]
      exact isOpen_iInter_of_finite fun q ↦
        (isOpen_discrete _).preimage ((continuous_apply q.val.2).comp (continuous_apply _))
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    obtain ⟨B₀, hB₀, hxB₀, hB₀V⟩ :=
      (isBasis_countableBasis (Iio β → Cantor)).exists_subset_of_mem_open
        (show proj β x.val ∈ V from fun _ ↦ rfl) hVo
    have hB₀o : IsOpen B₀ := (isBasis_countableBasis (Iio β → Cantor)).isOpen hB₀
    have hpreO : IsOpen ((fun z : XSet D ↦ proj β z.val) ⁻¹' B₀) :=
      hB₀o.preimage ((continuous_proj β).comp continuous_subtypeVal)
    obtain ⟨a, haB₀, haA⟩ := mem_closure_iff.1 hx _ hpreO hxB₀
    have hexA : ∃ a' : A, proj β a'.val.val ∈ B₀ := ⟨⟨a, haA⟩, haB₀⟩
    let pB : Σ γ : StageOrd, BType γ := ⟨β, ⟨B₀, hB₀⟩⟩
    let η : StageOrd := idx pB
    have hηlam : η < lam := (hf β ⟨B₀, hB₀⟩).1.trans (hlamf β hβlam)
    have hdiffLam : diffOrd (pickA pB) < lam := (hf β ⟨B₀, hB₀⟩).2.trans (hlamf β hβlam)
    have hseqEq : seq η = (pickA pB).val.val := by
      dsimp only [seq, η]; rw [Equiv.symm_apply_apply]
    have hpickMem : proj β (pickA pB).val.val ∈ B₀ := by
      dsimp only [pickA, pB]
      rw [dite_eq_left_of_eq_true (eq_true hexA)]
      exact hexA.choose_spec
    have hseqU : seq η ∈ U := by
      rw [hseqEq]
      apply hF₀
      intro q hq
      exact hB₀V hpickMem ⟨q, hq⟩
    have hseqIn : seq η ∈ decodeSet D false lam ∩ stageY D lam := by
      refine ⟨?_, ?_⟩
      · rw [hdec0]; exact ⟨η, hηlam, agree_refl lam _⟩
      · rw [hseqEq]; exact XSet_subset_stageY D lam (pickA pB).val.property
    have hseqNe : ¬ Agree lam (seq η) x.val := fun hag ↦ by
      rw [hseqEq] at hag
      exact hdiffOrd (pickA pB) (agree_mono hdiffLam.le hag)
    exact ⟨seq η, ⟨hseqU, hseqIn⟩, hseqNe⟩
  have hcl := fiber_subset_closure_of_decode D hlampos hdecC
    (XSet_subset_stageY D lam x.property) ⟨τ₀, hτ₀lam, hτ₀.symm⟩ hxAcc
  exact ⟨C, hCA, hCc, hcl (agree_refl lam x.val)⟩⟩

/-- `XSet D` has no nontrivial convergent sequence. -/
private theorem not_hasNontrivialConvergentSequence_XSet (D : MFData) :
    ¬ HasNontrivialConvergentSequence (XSet D) := by
  rintro ⟨f, x, hfinj, hftend⟩
  let C : Set (XSet D) := range f \ {x}
  have hCc : C.Countable := (countable_range f).mono sdiff_subset
  have hCne : C.Nonempty := by
    by_cases h0 : f 0 = x
    · exact ⟨f 1, mem_range_self 1, fun h1 ↦ Nat.zero_ne_one (hfinj (h0.trans h1.symm))⟩
    · exact ⟨f 0, mem_range_self 0, h0⟩
  obtain ⟨τ₀, hτ₀⟩ := D.enumC_surj (x.val ⊥)
  have hdiff_ex : ∀ c : C, ∃ δ : StageOrd, ¬ Agree δ c.val.val x.val := fun c ↦ by
    have hne : c.val.val ≠ x.val := fun h ↦ c.property.2 (Subtype.ext h)
    have hex : ∃ ξ : StageOrd, c.val.val ξ ≠ x.val ξ := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨ξ, hξ⟩ := hex
    exact ⟨Order.succ ξ, fun h ↦ hξ (h ξ (Order.lt_succ ξ))⟩
  choose diffOrd hdiffOrd using hdiff_ex
  have : Countable C := hCc.to_subtype
  obtain ⟨μ₁, hμ₁⟩ := exists_bound_of_countable (countable_range diffOrd)
  obtain ⟨lam, hlamgt, hlamlim, hdec0⟩ :=
    exists_stage_decode_countable D (hC₀c := hCc.image Subtype.val)
      (hC₀ne := hCne.image Subtype.val) (max τ₀ μ₁)
  have hlampos : ⊥ < lam := hlamlim.bot_lt
  have hτ₀lam : τ₀ < lam := lt_of_le_of_lt (le_max_left _ _) hlamgt
  have hμ₁lam : μ₁ < lam := lt_of_le_of_lt (le_max_right _ _) hlamgt
  have hdecC : ∀ z ∈ decodeSet D false lam ∩ stageY D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdec0] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ stageY D lam) x.val := by
    intro U hUo _ hxU
    have hpreO : IsOpen (Subtype.val ⁻¹' U : Set (XSet D)) := hUo.preimage continuous_subtypeVal
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 ((tendsto_nhds.1 hftend) _ hpreO hxU)
    have hexn : ∃ n ≥ N, f n ≠ x := by
      by_cases hN0 : f N = x
      · exact ⟨N + 1, Nat.le_succ N, fun h1 ↦ Nat.ne_of_lt (Nat.lt_succ_self N)
          (hfinj (hN0.trans h1.symm))⟩
      · exact ⟨N, le_rfl, hN0⟩
    obtain ⟨n, hnN, hfnx⟩ := hexn
    have hfnC : f n ∈ C := ⟨mem_range_self n, hfnx⟩
    have hfnU : (f n).val ∈ U := hN n hnN
    have hfnIn : (f n).val ∈ decodeSet D false lam ∩ stageY D lam := by
      refine ⟨?_, XSet_subset_stageY D lam (f n).property⟩
      rw [hdec0]
      exact ⟨(f n).val, ⟨f n, hfnC, rfl⟩, agree_refl lam _⟩
    have hfnNe : ¬ Agree lam (f n).val x.val := fun hag ↦ by
      have hlt : diffOrd ⟨f n, hfnC⟩ < lam :=
        (hμ₁ (mem_range_self ⟨f n, hfnC⟩)).trans hμ₁lam
      exact hdiffOrd ⟨f n, hfnC⟩ (agree_mono hlt.le hag)
    exact ⟨(f n).val, ⟨hfnU, hfnIn⟩, hfnNe⟩
  have hcl : {z : XSet D | Agree lam z.val x.val} ⊆ closure C :=
    fiber_subset_closure_of_decode D hlampos hdecC
      (XSet_subset_stageY D lam x.property) ⟨τ₀, hτ₀lam, hτ₀.symm⟩ hxAcc
  have hcardFib : (2 : Cardinal.{0}) ^ ℵ₁ ≤ #(closure C) :=
    (two_pow_aleph_one_le_mk_fiber D (XSet_subset_stageY D lam x.property)).trans
      (Cardinal.mk_le_mk_of_subset hcl)
  have hcomp : IsCompact (insert x (range f)) := hftend.isCompact_insert_range
  have hclSub : closure C ⊆ insert x (range f) :=
    closure_minimal (sdiff_subset.trans (subset_insert x (range f))) hcomp.isClosed
  have hcnt : (closure C).Countable :=
    ((countable_range f).insert x).mono hclSub
  have hle0 : #(closure C) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hcnt.to_subtype
  have hlt : (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ ℵ₁ :=
    Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor ℵ₁)
  exact hlt.not_ge (hcardFib.trans hle0)

/-! ### Public API for `TopologyByExample.MeasureFedorchukZd` -/

/-- Fixed `MFData` chosen from `h : Diamond`. -/
private def chosenData (h : Diamond) : MFData :=
  Classical.choice (exists_mfData h)

/-- Underlying type of the measure-carrying zero-dimensional Fedorchuk compactum under `◇`
(`Type 0`). -/
def Space (h : Diamond) : Type := XSet (chosenData h)

/-- Subspace topology on `Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (XSet (chosenData h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  isCompact_iff_compactSpace.1 (isClosed_XSet (chosenData h)).isCompact

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (XSet (chosenData h)))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_of_isInducing
    (X := XSet (chosenData h)) (Y := Ambient) IsEmbedding.subtypeVal.isInducing

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` has cardinality at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_cardinal {h : Diamond} :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ #(Space h) := by
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis h
  have h0 : (fun _ _ ↦ false : Ambient) ∈ stageY (chosenData h) ⊥ := by
    rw [stageY_bot]; trivial
  rw [hCH]
  exact (two_pow_aleph_one_le_mk_fiber (chosenData h) h0).trans (Cardinal.mk_subtype_le _)

/-- `Space h` does not have cardinality at most `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  (Cardinal.cantor 𝔠).not_ge (two_pow_continuum_le_cardinal.trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite. -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := by
  by_contra hne
  have : IsEmpty (Space h) := not_nonempty_iff.1 hne
  exact not_finite (h := h) inferInstance

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) := by
  classical
  let cylS : Finset (StageOrd × ℕ × Bool) → Set (Space h) :=
    fun F ↦ Subtype.val ⁻¹' cylSpec F
  refine ⟨⟨range cylS, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact (isClopen_cylSpec F).isOpen.preimage continuous_subtypeVal
    · intro x W hxW hWo
      obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hWo
      obtain ⟨F, hF⟩ := exists_clopen_cyl_subset hUo hxW
      let F' : Finset (StageOrd × ℕ × Bool) := F.image fun p ↦ (p.1, p.2, x.val p.1 p.2)
      refine ⟨cylS F', ⟨F', rfl⟩, ?_, fun y hy ↦ hF fun p hp ↦ ?_⟩
      · intro q hq; rcases Finset.mem_image.1 hq with ⟨p, _, rfl⟩; rfl
      · exact hy (p.1, p.2, x.val p.1 p.2) (Finset.mem_image_of_mem _ hp)
  · have hinf : Infinite (StageOrd × ℕ × Bool) := by
      have : Infinite StageOrd := Cardinal.aleph0_le_mk_iff.1
        (cardinal_stageOrd.symm ▸ Cardinal.aleph0_le_aleph 1)
      infer_instance
    have hmk : #(StageOrd × ℕ × Bool) ≤ ℵ₁ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, cardinal_stageOrd, Cardinal.mk_denumerable,
        Cardinal.mk_bool]
      have h2 : (2 : Cardinal.{0}) ≤ ℵ₁ :=
        Cardinal.mk_bool ▸ (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le)
      calc ℵ₁ * (ℵ₀ * 2) ≤ ℵ₁ * (ℵ₁ * ℵ₁) :=
            mul_le_mul_right (mul_le_mul' Cardinal.aleph0_lt_aleph_one.le h2) _
        _ = ℵ₁ := by
            rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
              Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
    calc #(range cylS) ≤ #(Finset (StageOrd × ℕ × Bool)) := Cardinal.mk_range_le
      _ = #(StageOrd × ℕ × Bool) := Cardinal.mk_finset_of_infinite _
      _ ≤ ℵ₁ := hmk
      _ ≤ 𝔠 := Cardinal.aleph_one_le_continuum

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_XSet (chosenData h)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) :=
  not_separableSpace_XSet (chosenData h)

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  countablyTightSpace_XSet (chosenData h)

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_XSet (chosenData h)

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight (countablyTightSpace (h := h))

/-- `Space h` is not perfectly normal (`T₆*`). -/
theorem not_perfectlyNormalSpace {h : Diamond} : ¬ PerfectlyNormalSpace (Space h) := by
  intro _
  have : FirstCountableTopology (Space h) :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : SequentialSpace (Space h) := inferInstance
  have : SequentiallyDiscreteSpace (Space h) :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      (not_hasNontrivialConvergentSequence (h := h))
  have hdisc : DiscreteTopology (Space h) := by
    rw [discreteTopology_iff_forall_isClosed]
    intro S
    refine IsSeqClosed.isClosed fun u x hu htend ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
    exact hN N le_rfl ▸ hu N
  exact not_finite (h := h) (Set.finite_univ_iff.1 isCompact_univ.finite_of_discrete)

end TopologyByExample.MeasureFedorchukZd

/-! ## Shared ZFC helpers for derived spaces -/

namespace TopologyByExample

section MeasureFedorchukHelpers

/-- Generalized Katětov obstruction: if `X` is compact Hausdorff and not perfectly normal, and `Y`
is `T₁` with a non-closed countable subset `C`, then `X × Y` is not completely normal. -/
private theorem not_completelyNormalSpace_prod_of_nonclosed_countable
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [NormalSpace X] [T1Space Y] (hX : ¬ PerfectlyNormalSpace X)
    {C : Set Y} (hCc : C.Countable) {y₀ : Y} (hy₀cl : y₀ ∈ closure C) (hy₀notC : y₀ ∉ C) :
    ¬ CompletelyNormalSpace (X × Y) := by
  intro _
  apply hX
  refine ⟨fun F hF ↦ ?_⟩
  have h₁ : Disjoint (closure (Fᶜ ×ˢ {y₀})) (F ×ˢ C) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ hy₀notC (hpA.2 ▸ hpB.2)
  have h₂ : Disjoint (Fᶜ ×ˢ {y₀}) (closure (F ×ˢ C)) := by
    rw [closure_prod_eq, hF.closure_eq]
    exact disjoint_left.2 fun p hpA hpB ↦ hpA.1 hpB.1
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  have : Countable C := hCc.to_subtype
  let G : C → Set X := fun c ↦ {x : X | (x, c.val) ∈ V}
  have hGo : ∀ c : C, IsOpen (G c) := fun c ↦
    hVo.preimage (continuous_id.prodMk continuous_const)
  have hFeq : F = ⋂ c : C, G c := by
    ext x
    simp only [mem_iInter, G, mem_ofPred_eq]
    refine ⟨fun hxF c ↦ hBV ⟨hxF, c.property⟩, fun hx ↦ by_contra fun hxF ↦ ?_⟩
    obtain ⟨W₁, W₂, hW₁o, hW₂o, hxW₁, hy₀W₂, hWsub⟩ :=
      isOpen_prod_iff.1 hUo x y₀ (hAU ⟨hxF, rfl⟩)
    obtain ⟨c, hcW₂, hcC⟩ := mem_closure_iff.1 hy₀cl W₂ hW₂o hy₀W₂
    exact disjoint_left.1 hUV (hWsub ⟨hxW₁, hcW₂⟩) (hx ⟨c, hcC⟩)
  rw [hFeq]
  exact .iInter_of_isOpen hGo

/-- Product of a ccc space with a separable space is ccc. -/
private theorem ccc_prod_of_ccc_separable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace Y]
    (hXccc : ∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (X × Y)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hSo hSdisj
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense Y
  have hpick : ∀ s : S, ∃ (U : Set X) (V : Set Y),
      IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ U ×ˢ V ⊆ s.val := by
    intro s
    obtain ⟨⟨x, y⟩, hxy⟩ := (hSo s.val s.property).2
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ :=
      isOpen_prod_iff.1 (hSo s.val s.property).1 x y hxy
    exact ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩
  choose U V hUo hVo hUne hVne hUV using hpick
  have hd_ex : ∀ s : S, ∃ d ∈ D, d ∈ V s := fun s ↦ by
    obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (V s) (hVo s) (hVne s)
    exact ⟨d, hdD, hdV⟩
  choose d hdD hdV using hd_ex
  have : Countable D := hDcnt.to_subtype
  have hfiber : ∀ y : D, ({s : S | d s = y.val}).Countable := by
    intro y
    let T : Set (Set X) := (fun s : S ↦ U s) '' {s : S | d s = y.val}
    have hTcnt : T.Countable := by
      refine hXccc T ?_ ?_
      · rintro _ ⟨s, _, rfl⟩
        exact ⟨hUo s, hUne s⟩
      · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
        change Disjoint (U s₁) (U s₂)
        rw [disjoint_left]
        intro x hx₁ hx₂
        have hy1 : y.val ∈ V s₁ := by have h := hdV s₁; rwa [hs₁] at h
        have hy2 : y.val ∈ V s₂ := by have h := hdV s₂; rwa [hs₂] at h
        have h1 : (x, y.val) ∈ s₁.val := hUV s₁ ⟨hx₁, hy1⟩
        have h2 : (x, y.val) ∈ s₂.val := hUV s₂ ⟨hx₂, hy2⟩
        exact disjoint_left.1 (hSdisj s₁.property s₂.property
          (fun heq ↦ hne (congrArg (fun s ↦ U s) (Subtype.ext heq)))) h1 h2
    have : Countable T := hTcnt.to_subtype
    have hinj : Injective (fun s : {s : S | d s = y.val} ↦
        (⟨U s.val, ⟨s.val, s.property, rfl⟩⟩ : T)) := by
      intro s₁ s₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hUne s₁.val
      have heq' : U s₁.val = U s₂.val := congrArg Subtype.val heq
      have hy1 : y.val ∈ V s₁.val := by
        have h := hdV s₁.val; have hEq : d s₁.val = y.val := s₁.property; rwa [hEq] at h
      have hy2 : y.val ∈ V s₂.val := by
        have h := hdV s₂.val; have hEq : d s₂.val = y.val := s₂.property; rwa [hEq] at h
      have h1 : (x, y.val) ∈ s₁.val.val := hUV s₁.val ⟨hx, hy1⟩
      have h2 : (x, y.val) ∈ s₂.val.val :=
        hUV s₂.val ⟨by rw [← heq']; exact hx, hy2⟩
      exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
        (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) h1 h2
    exact Set.countable_coe_iff.1 hinj.countable
  have hScov : (Set.univ : Set S) = ⋃ y : D, {s : S | d s = y.val} := by
    ext s; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨⟨d s, hdD s⟩, rfl⟩
  have : Countable S := Set.countable_univ_iff.1 (hScov ▸ countable_iUnion hfiber)
  exact Set.to_countable S

/-- Closed continuous surjections preserve countable tightness. -/
private theorem countablyTightSpace_of_isClosedMap_surjective
    {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [hA : CountablyTightSpace A] {q : A → B}
    (hq_cont : Continuous q) (hq_closed : IsClosedMap q) (hq_surj : Surjective q) :
    CountablyTightSpace B := ⟨fun S b hb ↦ by
  have hcl_sub : closure S ⊆ q '' closure (q ⁻¹' S) := by
    refine closure_minimal (fun s hs ↦ ?_) (hq_closed _ isClosed_closure)
    obtain ⟨a, rfl⟩ := hq_surj s
    exact ⟨a, subset_closure hs, rfl⟩
  obtain ⟨a, ha_cl, rfl⟩ := hcl_sub hb
  obtain ⟨C₀, hC₀sub, hC₀cnt, haC₀⟩ := hA.out (q ⁻¹' S) a ha_cl
  refine ⟨q '' C₀, ?_, hC₀cnt.image q, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact hC₀sub hx
  · exact image_closure_subset_closure_image hq_cont ⟨a, haC₀, rfl⟩⟩

/-- Product of two `T₁` spaces without nontrivial convergent sequences has no nontrivial
convergent sequence. -/
private theorem not_hasNontrivialConvergentSequence_prod
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y]
    (hX : ¬ HasNontrivialConvergentSequence X) (hY : ¬ HasNontrivialConvergentSequence Y) :
    ¬ HasNontrivialConvergentSequence (X × Y) := by
  have hSDX : SequentiallyDiscreteSpace X :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hX
  have hSDY : SequentiallyDiscreteSpace Y :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hY
  rintro ⟨f, ⟨x, y⟩, hfinj, hftend⟩
  have hx := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.fst ∘ f) x
    ((continuous_fst.tendsto (x, y)).comp hftend)
  have hy := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.snd ∘ f) y
    ((continuous_snd.tendsto (x, y)).comp hftend)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hx.and hy)
  have h1 : f N = (x, y) := Prod.ext (hN N le_rfl).1 (hN N le_rfl).2
  have h2 : f (N + 1) = (x, y) :=
    Prod.ext (hN (N + 1) (Nat.le_succ N)).1 (hN (N + 1) (Nat.le_succ N)).2
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (h1.trans h2.symm))

/-- Complete normality is hereditary along topological embeddings. -/
private theorem completelyNormalSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [CompletelyNormalSpace B] {f : A → B} (hf : IsEmbedding f) :
    CompletelyNormalSpace A where
  completely_normal {S T} hST hTS := by
    have h1 : Disjoint (closure (f '' S)) (f '' T) := by
      rw [disjoint_left]
      rintro _ hcl ⟨t, ht, rfl⟩
      have htS : t ∈ closure S := by
        rw [hf.isInducing.closure_eq_preimage_closure_image]; exact hcl
      exact disjoint_left.1 hST htS ht
    have h2 : Disjoint (f '' S) (closure (f '' T)) := by
      rw [disjoint_left]
      rintro _ ⟨s, hs, rfl⟩ hcl
      have hsT : s ∈ closure T := by
        rw [hf.isInducing.closure_eq_preimage_closure_image]; exact hcl
      exact disjoint_left.1 hTS hs hsT
    obtain ⟨U, V, hUo, hVo, hSU, hTV, hUV⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      ⟨f ⁻¹' U, f ⁻¹' V, hUo.preimage hf.continuous, hVo.preimage hf.continuous,
        fun s hs ↦ hSU ⟨s, hs, rfl⟩, fun t ht ↦ hTV ⟨t, ht, rfl⟩, hUV.preimage f⟩

end MeasureFedorchukHelpers

/-! ## Product `MeasureFedorchukZdProd`: `MeasureFedorchukZd.Space h × Fedorchuk.Space h` -/

namespace MeasureFedorchukZdProd

open OrdinalCombinatorics

/-- Underlying type of the product `MeasureFedorchukZd.Space h × Fedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type :=
  MeasureFedorchukZd.Space h × Fedorchuk.Space h

/-- Product topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) :=
  inferInstanceAs (Nonempty (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  inferInstanceAs (Nontrivial (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  inferInstanceAs (ZeroDimensionalSpace (MeasureFedorchukZd.Space h × Fedorchuk.Space h))

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := MeasureFedorchukZd.weightAtMostContinuum (h := h)
  have := Fedorchuk.weightAtMostContinuum (h := h)
  CompactHausdorff.weightAtMostContinuum_prod

/-- `Space h` does not have cardinality at most `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  let y₀ : Fedorchuk.Space h := Classical.arbitrary (Fedorchuk.Space h)
  have h1 : #(MeasureFedorchukZd.Space h) ≤ #(Space h) :=
    Cardinal.mk_le_of_injective (f := fun z ↦ (z, y₀)) fun _ _ hEq ↦ (Prod.mk.inj hEq).1
  exact MeasureFedorchukZd.not_cardinalityAtMostContinuum (h1.trans hle)

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := Fedorchuk.separableSpace h
  ccc_prod_of_ccc_separable MeasureFedorchukZd.ccc

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) := by
  intro hsep
  have : SeparableSpace (MeasureFedorchukZd.Space h × Fedorchuk.Space h) := hsep
  exact MeasureFedorchukZd.not_separableSpace
    ((Prod.fst_surjective (α := MeasureFedorchukZd.Space h)
      (β := Fedorchuk.Space h)).denseRange.separableSpace continuous_fst)

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := Fedorchuk.countablyTightSpace h
  CompactHausdorff.product_countablyTight_of_compact_t2

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_prod
    MeasureFedorchukZd.not_hasNontrivialConvergentSequence
    Fedorchuk.not_hasNontrivialConvergentSequence

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight (countablyTightSpace (h := h))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬ CompletelyNormalSpace (Space h) := by
  have := Fedorchuk.separableSpace h
  obtain ⟨C, hCc, hCdense⟩ := TopologicalSpace.exists_countable_dense (Fedorchuk.Space h)
  have hex : ∃ y₀ : Fedorchuk.Space h, y₀ ∉ C := by
    by_contra hall
    push Not at hall
    have hEq : C = Set.univ := eq_univ_iff_forall.2 hall
    exact Fedorchuk.not_countable h (Set.countable_univ_iff.1 (hEq ▸ hCc))
  obtain ⟨y₀, hy₀notC⟩ := hex
  have hy₀cl : y₀ ∈ closure C := by rw [hCdense.closure_eq]; trivial
  exact not_completelyNormalSpace_prod_of_nonclosed_countable
    MeasureFedorchukZd.not_perfectlyNormalSpace hCc hy₀cl hy₀notC

end MeasureFedorchukZdProd

/-! ## Pointed cone `MeasureFedorchukCone`: cone over `MeasureFedorchukZd.Space h` with
`ConnectedFedorchuk.Space h` -/

namespace MeasureFedorchukCone

open OrdinalCombinatorics

/-- Existence of a second distinct point of `ConnectedFedorchuk.Space h`. -/
private theorem exists_ne_fedBasePt (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

/-- Underlying type of the connected measure-carrying Fedorchuk cone (`Type 0`). -/
@[expose] def Space (h : Diamond) : Type :=
  PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace
    (PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)))

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is nonempty. -/
theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

/-- `Space h` is nonempty (instance). -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := nonempty

/-- `Space h` is nontrivial. -/
theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

/-- `Space h` is nontrivial (instance). -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := nontrivial

/-- `Space h` is connected (preconnected). -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

/-- `Space h` is connected (instance). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) := preconnectedSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := MeasureFedorchukZd.weightAtMostContinuum (h := h)
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  PointedCone.weightAtMostContinuum

/-- `Space h` does not have cardinality at most `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦ by
  obtain ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have h1 : #(MeasureFedorchukZd.Space h) ≤ #(Space h) :=
    Cardinal.mk_le_of_injective
      (PointedCone.isEmbedding_slice (X := MeasureFedorchukZd.Space h)
        (Y := ConnectedFedorchuk.Space h) (y₀ := fedBasePt h) y₁ hy₁).injective
  exact MeasureFedorchukZd.not_cardinalityAtMostContinuum (h1.trans hle)

/-- `Space h` satisfies the countable chain condition. -/
theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.separableSpace (h := h)
  PointedCone.ccc MeasureFedorchukZd.ccc

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_separableSpace MeasureFedorchukZd.not_separableSpace y₁ hy₁

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  have : T2Space
      (PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
    t2Space (h := h)
  have : CountablyTightSpace (MeasureFedorchukZd.Space h × ConnectedFedorchuk.Space h) :=
    CompactHausdorff.product_countablyTight_of_compact_t2
  have hq_cont : Continuous (PointedCone.quot :
      MeasureFedorchukZd.Space h × ConnectedFedorchuk.Space h → Space h) :=
    PointedCone.continuous_quot
  exact countablyTightSpace_of_isClosedMap_surjective hq_cont hq_cont.isClosedMap
    PointedCone.quot_surjective

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    MeasureFedorchukZd.not_hasNontrivialConvergentSequence
    ConnectedFedorchuk.not_hasNontrivialConvergentSequence

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight (countablyTightSpace (h := h))

/-- `Space h` is not completely normal (`¬T₅*`). -/
theorem not_completelyNormalSpace {h : Diamond} : ¬ CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instT2Space h
  have hHS := ConnectedFedorchuk.hereditarilySeparableSpace (h := h)
  let Y' := {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h}
  have : SeparableSpace Y' := hHS.out {y : ConnectedFedorchuk.Space h | y ≠ fedBasePt h}
  obtain ⟨C, hCc, hCdense⟩ := TopologicalSpace.exists_countable_dense Y'
  have hex : ∃ y₀ : Y', y₀ ∉ C := by
    by_contra hall
    push Not at hall
    have hY'cnt : Countable Y' := Set.countable_univ_iff.1 ((eq_univ_iff_forall.2 hall) ▸ hCc)
    have hcov : (Set.univ : Set (ConnectedFedorchuk.Space h)) =
        insert (fedBasePt h) {y : ConnectedFedorchuk.Space h | y ≠ fedBasePt h} := by
      ext y; simp only [mem_univ, ne_eq, mem_insert_iff, mem_ofPred_eq, em]
    have hcntY : Countable (ConnectedFedorchuk.Space h) :=
      Set.countable_univ_iff.1 (hcov ▸ (Set.countable_coe_iff.1 hY'cnt).insert (fedBasePt h))
    exact ConnectedFedorchuk.not_countable (h := h) hcntY
  obtain ⟨y₀, hy₀notC⟩ := hex
  have hy₀cl : y₀ ∈ closure C := by rw [hCdense.closure_eq]; trivial
  have hnotProd : ¬ CompletelyNormalSpace (MeasureFedorchukZd.Space h × Y') :=
    not_completelyNormalSpace_prod_of_nonclosed_countable
      MeasureFedorchukZd.not_perfectlyNormalSpace hCc hy₀cl hy₀notC
  intro hCN
  have : CompletelyNormalSpace
      (PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := hCN
  exact hnotProd (completelyNormalSpace_of_isEmbedding
    (PointedCone.isOpenEmbedding_of (X := MeasureFedorchukZd.Space h)
      (Y := ConnectedFedorchuk.Space h) (y₀ := fedBasePt h)).isEmbedding)

end MeasureFedorchukCone

end TopologyByExample
