/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoSober.VanDouwen
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.TinyBundle028

/-!
# Proper subspaces of van Douwen's anti-Hausdorff Fréchet space

Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces*, Proposition 3.3,
recall that each proper closed subset is covered by finitely many branch
pieces. Their diagonals are closed. This gives the Hausdorff property on
every non-dense subspace and a KC square on every proper subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.VanDouwen

open MADSlicing

variable {d : LabelledFamily}

/-- A branch piece together with its prescribed limit has closed diagonal
in the ambient square. A point different from the label can be split off. -/
theorem isClosed_diag_piece {A : Set ℕ} (hA : A ∈ d.family) :
    IsClosed (Function.diag '' (insert (d.label A) A : Set (Space d))) := by
  let P := (insert (d.label A) A : Set (Space d))
  have hc : IsClosed P := isClosed_insert_label d hA Subset.rfl
  rw [← closure_subset_iff_isClosed]
  rintro ⟨x, y⟩ h
  have hx : x ∈ P := by
    have sub : Function.diag '' P ⊆ Prod.fst ⁻¹' P := by
      rintro _ ⟨a, ha, rfl⟩
      exact ha
    exact closure_minimal sub (hc.preimage continuous_fst) h
  have step (z : Space d) (hz : z ≠ d.label A) :
      (x ≠ z ∧ y ≠ z) ∨ (x, y) = (z, z) := by
    let Q := (insert (d.label A) (A \ {z}) : Set (Space d))
    have hq : IsClosed Q := isClosed_insert_label d hA sdiff_subset
    have he : z ∉ Q := fun h' ↦ h'.elim hz fun h'' ↦ h''.2 rfl
    have sub : Function.diag '' P ⊆ Q ×ˢ Q ∪ {(z, z)} := by
      rintro _ ⟨a, ha, rfl⟩
      by_cases h' : a = z
      · exact Or.inr (h' ▸ rfl)
      have ha' : a ∈ Q := ha.imp_right fun h'' ↦ ⟨h'', h'⟩
      exact Or.inl ⟨ha', ha'⟩
    have h' := closure_minimal sub ((hq.prod hq).union isClosed_singleton) h
    exact h'.imp_left fun h'' ↦ ⟨fun e ↦ he (e ▸ h''.1), fun e ↦ he (e ▸ h''.2)⟩
  have hxy : x = y := by
    by_cases hx' : x = d.label A
    · by_cases hy' : y = d.label A
      · exact hx'.trans hy'.symm
      exact (Prod.mk.inj ((step y hy').resolve_left fun h ↦ h.2 rfl)).1
    exact (Prod.mk.inj ((step x hx').resolve_left fun h ↦ h.1 rfl)).2.symm
  exact ⟨x, hx, Prod.ext rfl hxy⟩

/-- A non-dense subspace lies in finitely many closed branch pieces. -/
theorem finite_cover_of_not_dense {S : Set (Space d)} (hS : ¬ Dense S) :
    ∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ d.family ∧ S ⊆ hull d F := by
  obtain ⟨x, hx⟩ := not_forall.mp hS
  obtain ⟨F, hf, ha, he⟩ := exists_finite_hull_of_isOpen d isClosed_closure.isOpen_compl hx
  rw [compl_compl] at he
  exact ⟨F, hf, ha, subset_closure.trans he⟩

/-- The diagonal of any non-dense subspace is the restriction of a finite
union of closed diagonals. -/
theorem t2Space_of_not_dense {S : Set (Space d)} (hS : ¬ Dense S) : T2Space S := by
  obtain ⟨F, hf, ha, he⟩ := finite_cover_of_not_dense hS
  have hc : IsClosed (Function.diag '' hull d F) := by
    unfold hull
    simp only [image_iUnion]
    exact hf.isClosed_biUnion fun _ h ↦ isClosed_diag_piece (ha h)
  let f : S × S → Space d × Space d := Prod.map Subtype.val Subtype.val
  have hd : diagonal S = f ⁻¹' (Function.diag '' hull d F) := by
    ext ⟨x, y⟩
    constructor
    · intro e
      change x = y at e
      subst y
      exact ⟨x, he x.property, rfl⟩
    · rintro ⟨z, _, hz⟩
      exact Subtype.ext ((congrArg Prod.fst hz).symm.trans (congrArg Prod.snd hz))
  rw [t2_iff_isClosed_diagonal, hd]
  exact hc.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

/-- Every proper subspace has KC square, since each of its compact subsets
is closed and non-dense in the original space. -/
theorem kcSquare_of_ne_univ {S : Set (Space d)} (hS : S ≠ univ) : KCSquare S := by
  have := OpenProblems.Solutions.CoSober.VanDouwen.kcSpace d
  apply kcSquare_iff.mpr
  intro K hK
  have hc : IsClosed (Subtype.val '' K) :=
    KCSpace.isClosed_of_isCompact _ (hK.image continuous_subtypeVal)
  have hn : ¬ Dense (Subtype.val '' K) := by
    intro he
    have h := he.closure_eq
    rw [hc.closure_eq] at h
    exact hS (eq_univ_of_forall fun x ↦ by
      obtain ⟨y, _, rfl⟩ := (show x ∈ Subtype.val '' K from h.symm ▸ mem_univ x)
      exact y.property)
  have := t2Space_of_not_dense hn
  refine ⟨?_, (IsEmbedding.subtypeVal.homeomorphImage K).isEmbedding.t2Space⟩
  have hh := hc.preimage (continuous_subtypeVal : Continuous (Subtype.val : S → Space d))
  rwa [preimage_image_eq _ Subtype.val_injective] at hh

/-- Every dense subspace is hyperconnected. -/
theorem hyperconnected_of_dense {S : Set (Space d)} (hS : Dense S) :
    PreirreducibleSpace S := by
  apply Subtype.preirreducibleSpace
  rw [← isPreirreducible_iff_closure, hS.closure_eq]
  exact PreirreducibleSpace.isPreirreducible_univ

/-- Dense subspaces of the infinite T₁ space are infinite. -/
theorem infinite_of_dense {S : Set (Space d)} (hS : Dense S) : Infinite S := by
  rw [Set.infinite_coe_iff]
  intro hf
  have he := hS.closure_eq
  rw [hf.isClosed.closure_eq] at he
  exact infinite_univ (he ▸ hf)

/-- The irreducible closed whole subspace has no generic point. -/
theorem not_sober_of_dense {S : Set (Space d)} (hS : Dense S) : ¬ SoberSpace S := by
  have := hyperconnected_of_dense hS
  have := infinite_of_dense hS
  intro hs
  exact not_subsingleton S subsingleton_of_hyperconnected_t1_sober

/-- Delete the natural point zero in the canonical labelled example. -/
def punctured : Set (Space labelledFamily) := ({(0 : ℕ)} : Set (Space labelledFamily))ᶜ

/-- The deleted point makes the subspace proper. -/
theorem punctured_ne_univ : punctured ≠ univ := fun h ↦
  (show (0 : ℕ) ∈ punctured from h.symm ▸ mem_univ _) rfl

/-- A nonempty open set in the original hyperconnected space is dense. -/
theorem dense_punctured : Dense punctured :=
  isClosed_singleton.isOpen_compl.dense ⟨(1 : ℕ), Nat.one_ne_zero⟩

end TopologyByExample.VanDouwen
