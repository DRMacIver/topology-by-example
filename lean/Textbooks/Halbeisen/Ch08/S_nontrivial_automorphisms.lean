/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.S.nontrivial_automorphisms: copies of finite models and automorphisms of the Fraïssé limit

The item records three facts about the Fraïssé limit `M` of the class of finite models of `T`, which the book uses
later: for each member `N` of the set `K` of representatives, `M` has infinitely many submodels isomorphic to `N`;
finite partial isomorphisms between submodels of `M` can always be pushed to automorphisms of the whole of `M`;
and `M` has a non-trivial automorphism, which follows from that extension property. Each is stated as its own theorem about a model `M` given by
the glossary's Fraïssé-limit predicate `IsFraisseLimit Ch8.finiteModelClass M`, with `[Countable M]` as the glossary
requires. The set `K` is a parameter satisfying `Ch8.IsKRepresentatives`, the book's standing representatives.

Two additions are made, both recorded for review. First, the first claim takes `N.dom.Nonempty`. The item says
"for each `N ∈ K`", but the sentence just before it in the book restricts to non-empty `N`, and for the empty model
the literal claim is false: its only submodel is the empty one. Second, the standing description of `M` as a model of
`T` is carried as the hypothesis `M ⊨ Ch8.theoryT`, since the book constructs `M` as a model of `T`; the item itself
does not restate it. The book's domain `ω` for `M` is not required, because the glossary's notion of Fraïssé limit
does not include it and the item's claims are invariant under isomorphism.

The extension property is Mathlib's ultrahomogeneity, applied to finite substructures, which are finitely
generated. Infinitude of the copies of `N` is obtained by a disjoint-sum argument: if only finitely many copies
existed, their union `F` would be a finite substructure, and the disjoint sum of `N` with `F` is a finite model of
`T`, so it embeds into `M` over `F`; the image of the `N`-summand is a copy of `N` outside `F`. The non-trivial
automorphism comes from a two-point model, which is the disjoint sum of two one-point models.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language
open FirstOrder.Language.Structure
open scoped FirstOrder
open Ch8

/-- The part of a disjoint sum of two structures on which a relation is decided by the mixed clause: a tuple
with one entry on each side is related by `<` exactly when the entry from the first side comes first, and
the symbols `R_n` never relate such a tuple. -/
private def mixedRel {A B : Type} : {n : ℕ} → Ch8.signature.Relations n → (Fin n → A ⊕ B) → Prop
  | _, Ch8.Rel.lt, xs => ∃ a b, xs 0 = Sum.inl a ∧ xs 1 = Sum.inr b
  | _, Ch8.Rel.R _, _ => False

/-- The disjoint sum of two structures in the signature `𝓛`: a tuple lies on one side and is a relation
there, or it is a mixed tuple allowed by `mixedRel`. -/
private instance sumStructure (A B : Type) [Ch8.signature.Structure A] [Ch8.signature.Structure B] :
    Ch8.signature.Structure (A ⊕ B) where
  funMap := fun f _ => (f : Empty).elim
  RelMap := fun {n} r xs =>
    (∃ ys : Fin n → A, (∀ i, xs i = Sum.inl (ys i)) ∧ Structure.RelMap r ys) ∨
      (∃ ys : Fin n → B, (∀ i, xs i = Sum.inr (ys i)) ∧ Structure.RelMap r ys) ∨
      mixedRel r xs

/-- The one-point structure: no relation holds. -/
private instance unitStructure : Ch8.signature.Structure Unit where
  funMap := fun f _ => (f : Empty).elim
  RelMap := fun _ _ => False

private theorem rel_arity_pos {n : ℕ} (r : Ch8.signature.Relations n) : 0 < n := by
  cases r with
  | lt => decide
  | R m => exact Nat.succ_pos m

private theorem not_mixed_inl {A B : Type} {n : ℕ} (r : Ch8.signature.Relations n) (ys : Fin n → A) :
    ¬ mixedRel r (fun i => (Sum.inl (ys i) : A ⊕ B)) := by
  cases r with
  | lt => rintro ⟨a, b, _, h⟩; exact Sum.inl_ne_inr h
  | R _ => exact id

private theorem not_mixed_inr {A B : Type} {n : ℕ} (r : Ch8.signature.Relations n) (ys : Fin n → B) :
    ¬ mixedRel r (fun i => (Sum.inr (ys i) : A ⊕ B)) := by
  cases r with
  | lt => rintro ⟨a, b, h, _⟩; exact Sum.inr_ne_inl h
  | R _ => exact id

private theorem relMap_inl {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    {n : ℕ} (r : Ch8.signature.Relations n) (ys : Fin n → A) :
    RelMap r (fun i => (Sum.inl (ys i) : A ⊕ B)) ↔ RelMap r ys := by
  constructor
  · rintro (⟨zs, hz, hr⟩ | ⟨zs, hz, _⟩ | hm)
    · have hzs : ys = zs := funext fun i => Sum.inl_injective (hz i)
      rw [← hzs] at hr
      exact hr
    · exact absurd (hz ⟨0, rel_arity_pos r⟩) Sum.inl_ne_inr
    · exact (not_mixed_inl r ys hm).elim
  · intro h
    exact Or.inl ⟨ys, fun i => rfl, h⟩

private theorem relMap_inr {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    {n : ℕ} (r : Ch8.signature.Relations n) (ys : Fin n → B) :
    RelMap r (fun i => (Sum.inr (ys i) : A ⊕ B)) ↔ RelMap r ys := by
  constructor
  · rintro (⟨zs, hz, _⟩ | ⟨zs, hz, hr⟩ | hm)
    · exact absurd (hz ⟨0, rel_arity_pos r⟩) Sum.inr_ne_inl
    · have hzs : ys = zs := funext fun i => Sum.inr_injective (hz i)
      rw [← hzs] at hr
      exact hr
    · exact (not_mixed_inr r ys hm).elim
  · intro h
    exact Or.inr (Or.inl ⟨ys, fun i => rfl, h⟩)

/-- The embedding of the left summand into a disjoint sum. -/
private def inlEmb (A B : Type) [Ch8.signature.Structure A] [Ch8.signature.Structure B] :
    A ↪[Ch8.signature] A ⊕ B where
  toFun := Sum.inl
  inj' := Sum.inl_injective
  map_fun' := fun f _ => (f : Empty).elim
  map_rel' := fun r xs => relMap_inl r xs

/-- The embedding of the right summand into a disjoint sum. -/
private def inrEmb (A B : Type) [Ch8.signature.Structure A] [Ch8.signature.Structure B] :
    B ↪[Ch8.signature] A ⊕ B where
  toFun := Sum.inr
  inj' := Sum.inr_injective
  map_fun' := fun f _ => (f : Empty).elim
  map_rel' := fun r xs => relMap_inr r xs

private theorem mixed_lt_iff {A B : Type} (xs : Fin 2 → A ⊕ B) :
    mixedRel Ch8.ltSym xs ↔ ∃ a b, xs 0 = Sum.inl a ∧ xs 1 = Sum.inr b :=
  Iff.rfl

private theorem lt_inl_inl {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    (a b : A) :
    RelMap Ch8.ltSym ![(Sum.inl a : A ⊕ B), Sum.inl b] ↔ RelMap Ch8.ltSym ![a, b] := by
  have e : (![(Sum.inl a : A ⊕ B), Sum.inl b]) = fun i => Sum.inl (![a, b] i) := by
    funext i; fin_cases i <;> rfl
  rw [e]
  exact relMap_inl _ _

private theorem lt_inr_inr {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    (a b : B) :
    RelMap Ch8.ltSym ![(Sum.inr a : A ⊕ B), Sum.inr b] ↔ RelMap Ch8.ltSym ![a, b] := by
  have e : (![(Sum.inr a : A ⊕ B), Sum.inr b]) = fun i => Sum.inr (![a, b] i) := by
    funext i; fin_cases i <;> rfl
  rw [e]
  exact relMap_inr _ _

private theorem lt_inl_inr {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    (a : A) (b : B) :
    RelMap Ch8.ltSym ![(Sum.inl a : A ⊕ B), Sum.inr b] :=
  Or.inr (Or.inr ((mixed_lt_iff _).2 ⟨a, b, rfl, rfl⟩))

private theorem lt_inr_inl {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    (b : B) (a : A) :
    ¬ RelMap Ch8.ltSym ![(Sum.inr b : A ⊕ B), Sum.inl a] := by
  rintro (⟨ys, hz, _⟩ | ⟨ys, hz, _⟩ | hm)
  · exact Sum.inr_ne_inl (hz 0)
  · exact Sum.inl_ne_inr (hz 1)
  · obtain ⟨a', b', h0, _⟩ := (mixed_lt_iff _).1 hm
    exact Sum.inr_ne_inl h0

/-- A disjoint sum of two models of `T` is a model of `T`: the sum is ordered by putting the left
summand below the right one, and no symbol `R_n` relates tuples from both sides. -/
private theorem sum_model {A B : Type} [Ch8.signature.Structure A] [Ch8.signature.Structure B]
    (hA : A ⊨ Ch8.theoryT) (hB : B ⊨ Ch8.theoryT) : (A ⊕ B) ⊨ Ch8.theoryT := by
  rw [Ch8.model_theoryT_iff] at hA hB ⊢
  obtain ⟨a1, a2, a3, a4⟩ := hA
  obtain ⟨b1, b2, b3, b4⟩ := hB
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro (a | b) h
    · exact a1 a ((lt_inl_inl a a).1 h)
    · exact b1 b ((lt_inr_inr b b).1 h)
  · intro x y z hxy hyz
    rcases x with a | a <;> rcases y with b | b <;> rcases z with c | c
    · exact (lt_inl_inl a c).2 (a2 a b c ((lt_inl_inl a b).1 hxy) ((lt_inl_inl b c).1 hyz))
    · exact lt_inl_inr a c
    · exact (lt_inr_inl b c hyz).elim
    · exact lt_inl_inr a c
    · exact (lt_inr_inl a b hxy).elim
    · exact (lt_inr_inl a b hxy).elim
    · exact (lt_inr_inl b c hyz).elim
    · exact (lt_inr_inr a c).2 (b2 a b c ((lt_inr_inr a b).1 hxy) ((lt_inr_inr b c).1 hyz))
  · intro x y
    rcases x with a | a <;> rcases y with b | b
    · rcases a3 a b with h | h | h
      · exact Or.inl ((lt_inl_inl a b).2 h)
      · exact Or.inr (Or.inl (congrArg Sum.inl h))
      · exact Or.inr (Or.inr ((lt_inl_inl b a).2 h))
    · exact Or.inl (lt_inl_inr a b)
    · exact Or.inr (Or.inr (lt_inl_inr b a))
    · rcases b3 a b with h | h | h
      · exact Or.inl ((lt_inr_inr a b).2 h)
      · exact Or.inr (Or.inl (congrArg Sum.inr h))
      · exact Or.inr (Or.inr ((lt_inr_inr b a).2 h))
  · intro n z hz l m hlm
    rcases hz with ⟨ys, hzs, hr⟩ | ⟨ys, hzs, hr⟩ | hm
    · intro h
      rw [hzs l, hzs m] at h
      exact a4 n ys hr l m hlm (Sum.inl_injective h)
    · intro h
      rw [hzs l, hzs m] at h
      exact b4 n ys hr l m hlm (Sum.inr_injective h)
    · exact (hm : False).elim

/-- The one-point structure is a model of `T`. -/
private theorem unit_model : Unit ⊨ Ch8.theoryT := by
  rw [Ch8.model_theoryT_iff]
  exact ⟨fun x h => (h : False), fun x y z h _ => (h : False),
    fun x y => Or.inr (Or.inl (Subsingleton.elim x y)), fun n z h => (h : False).elim⟩

/-- Ultrahomogeneity of `M`, read for finitely generated substructures: an isomorphism between two such
substructures extends to an automorphism of `M`. -/
private theorem iso_extends {M : Type} [Ch8.signature.Structure M]
    (hU : Ch8.signature.IsUltrahomogeneous M) (A B : Ch8.signature.Substructure M)
    (hA : A.FG) (f : A ≃[Ch8.signature] B) :
    ∃ g : M ≃[Ch8.signature] M, ∀ x : A, g (x : M) = ((f x : B) : M) := by
  obtain ⟨g, hg⟩ := hU A hA (B.subtype.comp f.toEmbedding)
  exact ⟨g, fun x => (congrArg (fun φ : A ↪[Ch8.signature] M => φ x) hg).symm⟩

/-- Halbeisen 8.S.nontrivial_automorphisms. For each non-empty finite model `N` in the set `K` of representatives
of `K̄`, the Fraïssé limit `M` has infinitely many submodels isomorphic to `N`. -/
theorem fraisse_limit_infinitely_many_submodels_iso
    (K : Set Ch8.FiniteModel) (hK : Ch8.IsKRepresentatives K)
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M)
    (N : Ch8.FiniteModel) (hNK : N ∈ K) (hN : N.dom.Nonempty) :
    {S : Ch8.signature.Substructure M | Nonempty (S ≃[Ch8.signature] N)}.Infinite := by
  have _hM := hM
  have hNmod : (↥N : Type) ⊨ Ch8.theoryT := (Ch8.mem_Kbar_iff N).1 (hK.1 hNK)
  obtain ⟨a, ha⟩ := hN
  unfold Set.Infinite
  intro hfin
  have hcopy : ∀ S ∈ {S : Ch8.signature.Substructure M | Nonempty (S ≃[Ch8.signature] N)},
      (S : Set M).Finite := by
    rintro S ⟨e⟩
    have : Finite S := Finite.of_equiv N e.toEquiv.symm
    exact Set.finite_coe_iff.mp this
  have hFfin := hfin.biUnion hcopy
  set F : Set M := ⋃ S ∈ {S : Ch8.signature.Substructure M | Nonempty (S ≃[Ch8.signature] N)},
    (S : Set M) with hF
  let Fs : Ch8.signature.Substructure M :=
    { carrier := F
      fun_mem := fun f _ _ => (f : Empty).elim }
  have hFsfin : Finite Fs := hFfin.to_subtype
  have hFsFG : Structure.FG Ch8.signature Fs := Structure.fg_iff_finite.2 hFsfin
  have hFsmem : (CategoryTheory.Bundled.of (↥Fs) : CategoryTheory.Bundled.{0} Ch8.signature.Structure) ∈
      Ch8.finiteModelClass := by
    rw [← hfr.age]
    exact ⟨hFsFG, ⟨Fs.subtype⟩⟩
  have hFsmod : (↥Fs : Type) ⊨ Ch8.theoryT := ((Ch8.mem_finiteModelClass_iff _).1 hFsmem).2
  have hTmod : (↥N ⊕ ↥Fs) ⊨ Ch8.theoryT := sum_model hNmod hFsmod
  have hTfin : Finite (↥N ⊕ ↥Fs) := inferInstance
  have hTmem : (CategoryTheory.Bundled.of (↥N ⊕ ↥Fs) : CategoryTheory.Bundled.{0} Ch8.signature.Structure) ∈
      Ch8.finiteModelClass :=
    (Ch8.mem_finiteModelClass_iff _).2 ⟨hTfin, hTmod⟩
  rw [← hfr.age] at hTmem
  obtain ⟨_, ⟨f'⟩⟩ := hTmem
  have : Nonempty ((↥N ⊕ ↥Fs) ↪[Ch8.signature] M) := ⟨f'⟩
  obtain ⟨f'', hf''⟩ := hfr.ultrahomogeneous.extend_embedding hFsFG Fs.subtype (inrEmb ↥N ↥Fs)
  have hfx : ∀ s : ↥Fs, f'' (Sum.inr s) = (s : M) := by
    intro s
    have := congrArg (fun φ : ↥Fs ↪[Ch8.signature] M => φ s) hf''
    exact this.symm
  let φ := f''.comp (inlEmb ↥N ↥Fs)
  let C : Ch8.signature.Substructure M := φ.toHom.range
  have hCmem : C ∈ {S : Ch8.signature.Substructure M | Nonempty (S ≃[Ch8.signature] N)} :=
    ⟨φ.equivRange.symm⟩
  have hxC : φ ⟨a, ha⟩ ∈ C := Hom.mem_range.2 ⟨_, rfl⟩
  have hxF : φ ⟨a, ha⟩ ∈ F := Set.mem_biUnion hCmem hxC
  let s : ↥Fs := ⟨φ ⟨a, ha⟩, hxF⟩
  have heq : f'' (Sum.inl ⟨a, ha⟩) = f'' (Sum.inr s) := by
    rw [hfx s]
    rfl
  exact Sum.inl_ne_inr (f''.injective heq)

/-- Halbeisen 8.S.nontrivial_automorphisms. In the Fraïssé limit `M`, every isomorphism between two finite
submodels extends to an automorphism of `M`. -/
theorem fraisse_limit_finite_isomorphism_extends
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M)
    (A B : Ch8.signature.Substructure M) (hA : (A : Set M).Finite) (hB : (B : Set M).Finite)
    (f : A ≃[Ch8.signature] B) :
    ∃ g : M ≃[Ch8.signature] M, ∀ x : A, g (x : M) = ((f x : B) : M) := by
  have _hAB := And.intro hM hB
  have hAf : Finite A := Set.finite_coe_iff.mp hA
  exact iso_extends hfr.ultrahomogeneous A B (Substructure.fg_iff_finite.2 hAf) f

/-- Halbeisen 8.S.nontrivial_automorphisms. The Fraïssé limit `M` has an automorphism other than the identity. -/
theorem fraisse_limit_exists_nontrivial_automorphism
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M) :
    ∃ g : M ≃[Ch8.signature] M, g ≠ FirstOrder.Language.Equiv.refl Ch8.signature M := by
  have _hM := hM
  have hPmem : (CategoryTheory.Bundled.of (Unit ⊕ Unit) :
      CategoryTheory.Bundled.{0} Ch8.signature.Structure) ∈ Ch8.finiteModelClass :=
    (Ch8.mem_finiteModelClass_iff _).2 ⟨(inferInstance : Finite (Unit ⊕ Unit)), sum_model unit_model unit_model⟩
  rw [← hfr.age] at hPmem
  obtain ⟨_, ⟨e⟩⟩ := hPmem
  let eL : Unit ↪[Ch8.signature] M := e.comp (inlEmb Unit Unit)
  let eR : Unit ↪[Ch8.signature] M := e.comp (inrEmb Unit Unit)
  have hAFG : (eL.toHom.range : Ch8.signature.Substructure M).FG :=
    Substructure.fg_iff_finite.2 (Finite.of_equiv Unit eL.equivRange.toEquiv)
  let f : eL.toHom.range ≃[Ch8.signature] eR.toHom.range := eR.equivRange.comp eL.equivRange.symm
  obtain ⟨g, hg⟩ := iso_extends hfr.ultrahomogeneous _ _ hAFG f
  refine ⟨g, fun hgr => ?_⟩
  have h1 := hg (eL.equivRange ())
  have h2 : ((f (eL.equivRange ()) : eR.toHom.range) : M) = eR () := by
    simp [f]
  have h3 : ((eL.equivRange () : eL.toHom.range) : M) = eL () := by
    simp
  rw [h2, h3, hgr] at h1
  have h5 : e (Sum.inl ()) = e (Sum.inr ()) := h1
  exact Sum.inl_ne_inr (e.injective h5)

end Halbeisen
