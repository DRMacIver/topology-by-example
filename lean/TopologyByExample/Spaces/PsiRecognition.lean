/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiSpectrum

/-!
# Recognition of countable sets by infinite intersection

A family of subsets of the integers which recognises arbitrary countable
sets of labels by infinite intersection need not be almost disjoint.
Its possible cardinalities are nevertheless exactly those of λ-sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions

open Cardinal Function Set Topology TopologicalSpace

variable {I : Type}

/-- A matrix recognises all countable subsets if each is exactly the set of
rows meeting some fixed set of integers infinitely often. -/
def Recognizes (A : I → Set ℕ) : Prop :=
  ∀ S : Set I, S.Countable → ∃ Z : Set ℕ, ∀ i, i ∈ S ↔ (A i ∩ Z).Infinite

/-- Recognition of singletons requires distinct rows. -/
theorem Recognizes.injective {A : I → Set ℕ} (h : Recognizes A) : Injective A := by
  intro i j he
  obtain ⟨Z, hz⟩ := h {j} (countable_singleton _)
  exact (hz i).mpr (he.symm ▸ (hz j).mp rfl)

/-- The characteristic functions of a recognising matrix form a λ-set. -/
theorem Recognizes.exists_lambdaSet {A : I → Set ℕ} (h : Recognizes A) :
    ∃ T : Set Bits, LambdaSet T ∧ #T = #I := by
  classical
  let f : I → Bits := fun i n ↦ decide (n ∈ A i)
  have he (i : I) : {n | f i n = true} = A i := by ext; simp [f]
  have hi : Injective f := by
    intro i j hij
    apply h.injective
    rw [← he i, ← he j, hij]
  refine ⟨range f, ?_, mk_range_eq f hi⟩
  intro S hs
  let g : I → range f := fun i ↦ ⟨f i, mem_range_self i⟩
  have hg : Injective g := fun _ _ h ↦ hi (congrArg Subtype.val h)
  obtain ⟨Z, hz⟩ := h _ (hs.preimage hg)
  apply isGδ_of_recognition (Z := Z)
  rintro ⟨_, i, rfl⟩
  change g i ∈ S ↔ ({n | f i n = true} ∩ Z).Infinite
  rw [he]
  exact hz i

/-- Recognition is equivalent to the existence of a λ-set of the indexed size. -/
theorem recognition_iff (I : Type) :
    (∃ A : I → Set ℕ, Recognizes A) ↔ ∃ T : Set Bits, LambdaSet T ∧ #T = #I := by
  refine ⟨fun ⟨_, h⟩ ↦ h.exists_lambdaSet, ?_⟩
  rintro ⟨T, ht, he⟩
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  have h := (branches T).pseudonormalSpace_iff.mp
    ((branches.pseudonormalSpace_iff T).mpr ht)
  refine ⟨fun i ↦ (branches T).trace (e i), fun S hs ↦ ?_⟩
  obtain ⟨Z, hz⟩ := h _ (hs.image e)
  exact ⟨Z, fun i ↦ (e.injective.mem_set_image).symm.trans
    ((branches T).recognizes_of_partitions hz (e i))⟩

/-- The spectrum of the Ψ-like spaces is downward closed at uncountable cardinals. -/
theorem Realizes.mono {κ μ : Cardinal.{0}} (h : Realizes κ) (hm : ℵ₀ < μ) (hle : μ ≤ κ) :
    Realizes μ := by
  obtain ⟨T, ht, he⟩ := (realizes_iff (hm.trans_le hle)).mp h
  exact (realizes_iff hm).mpr (ht.exists_of_le (hle.trans_eq he.symm))

/-- A closed discrete subset can be as large as κ in a separable pseudonormal
Fréchet–Urysohn Hausdorff space exactly when a λ-set of size κ exists. -/
theorem closedDiscrete_iff (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X) (E : Set X),
      T2Space X ∧ FrechetUrysohnSpace X ∧ SeparableSpace X ∧ PseudonormalSpace X ∧
      IsClosed E ∧ IsDiscrete E ∧ κ ≤ #E) ↔
    ∃ T : Set Bits, LambdaSet T ∧ #T = κ := by
  constructor
  · rintro ⟨X, t, E, h2, hf, hs, hp, hc, hd, hκ⟩
    obtain ⟨T, ht, he⟩ := exists_lambdaSet hc hd
    exact ht.exists_of_le (hκ.trans_eq he.symm)
  rintro ⟨T, ht, rfl⟩
  let A := branches T
  have := A.t2Space
  exact ⟨A.Space, inferInstance, range A.tip, A.t2Space, inferInstance,
    ⟨range A.pt, countable_range _, A.dense⟩, (branches.pseudonormalSpace_iff T).mpr ht,
    A.closed_discrete.1, A.closed_discrete.2, (mk_range_eq A.tip A.injective_tip).ge⟩

end TopologyByExample.PsiPartitions
