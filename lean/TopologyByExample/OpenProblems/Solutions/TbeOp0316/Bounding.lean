/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Continuum

/-!
# Bounding small continua by one compact set

We use the maximal product argument of Banakh and Zdomskyy, §3 of their paper on
finite-dimensional groups. The map on the product need only separate opposite faces.
Repeating the argument with second-countable factors gives a bound whose nonidentity
part is σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- No product of `n + 1` continua maps into the space separating all opposite marked faces. -/
def ExcludesProducts (n : ℕ) (G : Type) [TopologicalSpace G] : Prop :=
  ∀ {X : Fin (n + 1) → Type} [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)]
    (a b : ∀ i, X i) (F : (∀ i, X i) → G), Continuous F →
    (∀ (i : Fin (n + 1)) (x y : ∀ j, X j), x i = a i → y i = b i → F x ≠ F y) → False

/-- Restrict to the compact range so a bound on compact subsets suffices. -/
theorem excludesProducts_of_coveringDimLe {G : Type} [TopologicalSpace G] [T2Space G]
    {n : ℕ} (h : CoveringDimLe n G) : ExcludesProducts n G := by
  intro X _ _ _ _ a b F hf hsep
  have hr := TbeOp1242.coveringDimLe_subspace_of_isClosed h (isCompact_range hf).isClosed
  exact no_product hr a b _ hf.rangeFactorization fun i x y hx hy he ↦
    hsep i x y hx hy (congrArg Subtype.val he)

private structure Factor (small : Prop) where
  space : Type
  [top : TopologicalSpace space]
  [t2 : T2Space space]
  [compact : CompactSpace space]
  [connected : ConnectedSpace space]
  countable : small → SecondCountableTopology space

attribute [local instance] Factor.top Factor.t2 Factor.compact Factor.connected

private structure Box (small : Prop) (G : Type) [TopologicalSpace G] (r : ℕ) where
  X : Fin r → Factor small
  a : ∀ i, (X i).space
  b : ∀ i, (X i).space
  f : (∀ i, (X i).space) → G
  cont : Continuous f
  sep : ∀ (i : Fin r) (x y : ∀ j, (X j).space), x i = a i → y i = b i → f x ≠ f y

variable {small : Prop} {G : Type} [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [T2Space G] {r n : ℕ}

namespace Box

private abbrev domain (b : Box small G r) : Type := ∀ i : Fin r, (b.X i).space

private def diff (B : Box small G r) (p : B.domain × B.domain) : G := (B.f p.1)⁻¹ * B.f p.2

omit [T2Space G] in
private theorem diff_cont (B : Box small G r) : Continuous B.diff :=
  (B.cont.comp continuous_fst).inv.mul (B.cont.comp continuous_snd)

private theorem diff_small (B : Box small G r) (h : small) :
    IsSigmaCompact (range B.diff ∩ {1}ᶜ) := by
  let : ∀ i, SecondCountableTopology (B.X i).space := fun i ↦ (B.X i).countable h
  rw [inter_comm, ← image_preimage_eq_inter_range]
  apply IsSigmaCompact.image B.diff_cont
  let := (isClosed_singleton.isOpen_compl.preimage B.diff_cont
    (t := ({1} : Set G)ᶜ)).locallyCompactSpace
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance

private def face (B : Box small G r) (i : Fin r) : Set (B.domain × B.domain) :=
  {p | p.1 i = B.a i ∧ p.2 i = B.b i}

omit [Group G] [IsTopologicalGroup G] [T2Space G] in
private theorem face_compact (B : Box small G r) (i : Fin r) : IsCompact (B.face i) :=
  ((isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).inter
    (isClosed_eq ((continuous_apply i).comp continuous_snd) continuous_const)).isCompact

private theorem stable (B : Box small G r) :
    ∃ U ∈ 𝓝 (1 : G), ∀ (i : Fin r) (x y : B.domain), x i = B.a i → y i = B.b i →
      ∀ u ∈ U, ∀ v ∈ U, B.f x * u ≠ B.f y * v := by
  let A := ⋃ i, B.diff '' B.face i
  have hA : IsClosed A :=
    (isCompact_iUnion fun i ↦ (B.face_compact i).image B.diff_cont).isClosed
  have ho : (1 : G) ∈ Aᶜ := by
    rintro h
    obtain ⟨i, p, hp, he⟩ := mem_iUnion.mp h
    exact B.sep i p.1 p.2 hp.1 hp.2 (inv_mul_eq_one.mp he)
  have hm : {p : G × G | p.1 * p.2⁻¹ ∈ Aᶜ} ∈ 𝓝 ((1 : G), (1 : G)) :=
    (continuous_fst.mul continuous_snd.inv).continuousAt
      (hA.isOpen_compl.mem_nhds (by simpa using ho))
  obtain ⟨S, hs, T, ht, hst⟩ := mem_nhds_prod_iff.mp hm
  refine ⟨S ∩ T, inter_mem hs ht, fun i x y hx hy u hu v hv he ↦ ?_⟩
  apply hst (show (u,v) ∈ S ×ˢ T from ⟨hu.1, hv.2⟩)
  refine mem_iUnion.mpr ⟨i, (x,y), ⟨hx, hy⟩, ?_⟩
  change (B.f x)⁻¹ * B.f y = u * v⁻¹
  rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, he, mul_inv_cancel_right]

omit [T2Space G] in
private theorem extend (B : Box small G r) (C : Factor small) (a b : C.space) (u : C.space → G)
    (hu : Continuous u) (h0 : u a = 1) (h1 : u b ∉ range B.diff)
    (old : ∀ (i : Fin r) (x y : B.domain), x i = B.a i → y i = B.b i →
      ∀ s t, B.f x * u s ≠ B.f y * u t) :
    Nonempty (Box small G (r + 1)) := by
  let Y : Fin (r + 1) → Factor small := Fin.cons C B.X
  let tail (p : ∀ i, (Y i).space) : B.domain := fun i ↦ p i.succ
  have ht : Continuous tail := continuous_pi fun i ↦ continuous_apply i.succ
  let f (p : ∀ i, (Y i).space) := B.f (tail p) * u (p 0)
  refine ⟨Y, Fin.cons a B.a, Fin.cons b B.b, f,
    (B.cont.comp ht).mul (hu.comp (continuous_apply 0)), ?_⟩
  intro i x y hx hy
  cases i using Fin.cases with
  | zero =>
    change x 0 = a at hx
    change y 0 = b at hy
    change B.f (tail x) * u (x 0) ≠ B.f (tail y) * u (y 0)
    rw [hx, hy, h0, mul_one]
    exact fun he ↦ h1 ⟨(tail y, tail x), inv_mul_eq_iff_eq_mul.mpr he⟩
  | succ j => exact old j (tail x) (tail y) hx hy (x 0) (y 0)

end Box

/-- All sufficiently small continua through the identity lie in one compact set.
With second-countable factors the punctured bound can be chosen σ-compact. -/
theorem compact_bound (small : Prop) (h : ExcludesProducts n G) :
    ∃ U ∈ 𝓝 (1 : G), ∃ D : Set G, IsCompact D ∧ (small → IsSigmaCompact (D ∩ {1}ᶜ)) ∧
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [ConnectedSpace X],
        (small → SecondCountableTopology X) → ∀ (u : X → G), Continuous u →
          ∀ a : X, u a = 1 → range u ⊆ U → range u ⊆ D := by
  classical
  let P (k : ℕ) := Nonempty (Box small G k)
  have h0 : P 0 := by
    exact ⟨Fin.elim0, (fun i ↦ i.elim0), (fun i ↦ i.elim0), fun _ ↦ 1, continuous_const,
      fun i ↦ i.elim0⟩
  have step : ∃ r, P r ∧ ¬ P (r + 1) := by
    let r := Nat.findGreatest P n
    refine ⟨r, Nat.findGreatest_spec (Nat.zero_le n) h0, ?_⟩
    by_cases hr : r < n
    · exact Nat.findGreatest_is_greatest (Nat.lt_succ_self _) hr
    · have heq : r = n := le_antisymm (Nat.findGreatest_le _) (le_of_not_gt hr)
      rw [heq]
      rintro ⟨B⟩
      exact h (X := fun i ↦ (B.X i).space) B.a B.b B.f B.cont B.sep
  obtain ⟨r, ⟨B⟩, hmax⟩ := step
  obtain ⟨U, hU, hsep⟩ := B.stable
  refine ⟨U, hU, range B.diff, isCompact_range B.diff_cont, B.diff_small, ?_⟩
  intro X _ _ _ _ hsc u hu a ha hs
  rintro _ ⟨b, rfl⟩
  by_contra hb
  let C : Factor small := { space := X, countable := hsc }
  exact hmax (B.extend C a b u hu ha hb fun i x y hx hy s t ↦
    hsep i x y hx hy _ (hs ⟨s, rfl⟩) _ (hs ⟨t, rfl⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
