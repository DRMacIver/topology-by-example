/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer012

/-!
# Supports in a generic extension

Let every condition of a forcing notion have a countable support, a subset of `κ` in the ground
model, and suppose that all antichains are countable. A subset of `ω₁ × ω₁` in the extension is
supported by `S` if it has a name using only conditions with support contained in `S`. Every
countable set has a countable support, and the supports of the restrictions of a set are given by
the initial segments of one sequence of length `ω₁`. So the extension satisfies the assumption on
supports as soon as it has enough reals such that a real splits all infinite sets of the
submodels given by supports not containing its index.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- A generic extension `V` of `M` by the filter `g` on `P`, where `s` gives countable supports of
the conditions and sets of pairs of countable ordinals have names given by countable sets of
conditions. -/
structure Supports (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V]
    (P κ s g : ZFSet.{u}) : Prop where
  /-- The ground model is contained in the extension. -/
  sub : M ⊆ V
  /-- The first uncountable cardinal is preserved. -/
  aleph : aleph1In V = aleph1In M
  /-- The forcing notion belongs to the ground model. -/
  P_mem : P ∈ M
  /-- The set of indices belongs to the ground model. -/
  κ_mem : κ ∈ M
  /-- The support function belongs to the ground model. -/
  s_mem : s ∈ M
  /-- Supports are countable. -/
  s_func : ZFSet.IsFunc P (cntSubsetsIn M κ) s
  /-- The filter belongs to the extension. -/
  g_mem : g ∈ V
  /-- Names for sets of pairs. -/
  names : ∀ Z ∈ V, Z ⊆ ZFSet.prod (aleph1In M) (aleph1In M) → ∃ F ∈ M,
    ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M P) F ∧
      ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), (e ∈ Z ↔ ∃ p ∈ apply F e, p ∈ g)

/-- The set `E` has a name using only conditions with support contained in `S`. -/
@[expose] def SupportedBy (M : Set ZFSet.{u}) [TransitiveModel M] (P κ s g S E : ZFSet.{u}) :
    Prop :=
  ∃ F ∈ powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P),
    (∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
      ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ S) ∧
    ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), (e ∈ E ↔ ∃ p ∈ g, ZFSet.pair e p ∈ F)

section Countable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y f C : ZFSet.{u}}

private theorem pair_apply (hf : ZFSet.IsFunc X Y f) {x : ZFSet.{u}} (hx : x ∈ X) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

private theorem pair_iff (hf : ZFSet.IsFunc X Y f) {x y : ZFSet.{u}} (hx : x ∈ X) :
    ZFSet.pair x y ∈ f ↔ apply f x = y :=
  ⟨fun h ↦ apply_eq_of_mem (isFunction_of_isFunc hf) h, fun h ↦ h ▸ pair_apply hf hx⟩

/-- The image of a countable set under a function is a countable set. -/
private theorem exists_image (hf : f ∈ V) (hff : ZFSet.IsFunc X Y f) (hC : C ∈ V) (hCX : C ⊆ X)
    (hc : IsCountableIn V C) : ∃ D ∈ V, D ⊆ Y ∧ IsCountableIn V D ∧
      ∀ y, y ∈ D ↔ ∃ x ∈ C, apply f x = y := by
  have hD : ran (restrict f C) ∈ V := ran_mem (restrict_mem hf hC)
  have hm (y : ZFSet.{u}) : y ∈ ran (restrict f C) ↔ ∃ x ∈ C, apply f x = y := by
    rw [mem_ran]
    refine exists_congr fun x ↦ ?_
    rw [pair_mem_restrict, and_comm]
    exact and_congr_right fun hx ↦ pair_iff hff (hCX hx)
  refine ⟨_, hD, fun y hy ↦ ?_, ?_, hm⟩
  · obtain ⟨x, hx, rfl⟩ := (hm y).mp hy
    exact apply_mem_codomain hff (hCX hx)
  refine isCountableIn_of_hasSurjectionIn hD hC ⟨restrict f C, restrict_mem hf hC, ⟨?_, ?_⟩, ?_⟩ hc
  · intro z hz
    obtain ⟨hz', x, hx, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · intro x hx
    refine ⟨_, pair_mem_restrict.mpr ⟨pair_apply hff (hCX hx), hx⟩, fun y hy ↦ ?_⟩
    exact ((pair_iff hff (hCX hx)).mp (pair_mem_restrict.mp hy).1).symm
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (pair_mem_restrict.mp hx).2, hx⟩

/-- Countably many countable subsets are contained in one. -/
private theorem exists_cover {κ : ZFSet.{u}} (hκ : κ ∈ V) (hf : f ∈ V)
    (hff : ZFSet.IsFunc X (cntSubsetsIn V κ) f) (hC : C ∈ V) (hCX : C ⊆ X)
    (hc : IsCountableIn V C) : ∃ S ∈ cntSubsetsIn V κ, ∀ x ∈ C, apply f x ⊆ S := by
  obtain ⟨D, hD, hDs, hDc, hm⟩ := exists_image hf hff hC hCX hc
  have h (y) (hy : y ∈ D) := (mem_cntSubsetsIn hκ).mp (hDs hy)
  refine ⟨ZFSet.sUnion D, (mem_cntSubsetsIn hκ).mpr ⟨sUnion_mem hD, fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn hD hDc fun y hy ↦ (h y hy).2.2⟩, fun x hx i hi ↦
      ZFSet.mem_sUnion.mpr ⟨_, (hm _).mpr ⟨x, hx, rfl⟩, hi⟩⟩
  obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
  exact (h y hy).2.1 hx

/-- Countably many witnesses below `ω₁` are bounded. -/
private theorem exists_bound {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hC : C ∈ V) (hc : IsCountableIn V C) (h : ∀ x ∈ C, ∃ η ∈ aleph1In V, R x η) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ C, ∃ η ∈ γ, R x η := by
  obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable hC aleph1In_mem hR h
  obtain ⟨D, hD, hDs, hDc, hm⟩ := exists_image hf hff hC (fun _ h ↦ h) hc
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hD hDs hDc
  exact ⟨γ, hγ, fun x hx ↦ ⟨_, hb _ ((hm _).mpr ⟨x, hx, rfl⟩), hfR x hx⟩⟩

/-- Closure points of a definable relation. -/
private theorem exists_closure_point {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ ξ ∈ aleph1In V, ∃ γ ∈ aleph1In V, R ξ γ) {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, β ∈ δ ∧ ∀ ξ ∈ δ, ∃ γ ∈ δ, R ξ γ := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨φ, hφ, hφf, hφR⟩ := exists_selector_of_definable
    (P := fun z γ ↦ ∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In V, z = ZFSet.pair n ξ → R ξ γ)
    (prod_mem hω ho) ho (by zfdef [hR]) (by
      intro z hz
      obtain ⟨n, -, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨γ, hγ, hR⟩ := h ξ hξ
      refine ⟨γ, hγ, fun _ _ ξ' _ he ↦ ?_⟩
      obtain rfl := (ZFSet.pair_inj.mp he).2
      exact hR)
  obtain ⟨-, -, hub, -⟩ := isClubIn_closedUnder_omega_prod hφ hφf
  obtain ⟨δ, hδ, hβδ⟩ := hub β hβ
  obtain ⟨hδ, hcl⟩ := ZFSet.mem_sep.mp hδ
  refine ⟨δ, hδ, hβδ, fun ξ hξ ↦ ?_⟩
  have hξo := isOrdinal_aleph1In.isTransitive _ hδ hξ
  exact ⟨_, hcl _ (zfNat_mem_omega 0) ξ hξ, hφR _ (ZFSet.pair_mem_prod.mpr
    ⟨zfNat_mem_omega 0, hξo⟩) _ (zfNat_mem_omega 0) ξ hξo rfl⟩

private theorem countable_prod {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V)
    (hAc : IsCountableIn V A) (hBc : IsCountableIn V B) : IsCountableIn V (ZFSet.prod A B) :=
  hasInjectionIn_trans (prod_mem hA hB) (prod_mem omega_mem omega_mem) omega_mem
    (hasInjectionIn_prod_map hA hB omega_mem omega_mem hAc hBc) hasInjectionIn_omega_prod_omega

/-- Two countable ordinals have a common upper bound. -/
private theorem exists_upper {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, ξ ∈ γ ∧ η ∈ γ := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨γ, hγ, h⟩ := exists_bound_of_isCountableIn_aleph1 (upair_mem (trans ho hξ) (trans ho hη))
    (fun x hx ↦ (ZFSet.mem_pair.mp hx).elim (· ▸ hξ) (· ▸ hη))
    (isCountableIn_upair (trans ho hξ) (trans ho hη))
  exact ⟨γ, hγ, h _ (ZFSet.mem_pair.mpr (.inl rfl)), h _ (ZFSet.mem_pair.mpr (.inr rfl))⟩

end Countable

theorem isRel_iff_subset {o E : ZFSet.{u}} : IsRel o E ↔ E ⊆ ZFSet.prod o o :=
  forall₂_congr fun _ _ ↦ ZFSet.mem_prod.symm

namespace Supports

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {P κ s g : ZFSet.{u}}

/-- Each set of pairs has a sequence of supports for its restrictions. -/
private theorem exists_supports (H : Supports M V P κ s g) {F : ZFSet.{u}} (hF : F ∈ M)
    (hFf : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M P) F) :
    ∃ t ∈ M, ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M κ) t ∧
      ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ apply F e, apply s p ⊆ apply t e := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hP := H.P_mem
  have hκ := H.κ_mem
  have hs := H.s_mem
  have hO : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M := prod_mem ho ho
  have hcP : cntSubsetsIn M P ∈ M := cntSubsetsIn_mem hP
  have hcκ : cntSubsetsIn M κ ∈ M := cntSubsetsIn_mem hκ
  obtain ⟨t, ht, htf, h⟩ := exists_selector_of_definable
    (P := fun e S ↦ ∀ A ∈ cntSubsetsIn M P, ZFSet.pair e A ∈ F → ∀ p ∈ A,
      ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ S) hO hcκ (by zfdef) (by
    intro e he
    have hA := (mem_cntSubsetsIn hP).mp (apply_mem_codomain hFf he)
    obtain ⟨S, hS, h⟩ := exists_cover hκ hs H.s_func hA.1 hA.2.1 hA.2.2
    refine ⟨S, hS, fun A _ hA' p hp c _ hc ↦ ?_⟩
    obtain rfl := (pair_iff hFf he).mp hA'
    exact (pair_iff H.s_func (hA.2.1 hp)).mp hc ▸ h p hp)
  refine ⟨t, ht, htf, fun e he p hp ↦ ?_⟩
  have hA := apply_mem_codomain hFf he
  have hpP := ((mem_cntSubsetsIn hP).mp hA).2.1 hp
  exact h e he _ hA (pair_apply hFf he) p hp _ (apply_mem_codomain H.s_func hpP)
    (pair_apply H.s_func hpP)

/-- A sequence enumerating the supports of a name. -/
private theorem exists_enumeration (H : Supports M V P κ s g) (hκ : ∃ i, i ∈ κ) {t : ZFSet.{u}}
    (ht : t ∈ M)
    (htf : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M κ) t) :
    ∃ a ∈ M, ZFSet.IsFunc (aleph1In M) κ a ∧
      ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ i ∈ apply t e,
        ∃ ξ ∈ aleph1In M, ZFSet.pair ξ i ∈ a := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hO : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M := prod_mem ho ho
  obtain ⟨k, hk⟩ := hκ
  have hkM := trans H.κ_mem hk
  have hO1 : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self ho isCardinalIn_aleph1In omega_subset_aleph1In
  have hr : HasInjectionIn M (ran t) (aleph1In M) := by
    refine hasInjectionIn_trans (ran_mem ht) hO ho
      (hasInjectionIn_of_hasSurjectionIn (ran_mem ht) hO ⟨t, ht, ⟨fun z hz ↦ ?_, htf.2⟩, ?_⟩) hO1
    · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
    · intro y hy
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (htf.1 hx)).1, hx⟩
  have hcount {c : ZFSet.{u}} (hc : c ∈ M) (h : IsCountableIn M c) :
      HasInjectionIn M c (aleph1In M) :=
    hasInjectionIn_trans hc omega_mem ho h (hasInjectionIn_of_subset omega_mem
      omega_subset_aleph1In)
  have hU : HasInjectionIn M (ZFSet.sUnion (ran t)) (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_aleph1 (ran_mem ht) hr fun c hc ↦ ?_
    obtain ⟨x, hx⟩ := mem_ran.mp hc
    have := (mem_cntSubsetsIn H.κ_mem).mp (ZFSet.pair_mem_prod.mp (htf.1 hx)).2
    exact hcount this.1 this.2.2
  let T := ZFSet.sUnion (ran t) ∪ {k}
  have hT : T ∈ M := union_mem (sUnion_mem (ran_mem ht)) (singleton_mem hkM)
  have hTi : HasInjectionIn M T (aleph1In M) :=
    hasInjectionIn_union_aleph1 (sUnion_mem (ran_mem ht)) (singleton_mem hkM) hU
      (hcount (singleton_mem hkM) (isCountableIn_singleton hkM))
  obtain ⟨a, ha, haf, has⟩ := hasSurjectionIn_of_hasInjectionIn hT ho
    (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))) hTi
  refine ⟨a, ha, ⟨fun z hz ↦ ?_, haf.2⟩, fun e he i hi ↦ has i (ZFSet.mem_union.mpr (.inl
    (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨e, pair_apply htf he⟩, hi⟩)))⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
  refine ZFSet.pair_mem_prod.mpr ⟨hx, ?_⟩
  rcases ZFSet.mem_union.mp hy with hy | hy
  · obtain ⟨c, hc, hy⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨x, hx⟩ := mem_ran.mp hc
    exact ((mem_cntSubsetsIn H.κ_mem).mp (ZFSet.pair_mem_prod.mp (htf.1 hx)).2).2.1 hy
  · exact ZFSet.mem_singleton.mp hy ▸ hk

/-- The restriction of a set of pairs to a suitable `δ` is supported by the first `δ` terms of
a sequence. -/
private theorem exists_stage (H : Supports M V P κ s g) (hκ : ∃ i, i ∈ κ) {Z : ZFSet.{u}}
    (hZ : Z ∈ V) (hZo : Z ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) :
    ∃ a ∈ M, ZFSet.IsFunc (aleph1In M) κ a ∧
      ∀ f ∈ V, ZFSet.IsFunc (aleph1In M) (aleph1In M) f → ∀ β ∈ aleph1In M,
        ∃ δ ∈ aleph1In M, β ∈ δ ∧ (∀ ξ ∈ δ, ∀ η ∈ aleph1In M, ZFSet.pair ξ η ∈ f → η ∈ δ) ∧
          ∃ A ∈ cntSubsetsIn M κ, SupportedBy M P κ s g A (Z ∩ ZFSet.prod δ δ) ∧
            ∀ i ∈ A, ∃ ξ ∈ δ, ZFSet.pair ξ i ∈ a := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hO : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M := prod_mem ho ho
  have hP := H.P_mem
  have hs := H.s_mem
  have hκM := H.κ_mem
  have hcP : cntSubsetsIn M P ∈ M := cntSubsetsIn_mem hP
  have hcκ : cntSubsetsIn M κ ∈ M := cntSubsetsIn_mem hκM
  obtain ⟨F, hF, hFf, hFZ⟩ := H.names Z hZ hZo
  obtain ⟨t, ht, htf, hts⟩ := H.exists_supports hF hFf
  obtain ⟨a, ha, haf, hat⟩ := H.exists_enumeration hκ ht htf
  refine ⟨a, ha, haf, fun f hf hff β hβ ↦ ?_⟩
  have hoV := H.sub ho
  have hcV := H.sub hcκ
  have haV := H.sub ha
  have htV := H.sub ht
  let Q (e γ : ZFSet.{u}) : Prop := ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair e c ∈ t → ∀ i ∈ c,
    ∃ η ∈ γ, ZFSet.pair η i ∈ a
  have hQ : Definable2 V Q := by
    unfold Q
    zfdef
  have htr {ξ δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) (h : ξ ∈ δ) : ξ ∈ aleph1In M :=
    isOrdinal_aleph1In.isTransitive _ hδ h
  have hQe (e) (he : e ∈ ZFSet.prod (aleph1In M) (aleph1In M)) : ∃ γ ∈ aleph1In M, Q e γ := by
    have hc := (mem_cntSubsetsIn hκM).mp (apply_mem_codomain htf he)
    obtain ⟨γ, hγ, h⟩ := exists_bound (V := M) (R := fun i η ↦ ZFSet.pair η i ∈ a) (by zfdef)
      hc.1 hc.2.2 fun i hi ↦ hat e he i hi
    exact ⟨γ, hγ, fun c _ hc i hi ↦ h i (((pair_iff htf he).mp hc).symm ▸ hi)⟩
  let R (ξ γ : ZFSet.{u}) : Prop := ξ ∈ γ ∧ (∀ η ∈ aleph1In M, ZFSet.pair ξ η ∈ f → η ∈ γ) ∧
    ∀ u ∈ ξ, ∀ v ∈ ξ, ∃ γ' ∈ γ, Q (ZFSet.pair u v) γ'
  have hR : Definable2 V R := by
    unfold R
    zfdef [hQ]
  have hRe (ξ) (hξ : ξ ∈ aleph1In M) : ∃ γ ∈ aleph1In M, R ξ γ := by
    have hξM := trans ho hξ
    have hξc := isCountableIn_of_mem_aleph1In hξ
    have hQM : Definable2 M Q := by
      unfold Q
      zfdef
    obtain ⟨γ, hγ, h⟩ := exists_bound (V := M) hQM (prod_mem hξM hξM)
      (countable_prod hξM hξM hξc hξc) fun e he ↦ by
        obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp he
        exact hQe _ (ZFSet.pair_mem_prod.mpr ⟨htr hξ hu, htr hξ hv⟩)
    obtain ⟨γ₁, hγ₁, h₁, h₂⟩ := exists_upper hξ (apply_mem_codomain hff hξ)
    obtain ⟨γ₂, hγ₂, h₃, h₄⟩ := exists_upper hγ hγ₁
    have ho₂ := (isOrdinal_aleph1In.mem hγ₂).isTransitive
    refine ⟨γ₂, hγ₂, ho₂ _ h₄ h₁, fun η _ hη ↦ ?_, fun u hu v hv ↦ ?_⟩
    · exact (pair_iff hff hξ).mp hη ▸ ho₂ _ h₄ h₂
    · obtain ⟨γ', hγ', hq⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)
      exact ⟨γ', ho₂ _ h₃ hγ', hq⟩
  obtain ⟨δ, hδ, hβδ, hcl⟩ := exists_closure_point (V := V) hR (by rwa [H.aleph])
    (β := β) (by rwa [H.aleph])
  rw [H.aleph] at hδ
  have hδM := trans ho hδ
  have hδo := isOrdinal_aleph1In.mem hδ
  have hsub : ZFSet.prod δ δ ⊆ ZFSet.prod (aleph1In M) (aleph1In M) := fun z hz ↦ by
    obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨htr hδ hu, htr hδ hv⟩
  obtain ⟨A, hA, hAs, hAc, hAm⟩ := exists_image ha haf hδM (fun _ h ↦ htr hδ h)
    (isCountableIn_of_mem_aleph1In hδ)
  have hdd : ZFSet.prod δ δ ∈ M := prod_mem hδM hδM
  let F' := ZFSet.sep (fun z ↦ ∃ e ∈ ZFSet.prod δ δ, ∃ p ∈ P, ∃ B ∈ cntSubsetsIn M P,
    z = ZFSet.pair e p ∧ ZFSet.pair e B ∈ F ∧ p ∈ B)
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P)
  have hF' {e p : ZFSet.{u}} : ZFSet.pair e p ∈ F' ↔ e ∈ ZFSet.prod δ δ ∧ p ∈ apply F e := by
    constructor
    · intro h
      obtain ⟨-, e', he, p', -, B, -, he', hB, hp⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨he, (pair_iff hFf (hsub he)).mp hB ▸ hp⟩
    · rintro ⟨he, hp⟩
      have hB := apply_mem_codomain hFf (hsub he)
      have hpP := ((mem_cntSubsetsIn hP).mp hB).2.1 hp
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsub he, hpP⟩, e, he, p, hpP, _, hB, rfl,
        pair_apply hFf (hsub he), hp⟩
  refine ⟨δ, hδ, hβδ, fun ξ hξ η hη h ↦ ?_, A, (mem_cntSubsetsIn hκM).mpr ⟨hA, hAs, hAc⟩, ?_, ?_⟩
  · obtain ⟨γ, hγ, -, h', -⟩ := hcl ξ hξ
    exact hδo.isTransitive _ hγ (h' η hη h)
  · refine ⟨F', (mem_powersetIn (prod_mem hO hP)).mpr
      ⟨sep_mem_of_definable (by zfdef) (prod_mem hO hP), ZFSet.sep_subset⟩, ?_, ?_⟩
    · intro e he p hpP h c _ hc i hi
      obtain ⟨hed, hp⟩ := hF'.mp h
      obtain rfl := (pair_iff H.s_func hpP).mp hc
      have hi := hts e he p hp hi
      obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hed
      obtain ⟨ξ, hξ, hu', hv'⟩ : ∃ ξ ∈ δ, u ∈ ξ ∧ v ∈ ξ := by
        obtain ⟨γ, hγ, huγ, -⟩ := hcl u hu
        obtain ⟨γ', hγ', hvγ, -⟩ := hcl v hv
        rcases (hδo.mem hγ).mem_trichotomous (hδo.mem hγ') with h | rfl | h
        · exact ⟨γ', hγ', (hδo.mem hγ').isTransitive _ h huγ, hvγ⟩
        · exact ⟨_, hγ, huγ, hvγ⟩
        · exact ⟨γ, hγ, huγ, (hδo.mem hγ).isTransitive _ h hvγ⟩
      obtain ⟨γ, hγ, -, -, h⟩ := hcl ξ hξ
      obtain ⟨γ', hγ', hq⟩ := h u hu' v hv'
      obtain ⟨η, hη, hηi⟩ := hq _ (apply_mem_codomain htf he) (pair_apply htf he) i hi
      have hηδ := hδo.isTransitive _ (hδo.isTransitive _ hγ hγ') hη
      exact (hAm i).mpr ⟨η, hηδ, (pair_iff haf (htr hδ hηδ)).mp hηi⟩
    · intro e he
      rw [ZFSet.mem_inter, hFZ e he]
      constructor
      · rintro ⟨⟨p, hp, hg⟩, hd⟩
        exact ⟨p, hg, hF'.mpr ⟨hd, hp⟩⟩
      · rintro ⟨p, hg, h⟩
        exact ⟨⟨p, (hF'.mp h).2, hg⟩, (hF'.mp h).1⟩
  · intro i hi
    obtain ⟨ξ, hξ, h⟩ := (hAm i).mp hi
    exact ⟨ξ, hξ, (pair_iff haf (htr hδ hξ)).mpr h⟩

/-- The relation of support belongs to the extension. -/
private theorem exists_relation (H : Supports M V P κ s g) : ∃ N ∈ V, ∀ S E,
    ZFSet.pair S E ∈ N ↔ S ∈ cntSubsetsIn M κ ∧ E ∈ V ∧
      E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧ SupportedBy M P κ s g S E := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hOM : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M := prod_mem ho ho
  have hO := H.sub hOM
  have hP := H.sub H.P_mem
  have hs := H.sub H.s_mem
  have hg := H.g_mem
  have hc := H.sub (cntSubsetsIn_mem H.κ_mem)
  have hF := H.sub (powersetIn_mem (prod_mem hOM H.P_mem))
  have hpow : powersetIn V (ZFSet.prod (aleph1In M) (aleph1In M)) ∈ V := powersetIn_mem hO
  refine ⟨ZFSet.sep (fun z ↦ ∃ S ∈ cntSubsetsIn M κ,
    ∃ E ∈ powersetIn V (ZFSet.prod (aleph1In M) (aleph1In M)), z = ZFSet.pair S E ∧
      SupportedBy M P κ s g S E) (ZFSet.prod (cntSubsetsIn M κ)
        (powersetIn V (ZFSet.prod (aleph1In M) (aleph1In M)))), sep_mem_of_definable ?_
          (prod_mem hc hpow), fun S E ↦ ?_⟩
  · unfold SupportedBy
    zfdef
  · constructor
    · intro h
      obtain ⟨-, S', hS, E', hE, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h₁, h₂⟩ := (mem_powersetIn hO).mp hE
      exact ⟨hS, h₁, h₂, h⟩
    · rintro ⟨hS, h₁, h₂, h⟩
      have hE := (mem_powersetIn hO).mpr ⟨h₁, h₂⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hE⟩, S, hS, E, hE, rfl, h⟩

/-- A set supported by `S` belongs to every model containing the part of the filter with
support contained in a larger set. -/
private theorem mem_of_supportedBy (H : Supports M V P κ s g) {N : Set ZFSet.{u}}
    [TransitiveModel N] (hN : M ⊆ N) {S W G E : ZFSet.{u}} (hSW : S ⊆ W) (hG : G ∈ N)
    (hGW : ∀ p, p ∈ G ↔ p ∈ g ∧ p ∈ P ∧ apply s p ⊆ W)
    (hE : E ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) (h : SupportedBy M P κ s g S E) : E ∈ N := by
  obtain ⟨F, hF, hFs, hFE⟩ := h
  have hO : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M := prod_mem aleph1In_mem aleph1In_mem
  obtain ⟨hFM, hFO⟩ := (mem_powersetIn (prod_mem hO H.P_mem)).mp hF
  have hFN := hN hFM
  have he : E = ZFSet.sep (fun e ↦ ∃ p ∈ G, ZFSet.pair e p ∈ F)
      (ZFSet.prod (aleph1In M) (aleph1In M)) := by
    ext e
    rw [ZFSet.mem_sep]
    constructor
    · intro h
      obtain ⟨p, hp, hpF⟩ := (hFE e (hE h)).mp h
      have hpP := (ZFSet.pair_mem_prod.mp (hFO hpF)).2
      exact ⟨hE h, p, (hGW p).mpr ⟨hp, hpP, (hFs e (hE h) p hpP hpF _
        (apply_mem_codomain H.s_func hpP) (pair_apply H.s_func hpP)).trans hSW⟩, hpF⟩
    · rintro ⟨h, p, hp, hpF⟩
      exact (hFE e h).mpr ⟨p, ((hGW p).mp hp).1, hpF⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hN hO)

/-- **Supports in an extension.** If the rows of `r` split the infinite sets of the submodels given
by supports not containing their index, and there are enough rows, then the extension satisfies the
assumption on supports. -/
theorem supportedSplittingIn (H : Supports M V P κ s g) {r : ZFSet.{u}} (hr : r ∈ V)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ, ∃ N : Set ZFSet.{u}, ∃ _ : TransitiveModel N, M ⊆ N ∧
      (∃ G ∈ N, ∀ p, p ∈ G ↔ p ∈ g ∧ p ∈ P ∧ apply s p ⊆ W) ∧
      ∀ D ∈ N, D ⊆ ZFSet.omega → (∀ m ∈ ZFSet.omega, ∃ n ∈ D, m ∈ n) → ∀ i ∈ κ, i ∉ W →
        ∀ m ∈ ZFSet.omega, (∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∈ r) ∧
          ∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∉ r) :
    SupportedSplittingIn V := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨N, hN, hNm⟩ := H.exists_relation
  have hκ : ∃ i, i ∈ κ := by
    obtain ⟨f, -, hf, -⟩ := hc
    exact ⟨_, apply_mem_codomain hf ((mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩)⟩
  have hint {Z δ : ZFSet.{u}} (hZ : Z ∈ V) (hδ : δ ∈ aleph1In M) : Z ∩ ZFSet.prod δ δ ∈ V :=
    have := H.sub (trans ho hδ)
    inter_mem hZ (prod_mem this this)
  refine ⟨κ, H.sub H.κ_mem, r, hr, N, hN, hc, ?_, ?_, ?_⟩
  · intro E hE hEr hEc
    rw [H.aleph, isRel_iff_subset] at hEr
    obtain ⟨β, hβ, hβE⟩ := exists_bound (V := V)
      (R := fun z η ↦ ∃ x ∈ η, ∃ y ∈ η, z = ZFSet.pair x y) (by zfdef) hE hEc (by
        intro z hz
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hEr hz)
        rw [← H.aleph] at hx hy
        obtain ⟨γ, hγ, h₁, h₂⟩ := exists_upper hx hy
        exact ⟨γ, hγ, x, h₁, y, h₂, rfl⟩)
    rw [H.aleph] at hβ
    obtain ⟨a, -, -, h⟩ := H.exists_stage hκ hE hEr
    obtain ⟨δ, hδ, hβδ, -, A, hA, hAE, -⟩ := h _ (H.sub (idFunc_mem ho))
      (isBijection_idFunc _).2.1 β hβ
    have hδo := (isOrdinal_aleph1In.mem hδ).isTransitive
    have he : E ∩ ZFSet.prod δ δ = E := by
      ext z
      refine ZFSet.mem_inter.trans (and_iff_left_of_imp fun hz ↦ ?_)
      obtain ⟨η, hη, x, hx, y, hy, rfl⟩ := hβE z hz
      have hηδ := hδo _ hβδ hη
      exact ZFSet.pair_mem_prod.mpr ⟨hδo _ hηδ hx, hδo _ hηδ hy⟩
    rw [he] at hAE
    obtain ⟨hAM, hAκ, f, hf, hfi⟩ := (mem_cntSubsetsIn H.κ_mem).mp hA
    exact ⟨A, H.sub hAM, hAκ, ⟨f, H.sub hf, hfi⟩, (hNm _ _).mpr ⟨hA, hE, hEr, hAE⟩⟩
  · intro A _ B _ C _ X _ L _ Y _ hA hB hC i hi hiA hiB hiC j hj γ hγ δ hδ hinf
    obtain ⟨hA, -, hX, hAX⟩ := (hNm _ _).mp hA
    obtain ⟨hB, -, hL, hBL⟩ := (hNm _ _).mp hB
    obtain ⟨hC, -, hY, hCY⟩ := (hNm _ _).mp hC
    have hκM := H.κ_mem
    have hW : A ∪ B ∪ C ∈ cntSubsetsIn M κ := by
      rw [mem_cntSubsetsIn hκM] at hA hB hC ⊢
      refine ⟨union_mem (union_mem hA.1 hB.1) hC.1, fun x hx ↦ ?_, isCountableIn_union
        (union_mem hA.1 hB.1) hC.1 (isCountableIn_union hA.1 hB.1 hA.2.2 hB.2.2) hC.2.2⟩
      rcases ZFSet.mem_union.mp hx with hx | hx
      · exact (ZFSet.mem_union.mp hx).elim (hA.2.1 ·) (hB.2.1 ·)
      · exact hC.2.1 hx
    obtain ⟨N', _, hMN, ⟨G, hG, hGm⟩, h⟩ := hsplit _ hW
    have hXN := H.mem_of_supportedBy hMN (fun x hx ↦ ZFSet.mem_union.mpr (.inl
      (ZFSet.mem_union.mpr (.inl hx)))) hG hGm hX hAX
    have hLN := H.mem_of_supportedBy hMN (fun x hx ↦ ZFSet.mem_union.mpr (.inl
      (ZFSet.mem_union.mpr (.inr hx)))) hG hGm hL hBL
    have hYN := H.mem_of_supportedBy hMN (fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)) hG hGm hY hCY
    rw [H.aleph] at hj hγ hδ
    have hjN := hMN (trans ho hj)
    have hγN := hMN (trans ho hγ)
    have hδN := hMN (trans ho hδ)
    let D := ZFSet.sep (DiffAt X L Y j γ δ) ZFSet.omega
    have hD : D ∈ N' := sep_mem_of_definable (by unfold DiffAt; zfdef) omega_mem
    have hiW : i ∉ A ∪ B ∪ C := fun h ↦ (ZFSet.mem_union.mp h).elim
      (fun h ↦ (ZFSet.mem_union.mp h).elim hiA hiB) hiC
    intro m hm
    obtain ⟨⟨n, hn, hmn, h₁⟩, n', hn', hmn', h₂⟩ := h D hD ZFSet.sep_subset (fun m hm ↦ by
      obtain ⟨n, hn, hmn, h⟩ := hinf m hm
      exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, h⟩, hmn⟩) i hi hiW m hm
    obtain ⟨hn, hd⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨hn', hd'⟩ := ZFSet.mem_sep.mp hn'
    exact ⟨⟨n, hn, hmn, hd, h₁⟩, n', hn', hmn', hd', h₂⟩
  · intro Z hZ hZr
    rw [H.aleph] at hZr ⊢
    obtain ⟨a, ha, haf, h⟩ := H.exists_stage hκ hZ (isRel_iff_subset.mp hZr)
    refine ⟨a, H.sub ha, haf, fun f hf hff ↦ ?_⟩
    obtain ⟨δ, hδ, h0, hcl, A, hA, hAE, hAa⟩ := h f hf hff _
      (omega_subset_aleph1In (zfNat_mem_omega 0))
    have hsub : Z ∩ ZFSet.prod δ δ ⊆ ZFSet.prod (aleph1In M) (aleph1In M) := fun z hz ↦
      isRel_iff_subset.mp hZr (ZFSet.mem_inter.mp hz).1
    refine ⟨δ, hδ, ⟨_, h0⟩, hcl, A, H.sub ((mem_cntSubsetsIn H.κ_mem).mp hA).1, _, hint hZ hδ,
      (hNm _ _).mpr ⟨hA, hint hZ hδ, hsub, hAE⟩, isRel_iff_subset.mpr hsub, hAa,
      fun u hu v hv ↦ ?_⟩
    rw [ZFSet.mem_inter]
    exact and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)

end Supports

end TopologyByExample.Forcing.SplittingCompacta
