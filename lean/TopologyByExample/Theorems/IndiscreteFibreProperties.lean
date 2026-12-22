/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuotientLifts
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CardinalBoundTransfers
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Operators.IndiscreteBlowUps
import Mathlib.Tactic.TypeStar

/-!
# Point properties of indiscrete products and single-point blow-ups

Indiscrete products `X × I` and single-point blow-ups have the same Kolmogorov quotient as `X`,
but enlarge its fibres. This file records what happens to properties which count points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function SeparationQuotient Cardinal

universe u

namespace TopologyByExample

namespace IndiscreteProducts

/-! ### Cardinal arithmetic -/

private theorem mul_eq_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h0 : κ ≠ 0) (h : κ < μ) :
    a * κ = μ ↔ a = μ := by
  constructor
  · intro he
    have ha : ℵ₀ ≤ a := by
      by_contra! ha
      by_cases hk : κ < ℵ₀
      · exact ((mul_lt_aleph0 ha hk).trans_le hμ).ne he
      · have hk' := not_lt.mp hk
        exact (mul_lt_of_lt (hk'.trans h.le) (ha.trans_le (hk'.trans h.le)) h).ne he
    have hle : a ≤ μ := (le_mul_right h0).trans he.le
    refine hle.eq_of_not_lt fun hlt ↦ ?_
    exact (mul_lt_of_lt hμ hlt h).ne he
  · rintro rfl
    exact mul_eq_left hμ h.le h0

private theorem mul_le_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h0 : κ ≠ 0) (h : κ ≤ μ) :
    a * κ ≤ μ ↔ a ≤ μ :=
  ⟨fun ha ↦ (le_mul_right h0).trans ha,
    fun ha ↦ (mul_le_mul' ha h).trans (mul_eq_self hμ).le⟩

private theorem mul_lt_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h0 : κ ≠ 0) (h : κ < μ) :
    a * κ < μ ↔ a < μ :=
  ⟨fun ha ↦ (le_mul_right h0).trans_lt ha, fun ha ↦ mul_lt_of_lt hμ ha h⟩

private theorem add_eq_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h : κ < μ) :
    a + κ = μ ↔ a = μ := by
  constructor
  · intro he
    have hle : a ≤ μ := (self_le_add_right _ _).trans he.le
    exact hle.eq_of_not_lt fun hlt ↦ (add_lt_of_lt hμ hlt h).ne he
  · rintro rfl
    exact add_eq_left hμ h.le

private theorem add_le_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h : κ ≤ μ) :
    a + κ ≤ μ ↔ a ≤ μ :=
  ⟨fun ha ↦ (self_le_add_right _ _).trans ha,
    fun ha ↦ (add_le_add ha h).trans (add_eq_self hμ).le⟩

private theorem add_lt_iff {a κ μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (h : κ < μ) :
    a + κ < μ ↔ a < μ :=
  ⟨fun ha ↦ (self_le_add_right _ _).trans_lt ha, fun ha ↦ add_lt_of_lt hμ ha h⟩

private theorem aleph0_le_two_pow : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor _).le

private theorem mk_indiscreteBool : #(IndiscreteBool.{u}) = 2 := by
  have h := mk_congr (IndiscreteBool.equivBool.{u}.trans Equiv.ulift.{u, 0}.symm)
  rw [mk_uLift, mk_bool] at h
  simpa only [lift_ofNat] using h

private theorem mk_times (X I : Type u) : #(X × I) = #X * #I := by
  rw [mk_prod, lift_id, lift_id]

/-! ### Group structures -/

/-- Exchanging two indistinguishable points is a homeomorphism. -/
private noncomputable def swapHomeo {X : Type u} [TopologicalSpace X] [DecidableEq X] (a b : X)
    (h : Inseparable a b) : X ≃ₜ X :=
  have hc : Continuous (Equiv.swap a b) := continuous_def.mpr fun U hU ↦ by
    have : Equiv.swap a b ⁻¹' U = U := by
      ext z
      rw [mem_preimage, Equiv.swap_apply_def]
      split_ifs with h1 h2
      · rw [h1]
        exact (h.mem_open_iff hU).symm
      · rw [h2]
        exact h.mem_open_iff hU
      · exact Iff.rfl
    rwa [this]
  ⟨Equiv.swap a b, hc, by
    change Continuous (Equiv.swap a b).symm
    rwa [Equiv.symm_swap]⟩

section Products

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I]

/-- A homeomorphism of the base, with an arbitrary permutation of each fibre. -/
private def fibred (h : X ≃ₜ X) (σ : X → Equiv.Perm I) : X × I ≃ₜ X × I where
  toFun p := (h p.fst, σ p.fst p.snd)
  invFun p := (h.symm p.fst, (σ (h.symm p.fst)).symm p.snd)
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun :=
    (h.continuous.comp continuous_fst).prodMk (continuous_of_indiscreteTopology)
  continuous_invFun :=
    (h.symm.continuous.comp continuous_fst).prodMk (continuous_of_indiscreteTopology)

private theorem nonempty_commGroup_of_nonempty (I : Type u) [Nonempty I] :
    Nonempty (CommGroup I) := by
  cases finite_or_infinite I
  · obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin I
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 :=
      Nat.exists_eq_succ_of_ne_zero fun h ↦ (h ▸ e (Classical.arbitrary I)).elim0
    exact ⟨(e.trans Multiplicative.ofAdd).commGroup⟩
  · have hc : #(I →₀ ULift.{u} ℤ) = #I := by
      rw [mk_finsupp_of_infinite, mk_uLift, mk_int, lift_aleph0]
      exact max_eq_left (aleph0_le_mk I)
    obtain ⟨e⟩ := Cardinal.eq.mp hc.symm
    exact ⟨(e.trans Multiplicative.ofAdd).commGroup⟩

/-- An indiscrete product of a space with a compatible group structure has one. -/
theorem topologicalGroup [Nonempty I] (h : AdmitsTopologicalGroupStructure X) :
    AdmitsTopologicalGroupStructure (X × I) := by
  obtain ⟨_, _⟩ := h.out
  obtain ⟨_⟩ := nonempty_commGroup_of_nonempty I
  have : IsTopologicalGroup I :=
    { continuous_mul := continuous_of_indiscreteTopology
      continuous_inv := continuous_of_indiscreteTopology }
  exact ⟨inferInstance, inferInstance⟩

/-- An indiscrete product of a real vector space topology with a factor of size at least the
continuum is a real vector space topology. -/
theorem realVectorTopology (hI : 𝔠 ≤ #I) (h : RealVectorTopologySpace X) :
    RealVectorTopologySpace (X × I) := by
  obtain ⟨_, _, _, _⟩ := h.out
  have : Infinite I := infinite_iff.mpr (aleph0_le_continuum.trans hI)
  have hc : #(I →₀ ULift.{u} ℝ) = #I := by
    rw [mk_finsupp_of_infinite, mk_uLift, mk_real, lift_continuum]
    exact max_eq_left hI
  obtain ⟨e⟩ := Cardinal.eq.mp hc.symm
  let e' : I ≃ (I →₀ ℝ) := e.trans (Finsupp.mapRange.equiv Equiv.ulift rfl)
  let : AddCommGroup I := e'.addCommGroup
  let : Module ℝ I := e'.addEquiv.module ℝ
  have : IsTopologicalAddGroup I :=
    { continuous_add := continuous_of_indiscreteTopology
      continuous_neg := continuous_of_indiscreteTopology }
  have : ContinuousSMul ℝ I := ⟨continuous_of_indiscreteTopology⟩
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-! ### Reflection along a finite factor -/

private abbrev Fibre (x : X) : Type u :=
  {z : X // SeparationQuotient.mk z = SeparationQuotient.mk x}

private def fibreProdEquiv [Nonempty I] (p : X × I) : Fibre p ≃ Fibre p.fst × I where
  toFun q := (⟨q.val.fst, mk_eq_mk.mpr ((mk_eq_mk.mp q.property).map continuous_fst)⟩,
    q.val.snd)
  invFun q := ⟨(q.fst.val, q.snd), mk_eq_mk.mpr ((mk_eq_mk.mp q.fst.property).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _))⟩
  left_inv _ := rfl
  right_inv _ := rfl

private theorem mk_fibre_map [Nonempty I] (f : X × I ≃ₜ X × I) (p : X × I) :
    #(Fibre p.fst) * #I = #(Fibre (f p).fst) * #I := by
  rw [← mk_times, ← mk_times]
  refine mk_congr ((fibreProdEquiv p).symm.trans (Equiv.trans ?_ (fibreProdEquiv (f p))))
  refine f.toEquiv.subtypeEquiv fun q ↦ ?_
  simp only [mk_eq_mk, Homeomorph.coe_toEquiv]
  exact (f.isInducing.inseparable_iff).symm

private theorem le_of_mul_eq_mul {a b n : Cardinal.{u}} (h0 : n ≠ 0) (hn : n < ℵ₀)
    (h : a * n = b * n) : a ≤ b := by
  by_cases hb : ℵ₀ ≤ b
  · exact (le_mul_right h0).trans (h.le.trans ((mul_le_iff hb h0 (hn.le.trans hb)).mpr le_rfl))
  have ha : a < ℵ₀ := by
    refine (le_mul_right h0).trans_lt ?_
    rw [h]
    exact mul_lt_aleph0 (not_le.mp hb) hn
  obtain ⟨m, rfl⟩ := lt_aleph0.mp ha
  obtain ⟨k, rfl⟩ := lt_aleph0.mp (not_le.mp hb)
  obtain ⟨l, rfl⟩ := lt_aleph0.mp hn
  have hl : l ≠ 0 := by simpa using h0
  have : m * l = k * l := by exact_mod_cast h
  exact (Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hl) this ▸ le_rfl)

private theorem exists_base [Nonempty I] [Finite I] (f : X × I ≃ₜ X × I) (i : I) :
    ∃ g : X ≃ₜ X, ∀ x, Inseparable (g x) (f (x, i)).fst := by
  have hfib (x : X) : Nonempty (Fibre x ≃ Fibre (f (x, i)).fst) := by
    have h := mk_fibre_map f (x, i)
    have hn : #I ≠ 0 := mk_ne_zero I
    have hl : #I < ℵ₀ := lt_aleph0_of_finite I
    exact Cardinal.eq.mp (le_antisymm (le_of_mul_eq_mul hn hl h) (le_of_mul_eq_mul hn hl h.symm))
  have hind (a b : X) (h : Inseparable a b) : Inseparable (f (a, i)).fst (f (b, i)).fst :=
    (((h.prod (Inseparable.refl i)).map f.continuous).map continuous_fst)
  let e₀ := separationQuotientProdIndiscreteEquiv X I
  let E := e₀.symm.trans ((QuotientLifts.descend f).trans e₀)
  have hE (x : X) : E (SeparationQuotient.mk x) = SeparationQuotient.mk (f (x, i)).fst := by
    have hx : e₀.symm (SeparationQuotient.mk x) = SeparationQuotient.mk (x, i) := by
      apply e₀.injective
      rw [e₀.apply_symm_apply]
      rfl
    change e₀ (QuotientLifts.descend f (e₀.symm (SeparationQuotient.mk x))) = _
    rw [hx]
    rfl
  have hp : QuotientLifts.Preserves E := by
    intro q
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨c⟩ := hfib x
    exact ⟨c.trans (Equiv.subtypeEquivRight fun z ↦ by rw [hE])⟩
  obtain ⟨g, hg⟩ := (QuotientLifts.lift_iff E).mpr hp
  refine ⟨g, fun x ↦ mk_eq_mk.mp ?_⟩
  rw [← hE, ← hg, QuotientLifts.descend_mk]

private theorem exists_move [Nonempty I] [Finite I] (f : X × I ≃ₜ X × I) {a b : X} {i j : I}
    (h : f (a, i) = (b, j)) : ∃ g : X ≃ₜ X, g a = b := by
  classical
  obtain ⟨g, hg⟩ := exists_base f i
  have hi : Inseparable (g a) b := by simpa only [h] using hg a
  exact ⟨g.trans (swapHomeo _ _ hi), Equiv.swap_apply_left _ _⟩

private theorem homogeneous_of_finite_factor [Finite I] [Nonempty I]
    (h : HomogeneousSpace (X × I)) : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let i := Classical.arbitrary I
  obtain ⟨f, hf⟩ := h.out (x, i) (y, i)
  exact exists_move f hf

/-- A space whose fibres over its Kolmogorov quotient all have the same size is the quotient
times an indiscrete fibre. -/
private theorem exists_homeo_quotient_prod (x : X) [TopologicalSpace (Fibre x)]
    [IndiscreteTopology (Fibre x)] (h : ∀ y : X, Nonempty (Fibre y ≃ Fibre x)) :
    Nonempty (X ≃ₜ SeparationQuotient X × Fibre x) := by
  have hq (q : SeparationQuotient X) :
      Nonempty ({z : X // SeparationQuotient.mk z = q} ≃ Fibre x) := by
    obtain ⟨y, rfl⟩ := surjective_mk q
    exact h y
  let e : X ≃ SeparationQuotient X × Fibre x :=
    (Equiv.sigmaFiberEquiv SeparationQuotient.mk).symm.trans
      ((Equiv.sigmaCongrRight fun q ↦ (hq q).some).trans (Equiv.sigmaEquivProd _ _))
  have he (z : X) : (e z).fst = SeparationQuotient.mk z := rfl
  have hc : Continuous e :=
    (SeparationQuotient.continuous_mk.congr fun z ↦ (he z).symm).prodMk
      continuous_of_indiscreteTopology
  have hi : IsInducing e := IsInducing.of_comp hc continuous_fst
    (show IsInducing (Prod.fst ∘ e) from isInducing_mk)
  exact ⟨e.toHomeomorphOfIsInducing hi⟩

/-- A finite indiscrete factor neither creates nor destroys compatible group structures. -/
theorem topologicalGroup_iff [Finite I] [Nonempty I] :
    AdmitsTopologicalGroupStructure (X × I) ↔ AdmitsTopologicalGroupStructure X := by
  refine ⟨fun h ↦ ?_, topologicalGroup⟩
  obtain ⟨_, _⟩ := h.out
  have hh : HomogeneousSpace (X × I) := ⟨fun p q ↦ ⟨Homeomorph.mulLeft (q * p⁻¹), by simp⟩⟩
  have hX := homogeneous_of_finite_factor hh
  obtain ⟨x⟩ : Nonempty X := ⟨(1 : X × I).fst⟩
  let : TopologicalSpace (Fibre x) := ⊤
  have : IndiscreteTopology (Fibre x) := ⟨rfl⟩
  have hfib (y : X) : Nonempty (Fibre y ≃ Fibre x) := by
    obtain ⟨f, rfl⟩ := hX.out y x
    refine ⟨f.toEquiv.subtypeEquiv fun z ↦ ?_⟩
    simp only [mk_eq_mk, Homeomorph.coe_toEquiv]
    exact (f.isInducing.inseparable_iff).symm
  obtain ⟨e⟩ := exists_homeo_quotient_prod x hfib
  have : Nonempty (Fibre x) := ⟨⟨x, rfl⟩⟩
  have hq : AdmitsTopologicalGroupStructure (SeparationQuotient X) := by
    have : AdmitsTopologicalGroupStructure (SeparationQuotient (X × I)) :=
      ⟨inferInstance, inferInstance⟩
    exact (Homeomorph.admitsTopologicalGroupStructure_iff
      (separationQuotientProdIndiscreteEquiv X I)).mp this
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr (topologicalGroup hq)

/-- A real vector space topology on a product with a countable indiscrete factor gives one on
the base. -/
theorem realVectorTopology_of_countable [Countable I] [Nonempty I]
    (h : RealVectorTopologySpace (X × I)) : RealVectorTopologySpace X := by
  cases subsingleton_or_nontrivial I
  · have := uniqueOfSubsingleton (Classical.arbitrary I)
    exact (Homeomorph.vectorTopology_iff (Homeomorph.prodUnique X I)).mp h
  obtain ⟨_, _, _, _⟩ := h.out
  have hfib (p q : X × I) : #(Fibre p.fst) * #I = #(Fibre q.fst) * #I := by
    have := mk_fibre_map (Homeomorph.addLeft (q - p)) p
    rwa [show (Homeomorph.addLeft (q - p)) p = q by simp] at this
  set x : X := (0 : X × I).fst
  have hbig : 𝔠 ≤ #(Fibre x) * #I := by
    let S : Submodule ℝ (X × I) := (⊥ : Submodule ℝ (X × I)).topologicalClosure
    have hS (z : X × I) : z ∈ S ↔ Inseparable z 0 := by
      change z ∈ closure ((⊥ : Submodule ℝ (X × I)) : Set (X × I)) ↔ _
      rw [Submodule.bot_coe, ← specializes_iff_mem_closure]
      refine ⟨fun hz ↦ ?_, fun hz ↦ hz.symm.specializes⟩
      have h1 := hz.map (continuous_sub_left z)
      simp only [sub_self, sub_zero] at h1
      exact h1.antisymm hz
    have hcard : #S = #(Fibre x) * #I := by
      rw [← mk_times]
      refine (mk_congr (Equiv.subtypeEquivRight fun z ↦ ?_)).trans
        (mk_congr (fibreProdEquiv (0 : X × I)))
      rw [hS, mk_eq_mk]
    rw [← hcard]
    have : Nontrivial S := by
      obtain ⟨j, k, hjk⟩ := exists_pair_ne I
      have hmem (i : I) : (x, i) ∈ S := (hS _).mpr ((Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _))
      refine ⟨⟨(x, j), hmem j⟩, ⟨(x, k), hmem k⟩, fun h ↦ hjk ?_⟩
      exact congrArg (fun v : S ↦ v.val.snd) h
    obtain ⟨v, hv⟩ := exists_ne (0 : S)
    have hinj : Injective fun c : ℝ ↦ c • v := fun a b h ↦ by
      by_contra hab
      refine hv ?_
      have h0 : (a - b) • v = 0 := by
        rw [sub_smul]
        exact sub_eq_zero.mpr h
      have := inv_smul_smul₀ (sub_ne_zero.mpr hab) v
      rw [h0, smul_zero] at this
      exact this.symm
    have := lift_mk_le_lift_mk_of_injective hinj
    rwa [mk_real, lift_continuum, lift_uzero] at this
  have hinf (y : X) : ℵ₀ < #(Fibre y) ∧ #(Fibre y) = #(Fibre x) := by
    have hI : #I ≤ ℵ₀ := mk_le_aleph0
    have big (z : X) (hz : 𝔠 ≤ #(Fibre z) * #I) :
        ℵ₀ < #(Fibre z) ∧ #(Fibre z) * #I = #(Fibre z) := by
      have h1 : ℵ₀ < #(Fibre z) := by
        by_contra! hle
        exact (aleph0_lt_continuum.trans_le hz).not_ge
          ((mul_le_mul' hle hI).trans aleph0_mul_aleph0.le)
      exact ⟨h1, mul_eq_left h1.le (hI.trans h1.le) (mk_ne_zero I)⟩
    have he := hfib (y, Classical.arbitrary I) (0 : X × I)
    have hy := big y (hbig.trans_eq he.symm)
    exact ⟨hy.left, hy.right.symm.trans (he.trans (big x hbig).right)⟩
  let : TopologicalSpace (Fibre x) := ⊤
  have : IndiscreteTopology (Fibre x) := ⟨rfl⟩
  obtain ⟨e⟩ := exists_homeo_quotient_prod x fun y ↦ Cardinal.eq.mp (hinf y).right
  have hFI : #(Fibre x × I) = #(Fibre x) := by
    rw [mk_times]
    exact mul_eq_left (hinf x).left.le (mk_le_aleph0.trans (hinf x).left.le) (mk_ne_zero I)
  obtain ⟨c⟩ := Cardinal.eq.mp hFI
  let c' : Fibre x × I ≃ₜ Fibre x :=
    ⟨c, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩
  let E : X × I ≃ₜ X := (e.prodCongr (Homeomorph.refl I)).trans
    ((Homeomorph.prodAssoc _ _ _).trans (((Homeomorph.refl _).prodCongr c').trans e.symm))
  exact (Homeomorph.vectorTopology_iff E).mp h

/-! ### Points and sets in indiscrete products -/

omit [IndiscreteTopology I] in
/-- A countable indiscrete factor neither creates nor destroys local countability. -/
theorem locallyCountable_iff [Countable I] [Nonempty I] :
    LocallyCountableSpace (X × I) ↔ LocallyCountableSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h ↦ ⟨fun p ↦ ?_⟩⟩
  · let i := Classical.arbitrary I
    obtain ⟨s, hs, hc⟩ := h.out (x, i)
    exact ⟨_, (Continuous.prodMk_left i).continuousAt.preimage_mem_nhds hs,
      hc.preimage (Prod.mk_left_injective i)⟩
  · obtain ⟨s, hs, hc⟩ := h.out p.fst
    refine ⟨s ×ˢ Set.univ, prod_mem_nhds hs univ_mem, ?_⟩
    exact hc.prod Set.countable_univ

private theorem isEmpty_of_locallyCountable_prod (hI : ¬Countable I)
    (h : LocallyCountableSpace (X × I)) : IsEmpty X := by
  refine ⟨fun x ↦ hI ?_⟩
  have : Nonempty I := not_isEmpty_iff.mp fun _ ↦ hI inferInstance
  obtain ⟨s, hs, hc⟩ := h.out (x, Classical.arbitrary I)
  obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.mp hs
  have hmem (i : I) : (x, i) ∈ s := hUs <| (((Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _)).mem_open_iff
      hU).mp hxU
  have := hc.to_subtype
  exact Injective.countable (f := fun i ↦ (⟨(x, i), hmem i⟩ : s)) fun a b h ↦
    congrArg (fun q : s ↦ q.val.snd) h

/-- An infinite indiscrete factor gives a nontrivial convergent sequence. -/
theorem empty_or_convergent [Infinite I] :
    IsEmpty X ∨ HasNontrivialConvergentSequence (X × I) := by
  refine (isEmpty_or_nonempty X).imp_right fun ⟨x⟩ ↦ ?_
  let e := Infinite.natEmbedding I
  refine ⟨fun n ↦ (x, e n), (x, e 0), fun a b h ↦ e.injective (congrArg Prod.snd h), ?_⟩
  refine tendsto_nhds.mpr fun U hU hx ↦ Filter.Eventually.of_forall fun n ↦ ?_
  exact (((Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _)).mem_open_iff
      hU).mp hx

private theorem convergent_of_finite_fibres {Z : Type*} [TopologicalSpace Z] {π : Z → X}
    (hπ : Continuous π) (hf : ∀ x, (π ⁻¹' {x}).Finite)
    (h : HasNontrivialConvergentSequence Z) : HasNontrivialConvergentSequence X := by
  obtain ⟨f, z, hi, ht⟩ := h.out
  have hr : (range (π ∘ f)).Infinite := fun hfin ↦ by
    have : (range f).Finite := (hfin.biUnion fun x _ ↦ hf x).subset (by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion₂.mpr ⟨_, mem_range_self n, rfl⟩)
    exact infinite_range_of_injective hi this
  let e := hr.natEmbedding
  choose k hk using fun n ↦ (e n).property
  have hkinj : Injective k := fun a b h ↦ e.injective (Subtype.ext (by
    rw [← hk a, ← hk b, h]))
  have hπk : Injective (π ∘ f ∘ k) := fun a b h ↦ e.injective (Subtype.ext (by
    rw [← hk a, ← hk b]
    exact h))
  refine ⟨π ∘ f ∘ k, π z, hπk, (hπ.tendsto z).comp (ht.comp ?_)⟩
  rw [← Nat.cofinite_eq_atTop]
  exact hkinj.tendsto_cofinite

omit [IndiscreteTopology I] in
/-- A finite indiscrete factor neither creates nor destroys nontrivial convergent sequences. -/
theorem convergent_iff [Finite I] [Nonempty I] :
    HasNontrivialConvergentSequence (X × I) ↔ HasNontrivialConvergentSequence X := by
  refine ⟨fun h ↦ convergent_of_finite_fibres continuous_fst (fun x ↦ ?_) h, fun h ↦ ?_⟩
  · refine (finite_range (Prod.mk (β := I) x)).subset ?_
    rintro ⟨y, i⟩ rfl
    exact mem_range_self i
  · obtain ⟨f, x, hi, ht⟩ := h.out
    let i := Classical.arbitrary I
    exact ⟨fun n ↦ (f n, i), (x, i), (Prod.mk_left_injective i).comp hi,
      ((Continuous.prodMk_left i).tendsto x).comp ht⟩

/-- A product with a nontrivial indiscrete factor has countable extent. -/
theorem countableExtent [Nontrivial I] (s : Set (X × I)) (hs : ¬s.Countable) :
    ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, i⟩, h⟩ : s.Nonempty := Set.ne_empty_iff_nonempty.mp
    fun h ↦ hs (h ▸ Set.countable_empty)
  obtain ⟨j, hj⟩ := exists_ne i
  refine ⟨(x, j), accPt_iff_nhds.mpr fun U hU ↦ ⟨(x, i), ⟨?_, h⟩, fun he ↦
    hj (congrArg Prod.snd he).symm⟩⟩
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  exact hVU <| (((Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _)).mem_open_iff
      hV).mp hxV

/-- A product with a nontrivial indiscrete factor has no large closed discrete set. -/
theorem no_closedDiscreteContinuum [Nontrivial I] :
    ¬∃ s : Set (X × I), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  rintro ⟨s, hc, hd, hk⟩
  have : Nonempty s := mk_ne_zero_iff.mp (continuum_pos.trans_le hk).ne'
  obtain ⟨⟨⟨x, i⟩, h⟩⟩ := this
  obtain ⟨j, hj⟩ := exists_ne i
  have hi : Inseparable (x, i) (x, j) := (Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance _ _)
  have h' : (x, j) ∈ s := (hi.mem_closed_iff hc).mp h
  have := hd.to_subtype
  have : Inseparable (⟨_, h⟩ : s) ⟨_, h'⟩ := IsInducing.subtypeVal.inseparable_iff.mp hi
  exact hj (congrArg (fun q : s ↦ q.val.snd) this.eq).symm

end Products

/-! ### Single-point blow-ups, abstractly -/

variable {X I : Type u} [TopologicalSpace X]

/-- The data shared by the single-point blow-ups of a nonempty space: a map onto the base which
induces the topology, a section of it, and one point of the base whose fibre is not a point. -/
private structure Blow {X Z : Type u} [TopologicalSpace X] [TopologicalSpace Z]
    (π : Z → X) (σ : X → Z) (b : X) : Prop where
  inducing : IsInducing π
  embedding : IsEmbedding σ
  section_eq : ∀ x, π (σ x) = x
  unique : ∀ z, π z ≠ b → z = σ (π z)
  double : ∃ d, π d = b ∧ d ≠ σ b

namespace Blow

variable {Z : Type u} [TopologicalSpace Z] {π : Z → X} {σ : X → Z} {b : X}

private theorem ne_base (h : Blow π σ b) {z : Z} (hz : ∀ w, π w = π z → w = z) : π z ≠ b := by
  intro he
  obtain ⟨d, hd, hne⟩ := h.double
  exact hne ((hz d (hd.trans he.symm)).trans (hz _ ((h.section_eq b).trans he.symm)).symm)

private theorem isolated (h : Blow π σ b) (hz : HasIsolatedPoint Z) : HasIsolatedPoint X := by
  obtain ⟨z, hz⟩ := hz.exists_isOpen_singleton
  have hsat : π z ≠ b := h.ne_base fun w hw ↦
    ((h.inducing.inseparable_iff.mp (Inseparable.of_eq hw)).mem_open_iff hz).mpr rfl
  refine ⟨π z, ?_⟩
  have : σ ⁻¹' {z} = {π z} := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · exact (h.section_eq x).symm.trans (congrArg π hx)
    · rw [mem_singleton_iff] at hx
      rw [mem_preimage, hx, mem_singleton_iff, ← h.unique z hsat]
  exact this ▸ hz.preimage h.embedding.continuous

private theorem closedPoint (h : Blow π σ b) (hz : HasClosedPoint Z) : HasClosedPoint X := by
  obtain ⟨z, hz⟩ := hz.exists_isClosed
  have hsat : π z ≠ b := h.ne_base fun w hw ↦
    ((h.inducing.inseparable_iff.mp (Inseparable.of_eq hw)).mem_closed_iff hz).mpr rfl
  refine ⟨π z, ?_⟩
  have : σ ⁻¹' {z} = {π z} := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · exact (h.section_eq x).symm.trans (congrArg π hx)
    · rw [mem_singleton_iff] at hx
      rw [mem_preimage, hx, mem_singleton_iff, ← h.unique z hsat]
  exact this ▸ hz.preimage h.embedding.continuous

private theorem extent (h : Blow π σ b) :
    (∀ s : Set Z, ¬s.Countable → ∃ z, AccPt z (𝓟 s)) ↔
      ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  refine ⟨fun hZ D hD ↦ ?_, fun hX A hA ↦ ?_⟩
  · have hD' : ¬(σ '' (D \ {b})).Countable := fun hc ↦ hD <| by
      have hc' : (D \ {b}).Countable := countable_of_injective_of_countable_image
        h.embedding.injective.injOn hc
      exact (hc'.insert b).mono fun x hx ↦ by
        by_cases hxb : x = b
        · exact Or.inl hxb
        · exact Or.inr ⟨hx, hxb⟩
    obtain ⟨z, hz⟩ := hZ _ hD'
    refine ⟨π z, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    obtain ⟨_, ⟨hw, d, hd, rfl⟩, hne⟩ := accPt_iff_nhds.mp hz _
      (h.inducing.continuous.continuousAt.preimage_mem_nhds hU)
    rw [mem_preimage, h.section_eq] at hw
    refine ⟨d, ⟨hw, hd.left⟩, fun he ↦ ?_⟩
    have hzb : π z ≠ b := he ▸ hd.right
    exact hne (he ▸ (h.unique z hzb).symm)
  · by_cases hc : (π '' A).Countable
    · have : ¬InjOn π A := fun hi ↦ hA ((mapsTo_image π A).countable_of_injOn hi hc)
      obtain ⟨u, hu, v, hv, he, hne⟩ : ∃ u ∈ A, ∃ v ∈ A, π u = π v ∧ u ≠ v := by
        simpa only [InjOn, not_forall, exists_prop] using this
      refine ⟨v, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
      obtain ⟨V, hVU, hV, hvV⟩ := mem_nhds_iff.mp hU
      have hi := h.inducing.inseparable_iff.mp (Inseparable.of_eq he)
      exact ⟨u, ⟨hVU ((hi.mem_open_iff hV).mpr hvV), hu⟩, hne⟩
    obtain ⟨y, hy⟩ := hX _ hc
    refine ⟨σ y, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    have hn : σ ⁻¹' U ∈ 𝓝 y := h.embedding.continuous.continuousAt.preimage_mem_nhds hU
    obtain ⟨_, ⟨hxU, a, ha, rfl⟩, hne⟩ := accPt_iff_nhds.mp hy _ hn
    obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hU
    obtain ⟨W, hW, rfl⟩ := h.inducing.isOpen_iff.mp hV
    have hWy : y ∈ W := by simpa only [mem_preimage, h.section_eq] using hyV
    obtain ⟨_, ⟨hw, a', ha', rfl⟩, hne'⟩ := accPt_iff_nhds.mp hy _
      (inter_mem (hW.mem_nhds hWy) hn)
    exact ⟨a', ⟨hVU hw.left, ha'⟩, fun he ↦ hne' (by rw [he, h.section_eq])⟩

private theorem discrete (h : Blow π σ b) :
    (∃ s : Set Z, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨fun ⟨D, hc, hd, hk⟩ ↦ ?_, fun ⟨D, hc, hd, hk⟩ ↦ ?_⟩
  · have hav (z : Z) (hz : z ∈ D) : z = σ (π z) := by
      refine h.unique z (h.ne_base fun w hw ↦ ?_)
      have hi : Inseparable w z := h.inducing.inseparable_iff.mp (Inseparable.of_eq hw)
      have hwD : w ∈ D := (hi.mem_closed_iff hc).mpr hz
      have := hd.to_subtype
      have : Inseparable (⟨w, hwD⟩ : D) ⟨z, hz⟩ := IsInducing.subtypeVal.inseparable_iff.mp hi
      exact congrArg Subtype.val this.eq
    have hD : σ '' (σ ⁻¹' D) = D := Subset.antisymm (image_preimage_subset _ _)
      fun z hz ↦ ⟨π z, by rwa [mem_preimage, ← hav z hz], (hav z hz).symm⟩
    refine ⟨σ ⁻¹' D, hc.preimage h.embedding.continuous, ⟨?_⟩, ?_⟩
    · have := hd.to_subtype
      exact DiscreteTopology.of_continuous_injective
        (f := fun x : σ ⁻¹' D ↦ (⟨σ x.val, x.property⟩ : D))
        ((h.embedding.continuous.comp continuous_subtypeVal).subtype_mk _)
        fun a b e ↦ Subtype.ext (h.embedding.injective (congrArg Subtype.val e))
    · rwa [← mk_image_eq h.embedding.injective, hD]
  · set E := D \ {b}
    have hE : σ '' E = π ⁻¹' E := by
      ext z
      refine ⟨?_, fun hz ↦ ⟨π z, hz, (h.unique z hz.right).symm⟩⟩
      rintro ⟨x, hx, rfl⟩
      rwa [mem_preimage, h.section_eq]
    have := hd.to_subtype
    have hsub (F : Set X) (hF : F ⊆ D) : IsClosed F := by
      have := hc.isClosedMap_subtypeVal _ (isClosed_discrete ((Subtype.val : D → X) ⁻¹' F))
      rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hF] at this
    refine ⟨σ '' E, hE ▸ (hsub E sdiff_subset).preimage h.inducing.continuous, ⟨?_⟩, ?_⟩
    · have hmem (z : σ '' E) : π z.val ∈ D := by
        obtain ⟨x, hx, he⟩ := z.property
        rw [← he, h.section_eq]
        exact hx.left
      refine DiscreteTopology.of_continuous_injective
        (f := fun z : σ '' E ↦ (⟨π z.val, hmem z⟩ : D))
        ((h.inducing.continuous.comp continuous_subtypeVal).subtype_mk _) fun u v e ↦ ?_
      obtain ⟨x, -, hx⟩ := u.property
      obtain ⟨y, -, hy⟩ := v.property
      have : π u.val = π v.val := congrArg Subtype.val e
      rw [← hx, ← hy, h.section_eq, h.section_eq] at this
      exact Subtype.ext (by rw [← hx, ← hy, this])
    · rw [mk_image_eq h.embedding.injective]
      have hinf : ℵ₀ ≤ #D := aleph0_le_continuum.trans hk
      have : Infinite D := infinite_iff.mpr hinf
      have hDinf : D.Infinite := infinite_coe_iff.mp this
      refine hk.trans ?_
      by_contra! hlt
      have h1 : #(insert b E : Set X) ≤ #E + 1 := mk_insert_le
      have h2 : #D ≤ #(insert b E : Set X) := mk_le_mk_of_subset fun x hx ↦ by
        by_cases hxb : x = b
        · exact Or.inl hxb
        · exact Or.inr ⟨hx, hxb⟩
      have : Infinite E := infinite_coe_iff.mpr (hDinf.sdiff (finite_singleton b))
      exact (h2.trans (h1.trans (add_one_eq (aleph0_le_mk E)).le)).not_gt hlt

private theorem collectionwise (h : Blow π σ b) (hX : CollectionwiseHausdorffSpace X) :
    CollectionwiseHausdorffSpace Z := by
  refine ⟨fun D hc hd ↦ ?_⟩
  have hav (z : Z) (hz : z ∈ D) : z = σ (π z) := by
    refine h.unique z (h.ne_base fun w hw ↦ ?_)
    have hi : Inseparable w z := h.inducing.inseparable_iff.mp (Inseparable.of_eq hw)
    have hwD : w ∈ D := (hi.mem_closed_iff hc).mpr hz
    have := hd.to_subtype
    have : Inseparable (⟨w, hwD⟩ : D) ⟨z, hz⟩ := IsInducing.subtypeVal.inseparable_iff.mp hi
    exact congrArg Subtype.val this.eq
  have := hd.to_subtype
  have hdisc : IsDiscrete (σ ⁻¹' D) := ⟨DiscreteTopology.of_continuous_injective
    (f := fun x : σ ⁻¹' D ↦ (⟨σ x.val, x.property⟩ : D))
    ((h.embedding.continuous.comp continuous_subtypeVal).subtype_mk _)
    fun a b e ↦ Subtype.ext (h.embedding.injective (congrArg Subtype.val e))⟩
  obtain ⟨U, ho, hm, hdis⟩ := hX.expand _ (hc.preimage h.embedding.continuous) hdisc
  have hmem (i : D) : π i.val ∈ σ ⁻¹' D := by
    rw [mem_preimage, ← hav _ i.property]
    exact i.property
  refine ⟨fun i ↦ π ⁻¹' U ⟨_, hmem i⟩, fun i ↦ (ho _).preimage h.inducing.continuous,
    fun i ↦ hm ⟨_, hmem i⟩, fun i j hij ↦ (hdis fun e ↦ hij ?_).preimage _⟩
  have : π i.val = π j.val := congrArg Subtype.val e
  exact Subtype.ext (by rw [hav _ i.property, hav _ j.property, this])

private theorem convergent (h : Blow π σ b) (hX : HasNontrivialConvergentSequence X) :
    HasNontrivialConvergentSequence Z := by
  obtain ⟨f, x, hi, ht⟩ := hX.out
  exact ⟨σ ∘ f, σ x, h.embedding.injective.comp hi, (h.embedding.continuous.tendsto x).comp ht⟩

private theorem locallyCountable (h : Blow π σ b) (hc : ∀ x, (π ⁻¹' {x}).Countable) :
    LocallyCountableSpace Z ↔ LocallyCountableSpace X := by
  refine ⟨fun hZ ↦ ⟨fun x ↦ ?_⟩, fun hX ↦ ⟨fun z ↦ ?_⟩⟩
  · obtain ⟨s, hs, hsc⟩ := hZ.out (σ x)
    exact ⟨_, h.embedding.continuous.continuousAt.preimage_mem_nhds hs,
      hsc.preimage h.embedding.injective⟩
  · obtain ⟨s, hs, hsc⟩ := hX.out (π z)
    refine ⟨_, h.inducing.continuous.continuousAt.preimage_mem_nhds hs, ?_⟩
    exact (hsc.biUnion fun x _ ↦ hc x).mono fun w hw ↦ mem_iUnion₂.mpr ⟨π w, hw, rfl⟩

end Blow

/-! ### The one-point blow-up -/

private theorem blowOne (h : Nonempty X) :
    Blow (SinglePointBlowUp.retract (X := X)) SinglePointBlowUp.of (Classical.choice h) where
  inducing := SinglePointBlowUp.isInducing_retract
  embedding := SinglePointBlowUp.isEmbedding_of
  section_eq _ := rfl
  unique z hz := by
    cases z with
    | of x => rfl
    | dup h' => exact (hz rfl).elim
  double := ⟨.dup h, rfl, nofun⟩

private instance isEmpty_blowOne [IsEmpty X] : IsEmpty (SinglePointBlowUp X) :=
  ⟨fun z ↦ by
    cases z with
    | of x => exact isEmptyElim x
    | dup h => exact h.elim isEmptyElim⟩

omit [TopologicalSpace X] in
private theorem fibre_blowOne (x : X) :
    (SinglePointBlowUp.retract ⁻¹' {x} : Set (SinglePointBlowUp X)).Finite := by
  have h : Nonempty X := ⟨x⟩
  refine ((finite_singleton (SinglePointBlowUp.of x)).insert (.dup h)).subset fun z hz ↦ ?_
  cases z with
  | of y => exact Or.inr (congrArg _ hz)
  | dup h' => exact Or.inl rfl

private def blowOneEquiv (h : Nonempty X) : SinglePointBlowUp X ≃ X ⊕ PUnit.{u + 1} where
  toFun
    | .of x => .inl x
    | .dup _ => .inr ⟨⟩
  invFun := Sum.elim .of fun _ ↦ .dup h
  left_inv z := by cases z <;> rfl
  right_inv z := by cases z <;> rfl

/-! ### Blow-ups by a set -/

private theorem blowBy (h : Nonempty X) [Nonempty I] :
    Blow (SinglePointBlowUpBy.retract (X := X) (I := I)) SinglePointBlowUpBy.of
      (Classical.choice h) where
  inducing := SinglePointBlowUpBy.isInducing_retract
  embedding := SinglePointBlowUpBy.isEmbedding_of
  section_eq _ := rfl
  unique z hz := by
    cases z with
    | of x => rfl
    | dup h' i => exact (hz rfl).elim
  double := ⟨.dup h (Classical.arbitrary I), rfl, nofun⟩

private instance isEmpty_blowBy [IsEmpty X] : IsEmpty (SinglePointBlowUpBy X I) :=
  ⟨fun z ↦ by
    cases z with
    | of x => exact isEmptyElim x
    | dup h i => exact h.elim isEmptyElim⟩

omit [TopologicalSpace X] in
private theorem fibre_blowBy [Countable I] (x : X) :
    (SinglePointBlowUpBy.retract ⁻¹' {x} : Set (SinglePointBlowUpBy X I)).Countable := by
  have h : Nonempty X := ⟨x⟩
  refine ((countable_range (SinglePointBlowUpBy.dup (I := I) h)).insert
    (SinglePointBlowUpBy.of x)).mono fun z hz ↦ ?_
  cases z with
  | of y => exact Or.inl (congrArg _ hz)
  | dup h' i => exact Or.inr ⟨i, rfl⟩

private def blowByEquiv (h : Nonempty X) : SinglePointBlowUpBy X I ≃ X ⊕ I where
  toFun
    | .of x => .inl x
    | .dup _ i => .inr i
  invFun := Sum.elim .of (.dup h)
  left_inv z := by cases z <;> rfl
  right_inv z := by cases z <;> rfl

private theorem not_locallyCountable_blowBy (hI : ¬Countable I)
    (h : LocallyCountableSpace (SinglePointBlowUpBy X I)) : IsEmpty X := by
  refine ⟨fun x ↦ hI ?_⟩
  have hn : Nonempty X := ⟨x⟩
  have : Nonempty I := not_isEmpty_iff.mp fun _ ↦ hI inferInstance
  obtain ⟨s, hs, hc⟩ := h.out (.dup hn (Classical.arbitrary I))
  obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.mp hs
  have hsame (i j : I) :
      Inseparable (SinglePointBlowUpBy.dup (X := X) hn i) (SinglePointBlowUpBy.dup hn j) :=
    SinglePointBlowUpBy.isInducing_retract.inseparable_iff.mp (Inseparable.of_eq rfl)
  have hmem (i : I) : SinglePointBlowUpBy.dup hn i ∈ s :=
    hUs (((hsame _ i).mem_open_iff hU).mp hxU)
  have := hc.to_subtype
  exact Injective.countable (f := fun i ↦ (⟨_, hmem i⟩ : s)) fun a b h ↦ by
    cases congrArg Subtype.val h
    rfl

private theorem empty_or_convergent_blowBy [Infinite I] :
    IsEmpty X ∨ HasNontrivialConvergentSequence (SinglePointBlowUpBy X I) := by
  refine (isEmpty_or_nonempty X).imp_right fun h ↦ ?_
  let e := Infinite.natEmbedding I
  have hsame (i j : I) :
      Inseparable (SinglePointBlowUpBy.dup (X := X) h i) (SinglePointBlowUpBy.dup h j) :=
    SinglePointBlowUpBy.isInducing_retract.inseparable_iff.mp (Inseparable.of_eq rfl)
  refine ⟨fun n ↦ .dup h (e n), .dup h (e 0), fun a b hab ↦ e.injective ?_, ?_⟩
  · injection hab
  refine tendsto_nhds.mpr fun U hU hx ↦ Filter.Eventually.of_forall fun n ↦ ?_
  exact ((hsame _ _).mem_open_iff hU).mp hx

/-! ### Statements for each single-point blow-up -/

/-- An isolated point of the one-point blow-up gives one of the base. -/
theorem blowOne_isolated (h : HasIsolatedPoint (SinglePointBlowUp X)) : HasIsolatedPoint X := by
  cases isEmpty_or_nonempty X
  · obtain ⟨z, -⟩ := h.exists_isOpen_singleton
    exact isEmptyElim z
  · exact (blowOne ‹_›).isolated h

/-- A closed point of the one-point blow-up gives one of the base. -/
theorem blowOne_closedPoint (h : HasClosedPoint (SinglePointBlowUp X)) : HasClosedPoint X := by
  cases isEmpty_or_nonempty X
  · obtain ⟨z, -⟩ := h.exists_isClosed
    exact isEmptyElim z
  · exact (blowOne ‹_›).closedPoint h

/-- An isolated point of a blow-up by a nonempty set gives one of the base. -/
theorem blowBy_isolated [Nonempty I] (h : HasIsolatedPoint (SinglePointBlowUpBy X I)) :
    HasIsolatedPoint X := by
  cases isEmpty_or_nonempty X
  · obtain ⟨z, -⟩ := h.exists_isOpen_singleton
    exact isEmptyElim z
  · exact (blowBy ‹_›).isolated h

/-- A closed point of a blow-up by a nonempty set gives one of the base. -/
theorem blowBy_closedPoint [Nonempty I] (h : HasClosedPoint (SinglePointBlowUpBy X I)) :
    HasClosedPoint X := by
  cases isEmpty_or_nonempty X
  · obtain ⟨z, -⟩ := h.exists_isClosed
    exact isEmptyElim z
  · exact (blowBy ‹_›).closedPoint h

private theorem extent_of_isEmpty (Z : Type u) [TopologicalSpace Z] [IsEmpty Z] :
    ∀ s : Set Z, ¬s.Countable → ∃ z, AccPt z (𝓟 s) := fun s hs ↦
  (hs s.to_countable).elim

/-- The one-point blow-up has countable extent exactly when the base does. -/
theorem blowOne_extent :
    (∀ s : Set (SinglePointBlowUp X), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) ↔
      ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  cases isEmpty_or_nonempty X
  · exact iff_of_true (extent_of_isEmpty _) (extent_of_isEmpty _)
  · exact (blowOne ‹_›).extent

/-- A blow-up by a nonempty set has countable extent exactly when the base does. -/
theorem blowBy_extent [Nonempty I] :
    (∀ s : Set (SinglePointBlowUpBy X I), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) ↔
      ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  cases isEmpty_or_nonempty X
  · exact iff_of_true (extent_of_isEmpty _) (extent_of_isEmpty _)
  · exact (blowBy ‹_›).extent

private theorem discrete_isEmpty (Z : Type u) [TopologicalSpace Z] [IsEmpty Z] :
    ¬∃ s : Set Z, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := fun ⟨s, _, _, h⟩ ↦
  (continuum_pos.trans_le h).ne' (mk_eq_zero s)

/-- Large closed discrete sets in the one-point blow-up. -/
theorem blowOne_discrete :
    (∃ s : Set (SinglePointBlowUp X), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  cases isEmpty_or_nonempty X
  · exact iff_of_false (discrete_isEmpty _) (discrete_isEmpty _)
  · exact (blowOne ‹_›).discrete

/-- Large closed discrete sets in a blow-up by a nonempty set. -/
theorem blowBy_discrete [Nonempty I] :
    (∃ s : Set (SinglePointBlowUpBy X I), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  cases isEmpty_or_nonempty X
  · exact iff_of_false (discrete_isEmpty _) (discrete_isEmpty _)
  · exact (blowBy ‹_›).discrete

/-- The one-point blow-up of a collectionwise Hausdorff space is collectionwise Hausdorff. -/
theorem blowOne_collectionwise (h : CollectionwiseHausdorffSpace X) :
    CollectionwiseHausdorffSpace (SinglePointBlowUp X) := by
  cases isEmpty_or_nonempty X
  · exact ⟨fun _ _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun i ↦ isEmptyElim i.val,
      fun i ↦ isEmptyElim i.val⟩⟩
  · exact (blowOne ‹_›).collectionwise h

/-- A blow-up of a collectionwise Hausdorff space is collectionwise Hausdorff. -/
theorem blowBy_collectionwise [Nonempty I] (h : CollectionwiseHausdorffSpace X) :
    CollectionwiseHausdorffSpace (SinglePointBlowUpBy X I) := by
  cases isEmpty_or_nonempty X
  · exact ⟨fun _ _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun i ↦ isEmptyElim i.val,
      fun i ↦ isEmptyElim i.val⟩⟩
  · exact (blowBy ‹_›).collectionwise h

/-- The one-point blow-up neither creates nor destroys convergent sequences. -/
theorem blowOne_convergent :
    HasNontrivialConvergentSequence (SinglePointBlowUp X) ↔
      HasNontrivialConvergentSequence X := by
  refine ⟨convergent_of_finite_fibres SinglePointBlowUp.continuous_retract fibre_blowOne,
    fun h ↦ ?_⟩
  obtain ⟨_, x, _, _⟩ := h.out
  exact (blowOne ⟨x⟩).convergent h

/-- A blow-up by an infinite set of a nonempty space has a nontrivial convergent sequence. -/
theorem blowBy_convergent [Infinite I] :
    IsEmpty X ∨ HasNontrivialConvergentSequence (SinglePointBlowUpBy X I) :=
  empty_or_convergent_blowBy

/-- The one-point blow-up is locally countable exactly when the base is. -/
theorem blowOne_locallyCountable :
    LocallyCountableSpace (SinglePointBlowUp X) ↔ LocallyCountableSpace X := by
  cases isEmpty_or_nonempty X
  · exact iff_of_true ⟨fun z ↦ isEmptyElim z⟩ ⟨fun x ↦ isEmptyElim x⟩
  · exact (blowOne ‹_›).locallyCountable fun x ↦ (fibre_blowOne x).countable

/-- A blow-up by a nonempty countable set is locally countable exactly when the base is. -/
theorem blowBy_locallyCountable [Nonempty I] [Countable I] :
    LocallyCountableSpace (SinglePointBlowUpBy X I) ↔ LocallyCountableSpace X := by
  cases isEmpty_or_nonempty X
  · exact iff_of_true ⟨fun z ↦ isEmptyElim z⟩ ⟨fun x ↦ isEmptyElim x⟩
  · exact (blowBy ‹_›).locallyCountable fibre_blowBy

/-! ### Cardinalities -/

private theorem continuum_lt_two_pow : 𝔠 < (2 : Cardinal.{u}) ^ 𝔠 := cantor _

private theorem two_lt_of_le {μ : Cardinal.{u}} (h : ℵ₀ ≤ μ) : 2 < μ :=
  (natCast_lt_aleph0 (n := 2)).trans_le h

private theorem one_lt_of_le {μ : Cardinal.{u}} (h : ℵ₀ ≤ μ) : 1 < μ := one_lt_aleph0.trans_le h

private theorem belowMeasurable_real : BelowMeasurable IndiscreteReal.{u} :=
  BelowMeasurable.of_le (B := Set (ULift.{u} ℕ))
    (by rw [mk_indiscreteReal, mk_set, mk_uLift, mk_nat, lift_aleph0, two_power_aleph0])
    (BelowMeasurable.powerset BelowMeasurable.of_countable)

private theorem belowMeasurable_power : BelowMeasurable IndiscretePowerReal.{u} :=
  BelowMeasurable.of_le (B := Set (Set (ULift.{u} ℕ)))
    (by rw [mk_indiscretePowerReal, mk_set, mk_set, mk_uLift, mk_nat, lift_aleph0,
      two_power_aleph0])
    (BelowMeasurable.powerset (BelowMeasurable.powerset BelowMeasurable.of_countable))

private theorem belowMeasurable_prod_iff {X I : Type u} [Nonempty I] (h : BelowMeasurable I) :
    BelowMeasurable (X × I) ↔ BelowMeasurable X :=
  ⟨BelowMeasurable.of_injective (Prod.mk_left_injective (Classical.arbitrary I)),
    fun k ↦ k.prod h⟩

private theorem belowMeasurable_blow_iff {X I Z : Type u} {π : X → Z} (hπ : Injective π)
    (e : Nonempty X → Z ≃ X ⊕ I) (he : IsEmpty X → IsEmpty Z) (h : BelowMeasurable I) :
    BelowMeasurable Z ↔ BelowMeasurable X := by
  refine ⟨BelowMeasurable.of_injective hπ, fun k ↦ ?_⟩
  cases isEmpty_or_nonempty X
  · have := he ‹_›
    exact BelowMeasurable.of_countable
  · exact BelowMeasurable.of_injective (e ‹_›).injective (k.sum h)

private theorem mk_blow_eq_iff {X Z : Type u} {κ μ : Cardinal.{u}} (hZ : Nonempty X → #Z = #X + κ)
    (he : IsEmpty X → IsEmpty Z) (hμ : ℵ₀ ≤ μ) (h : κ < μ) : #Z = μ ↔ #X = μ := by
  cases isEmpty_or_nonempty X
  · have := he ‹_›
    rw [mk_eq_zero X, mk_eq_zero Z]
  · rw [hZ ‹_›, add_eq_iff hμ h]

private theorem mk_blow_le_iff {X Z : Type u} {κ μ : Cardinal.{u}} (hZ : Nonempty X → #Z = #X + κ)
    (he : IsEmpty X → IsEmpty Z) (hμ : ℵ₀ ≤ μ) (h : κ ≤ μ) : #Z ≤ μ ↔ #X ≤ μ := by
  cases isEmpty_or_nonempty X
  · have := he ‹_›
    rw [mk_eq_zero X, mk_eq_zero Z]
  · rw [hZ ‹_›, add_le_iff hμ h]

private theorem mk_blow_lt_iff {X Z : Type u} {κ μ : Cardinal.{u}} (hZ : Nonempty X → #Z = #X + κ)
    (he : IsEmpty X → IsEmpty Z) (hμ : ℵ₀ ≤ μ) (h : κ < μ) : #Z < μ ↔ #X < μ := by
  cases isEmpty_or_nonempty X
  · have := he ‹_›
    rw [mk_eq_zero X, mk_eq_zero Z]
  · rw [hZ ‹_›, add_lt_iff hμ h]

private theorem mk_blowOne (X : Type u) (h : Nonempty X) :
    #(SinglePointBlowUp X) = #X + 1 := by
  rw [mk_congr (blowOneEquiv h), mk_sum, mk_punit, lift_one, lift_id]

private theorem mk_blowBy (X I : Type u) (h : Nonempty X) :
    #(SinglePointBlowUpBy X I) = #X + #I := by
  rw [mk_congr (blowByEquiv h), mk_sum, lift_id, lift_id]

private theorem mk_prod_of (X : Type u) {I : Type u} {κ : Cardinal.{u}} (h : #I = κ) :
    #(X × I) = #X * κ := by
  rw [mk_times, h]

/-- The double indiscrete product and cardinality aleph one. -/
theorem double_alephOne {X : Type u} :
    #(X × IndiscreteBool.{u}) = ℵ_ 1 ↔ #X = ℵ_ 1 := by
  rw [mk_prod_of X mk_indiscreteBool]
  exact mul_eq_iff aleph0_lt_aleph_one.le two_ne_zero (two_lt_of_le aleph0_lt_aleph_one.le)

/-- The double indiscrete product and cardinality two to the continuum. -/
theorem double_powerContinuum {X : Type u} :
    #(X × IndiscreteBool.{u}) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteBool]
  exact mul_eq_iff aleph0_le_two_pow two_ne_zero (two_lt_of_le aleph0_le_two_pow)

/-- The double indiscrete product and cardinality at most the continuum. -/
theorem double_atMostContinuum {X : Type u} :
    #(X × IndiscreteBool.{u}) ≤ 𝔠 ↔ #X ≤ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteBool]
  exact mul_le_iff aleph0_le_continuum two_ne_zero (two_lt_of_le aleph0_le_continuum).le

/-- The double indiscrete product and cardinality below two to the continuum. -/
theorem double_ltPowerContinuum {X : Type u} :
    #(X × IndiscreteBool.{u}) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteBool]
  exact mul_lt_iff aleph0_le_two_pow two_ne_zero (two_lt_of_le aleph0_le_two_pow)

/-- The countable indiscrete product and cardinality aleph one. -/
theorem countable_alephOne {X : Type u} :
    #(X × IndiscreteNat.{u}) = ℵ_ 1 ↔ #X = ℵ_ 1 := by
  rw [mk_prod_of X mk_indiscreteNat]
  exact mul_eq_iff aleph0_lt_aleph_one.le aleph0_ne_zero aleph0_lt_aleph_one

/-- The countable indiscrete product and cardinality two to the continuum. -/
theorem countable_powerContinuum {X : Type u} :
    #(X × IndiscreteNat.{u}) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteNat]
  exact mul_eq_iff aleph0_le_two_pow aleph0_ne_zero (aleph0_lt_continuum.trans continuum_lt_two_pow)

/-- The countable indiscrete product and cardinality at most the continuum. -/
theorem countable_atMostContinuum {X : Type u} :
    #(X × IndiscreteNat.{u}) ≤ 𝔠 ↔ #X ≤ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteNat]
  exact mul_le_iff aleph0_le_continuum aleph0_ne_zero aleph0_lt_continuum.le

/-- The countable indiscrete product and cardinality below two to the continuum. -/
theorem countable_ltPowerContinuum {X : Type u} :
    #(X × IndiscreteNat.{u}) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteNat]
  exact mul_lt_iff aleph0_le_two_pow aleph0_ne_zero (aleph0_lt_continuum.trans continuum_lt_two_pow)

/-- The continuum indiscrete product and cardinality two to the continuum. -/
theorem continuum_powerContinuum {X : Type u} :
    #(X × IndiscreteReal.{u}) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteReal]
  exact mul_eq_iff aleph0_le_two_pow continuum_ne_zero continuum_lt_two_pow

/-- The continuum indiscrete product and cardinality at most the continuum. -/
theorem continuum_atMostContinuum {X : Type u} :
    #(X × IndiscreteReal.{u}) ≤ 𝔠 ↔ #X ≤ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteReal]
  exact mul_le_iff aleph0_le_continuum continuum_ne_zero le_rfl

/-- The continuum indiscrete product and cardinality below two to the continuum. -/
theorem continuum_ltPowerContinuum {X : Type u} :
    #(X × IndiscreteReal.{u}) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  rw [mk_prod_of X mk_indiscreteReal]
  exact mul_lt_iff aleph0_le_two_pow continuum_ne_zero continuum_lt_two_pow

/-- The one-point blow-up and cardinality aleph one. -/
theorem blowOne_alephOne {X : Type u} :
    #(SinglePointBlowUp X) = ℵ_ 1 ↔ #X = ℵ_ 1 :=
  mk_blow_eq_iff (mk_blowOne X)
    (fun _ ↦ isEmpty_blowOne) aleph0_lt_aleph_one.le (one_lt_of_le aleph0_lt_aleph_one.le)

/-- The one-point blow-up and cardinality two to the continuum. -/
theorem blowOne_powerContinuum {X : Type u} :
    #(SinglePointBlowUp X) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 :=
  mk_blow_eq_iff (mk_blowOne X)
    (fun _ ↦ isEmpty_blowOne) aleph0_le_two_pow (one_lt_of_le aleph0_le_two_pow)

/-- The one-point blow-up and cardinality at most the continuum. -/
theorem blowOne_atMostContinuum {X : Type u} :
    #(SinglePointBlowUp X) ≤ 𝔠 ↔ #X ≤ 𝔠 :=
  mk_blow_le_iff (mk_blowOne X)
    (fun _ ↦ isEmpty_blowOne) aleph0_le_continuum (one_lt_of_le aleph0_le_continuum).le

/-- The one-point blow-up and cardinality below two to the continuum. -/
theorem blowOne_ltPowerContinuum {X : Type u} :
    #(SinglePointBlowUp X) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 :=
  mk_blow_lt_iff (mk_blowOne X)
    (fun _ ↦ isEmpty_blowOne) aleph0_le_two_pow (one_lt_of_le aleph0_le_two_pow)

/-- The countable blow-up and cardinality aleph one. -/
theorem blowCountable_alephOne {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteNat.{u}) = ℵ_ 1 ↔ #X = ℵ_ 1 :=
  mk_blow_eq_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteNat])
    (fun _ ↦ isEmpty_blowBy) aleph0_lt_aleph_one.le aleph0_lt_aleph_one

/-- The countable blow-up and cardinality two to the continuum. -/
theorem blowCountable_powerContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteNat.{u}) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 :=
  mk_blow_eq_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteNat])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_two_pow (aleph0_lt_continuum.trans continuum_lt_two_pow)

/-- The countable blow-up and cardinality at most the continuum. -/
theorem blowCountable_atMostContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteNat.{u}) ≤ 𝔠 ↔ #X ≤ 𝔠 :=
  mk_blow_le_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteNat])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_continuum aleph0_lt_continuum.le

/-- The countable blow-up and cardinality below two to the continuum. -/
theorem blowCountable_ltPowerContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteNat.{u}) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 :=
  mk_blow_lt_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteNat])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_two_pow (aleph0_lt_continuum.trans continuum_lt_two_pow)

/-- The continuum blow-up and cardinality two to the continuum. -/
theorem blowContinuum_powerContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteReal.{u}) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 :=
  mk_blow_eq_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteReal])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_two_pow continuum_lt_two_pow

/-- The continuum blow-up and cardinality at most the continuum. -/
theorem blowContinuum_atMostContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteReal.{u}) ≤ 𝔠 ↔ #X ≤ 𝔠 :=
  mk_blow_le_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteReal])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_continuum le_rfl

/-- The continuum blow-up and cardinality below two to the continuum. -/
theorem blowContinuum_ltPowerContinuum {X : Type u} :
    #(SinglePointBlowUpBy X IndiscreteReal.{u}) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 :=
  mk_blow_lt_iff (fun h ↦ by rw [mk_blowBy X _ h, mk_indiscreteReal])
    (fun _ ↦ isEmpty_blowBy) aleph0_le_two_pow continuum_lt_two_pow

/-- The double indiscrete product and measurable cardinals. -/
theorem double_belowMeasurable {X : Type u} :
    BelowMeasurable (X × IndiscreteBool.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_prod_iff BelowMeasurable.of_countable

/-- The countable indiscrete product and measurable cardinals. -/
theorem countable_belowMeasurable {X : Type u} :
    BelowMeasurable (X × IndiscreteNat.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_prod_iff BelowMeasurable.of_countable

/-- The continuum indiscrete product and measurable cardinals. -/
theorem continuum_belowMeasurable {X : Type u} :
    BelowMeasurable (X × IndiscreteReal.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_prod_iff belowMeasurable_real

/-- The power indiscrete product and measurable cardinals. -/
theorem power_belowMeasurable {X : Type u} :
    BelowMeasurable (X × IndiscretePowerReal.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_prod_iff belowMeasurable_power

/-- The one-point blow-up and measurable cardinals. -/
theorem blowOne_belowMeasurable {X : Type u} :
    BelowMeasurable (SinglePointBlowUp X) ↔ BelowMeasurable X :=
  belowMeasurable_blow_iff SinglePointBlowUp.of_injective blowOneEquiv
    (fun _ ↦ isEmpty_blowOne) BelowMeasurable.of_countable

/-- A single-point blow-up and measurable cardinals. -/
theorem blowCountable_belowMeasurable {X : Type u} :
    BelowMeasurable (SinglePointBlowUpBy X IndiscreteNat.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_blow_iff SinglePointBlowUpBy.of_injective blowByEquiv
    (fun _ ↦ isEmpty_blowBy) BelowMeasurable.of_countable

/-- A single-point blow-up and measurable cardinals. -/
theorem blowContinuum_belowMeasurable {X : Type u} :
    BelowMeasurable (SinglePointBlowUpBy X IndiscreteReal.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_blow_iff SinglePointBlowUpBy.of_injective blowByEquiv
    (fun _ ↦ isEmpty_blowBy) belowMeasurable_real

/-- A single-point blow-up and measurable cardinals. -/
theorem blowPower_belowMeasurable {X : Type u} :
    BelowMeasurable (SinglePointBlowUpBy X IndiscretePowerReal.{u}) ↔ BelowMeasurable X :=
  belowMeasurable_blow_iff SinglePointBlowUpBy.of_injective blowByEquiv
    (fun _ ↦ isEmpty_blowBy) belowMeasurable_power

/-- When the power-continuum product has exactly that cardinality. -/
theorem power_powerContinuum {X : Type u} :
    (#(X × IndiscretePowerReal.{u}) = 2 ^ 𝔠 → IsEmpty X → False) ∧
      (#(X × IndiscretePowerReal.{u}) = 2 ^ 𝔠 → #X ≤ 2 ^ 𝔠) ∧
      (#X ≤ 2 ^ 𝔠 → IsEmpty X ∨ #(X × IndiscretePowerReal.{u}) = 2 ^ 𝔠) := by
  rw [mk_prod_of X mk_indiscretePowerReal]
  have h0 : (2 : Cardinal.{u}) ^ 𝔠 ≠ 0 := power_ne_zero _ two_ne_zero
  refine ⟨fun h hX ↦ h0 ?_, fun h ↦ (le_mul_right h0).trans h.le, fun h ↦ ?_⟩
  · rw [← h, mk_eq_zero X, zero_mul]
  · refine (isEmpty_or_nonempty X).imp_right fun hX ↦ ?_
    have := hX
    exact Cardinal.mul_eq_right aleph0_le_two_pow h (mk_ne_zero X)

/-- When the power-continuum blow-up has exactly that cardinality. -/
theorem blowPower_powerContinuum {X : Type u} :
    (#(SinglePointBlowUpBy X IndiscretePowerReal.{u}) = 2 ^ 𝔠 → IsEmpty X → False) ∧
      (#(SinglePointBlowUpBy X IndiscretePowerReal.{u}) = 2 ^ 𝔠 → #X ≤ 2 ^ 𝔠) ∧
      (#X ≤ 2 ^ 𝔠 →
        IsEmpty X ∨ #(SinglePointBlowUpBy X IndiscretePowerReal.{u}) = 2 ^ 𝔠) := by
  have h0 : (2 : Cardinal.{u}) ^ 𝔠 ≠ 0 := power_ne_zero _ two_ne_zero
  cases isEmpty_or_nonempty X
  · have := isEmpty_blowBy (X := X) (I := IndiscretePowerReal.{u})
    rw [mk_eq_zero (SinglePointBlowUpBy X IndiscretePowerReal.{u})]
    exact ⟨fun h _ ↦ h0 h.symm, fun h ↦ (h0 h.symm).elim, fun _ ↦ .inl ‹_›⟩
  · rw [mk_blowBy X _ ‹_›, mk_indiscretePowerReal]
    exact ⟨fun _ h ↦ (not_isEmpty_of_nonempty X h).elim,
      fun h ↦ (self_le_add_right _ _).trans h.le,
      fun h ↦ .inr (add_eq_right aleph0_le_two_pow h)⟩

/-! ### Statements which need the size of the factor -/

private theorem not_countable_continuum : ¬Countable IndiscreteReal.{u} := fun h ↦ by
  have hc : #IndiscreteReal.{u} ≤ ℵ₀ := mk_le_aleph0
  rw [mk_indiscreteReal] at hc
  exact aleph0_lt_continuum.not_ge (le_trans le_rfl hc)

/-- Real vector space topologies pass to the continuum product. -/
theorem continuum_realVectorTopology {X : Type u} [TopologicalSpace X]
    (h : RealVectorTopologySpace X) : RealVectorTopologySpace (X × IndiscreteReal.{u}) :=
  realVectorTopology (by rw [mk_indiscreteReal]) h

/-- A nonempty space has no locally countable continuum product. -/
theorem continuum_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (X × IndiscreteReal.{u})) : IsEmpty X :=
  isEmpty_of_locallyCountable_prod not_countable_continuum h

/-- A nonempty space has no locally countable continuum blow-up. -/
theorem continuumBlow_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (SinglePointBlowUpBy X IndiscreteReal.{u})) : IsEmpty X :=
  not_locallyCountable_blowBy not_countable_continuum h

private theorem not_countable_power : ¬Countable IndiscretePowerReal.{u} := fun h ↦ by
  have hc : #IndiscretePowerReal.{u} ≤ ℵ₀ := mk_le_aleph0
  rw [mk_indiscretePowerReal] at hc
  exact aleph0_lt_continuum.not_ge (le_trans (cantor _).le hc)

/-- Real vector space topologies pass to the power-continuum product. -/
theorem power_realVectorTopology {X : Type u} [TopologicalSpace X]
    (h : RealVectorTopologySpace X) : RealVectorTopologySpace (X × IndiscretePowerReal.{u}) :=
  realVectorTopology (by rw [mk_indiscretePowerReal]; exact (cantor _).le) h

/-- A nonempty space has no locally countable power-continuum product. -/
theorem power_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (X × IndiscretePowerReal.{u})) : IsEmpty X :=
  isEmpty_of_locallyCountable_prod not_countable_power h

/-- A nonempty space has no locally countable power-continuum blow-up. -/
theorem powerBlow_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (SinglePointBlowUpBy X IndiscretePowerReal.{u})) : IsEmpty X :=
  not_locallyCountable_blowBy not_countable_power h

private theorem not_countable_super : ¬Countable IndiscreteSuperReal.{u} := fun h ↦ by
  have hc : #IndiscreteSuperReal.{u} ≤ ℵ₀ := mk_le_aleph0
  rw [mk_indiscreteSuperReal] at hc
  exact aleph0_lt_continuum.not_ge (le_trans ((cantor _).trans (cantor _)).le hc)

/-- Real vector space topologies pass to the double-power-continuum product. -/
theorem super_realVectorTopology {X : Type u} [TopologicalSpace X]
    (h : RealVectorTopologySpace X) : RealVectorTopologySpace (X × IndiscreteSuperReal.{u}) :=
  realVectorTopology (by rw [mk_indiscreteSuperReal]; exact ((cantor _).trans (cantor _)).le) h

/-- A nonempty space has no locally countable double-power-continuum product. -/
theorem super_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (X × IndiscreteSuperReal.{u})) : IsEmpty X :=
  isEmpty_of_locallyCountable_prod not_countable_super h

/-- A nonempty space has no locally countable double-power-continuum blow-up. -/
theorem superBlow_not_locallyCountable {X : Type u} [TopologicalSpace X]
    (h : LocallyCountableSpace (SinglePointBlowUpBy X IndiscreteSuperReal.{u})) : IsEmpty X :=
  not_locallyCountable_blowBy not_countable_super h

/-- The indiscrete double has countable extent. -/
theorem double_countableExtent {X : Type u} [TopologicalSpace X]
    (s : Set (X × IndiscreteBool.{u})) (hs : ¬s.Countable) : ∃ p, AccPt p (𝓟 s) := by
  have : Nontrivial IndiscreteBool.{u} :=
    ⟨⟨⟨false⟩, ⟨true⟩, fun h ↦ Bool.false_ne_true (congrArg IndiscreteBool.val h)⟩⟩
  exact countableExtent s hs

/-- The indiscrete double has no closed discrete set of size continuum. -/
theorem double_no_closedDiscreteContinuum {X : Type u} [TopologicalSpace X] :
    ¬∃ s : Set (X × IndiscreteBool.{u}), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have : Nontrivial IndiscreteBool.{u} :=
    ⟨⟨⟨false⟩, ⟨true⟩, fun h ↦ Bool.false_ne_true (congrArg IndiscreteBool.val h)⟩⟩
  exact no_closedDiscreteContinuum

end IndiscreteProducts

end TopologyByExample
