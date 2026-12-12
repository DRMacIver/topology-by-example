/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohn
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.DispersionTailOnePointNat
public import TopologyByExample.Spaces.DispersionTailRudinDowker
public import TopologyByExample.Spaces.DispersionTailSolomonScattered
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.StoneCechRemainder
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Cardinalities of dispersion spaces and ultrafilter constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal
namespace TopologyByExample.DispersionCardinality

theorem compactT1_countable : Countable Spaces.CompactT1NonCompactOpenHomeoSpace.Point := by
  open Spaces.CompactT1NonCompactOpenHomeoSpace in
    let f : Option (Option (ℕ × ℤ)) → Point
      | none => .apex
      | some none => .infinity
      | some (some (r, c)) => .cell r c
    have hf : Function.Surjective f := by
      rintro (_ | _ | ⟨r, c⟩)
      · exact ⟨none, rfl⟩
      · exact ⟨some none, rfl⟩
      · exact ⟨some (some (r, c)), rfl⟩
    exact hf.countable

private theorem tail_surj (X : Type) :
    ∃ f : Option (X × Option ℕ) → DispersionTail X, Function.Surjective f := by
  let f : Option (X × Option ℕ) → DispersionTail X
    | none => .apex
    | some (x, none) => .lim x
    | some (x, some n) => .iso x n
  have hf : Function.Surjective f := by
    rintro (⟨x, n⟩ | x | _)
    · exact ⟨some (x, some n), rfl⟩
    · exact ⟨some (x, none), rfl⟩
    · exact ⟨none, rfl⟩
  exact ⟨f, hf⟩

private theorem tail_countable (X : Type) [Countable X] : Countable (DispersionTail X) := by
  obtain ⟨_, hf⟩ := tail_surj X
  exact hf.countable

theorem tailNat_countable : Countable DispersionTailNat := tail_countable ℕ

theorem tailOnePointNat_countable : Countable DispersionTailOnePointNat := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact tail_countable (OnePoint ℕ)

theorem doubledRationals_countable :
    Countable T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals := inferInstance

private theorem tail_lower (X : Type) : #X ≤ #(DispersionTail X) := by
  apply mk_le_of_injective (f := DispersionTail.lim)
  exact fun _ _ h ↦ DispersionTail.lim.inj h

theorem rudin_not_lt_continuum : ¬ #(DispersionTailRudinDowker) < 𝔠 :=
  not_lt_of_ge (RudinDowker.continuum_le_cardinal.trans (tail_lower _))

theorem dispersionTree_not_countable : ¬ Countable S1ClusterCT2NonUrysohnCM := by
  intro h
  let b := NonUrysohn.pole false
  let f : OmegaOne → S1ClusterCT2NonUrysohnCM := fun a ↦
    .node (.child (.base b) 0 (DeletedTychonoffPlank.mkCoe a (0 : ℕ)))
  have hf : Function.Injective f := by
    intro x y he
    have hy := (CorkscrewDispersionTree.Node.child.inj
      (CorkscrewDispersionTree.node.inj he)).2.2
    exact OnePoint.coe_injective (congrArg (fun z ↦ z.val.1) hy)
  exact not_countable hf.countable

open UltrafilterCorkscrew

private noncomputable def ordinary (a : OmegaOne) : HalfCorkscrew.Ord :=
  ⟨HalfCorkscrew.chart 0 (UltrafilterPlank.mkCoe a .infty), by
    constructor
    · intro h
      cases h
    · intro n he
      have h := HalfCorkscrew.chart_injective 0 he
      exact OnePoint.coe_ne_infty a (congrArg (fun z ↦ z.val.1) h)⟩

private theorem tree_not_countable (B : Type) : ¬ Countable (UltrafilterCorkscrewTree B) := by
  intro h
  let f : OmegaOne → UltrafilterCorkscrewTree B := fun a ↦ .child (.apex 0) (ordinary a)
  have hf : Function.Injective f := by
    intro a b he
    have ho := (UltrafilterCorkscrewTree.child.inj he).2
    have hp := HalfCorkscrew.chart_injective 0 (congrArg Subtype.val ho)
    exact OnePoint.coe_injective (congrArg (fun z ↦ z.val.1) hp)
  exact not_countable hf.countable

theorem irregularTree_not_countable : ¬ Countable UltrafilterCorkscrewTreeIrregularLattice :=
  tree_not_countable _

theorem nonUrysohnTree_not_countable : ¬ Countable UltrafilterCorkscrewTreeNonUrysohn :=
  tree_not_countable _

private theorem cantor_card : #(ℕ → Bool) = 𝔠 := by
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

private theorem continuum_of_layers {X : Type} (i : (ℕ → Bool) → X) (hi : Function.Injective i)
    (f : Option ℕ ⊕ (ℕ × (ℕ → Bool)) → X) (hf : Function.Surjective f) : #X = 𝔠 := by
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) (cantor_card ▸ mk_le_of_injective hi)
  simp only [mk_sum, mk_option, mk_prod, lift_id, mk_nat, cantor_card]
  rw [Cardinal.add_eq_left le_rfl one_le_aleph0,
    Cardinal.mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
    Cardinal.add_eq_right aleph0_le_continuum aleph0_le_continuum]

theorem dispersionCantor_card : #DispersionCantorChain = 𝔠 := by
  refine continuum_of_layers (.layer 0) (fun _ _ he ↦ (DispersionCantorChain.layer.inj he).2)
    (fun | .inl _ => .apex | .inr (m, c) => .layer m c) ?_
  rintro (_ | ⟨m, c⟩)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inr (m, c), rfl⟩

theorem ultrafilterCantor_card : #UltrafilterCantorChain = 𝔠 := by
  refine continuum_of_layers (.layer 0) (fun _ _ he ↦ (UltrafilterCantorChain.layer.inj he).2)
    (fun | .inl none => .infty | .inl (some n) => .nat n | .inr (m, c) => .layer m c) ?_
  rintro (_ | n | ⟨m, c⟩)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inl (some n), rfl⟩
  · exact ⟨.inr (m, c), rfl⟩

theorem doubledCantor_card : #CompactUltrafilterDoubledCantor = 𝔠 := by
  refine continuum_of_layers .base (fun _ _ he ↦ CompactUltrafilterDoubledCantor.base.inj he)
    (fun | .inl none => .infty | .inl (some n) => .nat n
         | .inr (0, c) => .base c | .inr (_ + 1, c) => .dup c) ?_
  rintro (_ | n | c | c)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inl (some n), rfl⟩
  · exact ⟨.inr (0, c), rfl⟩
  · exact ⟨.inr (1, c), rfl⟩

open PointAttachment in
theorem attachedCantor_card : #AttachedDispersionCantorChain = 𝔠 := by
  let p := DispersionCantorChain.apex
  let f : Option DispersionCantorChain → AttachedDispersionCantorChain
    | none => point p
    | some x => base p x
  have hf : Function.Surjective f := by
    intro z
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · exact ⟨some x, rfl⟩
    · exact ⟨none, rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) ?_
  · rw [mk_option, dispersionCantor_card, Cardinal.add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum)]
  · rw [← dispersionCantor_card]
    exact mk_le_of_surjective (retract_surjective p)

open Spaces.WilanskyUltrafilterSpace

private theorem free_card : #Free = 2 ^ 𝔠 := by
  have hu : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  refine le_antisymm ((mk_subtype_le _).trans hu.le) ?_
  let i : StoneCechRemainder → Free := fun u ↦
    ⟨u.val, (Ultrafilter.le_cofinite_or_eq_pure u.val).resolve_right fun ⟨a, ha⟩ ↦
      u.property ⟨a, ha.symm⟩⟩
  rw [← StoneCechRemainder.cardinality]
  exact mk_le_of_injective (f := i) fun _ _ h ↦ Subtype.ext (congrArg (fun z : Free ↦ z.val) h)

theorem wilansky_card : #Space = 2 ^ 𝔠 := by
  have h : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (Cardinal.cantor _).le
  change #(ℕ ⊕ Option (Free × ℕ)) = _
  simp only [mk_sum, mk_option, mk_prod, lift_id, mk_nat, free_card]
  rw [Cardinal.mul_eq_left h h aleph0_ne_zero, Cardinal.add_eq_left h (one_le_aleph0.trans h),
    Cardinal.add_eq_right h h]

theorem wilansky_not_le : ¬ #Space ≤ 𝔠 := by
  rw [wilansky_card]
  exact (Cardinal.cantor _).not_ge

theorem wilansky_le : #Space ≤ 2 ^ 𝔠 := wilansky_card.le

private theorem mul_le {X Y : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) (hy : #Y ≤ c) : #(X × Y) ≤ c := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hx hy).trans_eq (Cardinal.mul_eq_self h)

private theorem add_le {X Y : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) (hy : #Y ≤ c) : #(X ⊕ Y) ≤ c := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hx hy).trans_eq (Cardinal.add_eq_self h)

private theorem opt_le {X : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) : #(Option X) ≤ c := by
  rw [mk_option]
  exact (add_le_add hx (one_le_aleph0.trans h)).trans_eq (Cardinal.add_eq_self h)

private theorem tail_card (X : Type) (h : ℵ₀ ≤ #X) : #(DispersionTail X) = #X := by
  obtain ⟨_, hf⟩ := tail_surj X
  exact le_antisymm ((mk_le_of_surjective hf).trans
    (opt_le h (mul_le h le_rfl (mk_le_aleph0.trans h)))) (tail_lower _)

private theorem solomon_middle_le : #Solomon.Middle ≤ 𝔠 := by
  have he (m : Solomon.Middle) : ∃ u : ℕ → ℝ, range u = m.2.val := by
    obtain ⟨u, _, _, _, hu⟩ := Solomon.family_leftSequence m.2.property
    exact ⟨u, hu⟩
  choose u hu using he
  let f : Solomon.Middle → SolomonInterval × (ℕ → ℝ) := fun m ↦ (m.1, u m)
  have hf : Function.Injective f := by
    rintro ⟨r, s⟩ ⟨r', t⟩ h
    obtain ⟨hr, hu'⟩ := Prod.mk.inj h
    change r = r' at hr
    subst r'
    have hst : s = t := Subtype.ext ((hu ⟨r, s⟩).symm.trans
      ((congrArg Set.range hu').trans (hu ⟨r, t⟩)))
    rw [hst]
  refine (mk_le_of_injective hf).trans (mul_le aleph0_le_continuum ?_ ?_)
  · exact (mk_Ioo_real (show (0 : ℝ) < 1 by norm_num)).le
  · rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]

theorem solomon_card : #DispersionTailSolomonScattered = 𝔠 := by
  have h : #SolomonInterval = 𝔠 := mk_Ioo_real (by norm_num)
  have hi : 𝔠 ≤ #SolomonScattered := h.ge.trans (mk_le_of_injective
    (f := SolomonSystem.Space.isolated) fun _ _ he ↦ SolomonSystem.Space.isolated.inj he)
  let f : Option (SolomonInterval ⊕ Solomon.Middle) → SolomonScattered
    | none => .apex
    | some (.inl x) => .isolated x
    | some (.inr m) => .middle m
  have hf : Function.Surjective f := by
    rintro (x | m | _)
    · exact ⟨some (.inl x), rfl⟩
    · exact ⟨some (.inr m), rfl⟩
    · exact ⟨none, rfl⟩
  exact (tail_card _ (aleph0_le_continuum.trans hi)).trans (le_antisymm
    ((mk_le_of_surjective hf).trans (opt_le aleph0_le_continuum
      (add_le aleph0_le_continuum h.le solomon_middle_le))) hi)

theorem rudin_card : #DispersionTailRudinDowker = #RudinDowker.Space :=
  tail_card _ (aleph0_le_continuum.trans RudinDowker.continuum_le_cardinal)

open Ordinal in
theorem rudin_continuum (h : aleph.{0} ω ≤ 𝔠) : #DispersionTailRudinDowker = 𝔠 :=
  rudin_card.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudin_not_continuum (h : ¬ aleph.{0} ω ≤ 𝔠) : ¬ #DispersionTailRudinDowker = 𝔠 :=
  fun he ↦ RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h (rudin_card.symm.trans he)

open Ordinal in
theorem rudin_power (h : aleph.{0} ω ≤ 2 ^ 𝔠) : #DispersionTailRudinDowker ≤ 2 ^ 𝔠 :=
  rudin_card.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudin_not_power (h : ¬ aleph.{0} ω ≤ 2 ^ 𝔠) : ¬ #DispersionTailRudinDowker ≤ 2 ^ 𝔠 :=
  fun he ↦ RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (rudin_card.ge.trans he)


private theorem tree_lower {X : Type} (h : ¬ Countable X) : aleph 1 ≤ #X :=
  aleph_one_le_iff.mpr (lt_of_not_ge (fun he ↦ h (mk_le_aleph0_iff.mp he)))

private theorem list_le {X : Type} (h : #X ≤ aleph 1) : #(List X) ≤ aleph 1 :=
  (mk_list_le_max _).trans (max_le (aleph0_le_aleph _) h)

open CorkscrewDispersionTree in
theorem dispersionTree_card : #S1ClusterCT2NonUrysohnCM = aleph 1 := by
  let f : NonUrysohn × List (ℤ × DeletedTychonoffPlank) → Node NonUrysohn :=
    fun ⟨b, l⟩ ↦ l.foldr (fun ⟨k, y⟩ w ↦ .child w k y) (.base b)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | base b => exact ⟨(b, []), rfl⟩
    | child w k y ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, (k, y) :: l), rfl⟩
  have hn : #(Node NonUrysohn) ≤ aleph 1 :=
    (mk_le_of_surjective hf).trans (mul_le (aleph0_le_aleph _)
      (mk_le_aleph0.trans (aleph0_le_aleph _)) (list_le (mul_le (aleph0_le_aleph _)
        (mk_le_aleph0.trans (aleph0_le_aleph _)) OrdinalCardinalities.deletedTychonoff.le)))
  let g : Option (Node NonUrysohn) → S1ClusterCT2NonUrysohnCM
    | none => .apex
    | some w => .node w
  have hg : Function.Surjective g := by
    rintro (_ | w)
    · exact ⟨none, rfl⟩
    · exact ⟨some w, rfl⟩
  exact le_antisymm ((mk_le_of_surjective hg).trans (opt_le (aleph0_le_aleph _) hn))
    (tree_lower dispersionTree_not_countable)

private theorem ord_le : #HalfCorkscrew.Ord ≤ aleph 1 := by
  have hc : Countable UltrafilterNat := by
    let u : Option ℕ → UltrafilterNat
      | none => .infty
      | some n => .ofNat n
    have hu : Function.Surjective u := by
      rintro (_ | n)
      · exact ⟨none, rfl⟩
      · exact ⟨some n, rfl⟩
    exact hu.countable
  have h := aleph0_le_aleph.{0} 1
  have hω : #(OnePoint OmegaOne) ≤ aleph 1 := opt_le h OrdinalCardinalities.omegaOne.le
  have hp : #UltrafilterPlank ≤ aleph 1 :=
    (mk_set_le _).trans (mul_le h hω (mk_le_aleph0.trans h))
  let f : Option (ℕ × UltrafilterPlank) → HalfCorkscrew
    | none => .neg
    | some (k, p) => .point k p
  have hf : Function.Surjective f := by
    rintro (_ | ⟨k, p⟩)
    · exact ⟨none, rfl⟩
    · exact ⟨some (k, p), rfl⟩
  exact (mk_subtype_le _).trans ((mk_le_of_surjective hf).trans
    (opt_le h (mul_le h (mk_le_aleph0.trans h) hp)))

private theorem tree_card (B : Type) [Countable B] : #(UltrafilterCorkscrewTree B) = aleph 1 := by
  let f : (ℕ ⊕ B) × List HalfCorkscrew.Ord → UltrafilterCorkscrewTree B :=
    fun ⟨b, l⟩ ↦ l.foldr (fun p w ↦ .child w p) (b.elim .apex .base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []), rfl⟩
    | base b => exact ⟨(.inr b, []), rfl⟩
    | child w p ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, p :: l), rfl⟩
  have h := aleph0_le_aleph.{0} 1
  exact le_antisymm ((mk_le_of_surjective hf).trans
    (mul_le h (mk_le_aleph0.trans h) (list_le ord_le))) (tree_lower (tree_not_countable B))

theorem irregularTree_card : #UltrafilterCorkscrewTreeIrregularLattice = aleph 1 :=
  tree_card _

theorem nonUrysohnTree_card : #UltrafilterCorkscrewTreeNonUrysohn = aleph 1 :=
  tree_card _

end TopologyByExample.DispersionCardinality
