/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Move

/-!
# Combining two readings of a name

If two translations of a condition have a common extension, we can
fix their actions separately on A and arrange that they agree on C.
The only constraint is agreement on the intersection. At each step
both images of a row are copied to the same fresh location.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

open PosetAutomorphism

variable (R : RowForcing M) {i j l x p t : ZFSet.{u}}
  {μ ν : PosetAutomorphism R.poset} {A C F : Set ZFSet.{u}}

theorem align (hG : IsGeneric R.poset G) (hp : p ∈ R.poset.P) (ht : t ∈ R.poset.P)
    (hμ : R.system.Preserves μ) (hν : R.system.Preserves ν)
    (h₀ : R.poset.Le t (apply μ.fn p)) (h₁ : R.poset.Le t (apply ν.fn p))
    (ha : A.Finite) (hA : A ⊆ {y | y ∈ R.names})
    (hc : C.Finite) (hC : C ⊆ {y | y ∈ R.names})
    (he : ∀ y ∈ C, y ∈ A → μ.autName y = ν.autName y) :
    ∃ α β : PosetAutomorphism R.poset, R.system.Preserves α ∧ R.system.Preserves β ∧
      (∀ y ∈ A, α.autName y = μ.autName y ∧ β.autName y = ν.autName y) ∧
      (∀ y ∈ C, α.autName y = β.autName y) ∧
      ∃ r ∈ R.poset.P, R.poset.Le r t ∧
        R.poset.Le r (apply α.fn p) ∧ R.poset.Le r (apply β.fn p) := by
  induction C, hc using Set.Finite.induction_on with
  | empty => exact ⟨μ, ν, hμ, hν, fun _ _ ↦ ⟨rfl, rfl⟩, by simp, t, ht,
      R.poset.le_refl _ ht, h₀, h₁⟩
  | @insert x C hx hC' ih =>
    have hsub : C ⊆ {y | y ∈ R.names} := fun y hy ↦ hC (.inr hy)
    obtain ⟨α, β, hα, hβ, hfix, hagree, s, hs, hst, hs₀, hs₁⟩ :=
      ih hsub (fun y hy ↦ he y (.inr hy))
    by_cases hxa : x ∈ A
    · refine ⟨α, β, hα, hβ, hfix, ?_, s, hs, hst, hs₀, hs₁⟩
      rintro y (rfl | hy)
      · exact ((hfix _ hxa).1.trans (he _ (.inl rfl) hxa)).trans (hfix _ hxa).2.symm
      exact hagree y hy
    have hxn : x ∈ R.names := hC (.inl rfl)
    obtain ⟨i, hi, hei⟩ := R.mem_names.mp (hα.1 _ hxn)
    obtain ⟨j, hj, hej⟩ := R.mem_names.mp (hβ.1 _ hxn)
    have hF := ha.union hC'
    obtain ⟨l, hl, hn, hm⟩ := R.fresh_name hG
      ((hF.image α.autName).union (hF.image β.autName)) hs hi
    have hinc := Set.union_subset hA hsub
    have hne : x ∉ A ∪ C := fun h ↦ h.elim hxa hx
    obtain ⟨σ, hσ, hσx, hσf, hσp⟩ := R.redirect hα hxn hi hei hl hinc hne
      (fun h ↦ hn (.inl h))
    obtain ⟨τ, hτ, hτx, hτf, hτp⟩ := R.redirect hβ hxn hj hej hl hinc hne
      (fun h ↦ hn (.inr h))
    obtain ⟨r, hr, hrs, hr₀, hr₁⟩ := R.copy_row hp hs hs₀ hs₁ hxn hi hj hei hej hl hm
    refine ⟨σ, τ, hσ, hτ, ?_, ?_, r, hr, R.poset.le_trans hrs hst, ?_, ?_⟩
    · intro y hy
      rw [hσf _ (.inl hy), hτf _ (.inl hy)]
      exact hfix _ hy
    · rintro y (rfl | hy)
      · exact hσx.trans hτx.symm
      rw [hσf _ (.inr hy), hτf _ (.inr hy), hagree _ hy]
    · rwa [hσp _ hp]
    · rwa [hτp _ hp]

/-- Displace C off F while leaving A fixed and keeping the translated
condition compatible with the original. -/
theorem displace (hG : IsGeneric R.poset G) (hp : p ∈ R.poset.P)
    (ha : A.Finite) (hA : A ⊆ {y | y ∈ R.names})
    (hc : C.Finite) (hC : C ⊆ {y | y ∈ R.names}) (hf : F.Finite) :
    ∃ α : PosetAutomorphism R.poset, R.system.Preserves α ∧
      (∀ y ∈ A, α.autName y = y) ∧ (∀ y ∈ C, α.autName y ∈ F → y ∈ A) ∧
      R.poset.Compat p (apply α.fn p) := by
  induction C, hc using Set.Finite.induction_on with
  | empty =>
    refine ⟨ident R.poset, R.system.preserves_ident,
      fun y hy ↦ ident_autName (R.system.name (hA hy)), by simp, p, hp,
      R.poset.le_refl _ hp, ?_⟩
    change R.poset.Le p (apply (idFunc R.poset.P) p)
    rw [apply_idFunc hp]
    exact R.poset.le_refl _ hp
  | @insert x C hx hC' ih =>
    have hsub : C ⊆ {y | y ∈ R.names} := fun y hy ↦ hC (.inr hy)
    obtain ⟨α, hα, hfix, hmove, s, hs, hst, hs₀⟩ := ih hsub
    by_cases hxa : x ∈ A
    · refine ⟨α, hα, hfix, ?_, s, hs, hst, hs₀⟩
      rintro y (rfl | hy)
      exacts [fun _ ↦ hxa, hmove y hy]
    have hxn : x ∈ R.names := hC (.inl rfl)
    obtain ⟨i, hi, hei⟩ := R.mem_names.mp (hα.1 _ hxn)
    obtain ⟨l, hl, hn, hm⟩ := R.fresh_name hG
      (hf.union ((ha.union hC').image α.autName)) hs hi
    obtain ⟨σ, hσ, hσx, hσf, hσp⟩ := R.redirect hα hxn hi hei hl (Set.union_subset hA hsub)
      (fun h ↦ h.elim hxa hx) (fun h ↦ hn (.inr h))
    obtain ⟨r, hr, hrs, hr₀, -⟩ := R.copy_row hp hs hs₀ hs₀ hxn hi hi hei hei hl hm
    refine ⟨σ, hσ, fun y hy ↦ (hσf _ (.inl hy)).trans (hfix _ hy), ?_, r, hr,
      R.poset.le_trans hrs hst, by rwa [hσp _ hp]⟩
    rintro y (rfl | hy) he
    · exact (hn (.inl (hσx ▸ he))).elim
    exact hmove y hy (hσf _ (.inr hy) ▸ he)


end TopologyByExample.Forcing.Symmetric.RowForcing
