/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Adherence
public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Definability.Choice

/-!
# The list of points of a sequentially compact family

Let `F` be a sequentially compact family of ultrafilters of a transitive model, with sets of natural
numbers as indices, and let `z` be an ultrafilter which does not give the same point as a member of
the family.

* `Omits`: these hypotheses on the relation `R` of being far, the family `F` and the set `z`.
* `Omits.exists_pointList`: under the continuum hypothesis the family is given by a list of `ω₁`
  points in which each sequence of points has a cluster point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R F z : ZFSet.{u}}

/-- The set `R` is a relation of being far, the set `F` gives a sequentially compact family of
ultrafilters, and the ultrafilter `z` does not give the same point as a member of the family. -/
structure Omits (V : Set ZFSet.{u}) [TransitiveModel V] (R F z : ZFSet.{u}) : Prop
    extends FarRel V R where
  /-- The family belongs to the model. -/
  fam_mem : F ∈ V
  /-- The members of the family are ultrafilters. -/
  fam_ultra : ∀ x ∈ realsIn V, IsUltraOn ZFSet.omega (realsIn V) fun A ↦ ZFSet.pair x A ∈ F
  /-- The family is sequentially compact. -/
  compact : IsSeqCompactFamilyOn V ZFSet.omega (realsIn V) R F
  /-- The ultrafilter belongs to the model. -/
  set_mem : z ∈ V
  /-- The set `z` is an ultrafilter. -/
  set_ultra : IsUltraOn ZFSet.omega (realsIn V) (· ∈ z)
  /-- The ultrafilter does not give a point of the family. -/
  not_point : ¬ IsPointOn (realsIn V) R F z

/-- Each model without free sequences in which the internal statement fails has an omitted
point. -/
theorem exists_omits (h : ¬ SeqCompactPointsFullIn V) :
    ∃ R F z, Omits V R F z ∧ NoFree V R := by
  unfold SeqCompactPointsFullIn at h
  push Not at h
  obtain ⟨R, hR, hf, F, hF, hFu, hFc, z, hz, hzu, hp, hn⟩ := h
  exact ⟨R, F, z, ⟨⟨hR, hf⟩, hF, hFu, hFc, hz, hzu, hp⟩, hn⟩

/-- An ultrafilter in the sense of the internal statement. -/
theorem isUltra_of_isUltraOn {U P : ZFSet.{u} → Prop} (h : IsUltraOn ZFSet.omega (realsIn V) U)
    (hP : ∀ W, P W ↔ W ∈ realsIn V ∧ U W) : IsUltra V P := by
  obtain ⟨h1, h2, h3⟩ := h
  have hco {W : ZFSet.{u}} (hW : W ∈ realsIn V) : U (co W) ↔ ¬ U W :=
    h3 W hW _ (co_mem hW) fun n hn ↦ mem_co.trans (and_iff_right hn)
  refine ⟨fun {W} hW ↦ ?_, fun {W W'} hW hW' ↦ ?_, fun {W W'} hW hW' hs ↦ ?_, fun {W} hW ↦ ?_⟩
  · obtain ⟨hW, hU⟩ := (hP W).mp hW
    by_contra! hno
    exact (hco hW).mp (h1 W hW _ (co_mem hW) (fun n hn ↦ (hno n hn).elim) hU) hU
  · obtain ⟨hW, hU⟩ := (hP W).mp hW
    obtain ⟨hW', hU'⟩ := (hP W').mp hW'
    have hi := inter_reals hW hW'
    exact (hP _).mpr ⟨hi, h2 W hW W' hW' _ hi (fun _ _ ↦ ZFSet.mem_inter) hU hU'⟩
  · obtain ⟨hW, hU⟩ := (hP W).mp hW
    exact (hP _).mpr ⟨hW', h1 W hW W' hW' hs hU⟩
  · by_cases hU : U W
    · exact .inl ((hP W).mpr ⟨hW, hU⟩)
    · exact .inr ((hP _).mpr ⟨co_mem hW, (hco hW).mpr hU⟩)

/-- If some sets are far, then the empty set is far from the set of all natural numbers. -/
theorem far_empty_of_far (S : FarRel V R) {A C : ZFSet.{u}} (hA : A ∈ realsIn V)
    (hC : C ∈ realsIn V)
    (h : Far R A C) : Far R ∅ ZFSet.omega := by
  have h0 : (∅ : ZFSet.{u}) ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  obtain ⟨D, hD, h1, h2⟩ := S.between hA hC h
  have h3 := S.symm h0 hD (S.mono h0 hA hD (ZFSet.empty_subset _) h1)
  have h4 := S.mono_right (co_mem hD) h0 hC (ZFSet.empty_subset _) h2
  have he : D ∪ co D = ZFSet.omega := ZFSet.ext fun n ↦ by
    rw [ZFSet.mem_union, mem_co]
    exact ⟨fun h ↦ h.elim (sub_omega hD ·) And.left, fun h ↦
      (Classical.em (n ∈ D)).imp_right fun h' ↦ ⟨h, h'⟩⟩
  exact S.symm omega_reals h0 (he ▸ S.union hD (co_mem hD) h0 h3 h4)

/-- **The list of points.** Under the continuum hypothesis a sequentially compact family is given by
a list of `ω₁` points. If the family omits the point of an ultrafilter `z`, then each point of the
list has a member which is far from a member of `z`. -/
theorem Omits.exists_pointList (S : Omits V R F z) (hCH : CHIn V) :
    ∃ k z', PointList V R k ∧ z' ∈ V ∧ IsUltra V (· ∈ z') ∧ ∀ ξ ∈ aleph1In V,
      ∃ A ∈ realsIn V, In k ξ A ∧ ∃ a ∈ realsIn V, a ∈ z' ∧ Far R A a := by
  have hr := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hR := S.rel_mem
  have hF := S.fam_mem
  obtain ⟨e, he, hef, hes⟩ := chIn_iff_hasSurjectionIn.mp hCH
  have hem {ξ} (hξ : ξ ∈ aleph1In V) : apply e ξ ∈ realsIn V := apply_mem_codomain hef hξ
  have hsurj {x} (hx : x ∈ realsIn V) : ∃ ξ ∈ aleph1In V, apply e ξ = x := by
    obtain ⟨ξ, hξ, h⟩ := hes x hx
    exact ⟨ξ, hξ, apply_eq_of_mem (isFunction_of_isFunc hef) h⟩
  have hd : Definable2 V fun ξ W ↦ ZFSet.pair (apply e ξ) W ∈ F :=
    .mem' (.pair (.apply (.const he) (.var 0)) (.var 1)) (.const hF)
  let k := ZFSet.pairSep (fun ξ W ↦ ZFSet.pair (apply e ξ) W ∈ F) (aleph1In V) (realsIn V)
  have hk : k ∈ V := pairSep_mem hd h1 hr
  have hik {ξ W} : In k ξ W ↔ ξ ∈ aleph1In V ∧ W ∈ realsIn V ∧ ZFSet.pair (apply e ξ) W ∈ F :=
    pair_mem_pairSep
  have hpt {ξ} (hξ : ξ ∈ aleph1In V) : ∃ A ∈ realsIn V, In k ξ A ∧
      ∃ a ∈ realsIn V, a ∈ z ∩ realsIn V ∧ Far R A a := by
    by_contra! hno
    refine S.not_point ⟨_, hem hξ, fun A hA B hB hAB hAz hBF ↦ ?_⟩
    exact hno B hB (hik.mpr ⟨hξ, hB, hBF⟩) A hA (ZFSet.mem_inter.mpr ⟨hAz, hA⟩) (S.symm hA hB hAB)
  obtain ⟨A₀, hA₀, -, a₀, ha₀, -, h₀⟩ := hpt (omega_subset_aleph1In ZFSet.omega_zero)
  refine ⟨k, z ∩ realsIn V, { S.toFarRel with
    far_empty := far_empty_of_far S.toFarRel hA₀ ha₀ h₀
    idx_mem := h1
    filt_mem := hk
    filt_sub := fun x hx ↦ by
      obtain ⟨ξ, hξ, W, hW, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hW⟩
    isUltra := fun {ξ} hξ ↦ isUltra_of_isUltraOn (S.fam_ultra _ (hem hξ)) fun W ↦
      hik.trans (and_iff_right hξ)
    cluster := fun f hf hff ↦ ?_
    dense := ?_ }, inter_mem S.set_mem hr, isUltra_of_isUltraOn S.set_ultra fun W ↦
      ZFSet.mem_inter.trans and_comm, fun ξ hξ ↦ hpt hξ⟩
  · -- the cluster point is the limit of a subsequence
    have hfm {n} (hn : n ∈ ZFSet.omega) : apply f n ∈ aleph1In V := apply_mem_codomain hff hn
    have hs : Definable2 V fun n m ↦ m ∈ apply e (apply f n) :=
      .mem' (.var 1) (.apply (.const he) (.apply (.const hf) (.var 0)))
    have hsm {n m} : ZFSet.pair n m ∈ ZFSet.pairSep (fun n m ↦ m ∈ apply e (apply f n)) ZFSet.omega
        ZFSet.omega ↔ n ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧ m ∈ apply e (apply f n) :=
        pair_mem_pairSep
    obtain ⟨b, hb, hbu, x, hx, h⟩ := S.compact.2 _ (pairSep_mem hs hω hω)
    obtain ⟨ξ, hξ, rfl⟩ := hsurj hx
    refine ⟨ξ, hξ, fun A hA a ha hAa hξa m hm ↦ ?_⟩
    obtain ⟨l, hl, h⟩ := h a ha A hA (S.symm hA ha hAa) (hik.mp hξa).2.2
    obtain ⟨N, hN, hNm⟩ := omega_max hm hl
    obtain ⟨n, hn, hNn⟩ := hbu N hN
    have hnω := sub_omega hb hn
    obtain ⟨hmn, hln⟩ := hNm n hnω hNn
    refine ⟨n, hnω, hmn, fun hA' ↦ h n hn hln _ (hem (hfm hnω)) (fun i hi ↦ ?_) (hik.mp hA').2.2⟩
    exact ⟨fun h ↦ hsm.mpr ⟨hnω, hi, h⟩, fun h ↦ (hsm.mp h).2.2⟩
  · -- the points of the natural numbers are dense
    have hD : Definable2 V fun n ξ ↦ ∀ A ∈ realsIn V, ∀ B ∈ realsIn V, ZFSet.pair A B ∈ R → n ∈ A →
        ZFSet.pair (apply e ξ) B ∉ F :=
      .ball' (.const hr) (.ball' (.const hr) (.imp (.mem' (.pair (.var 1) (.var 0)) (.const hR))
        (.imp (.mem' (.var 2) (.var 1)) (.not (.mem' (.pair (.apply (.const he) (.var 3)) (.var 0))
          (.const hF))))))
    obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable hω h1 hD fun n hn ↦ by
      obtain ⟨x, hx, h⟩ := S.compact.1 n hn
      obtain ⟨ξ, hξ, rfl⟩ := hsurj hx
      exact ⟨ξ, hξ, h⟩
    have hT : Definable1 V fun x ↦ x = x := .eq' (.var 0) (.var 0)
    have hgd : Definable2 V fun y x ↦ y = apply g x := (DefTerm.apply (.const hg) (.var 0)).graph
    obtain ⟨hE, hEc⟩ := image_countable hT hgd (fun x hx ↦ apply_mem hg hx) hω
      isCountableIn_omega h1
    refine ⟨_, hE, fun η hη ↦ (ZFSet.mem_sep.mp hη).1, hEc, fun A hA hEA a ha hAa ↦ ?_⟩
    refine (ZFSet.eq_empty a).mpr fun n hn ↦ ?_
    have hnω := sub_omega ha hn
    have hη := hEA _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hnω, n, hnω, rfl, rfl⟩)
    exact h n hnω a ha A hA (S.symm hA ha hAa) hn (hik.mp hη).2.2

end TopologyByExample.Forcing.CompactPoints
