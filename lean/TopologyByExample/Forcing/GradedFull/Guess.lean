/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Keep
import TopologyByExample.Forcing.OstaszewskiFull.Families
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer012
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# A system which guesses graded families

Let `B` be a tower of sets of naturals. Jensen's principle `♢*` gives countably many sets of graded
finite sets at each countable ordinal. We treat the families of the graded sets which lie below the
row of the tower at this ordinal. The resulting system guesses graded families: a set in a
countable submodel which meets all rows is guessed at the height of the submodel, and by the gaps
of the tower it has enough members below the row at this height.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing PartitionTight
open TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B T Z c : ZFSet.{u}}

/-- The countable set `U` has members missing `c` below all rows of the tower after `r`. -/
private def Spreads (V : Set ZFSet.{u}) [TransitiveModel V] (T B c U r : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, r ∈ δ → ∀ k ∈ ZFSet.omega.{u}, ∃ x ∈ ZFSet.omega.{u}, ∃ i ∈ aleph1In V,
    ∃ z ∈ ZFSet.omega.{u}, ∃ E ∈ finSets V, Tup x i z E ∈ U ∧ k ⊆ x ∧ Miss V T c E ∧
      Below B δ (insert x x) i z

private theorem isCountableIn_ran {f X : ZFSet.{u}} (hf : f ∈ V)
    (hfX : ZFSet.IsFunc ZFSet.omega X f) : IsCountableIn V (ran f) :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hf) omega_mem ⟨f, hf,
    ⟨fun p hp ↦ by
      obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfX.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hp⟩⟩, hfX.2⟩, fun x hx ↦ by
      obtain ⟨n, h⟩ := mem_ran.mp hx
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hfX.1 h)).1, h⟩⟩

/-- **The use of the tower.** A set which meets all rows has a countable subset with members below
all late rows of the tower. -/
private theorem exists_spreads (hB : B ∈ V) (hT : T ∈ V) (ht : IsTower V (aleph1In V) B A)
    (hZ : Z ∈ V) (hZm : Meets (graded V) (rows V) (rel V T) Z) (hc : c ∈ codes V) :
    ∃ U ∈ V, U ⊆ Z ∧ IsCountableIn V U ∧ ∃ r ∈ aleph1In V, Spreads V T B c U r := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have h4 := finSets_mem (N := V)
  have hcV := trans codes_mem hc
  have hrel := rel_mem hT
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨φ, hφ, hφf, hφr⟩ := exists_selector_of_definable
    (P := fun m w ↦ ZFSet.pair (ZFSet.pair m c) w ∈ rel V T) hw hZ (by zfdef) fun m hm ↦
      hZm.2 _ (ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩)
  have hφF := isFunction_of_isFunc hφf
  have hφm {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : ZFSet.pair m (apply φ m) ∈ φ :=
    pair_apply_mem hφF ((dom_eq_of_isFunc hφf).symm ▸ hm)
  have hval {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : ∃ x ∈ ZFSet.omega, ∃ i ∈ aleph1In V,
      ∃ z ∈ ZFSet.omega, ∃ E ∈ finSets V, apply φ m = Tup x i z E ∧ m ⊆ x ∧ Miss V T c E := by
    obtain ⟨x, hx, i, hi, z, hz, E, hE, he⟩ := exists_tup (hZm.1 (apply_mem_codomain hφf hm))
    have h := pair_mem_rel.mp (he ▸ hφr m hm)
    exact ⟨x, hx, i, hi, z, hz, E, hE, he, h.2.2⟩
  -- a bound for the rows of the tower
  obtain ⟨f, hf, hff, hfi⟩ := exists_selector_of_definable
    (P := fun m i ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, ∃ E ∈ finSets V,
      ZFSet.pair m (Tup x i z E) ∈ φ) hw h1 (by unfold Tup; zfdef) fun m hm ↦ by
    obtain ⟨x, hx, i, hi, z, hz, E, hE, he, -⟩ := hval hm
    exact ⟨i, hi, x, hx, z, hz, E, hE, he ▸ hφm hm⟩
  obtain ⟨γ, hγ, hγb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hf) (fun i hi ↦ by
    obtain ⟨m, h⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp (hff.1 h)).2) (isCountableIn_ran hf hff)
  have hbd {m x i z E : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (he : apply φ m = Tup x i z E) :
      i ∈ γ := by
    obtain ⟨x', -, z', -, E', -, h⟩ := hfi m hm
    have h := tup_inj.mp ((apply_eq_of_mem hφF h).symm.trans he)
    exact h.2.1 ▸ hγb _ (mem_ran.mpr ⟨m, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hm)⟩)
  -- a function which gives the gaps
  obtain ⟨g, hg, hgf, hgz⟩ := exists_selector_of_definable
    (P := fun m y ↦ ∀ x ∈ ZFSet.omega.{u}, ∀ i ∈ aleph1In V, ∀ z ∈ ZFSet.omega.{u},
      ∀ E ∈ finSets V, ZFSet.pair m (Tup x i z E) ∈ φ → Below B γ y i z) hw hw (by
        have hγV := trans h1 hγ
        unfold Tup Below
        zfdef) fun m hm ↦ by
    obtain ⟨x, hx, i, hi, z, hz, E, hE, he, -⟩ := hval hm
    obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (ev_iff.mp (ht.1 γ hγ i (hbd hm he)))
    refine ⟨_, zfNat_mem_omega (max a z), fun x' _ i' _ z' _ E' _ h k hk hzk hkB ↦ ?_⟩
    obtain ⟨rfl, rfl, rfl, rfl⟩ := tup_inj.mp ((apply_eq_of_mem hφF h).symm.trans he)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have := zfNat_subset_iff.mp hzk
    exact ⟨zfNat_subset_iff.mpr (by omega), ha k (by omega) hkB⟩
  obtain ⟨r, hr, hgap⟩ := ht.2.2.2.2 g hg hgf
  obtain ⟨s, hs, hγs, hrs⟩ : ∃ s ∈ aleph1In V, (γ = s ∨ γ ∈ s) ∧ (r = s ∨ r ∈ s) := by
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hr) with h | h | h
    exacts [⟨r, hr, .inr h, .inl rfl⟩, ⟨r, hr, .inl h, .inl rfl⟩, ⟨γ, hγ, .inl rfl, .inr h⟩]
  refine ⟨ran φ, ran_mem hφ, fun w hw ↦ ?_, isCountableIn_ran hφ hφf, s, hs,
    fun δ hδ hsδ k hk ↦ ?_⟩
  · obtain ⟨m, h⟩ := mem_ran.mp hw
    exact (ZFSet.pair_mem_prod.mp (hφf.1 h)).2
  have hin {j : ZFSet.{u}} (hj : j = s ∨ j ∈ s) : j ∈ δ := by
    rcases hj with rfl | hj
    exacts [hsδ, (ho.mem hδ).isTransitive.mem_trans hj hsδ]
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (((ev_iff.mp (ht.1 δ hδ γ (hin hγs))).and
    (ev_iff.mp (ht.1 δ hδ r (hin hrs)))).and ((ev_iff.mp hgap).and (ev_iff.mp (ht.2.1 δ hδ))))
  obtain ⟨p, hp, hap, hpA⟩ := ht.2.2.2.1 δ hδ _ (zfNat_mem_omega (max a k))
  obtain ⟨p, rfl⟩ := mem_omega_iff.mp hp
  replace hap := zfNat_subset_iff.mp hap
  obtain ⟨x, hx, i, hi, z, hz, E, hE, he, hpx, hE'⟩ := hval hp
  have hpφ := he ▸ hφm hp
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
  replace hpx := zfNat_subset_iff.mp hpx
  refine ⟨_, hx, i, hi, z, hz, E, hE, mem_ran.mpr ⟨_, hpφ⟩, zfNat_subset_iff.mpr (by omega), hE',
    fun y hy hxy hyB ↦ ?_⟩
  obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
  replace hxy : x < y := zfNat_mem_iff.mp (hxy (ZFSet.mem_insert _ _))
  have hpB := (ha p (by omega)).1.2 ((ha p (by omega)).2.2 hpA)
  have hgp : apply g (zfNat p) ∈ ZFSet.omega.{u} := apply_mem_codomain hgf hp
  have h := (ha p (by omega)).2.1 hpB _ hy ((ha y (by omega)).1.2 hyB)
    (zfNat_mem_iff.mpr (by omega)) _ hgp (pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hp))
  exact hgz _ hp _ hx i hi z hz E hE hpφ _ hy
    ((isOrdinal_omega.mem hy).isTransitive _ h) ((ha y (by omega)).1.1 hyB)

/-- The set `s` of codes of graded sets gives the finite set `F` at `δ` above `k`. -/
private def Gives (V : Set ZFSet.{u}) [TransitiveModel V] (h B δ s k F : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ s, ∃ x ∈ ZFSet.omega.{u}, ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u},
    ZFSet.pair ξ (Tup x i z F) ∈ h ∧ k ⊆ x ∧ Below B δ (insert x x) i z

/-- There is a map of `ω₁` onto the graded sets. -/
private theorem hasSurjectionIn_graded : HasSurjectionIn V (aleph1In V) (graded V) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have h4 := finSets_mem (N := V)
  have h0 : (∅ : ZFSet.{u}) ∈ finSets V := mem_finSets.mpr ⟨ZFSet.empty_subset _, by simp⟩
  have hsq := hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn (M := V) 1)
  have hw1 := hasInjectionIn_of_subset hw (omega_subset_alephNatIn (M := V) 1)
  have step {X : ZFSet.{u}} (hX : X ∈ V) {Y : ZFSet.{u}} (hY : Y ∈ V)
      (hYi : HasInjectionIn V Y (aleph1In V)) (hXi : HasInjectionIn V X (aleph1In V)) :
      HasInjectionIn V (ZFSet.prod Y X) (aleph1In V) :=
    hasInjectionIn_trans (prod_mem hY hX) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hY hX h1 h1 hYi hXi) hsq
  have hF : HasInjectionIn V (finSets V) (aleph1In V) :=
    b3_hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      (hasInjectionIn_refl h1)
  exact hasSurjectionIn_of_hasInjectionIn graded_mem h1
    (mem_graded.mpr ⟨ZFSet.omega_zero, omega_subset_alephNatIn 1 ZFSet.omega_zero,
      ZFSet.omega_zero, h0⟩)
    (step (prod_mem h1 (prod_mem hw h4)) hw hw1
      (step (prod_mem hw h4) h1 (hasInjectionIn_refl h1) (step h4 hw hw1 hF)))

/-- For some parameter, the height of each submodel with this parameter is a right guess for all
sets in the submodel. -/
private theorem exists_guessed {D : ZFSet.{u}} (hD : D ∈ V)
    (hDf : ZFSet.IsFunc (aleph1In V) (powersetIn V (powersetIn V (aleph1In V))) D)
    (hDc : ∀ α ∈ aleph1In V, IsCountableIn V (apply D α) ∧ ∀ s ∈ apply D α, s ⊆ α)
    (hDg : ∀ X ∈ powersetIn V (aleph1In V),
      ∃ C ∈ V, IsClubIn V C ∧ ∀ α ∈ C, X ∩ α ∈ apply D α) :
    ∃ K ∈ V, ∀ θ N, Model V θ N → K ∈ N → powersetIn V (aleph1In V) ∈ N → ∀ X ∈ N,
      X ⊆ aleph1In V → X ∩ Model.height V N ∈ apply D (Model.height V N) := by
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem h1
  have hDF := isFunction_of_isFunc hDf
  have hDm {d : ZFSet.{u}} (hd : d ∈ aleph1In V) : ZFSet.pair d (apply D d) ∈ D :=
    pair_apply_mem hDF ((dom_eq_of_isFunc hDf).symm ▸ hd)
  have hrD := ran_mem hD
  let P := powersetIn V (aleph1In V)
  let K₁ := ZFSet.pairSep (fun X C ↦ C ⊆ aleph1In V ∧ (∀ α ∈ aleph1In V, ∃ β ∈ C, α ∈ β) ∧
    (∀ α ∈ aleph1In V, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C) ∧
    ∀ α ∈ C, ∃ t ∈ ran D, ZFSet.pair α t ∈ D ∧ ∃ s ∈ t, ∀ x ∈ aleph1In V,
      x ∈ s ↔ x ∈ X ∧ x ∈ α) P P
  have hK₁ : K₁ ∈ V := pairSep_mem (by zfdef) hP hP
  refine ⟨K₁, hK₁, fun θ N hm hK₁N hPN X hXN hX ↦ ?_⟩
  have hXP : X ∈ P := (mem_powersetIn h1).mpr ⟨hm.trans hXN, hX⟩
  have hne : ∃ a, a ∈ N := ⟨_, hXN⟩
  set δ := Model.height V N with hδdef
  have hδ : δ ∈ aleph1In V := hm.height_mem
  have hδN {x : ZFSet.{u}} : x ∈ δ ↔ x ∈ N ∧ x ∈ aleph1In V := ZFSet.mem_inter
  obtain ⟨C, hC, ⟨hC1, hC2, hC3⟩, hCg⟩ := hDg X hXP
  have hK {C : ZFSet.{u}} : ZFSet.pair X C ∈ K₁ → C ⊆ aleph1In V ∧
      (∀ α ∈ aleph1In V, ∃ β ∈ C, α ∈ β) ∧
      (∀ α ∈ aleph1In V, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C) ∧
      ∀ α ∈ C, ∃ t ∈ ran D, ZFSet.pair α t ∈ D ∧ ∃ s ∈ t, ∀ x ∈ aleph1In V,
        x ∈ s ↔ x ∈ X ∧ x ∈ α := by
    intro h
    obtain ⟨X', -, C', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hCP : C ∈ P := (mem_powersetIn h1).mpr ⟨hC, hC1⟩
  have hXC : ZFSet.pair X C ∈ K₁ := ZFSet.mem_pairSep.mpr ⟨X, hXP, C, hCP, rfl, hC1, hC2, hC3,
    fun α hα ↦ ⟨_, mem_ran.mpr ⟨_, hDm (hC1 hα)⟩, hDm (hC1 hα), _, hCg α hα,
      fun x _ ↦ ZFSet.mem_inter⟩⟩
  obtain ⟨C, hCN, hC⟩ := hm.pick (hm.section_mem hPN hK₁N hXN)
    ⟨C, ZFSet.mem_sep.mpr ⟨hCP, hXC⟩⟩
  obtain ⟨hC1, hC2, hC3, hCg⟩ := hK (ZFSet.mem_sep.mp hC).2
  have h0N : (∅ : ZFSet.{u}) ∈ δ := hδN.mpr
    ⟨elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne,
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  have hδC : δ ∈ C := hC3 δ hδ (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0N)) fun β hβ ↦ by
    obtain ⟨hβN, hβ1⟩ := hδN.mp hβ
    obtain ⟨γ, hγN, hγC, hβγ⟩ := hm.witness hCN (P := fun γ ↦ β ∈ γ) (PureDelta0.mem 1 0) [β]
      (by simpa using hβN) (fun _ _ ↦ Iff.rfl) (hC2 β hβ1)
    exact ⟨γ, hγC, hβγ, hδN.mpr ⟨hγN, hC1 hγC⟩⟩
  obtain ⟨t, -, htD, s, hst, hs⟩ := hCg δ hδC
  have hsδ := (hDc δ hδ).2 s ((apply_eq_of_mem hDF htD).symm ▸ hst)
  have : s = X ∩ δ := by
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨fun hx ↦ (hs x (ho.isTransitive _ hδ (hsδ hx))).mp hx,
      fun hx ↦ (hs x (ho.isTransitive _ hδ hx.2)).mpr hx⟩
  rwa [apply_eq_of_mem hDF htD, ← this]

/-- **The ground model.** Jensen's principle `♢*` gives, for each tower of sets of naturals, a dense
system which guesses graded families. -/
theorem exists_guesses (hD : DiamondStarIn V) (hB : B ∈ V) (ht : IsTower V (aleph1In V) B A) :
    ∃ T ∈ V, IsDenseSystemIn V T ∧ Guesses V T B := by
  obtain ⟨D, hD, hDf, hDc, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have h4 := finSets_mem (N := V)
  have h5 := codes_mem (N := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem h1
  have hDF := isFunction_of_isFunc hDf
  have hDm {d : ZFSet.{u}} (hd : d ∈ aleph1In V) : ZFSet.pair d (apply D d) ∈ D :=
    pair_apply_mem hDF ((dom_eq_of_isFunc hDf).symm ▸ hd)
  have hrD := ran_mem hD
  obtain ⟨h, hh, hhf, hhs⟩ := hasSurjectionIn_graded (V := V)
  have hhF := isFunction_of_isFunc hhf
  -- the families and the stages
  let P := powersetIn V (aleph1In V)
  let J := ZFSet.prod (aleph1In V) (ZFSet.prod P ZFSet.omega)
  have hJ : J ∈ V := prod_mem h1 (prod_mem hP hw)
  let L := ZFSet.sep (fun p ↦ ∃ δ ∈ aleph1In V, ∃ s ∈ P, ∃ k ∈ ZFSet.omega.{u}, ∃ F ∈ finSets V,
    p = ZFSet.pair (ZFSet.pair δ (ZFSet.pair s k)) F ∧ Gives V h B δ s k F)
    (ZFSet.prod J (finSets V))
  have hL : L ∈ V := sep_mem_of_definable (by unfold Gives Tup Below; zfdef) (prod_mem hJ h4)
  have hLm {δ s k F : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hs : s ∈ P) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair δ (ZFSet.pair s k)) F ∈ L ↔ F ∈ finSets V ∧ Gives V h B δ s k F := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hF, hg⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩⟩, hF⟩, δ, hδ, s, hs, k, hk, F,
        hF, rfl, hg⟩⟩
    rintro ⟨-, δ', -, s', -, k', -, F', hF', he, hg⟩
    obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨hF', hg⟩
  let R := ZFSet.sep (fun p ↦ ∃ d ∈ aleph1In V, ∃ δ ∈ aleph1In V, ∃ s ∈ P, ∃ k ∈ ZFSet.omega.{u},
    p = ZFSet.pair d (ZFSet.pair δ (ZFSet.pair s k)) ∧ ZFSet.omega ⊆ δ ∧ (δ ∈ d ∨ δ = d) ∧
      ∃ t ∈ ran D, ZFSet.pair δ t ∈ D ∧ s ∈ t) (ZFSet.prod (aleph1In V) J)
  have hR : R ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h1 hJ)
  have hRm {d δ s k : ZFSet.{u}} : ZFSet.pair d (ZFSet.pair δ (ZFSet.pair s k)) ∈ R ↔
      d ∈ aleph1In V ∧ δ ∈ aleph1In V ∧ s ∈ P ∧ k ∈ ZFSet.omega ∧ ZFSet.omega ⊆ δ ∧
        (δ ∈ d ∨ δ = d) ∧ s ∈ apply D δ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hd, hδ, hs, hk, hδw, hδd, hsD⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩⟩⟩,
        d, hd, δ, hδ, s, hs, k, hk, rfl, hδw, hδd, _, mem_ran.mpr ⟨_, hDm hδ⟩, hDm hδ, hsD⟩⟩
    rintro ⟨-, d', hd', δ', hδ', s', hs', k', hk', he, h2, h3, t, -, ht', hst⟩
    obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨hd', hδ', hs', hk', h2, h3, (apply_eq_of_mem hDF ht').symm ▸ hst⟩
  have hRb {d b : ZFSet.{u}} (hb : ZFSet.pair d b ∈ R) : ∃ δ s k, b = ZFSet.pair δ (ZFSet.pair s k)
      := by
    obtain ⟨-, _, -, δ, -, s, -, k, -, he, -⟩ := ZFSet.mem_sep.mp hb
    exact ⟨δ, s, k, (ZFSet.pair_inj.mp he).2⟩
  obtain ⟨T, hT, hTd, hTn⟩ := exists_system hL ZFSet.sep_subset hJ hR (fun d hd ↦ by
      -- countably many families at each stage
      have hdV := trans h1 hd
      let Δ := insert d d
      have hΔ : Δ ∈ V := insert_mem hdV hdV
      have hΔ1 : Δ ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 d hd
      have hΔc : IsCountableIn V Δ := isCountableIn_of_mem_aleph1In hΔ1
      have hSc := CccPrecaliber.isCountableIn_biUnion hΔ hP hΔc
        (R := fun δ s ↦ ∃ t ∈ ran D, ZFSet.pair δ t ∈ D ∧ s ∈ t) (by zfdef) fun δ hδ ↦ by
          have hδ1 := ho.isTransitive _ hΔ1 hδ
          refine isCountableIn_of_subset (sep_mem_of_definable (by
            have := trans h1 hδ1
            zfdef) hP) (trans hrD (mem_ran.mpr ⟨_, hDm hδ1⟩)) (fun s hs ↦ ?_) (hDc δ hδ1).1
          obtain ⟨-, t, -, ht', hst⟩ := ZFSet.mem_sep.mp hs
          exact (apply_eq_of_mem hDF ht').symm ▸ hst
      have hS : ZFSet.sep (fun s ↦ ∃ δ ∈ Δ, ∃ t ∈ ran D, ZFSet.pair δ t ∈ D ∧ s ∈ t) P ∈ V :=
        sep_mem_of_definable (by zfdef) hP
      refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hJ)
        (prod_mem hΔ (prod_mem hS hw)) (fun b hb ↦ ?_)
        (isCountableIn_prod hΔ (prod_mem hS hw) hΔc (isCountableIn_prod hS hw hSc
          isCountableIn_omega))
      obtain ⟨-, hb⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨δ, s, k, rfl⟩ := hRb hb
      obtain ⟨-, hδ, hs, hk, -, hδd, hsD⟩ := hRm.mp hb
      have hδΔ : δ ∈ Δ := ZFSet.mem_insert_iff.mpr hδd.symm
      exact ZFSet.pair_mem_prod.mpr ⟨hδΔ, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, δ, hδΔ, _,
        mem_ran.mpr ⟨_, hDm hδ⟩, hDm hδ, hsD⟩, hk⟩⟩)
    (fun d b hb ↦ by
      obtain ⟨δ, s, k, rfl⟩ := hRb hb
      obtain ⟨hd, -, -, -, h, hδd, -⟩ := hRm.mp hb
      rcases hδd with hδd | rfl
      exacts [h.trans ((ho.mem hd).isTransitive _ hδd), h])
    fun d hd d' hd' hdd b hb ↦ by
      obtain ⟨δ, s, k, rfl⟩ := hRb hb
      obtain ⟨-, h2, h3, h4, h5, hδd, h6⟩ := hRm.mp hb
      refine hRm.mpr ⟨hd', h2, h3, h4, h5, ?_, h6⟩
      rcases hdd with hdd | rfl
      · rcases hδd with hδd | rfl
        exacts [.inl ((ho.mem hd').isTransitive.mem_trans hδd hdd), .inl hdd]
      · exact hδd
  -- the relations used for the choices in the submodel
  obtain ⟨K₁, hK₁, hK₁g⟩ := exists_guessed hD hDf hDc hDg
  have hG := powersetIn_mem (graded_mem (V := V))
  let O := ZFSet.prod (powersetIn V (graded V)) (codes V)
  let O' := ZFSet.prod (powersetIn V (graded V)) (aleph1In V)
  let K₂ := ZFSet.pairSep (fun p q ↦ ∃ Z ∈ powersetIn V (graded V), ∃ c ∈ codes V,
    ∃ U ∈ powersetIn V (graded V), ∃ r ∈ aleph1In V, p = ZFSet.pair Z c ∧ q = ZFSet.pair U r ∧
      U ⊆ Z ∧ IsCountableIn V U ∧ Spreads V T B c U r) O O'
  have hK₂ : K₂ ∈ V := pairSep_mem (by
    have hcd : Definable1 V (IsCountableIn V) := definable1_isCountableIn
    have hms := definable_miss hT
    unfold Spreads Tup Below
    zfdef [hcd, hms]) (prod_mem hG h5) (prod_mem hG h1)
  have hguess : Guesses V T B := by
    intro l hl
    obtain ⟨θ, N, hm, hN⟩ := exists_model_list (V := V) (l ++ [K₁, K₂, P, O, O', h, graded V,
      ZFSet.omega, ZFSet.prod (finSets V) (finSets V)]) (by
        intro x hx
        rcases List.mem_append.mp hx with hx | hx
        · exact hl x hx
        · simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          exacts [hK₁, hK₂, hP, prod_mem hG h5, prod_mem hG h1, hh, graded_mem, hw,
            prod_mem h4 h4])
    refine ⟨θ, N, hm, fun x hx ↦ hN x (List.mem_append_left _ hx), ?_⟩
    have hN' := fun x hx ↦ hN x (List.mem_append_right l hx)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN'
    obtain ⟨hK₁N, hK₂N, hPN, hON, hON', hhN, hgN, hwN, -⟩ := hN'
    have h1N := hm.aleph1 hwN
    have hne : ∃ a, a ∈ N := ⟨_, hwN⟩
    intro Z hZ hZm k hk a ha haN n hn
    set δ := Model.height V N with hδdef
    have hδ : δ ∈ aleph1In V := hm.height_mem
    have hδo := ho.mem hδ
    have hδN {x : ZFSet.{u}} : x ∈ δ ↔ x ∈ N ∧ x ∈ aleph1In V := ZFSet.mem_inter
    have hZV := hm.trans hZ
    let X := ZFSet.sep (fun ξ ↦ ∃ u ∈ Z, ZFSet.pair ξ u ∈ h) (aleph1In V)
    have hXN : X ∈ N := sep_mem_model hm h1N (by bdef hne)
    have hguessed : X ∩ δ ∈ apply D δ := hK₁g θ N hm hK₁N hPN X hXN ZFSet.sep_subset
    have hsP : X ∩ δ ∈ P := (mem_powersetIn h1).mpr ⟨trans hP
      ((mem_powersetIn hP).mp (apply_mem_codomain hDf hδ)|>.2 hguessed), fun x hx ↦
        ho.isTransitive _ hδ (ZFSet.mem_inter.mp hx).2⟩
    have hwδ : ZFSet.omega.{u} ⊆ δ := fun x hx ↦ hδN.mpr
      ⟨hm.countable_subset hwN isCountableIn_omega hx, omega_subset_alephNatIn 1 hx⟩
    have hbR : ZFSet.pair δ (ZFSet.pair δ (ZFSet.pair (X ∩ δ) k)) ∈ R :=
      hRm.mpr ⟨hδ, hδ, hsP, hk, hwδ, .inr rfl, hguessed⟩
    have hδa : δ ∈ a ∨ δ = a := by
      rcases hδo.mem_trichotomous (ho.mem ha) with h | h | h
      exacts [.inl h, .inr h, (haN (hδN.mp h).1).elim]
    obtain ⟨F, hF, hFn⟩ := hTn _ (ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hsP, hk⟩⟩)
      δ hδ hbR (fun c hc hcδ ↦ by
        -- the guessed family is active
        have hcN : c ∈ N := hm.finite_mem hwN (mem_codes.mp hc).2 fun p hp ↦ by
          obtain ⟨b, hb, j, hj, rfl⟩ := hcδ p hp
          exact hm.pair (hδN.mp hb).1 (hm.countable_subset hwN isCountableIn_omega hj)
        have hZG {U : ZFSet.{u}} (hU : U ∈ V) (hUZ : U ⊆ Z) : U ∈ powersetIn V (graded V) :=
          (mem_powersetIn graded_mem).mpr ⟨hU, hUZ.trans hZm.1⟩
        obtain ⟨U, hU, hUZ, hUc, r, hr, hs⟩ := exists_spreads hB hT ht hZV hZm hc
        obtain ⟨q, hqN, hq⟩ := hm.pick (hm.section_mem hON' hK₂N (hm.pair hZ hcN))
          ⟨ZFSet.pair U r, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hZG hU hUZ, hr⟩, ZFSet.mem_pairSep.mpr
              ⟨_, ZFSet.pair_mem_prod.mpr ⟨hZG hZV subset_rfl, hc⟩, _,
                ZFSet.pair_mem_prod.mpr ⟨hZG hU hUZ, hr⟩, rfl, Z, hZG hZV subset_rfl, c, hc, U,
                hZG hU hUZ, r, hr, rfl, rfl, hUZ, hUc, hs⟩⟩⟩
        obtain ⟨p', -, q', -, he, Z', -, c', -, U, hUG, r, hr, rfl, rfl, hUZ, hUc, hs⟩ :=
          ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp hq).2
        obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨hUN, hrN⟩ := hm.unpair hqN
        obtain ⟨x, hx, i, hi, z, hz, E, hE, hEU, hkx, hEc, hb⟩ :=
          hs δ hδ (hδN.mpr ⟨hrN, hr⟩) k hk
        have hEN := hm.countable_subset hUN hUc hEU
        have hE' : E ∈ N := (hm.unpair (hm.unpair (hm.unpair hEN).2).2).2
        have hEm := mem_finSets.mp hE
        obtain ⟨ξ, hξN, hξ, hξh⟩ := hm.witness h1N (P := fun ξ ↦ ZFSet.pair ξ (Tup x i z E) ∈ h)
          (PureDelta0.pair_mem 0 1 2) [Tup x i z E, h] (by simp [hEN, hhN]) (fun _ _ ↦ Iff.rfl)
          (hhs _ (hZm.1 (hUZ hEU)))
        refine ⟨E, (hLm hδ hsP hk).mpr ⟨hE, ξ, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
          ⟨hξ, _, hUZ hEU, hξh⟩, hδN.mpr ⟨hξN, hξ⟩⟩, x, hx, i, hi, z, hz, hξh, hkx, hb⟩,
          fun y hy ↦ hδN.mpr ⟨hm.countable_subset hE'
            (CccPrecaliber.isCountableIn_of_finite (trans h4 hE) hEm.2) hy, hEm.1 hy⟩, hEc⟩)
      a ha hδa n hn
    obtain ⟨-, ξ, hξ, x, hx, i, hi, z, hz, hξh, hkx, hb⟩ := (hLm hδ hsP hk).mp hF
    obtain ⟨hξX, hξδ⟩ := ZFSet.mem_inter.mp hξ
    obtain ⟨hξ1, u, hu, hξu⟩ := ZFSet.mem_sep.mp hξX
    obtain ⟨u', hu'N, -, hu'⟩ := hm.witness hgN (P := fun u ↦ ZFSet.pair ξ u ∈ h)
      (PureDelta0.pair_mem 1 0 2) [ξ, h] (by simp [hhN, (hδN.mp hξδ).1]) (fun _ _ ↦ Iff.rfl)
      ⟨u, hZm.1 hu, hξu⟩
    obtain rfl := hhF.2 _ _ _ hξu hξh
    obtain rfl := hhF.2 _ _ _ hu' hξh
    exact ⟨x, i, z, F, hu, hu'N, hkx, hb, hFn⟩
  exact ⟨T, hT, hTd hguess.isFullIn, hguess⟩

end TopologyByExample.Forcing.GradedFull
