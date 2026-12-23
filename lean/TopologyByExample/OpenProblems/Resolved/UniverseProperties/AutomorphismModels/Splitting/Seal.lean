/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Filtration
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Generic

/-!
# Sealing along a tower of length `ω₁`

Let the model `W` be filtered by models `N ε`, `ε < ω₁`. A run is a sequence of pairs `(B ξ, X ξ)`
of sets of natural numbers, `ξ < ω₁`, such that the restrictions of the `X ξ` to the `B ξ` form a
tower, the tower of the pairs before `δ` belongs to a model `N (ε δ)`, and `X δ` is generic over
this model for the poset of this tower.

* `TowerRun`: the definition.
* `TowerRun.sealed`: a dense set of conditions of the tower before `δ` which belongs to `N (ε δ)`
  is predense for all longer towers, including the whole one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The tower of the pairs with indices in `η`, together with the empty pair. -/
@[expose] def upTo (B X : ZFSet.{u} → Set ℕ) (η : ZFSet.{u}) : Set Cond :=
  insert (∅, ∅) {p | ∃ ξ ∈ η, res (X ξ) (B ξ) = p}

/-- A tower of length `ω₁` built along a filtration by generic sets. -/
structure TowerRun (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u})
    (ε : ZFSet.{u} → ZFSet.{u}) (t : ZFSet.{u} → ℕ → Cond) (B X : ZFSet.{u} → Set ℕ) :
    Prop where
  /-- The numbers of the models are countable ordinals. -/
  idx : ∀ δ ∈ aleph1In W, ε δ ∈ aleph1In W
  /-- The numbers of the models are increasing. -/
  lt : ∀ δ ∈ aleph1In W, ∀ γ ∈ δ, ε γ ∈ ε δ
  /-- The countable parts of the tower belong to the models. -/
  towerIn : ∀ δ ∈ aleph1In W, TowerIn (N (ε δ)) (t δ)
  /-- The sequence `t δ` enumerates the part of the tower before `δ`. -/
  range_eq : ∀ δ ∈ aleph1In W, range (t δ) = upTo B X δ
  /-- The sets code the parts of the tower. -/
  codes : ∀ δ ∈ aleph1In W, Codes (X δ) (upTo B X δ)
  /-- The domains increase modulo finite sets. -/
  sub : ∀ δ ∈ aleph1In W, ∀ γ ∈ δ, ∀ᶠ n in atTop, n ∈ B γ → n ∈ B δ
  /-- The sets are generic. -/
  generic : ∀ δ ∈ aleph1In W, GenericFor (N (ε δ)) (t δ) (X δ)

section Basic

variable {B X : ZFSet.{u} → Set ℕ} {η ζ : ZFSet.{u}}

theorem upTo_mono (h : η ⊆ ζ) : upTo B X η ⊆ upTo B X ζ :=
  insert_subset_insert fun _ ⟨ξ, hξ, hp⟩ ↦ ⟨ξ, h hξ, hp⟩

theorem upTo_insert : upTo B X (insert η η) = insert (res (X η) (B η)) (upTo B X η) := by
  ext p
  simp only [upTo, mem_insert_iff, mem_ofPred_eq, ZFSet.mem_insert_iff]
  constructor
  · rintro (h | ⟨ξ, rfl | hξ, h⟩)
    exacts [.inr (.inl h), .inl h.symm, .inr (.inr ⟨ξ, hξ, h⟩)]
  · rintro (h | h | ⟨ξ, hξ, h⟩)
    exacts [.inr ⟨η, .inl rfl, h.symm⟩, .inl h, .inr ⟨ξ, .inr hξ, h⟩]

theorem towerPoset_mono {T T' : Set Cond} (h : T ⊆ T') : towerPoset T ⊆ towerPoset T' :=
  fun _ ⟨h1, t, ht, h2⟩ ↦ ⟨h1, t, h ht, h2⟩

theorem TowerIn.mono {N N' : Set ZFSet.{u}} (hN : N ⊆ N') {t : ℕ → Cond} (h : TowerIn N t) :
    TowerIn N' t := ⟨hN h.dom, hN h.val, h.sub, h.tower⟩

/-- The order between the conditions of two countable towers in the model is definable. -/
theorem TowerIn.extends_def {N : Set ZFSet.{u}} [TransitiveModel N] {t t' : ℕ → Cond}
    (h : TowerIn N t) (h' : TowerIn N t') {i i' : (ℕ → ZFSet.{u}) → Idx} (hi : Term N i)
    (hi' : Term N i') :
    DefinablePred N (fun ρ ↦ Extends (cond t (i ρ)) (cond t' (i' ρ))) := by
  have h : DefinablePred N (fun ρ ↦ (∀ n, n ∈ (cond t' (i' ρ)).1 → n ∈ (cond t (i ρ)).1) ∧
      ∀ n, n ∈ (cond t' (i' ρ)).1 → (n ∈ (cond t (i ρ)).2 ↔ n ∈ (cond t' (i' ρ)).2)) := by
    adef [h.mem_dom, h.mem_val, h'.mem_dom, h'.mem_val] [hi, hi']
  exact h

end Basic

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {ε : ZFSet.{u} → ZFSet.{u}} {t : ZFSet.{u} → ℕ → Cond}
  {B X : ZFSet.{u} → Set ℕ}

omit [∀ ε, TransitiveModel (N ε)] in
/-- The parts of a run are towers. -/
theorem isTower_upTo {η : ZFSet.{u}} (hη : η ⊆ aleph1In W)
    (hc : ∀ δ ∈ η, Codes (X δ) (upTo B X δ))
    (hs : ∀ δ ∈ η, ∀ γ ∈ δ, ∀ᶠ n in atTop, n ∈ B γ → n ∈ B δ) :
    IsTower (upTo B X η) := by
  have h1 {γ δ : ZFSet.{u}} (hδ : δ ∈ η) (hγ : γ ∈ δ) :
      Below (res (X γ) (B γ)) (res (X δ) (B δ)) := by
    filter_upwards [hc δ hδ _ (.inr ⟨γ, hγ, rfl⟩), hs δ hδ γ hγ] with n h1 h2 h3
    exact ⟨h2 h3, (h1 h3).symm.trans (and_iff_left (h2 h3)).symm⟩
  refine ⟨.inl rfl, ?_⟩
  rintro _ (rfl | ⟨ξ, hξ, rfl⟩) _ (rfl | ⟨ζ, hζ, rfl⟩)
  · exact .inl (.of_forall fun _ h ↦ h.elim)
  · exact .inl (.of_forall fun _ h ↦ h.elim)
  · exact .inr (.of_forall fun _ h ↦ h.elim)
  · rcases (isOrdinal_aleph1In.mem (hη hξ)).mem_trichotomous (isOrdinal_aleph1In.mem (hη hζ))
      with h | rfl | h
    · exact .inl (h1 hζ h)
    · exact .inl (.of_forall fun _ h ↦ ⟨h, Iff.rfl⟩)
    · exact .inr (h1 hξ h)

namespace TowerRun

omit [∀ ε, TransitiveModel (N ε)] in
theorem isTower (h : TowerRun W N ε t B X) {η : ZFSet.{u}} (hη : η ⊆ aleph1In W) :
    IsTower (upTo B X η) :=
  isTower_upTo hη (fun δ hδ ↦ h.codes δ (hη hδ)) fun δ hδ ↦ h.sub δ (hη hδ)

/-- **Sealing.** A dense set of conditions of the part of the tower before `δ` which belongs to the
model for this part is predense for all longer parts of the tower. -/
theorem sealed (h : TowerRun W N ε t B X) (hN : Filtration W N) {δ : ZFSet.{u}}
    (hδ : δ ∈ aleph1In W) {D : Set Cond} (hD : IsDense (towerPoset (upTo B X δ)) D)
    (hDN : FilterMiller.Real (N (ε δ)) {i | cond (t δ) i ∈ D}) (η : ZFSet.{u}) :
    ZFSet.IsOrdinal η → η ⊆ aleph1In W → δ ⊆ η → IsPredense (towerPoset (upTo B X η)) D := by
  have ho := isOrdinal_aleph1In (M := W)
  induction η using ZFSet.inductionOn with
  | _ η ih =>
  intro hηo hη hδη p hp
  by_cases hpδ : p ∈ towerPoset (upTo B X δ)
  · obtain ⟨q, hq, hqp⟩ := hD.2 p hpδ
    exact ⟨q, hq, q, towerPoset_mono (upTo_mono hδη) (hD.1 hq), hqp, .refl q⟩
  obtain ⟨h1, b, hb, h2⟩ := id hp
  obtain ⟨ξ, hξ, hξδ, rfl⟩ : ∃ ξ ∈ η, ξ ∉ δ ∧ res (X ξ) (B ξ) = b := by
    rcases hb with rfl | ⟨ξ, hξ, rfl⟩
    · exact (hpδ ⟨h1, _, .inl rfl, h2⟩).elim
    · exact ⟨ξ, hξ, fun hξδ ↦ hpδ ⟨h1, _, .inr ⟨ξ, hξδ, rfl⟩, h2⟩, rfl⟩
  have hξ1 := hη hξ
  have hδξ : δ = ξ ∨ δ ∈ ξ := by
    rcases (ho.mem hδ).mem_trichotomous (ho.mem hξ1) with h | h | h
    exacts [.inr h, .inl h, (hξδ h).elim]
  have hsub : δ ⊆ ξ := by
    rcases hδξ with rfl | h
    exacts [fun _ h ↦ h, (ho.mem hξ1).isTransitive _ h]
  have hNs : N (ε δ) ⊆ N (ε ξ) := by
    rcases hδξ with rfl | h'
    exacts [Subset.rfl, hN.mono _ (h.idx ξ hξ1) _ (h.lt ξ hξ1 δ h')]
  have hξs : ξ ⊆ aleph1In W := ho.isTransitive _ hξ1
  have hpre := ih ξ hξ (ho.mem hξ1) hξs hsub
  -- the conditions below a member of `D`
  let D' : Set Cond := {q | q ∈ towerPoset (upTo B X ξ) ∧ ∃ d ∈ D, Extends q d}
  have hins : insert ξ ξ ⊆ aleph1In W := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hξ1, hξs hx]
  have hT := h.isTower hins
  rw [upTo_insert] at hT
  have hrange := h.range_eq ξ hξ1
  have ht := h.towerIn ξ hξ1
  have htδ := (h.towerIn δ hδ).mono hNs
  have hreal : FilterMiller.Real (N (ε ξ)) {i | ∃ i' : Idx, i' ∈ {i | cond (t δ) i ∈ D} ∧
      Extends (cond (t ξ) i) (cond (t δ) i')} :=
    STerm.real (.setOf (ex_coded (.and (Term.mem (.ofDef (.var 0)) (.const (hNs hDN)))
      (ht.extends_def htδ (.ofDef (.var 1)) (.ofDef (.var 0))))))
  have hmeet (X' : Set ℕ) (hX' : (symmDiff (X ξ) X').Finite) : ∃ q ∈ D', Fits q X' := by
    obtain ⟨i, ⟨i', hi', h3⟩, h4⟩ := h.generic ξ hξ1 _ hreal (fun i ↦ by
      obtain ⟨q, hq, r, hr, h5, h6⟩ := hpre (cond (t ξ) i) (hrange ▸ cond_mem i)
      obtain ⟨j, rfl⟩ := exists_cond ht.sub (hrange ▸ hr)
      obtain ⟨j', rfl⟩ := exists_cond (h.towerIn δ hδ).sub (h.range_eq δ hδ ▸ hD.1 hq)
      exact ⟨j, ⟨j', hq, h6⟩, h5⟩) X' hX'
    exact ⟨_, ⟨hrange ▸ cond_mem i, _, hi', h3⟩, h4⟩
  obtain ⟨q, ⟨-, d, hd, hqd⟩, r, hr, h3, h4⟩ := exists_common_extension_of_meets
    (h.codes ξ hξ1) (D := D') (fun q hq ↦ hq.1) hmeet hT
    (.of_forall fun n hn ↦ (and_iff_left hn).symm) p ⟨h1, _, .inl rfl, h2⟩
  refine ⟨d, hd, r, towerPoset_mono ?_ hr, h3, h4.trans hqd⟩
  rw [← upTo_insert]
  refine insert_subset_insert ?_
  rintro _ ⟨ζ, hζ, rfl⟩
  rcases ZFSet.mem_insert_iff.mp hζ with rfl | hζ
  · exact ⟨_, hξ, rfl⟩
  · exact ⟨ζ, hηo.isTransitive.mem_trans hζ hξ, rfl⟩

end TowerRun

end TopologyByExample.TrivialAutomorphisms
