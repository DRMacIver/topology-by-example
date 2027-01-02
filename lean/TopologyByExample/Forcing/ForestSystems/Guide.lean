/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Join
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Submodels closed under operations on systems

A countable elementary submodel which contains the tree and finitely many further parameters
contains, together with systems of nodes, also results of joining and grafting, and the families of
the conditions of a given kind.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R O A L H U P W p p' q r r' E a F b o ρ x : ZFSet.{u}} {i n : ℕ}

/-- The system `r` has a common strengthening with an element of `H`. -/
def Compat (V : Set ZFSet.{u}) [TransitiveModel V] (T R r H : ZFSet.{u}) : Prop :=
  ∃ g ∈ H, ∃ r' ∈ conds V T R, Below r' r ∧ Below r' g

theorem Compat.mono (h : Compat V T R r' H) (hr : Below r' r) : Compat V T R r H := by
  obtain ⟨g, hg, s, hs, h₁, h₂⟩ := h
  exact ⟨g, hg, s, hs, h₁.trans hr, h₂⟩

/-- The system `q` is stronger than `p`, has the root `(E, a)`, all of its norms are at least `n`,
and `U` is predense below it. -/
structure IsJoin (V : Set ZFSet.{u}) [TransitiveModel V] (T R p E a : ZFSet.{u}) (n : ℕ)
    (U q : ZFSet.{u}) : Prop where
  mem : q ∈ conds V T R
  below : Below q p
  root : Nd q 0 E a
  norm : NormFrom T R q n 0
  predense : ∀ r ∈ conds V T R, Below r q → Compat V T R r U

/-- The system `r`, which is related to `o` by `A`, is stronger than `p`, all of its norms are at
least `n`, and its root is above the node `(F, b)` of `p`. The new part `ρ` of its root is disjoint
from the elements of `U` and incomparable with `P`. -/
structure IsCandidate (V : Set ZFSet.{u}) [TransitiveModel V] (T R p F b : ZFSet.{u}) (n : ℕ)
    (A U P o ρ r : ZFSet.{u}) : Prop where
  mem : r ∈ conds V T R
  rel : ZFSet.pair r o ∈ A
  below : Below r p
  norm : NormFrom T R r n 0
  root : ∃ E ∈ V, Nd r 0 E (b ∪ ρ) ∧ Above F b E (b ∪ ρ) ∧ ∀ x ∈ E, InDom p x → x ∈ F
  new : ∀ x ∈ ρ, ¬ InDom p x
  apart : ∀ g ∈ U, ∀ x ∈ ρ, ¬ InDom g x
  free : ∀ x ∈ ρ, ∀ y ∈ P, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R

/-- One step `p'` after `p` of a fusion sequence. On the nodes in `L` of the level `i + 1` the set
`H` becomes predense, and on the other nodes the norm is kept. -/
structure IsStep (V : Set ZFSet.{u}) [TransitiveModel V] (T R p : ZFSet.{u}) (i : ℕ)
    (x L H p' : ZFSet.{u}) : Prop where
  mem : p' ∈ conds V T R
  below : Below p' p
  agree : ∀ j : ℕ, j ≤ i + 1 → ∀ E ∈ V, ∀ a ∈ V, Nd p' j E a ↔ Nd p j E a
  full : ∀ E ∈ V, ∀ a ∈ V, Nd p' (i + 2) E a → x ∈ E
  norm : NormFrom T R p' (3 ^ (i + 2)) (i + 2)
  good : ∀ E ∈ V, ∀ a ∈ V, Nd p (i + 1) E a → ZFSet.pair E a ∈ L →
    Norm T R p' (3 ^ i) (i + 1) E a ∧ ∀ r ∈ conds V T R, Below r p' → ∀ k : ℕ, ∀ E₁ ∈ V, ∀ a₁ ∈ V,
      Nd r k E₁ a₁ → Above E a E₁ a₁ → Compat V T R r H
  bad : ∀ E ∈ V, ∀ a ∈ V, Nd p (i + 1) E a → ZFSet.pair E a ∉ L →
    Norm T R p' (3 ^ (i + 1)) (i + 1) E a

section Definability

variable {t s e t₁ t₂ t₃ t₄ t₅ t₆ t₇ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {f g : (ℕ → ZFSet.{u}) → ℕ}

theorem def_below (ht : DefTerm V t) (hs : DefTerm V s) :
    DefinablePred V (fun ρ ↦ Below (t ρ) (s ρ)) := definable_below.app ht hs

theorem def_normFrom (hT : T ∈ V) (hR : R ∈ V) (ht : DefTerm V t) (hf : FilterMiller.Term V f)
    (hg : FilterMiller.Term V g) : DefinablePred V (fun ρ ↦ NormFrom T R (t ρ) (f ρ) (g ρ)) := by
  have h : DefinablePred V (fun ρ ↦ ∀ j : ℕ, g ρ ≤ j → ∀ E ∈ V, ∀ a ∈ V, Nd (t ρ) j E a →
      Norm T R (t ρ) (f ρ) j E a) := by
    nddef [def_norm hT hR, ht.shift.shift.shift, hf.shift.shift.shift, hg.shift]
  exact h.of_iff fun ρ hρ ↦ ⟨fun h j hj E a hn ↦ h j hj E (hn.mem_model (ht.mem ρ hρ)).1 a
    (hn.mem_model (ht.mem ρ hρ)).2 hn, fun h j hj E _ a _ ↦ h j hj E a⟩

theorem def_compat (hT : T ∈ V) (hR : R ∈ V) (ht : DefTerm V t) (hs : DefTerm V s) :
    DefinablePred V (fun ρ ↦ Compat V T R (t ρ) (s ρ)) := by
  have hC := conds_mem hT hR
  unfold Compat
  nddef [def_below, ht.shift.shift, hs]

theorem def_isJoin (hT : T ∈ V) (hR : R ∈ V) (ht : DefTerm V t) (he : DefTerm V e)
    (hs : DefTerm V s) (hf : FilterMiller.Term V f) (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂) :
    DefinablePred V (fun ρ ↦ IsJoin V T R (t ρ) (e ρ) (s ρ) (f ρ) (t₁ ρ) (t₂ ρ)) := by
  have hC := conds_mem hT hR
  have h : DefinablePred V (fun ρ ↦ t₂ ρ ∈ conds V T R ∧ Below (t₂ ρ) (t ρ) ∧
      Nd (t₂ ρ) 0 (e ρ) (s ρ) ∧ NormFrom T R (t₂ ρ) (f ρ) 0 ∧
        ∀ r ∈ conds V T R, Below r (t₂ ρ) → Compat V T R r (t₁ ρ)) := by
    nddef [def_below, def_normFrom hT hR, def_compat hT hR, ht, he, hs, hf, h₁.shift, h₂, h₂.shift]
  exact h.of_iff fun ρ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩,
    fun h ↦ ⟨h.mem, h.below, h.root, h.norm, h.predense⟩⟩

theorem def_isCandidate (hT : T ∈ V) (hR : R ∈ V) (hf : FilterMiller.Term V f) (h₁ : DefTerm V t₁)
    (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) (h₅ : DefTerm V t₅)
    (h₆ : DefTerm V t₆) (h₇ : DefTerm V t₇) (hs : DefTerm V s) (ht : DefTerm V t) :
    DefinablePred V (fun ρ ↦ IsCandidate V T R (t₁ ρ) (t₂ ρ) (t₃ ρ) (f ρ) (t₄ ρ) (t₅ ρ) (t₆ ρ)
      (t₇ ρ) (s ρ) (t ρ)) := by
  have hC := conds_mem hT hR
  have h : DefinablePred V (fun ρ ↦ t ρ ∈ conds V T R ∧ ZFSet.pair (t ρ) (t₇ ρ) ∈ t₄ ρ ∧
      Below (t ρ) (t₁ ρ) ∧ NormFrom T R (t ρ) (f ρ) 0 ∧ (∃ E ∈ V, Nd (t ρ) 0 E (t₃ ρ ∪ s ρ) ∧
        Above (t₂ ρ) (t₃ ρ) E (t₃ ρ ∪ s ρ) ∧ ∀ x ∈ E, InDom (t₁ ρ) x → x ∈ t₂ ρ) ∧
          (∀ x ∈ s ρ, ¬ InDom (t₁ ρ) x) ∧ (∀ g ∈ t₅ ρ, ∀ x ∈ s ρ, ¬ InDom g x) ∧
            ∀ x ∈ s ρ, ∀ y ∈ t₆ ρ, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R) := by
    nddef [def_below, def_normFrom hT hR, hf, h₁, h₁.shift, h₁.shift.shift, h₂, h₂.shift,
      h₂.shift.shift, h₃, h₃.shift, h₄, h₅, h₆.shift, h₇, hs, hs.shift, ht, ht.shift]
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ ↦
    ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩, fun h ↦
      ⟨h.mem, h.rel, h.below, h.norm, h.root, h.new, h.apart, h.free⟩⟩

theorem def_isStep (hT : T ∈ V) (hR : R ∈ V) (hf : FilterMiller.Term V f) (h₁ : DefTerm V t₁)
    (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) (h₅ : DefTerm V t₅) :
    DefinablePred V (fun ρ ↦ IsStep V T R (t₁ ρ) (f ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) (t₅ ρ)) := by
  have hC := conds_mem hT hR
  have hp {g : (ℕ → ZFSet.{u}) → ℕ} (hg : FilterMiller.Term V g) :
    FilterMiller.Term V (fun ρ ↦ 3 ^ g ρ) := .pow (.const 3) hg
  have h : DefinablePred V (fun ρ ↦ t₅ ρ ∈ conds V T R ∧ Below (t₅ ρ) (t₁ ρ) ∧
      (∀ j : ℕ, j ≤ f ρ + 1 → ∀ E ∈ V, ∀ a ∈ V, Nd (t₅ ρ) j E a ↔ Nd (t₁ ρ) j E a) ∧
      (∀ E ∈ V, ∀ a ∈ V, Nd (t₅ ρ) (f ρ + 2) E a → t₂ ρ ∈ E) ∧
      NormFrom T R (t₅ ρ) (3 ^ (f ρ + 2)) (f ρ + 2) ∧
      (∀ E ∈ V, ∀ a ∈ V, Nd (t₁ ρ) (f ρ + 1) E a → ZFSet.pair E a ∈ t₃ ρ →
        Norm T R (t₅ ρ) (3 ^ f ρ) (f ρ + 1) E a ∧ ∀ r ∈ conds V T R, Below r (t₅ ρ) →
          ∀ k : ℕ, ∀ E₁ ∈ V, ∀ a₁ ∈ V, Nd r k E₁ a₁ → Above E a E₁ a₁ → Compat V T R r (t₄ ρ)) ∧
      ∀ E ∈ V, ∀ a ∈ V, Nd (t₁ ρ) (f ρ + 1) E a → ZFSet.pair E a ∉ t₃ ρ →
        Norm T R (t₅ ρ) (3 ^ (f ρ + 1)) (f ρ + 1) E a) := by
    nddef [def_below, def_normFrom hT hR, def_norm hT hR, def_compat hT hR, hp, hf, hf.shift,
      hf.shift.shift, h₁, h₁.shift.shift, h₁.shift.shift.shift, h₂.shift.shift, h₃.shift.shift,
      h₄.shift.shift.shift.shift.shift.shift, h₅, h₅.shift.shift, h₅.shift.shift.shift]
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩,
    fun h ↦ ⟨h.mem, h.below, h.agree, h.full, h.norm, h.good, h.bad⟩⟩

end Definability

/-- For each definable relation some element of the model has the property that each submodel which
contains it has witnesses for its parameters. -/
theorem exists_pick_code {X : ZFSet.{u}} (hX : X ∈ V) {domains : List ZFSet.{u}}
    (hds : ∀ B ∈ domains, B ∈ V) {Φ : (ℕ → ZFSet.{u}) → Prop} (hΦ : DefinablePred V Φ) :
    ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ xs : List ZFSet.{u},
      List.Forall₂ (fun x B ↦ x ∈ K ∧ x ∈ B) xs domains → (∃ z ∈ X, Φ (envCons z (envOfList xs))) →
        ∃ z ∈ K, z ∈ X ∧ Φ (envCons z (envOfList xs)) := by
  obtain ⟨B, hB, h⟩ := code_sections hX hds hΦ
  refine ⟨B, hB, fun θ K hK hBK xs hxs ⟨z, hz, hz'⟩ ↦ ?_⟩
  obtain ⟨z, hzK, hz⟩ := hK.pick (h θ K hK hBK xs hxs) ⟨z, ZFSet.mem_sep.mpr ⟨hz, hz'⟩⟩
  exact ⟨z, hzK, ZFSet.mem_sep.mp hz⟩

/-- The submodel `K` is closed under the operations on systems of nodes. -/
structure IsGuide (V : Set ZFSet.{u}) [TransitiveModel V] (T R O θ K : ZFSet.{u}) : Prop where
  model : Model V θ K
  tree_mem : T ∈ K
  conds_mem : conds V T R ∈ K
  join : ∀ p ∈ K, p ∈ conds V T R → ∀ i E a, Nd p i E a → ∀ n, ∀ U ∈ K, U ∈ fin V (conds V T R) →
    (∃ q, IsJoin V T R p E a n U q) → ∃ q ∈ K, IsJoin V T R p E a n U q
  family : ∀ p ∈ K, p ∈ conds V T R → ∀ i F b, Nd p i F b → ∀ n,
    ∀ A ∈ K, A ⊆ ZFSet.prod (conds V T R) O → ∀ U ∈ K, U ∈ fin V (conds V T R) →
      ∀ P ∈ K, P ∈ fin V T → ∃ X ∈ K, X ⊆ ZFSet.prod O (fin V T) ∧ (∀ o ρ, o ∈ O → ρ ∈ fin V T →
        (ZFSet.pair o ρ ∈ X ↔ ∃ r, IsCandidate V T R p F b n A U P o ρ r)) ∧
          ∀ o ρ, ZFSet.pair o ρ ∈ X → ZFSet.pair o ρ ∈ K →
            ∃ r ∈ K, IsCandidate V T R p F b n A U P o ρ r
  step : ∀ p ∈ K, p ∈ conds V T R → ∀ i, ∀ x ∈ K, x ∈ T → ∀ L ∈ K,
    L ∈ fin V (ZFSet.prod (fin V T) (fin V T)) → ∀ H ∈ K, H ∈ fin V (conds V T R) →
      (∃ p', IsStep V T R p i x L H p') → ∃ p' ∈ K, IsStep V T R p i x L H p'

/-- Systems of nodes are countable. -/
theorem isCountableIn_sys (hT : T ∈ V) (hpV : p ∈ V) (hp : IsSys T R p) : IsCountableIn V p := by
  have hA := amb_mem hT
  have hD : Definable2 V (fun n z ↦ ∃ y ∈ V, z = ZFSet.pair n y ∧ z ∈ p) := by
    unfold Definable2
    nddef
  have h := isCountableIn_biUnion (M := V) omega_mem hA isCountableIn_omega hD fun n hn ↦ ?_
  · refine hasInjectionIn_trans hpV (sep_mem_of_definable (by unfold Definable1; nddef [hD]) hA)
      omega_mem (hasInjectionIn_of_subset hpV fun z hz ↦ ?_) h
    obtain ⟨j, E, a, rfl⟩ := hp.shape z hz
    exact ZFSet.mem_sep.mpr ⟨hp.subset_amb hT hz, zfNat j, zfNat_mem_omega j, _,
      (mem_of_pair (TransitiveModel.trans hpV hz)).2, rfl, hz⟩
  · refine isCountableIn_of_finite (sep_mem₂ hD hA (TransitiveModel.trans omega_mem hn)) ?_
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    refine ((hp.level k).image (ZFSet.pair (zfNat k))).subset fun z hz ↦ ?_
    obtain ⟨-, y, -, rfl, hz⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨j, E, a, he⟩ := hp.shape _ hz
    obtain ⟨hj, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨_, ⟨E, a, rfl, hz⟩, rfl⟩

/-- The nodes of the systems in a submodel belong to the submodel. -/
theorem Nd.mem_submodel {θ K : ZFSet.{u}} (hK : Model V θ K) (hT : T ∈ V) (hpK : p ∈ K)
    (hp : IsSys T R p) (h : Nd p i E a) : E ∈ K ∧ a ∈ K :=
  hK.unpair (hK.unpair (hK.countable_subset hpK (isCountableIn_sys hT (hK.trans hpK) hp) h)).2

theorem zfNat_mem_submodel {θ K x : ZFSet.{u}} (hK : Model V θ K) (hx : x ∈ K) (n : ℕ) :
    zfNat n ∈ K :=
  hK.countable_subset (hK.omega_mem hx) isCountableIn_omega (zfNat_mem_omega n)

/-- **Submodels closed under operations.** Some element of the model has the property that each
submodel which contains it is closed under the operations on systems of nodes. -/
theorem exists_guide (hT : T ∈ V) (hR : R ∈ V) (hO : O ∈ V) :
    ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → IsGuide V T R O θ K := by
  have hC := conds_mem hT hR
  have hF := fin_mem hT
  have hFC := fin_mem hC
  have hFF := fin_mem (prod_mem hF hF)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hOF := prod_mem hO hF
  have hPA := powersetIn_mem (prod_mem hC hO)
  obtain ⟨B₁, hB₁, h₁⟩ := exists_pick_code hC (domains := [conds V T R, fin V T, fin V T,
    ZFSet.omega, fin V (conds V T R)]) (by simp [hC, hF, hω, hFC])
    (Φ := fun ν ↦ IsJoin V T R (ν 1) (ν 2) (ν 3) (de ℕ (ν 4)) (ν 5) (ν 0))
    (def_isJoin hT hR (.var 1) (.var 2) (.var 3) (.ofDef (.var 4)) (.var 5) (.var 0))
  obtain ⟨B₂, hB₂, h₂⟩ := code_sections (V := V) hOF (domains := [conds V T R, fin V T, fin V T,
    ZFSet.omega, powersetIn V (ZFSet.prod (conds V T R) O), fin V (conds V T R), fin V T])
    (by simp [hC, hF, hω, hFC, hPA])
    (R := fun ν ↦ ∃ o ∈ O, ∃ ρ ∈ fin V T, ν 0 = ZFSet.pair o ρ ∧ ∃ r ∈ conds V T R,
      IsCandidate V T R (ν 1) (ν 2) (ν 3) (de ℕ (ν 4)) (ν 5) (ν 6) (ν 7) o ρ r)
    (.bex' (.const hO) (.bex' (.const hF) (.and (.eq' (.var 2) (.pair (.var 1) (.var 0)))
      (.bex' (.const hC) (def_isCandidate hT hR (.ofDef (.var 7)) (.var 4) (.var 5) (.var 6)
        (.var 8) (.var 9) (.var 10) (.var 2) (.var 1) (.var 0))))))
  obtain ⟨B₃, hB₃, h₃⟩ := exists_pick_code hC (domains := [conds V T R, fin V T, fin V T,
    ZFSet.omega, powersetIn V (ZFSet.prod (conds V T R) O), fin V (conds V T R), fin V T, O,
    fin V T]) (by simp [hC, hF, hω, hFC, hPA, hO])
    (Φ := fun ν ↦ IsCandidate V T R (ν 1) (ν 2) (ν 3) (de ℕ (ν 4)) (ν 5) (ν 6) (ν 7) (ν 8) (ν 9)
      (ν 0)) (def_isCandidate hT hR (.ofDef (.var 4)) (.var 1) (.var 2) (.var 3) (.var 5)
        (.var 6) (.var 7) (.var 8) (.var 9) (.var 0))
  obtain ⟨B₄, hB₄, h₄⟩ := exists_pick_code hC (domains := [conds V T R, ZFSet.omega, T,
    fin V (ZFSet.prod (fin V T) (fin V T)), fin V (conds V T R)]) (by simp [hC, hω, hFF, hFC, hT])
    (Φ := fun ν ↦ IsStep V T R (ν 1) (de ℕ (ν 2)) (ν 3) (ν 4) (ν 5) (ν 0))
    (def_isStep hT hR (.ofDef (.var 2)) (.var 1) (.var 3) (.var 4) (.var 5) (.var 0))
  refine ⟨ZFSet.pair (ZFSet.pair T (conds V T R))
    (ZFSet.pair (ZFSet.pair B₁ B₂) (ZFSet.pair B₃ B₄)),
    pair_mem (pair_mem hT hC) (pair_mem (pair_mem hB₁ hB₂) (pair_mem hB₃ hB₄)), fun θ K hK hB ↦ ?_⟩
  obtain ⟨hTC, hB⟩ := hK.unpair hB
  obtain ⟨hTK, hCK⟩ := hK.unpair hTC
  obtain ⟨hB₁₂, hB₃₄⟩ := hK.unpair hB
  obtain ⟨hB₁K, hB₂K⟩ := hK.unpair hB₁₂
  obtain ⟨hB₃K, hB₄K⟩ := hK.unpair hB₃₄
  have hnd {p i E a} (hp : p ∈ K) (hpC : p ∈ conds V T R) (hn : Nd p i E a) :
      (E ∈ K ∧ E ∈ fin V T) ∧ a ∈ K ∧ a ∈ fin V T := by
    have hs := ((mem_conds hT).mp hpC).2
    obtain ⟨h1, h2⟩ := hn.mem_submodel hK hT hp hs
    obtain ⟨h3, h4⟩ := (pair_mem_amb hT).mp (hs.subset_amb hT hn)
    exact ⟨⟨h1, (mem_fin hT).mpr h3⟩, h2, (mem_fin hT).mpr h4⟩
  have hn n := And.intro (zfNat_mem_submodel hK hTK n) (zfNat_mem_omega.{u} n)
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  refine ⟨hK, hTK, hCK, fun p hp hpC i E a hpn n U hU hU' ⟨q, hq⟩ ↦ ?_,
    fun p hp hpC i F b hpn n A hA hA' U hU hU' P hP hP' ↦ ?_,
      fun p hp hpC i x hx hx' L hL hL' H hH hH' ⟨q, hq⟩ ↦ ?_⟩
  · obtain ⟨hE, ha⟩ := hnd hp hpC hpn
    obtain ⟨q, hqK, -, h⟩ := h₁ θ K hK hB₁K [p, E, a, zfNat n, U]
      (.cons ⟨hp, hpC⟩ (.cons hE (.cons ha (.cons (hn n) (.cons ⟨hU, hU'⟩ .nil)))))
      ⟨q, hq.mem, (hde n).symm ▸ hq⟩
    exact ⟨q, hqK, hde n ▸ h⟩
  · obtain ⟨hE, ha⟩ := hnd hp hpC hpn
    have hA₁ := (mem_powersetIn (prod_mem hC hO)).mpr ⟨hK.trans hA, hA'⟩
    refine ⟨_, h₂ θ K hK hB₂K [p, F, b, zfNat n, A, U, P] (.cons ⟨hp, hpC⟩ (.cons hE (.cons ha
      (.cons (hn n) (.cons ⟨hA, hA₁⟩ (.cons ⟨hU, hU'⟩ (.cons ⟨hP, hP'⟩ .nil))))))),
        ZFSet.sep_subset, fun o ρ ho hρ ↦ ?_, fun o ρ h hoK ↦ ?_⟩
    · refine ZFSet.mem_sep.trans ⟨?_, fun ⟨r, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ho, hρ⟩, o, ho, ρ, hρ,
        rfl, r, h.mem, (hde n).symm ▸ h⟩⟩
      rintro ⟨-, o', -, ρ', -, he, r, -, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨r, hde n ▸ h⟩
    · obtain ⟨-, o', ho', ρ', hρ', he, r, hr, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hoK, hρK⟩ := hK.unpair hoK
      obtain ⟨r, hrK, -, h⟩ := h₃ θ K hK hB₃K [p, F, b, zfNat n, A, U, P, o, ρ]
        (.cons ⟨hp, hpC⟩ (.cons hE (.cons ha (.cons (hn n) (.cons ⟨hA, hA₁⟩ (.cons ⟨hU, hU'⟩
          (.cons ⟨hP, hP'⟩ (.cons ⟨hoK, ho'⟩ (.cons ⟨hρK, hρ'⟩ .nil))))))))) ⟨r, hr, h⟩
      exact ⟨r, hrK, hde n ▸ h⟩
  · obtain ⟨q, hqK, -, h⟩ := h₄ θ K hK hB₄K [p, zfNat i, x, L, H]
      (.cons ⟨hp, hpC⟩ (.cons (hn i) (.cons ⟨hx, hx'⟩ (.cons ⟨hL, hL'⟩ (.cons ⟨hH, hH'⟩ .nil)))))
      ⟨q, hq.mem, (hde i).symm ▸ hq⟩
    exact ⟨q, hqK, hde i ▸ h⟩

end TopologyByExample.Forcing.CompactLSpaces
