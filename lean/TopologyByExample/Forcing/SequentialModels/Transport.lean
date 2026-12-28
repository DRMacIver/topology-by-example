/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.ProperIteration.Coordinate
public import TopologyByExample.Forcing.SequentialModels.NamedOrder
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Posets of size `ℵ₂` as orders on pairs of ordinals

Let `Q` be a poset in a model such that `Q`, its order and its greatest element have at most `ℵ₂`
hereditary elements. We construct an order `r` on a subset of `{∅} ∪ ω₂ × ω₂` which has the same
generic extensions as `Q`. If `Q` satisfies the isomorphism condition, then so does `r`. For this
the poset `Q` must be definable from `r`, since the condition for `r` speaks about submodels which
contain `r` and isomorphisms which fix `r`. We achieve this by additional conditions `(ξ, η)`, for
`ξ ≠ η`, all of which are equivalent to the greatest element: the set of these pairs describes the
membership relation of the transitive closure of `Q`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration PartitionForcing

/-! ### Definable elements of a submodel -/

/-- An element which is definable by a bounded formula from elements of the first submodel which
are fixed by the isomorphism belongs to this submodel and is fixed by the isomorphism. -/
theorem mem_and_fixed {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h : ZFSet.{u}}
    (H : IsoPair V θ K₁ K₂ h) {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K₁) (hf : ∀ i, apply h (ρ i) = ρ i) {d : ZFSet.{u}}
    (hd : d ∈ heredCardLtIn V θ) (hu : ∀ x, R (envCons x ρ) ↔ x = d) :
    d ∈ K₁ ∧ apply h d = d := by
  have hm : d ∈ K₁ := by
    obtain ⟨φ, -, hφ⟩ := id hR
    refine elemSubmodel_mem_of_unique_def H.left.2.2 (φ := φ) hρ hd fun x hx ↦ ?_
    refine (hφ _ H.trans_hered (envCons x ρ) fun i ↦ ?_).trans (hu x)
    cases i
    · exact hx
    · exact H.left.2.2.1 (hρ _)
  refine ⟨hm, (hu _).mp ?_⟩
  have h1 := (H.transfer hR (ρ := envCons d ρ) fun i ↦ by cases i <;> [exact hm; exact hρ _]).mp
    ((hu d).mpr rfl)
  convert h1 using 1
  funext i
  cases i
  · rfl
  · exact (hf _).symm

/-- An element with a bounded property whose parameters belong to the first submodel can be found
in this submodel. -/
theorem exists_mem_left {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h : ZFSet.{u}}
    (H : IsoPair V θ K₁ K₂ h) {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K₁)
    (he : ∃ x ∈ heredCardLtIn V θ, R (envCons x ρ)) : ∃ x ∈ K₁, R (envCons x ρ) := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hi {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x ρ) ↔ R (envCons x ρ) :=
    hφ _ H.trans_hered _ fun i ↦ by cases i <;> [exact hx; exact H.left.2.2.1 (hρ _)]
  obtain ⟨x, hx, h⟩ := he
  obtain ⟨y, hy, h'⟩ := (H.left.2.2.2 (.ex φ) ρ hρ).mpr ⟨x, hx, (hi hx).mpr h⟩
  exact ⟨y, hy, (hi (H.left.2.2.1 hy)).mp ((H.left.2.2.2 φ _ fun i ↦ by
    cases i <;> [exact hy; exact hρ _]).mp h')⟩

/-! ### Copies of a poset -/

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The function `π` maps the conditions of `R` onto the conditions of `Q`, and the order of `R` is
the preimage of the order of `Q`. -/
structure IsCopy (R Q : ForcingPoset V) (π : ZFSet.{u}) : Prop where
  mem : π ∈ V
  func : ZFSet.IsFunc R.P Q.P π
  onto : ∀ q ∈ Q.P, ∃ a ∈ R.P, apply π a = q
  le_iff : ∀ a ∈ R.P, ∀ b ∈ R.P, R.Le a b ↔ Q.Le (apply π a) (apply π b)

/-- The order `R` satisfies the isomorphism condition for every pair for which `Q` does. -/
def TransfersPic (Q R : ForcingPoset V) : Prop :=
  ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → PicFor Q θ K₁ h → PicFor R θ K₁ h

/-- Pointwise transfer also gives the unrestricted isomorphism condition. -/
theorem TransfersPic.isPicIn {Q R : ForcingPoset V} (ht : TransfersPic Q R) (hQ : IsPicIn V Q) :
    IsPicIn V R :=
  fun θ K₁ K₂ h H ↦ ht θ K₁ K₂ h H (hQ θ K₁ K₂ h H)

namespace IsCopy

/-- The identity witnesses that an order is a copy of itself. -/
theorem refl (P : ForcingPoset V) : IsCopy P P (idFunc P.P) where
  mem := idFunc_mem P.P_mem
  func := (isBijection_idFunc _).1.1
  onto a ha := ⟨a, ha, apply_idFunc ha⟩
  le_iff a ha b hb := by rw [apply_idFunc ha, apply_idFunc hb]

variable {R Q : ForcingPoset V} {π : ZFSet.{u}} (C : IsCopy R Q π)

include C

theorem map_mem {a : ZFSet.{u}} (ha : a ∈ R.P) : apply π a ∈ Q.P := apply_mem_codomain C.func ha

/-- The graph of the map. -/
theorem pair_iff {a q : ZFSet.{u}} (ha : a ∈ R.P) : ZFSet.pair a q ∈ π ↔ apply π a = q := by
  refine ⟨apply_eq_of_mem (isFunction_of_isFunc C.func), ?_⟩
  rintro rfl
  exact pair_apply_mem (isFunction_of_isFunc C.func) ((dom_eq_of_isFunc C.func).symm ▸ ha)

/-- The generic filter for `Q` which is generated by the image of a generic filter for `R`. -/
theorem isGeneric {H : Set ZFSet.{u}} (hH : IsGeneric R H) :
    IsGeneric Q {q | ∃ a ∈ H, apply π a = q} := by
  have hπ := C.mem
  have up {a q : ZFSet.{u}} (ha : a ∈ H) (hq : Q.Le (apply π a) q) :
      ∃ b ∈ H, apply π b = q := by
    obtain ⟨b, hb, rfl⟩ := C.onto q hq.mem_right
    exact ⟨b, hH.upward ha hb ((C.le_iff a (hH.subset ha) b hb).mpr hq), rfl⟩
  refine ⟨⟨?_, up hH.one_mem (Q.le_one _ (C.map_mem R.one_mem_P)), ?_, ?_⟩, fun D hD hDd ↦ ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact C.map_mem (hH.subset ha)
  · rintro _ q ⟨a, ha, rfl⟩ _ hle
    exact up ha hle
  · rintro _ _ ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hca, hcb⟩ := hH.directed ha hb
    exact ⟨_, ⟨c, hc, rfl⟩, (C.le_iff _ (hH.subset hc) _ (hH.subset ha)).mp hca,
      (C.le_iff _ (hH.subset hc) _ (hH.subset hb)).mp hcb⟩
  · obtain ⟨a, ha, haD⟩ := hH.meets_dense (ZFSet.sep (fun a ↦ ∃ d ∈ D, ZFSet.pair a d ∈ π) R.P)
      (sep_mem_of_definable (by zfdef) R.P_mem) fun a ha ↦ by
        obtain ⟨d, hd, hda⟩ := hDd _ (C.map_mem ha)
        obtain ⟨b, hb, rfl⟩ := C.onto d hda.mem_left
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, _, hd, (C.pair_iff hb).mpr rfl⟩,
          (C.le_iff _ hb _ ha).mpr hda⟩
    obtain ⟨haR, d, hd, had⟩ := ZFSet.mem_sep.mp haD
    exact ⟨d, ⟨a, ha, (C.pair_iff haR).mp had⟩, hd⟩

/-- If the set of all sets of conditions of a copy is hereditarily small, then so is that of the
poset. -/
theorem powerset_mem {θ : ZFSet.{u}} (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hω : ZFSet.omega.{u} ∈ θ) (hs : powersetIn V R.P ∈ heredCardLtIn V θ)
    (hQ : Q.P ∈ heredCardLtIn V θ) : powersetIn V Q.P ∈ heredCardLtIn V θ := by
  have hPR := powersetIn_mem R.P_mem
  have hPQ := powersetIn_mem Q.P_mem
  have hπV := C.mem
  have hPV := R.P_mem
  refine mem_heredCardLtIn_of_subset hθ hr hω hPQ (fun c hc ↦ ?_) ?_
  · obtain ⟨hcV, hcs⟩ := (mem_powersetIn Q.P_mem).mp hc
    exact subset_mem_heredCardLtIn_of_mem hθ hr.1 hcV hQ hcs
  obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hs
  refine ⟨μ, hμ, hasInjectionIn_trans hPQ hPR (trans hθ hμ) ?_
    (hasInjectionIn_trans hPR (tc_mem hPR) (trans hθ hμ)
      (hasInjectionIn_of_subset hPR (subset_tc _)) hi)⟩
  let E (c d : ZFSet.{u}) : Prop := ∀ a ∈ R.P, a ∈ d ↔ ∃ q ∈ c, ZFSet.pair a q ∈ π
  have hE {c d : ZFSet.{u}} (h : ZFSet.pair c d ∈ ZFSet.pairSep E (powersetIn V Q.P)
      (powersetIn V R.P)) : d ∈ powersetIn V R.P ∧ E c d := by
    obtain ⟨_, -, _, hd, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hd, h⟩
  refine ⟨ZFSet.pairSep E (powersetIn V Q.P) (powersetIn V R.P),
    pairSep_mem (by unfold E; zfdef) hPQ hPR, ⟨fun z hz ↦ by
      obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, fun c hc ↦ ?_⟩, fun c hc c' hc' d _ h h' ↦ ?_⟩
  · have hcV := ((mem_powersetIn Q.P_mem).mp hc).1
    have hE' : E c (ZFSet.sep (fun a ↦ ∃ q ∈ c, ZFSet.pair a q ∈ π) R.P) := fun a ha ↦
      ZFSet.mem_sep.trans (and_iff_right ha)
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨c, hc, _, (mem_powersetIn R.P_mem).mpr
      ⟨sep_mem_of_definable (by zfdef) R.P_mem, ZFSet.sep_subset⟩, rfl, hE'⟩, fun d hd ↦ ?_⟩
    obtain ⟨hd', h⟩ := hE hd
    ext a
    constructor
    · intro ha
      have haP := ((mem_powersetIn R.P_mem).mp hd').2 ha
      exact (hE' a haP).mpr ((h a haP).mp ha)
    · intro ha
      have haP := (ZFSet.mem_sep.mp ha).1
      exact (h a haP).mpr ((hE' a haP).mp ha)
  · have hsub {c c' : ZFSet.{u}} (hc : c ∈ powersetIn V Q.P) (h : E c d) (h' : E c' d) :
        c ⊆ c' := by
      intro q hq
      obtain ⟨a, ha, rfl⟩ := C.onto q (((mem_powersetIn Q.P_mem).mp hc).2 hq)
      obtain ⟨q', hq', h1⟩ := (h' a ha).mp ((h a ha).mpr ⟨_, hq, (C.pair_iff ha).mpr rfl⟩)
      exact ((C.pair_iff ha).mp h1) ▸ hq'
    exact subset_antisymm (hsub hc (hE h).2 (hE h').2) (hsub hc' (hE h').2 (hE h).2)

/-- A definable copy inherits the isomorphism condition for each individual pair. -/
theorem transfersPic
    (hd : ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → powersetIn V R.P ∈ heredCardLtIn V θ →
      R.P ∈ K₁ → R.le ∈ K₁ → apply h R.P = R.P → apply h R.le = R.le →
        (π ∈ K₁ ∧ apply h π = π) ∧ (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧
          Q.le ∈ K₁ ∧ apply h Q.le = Q.le) :
    TransfersPic Q R := by
  intro θ K₁ K₂ h H hQ hs hP hl hfP hfl p hp hpK
  obtain ⟨⟨hπ, hπf⟩, ⟨hA, hAf⟩, hL, hLf⟩ := hd θ K₁ K₂ h H hs hP hl hfP hfl
  have hθ := H.mem
  have hr := H.regular
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hAH := H.left.2.2.1 hA
  have hsQ := C.powerset_mem hθ hr H.omega hs hAH
  -- The isomorphism commutes with the map.
  have hm {a : ZFSet.{u}} (ha : a ∈ K₁) (haP : a ∈ R.P) : apply π a ∈ K₁ ∧ apply h a ∈ R.P ∧
      apply h (apply π a) = apply π (apply h a) := by
    have hq : apply π a ∈ K₁ := by
      obtain ⟨x, hx, h⟩ := exists_mem_left H (PureDelta0.pair_mem 1 0 2)
        (ρ := fun | 0 => a | _ => π) (fun i ↦ by rcases i with _ | i <;> assumption)
          ⟨_, hHt _ hAH (C.map_mem haP), (C.pair_iff haP).mpr rfl⟩
      rwa [(C.pair_iff haP).mp h]
    have h1 := (H.transfer (PureDelta0.mem 0 1) (ρ := fun | 0 => a | _ => R.P) (fun i ↦ by
      rcases i with _ | i <;> assumption)).mp haP
    have h2 := (H.transfer (PureDelta0.pair_mem 0 1 2)
      (ρ := fun | 0 => a | 1 => apply π a | _ => π) (fun i ↦ by
        rcases i with _ | _ | i <;> assumption)).mp ((C.pair_iff haP).mpr rfl)
    change apply h a ∈ apply h R.P at h1
    change ZFSet.pair (apply h a) (apply h (apply π a)) ∈ apply h π at h2
    rw [hfP] at h1
    rw [hπf] at h2
    exact ⟨hq, h1, ((C.pair_iff h1).mp h2).symm⟩
  obtain ⟨q, hqp, ⟨hq, hgen⟩, hmove⟩ := hQ hsQ hA hL hAf hLf _ (C.map_mem hp)
    (hm hpK hp).1
  obtain ⟨a, ha, rfl⟩ := C.onto q hq
  refine ⟨a, (C.le_iff a ha p hp).mpr hqp, ⟨ha, fun D hD hDs hDd r hra ↦ ?_⟩,
    fun b hb hbP v hva hvb ↦ ?_⟩
  · -- The image of a dense set is dense.
    let D' := ZFSet.sep (fun q ↦ ∃ d ∈ D, ZFSet.pair d q ∈ π) Q.P
    have hD' : D' ∈ K₁ := elemSubmodel_sep_mem_of_pureDelta0 hθ hr H.omega H.left hA
      (R := fun ρ ↦ ∃ d ∈ ρ 1, ZFSet.pair d (ρ 0) ∈ ρ 2)
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)) [D, π]
      (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl <;> assumption) fun x _ ↦ Iff.rfl
    obtain ⟨q', hq', v, hv, hvr, hvq⟩ := hgen D' hD' ZFSet.sep_subset (fun q hq ↦ by
      obtain ⟨b, hb, rfl⟩ := C.onto q hq
      obtain ⟨d, hd, hdb⟩ := hDd b hb
      exact ⟨_, ZFSet.mem_sep.mpr ⟨C.map_mem (hDs hd), d, hd, (C.pair_iff (hDs hd)).mpr rfl⟩,
        (C.le_iff _ (hDs hd) _ hb).mp hdb⟩) _
        ((C.le_iff r (ForcingPoset.Le.mem_left hra) a ha).mp hra)
    obtain ⟨hq'D, hq'K⟩ := ZFSet.mem_inter.mp hq'
    obtain ⟨-, d, hd, hdq⟩ := ZFSet.mem_sep.mp hq'D
    obtain ⟨d, hdK, hd, hdq⟩ := exists_mem_left H
      ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3))
        (ρ := fun | 0 => D | 1 => q' | _ => π) (fun i ↦ by
          rcases i with _ | _ | i <;> assumption)
          ⟨d, hHt _ (H.left.2.2.1 hP) (hDs hd), hd, hdq⟩
    change d ∈ D at hd
    obtain rfl := (C.pair_iff (hDs hd)).mp hdq
    obtain ⟨w, hw, rfl⟩ := C.onto v hv
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdK⟩, w, hw,
      (C.le_iff w hw r (ForcingPoset.Le.mem_left hra)).mpr hvr,
      (C.le_iff w hw d (hDs hd)).mpr hvq⟩
  · obtain ⟨h1, h2, h3⟩ := hm hb hbP
    refine (C.le_iff v hva.mem_left _ h2).mpr (h3 ▸ hmove _ h1 (C.map_mem hbP) _
      ((C.le_iff v hva.mem_left a ha).mp hva) ((C.le_iff v hva.mem_left b hbP).mp hvb))

/-- The isomorphism condition passes to a copy from which the poset and the map are definable. -/
theorem isPicIn (hQ : IsPicIn V Q)
    (hd : ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → powersetIn V R.P ∈ heredCardLtIn V θ →
      R.P ∈ K₁ → R.le ∈ K₁ → apply h R.P = R.P → apply h R.le = R.le →
        (π ∈ K₁ ∧ apply h π = π) ∧ (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧
          Q.le ∈ K₁ ∧ apply h Q.le = Q.le) :
    IsPicIn V R :=
  (C.transfersPic hd).isPicIn hQ

end IsCopy

/-- A copy has the same generic extensions. -/
theorem IsCopy.exists_extend {N : CTM.{u}} {R Q : ForcingPoset N.carrier} {π : ZFSet.{u}}
    (C : IsCopy R Q π) {H : Set ZFSet.{u}} (hH : IsGeneric R H) :
    ∃ H', ∃ hH' : IsGeneric Q H', (N.extend Q hH').carrier = (N.extend R hH).carrier := by
  have hH' := C.isGeneric hH
  refine ⟨_, hH', subset_antisymm ?_ ?_⟩
  · refine genericExtension_subset_of_mem Q hH'.subset
      (subset_genericExtension R hH.one_mem) (N := (N.extend R hH).carrier) ?_
    have hg : genericSet R H ∈ (N.extend R hH).carrier :=
      genericSet_mem_genericExtension R hH.toIsFilter
    have hπ : π ∈ (N.extend R hH).carrier := subset_genericExtension R hH.one_mem C.mem
    refine CSIter.genericSet_mem hH' (subset_genericExtension R hH.one_mem Q.P_mem)
      (Q := fun q ↦ ∃ a ∈ genericSet R H, ZFSet.pair a q ∈ π) (by zfdef) fun q _ ↦ ?_
    refine exists_congr fun a ↦ ?_
    rw [mem_genericSet hH.subset]
    exact and_congr_right fun ha ↦ (C.pair_iff (hH.subset ha)).symm
  · refine genericExtension_subset_of_mem R hH.subset
      (subset_genericExtension Q hH'.one_mem) (N := (N.extend Q hH').carrier) ?_
    have hg : genericSet Q _ ∈ (N.extend Q hH').carrier :=
      genericSet_mem_genericExtension Q hH'.toIsFilter
    have hπ : π ∈ (N.extend Q hH').carrier := subset_genericExtension Q hH'.one_mem C.mem
    refine CSIter.genericSet_mem hH (subset_genericExtension Q hH'.one_mem R.P_mem)
      (Q := fun a ↦ ∃ q ∈ genericSet Q {q | ∃ a ∈ H, apply π a = q}, ZFSet.pair a q ∈ π)
      (by zfdef) fun a ha ↦ ?_
    simp only [mem_genericSet hH'.subset, C.pair_iff ha]
    refine ⟨fun h ↦ ⟨_, ⟨a, h, rfl⟩, rfl⟩, ?_⟩
    rintro ⟨_, ⟨b, hb, rfl⟩, h⟩
    refine hH.upward hb ha ?_
    rw [C.le_iff b (hH.subset hb) a ha, h]
    exact Q.le_refl _ (C.map_mem (hH.subset hb))

end TopologyByExample.Forcing.NamedOrder
