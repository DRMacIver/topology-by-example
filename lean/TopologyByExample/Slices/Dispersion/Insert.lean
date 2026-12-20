/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Ground
public import TopologyByExample.Slices.Dispersion.InsertArcs
public import TopologyByExample.Slices.Dispersion.InsertBases
public import TopologyByExample.Slices.Dispersion.InsertCover
public import TopologyByExample.Slices.Dispersion.ReplaceHomotopy
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Removing the last possible cut by replacing a marked point

The inserted space must have a Gδ point so that the operation can be repeated.
A noncompact insertion destroys strong paracompactness, and a compact insertion
preserves it. There are no restrictions on the Baire or π-weight signs of the
inserted space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy Replacement

/-- Data on the new fibre, including a point for the next replacement.
Here the sign s records compactness of the fibre. -/
structure Fibre (Y : Type) [TopologicalSpace Y] (a z l s c w A : Prop) : Prop where
  /-- Deleting a single representative still leaves one. -/
  many : Nontrivial Y
  /-- The inserted space has closed points. -/
  t1 : T1Space Y
  /-- A possible site for a second replacement. -/
  site : ∃ y : Y, IsGδ ({y} : Set Y)
  /-- The fibre contributes no extra homotopy. -/
  contract : ContractibleSpace Y
  /-- For the arc-connected fillings we require fixed points. The only other
  filling is used exclusively when a fixed-point-free map is already available. -/
  fixed : A → FixedPointProperty Y
  /-- Convergence sign. -/
  alpha : AlphaOne Y ↔ a
  /-- Countable dimension sign. -/
  dimension : CountableDimensionalSpace Y ↔ z
  /-- Local arcs. -/
  localArcs : LocallyArcConnectedSpace Y ↔ l
  /-- Compactness decides strong paracompactness over a strongly paracompact base. -/
  compact : CompactSpace Y ↔ s
  /-- Subparacompactness sign. -/
  cover : SubparacompactSpace Y ↔ c
  /-- Weight sign. -/
  weight : WeightAtMostContinuum Y ↔ w
  /-- Global arcs. -/
  arcs : ArcConnectedSpace Y ↔ A

variable {X : Type} [TopologicalSpace X] {x : X}
  {a b z p g l m s c t h w A F a' z' l' s' c' w' A' : Prop}

namespace Replacement

/-- The full fibre is Gδ and its prescribed Gδ point stays Gδ. -/
theorem site_mk {P : X → Type} [∀ b, TopologicalSpace (P b)] [T1Space X]
    (hx : IsGδ ({x} : Set X)) {y : P x} (hy : IsGδ ({y} : Set (P x))) :
    IsGδ ({mk x y} : Set (Replacement P)) := by
  obtain ⟨V, hV, he⟩ := hy.eq_iInter_nat
  let W (n : ℕ) : Set (Replacement P) := mk x '' V n ∪ base ⁻¹' {x}ᶜ
  have e : ({mk x y} : Set (Replacement P)) = base ⁻¹' {x} ∩ ⋂ n, W n := by
    ext ⟨b, u⟩
    by_cases h : b = x
    · subst b
      have eq : (∀ i, u ∈ V i) ↔ u = y := by rw [← mem_iInter, ← he]; rfl
      simp [W, eq]
    · have hn : mk b u ≠ mk x y := fun e ↦ h (congrArg base e)
      simp [hn, h]
  rw [e]
  exact (hx.preimage continuous_base).inter
    (IsGδ.iInter_of_isOpen fun n ↦ extend_open (hV n))

private theorem strong_sign {P : X → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    (outside : ∀ b, b ≠ x → Subsingleton (P b)) (hb : StronglyParacompactSpace X ↔ s)
    (hk : CompactSpace (P x) ↔ s') :
    StronglyParacompactSpace (Replacement P) ↔ s ∧ s' := by
  have hn : ¬IsOpen ({x} : Set X) := by
    intro he
    obtain ⟨u, hu⟩ := exists_ne x
    have heq := (isClopen_iff.mp ⟨isClosed_singleton, he⟩).resolve_left
      (singleton_nonempty x).ne_empty
    exact hu (heq.symm.subset (mem_univ u))
  exact ⟨fun h ↦ ⟨hb.mp (strong_base h), hk.mp (compact_fibre_of_strong x hn h)⟩,
    fun h ↦ (strong_iff x outside (hk.mpr h.2)).mpr (hb.mpr h.1)⟩

end Replacement

private theorem insert_family {P : X → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] [∀ b, T1Space (P b)] [∀ b, ContractibleSpace (P b)]
    (outside : ∀ b, b ≠ x → Subsingleton (P b))
    (u : Ground x a b z p g l m s c t h w A F)
    (v : Fibre (P x) a' z' l' s' c' w' A') (ok : F → A') :
    Whole (a ∧ a') b (z ∧ z') p g (l ∧ l') m (s ∧ s') (c ∧ c') t h (w ∧ w') (A ∧ A') F := by
  have := u.t1
  have := u.infinite
  obtain ⟨hu, -, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, hf⟩ := u.part
  obtain ⟨y, hy⟩ := v.site
  let e := Replacement.homotopyEquiv P
  have hp' : PreconnectedSpace (Replacement P) := by
    constructor
    apply preconnected_of_image
    · rw [image_univ, quotient_base.surjective.range_eq]
      exact isPreconnected_univ
    · rw [image_univ, quotient_base.surjective.range_eq]
      exact nontrivial_univ
  have hn : ¬HasCutPoint (Replacement P) := by
    apply no_cut
    intro z he
    exact u.away z fun h ↦ (not_subsingleton_iff_nontrivial.mpr v.many) (h ▸ he)
  have hfix (hF : F) (z : X) : FixedPointProperty (P z) := by
    by_cases h : z = x
    · subst z
      exact v.fixed (ok hF)
    · exact ⟨fun _ _ ↦ ⟨Classical.ofNonempty, (outside z h).elim _ _⟩⟩
  have hsem : SemiContractible (Replacement P) ↔ SemiContractible X :=
    ⟨semiContractible_of_homotopyEquiv e.symm, semiContractible_of_homotopyEquiv e⟩
  refine ⟨Replacement P, inferInstance, mk x y,
    ⟨?_, inferInstance, site_mk u.site hy, fun z _ ↦ puncture hn z,
      (local_arc_insert_iff x outside).trans (and_congr u.localArcs v.localArcs),
      (arc_insert_iff x outside).trans (and_congr u.arcs v.arcs)⟩, hn⟩
  exact ⟨hp', ⟨mk x y, isClosed_singleton⟩,
    (Replacement.alpha_iff x outside).trans (and_congr ha v.alpha), baire_iff.trans hb,
    (countableDimensional_iff x outside).trans (and_congr hz v.dimension), pi_iff.trans hp,
    (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).trans hg,
    iff_false_intro (no_dispersion_of_embedding
      (embedding_select (fun b ↦ Classical.choice (inferInstance : Nonempty (P b)))) hd.mp),
    hsem.trans hm, strong_sign outside hs v.compact,
    (subpara_iff x u.site outside).trans (and_congr hc v.cover),
    (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans ht,
    (trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans hh,
    (Replacement.weight_iff x outside).trans (and_congr hw v.weight),
    ⟨fun h ↦ hf.mp ⟨fun f h' ↦ by
      let r := fun b ↦ Classical.choice (inferInstance : Nonempty (P b))
      obtain ⟨z, hz⟩ := h.out (select r ∘ f ∘ base)
        ((continuous_select r).comp (h'.comp continuous_base))
      exact ⟨z.base, congrArg base hz⟩⟩,
      fun h ↦ (fixedPoint_iff (hfix h)).mpr (hf.mpr h)⟩⟩

/-- Availability of an inserted space. -/
def Filling (a z l s c w A : Prop) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), Fibre Y a z l s c w A

/-- Replace the marked point alone. -/
theorem Ground.insert (u : Ground x a b z p g l m s c t h w A F)
    (v : Filling a' z' l' s' c' w' A') (ok : F → A') :
    Whole (a ∧ a') b (z ∧ z') p g (l ∧ l') m (s ∧ s') (c ∧ c') t h (w ∧ w') (A ∧ A') F := by
  classical
  obtain ⟨Y, top, hv⟩ := v
  let P (b : X) : TopCat.{0} := if b = x then TopCat.of Y else TopCat.of Unit
  have h₁ : P x = TopCat.of Y := ite_eq_left rfl
  have h₂ (b : X) (h : b ≠ x) : P b = TopCat.of Unit := ite_eq_right h
  have : ∀ b, T1Space (P b) := by
    intro b
    by_cases e : b = x
    · rw [e, h₁]
      exact hv.t1
    · rw [h₂ b e]
      exact inferInstanceAs (T1Space Unit)
  have : ∀ b, ContractibleSpace (P b) := by
    intro b
    by_cases e : b = x
    · rw [e, h₁]
      exact hv.contract
    · rw [h₂ b e]
      exact inferInstanceAs (ContractibleSpace Unit)
  refine insert_family (P := fun b ↦ P b) ?_ u ?_ ok
  · intro b h
    rw [h₂ b h]
    exact inferInstanceAs (Subsingleton Unit)
  · rw [h₁]
    exact hv

/-- Remove all possible cuts in the assembled space. -/
theorem Ready.insert (u : Ready a b z p g l m s c t h w A F)
    (v : Filling a' z' l' s' c' w' A') (ok : F → A') :
    Whole (a ∧ a') b (z ∧ z') p g (l ∧ l') m (s ∧ s') (c ∧ c') t h (w ∧ w') (A ∧ A') F := by
  obtain ⟨X, top, x, hu, -⟩ := u
  exact hu.insert v ok

/-- Further replacements are possible at the new marked point. -/
theorem Whole.insert (u : Whole a b z p g l m s c t h w A F)
    (v : Filling a' z' l' s' c' w' A') (ok : F → A') :
    Whole (a ∧ a') b (z ∧ z') p g (l ∧ l') m (s ∧ s') (c ∧ c') t h (w ∧ w') (A ∧ A') F := by
  obtain ⟨X, top, x, hu, -⟩ := u
  exact hu.insert v ok

end TopologyByExample.Pilot
