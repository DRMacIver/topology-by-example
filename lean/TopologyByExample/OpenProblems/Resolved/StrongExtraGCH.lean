/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.StrongExtraTrim

/-!
# Strong extraresolvability under GCH, TBE-OP-3063

Let `κ` be the least size of a nonempty open set, and let `ν` be the
least size of a somewhere dense set. García-Ferreira and Hrušák show
that `ν = κ` under GCH for a crowded strongly extraresolvable space.
Indeed, if `ν < κ`, the Hausdorff bound gives `κ ≤ 2^(2^ν)`, whence
`κ^ν = κ`. But on an open set of size `κ`, each of the more than `κ`
dense sets contains a different subset of size `ν`.

To obtain maximal resolvability it remains to make `κ` of the dense
sets disjoint by deleting fewer than `κ` points from each. The regular
case was also proved by García-Ferreira and Hrušák. The block argument
in `StrongExtraTrim` handles the singular case.

Reference: S. García-Ferreira and M. Hrušák, *On resolvability and
extraresolvability*, Topology Proceedings 39 (2012), Lemma 3.7 and
Corollary 3.9.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Order Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {X : Type} [TopologicalSpace X]

private theorem somewhere {A U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (h : U ⊆ closure A) : ¬ IsNowhereDense A :=
  (hne.mono (interior_maximal h ho)).ne_empty

private theorem infinite [T1Space X] (hc : IsCrowded X)
    {A : Set X} (ha : ¬ IsNowhereDense A) : ℵ₀ ≤ #A := by
  by_contra! h
  have hf : A.Finite := lt_aleph0_iff_subtype_finite.mp h
  unfold IsNowhereDense at ha
  rw [hf.isClosed.closure_eq] at ha
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp ha
  have he : interior A \ (A \ {x}) = {x} := by
    ext y
    constructor
    · exact fun hy ↦ Classical.byContradiction fun hne ↦ hy.2 ⟨interior_subset hy.1, hne⟩
    · rintro rfl
      exact ⟨hx, fun h' ↦ h'.2 rfl⟩
  apply hc x
  rw [← he]
  exact isOpen_interior.sdiff (hf.subset sdiff_subset).isClosed

private theorem closure_bound [T2Space X] {A : Set X} (ha : ℵ₀ ≤ #A) :
    #(closure A) ≤ 2 ^ ((2 : Cardinal.{0}) ^ #A) := by
  have hd : Cardinals.density (closure A) ≤ #A := by
    refine (Cardinals.density_le_iff ha).mpr ⟨Subtype.val ⁻¹' A, ?_,
      mk_preimage_of_injective _ _ Subtype.val_injective⟩
    rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.mpr subset_closure]
  exact (Cardinals.mk_le_card _).trans ((Cardinals.card_le_two_pow_two_pow_density _).trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hd)))

private theorem power_bound (h : Cardinals.GCH.{0}) {μ κ : Cardinal.{0}}
    (hm : ℵ₀ ≤ μ) (hlt : μ < κ) (hk : κ ≤ 2 ^ ((2 : Cardinal.{0}) ^ μ)) : κ ^ μ ≤ κ := by
  have hm' := hm.trans (cantor μ).le
  have hle : 2 ^ μ ≤ κ := by rw [h μ hm]; exact succ_le_of_lt hlt
  rcases hle.eq_or_lt with rfl | hlt'
  · rw [← power_mul, mul_eq_self hm]
  have he : κ = 2 ^ ((2 : Cardinal.{0}) ^ μ) := by
    refine le_antisymm hk ?_
    rw [h _ hm']
    exact succ_le_of_lt hlt'
  rw [he, ← power_mul, mul_eq_left hm' (cantor μ).le (aleph0_pos.trans_le hm).ne']

private theorem large [T2Space X] (h : Cardinals.GCH.{0}) (hc : IsCrowded X)
    {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (hmin : ∀ V : Set X, IsOpen V → V.Nonempty → #U ≤ #V)
    {I : Type} (D : I → Set X) (hd : ∀ i, Dense (D i))
    (hint : ∀ i j, i ≠ j → ∀ A : Set X, ¬ IsNowhereDense A → #(D i ∩ D j : Set X) < #A)
    (hI : #U < #I) : ∀ A : Set X, ¬ IsNowhereDense A → #U ≤ #A := by
  classical
  let W := {A : Set X | ¬ IsNowhereDense A}
  have hw : W.Nonempty := ⟨U, somewhere ho hne subset_closure⟩
  obtain ⟨A, ha, hleast⟩ := (wellFounded_lt.onFun (f := fun A : Set X ↦ #A)).has_min W hw
  have hsmall (B : Set X) (hb : ¬ IsNowhereDense B) : #A ≤ #B :=
    le_of_not_gt (hleast B hb)
  suffices #U ≤ #A from fun B hb ↦ this.trans (hsmall B hb)
  by_contra! hlt
  have hi := infinite hc ha
  have hbound : #U ≤ 2 ^ ((2 : Cardinal.{0}) ^ #A) :=
    (hmin _ isOpen_interior (Set.ne_empty_iff_nonempty.mp ha)).trans
      ((mk_le_mk_of_subset interior_subset).trans (closure_bound hi))
  have he (i : I) : Nonempty (A ↪ (U ∩ D i : Set X)) :=
    (le_def _ _).mp (hsmall _ (somewhere ho hne ((hd i).open_subset_closure_inter ho)))
  let e (i : I) := Classical.choice (he i)
  let f (i : I) (x : A) : U := ⟨(e i x).val, (e i x).property.1⟩
  have inj : Function.Injective f := by
    intro i j hij
    by_contra hne'
    let g (x : A) : (D i ∩ D j : Set X) :=
      ⟨(f i x).val, (e i x).property.2, by rw [hij]; exact (e j x).property.2⟩
    have hgi : Function.Injective g := fun _ _ hxy ↦
      (e i).injective (Subtype.ext (congrArg (fun z : (D i ∩ D j : Set X) ↦ z.val) hxy))
    exact (hint _ _ hne' _ ha).not_ge (mk_le_of_injective hgi)
  apply hI.not_ge
  refine (mk_le_of_injective inj).trans ?_
  rw [mk_arrow, lift_id, lift_id]
  exact power_bound h hi hlt hbound

/-- Under GCH, every crowded Hausdorff strongly extraresolvable space
is maximally resolvable, even when the dispersion character is singular. -/
public theorem maximal [T2Space X] (h : Cardinals.GCH.{0}) (hc : IsCrowded X)
    (he : IsStronglyExtraresolvable X) : IsMaximallyResolvable X := by
  obtain ⟨I, D, hd, hint, V, hv, hvn, hvi⟩ := he
  let W := {A : Set X | IsOpen A ∧ A.Nonempty}
  obtain ⟨U, ⟨ho, hn⟩, hu⟩ := (wellFounded_lt.onFun (f := fun A : Set X ↦ #A)).has_min W
    ⟨V, hv, hvn⟩
  have hmin (A : Set X) (ha : IsOpen A) (hne : A.Nonempty) : #U ≤ #A :=
    le_of_not_gt (hu _ ⟨ha, hne⟩)
  have hI := (hmin V hv hvn).trans_lt hvi
  have hlarge := large h hc ho hn hmin D hd hint hI
  have hs := somewhere (A := U) ho hn subset_closure
  have hp (hsing : (#U).IsSingular) (μ : Cardinal.{0}) (hi : ℵ₀ ≤ μ) (hlt : μ < #U) :
      2 ^ μ < #U := by
    rw [h μ hi]
    exact hsing.isSuccLimit.succ_lt hlt
  obtain ⟨Y, F, hy, hrem, hdis⟩ := trim (infinite hc hs) hp hI D
    fun i j hij ↦ hint i j hij U hs
  refine ⟨Y, fun A ha hn' ↦ hy.le.trans (hmin A ha hn'), ⟨U, ho, hn, hy.ge⟩,
    F, fun y ↦ dense_iff_inter_open.mpr ?_, hdis⟩
  obtain ⟨a, ha⟩ := hrem y
  intro O hO hne
  by_contra hempty
  have hsub : O ∩ D a ⊆ D a \ F y :=
    fun x hx ↦ ⟨hx.2, fun hf ↦ hempty ⟨x, hx.1, hf⟩⟩
  exact ha.not_ge ((hlarge _ (somewhere hO hne ((hd a).open_subset_closure_inter hO))).trans
    (mk_le_mk_of_subset hsub))

/-- The negative consistency direction for TBE-OP-3063. -/
public theorem not_of_gch (h : Cardinals.GCH.{0}) :
    ¬ ComfortGarciaFerreiraStronglyExtraresolvableNotMaxResolvable := by
  rintro ⟨X, t, hX, hc, he, hn⟩
  exact hn (maximal h hc he)

end TopologyByExample.OpenProblems.Resolved.StrongExtra
