/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionCodes

/-!
# Lindelöf `Σ`-structures on second function spaces

Let `T` be a space with a system of retractions, and suppose that both `T` and `C_p(T)` have
structures of Lindelöf `Σ`-spaces compatible with the retractions. If each continuous function on
`C_p(T)` is fixed by some map of the induced system, then `C_p(C_p(T))` has a compatible structure
of a Lindelöf `Σ`-space as well.

If `T` is the image of a closed subset `F` of `A × M`, then `C_p(C_p(T))` is the image of a closed
subset of the product of `A ^ ℕ` with the second countable space `M ^ ℕ × E`, where `E` is a space
of codes. A pair of a sequence `s` in `F` and a code is mapped to the function on `C_p(T)` whose
value at `f` is determined by the code and the values of `f` at the images of the members of `s`.

That `C_p(C_p(T))` is a Lindelöf `Σ`-space if `T` and `C_p(T)` are such spaces is due to
O. G. Okunev, *On Lindelöf `Σ`-spaces of continuous functions in the pointwise topology*, Topology
Appl. 49 (1993), 149–166. The proof here is a direct one for the case considered.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

/-- A compatible structure may be given by a closed embedding into the product. -/
theorem nonempty_sigma {T : Type} [TopologicalSpace T] {r : OmegaOne → T → T} {A M Q : Type}
    [TopologicalSpace A] [TopologicalSpace M] [CompactSpace A] [SecondCountableTopology M]
    [TopologicalSpace Q] {i : Q → A × M} (hi : IsClosedEmbedding i) {p : Q → T} (hp : Continuous p)
    (hps : Surjective p) (hinv : ∀ ξ q, ∃ q', (i q').2 = (i q).2 ∧ p q' = r ξ (p q)) :
    Nonempty (Sigma r) := by
  let e := hi.isEmbedding.toHomeomorph
  have he (q : Q) : (e q).val = i q := rfl
  refine ⟨⟨A, M, inferInstance, inferInstance, inferInstance, inferInstance, range i, p ∘ e.symm,
    hi.isClosed_range, hp.comp e.symm.continuous, hps.comp e.symm.surjective, fun ξ q ↦ ?_⟩⟩
  obtain ⟨q, rfl⟩ := e.surjective q
  obtain ⟨q', h, h'⟩ := hinv ξ q
  exact ⟨e q', h, by simpa using h'⟩

variable {T : Type} [TopologicalSpace T]

/-- **Second function spaces.** Compatible structures of Lindelöf `Σ`-spaces on a space and on its
function space give one on the second function space. -/
theorem IsSystem.nonempty_sigma_dual_dual [Nonempty T] {r : OmegaOne → T → T} (h : IsSystem r)
    (S : Sigma r) {N : ℕ → Set (CpSpace T)} (hN : IsFamily (RetractionSystem.dual r h.continuous) N)
    (hfix : ∀ φ, ∃ ξ, RetractionSystem.dual _ h.dual.continuous ξ φ = φ) :
    Nonempty (Sigma (RetractionSystem.dual _ h.dual.continuous)) := by
  obtain ⟨A, M, _, _, _, _, F, p, hF, hp, hps, hinv⟩ := S
  obtain ⟨G, W, hG, hW, hGW, hb⟩ := exists_pairs (ℕ → ℝ)
  let X (s : ℕ → F) (f : CpSpace T) : ℕ → ℝ := fun l ↦ f.val (p (s l))
  have hXs (f) : Continuous fun s ↦ X s f :=
    continuous_pi fun l ↦ f.property.comp (hp.comp (continuous_apply l))
  have hXf (s) : Continuous (X s) := continuous_pi fun l ↦ continuous_eval _
  let C : Type := {e : Patches → Bool // IsComplete N e}
  have hC : SecondCountableTopology C := IsEmbedding.subtypeVal.secondCountableTopology
  let P (q : (ℕ → F) × C) : Prop := IsCovered G N (X q.1) q.2.val ∧
    ∀ f v m v' m', Active W q.2.val (X q.1 f) v m → Active W q.2.val (X q.1 f) v' m' →
      |(v : ℝ) - v'| ≤ 1 / (m + 1) + 1 / (m' + 1)
  let Q : Type := {q // P q}
  have hgood (q : Q) (f) : IsGood W q.val.2.val (X q.val.1 f) :=
    q.val.2.property.isGood hGW q.property.1 (q.property.2 f)
  have hcode (z : Patches) : Continuous fun q : (ℕ → F) × C ↦ q.2.val z :=
    (continuous_apply z).comp (continuous_subtypeVal.comp continuous_snd)
  have hfalse (z : Patches) : IsClosed {q : (ℕ → F) × C | ¬ q.2.val z = true} :=
    ((isOpen_discrete ({true} : Set Bool)).preimage (hcode z)).isClosed_compl
  have hPc : IsClosed {q | P q} := by
    rw [show {q | P q} = {q | IsCovered G N (X q.1) q.2.val} ∩ {q | ∀ f v m v' m',
      Active W q.2.val (X q.1 f) v m → Active W q.2.val (X q.1 f) v' m' →
        |(v : ℝ) - v'| ≤ 1 / (m + 1) + 1 / (m' + 1)} from rfl]
    refine IsClosed.inter ?_ ?_
    · have h1 : {q : (ℕ → F) × C | IsCovered G N (X q.1) q.2.val} =
          ⋂ z, ({q | ¬ q.2.val z = true} ∪ ⋂ f ∈ N z.1, ⋃ c ∈ z.2, {q | X q.1 f ∈ G c.1}) := by
        ext q
        simp only [IsCovered, mem_ofPred_eq, mem_iInter, mem_union, mem_iUnion, exists_prop,
          imp_iff_not_or]
      change IsClosed {q : (ℕ → F) × C | IsCovered G N (X q.1) q.2.val}
      rw [h1]
      exact isClosed_iInter fun z ↦ (hfalse z).union (isClosed_biInter fun f _ ↦
        z.2.finite_toSet.isClosed_biUnion fun c _ ↦
          (hG c.1).preimage ((hXs f).comp continuous_fst))
    · have hact (f : CpSpace T) (v : ℚ) (m : ℕ) :
          IsOpen {q : (ℕ → F) × C | Active W q.2.val (X q.1 f) v m} := by
        have h1 : {q : (ℕ → F) × C | Active W q.2.val (X q.1 f) v m} =
            ⋃ z, ({q | q.2.val z = true} ∩
              ⋃ k, ⋃ (_ : (k, v, m) ∈ z.2), {q | X q.1 f ∈ W k}) := by
          ext q
          simp only [Active, mem_ofPred_eq, mem_iUnion, mem_inter_iff, exists_prop]
        rw [h1]
        exact isOpen_iUnion fun z ↦ ((isOpen_discrete {true}).preimage (hcode z)).inter
          (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
            (hW k).preimage ((hXs f).comp continuous_fst))
      change IsClosed {q : (ℕ → F) × C | ∀ f v m v' m', Active W q.2.val (X q.1 f) v m →
        Active W q.2.val (X q.1 f) v' m' → |(v : ℝ) - v'| ≤ 1 / (m + 1) + 1 / (m' + 1)}
      simp only [ofPred_forall]
      exact isClosed_iInter fun f ↦ isClosed_iInter fun v ↦ isClosed_iInter fun m ↦
        isClosed_iInter fun v' ↦ isClosed_iInter fun m' ↦
          isClosed_imp (hact f v m) (isClosed_imp (hact f v' m') isClosed_const)
  let i (q : Q) : (ℕ → A) × ((ℕ → M) × C) :=
    (fun l ↦ (q.val.1 l).val.1, fun l ↦ (q.val.1 l).val.2, q.val.2)
  let u : ((ℕ → A × M) × C) ≃ₜ (ℕ → A) × ((ℕ → M) × C) :=
    { toFun := fun q ↦ (fun l ↦ (q.1 l).1, fun l ↦ (q.1 l).2, q.2)
      invFun := fun q ↦ (fun l ↦ (q.1 l, q.2.1 l), q.2.2)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have hi : IsClosedEmbedding i := by
    have h1 : IsClosedEmbedding (Pi.map fun (_ : ℕ) (q : F) ↦ q.val) :=
      IsClosedEmbedding.piMap fun _ ↦ hF.isClosedEmbedding_subtypeVal
    exact u.isClosedEmbedding.comp ((h1.prodMap IsClosedEmbedding.id).comp
      hPc.isClosedEmbedding_subtypeVal)
  let ψ (q : Q) : CpSpace (CpSpace T) :=
    ⟨fun f ↦ patchValue W q.val.2.val (X q.val.1 f),
      continuous_patchValue hW continuous_const (hXf _) fun f ↦ hgood q f⟩
  have hψ : Continuous ψ := continuous_of_eval fun f ↦ continuous_patchValue hW
    (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
    ((hXs f).comp (continuous_fst.comp continuous_subtypeVal)) fun q ↦ hgood q f
  refine nonempty_sigma hi hψ (fun φ ↦ ?_) fun ξ q ↦ ?_
  · obtain ⟨ξ, hξ⟩ := hfix φ
    obtain ⟨s, hs⟩ := h.exists_coordinates hξ
    choose s' hs' using fun l ↦ hps (s l)
    have hs'' : (fun l ↦ p (s' l)) = s := funext hs'
    obtain ⟨e, he, hec, hev⟩ := exists_code (φ := φ.val) hGW hb (fun f ↦ by
      obtain ⟨C, hC, -, -, hCN⟩ := hN.exists_compact f
      exact ⟨C, hC, hCN⟩) (hXf s') fun f ε hε ↦ by
        subst hs''
        exact hs f ε hε
    exact ⟨⟨(s', ⟨e, he⟩), hec, fun f ↦ (hev f).1.compatible⟩,
      Subtype.ext (funext fun f ↦ (hev f).2)⟩
  · choose s' hs hs' using fun l ↦ hinv ξ (q.val.1 l)
    have hX (f) : X s' f = X q.val.1 (RetractionSystem.dual r h.continuous ξ f) :=
      funext fun l ↦ congrArg f.val (hs' l)
    refine ⟨⟨(s', q.val.2), fun z hz f hf ↦ ?_, fun f ↦ ?_⟩, ?_, ?_⟩
    · rw [hX]
      exact q.property.1 z hz _ (hN.invariant _ ξ hf)
    · change ∀ v m v' m', Active W q.val.2.val (X s' f) v m → _
      rw [hX]
      exact q.property.2 _
    · exact Prod.ext (funext hs) rfl
    · refine Subtype.ext (funext fun f ↦ ?_)
      change patchValue W q.val.2.val (X s' f) = _
      rw [hX]
      rfl

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
