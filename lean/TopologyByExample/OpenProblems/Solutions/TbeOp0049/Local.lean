/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Compression

/-!
# Compressing chains using finite rank on local homology

Over a field, choose linear lifts of boundaries, projecting all chains to cycles up
to chain homotopy. A second linear selection replaces each cycle by a homologous
one in a fixed finite span. Both choices are made separately for each degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set

variable {R X : Type} [Field R] [TopologicalSpace X]

/-- A concrete singular cycle, using ordinary homology in degree zero. -/
def Cycle : {n : ℕ} → ConcreteChain R X n → Prop
  | 0, _ => True
  | n + 1, c => concreteBoundary R X n c = 0

/-- Finite total rank of homology images, expressed by representatives on finitely many
simplices. Every cycle in `U` is homologous in `V` to one supported on this fixed set. -/
def LocalFiniteRank (R X : Type) [Field R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V →
    ∃ S : Set (Σ n, Sim X n), S.Finite ∧ ∀ n (c : ConcreteChain R X n),
      Within U c → Cycle c → ∃ b : ConcreteChain R X (n + 1), Within V b ∧
        OnBasis (fun s ↦ Sigma.mk n s ∈ S) (c + concreteBoundary R X n b)

/-- A linear relation over a field admits a linear selection on its whole domain.
Extend the selection linearly to the ambient vector space. -/
private theorem select_linear {E F : Type} [AddCommGroup E] [Module R E]
    [AddCommGroup F] [Module R F] (P : E → F → Prop) (h0 : P 0 0)
    (ha : ∀ x y z w, P x y → P z w → P (x + z) (y + w))
    (hm : ∀ (r : R) x y, P x y → P (r • x) (r • y)) :
    ∃ a : E →ₗ[R] F, ∀ x, (∃ y, P x y) → P x (a x) := by
  let L : Submodule R (E × F) :=
    { carrier := {z | P z.1 z.2}
      zero_mem' := h0
      add_mem' := fun h h' ↦ ha _ _ _ _ h h'
      smul_mem' := fun r _ h ↦ hm r _ _ h }
  let p := (LinearMap.fst R E F).domRestrict L
  obtain ⟨g, hg⟩ := p.rangeRestrict.exists_rightInverse_of_surjective p.range_rangeRestrict
  obtain ⟨a, he⟩ := (((LinearMap.snd R E F).domRestrict L).comp g).exists_extend
  refine ⟨a, fun x ⟨y, hxy⟩ ↦ ?_⟩
  let u : p.range := ⟨x, LinearMap.mem_range.mpr ⟨⟨(x, y), hxy⟩, rfl⟩⟩
  have hx : (g u).val.1 = x := congrArg Subtype.val (LinearMap.congr_fun hg u)
  have hy : a x = (g u).val.2 := LinearMap.congr_fun he u
  rw [hy, ← hx]
  exact (g u).property

/-- Lift negatives of all boundaries in `U` linearly. -/
private theorem exists_lift (R : Type) [Field R] (U : Set X) :
    ∃ Q : Hom R X, (∀ n c, Within U (Q n c)) ∧
      ∀ n (c : ConcreteChain R X (n + 1)), Within U c →
        concreteBoundary R X n (Q n (concreteBoundary R X n c)) = -concreteBoundary R X n c := by
  have h (n : ℕ) :
      ∃ q : ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1),
        (∀ c, Within U (q c)) ∧ ∀ c, Within U c →
          concreteBoundary R X n (q (concreteBoundary R X n c)) = -concreteBoundary R X n c := by
    let L : Submodule R (ConcreteChain R X (n + 1)) :=
      { carrier := {c | Within U c}
        zero_mem' := fun _ h ↦ by simp at h
        add_mem' := fun h h' ↦ OnBasis.add h h'
        smul_mem' := fun r _ h ↦ OnBasis.smul r h }
    obtain ⟨a, ha⟩ := select_linear (R := R)
      (fun x (y : L) ↦ concreteBoundary R X n y.val = x)
      (by simp) (fun _ _ _ _ h h' ↦ by simp [h, h']) (fun _ _ _ h ↦ by simp [h])
    refine ⟨(-(L.subtype.comp a)), ?_, ?_⟩
    · intro c
      simpa [Within] using (OnBasis.smul (-1 : R) (show Within U (a c).val from (a c).property))
    · intro c hc
      have h' := ha (concreteBoundary R X n c) ⟨⟨c, hc⟩, rfl⟩
      simpa using congrArg Neg.neg h'
  choose Q hQ using h
  exact ⟨Q, fun n ↦ (hQ n).1, fun n ↦ (hQ n).2⟩

/-- A chain homotopy correction of the identity is a chain map. -/
private theorem corrected_comm (Q : Hom R X) (n : ℕ) :
    (concreteBoundary R X n).comp (corrected Q (n + 1)) =
      (corrected Q n).comp (concreteBoundary R X n) := by
  cases n <;>
    simp only [corrected, LinearMap.comp_add, LinearMap.add_comp, LinearMap.id_comp,
      LinearMap.comp_id, ← LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary,
      LinearMap.zero_comp, add_zero]
  simp only [LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary,
    LinearMap.comp_zero, add_zero]

private theorem exists_projection (R : Type) [Field R] (U : Set X) :
    ∃ Q : Hom R X, (∀ n c, Within U (Q n c)) ∧
      ∀ n (c : ConcreteChain R X n), Within U c →
        Within U (corrected Q n c) ∧ Cycle (corrected Q n c) := by
  obtain ⟨Q, hQ, hq⟩ := exists_lift R U
  refine ⟨Q, hQ, ?_⟩
  intro n c hc
  cases n with
  | zero => exact ⟨OnBasis.add hc (hQ _ _).boundary, trivial⟩
  | succ n =>
    refine ⟨OnBasis.add (OnBasis.add hc (hQ _ _).boundary) (hQ _ _), ?_⟩
    simp only [Cycle, corrected, LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply,
      map_add, hq n c hc]
    have he := LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n) (Q (n + 1) c)
    simp only [LinearMap.comp_apply, LinearMap.zero_apply] at he
    rw [he, add_zero, add_neg_cancel]

/-- Compose the two corrections. On a chain supported in `U`, the corrected boundary
is zero because the first correction takes values in cycles. -/
private theorem corrected_comp (Q H : Hom R X) (n : ℕ) (c : ConcreteChain R X n)
    (h : Cycle (corrected Q n c)) :
    corrected (fun k ↦ Q k + (H k).comp (corrected Q k)) n c =
      corrected Q n c + concreteBoundary R X n (H n (corrected Q n c)) := by
  cases n with
  | zero =>
    simp only [corrected, LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply, map_add]
    abel
  | succ n =>
    have he := LinearMap.congr_fun (corrected_comm Q n) c
    have he' : corrected Q n (concreteBoundary R X n c) = 0 := he.symm.trans h
    rw [corrected]
    simp only [LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply, map_add, he',
      map_zero]
    rw [corrected]
    simp only [LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply]
    abel

/-- Local finite total rank on cycles over a field gives local chain compressions. -/
theorem localCompression_of_localFiniteRank (h : LocalFiniteRank R X) :
    LocalCompression R X := by
  intro U V hu hv huv
  obtain ⟨S, hs, hrep⟩ := h U V hu hv huv
  obtain ⟨Q, hQ, hp⟩ := exists_projection R U
  have hsel (n : ℕ) : ∃ a : ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1),
      ∀ c, Within U c → Cycle c →
        Within V (a c) ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S)
          (c + concreteBoundary R X n (a c)) := by
    let P := fun (c : ConcreteChain R X n) (b : ConcreteChain R X (n + 1)) ↦
      Within V b ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S) (c + concreteBoundary R X n b)
    have h0 : P 0 0 := by simp [P, Within, OnBasis]
    have hsum (x y z w) (hx : P x y) (hz : P z w) : P (x + z) (y + w) := by
      refine ⟨OnBasis.add hx.1 hz.1, ?_⟩
      rw [map_add, add_add_add_comm]
      exact hx.2.add hz.2
    have hsmul (r : R) (x y) (hx : P x y) : P (r • x) (r • y) := by
      refine ⟨OnBasis.smul r hx.1, ?_⟩
      rw [map_smul, ← smul_add]
      exact hx.2.smul r
    obtain ⟨a, ha⟩ := select_linear P h0 hsum hsmul
    exact ⟨a, fun c hc hcy ↦ ha c (hrep n c hc hcy)⟩
  choose H hH using hsel
  refine ⟨fun k ↦ Q k + (H k).comp (corrected Q k), S, hs, ?_⟩
  intro n c hc
  obtain ⟨hd, hcy⟩ := hp n c hc
  obtain ⟨hsupp, hfin⟩ := hH n _ hd hcy
  rw [corrected_comp Q H n c hcy]
  exact ⟨OnBasis.add (fun s hs' ↦ (hQ n c s hs').trans (subset_closure.trans huv)) hsupp,
    hfin⟩

/-- Passing from local homology to controlled finite chain maps. -/
theorem chainApproximation_of_localFiniteRank [CompactSpace X] [T2Space X]
    (h : LocalFiniteRank R X) : ChainApproximation R X :=
  chainApproximation_of_localCompression (localCompression_of_localFiniteRank h)

end TopologyByExample.OpenProblems.Schauder
