/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Triples

/-!
# TBE-OP-6221: rigidity of the labelled-graph generator family

Lemma 5.5 (a generator permutation preserving the triples is the identity when the graph is
asymmetric) and the first half of Lemma 5.6 (a map preserving all generator cosets acts
coordinatewise by additive bijections intertwined along edges).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

section Triple

variable [Nontrivial A]

/-- `X`, `Y`, `Z` are pairwise distinct and `X ∩ Y ⊆ Z` for the kernels. -/
def DSub (X Y Z : ℕ ⊕ ℕ) : Prop := X ≠ Y ∧ X ≠ Z ∧ Y ≠ Z ∧ L.Sub X Y Z

/-- Every two distinct-kernel triples through `X` share their second entry with the first. -/
def UniqTriple (X : ℕ ⊕ ℕ) : Prop :=
  ∀ Y Z Y' Z', L.DSub X Y Z → L.DSub X Y' Z' → Y' = Y ∨ Y' = Z

theorem dSub_iff (X Y Z : ℕ ⊕ ℕ) :
    L.DSub X Y Z ↔ X ≠ Y ∧ X ≠ Z ∧ Y ≠ Z ∧ L.IsTriple X Y Z := by
  constructor
  · rintro ⟨h1, h2, h3, h⟩
    exact ⟨h1, h2, h3, (L.sub_iff_isTriple X Y Z h1 h2 h3).1 h⟩
  · rintro ⟨h1, h2, h3, h⟩
    exact ⟨h1, h2, h3, (L.sub_iff_isTriple X Y Z h1 h2 h3).2 h⟩

omit [Nontrivial A] in
theorem isTriple_iff_mem {X Y Z : ℕ ⊕ ℕ} : L.IsTriple X Y Z ↔ ∃ k i j, L.edge k = (i, j) ∧
    ∀ W, (W = X ∨ W = Y ∨ W = Z) ↔ (W = .inl i ∨ W = .inl j ∨ W = .inr k) := by
  unfold IsTriple
  simp only [Set.ext_iff, Set.mem_insert_iff, Set.mem_singleton_iff]

theorem dSub_inr {k : ℕ} {Y Z : ℕ ⊕ ℕ} (h : L.DSub (.inr k) Y Z) :
    ∃ i j, L.edge k = (i, j) ∧ (Y = .inl i ∨ Y = .inl j) ∧ (Z = .inl i ∨ Z = .inl j) := by
  obtain ⟨h1, h2, h3, ht⟩ := (L.dSub_iff _ _ _).1 h
  obtain ⟨k', i, j, he, hW⟩ := L.isTriple_iff_mem.1 ht
  have hk : k = k' := by
    have := (hW (.inr k)).1 (Or.inl rfl)
    simpa using this
  subst hk
  have hY := (hW Y).1 (Or.inr (Or.inl rfl))
  have hZ := (hW Z).1 (Or.inr (Or.inr rfl))
  refine ⟨i, j, he, ?_, ?_⟩
  · rcases hY with hY | hY | hY
    · exact Or.inl hY
    · exact Or.inr hY
    · exact absurd hY.symm h1
  · rcases hZ with hZ | hZ | hZ
    · exact Or.inl hZ
    · exact Or.inr hZ
    · exact absurd hZ.symm h2

theorem dSub_inl_inl_inr {a b k : ℕ} (h : L.DSub (.inl a) (.inl b) (.inr k)) :
    L.edge k = (a, b) ∨ L.edge k = (b, a) := by
  obtain ⟨h1, -, -, ht⟩ := (L.dSub_iff _ _ _).1 h
  obtain ⟨k', i, j, he, hW⟩ := L.isTriple_iff_mem.1 ht
  have hk : k = k' := by simpa using (hW (.inr k)).1 (Or.inr (Or.inr rfl))
  subst hk
  have ha : a = i ∨ a = j := by simpa using (hW (.inl a)).1 (Or.inl rfl)
  have hb : b = i ∨ b = j := by simpa using (hW (.inl b)).1 (Or.inr (Or.inl rfl))
  have hab : a ≠ b := fun e => h1 (by rw [e])
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact absurd rfl hab
  · exact Or.inl he
  · exact Or.inr he
  · exact absurd rfl hab

theorem dSub_of_edge {a b k : ℕ} (he : L.edge k = (a, b)) :
    L.DSub (.inr k) (.inl a) (.inl b) ∧ L.DSub (.inl a) (.inl b) (.inr k) ∧
      L.DSub (.inl b) (.inl a) (.inr k) := by
  have hab : a ≠ b := by have := L.ne k; rwa [he] at this
  have hab' : (Sum.inl a : ℕ ⊕ ℕ) ≠ .inl b := fun e => hab (Sum.inl_injective e)
  refine ⟨(L.dSub_iff _ _ _).2 ⟨Sum.inr_ne_inl, Sum.inr_ne_inl, hab', ?_⟩,
    (L.dSub_iff _ _ _).2 ⟨hab', Sum.inl_ne_inr, Sum.inl_ne_inr, ?_⟩,
    (L.dSub_iff _ _ _).2 ⟨hab'.symm, Sum.inl_ne_inr, Sum.inl_ne_inr, ?_⟩⟩ <;>
  exact L.isTriple_iff_mem.2 ⟨k, a, b, he, fun W => by tauto⟩

theorem uniqTriple_inr (k : ℕ) : L.UniqTriple (.inr k) := by
  intro Y Z Y' Z' h h'
  obtain ⟨i, j, he, hY, hZ⟩ := L.dSub_inr h
  obtain ⟨i', j', he', hY', -⟩ := L.dSub_inr h'
  rw [he] at he'
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he'
  have hYZ := h.2.2.1
  rcases hY with rfl | rfl <;> rcases hZ with rfl | rfl <;> rcases hY' with rfl | rfl <;>
    simp_all

theorem not_uniqTriple_inl (i : ℕ) : ¬ L.UniqTriple (.inl i) := by
  intro hQ
  obtain ⟨j, l, hjl, ⟨k, hk⟩, ⟨k', hk'⟩⟩ := L.deg2 i
  have t1 : L.DSub (.inl i) (.inl j) (.inr k) := by
    rcases hk with hk | hk
    · exact (L.dSub_of_edge hk).2.1
    · exact (L.dSub_of_edge hk).2.2
  have t2 : L.DSub (.inl i) (.inl l) (.inr k') := by
    rcases hk' with hk' | hk'
    · exact (L.dSub_of_edge hk').2.1
    · exact (L.dSub_of_edge hk').2.2
  rcases hQ _ _ _ _ t1 t2 with h | h
  · exact hjl (Sum.inl_injective h).symm
  · exact Sum.inl_ne_inr h

theorem uniqTriple_iff (X : ℕ ⊕ ℕ) : L.UniqTriple X ↔ X.isRight := by
  cases X with
  | inl i => simpa using L.not_uniqTriple_inl i
  | inr k => simpa using L.uniqTriple_inr k

section Preserve

variable {L} {ψ : (ℕ ⊕ ℕ) ≃ (ℕ ⊕ ℕ)} (hψ : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (ψ X) (ψ Y) (ψ Z))
include hψ

omit [Nontrivial A] in
theorem dSub_map (X Y Z : ℕ ⊕ ℕ) : L.DSub X Y Z ↔ L.DSub (ψ X) (ψ Y) (ψ Z) := by
  simp only [DSub, ψ.injective.ne_iff, ← hψ]

omit [Nontrivial A] in
theorem uniqTriple_map (X : ℕ ⊕ ℕ) : L.UniqTriple (ψ X) ↔ L.UniqTriple X := by
  constructor
  · intro hQ Y Z Y' Z' h h'
    rcases hQ _ _ _ _ ((dSub_map hψ _ _ _).1 h) ((dSub_map hψ _ _ _).1 h') with e | e
    · exact Or.inl (ψ.injective e)
    · exact Or.inr (ψ.injective e)
  · intro hQ Y Z Y' Z' h h'
    obtain ⟨Y, rfl⟩ := ψ.surjective Y
    obtain ⟨Z, rfl⟩ := ψ.surjective Z
    obtain ⟨Y', rfl⟩ := ψ.surjective Y'
    obtain ⟨Z', rfl⟩ := ψ.surjective Z'
    rcases hQ _ _ _ _ ((dSub_map hψ _ _ _).2 h) ((dSub_map hψ _ _ _).2 h') with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

theorem isRight_map (X : ℕ ⊕ ℕ) : (ψ X).isRight = X.isRight := by
  have := uniqTriple_map hψ X
  rw [L.uniqTriple_iff, L.uniqTriple_iff] at this
  simpa using this

theorem exists_map_inl (i : ℕ) : ∃ j, ψ (.inl i) = .inl j := by
  have := isRight_map hψ (.inl i)
  cases h : ψ (.inl i) with
  | inl j => exact ⟨j, rfl⟩
  | inr k => rw [h] at this; simp at this

theorem exists_map_inr (k : ℕ) : ∃ k', ψ (.inr k) = .inr k' := by
  have := isRight_map hψ (.inr k)
  cases h : ψ (.inr k) with
  | inl j => rw [h] at this; simp at this
  | inr k' => exact ⟨k', rfl⟩

theorem adj_map {f : ℕ → ℕ} (hf : ∀ i, ψ (.inl i) = .inl (f i)) {a b : ℕ} (h : L.Adj a b) :
    L.Adj (f a) (f b) := by
  obtain ⟨k, hk⟩ := h
  have t : L.DSub (.inl a) (.inl b) (.inr k) := by
    rcases hk with hk | hk
    · exact (L.dSub_of_edge hk).2.1
    · exact (L.dSub_of_edge hk).2.2
  obtain ⟨k', hk'⟩ := exists_map_inr hψ k
  have t' := (dSub_map hψ _ _ _).1 t
  rw [hf, hf, hk'] at t'
  exact ⟨k', L.dSub_inl_inl_inr t'⟩

end Preserve

end Triple

/-- Lemma 5.5. (The statement needs `A` nontrivial: for trivial `A` every `Sub` holds.) -/
theorem phi_eq_refl [Nontrivial A]
    (hasym : ∀ π : ℕ ≃ ℕ, (∀ a b, L.Adj a b ↔ L.Adj (π a) (π b)) → π = Equiv.refl ℕ)
    (φ : (ℕ ⊕ ℕ) ≃ (ℕ ⊕ ℕ)) (hφ : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (φ X) (φ Y) (φ Z)) :
    φ = Equiv.refl _ := by
  have hφ' : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (φ.symm X) (φ.symm Y) (φ.symm Z) := by
    intro X Y Z
    rw [hφ (φ.symm X), φ.apply_symm_apply, φ.apply_symm_apply, φ.apply_symm_apply]
  choose f hf using exists_map_inl hφ
  choose g hg using exists_map_inl hφ'
  have hgf : ∀ i, g (f i) = i := fun i => by
    have := hg (f i)
    rw [← hf, φ.symm_apply_apply] at this
    exact (Sum.inl_injective this).symm
  have hfg : ∀ i, f (g i) = i := fun i => by
    have := hf (g i)
    rw [← hg, φ.apply_symm_apply] at this
    exact (Sum.inl_injective this).symm
  let π : ℕ ≃ ℕ := ⟨f, g, hgf, hfg⟩
  have hπ := hasym π fun a b => ⟨adj_map hφ hf, fun h => by
    have := adj_map hφ' hg h
    exact (hgf a ▸ hgf b ▸ this :)⟩
  have hfid : ∀ i, f i = i := fun i => congrArg (fun e : ℕ ≃ ℕ => e i) hπ
  ext1 X
  cases X with
  | inl i => rw [hf, hfid]; rfl
  | inr k =>
    obtain ⟨k', hk'⟩ := exists_map_inr hφ k
    obtain ⟨a, b, he⟩ : ∃ a b, L.edge k = (a, b) := ⟨_, _, rfl⟩
    have t' := (dSub_map hφ _ _ _).1 (L.dSub_of_edge he).1
    rw [hk', hf, hf, hfid, hfid] at t'
    obtain ⟨i, j, he', hY, hZ⟩ := L.dSub_inr t'
    have hab : a ≠ b := by have := L.ne k; rwa [he] at this
    have hpair : ({(L.edge k').1, (L.edge k').2} : Set ℕ) = {(L.edge k).1, (L.edge k).2} := by
      rw [he, he']
      simp only [Sum.inl.injEq] at hY hZ
      rcases hY with rfl | rfl <;> rcases hZ with rfl | rfl
      · exact absurd rfl hab
      · rfl
      · exact Set.pair_comm _ _
      · exact absurd rfl hab
    rw [hk', L.simple k' k hpair]
    rfl

end LGraph

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
