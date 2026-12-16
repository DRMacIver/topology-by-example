/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.MeasureTheory.Function.LpSpace.Indicator
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.Field
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Separation.Regular
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart07
public import TopologyByExample.Theorems.Consolidated.GeneralPart08
public import TopologyByExample.Theorems.Consolidated.GeneralPart09
public import TopologyByExample.Theorems.Consolidated.GeneralPart10
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle12

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart11`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3157/Space.lean
section _Consolidated_001

/-!
# A crowded countably compact space with scattered countable subspaces

Inside the natural-number remainder take the points outside every closure of a countable
dense-in-itself subset of the compactification. Weak P-limits of discrete sequences
in the larger set of such points stay in that set. This is a version of the argument of
Juhász and van Mill.

Support for TBE-OP-3157.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open TopologyByExample.SpecialPoints
open TopologyByExample.OpenProblems.Solutions.HomogeneousED

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private abbrev B := Ultrafilter ℕ

/-- A point outside the closure of every countable dense-in-itself set. -/
def Avoids (x : Ultrafilter ℕ) : Prop :=
  ∀ D : Set (Ultrafilter ℕ), D.Countable → Preperfect D → x ∉ closure D

/-- The free ultrafilters outside every closure of a countable dense-in-itself set. -/
abbrev Space := {x : Ultrafilter ℕ // x ∉ range (pure : ℕ → Ultrafilter ℕ) ∧ Avoids x}

private theorem sep_countable {A D : Set B} (ha : A.Countable) (hd : D.Countable)
    (h₁ : ∀ x ∈ A, x ∉ closure D) (h₂ : ∀ y ∈ D, y ∉ closure A) :
    Disjoint (closure A) (closure D) := by
  let := extremallyDisconnected_ultrafilter ℕ
  rcases A.eq_empty_or_nonempty with rfl | hA
  · simp
  rcases D.eq_empty_or_nonempty with rfl | hD
  · simp
  obtain ⟨a, h⟩ := ha.exists_eq_range hA
  obtain ⟨d, h'⟩ := hd.exists_eq_range hD
  subst A
  subst D
  simpa only [image_univ] using disjoint_closure_image_of_separated
    (a := a) (b := d) (S := univ) (T := univ)
    (fun n _ => by simpa using h₁ _ (mem_range_self n))
    (fun n _ => by simpa using h₂ _ (mem_range_self n))

private theorem ext_inj {d : ℕ → B} (hd : IsDiscreteSeq d) : Injective (Ultrafilter.extend d) := by
  let := extremallyDisconnected_ultrafilter ℕ
  have ht (p : B) : Tendsto d p (𝓝 (Ultrafilter.extend d p)) :=
    ultrafilter_extend_eq_iff.mp rfl
  intro p q he
  apply Ultrafilter.ext
  intro S
  constructor
  · intro hp
    apply mem_of_mem_closure_image hd (ht q)
    rw [← he]
    exact mem_closure_image_of_tendsto (ht p) hp
  · intro hq
    apply mem_of_mem_closure_image hd (ht p)
    rw [he]
    exact mem_closure_image_of_tendsto (ht q) hq

private theorem puncture {D : Set B} (hD : Preperfect D) {x : B} (hx : x ∈ closure D) :
    x ∈ closure (D \ {x}) := by
  by_cases h : x ∈ D
  · apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨y, ⟨hyU, hyD⟩, hne⟩ := preperfect_iff_nhds.mp hD x h U hU
    exact ⟨y, hyU, hyD, hne⟩
  · simpa [sdiff_singleton_eq_self h] using hx

private theorem avoids_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n))
    (p : StoneCechRemainder) (hp : IsWeakPPoint p) : Avoids (Ultrafilter.extend d p.val) := by
  let e := Ultrafilter.extend d
  have he : IsClosedEmbedding e := (continuous_ultrafilter_extend d).isClosedEmbedding (ext_inj hd)
  let f (q : StoneCechRemainder) := e q.val
  have hf : IsEmbedding f := he.isEmbedding.comp IsEmbedding.subtypeVal
  intro D hD hperf hcl
  let S := D \ {f p}
  have hs : S.Countable := hD.mono sdiff_subset
  have hlim : f p ∈ closure S := puncture hperf hcl
  let T := S \ range e
  have hsep : Disjoint (closure (range d)) (closure T) := by
    apply sep_countable (countable_range d) (hs.mono sdiff_subset)
    · rintro _ ⟨n, rfl⟩ hm
      exact ha n D hD hperf (closure_mono (sdiff_subset.trans sdiff_subset) hm)
    · intro y hy hc
      exact hy.2 (closure_minimal (by
        rintro _ ⟨n, rfl⟩
        exact ⟨pure n, ultrafilter_extend_pure d n⟩) he.isClosed_range hc)
  have hin : f p ∈ closure (range d) := by
    simpa using mem_closure_image_of_tendsto
      (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
      (show (univ : Set ℕ) ∈ p.val from univ_mem)
  have hout : f p ∉ closure T := fun hm => Set.disjoint_left.mp hsep hin hm
  have hspl : S ⊆ T ∪ (f '' (f ⁻¹' S)) := by
    intro y hy
    by_cases h : y ∈ range e
    · obtain ⟨q, rfl⟩ := h
      have hfree : q ∉ range (pure : ℕ → B) := by
        rintro ⟨n, rfl⟩
        have hmem : d n ∈ D := by simpa [e] using hy.1
        exact ha n D hD hperf (subset_closure hmem)
      exact Or.inr ⟨⟨q, hfree⟩, hy, rfl⟩
    · exact Or.inl ⟨hy, h⟩
  have hc := closure_mono hspl hlim
  rw [closure_union] at hc
  have hmem : p ∈ closure (f ⁻¹' S) := by
    rw [hf.closure_eq_preimage_closure_image]
    exact hc.resolve_left hout
  exact hp _ (hs.preimage hf.injective) (fun hm => hm.2 rfl) hmem

private theorem singleton_pure (n : ℕ) : IsOpen ({pure n} : Set B) := by
  convert ultrafilter_isOpen_basic ({n} : Set ℕ) using 1
  ext p
  change p = pure n ↔ {n} ∈ p
  constructor
  · rintro rfl
    simp
  · intro h
    obtain ⟨_, rfl, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
    exact he

private theorem avoids_pure (n : ℕ) : Avoids (pure n) := by
  intro D _ hD hcl
  obtain ⟨y, hy, h⟩ := (mem_closure_iff.mp (puncture hD hcl)) _ (singleton_pure n) rfl
  exact h.2 hy

private theorem free_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (p : StoneCechRemainder) :
    Ultrafilter.extend d p.val ∉ range (pure : ℕ → B) := by
  rintro ⟨n, he⟩
  have h := (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
    ((singleton_pure n).mem_nhds he.symm)
  exact StoneCechRemainder.notMem_of_finite p
    ((finite_singleton (pure n)).preimage hd.injective.injOn) h

private def limitPoint {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n)) : Space :=
  ⟨_, free_extend hd weakNonPPoint, avoids_extend hd ha _ weakNonPPoint_isWeakPPoint⟩

/-- Each infinite basic clopen of the compactification contains a point of the chosen space. -/
theorem point_in_basic {A : Set ℕ} (hA : A.Infinite) : ∃ x : Space, A ∈ x.val := by
  let s : ℕ ↪ ℕ := (hA.natEmbedding A).trans (Function.Embedding.subtype _)
  let d (n : ℕ) : B := pure (s n)
  have hd : IsDiscreteSeq d := by
    intro n
    refine ⟨{d n}, (singleton_pure _).mem_nhds rfl, fun m hm => s.injective ?_⟩
    exact Ultrafilter.pure_injective hm
  let x := limitPoint hd (fun n => avoids_pure (s n))
  refine ⟨x, ?_⟩
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_minimal (t := {u : B | A ∈ u}) _ (ultrafilter_isClosed_basic A) hc
  rintro _ ⟨n, rfl⟩
  exact Ultrafilter.mem_pure.mpr (hA.natEmbedding A n).property

instance : Nonempty Space := (point_in_basic (infinite_univ : (univ : Set ℕ).Infinite)).elim
  fun x _ => ⟨x⟩

/-- A basic clopen neighborhood in the chosen space always contains another point. -/
theorem crowded (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro ho
  let u : StoneCechRemainder := ⟨x.val, x.property.1⟩
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : Space → B)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hA, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds (mem_singleton x))
  obtain ⟨v, hv, hne⟩ := StoneCechRemainder.exists_ne_mem_basic u hA
  obtain ⟨T, hTv, hTx⟩ : ∃ T : Set ℕ, T ∈ v.val ∧ T ∉ x.val := by
    by_contra! h
    exact hne (Subtype.ext (Ultrafilter.eq_of_le h).symm)
  have hAT : A ∩ T ∈ v.val := inter_mem hv hTv
  obtain ⟨y, hy⟩ := point_in_basic (fun hf => StoneCechRemainder.notMem_of_finite v hf hAT)
  have hyx : y = x := hs (mem_of_superset hy inter_subset_left)
  exact hTx (hyx ▸ mem_of_superset hy inter_subset_right)

instance : CountablyCompactSpace Space := by
  constructor
  apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
  intro D _ hD
  have hi := hD.image (f := (Subtype.val : Space → B)) Subtype.val_injective.injOn
  obtain ⟨d, hd, hmem⟩ := IsDiscreteSeq.exists_of_infinite hi
  have ha (n : ℕ) : Avoids (d n) := by
    obtain ⟨y, _, he⟩ := hmem n
    exact he ▸ y.property.2
  let x := limitPoint hd ha
  refine ⟨x, mem_univ _, ?_⟩
  rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt,
    IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_mono _ hc
  rintro _ ⟨n, rfl⟩
  obtain ⟨y, hy, he⟩ := hmem n
  refine ⟨y, ⟨hy, ?_⟩, he⟩
  rintro rfl
  exact weakNonPPoint.property ⟨n, ext_inj hd ((ultrafilter_extend_pure d n).trans he.symm)⟩

/-- Countable subspaces of the chosen space are scattered. -/
theorem scattered_countable {D : Set Space} (hD : D.Countable) : TbeOp0635.IsScatteredSet D := by
  intro S hS hne
  by_contra h
  obtain ⟨x, hx⟩ := hne
  let T := (Subtype.val : Space → B) '' S
  apply x.property.2 T ((hD.mono hS).image _) _ (subset_closure ⟨x, hx, rfl⟩)
  apply preperfect_iff_nhds.mpr
  rintro _ ⟨y, hy, rfl⟩ V hV
  obtain ⟨W, hWV, hWo, hyW⟩ := mem_nhds_iff.mp hV
  by_contra! hn
  apply h
  refine ⟨y, hy, Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, ?_⟩
  refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hyW, hy⟩)
  intro z hz
  apply Subtype.ext
  exact hn z.val ⟨hWV hz.1, ⟨z, hz.2, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3157

end
end _Consolidated_001

-- Source: IngramExpansionParity.lean
section _Consolidated_002

/-!
# Old-vertex collisions in the Ingram expansion

We prove the old-vertex part of Hoehn and Maldonado-Garcia, *Combinatorial n-od covers
of graphs* (arXiv:2506.11979), Lemma 7.3 for n = 3. Its eight-edge walks have four
even-position colors. A vertex of the target triod has at most three neighbors. The missing
color defines edge weights whose parity changes along every complete walk, so original
origins and branch vertices have disjoint images.

One of the two internal colors 1 and 3 always gives a straight passage away from the target
hub. At this color, the radial inequality identifies the original leg number on each collision.
Integrating one Boolean indicator per leg along the target tree proves the old-vertex result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Function
open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
namespace TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree.ExpansionParity

private theorem exists_missing (lab : V → ℕ) (u : V) :
    ∃ m : Fin 4, ∀ v, Adj u v → lab v ≠ m.val := by
  by_contra! h
  choose v hv hc using h
  apply no_star_cover (n := 3) (by decide) u v hv
  exact fun i j hij ↦ Fin.ext ((hc i).symm.trans ((congrArg lab hij).trans (hc j)))

private noncomputable def missing (lab : V → ℕ) (u : V) : Fin 4 := (exists_missing lab u).choose

private theorem not_missing (lab : V → ℕ) {u v : V} (h : Adj u v) :
    lab v ≠ (missing lab u).val := (exists_missing lab u).choose_spec v h

private theorem adj_symm {u v : V} : Adj u v → Adj v u := by
  cases u with
  | none => cases v <;> tauto
  | some u =>
    obtain ⟨i, k⟩ := u
    cases v with
    | none => exact id
    | some v =>
      obtain ⟨j, l⟩ := v
      simp only [Adj, eq_comm, or_comm, imp_self]

private noncomputable def halfWeight (lab : V → ℕ) (u v : V) : Bool :=
  decide (lab u = 4 ∧ lab v < (missing lab u).val)

private noncomputable def weight (lab : V → ℕ) (u v : V) : Bool :=
  halfWeight lab u v ^^ halfWeight lab v u

private theorem weight_comm (lab : V → ℕ) (u v : V) :
    weight lab u v = weight lab v u := Bool.xor_comm _ _

private def point (i : Fin 3) : ℕ → V
  | 0 => none
  | k + 1 => some (i, k)

private noncomputable def along (w : V → V → Bool) (i : Fin 3) : ℕ → Bool
  | 0 => false
  | k + 1 => along w i k ^^ w (point i k) (point i (k + 1))

private noncomputable def parity (w : V → V → Bool) : V → Bool
  | none => false
  | some (i, k) => along w i (k + 1)

private theorem parity_point (w : V → V → Bool) (i : Fin 3) (k : ℕ) :
    parity w (point i k) = along w i k := by cases k <;> rfl

private theorem parity_succ (w : V → V → Bool) (i : Fin 3) (k : ℕ) :
    parity w (point i (k + 1)) = (parity w (point i k) ^^ w (point i k) (point i (k + 1))) := by
  simp only [parity_point, along]

private theorem parity_adj (w : V → V → Bool) (symm : ∀ a b, w a b = w b a)
    {u v : V} (h : Adj u v) :
    parity w v = (parity w u ^^ w u v) := by
  have rev (a b : V) (hh : parity w b = (parity w a ^^ w a b)) :
      parity w a = (parity w b ^^ w b a) := by
    rw [symm b a, hh]
    cases parity w a <;> cases w a b <;> rfl
  cases u with
  | none =>
    obtain _ | ⟨j, l⟩ := v
    · exact False.elim h
    · change l = 0 at h
      exact h ▸ parity_succ w j 0
  | some u =>
    obtain ⟨i, k⟩ := u
    cases v with
    | none =>
      change k = 0 at h
      subst k
      exact rev _ _ (parity_succ w i 0)
    | some v =>
      obtain ⟨j, l⟩ := v
      obtain ⟨rfl, hl | hk⟩ := h
      · subst l
        exact parity_succ w i (k + 1)
      · subst k
        exact rev _ _ (parity_succ w i (l + 1))

/-- At an odd vertex, the two incident edge weights have opposite parity exactly when
the successive even colors pass from 3 to 0. -/
private theorem two_steps (lab : V → ℕ) {a o b : V} (hao : Adj a o) (hob : Adj o b)
    {c : Fin 4} (ha : lab a = c.val) (ho : lab o = 4) (hb : lab b = (c.val + 1) % 4) :
    parity (weight lab) b = (parity (weight lab) a ^^ decide (c.val = 3)) := by
  have hm₁ := not_missing lab (adj_symm hao)
  have hm₂ := not_missing lab hob
  rw [ha] at hm₁
  rw [hb] at hm₂
  rw [parity_adj (weight lab) (weight_comm lab) hob, parity_adj (weight lab) (weight_comm lab) hao]
  have hne : (c.val + 1) % 4 ≠ 4 := by omega
  have hne' : c.val ≠ 4 := by omega
  simp only [weight, halfWeight, ha, hb, ho, hne, hne', false_and, decide_false,
    true_and, Bool.false_xor, Bool.xor_false, Bool.xor_assoc]
  have hcalc (m c : Fin 4) (ha : c.val ≠ m.val) (hb : (c.val + 1) % 4 ≠ m.val) :
      (decide (c.val < m.val) ^^ decide ((c.val + 1) % 4 < m.val)) = decide (c.val = 3) := by
    revert ha hb
    fin_cases m <;> fin_cases c <;> decide
  rw [hcalc (missing lab o) c hm₁ hm₂]

/-- Traversing any complete eight-edge wrapping word changes the target parity. -/
private theorem wrapping_flips (lab : V → ℕ) (f : ℕ → V)
    (he : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hc : ∀ k ≤ 8, lab (f k) = color k) :
    parity (weight lab) (f 8) = !(parity (weight lab) (f 0)) := by
  have step (k : Fin 4) : parity (weight lab) (f (2*k.val + 2)) =
      (parity (weight lab) (f (2*k.val)) ^^ decide (k.val = 3)) := by
    apply two_steps (c := k) lab (he _ (by omega)) (he _ (by omega))
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
  have h₀ := step 0
  have h₁ := step 1
  have h₂ := step 2
  have h₃ := step 3
  simp at h₀ h₁ h₂ h₃
  grind



/-- Given all color - compatible eight-edge walks of a connected expansion, the images of
old origin vertices and old nonorigin vertices cannot meet. The two oriented endpoints
of each old edge have opposite roles. -/
theorem old_roles {X E : Type*} (lo hi : E → X) (origin : X → Bool)
    (hlo : ∀ e, origin (lo e) = true) (hhi : ∀ e, origin (hi e) = false)
    (connected : ∀ x y, Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) x y)
    (old : X → V) (f : E → ℕ → V)
    (hstart : ∀ e, f e 0 = old (lo e)) (hend : ∀ e, f e 8 = old (hi e))
    (edge : ∀ e k, k < 8 → Adj (f e k) (f e (k + 1)))
    (collision : ∀ e d p q, p ≤ 8 → q ≤ 8 → f e p = f d q → color p = color q)
    {x y : X} (hxy : old x = old y) : origin x = origin y := by
  classical
  let P (v : V) := ∃ e p, p ≤ 8 ∧ f e p = v
  let lab (v : V) : ℕ := if h : P v then color h.choose_spec.choose else 4
  have hlab (e : E) (k : ℕ) (hk : k ≤ 8) : lab (f e k) = color k := by
    have h : P (f e k) := ⟨e, k, hk, rfl⟩
    simp only [lab, dite_eq_left h]
    exact collision _ _ _ _ h.choose_spec.choose_spec.1 hk h.choose_spec.choose_spec.2
  let g (x : X) := origin x ^^ parity (weight lab) (old x)
  have heq (e : E) : g (lo e) = g (hi e) := by
    have h := wrapping_flips lab (f e) (edge e) (hlab e)
    rw [hstart, hend] at h
    simp [g, hlo, hhi, h]
  have invariant (a b : X) (path : Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) a b) :
      g a = g b := by
    induction path with
    | refl => rfl
    | tail _ hab ih =>
      obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := hab
      · exact ih.trans (heq e)
      · exact ih.trans (heq e).symm
  have h := invariant x y (connected x y)
  change (origin x ^^ parity (weight lab) (old x)) = (origin y ^^ parity (weight lab) (old y)) at h
  rw [hxy] at h
  cases parity (weight lab) (old y) <;> simpa using h



private def outFlag : V → V → Bool
  | some (_, k), some (_, l) => decide (l = k + 1)
  | _, _ => false

private def inward (i : Fin 3) : ℕ → V
  | 0 => none
  | k + 1 => some (i, k)

private theorem either_neighbor {i : Fin 3} {k : ℕ} {v : V} (h : Adj (some (i, k)) v) :
    (outFlag (some (i, k)) v = true ∧ v = some (i, k + 1)) ∨
      (outFlag (some (i, k)) v = false ∧ v = inward i k) := by
  cases v with
  | none =>
    change k = 0 at h
    subst k
    exact Or.inr ⟨rfl, rfl⟩
  | some v =>
    obtain ⟨j, l⟩ := v
    obtain ⟨rfl, he|he⟩ := h
    · subst l
      exact Or.inl ⟨by simp [outFlag], rfl⟩
    · subst k
      exact Or.inr ⟨by simp [outFlag]; omega, rfl⟩

private theorem outFlag_inj {v x y : V} (h : v ≠ none) (hx : Adj v x) (hy : Adj v y)
    (heq : outFlag v x = outFlag v y) : x = y := by
  obtain _ | ⟨i, k⟩ := v
  · contradiction
  · rcases either_neighbor hx with ⟨hx₁, hx₂⟩|⟨hx₁, hx₂⟩ <;>
      rcases either_neighbor hy with ⟨hy₁, hy₂⟩|⟨hy₁, hy₂⟩ <;> grind

private theorem hub_of_three {v x y z : V} (hx : Adj v x) (hy : Adj v y) (hz : Adj v z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : v = none := by
  by_contra hn
  have h1 := hxy ∘ outFlag_inj hn hx hy
  have h2 := hxz ∘ outFlag_inj hn hx hz
  have h3 := hyz ∘ outFlag_inj hn hy hz
  change outFlag v x ≠ outFlag v y at h1
  change outFlag v x ≠ outFlag v z at h2
  change outFlag v y ≠ outFlag v z at h3
  revert h1 h2 h3
  cases outFlag v x <;> cases outFlag v y <;> cases outFlag v z <;> decide

private def near (lab : V → ℕ) (k : ℕ) := ∃ v, Adj none v ∧ lab v = k

private def bad (lab : V → ℕ) (q : ℕ) :=
  lab none = q ∨ lab none = 4 ∧ near lab ((q + 3) % 4) ∧ near lab q ∧ near lab ((q + 1) % 4)

private theorem select_color (lab : V → ℕ) : ∃ q, (q = 1 ∨ q = 3) ∧ ¬ bad lab q := by
  by_cases h : bad lab 1
  · refine ⟨3, Or.inr rfl, ?_⟩
    intro h'
    unfold bad at h h'
    norm_num at h h'
    obtain ⟨m, hm⟩ := exists_missing lab none
    have hall : ∀ i : Fin 4, near lab i.val := by
      intro i
      fin_cases i <;> simp <;> grind
    obtain ⟨v, hv, hc⟩ := hall m
    exact hm v hv hc
  · exact ⟨1, Or.inl rfl, h⟩

private theorem straight {lab : V → ℕ} {q : ℕ} (hq : q = 1 ∨ q = 3) (hn : ¬ bad lab q)
    (f : ℕ → V) (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hl : ∀ k ≤ 8, lab (f k) = color k) :
    f (2*q) ≠ none ∧ f (2*q - 1) ≠ f (2*q + 1) := by
  have hq' : lab (f (2*q)) = q := by
    rw [hl _ (by omega)]
    rcases hq with rfl|rfl <;> rfl
  refine ⟨fun heq ↦ hn (Or.inl (heq ▸ hq')), fun heq ↦ ?_⟩
  let p := 2*q
  have hp : p = 2 ∨ p = 6 := by dsimp [p]; omega
  have hsub : p - 2 + 1 = p - 1 := by omega
  have hsub' : p - 1 + 1 = p := by omega
  have h₀ : Adj (f (p - 1)) (f (p - 2)) := by
    have := adj_symm (hadj (p - 2) (by omega))
    rwa [hsub] at this
  have h₁ : Adj (f (p - 1)) (f p) := by
    have := hadj (p - 1) (by omega)
    rwa [hsub'] at this
  have h₂ : Adj (f (p - 1)) (f (p + 2)) := heq ▸ hadj (p + 1) (by omega)
  have hc₀ : lab (f (p - 2)) = (q + 3) % 4 := by
    rw [hl _ (by omega)]
    dsimp [p]
    rcases hq with rfl | rfl <;> rfl
  have hc₂ : lab (f (p + 2)) = (q + 1) % 4 := by
    rw [hl _ (by omega)]
    dsimp [p]
    rcases hq with rfl | rfl <;> rfl
  have hmid : lab (f (p - 1)) = 4 := by
    rw [hl _ (by omega)]
    dsimp [p]
    rcases hq with rfl | rfl <;> rfl
  have hq₁ : lab (f p) = q := hq'
  have hhub := hub_of_three h₀ h₁ h₂ (fun h ↦ by rw [h, hq₁] at hc₀; omega)
    (fun h ↦ by rw [h, hc₂] at hc₀; omega) (fun h ↦ by rw [h, hc₂] at hq₁; omega)
  exact hn (Or.inr ⟨hhub ▸ hmid, ⟨_, hhub ▸ h₀, hc₀⟩,
    ⟨_, hhub ▸ h₁, hq₁⟩, ⟨_, hhub ▸ h₂, hc₂⟩⟩)



private def bitWeight (lab : V → ℕ) (q : ℕ) (tag : V → Bool) (u v : V) : Bool :=
  (decide (lab u = q) && tag u && outFlag u v) ^^
    (decide (lab v = q) && tag v && outFlag v u)

private theorem bitWeight_comm (lab : V → ℕ) (q : ℕ) (tag : V → Bool) (u v : V) :
    bitWeight lab q tag u v = bitWeight lab q tag v u := Bool.xor_comm _ _

private theorem read_tag (lab : V → ℕ) {q : ℕ} (hq : q = 1 ∨ q = 3) (hn : ¬ bad lab q)
    (tag : V → Bool) (f : ℕ → V) (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hl : ∀ k ≤ 8, lab (f k) = color k) :
    parity (bitWeight lab q tag) (f 8) =
      (parity (bitWeight lab q tag) (f 0) ^^ tag (f (2*q))) := by
  obtain ⟨hc, ht⟩ := straight hq hn f hadj hl
  have ha : Adj (f (2*q)) (f (2*q - 1)) := by
    have h := adj_symm (hadj (2*q - 1) (by omega))
    rwa [show 2*q - 1 + 1 = 2*q by omega] at h
  have hb := hadj (2*q) (by omega)
  have hflag := ht ∘ outFlag_inj hc ha hb
  change outFlag (f (2*q)) (f (2*q - 1)) ≠ outFlag (f (2*q)) (f (2*q + 1)) at hflag
  let w := bitWeight lab q tag
  have step (k : ℕ) (hk : k < 8) : parity w (f (k + 1)) = (parity w (f k) ^^ w (f k) (f (k + 1))) :=
    parity_adj w (bitWeight_comm lab q tag) (hadj k hk)
  rw [step 7 (by decide), step 6 (by decide), step 5 (by decide), step 4 (by decide),
    step 3 (by decide), step 2 (by decide), step 1 (by decide), step 0 (by decide)]
  rcases hq with rfl|rfl
  all_goals
    norm_num [w, bitWeight, hl, color] at hflag ⊢
    generalize parity _ (f 0) = s
    revert hflag
    cases tag _ <;> cases outFlag _ _ <;> grind



/-- The original endpoints retain their branch numbers under collisions in a connected expansion.
The radial assumption is CIII at the internal even vertices of the eight-edge words. -/
theorem old_mark_equality {X E : Type*} (lo hi : E → X) (mark : X → Option (Fin 4))
    (leg : E → Fin 4) (hlo : ∀ e, mark (lo e) = none)
    (hhi : ∀ e, mark (hi e) = some (leg e))
    (connected : ∀ x y, Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) x y)
    (old : X → V) (f : E → ℕ → V)
    (hstart : ∀ e, f e 0 = old (lo e)) (hend : ∀ e, f e 8 = old (hi e))
    (edge : ∀ e k, k < 8 → Adj (f e k) (f e (k + 1)))
    (collision : ∀ e d p q, p ≤ 8 → q ≤ 8 → f e p = f d q → color p = color q)
    (radial : ∀ e d p, p ∈ [2, 4, 6] → leg e < leg d → f e p = f d p →
      f d p = none ∨ f d (p - 1) = f d (p + 1))
    {x y : X} (hxy : old x = old y) : mark x = mark y := by
  classical
  have roles := old_roles lo hi (fun a ↦ (mark a).isNone) (by simp [hlo])
    (by simp [hhi]) connected old f hstart hend edge collision hxy
  let P (v : V) := ∃ e p, p ≤ 8 ∧ f e p = v
  let lab (v : V) : ℕ := if h : P v then color h.choose_spec.choose else 4
  have hlab (e : E) (k : ℕ) (hk : k ≤ 8) : lab (f e k) = color k := by
    have h : P (f e k) := ⟨e, k, hk, rfl⟩
    simp only [lab, dite_eq_left h]
    exact collision _ _ _ _ h.choose_spec.choose_spec.1 hk h.choose_spec.choose_spec.2
  obtain ⟨q, hq, hn⟩ := select_color lab
  have heven : 2*q ∈ [2, 4, 6] := by rcases hq with rfl|rfl <;> decide
  have hseparate {e d : E} (hlt : leg e < leg d) : f e (2*q) ≠ f d (2*q) := by
    intro heq
    have hs := straight hq hn (f d) (edge d) (hlab d)
    exact (radial _ _ _ heven hlt heq).elim hs.1 hs.2
  have hnum (i : Fin 4) : decide (mark x = some i) = decide (mark y = some i) := by
    let tag (v : V) := decide (∃ e, f e (2*q) = v ∧ leg e = i)
    have htag (e : E) : tag (f e (2*q)) = decide (leg e = i) := by
      apply decide_eq_decide.mpr
      constructor
      · rintro ⟨d, h, rfl⟩
        exact le_antisymm (le_of_not_gt (fun hlt ↦ hseparate hlt h))
          (le_of_not_gt (fun hlt ↦ hseparate hlt h.symm))
      · exact fun h ↦ ⟨e, rfl, h⟩
    let w := bitWeight lab q tag
    let g (a : X) := decide (mark a = some i) ^^ parity w (old a)
    have he (e : E) : g (lo e) = g (hi e) := by
      have h := read_tag lab hq hn tag (f e) (edge e) (hlab e)
      change parity w (f e 8) = (parity w (f e 0) ^^ tag (f e (2*q))) at h
      rw [hstart, hend, htag] at h
      simp [g, hlo, hhi, h]
      cases parity w (old (lo e)) <;> cases decide (leg e = i) <;> rfl
    have eqg (a b : X) (path : Relation.ReflTransGen
        (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) a b) :
        g a = g b := by
      induction path with
      | refl => rfl
      | tail _ hed ih =>
        obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := hed
        · exact ih.trans (he e)
        · exact ih.trans (he e).symm
    have h := eqg x y (connected x y)
    change (decide (mark x = some i) ^^ parity w (old x)) =
      (decide (mark y = some i) ^^ parity w (old y)) at h
    rw [hxy] at h
    cases parity w (old y) <;> simpa using h
  cases hx : mark x with
  | none => cases hy : mark y <;> simp_all
  | some a =>
    have hh := hnum a
    symm
    simpa [hx] using hh.symm



assert_standard_axioms old_mark_equality

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree.ExpansionParity

end
end _Consolidated_002

-- Source: TbeOp1487/Construction.lean
section _Consolidated_003

/-!
# The recursive choice of atoms

We build, for every `n`, a family of `2 ^ n` real numbers `c n j` (the atoms of stage `n`) and a
scale `η n > 0`, such that

* the atoms of each stage are rationally independent (each is `θ k + q` for distinct `k`, where
  `1` and the `θ k` are rationally independent and `q` is rational);
* `η (n + 1) ≤ η n / 16`, and `η (n + 1) ≤ ε n / (12 (K n + 1) T n)`, where `T n = n + 1`,
  `ε n = 1 / (n + 1)` and `K n` is the bound of `exists_uniform_bound` for the atoms of stage `n`,
  the accuracy `ε n / 4` and the box `[T n⁻¹, T n] × [0, T n]`;
* each atom of stage `n` has two children at stage `n + 1`: the child with label `i ∈ {0, 1}`
  lies within `η (n + 1) / 2` of `c n j + 2 i η (n + 1)`.

The order of the choices is the point of the construction: the bound `K n` is chosen after the
atoms of stage `n`, and the scale `η (n + 1)` after `K n`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- There is a family `θ : ℕ → ℝ` such that `1` and the `θ k` are rationally independent. -/
theorem exists_theta : ∃ θ : ℕ → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) :=
  exists_linearIndependent_of_injective (fun n : ℕ ↦ (n : ℝ)) Nat.cast_injective

/-- A family `θ` such that `1` and the `θ k` are rationally independent. -/
def theta : ℕ → ℝ := exists_theta.choose

/-- `1` and the numbers `theta k` are rationally independent. -/
theorem theta_spec : LinearIndependent ℚ (Option.elim' (1 : ℝ) theta) :=
  exists_theta.choose_spec

/-- The size of the box used at stage `n`. -/
def boxT (n : ℕ) : ℝ := n + 1

/-- The accuracy used at stage `n`. -/
def eps (n : ℕ) : ℝ := 1 / (n + 1)

/-- The box size is positive. -/
theorem boxT_pos (n : ℕ) : 0 < boxT n := by unfold boxT; positivity

/-- The accuracy is positive. -/
theorem eps_pos (n : ℕ) : 0 < eps n := by unfold eps; positivity

/-- The splitting of the index set of stage `n + 1` into a parent and a label in `Fin 2`. -/
def split (n : ℕ) : Fin (2 ^ (n + 1)) ≃ Fin (2 ^ n) × Fin 2 :=
  (finCongr (pow_succ 2 n)).trans finProdFinEquiv.symm

/-- The data of one stage: the atoms, written as `θ (2 ^ n + j) + q j`, and a scale. -/
structure Stage (n : ℕ) where
  /-- The rational shifts of the atoms. -/
  q : Fin (2 ^ n) → ℚ
  /-- The scale. -/
  η : ℝ
  η_pos : 0 < η

namespace Stage

variable {n : ℕ} (S : Stage n)

/-- The atoms of a stage. -/
def c (j : Fin (2 ^ n)) : ℝ := theta (2 ^ n + j) + S.q j

/-- The atoms of a stage are rationally independent. -/
theorem linearIndependent_c : LinearIndependent ℚ S.c :=
  linearIndependent_add_rat theta_spec (fun j : Fin (2 ^ n) ↦ 2 ^ n + (j : ℕ))
    (fun _ _ h ↦ Fin.ext (by simpa using h)) S.q

/-- The uniform bound of `exists_uniform_bound` for the atoms of a stage. -/
theorem exists_K : ∃ K : ℕ, ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  exists_uniform_bound S.linearIndependent_c (pow_pos two_pos n) (by linarith [eps_pos n])
    (boxT_pos n)

/-- The uniform bound of stage `n`. -/
def K : ℕ := S.exists_K.choose

/-- The defining property of the uniform bound `K`. -/
theorem K_spec : ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ S.K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  S.exists_K.choose_spec

/-- The scale of the next stage. -/
def nextη : ℝ := min (S.η / 16) (eps n / (12 * (S.K + 1) * boxT n))

/-- The next scale is positive. -/
theorem nextη_pos : 0 < S.nextη :=
  lt_min (by linarith [S.η_pos]) (div_pos (eps_pos n) (by have := boxT_pos n; positivity))

/-- Where the child with index `j` should be. -/
def center (j : Fin (2 ^ (n + 1))) : ℝ :=
  S.c (split n j).1 + 2 * ((split n j).2 : ℝ) * S.nextη

/-- A rational shift placing the child `j` within `nextη / 2` of its center. -/
theorem exists_nextQ (j : Fin (2 ^ (n + 1))) : ∃ q : ℚ,
    S.center j - S.nextη / 2 - theta (2 ^ (n + 1) + j) < q ∧
      (q : ℝ) < S.center j + S.nextη / 2 - theta (2 ^ (n + 1) + j) :=
  exists_rat_btwn (by linarith [S.nextη_pos])

/-- The next stage. -/
def next : Stage (n + 1) where
  q j := (S.exists_nextQ j).choose
  η := S.nextη
  η_pos := S.nextη_pos

/-- Each atom of the next stage lies within `nextη / 2` of its center. -/
theorem abs_next_c_sub_center (j : Fin (2 ^ (n + 1))) :
    |S.next.c j - S.center j| < S.nextη / 2 := by
  have h := (S.exists_nextQ j).choose_spec
  rw [abs_lt]
  simp only [c, next]
  constructor <;> linarith [h.1, h.2]

end Stage

/-- The first stage: one atom `θ 1` and scale `1`. -/
def stage0 : Stage 0 where
  q _ := 0
  η := 1
  η_pos := one_pos

/-- All stages. -/
def stage : (n : ℕ) → Stage n
  | 0 => stage0
  | n + 1 => (stage n).next

/-- The atoms of stage `n`. -/
def atom (n : ℕ) : Fin (2 ^ n) → ℝ := (stage n).c

/-- The scale of stage `n`. -/
def scale (n : ℕ) : ℝ := (stage n).η

/-- The scales are positive. -/
theorem scale_pos (n : ℕ) : 0 < scale n := (stage n).η_pos

/-- The scale of stage `n + 1` is the next scale of stage `n`. -/
theorem scale_succ (n : ℕ) : scale (n + 1) = (stage n).nextη := rfl

/-- The scales decrease by a factor of at least `16`. -/
theorem scale_succ_le (n : ℕ) : scale (n + 1) ≤ scale n / 16 := by
  rw [scale_succ]; exact min_le_left _ _

/-- The scale of stage `n + 1` is small compared with the uniform bound of stage `n`. -/
theorem scale_succ_le_eps (n : ℕ) :
    scale (n + 1) ≤ eps n / (12 * ((stage n).K + 1) * boxT n) := by
  rw [scale_succ]; exact min_le_right _ _

/-- Geometric decay of the scales. -/
theorem scale_add_le (n i : ℕ) : scale (n + i) ≤ scale n * (1 / 16) ^ i := by
  induction i with
  | zero => simp
  | succ i ih =>
    calc scale (n + (i + 1)) = scale (n + i + 1) := by rw [Nat.add_assoc]
      _ ≤ scale (n + i) / 16 := scale_succ_le _
      _ ≤ scale n * (1 / 16) ^ i / 16 := by gcongr
      _ = scale n * (1 / 16) ^ (i + 1) := by ring

/-- The scale of stage `n` is at most `16⁻ⁿ`. -/
theorem scale_le (n : ℕ) : scale n ≤ (1 / 16) ^ n := by
  have h := scale_add_le 0 n
  rw [Nat.zero_add] at h
  simpa [scale, stage, stage0] using h

/-- The child `j` of stage `n + 1` is close to its parent, shifted by `2 i η`. -/
theorem abs_atom_succ_sub (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - (atom n (split n j).1 + 2 * ((split n j).2 : ℝ) * scale (n + 1))| <
      scale (n + 1) / 2 :=
  (stage n).abs_next_c_sub_center j

/-- Each atom of stage `n + 1` is within `3 η (n + 1)` of its parent. -/
theorem abs_atom_succ_sub_parent (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - atom n (split n j).1| ≤ 3 * scale (n + 1) := by
  have h := abs_atom_succ_sub n j
  have hi : ((split n j).2 : ℝ) ≤ 1 := by
    have := (split n j).2.isLt
    exact_mod_cast Nat.lt_succ_iff.mp this
  have hi0 : (0 : ℝ) ≤ ((split n j).2 : ℝ) := by positivity
  have hs := scale_pos (n + 1)
  rw [abs_lt] at h
  rw [abs_le]
  constructor <;> nlinarith

/-- The two children of an atom are between `η` and `3 η` apart. -/
theorem children_gap (n : ℕ) (p : Fin (2 ^ n)) :
    scale (n + 1) < atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) ∧
      atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) <
        3 * scale (n + 1) := by
  have h1 := abs_atom_succ_sub n ((split n).symm (p, 1))
  have h0 := abs_atom_succ_sub n ((split n).symm (p, 0))
  simp only [Equiv.apply_symm_apply] at h1 h0
  rw [abs_lt] at h1 h0
  simp only [Fin.isValue, Fin.val_one, Nat.cast_one, Fin.val_zero, Nat.cast_zero] at h1 h0
  constructor <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end
end _Consolidated_003

-- Source: SeparateContinuity/Powers.lean
section _Consolidated_004

/-!
# Paratopological groups homeomorphic to products of complete metric spaces

A paratopological group whose underlying space is homeomorphic to a product of complete metric
spaces is a topological group. In particular this holds for spaces homeomorphic to `ℝ^I` or to
`ℤ^I` (with `ℤ` discrete), for any index type `I`; no cardinality assumption on `I` is needed.

The proof combines three facts proved in this directory: products of complete metric spaces are
`Δ`-nonmeager (`deltaNonmeager_pi`), being `Δ`-nonmeager and being regular are preserved by
homeomorphisms, and regular `Δ`-nonmeager paratopological groups are topological groups
(`isTopologicalGroup_of_deltaNonmeager_of_continuousMul`).

The theorem is a special case of W. B. Moors, *Any semitopological group that is homeomorphic to
a product of Čech-complete spaces is a topological group*, Set-Valued Var. Anal. 21 (2013)
627–633 (read directly), and of E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math.
Bull. 77 (2022) 199–203, Theorems 1 and 3 (read directly). Our route follows Reznichenko's (via
`Δ`-nonmeager spaces) rather than Moors's (via the `G(D)`-game); the proof that products are
`Δ`-nonmeager is a direct argument written for this development.

## Main results

* `isTopologicalGroup_of_homeomorph_pi`: the general statement for products of complete metric
  spaces.
* `isTopologicalGroup_of_homeomorph_pi_real`, `isTopologicalGroup_of_homeomorph_pi_int`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A paratopological group homeomorphic to a regular `Δ`-nonmeager space is a topological
group. -/
theorem isTopologicalGroup_of_homeomorph {G X : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] [TopologicalSpace X] [RegularSpace X] (hX : DeltaNonmeager X)
    (e : G ≃ₜ X) : IsTopologicalGroup G := by
  have : RegularSpace G := e.isEmbedding.isInducing.regularSpace
  exact isTopologicalGroup_of_deltaNonmeager_of_continuousMul (hX.of_homeomorph e.symm)

/-- **Moors; Reznichenko.** A paratopological group homeomorphic to a product of complete metric
spaces is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {ι : Type*} {M : ι → Type*} [∀ i, MetricSpace (M i)]
    [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] (e : G ≃ₜ ∀ i, M i) :
    IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph deltaNonmeager_pi e

/-- A paratopological group homeomorphic to `ℝ^I` is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_real {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℝ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

/-- A paratopological group homeomorphic to `ℤ^I` (with `ℤ` discrete) is a topological group. -/
theorem isTopologicalGroup_of_homeomorph_pi_int {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] {I : Type*} (e : G ≃ₜ (I → ℤ)) : IsTopologicalGroup G :=
  isTopologicalGroup_of_homeomorph_pi e

end TopologyByExample.SeparateContinuity

end
end _Consolidated_004

-- Source: Shani/Tagged.lean
section _Consolidated_005

/-!
# Shani's strengthening of Moore's oscillation theorem

This is the countably tagged form of Theorem 13 of Assaf Shani,
*On Moore's partition*. Two tuples and their matrix of initial counts are fixed
before the desired tag and chain length are specified. The dependence on a column
is recorded by natural counts in the matrix, so differences between columns do
not require a sign convention.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- The three closure properties used with the two families. -/
private def Ready (δ : Ω) : Prop :=
  Step e L A B Eq δ ∧ Step e L A B (· > ·) δ ∧ PickBelow e A δ

private theorem operation (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
      (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
      Ready e L A B δ := by
  obtain ⟨F₁,hF₁,h₁⟩ := exists_step_eq e L A B he hL
  obtain ⟨F₂,hF₂,h₂⟩ := exists_step_gt e L A B he hL
  obtain ⟨F₃,hF₃,h₃⟩ := exists_pickBelow e A he
  refine ⟨F₁ ⊔ F₂ ⊔ F₃,fun ν ↦ ((hF₁ ν).union (hF₂ ν)).union (hF₃ ν),fun δ hδ hcl hcof ↦ ?_⟩
  have hcl' := (closedUnder_union.1 hcl).1
  refine ⟨h₁ δ hδ (closedUnder_union.1 hcl').1,h₂ δ hδ (closedUnder_union.1 hcl').2 ?_,
    h₃ δ (closedUnder_union.1 hcl).2⟩
  intro β hβ
  obtain ⟨δ',h1,h2,h3,h4⟩ := hcof β hβ
  exact ⟨δ',h1,h2,h3,(closedUnder_union.1 (closedUnder_union.1 h4).1).2⟩

private theorem realize (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hδ : IsSuccLimit δ) (hr : Ready e L A B δ) {a₀ : Tup k} {b₀ : Tup l}
    (hg : Good e L A B δ a₀ b₀) (n : ℕ) :
    ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
      (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ, ∀ i m j,
        osc e L (a i) (b m j) = t i + count e L δ a₀ b₀ i j + (m : ℕ) := by
  obtain ⟨a,b,hgood,hrel,hcount⟩ := chain e L A B hr.1 hr.2.1 hg
  let obs (m : Fin (n + 1)) (j : Fin l) : Set Ω := {ξ | ξ < δ ∧ e (b m j) ξ ≠ e δ ξ}
  obtain ⟨θ,hθ,hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ m, ⋃ j, obs m j) ∪ ⋃ j, ↑(L δ (b n j)))
    ((finite_iUnion fun m : Fin (n+1) ↦
      finite_iUnion fun j ↦ he.finite_ne' ((hgood m).2.2.2.1 j)).union
      (finite_iUnion fun j ↦ (L δ (b n j)).finite_toSet))
    (by
      rintro ξ (h | h)
      · obtain ⟨m,hm⟩ := mem_iUnion.1 h
        obtain ⟨j,hj⟩ := mem_iUnion.1 hm
        exact hj.1
      · obtain ⟨j,hj⟩ := mem_iUnion.1 h
        exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  obtain ⟨a',ha',ha'δ,ha'eq⟩ :=
    hr.2.2 (a n) (hgood n).1 (hgood n).2.1 γ hγ θ hθ
  have hLb (m : Fin (n+1)) (j) (x) (hx : x ∈ L δ (b m j)) : x < θ :=
    hθ' x (.inr (mem_iUnion.2 ⟨j,(hrel m n (Nat.lt_succ_iff.mp m.isLt) j).1 hx⟩))
  have hb' (m : Fin (n+1)) (j) (ξ) (hlo : θ < ξ) (hhi : ξ < δ) : e (b m j) ξ = e δ ξ := by
    by_contra hne
    exact lt_asymm hlo (hθ' ξ (.inl (mem_iUnion.2 ⟨m,mem_iUnion.2 ⟨j,hhi,hne⟩⟩)))
  refine ⟨a',ha',fun m ↦ b m,fun m ↦ (hgood m).2.2.1,
    fun i m j ↦ (ha'δ i).2.trans_le ((hgood m).2.2.2.1 j),
    fun i ↦ oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)),?_⟩
  intro i m j
  have ha'0 : ⊥ < a' i := bot_le.trans_lt (ha'δ i).1
  have hLa (y) (hy : y ∈ L (a' i) δ) : θ < y ∧ y < δ :=
    ⟨hlim (a' i) (ha'δ i).1 (ha'δ i).2 y hy, (hL.lt_of_mem ha'0 hy).trans (ha'δ i).2⟩
  have hsep : ∀ x ∈ L δ (b m j), ∀ y ∈ L (a' i) δ, x < y :=
    fun x hx y hy ↦ (hLb m j x hx).trans (hLa y hy).1
  have hcat : L (a' i) (b m j) = L δ (b m j) ∪ L (a' i) δ := by
    rw [hL.concat (a' i) δ _ (ha'δ i).2.le ((hgood m).2.2.2.1 j) hsep, Finset.union_comm]
  have hagm (x) (hx : x ∈ L δ (b m j)) : e (a' i) x = e (a m i) x := by
    rw [ha'eq i x (hLb m j x hx)]
    exact ((hrel m n (Nat.lt_succ_iff.mp m.isLt) j).2.2.1 i).of_mem hx
  have key : osc e L (a' i) (b m j) = count e L δ (a m) (b m) i j +
      oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)) := by
    unfold osc count
    rw [hcat, sort_union_of_lt _ _ hsep, oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_congr (s := e (a m i)) (t := e (b m j)) (fun x hx ↦ hagm x (by simpa using hx))
        (fun _ _ ↦ rfl),
      oscList_congr (l := (L (a' i) δ).sort (· ≤ ·)) (s := e (a' i)) (t := e δ)
        (fun _ _ ↦ rfl)
        (fun y hy ↦ hb' m j y (hLa y (by simpa using hy)).1 (hLa y (by simpa using hy)).2)]
    obtain ⟨hxL,hxmax⟩ := getLast?_sort hx
    obtain ⟨x',hx'L,hx'max,hx'gt⟩ := (hgood m).2.2.2.2 j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [hagm x hxL]
    exact hx'gt
  rw [key,hcount (m : ℕ) i j]
  exact Nat.add_comm _ _ |>.trans (Nat.add_assoc _ _ _).symm

/-- Shani's simultaneous, countably tagged oscillation theorem. -/
theorem tagged (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hA : ∀ δ, ∃ a ∈ A, Above δ a) (hB : ∀ δ, ∃ b ∈ B, Above δ b)
    (u : ℕ → Tup k → ℕ) (v : ℕ → Tup l → ℕ) :
    ∃ a₀ ∈ A, ∃ b₀ ∈ B, ∃ D : Fin k → Fin l → ℕ, ∀ s n : ℕ,
      ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
        u s a = u s a₀ ∧ (∀ m, v s (b m) = v s b₀) ∧
        (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ,
          ∀ i m j, osc e L (a i) (b m j) = t i + D i j + (m : ℕ) := by
  classical
  let U (p : Option (ℕ × ℕ × ℕ)) := A ∩ {a | ∀ q, p = some q → u q.1 a = q.2.1}
  let V (p : Option (ℕ × ℕ × ℕ)) := B ∩ {b | ∀ q, p = some q → v q.1 b = q.2.2}
  choose F hF hr using fun p ↦ operation e L (U p) (V p) he hL
  let G (ν : Ω) := ⋃ p, F p ν
  obtain ⟨δ,_,hδ,hcl,hcof⟩ := exists_closedUnder G (fun ν ↦ countable_iUnion (hF · ν)) ⊥
  have hsub (p) {γ} (h : ClosedUnder G γ) : ClosedUnder (F p) γ :=
    fun ν hν x hx ↦ h ν hν x (mem_iUnion.2 ⟨p,hx⟩)
  have ready (p) : Ready e L (U p) (V p) δ := hr p δ hδ (hsub p hcl) fun ξ hξ ↦ by
    obtain ⟨γ,h1,h2,h3,h4⟩ := hcof ξ hξ
    exact ⟨γ,h1,h2,h3,hsub p h4⟩
  obtain ⟨aa,haa,hAA⟩ := hA δ
  obtain ⟨bb,hbb,hBB⟩ := hB δ
  obtain ⟨a₀,b₀,ha₀,ha₀δ,hb₀,hb₀δ,hm⟩ :=
    base e L (U none) (V none) (ready none).2.1 (show aa ∈ U none from ⟨haa,by simp⟩) hAA
      (show bb ∈ V none from ⟨hbb,by simp⟩) hBB
  refine ⟨a₀,ha₀.1,b₀,hb₀.1,count e L δ a₀ b₀,fun s n ↦ ?_⟩
  let p := some (s,u s a₀,v s b₀)
  have hgu : a₀ ∈ U p := ⟨ha₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  have hgv : b₀ ∈ V p := ⟨hb₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  obtain ⟨a,ha,b,hb,hab,t,ht⟩ := realize e L (U p) (V p) he hL hδ (ready p)
    ⟨hgu,ha₀δ,hgv,hb₀δ,hm⟩ n
  exact ⟨a,ha.1,b,fun m ↦ (hb m).1,ha.2 _ rfl,fun m ↦ (hb m).2 _ rfl,hab,t,ht⟩

end TopologyByExample.OpenProblems.Solutions.Shani

end
end _Consolidated_005

-- Source: TbeOp0328/Construction.lean
section _Consolidated_006

/-!
# A totally disconnected topological field that is not zero-dimensional

The field is `K = ℚ(X_α : α < 𝔠)`, the fraction field of `MvPolynomial Idx ℚ`, with the topology
induced by an injective ring homomorphism `e = (σ, τ) : K → ℝ × ℂ`. The values `e (X_α) = p_α` are
chosen by transfinite recursion along the initial well-order `Idx` of cardinality `𝔠`:

* the open sets `V ∋ 0` inside the unit ball of `ℝ × ℂ` are enumerated as `U α` (`GoodOpen`);
* `p_α` is a boundary point of `U α` whose real coordinate is transcendental over the field
  generated by a fixed transcendental real `c` and the earlier real coordinates, and whose complex
  coordinate is transcendental over the field generated by the earlier complex coordinates
  (`exists_frontier_transcendental`).

Then both coordinate families are algebraically independent, so `σ` and `τ` exist; `c` is not in
the image of `σ`, so the image of `σ` misses the dense set `c + ℚ`, which makes `K` totally
disconnected; and `e (K)` meets the boundary of every open set `V ∋ 0` inside the unit ball, which
(using complete normality of `ℝ × ℂ`) rules out a clopen neighbourhood of `0` inside the unit ball.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is not taken from a published source that was
read. The agents' changes: a fixed transcendental real `c` (instead of `√2`) as the value omitted by
`σ`, and a connected segment (instead of the first exit point of a ray) to find the boundary point.
M. I. Ursul (*On dimension theory of topological fields*, Izv. Akad. Nauk Mold. SSR 1987) announced
totally disconnected separable metrizable topological fields of positive inductive dimension; only
the zbMATH review of that note (Zbl 0659.12020) was read, not the note. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- Every initial segment of `Idx` has fewer than `𝔠` elements. -/
theorem mk_Iio_idx_lt (α : Idx) : #(Iio α) < 𝔠 := by
  have h : #Idx = 𝔠 := mk_ord_toType _
  exact (mk_Iio_lt α ((congrArg Cardinal.ord h).trans (Ordinal.type_toType _).symm)).trans_eq h

/-- The recursion step: a boundary point of `V` that is generic over a small set `P` of earlier
points (and over `c` in the real coordinate). -/
theorem exists_step (V : GoodOpen) (c : ℝ) (P : Set (ℝ × ℂ)) (hP : #P < 𝔠) :
    ∃ p ∈ frontier V.val,
      Transcendental (Algebra.adjoin ℚ (insert c (Prod.fst '' P))) p.1 ∧
      Transcendental (Algebra.adjoin ℚ (Prod.snd '' P)) p.2 := by
  refine exists_frontier_transcendental V.property.1 V.property.2.1 V.property.2.2 ?_
    (mk_image_le.trans_lt hP)
  exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum (mk_image_le.trans_lt hP)
    (nat_lt_continuum 1))

/-- A real number transcendental over `ℚ` (in the form used by the recursion). -/
theorem exists_transcendental_real :
    ∃ c : ℝ, Transcendental (Algebra.adjoin ℚ (∅ : Set ℝ)) c := by
  obtain ⟨c, -, -, hc⟩ := exists_transcendental_real_notMem (S := ∅) (Z := ∅) (I := univ)
    (by simp [continuum_pos]) (by simp [continuum_pos]) (by rw [mk_univ, mk_real])
  exact ⟨c, hc⟩

/-- The fixed transcendental real. -/
noncomputable def c₀ : ℝ := exists_transcendental_real.choose

/-- The enumeration of the good open sets. -/
noncomputable def U : Idx → GoodOpen := exists_surjective_goodOpen.choose

/-- Every good open set occurs in the enumeration `U`. -/
theorem U_surjective : Function.Surjective U := exists_surjective_goodOpen.choose_spec

/-- The points chosen by transfinite recursion. -/
noncomputable def pt : Idx → ℝ × ℂ :=
  wellFounded_lt.fix fun α g =>
    (exists_step (U α) c₀ (range fun β : Iio α => g β.val β.property)
      (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose

/-- The recursion equation for `pt`. -/
theorem pt_eq (α : Idx) :
    pt α = (exists_step (U α) c₀ (range fun β : Iio α => pt β.val)
      (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose := by
  rw [pt, wellFounded_lt.fix_eq]

/-- The earlier points, as a range and as an image. -/
theorem range_Iio_eq (α : Idx) : (range fun β : Iio α => pt β.val) = pt '' Iio α := by
  ext; simp

/-- The defining properties of the recursion. -/
theorem pt_spec (α : Idx) :
    pt α ∈ frontier (U α).val ∧
      Transcendental (Algebra.adjoin ℚ (insert c₀ (Prod.fst '' (pt '' Iio α)))) (pt α).1 ∧
      Transcendental (Algebra.adjoin ℚ (Prod.snd '' (pt '' Iio α))) (pt α).2 := by
  rw [pt_eq α, ← range_Iio_eq α]
  exact (exists_step (U α) c₀ _ (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose_spec

/-- The real coordinates. -/
noncomputable def ra (α : Idx) : ℝ := (pt α).1

/-- The complex coordinates. -/
noncomputable def cb (α : Idx) : ℂ := (pt α).2

/-- The complex coordinates are algebraically independent over `ℚ`. -/
theorem cb_indep : AlgebraicIndependent ℚ cb := by
  refine algebraicIndependent_of_transcendental_Iio cb (algebraMap ℚ ℂ).injective fun α => ?_
  have h := (pt_spec α).2.2
  rwa [image_image] at h

/-- The real family with `c₀` adjoined at the bottom. -/
noncomputable def raBot : WithBot Idx → ℝ := fun o => Option.elim o c₀ ra

/-- `c₀` together with the real coordinates is algebraically independent over `ℚ`. -/
theorem raBot_indep : AlgebraicIndependent ℚ raBot := by
  refine algebraicIndependent_of_transcendental_Iio raBot (algebraMap ℚ ℝ).injective ?_
  intro o
  cases o with
  | bot =>
    have : raBot '' Iio ⊥ = ∅ := by simp
    rw [this]
    exact exists_transcendental_real.choose_spec
  | coe α =>
    have h := (pt_spec α).2.1
    have : raBot '' Iio (α : WithBot Idx) = insert c₀ (Prod.fst '' (pt '' Iio α)) := by
      ext x
      simp only [mem_image, mem_Iio, mem_insert_iff]
      constructor
      · rintro ⟨o, ho, rfl⟩
        cases o with
        | bot => exact Or.inl rfl
        | coe β => exact Or.inr ⟨pt β, ⟨β, WithBot.coe_lt_coe.mp ho, rfl⟩, rfl⟩
      · rintro (rfl | ⟨q, ⟨β, hβ, rfl⟩, rfl⟩)
        · exact ⟨⊥, WithBot.bot_lt_coe α, rfl⟩
        · exact ⟨β, WithBot.coe_lt_coe.mpr hβ, rfl⟩
    rw [this]
    exact h

/-- The real coordinates are algebraically independent over `ℚ`, and `c₀` is transcendental
over the subalgebra they generate. -/
theorem ra_indep_and_c :
    AlgebraicIndependent ℚ ra ∧ Transcendental (Algebra.adjoin ℚ (range ra)) c₀ :=
  AlgebraicIndependent.option_iff.mp raBot_indep

/-- The field `ℚ(X_α : α ∈ Idx)`. -/
def K : Type := FractionRing (MvPolynomial Idx ℚ)

noncomputable instance : Field K := inferInstanceAs (Field (FractionRing (MvPolynomial Idx ℚ)))

noncomputable instance : Algebra (MvPolynomial Idx ℚ) K :=
  inferInstanceAs (Algebra (MvPolynomial Idx ℚ) (FractionRing (MvPolynomial Idx ℚ)))

instance : IsFractionRing (MvPolynomial Idx ℚ) K :=
  inferInstanceAs (IsFractionRing (MvPolynomial Idx ℚ) (FractionRing (MvPolynomial Idx ℚ)))

/-- The real embedding `X_α ↦ ra α`. -/
noncomputable def σ : K →+* ℝ :=
  IsFractionRing.lift (g := (MvPolynomial.aeval (R := ℚ) ra).toRingHom)
    (show Function.Injective _ from ra_indep_and_c.1)

/-- The complex embedding `X_α ↦ cb α`. -/
noncomputable def τ : K →+* ℂ :=
  IsFractionRing.lift (g := (MvPolynomial.aeval (R := ℚ) cb).toRingHom)
    (show Function.Injective _ from cb_indep)

/-- The embedding into `ℝ × ℂ`. -/
noncomputable def e : K →+* ℝ × ℂ := σ.prod τ

/-- The embedding `e` sends the generator `X_α` to the chosen point `pt α`. -/
theorem e_X (α : Idx) : e (algebraMap (MvPolynomial Idx ℚ) K (MvPolynomial.X α)) = pt α := by
  simp [e, σ, τ, IsFractionRing.lift_algebraMap, ra, cb]

/-- `c₀` is not a value of `σ`. -/
theorem σ_ne_c (k : K) : σ k ≠ c₀ := by
  intro hk
  set F := IntermediateField.adjoin ℚ (range ra)
  have hmem : ∀ p : MvPolynomial Idx ℚ, σ (algebraMap _ K p) ∈ F := fun p => by
    rw [σ, IsFractionRing.lift_algebraMap]
    apply IntermediateField.algebra_adjoin_le_adjoin
    rw [Algebra.adjoin_range_eq_range_aeval]
    exact ⟨p, rfl⟩
  obtain ⟨p, q, -, rfl⟩ := IsFractionRing.div_surjective (A := MvPolynomial Idx ℚ) k
  have hc : c₀ ∈ F := by
    rw [← hk, map_div₀]
    exact div_mem (hmem p) (hmem q)
  have h := ra_indep_and_c.2
  rw [← IntermediateField.transcendental_adjoin_iff] at h
  exact h (isAlgebraic_algebraMap (⟨c₀, hc⟩ : F))

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_006

-- Source: TbeOp0375/WeakP.lean
section _Consolidated_007

/-!
# Pair-good ultrafilters are weak `P_κ`-points

Let `p` be an ultrafilter on `K` that is pair-good for every index type of cardinality at most
`|K|`. Then `p` is not in the closure of any set `S` of fewer than `|K|` other ultrafilters on
`K`: some member of `p` belongs to no member of `S`. This is the conclusion of Kunen's Lemma 4
(*Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002)), stated
there for good ultrafilters with a reference to Baker–Kunen and to Dow. The argument here is our
own: strong induction on `|S| = λ`. Enumerate `S` in order type `λ`; by induction each initial
segment is avoided by a member `A γ` of `p`. Index a pair-good refinement by the successor
cardinal `λ⁺`, attaching to the pair `x < y` the member `A (e_y x)` for an injection
`e_y` of the predecessors of `y` into `λ`. Each member of `S` then contains at most `λ` of the
refining sets, so one of the `λ⁺` refining sets lies in no member of `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {K : Type}

/-- Two distinct ultrafilters are separated by a member of the first. -/
theorem exists_mem_notMem_of_ne {p u : Ultrafilter K} (h : u ≠ p) : ∃ D ∈ p, D ∉ u := by
  by_contra hc
  push Not at hc
  exact h (Ultrafilter.coe_le_coe.mp fun D hD ↦ hc D hD)

/-- In a well-ordered type, a set all of whose proper initial segments have fewer than `λ`
elements has at most `λ` elements. -/
theorem card_le_of_card_Iio_lt {I : Type} [LinearOrder I] [WellFoundedLT I] {Z : Set I}
    {c : Cardinal} (h : ∀ y ∈ Z, #↥(Z ∩ Iio y) < c) : #Z ≤ c := by
  by_contra hlt
  push Not at hlt
  have hlt' : c.ord < Ordinal.type (α := Z) (· < ·) := by
    refine lt_of_le_of_ne ?_ fun heq ↦ ?_
    · rw [Cardinal.ord_le, Ordinal.card_type]; exact hlt.le
    · have := congrArg Ordinal.card heq
      rw [Cardinal.card_ord, Ordinal.card_type] at this
      exact hlt.ne this
  let z : Z := Ordinal.enum (α := Z) (· < ·) ⟨c.ord, hlt'⟩
  have hz : Ordinal.typein (α := Z) (· < ·) z = c.ord := by
    simp [z]
  have hcard : #{w : Z // w < z} = c := by
    have := Ordinal.card_typein (r := ((· < ·) : Z → Z → Prop)) z
    rw [hz, Cardinal.card_ord] at this
    exact this.symm
  have hequiv : #{w : Z // w < z} = #↥(Z ∩ Iio (z : I)) := by
    refine Cardinal.mk_congr ⟨fun w ↦ ⟨w.val.val, w.val.property, w.property⟩,
      fun w ↦ ⟨⟨w.val, w.property.1⟩, w.property.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (h z z.property).ne (hequiv.symm.trans hcard)

/-- A finite set of other ultrafilters is avoided by a member of `p`. -/
theorem exists_avoid_of_finite {p : Ultrafilter K} {S : Set (Ultrafilter K)} (hpS : p ∉ S)
    (hS : S.Finite) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  have hD : ∀ u ∈ S, ∃ D ∈ p, D ∉ u := fun u hu ↦
    exists_mem_notMem_of_ne fun h ↦ hpS (h ▸ hu)
  choose D hDp hDu using hD
  classical
  let D' : Ultrafilter K → Set K := fun u ↦ if hu : u ∈ S then D u hu else univ
  refine ⟨⋂ u ∈ S, D' u, (Filter.biInter_mem hS).mpr fun u hu ↦ ?_, fun u hu hA ↦ hDu u hu ?_⟩
  · simpa [D', hu] using hDp u hu
  · refine mem_of_superset hA (fun x hx ↦ ?_)
    simp only [mem_iInter] at hx
    simpa [D', hu] using hx u hu

/-- **Weak `P_κ` property of pair-good ultrafilters.** If `p` is pair-good for every index type of
cardinality at most `|K|`, then every set of fewer than `|K|` ultrafilters other than `p` is
avoided by some member of `p`. -/
theorem exists_avoid {p : Ultrafilter K} (hp : ∀ ι : Type, #ι ≤ #K → PairGood p ι)
    (S : Set (Ultrafilter K)) (hpS : p ∉ S) (hS : #S < #K) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  classical
  suffices H : ∀ c : Cardinal, c < #K → ∀ S : Set (Ultrafilter K), #S = c → p ∉ S →
      ∃ A ∈ p, ∀ u ∈ S, A ∉ u from H _ hS S rfl hpS
  intro c
  induction c using WellFoundedLT.induction with
  | ind c ih =>
  intro hcK S hSc hpS
  rcases lt_or_ge c ℵ₀ with hfin | hinf
  · exact exists_avoid_of_finite hpS (lt_aleph0_iff_set_finite.mp (hSc ▸ hfin))
  -- Enumerate `S` in order type `c`.
  let O := c.ord.ToType
  have hO : #O = c := mk_ord_toType c
  obtain ⟨en⟩ : Nonempty (O ≃ S) := Cardinal.eq.mp (hO.trans hSc.symm)
  have hIio : ∀ γ : O, #(Iio γ) < c := by
    intro γ
    have h : Cardinal.ord #O = Ordinal.type (α := O) (· < ·) := by
      rw [hO, Ordinal.type_toType]
    simpa only [hO] using Cardinal.mk_Iio_lt γ h
  -- A member of `p` avoiding every member enumerated up to `γ`.
  have hA : ∀ γ : O, ∃ A ∈ p, ∀ δ ≤ γ, A ∉ (en δ : Ultrafilter K) := by
    intro γ
    let Sγ : Set (Ultrafilter K) := (fun δ ↦ (en δ : Ultrafilter K)) '' Iio γ
    have hcard : #Sγ < c := mk_image_le.trans_lt (hIio γ)
    obtain ⟨A', hA'p, hA'⟩ := ih _ hcard (hcard.trans hcK) Sγ rfl
      (fun ⟨δ, _, hδ⟩ ↦ hpS (hδ ▸ (en δ).property))
    obtain ⟨D, hDp, hDu⟩ := exists_mem_notMem_of_ne (u := en γ) (p := p)
      fun h ↦ hpS (h ▸ (en γ).property)
    refine ⟨A' ∩ D, inter_mem hA'p hDp, fun δ hδ hmem ↦ ?_⟩
    rcases lt_or_eq_of_le hδ with hlt | rfl
    · exact hA' _ ⟨δ, hlt, rfl⟩ (mem_of_superset hmem inter_subset_left)
    · exact hDu (mem_of_superset hmem inter_subset_right)
  choose A hAp hAavoid using hA
  -- The index type of the refinement: the successor cardinal.
  let I := (Order.succ c).ord.ToType
  have hI : #I = Order.succ c := mk_ord_toType _
  have hIio' : ∀ y : I, #(Iio y) ≤ #O := by
    intro y
    have h : Cardinal.ord #I = Ordinal.type (α := I) (· < ·) := by
      rw [hI, Ordinal.type_toType]
    have := Cardinal.mk_Iio_lt y h
    rw [hI, Order.lt_succ_iff] at this
    rwa [hO]
  have he : ∀ y : I, Nonempty (Iio y ↪ O) := fun y ↦ (Cardinal.le_def _ _).mp (hIio' y)
  let e : ∀ y : I, Iio y ↪ O := fun y ↦ (he y).some
  let g : I → I → Set K := fun x y ↦
    if hxy : x < y then A (e y ⟨x, hxy⟩) else if hyx : y < x then A (e x ⟨y, hyx⟩) else univ
  have hg : ∀ x y, g x y ∈ p := by
    intro x y
    simp only [g]
    split_ifs
    · exact hAp _
    · exact hAp _
    · exact univ_mem
  obtain ⟨V, hVp, hVg⟩ := hp I (hI ▸ Order.succ_le_of_lt hcK) g hg
  let Z : O → Set I := fun γ ↦ {x | V x ∈ (en γ : Ultrafilter K)}
  have hkey : ∀ γ, ∀ y ∈ Z γ, ∀ x ∈ Z γ, ∀ hxy : x < y, e y ⟨x, hxy⟩ < γ := by
    intro γ y hy x hx hxy
    have hmem : g x y ∈ (en γ : Ultrafilter K) :=
      mem_of_superset (inter_mem hx hy) (hVg x y hxy.ne)
    simp only [g, dite_eq_left hxy] at hmem
    by_contra hge
    exact hAavoid _ γ (le_of_not_gt hge) hmem
  have hZ : ∀ γ, #(Z γ) ≤ c := by
    intro γ
    apply card_le_of_card_Iio_lt
    intro y hy
    refine lt_of_le_of_lt ?_ (hIio γ)
    refine mk_le_of_injective (f := fun x : ↥(Z γ ∩ Iio y) ↦
      (⟨e y ⟨x.val, x.property.2⟩, hkey γ y hy x.val x.property.1 x.property.2⟩ : Iio γ)) ?_
    intro x x' hxx'
    have := (e y).injective (congrArg Subtype.val hxx')
    exact Subtype.ext (by simpa using this)
  have hU : #(⋃ γ, Z γ) < #I := by
    refine (mk_iUnion_le _).trans_lt ?_
    rw [hO, hI]
    exact (mul_le_mul' le_rfl (ciSup_le' hZ)).trans_lt
      ((mul_eq_self hinf).trans_lt (Order.lt_succ_of_not_isMax (not_isMax c)))
  obtain ⟨x, hx⟩ : (⋃ γ, Z γ)ᶜ.Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
    rw [hn, mk_univ] at hU
    exact hU.false
  refine ⟨V x, hVp x, fun u hu hVu ↦ hx (mem_iUnion.mpr ⟨en.symm ⟨u, hu⟩, ?_⟩)⟩
  simp only [Z, mem_ofPred_eq, Equiv.apply_symm_apply]
  exact hVu

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_007

-- Source: TbeOp0461/Unitary.lean
section _Consolidated_008

/-!
# The length function `‖1 - u‖` on a unitary group

On the unitary group `U(n) = Matrix.unitaryGroup (Fin n) ℂ`, with the `L²` operator norm on
matrices, the function `uLen u = ‖1 - u‖` is a Thom length (`isThomLength_uLen`): this is Lemma
2.1 of A. Thom, *Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013).

We also prove Thom's Lemma 3.2 (`exists_pow_uLen_le`): for every `ε > 0` there is `q` such that
every `u ∈ U(n)` has a power `u ^ m` with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. Thom argues with
the Haar measure of `U(n)`; we use a finite cover of the closed unit ball by balls of radius
`ε / 2` and the pigeonhole principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped Matrix.Norms.L2Operator commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- The length `‖1 - u‖` (operator norm) of a unitary matrix. -/
noncomputable def uLen {n : ℕ} (u : Matrix.unitaryGroup (Fin n) ℂ) : ℝ :=
  ‖(1 : Matrix (Fin n) (Fin n) ℂ) - (u : Matrix (Fin n) (Fin n) ℂ)‖

variable {n : ℕ}

local notation "Mat" => Matrix (Fin n) (Fin n) ℂ

/-- A unitary matrix has operator norm at most `1`. -/
theorem norm_coe_unitary_le (u : Matrix.unitaryGroup (Fin n) ℂ) : ‖(u : Mat)‖ ≤ 1 := by
  rcases subsingleton_or_nontrivial Mat with h | h
  · simp [Subsingleton.elim (u : Mat) 0]
  · exact (CStarRing.norm_coe_unitary u).le

/-- The inverse of a unitary matrix is its conjugate transpose. -/
theorem coe_inv_unitary (u : Matrix.unitaryGroup (Fin n) ℂ) :
    ((u⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = star (u : Mat) := rfl

/-- `‖1 - u‖ ≤ 2` for a unitary `u`. -/
theorem uLen_le_two (u : Matrix.unitaryGroup (Fin n) ℂ) : uLen u ≤ 2 := by
  unfold uLen
  have h1 := norm_coe_unitary_le (1 : Matrix.unitaryGroup (Fin n) ℂ)
  have h2 := norm_coe_unitary_le u
  rw [Submonoid.coe_one] at h1
  linarith [norm_sub_le (1 : Mat) (u : Mat)]

/-- `‖1 - u‖` is invariant under conjugation. -/
theorem uLen_conj (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h * g⁻¹) = uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h * g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (g : Mat) * ((1 : Mat) - (h : Mat)) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    rw [mul_sub, sub_mul, mul_one, hg, Submonoid.coe_mul, Submonoid.coe_mul]
  rw [e, CStarRing.norm_mul_coe_unitary, CStarRing.norm_coe_unitary_mul]

/-- `‖1 - g h‖ ≤ ‖1 - g‖ + ‖1 - h‖`. -/
theorem uLen_mul_le (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h) ≤ uLen g + uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((1 : Mat) - (g : Mat)) + (g : Mat) * ((1 : Mat) - (h : Mat)) := by
    simp only [Submonoid.coe_mul, mul_sub, mul_one]; abel
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [CStarRing.norm_coe_unitary_mul]

/-- The commutator estimate `‖1 - ⁅g, h⁆‖ ≤ 2 ‖1 - g‖ ‖1 - h‖` (Thom, Lemma 2.1). -/
theorem uLen_comm (g h : Matrix.unitaryGroup (Fin n) ℂ) :
    uLen ⁅g, h⁆ ≤ 2 * uLen g * uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((⁅g, h⁆ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h)) *
        ((g⁻¹ * h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    have hh : (h : Mat) * ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    simp only [commutatorElement_def, Submonoid.coe_mul]
    have e2 : ((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h) =
        (h : Mat) * g - (g : Mat) * h := by noncomm_ring
    rw [e2, sub_mul]
    have e3 : (h : Mat) * g * (((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat)) = 1 := by
      rw [mul_assoc, ← mul_assoc (g : Mat), hg, one_mul, hh]
    rw [e3]
    simp only [mul_assoc]
  rw [e, CStarRing.norm_mul_coe_unitary]
  refine (norm_sub_le _ _).trans ?_
  have a1 := norm_mul_le ((1 : Mat) - h) ((1 : Mat) - g)
  have a2 := norm_mul_le ((1 : Mat) - g) ((1 : Mat) - h)
  nlinarith

/-- `u ↦ ‖1 - u‖` is a Thom length on `U(n)` (Thom, Lemma 2.1). -/
theorem isThomLength_uLen : IsThomLength (uLen (n := n)) where
  nonneg _ := norm_nonneg _
  le_two := uLen_le_two
  conj := uLen_conj
  mul_le := uLen_mul_le
  comm := uLen_comm

/-- The distance between two powers of a unitary is the length of a power. -/
theorem norm_pow_sub_pow (u : Matrix.unitaryGroup (Fin n) ℂ) {i j : ℕ} (hij : i ≤ j) :
    ‖((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) - ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) :
      Mat)‖ = uLen (u ^ (j - i)) := by
  unfold uLen
  have e : ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((u ^ (j - i) : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    rw [← Submonoid.coe_mul, ← pow_add, Nat.add_sub_cancel' hij]
  rw [e, ← mul_one ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat), mul_assoc, one_mul, ← mul_sub,
    CStarRing.norm_coe_unitary_mul]

/-- **Thom's Lemma 3.2.** For `ε > 0` there is `q` such that every unitary `u` has a power `u ^ m`
with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. -/
theorem exists_pow_uLen_le {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℕ, ∀ u : Matrix.unitaryGroup (Fin n) ℂ, ∃ m, 1 ≤ m ∧ m ≤ q ∧ uLen (u ^ m) ≤ ε := by
  have htb : TotallyBounded (Metric.closedBall (0 : Mat) 1) :=
    (isCompact_closedBall (0 : Mat) 1).totallyBounded
  obtain ⟨t, htf, hcov⟩ := Metric.totallyBounded_iff.1 htb (ε / 2) (by positivity)
  classical
  refine ⟨htf.toFinset.card, fun u => ?_⟩
  have hmem : ∀ i : ℕ, ∃ c ∈ t, ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈
      Metric.ball c (ε / 2) := by
    intro i
    have : ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈ Metric.closedBall (0 : Mat) 1 := by
      rw [Metric.mem_closedBall, dist_zero_right]
      exact norm_coe_unitary_le _
    have := hcov this
    rw [Set.mem_iUnion₂] at this
    obtain ⟨c, hc, hb⟩ := this
    exact ⟨c, hc, hb⟩
  choose c hct hcb using hmem
  obtain ⟨i, hi, j, hj, hne, heq⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (htf.toFinset.card + 1)) (t := htf.toFinset) (f := c)
    (by simp) (fun i _ => htf.mem_toFinset.2 (hct i))
  simp only [Finset.mem_range] at hi hj
  have key : ∀ a b : ℕ, a < b → b < htf.toFinset.card + 1 → c a = c b →
      ∃ m, 1 ≤ m ∧ m ≤ htf.toFinset.card ∧ uLen (u ^ m) ≤ ε := by
    intro a b hab hb hc
    refine ⟨b - a, by omega, by omega, ?_⟩
    rw [← norm_pow_sub_pow u hab.le, ← dist_eq_norm]
    have h1 := hcb a
    have h2 := hcb b
    rw [hc] at h1
    rw [Metric.mem_ball] at h1 h2
    linarith [dist_triangle_right ((u ^ a : Matrix.unitaryGroup (Fin n) ℂ) : Mat)
      ((u ^ b : Matrix.unitaryGroup (Fin n) ℂ) : Mat) (c b)]
  rcases lt_or_gt_of_ne hne with h | h
  · exact key i j h hj heq
  · exact key j i h hi heq.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end
end _Consolidated_008

-- Source: TbeOp0465/Action.lean
section _Consolidated_009

/-!
# Continuity of the action of the lifted shifts

We prove that the acting group `Gsub` (with the topology of pointwise convergence) acts jointly
continuously on the ultrametric space `Pt` (`continuous_act`).

The key estimate (`dist_lift_le`) is a version of Pestov's observation (*A topological
transformation group without non-trivial equivariant compactifications*, Adv. Math. 311 (2017),
proof of Lemma 5.2) that a transformation cannot increase small distances by more than a factor of
two: in a small ball around `p`, a lift `lift a` moves points by at most `2 ^ (E + 1)` times the
radius, where `E` bounds the shifts of the (at most two) slots attached to `p`. Fixing finitely
many points of these slots fixes the shifts, which gives joint continuity.

The details are our own (the tree ultrametric replaces Pestov's path pseudometrics).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

theorem shiftPos_outerPos (e : Bool → ℕ → ℤ) (s : Bool) (k : ℕ) :
    shiftPos e (outerPos s k) = outerPos s k := by
  cases k <;> rfl

theorem fan_ne_root (x y : Pt) (n : ℕ) (p : Pos) : Pt.fan x y n p ≠ .base false := by
  intro h; cases h

theorem lift_fan_ne_root (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (Pt.fan x y n p) ≠ .base false := by
  rw [lift_fan]; exact fan_ne_root _ _ _ _

/-- A tip or a mark keeps its weight and is sent to a child of the image of its parent. -/
theorem dist_lift_par_of_not_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos)
    (hp : ∀ s k j, p ≠ .slot s k j) :
    dist (lift a (.fan x y n p)) (lift a (par (.fan x y n p))) = wt (.fan x y n p) := by
  cases p with
  | slot s k j => exact absurd rfl (hp s k j)
  | tip =>
    have : lift a (par (.fan x y n .tip)) = par (lift a (.fan x y n .tip)) := rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl
  | mark s k =>
    have : lift a (par (.fan x y n (.mark s k))) = par (lift a (.fan x y n (.mark s k))) := by
      cases s <;> rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl

theorem lift_fan_mark (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (.mark s k)) = .fan (lift a x) (lift a y) n (.mark s k) := rfl

theorem lift_fan_outer (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (outerPos s k)) = .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [lift_fan, shiftPos_outerPos]

theorem par_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    par (.fan x y n (.slot s k j)) =
      if j ≤ 0 then .fan x y n (.mark s k) else .fan x y n (outerPos s k) := rfl

theorem lift_par_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    lift a (par (.fan x y n (.slot s k j))) =
      if j ≤ 0 then .fan (lift a x) (lift a y) n (.mark s k)
      else .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [par_slot]; split_ifs
  · rfl
  · exact lift_fan_outer _ _ _ _ _ _

theorem wt_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    wt (.fan x y n (.slot s k j)) = 2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs := rfl

/-- A slot point whose shift does not cross zero stays a child of the image of its parent. -/
theorem dist_lift_par_slot_same (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (h : j ≤ 0 ↔ j + a (x, y, n, s, k) ≤ 0) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + a (x, y, n, s, k)).natAbs := by
  have hl : lift a (.fan x y n (.slot s k j)) =
      .fan (lift a x) (lift a y) n (.slot s k (j + a (x, y, n, s, k))) := rfl
  have : lift a (par (.fan x y n (.slot s k j))) = par (lift a (.fan x y n (.slot s k j))) := by
    rw [lift_par_slot, hl, par_slot]
    by_cases hj : j ≤ 0
    · simp only [hj, (h.1 hj), ↓reduceIte]
    · have hj' : ¬ j + a (x, y, n, s, k) ≤ 0 := fun h' => hj (h.2 h')
      simp only [hj, hj', ↓reduceIte]
  rw [this, dist_par (lift_fan_ne_root _ _ _ _ _), hl, wt_slot]
  push_cast; rfl

theorem dist_mark_mark (X Y : Pt) (n : ℕ) (s : Bool) (k k' : ℕ) :
    dist (Pt.fan X Y n (.mark s k)) (Pt.fan X Y n (.mark s k')) ≤
      max ((2⁻¹ : ℝ) ^ (k + 1)) (2⁻¹ ^ (k' + 1)) := by
  have := dist_le_of_par_eq (fan_ne_root X Y n (.mark s k)) (fan_ne_root X Y n (.mark s k'))
    (by cases s <;> rfl)
  simpa [wt] using this

/-- A slot point next to marks only moves by at most `2⁻¹ ^ k` from the image of its parent. -/
theorem dist_lift_par_slot_le (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (hk : 1 ≤ k) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) ≤
      (2⁻¹ : ℝ) ^ k := by
  obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  set X := lift a x
  set Y := lift a y
  set j' := j + a (x, y, n, s, k + 1)
  have hl : lift a (.fan x y n (.slot s (k + 1) j)) = .fan X Y n (.slot s (k + 1) j') := rfl
  have hpar : par (Pt.fan X Y n (.slot s (k + 1) j')) =
      if j' ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := rfl
  have hlp : lift a (par (.fan x y n (.slot s (k + 1) j))) =
      if j ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := by
    rw [lift_par_slot]; rfl
  have h2 : (2⁻¹ : ℝ) ^ (k + 1 + 1) ≤ 2⁻¹ ^ (k + 1) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hw : (wt (Pt.fan X Y n (.slot s (k + 1) j')) : ℝ) ≤ 2⁻¹ ^ (k + 1) := by
    rw [wt_slot]; push_cast
    calc (2⁻¹ : ℝ) ^ (k + 1 + 2) * 2⁻¹ ^ j'.natAbs ≤ 2⁻¹ ^ (k + 1 + 2) * 1 := by
          gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
      _ ≤ 2⁻¹ ^ (k + 1) := by
          rw [mul_one]; exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hmm : ∀ k₁ k₂ : ℕ, k₁ ∈ ({k, k + 1} : Set ℕ) → k₂ ∈ ({k, k + 1} : Set ℕ) →
      dist (Pt.fan X Y n (.mark s k₁)) (Pt.fan X Y n (.mark s k₂)) ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
    intro k₁ k₂ h₁ h₂
    refine (dist_mark_mark X Y n s k₁ k₂).trans (max_le ?_ ?_)
    · rcases h₁ with rfl | rfl
      · exact le_rfl
      · exact h2
    · rcases h₂ with rfl | rfl
      · exact le_rfl
      · exact h2
  rw [hl, hlp]
  calc dist (Pt.fan X Y n (.slot s (k + 1) j')) _
      ≤ max (dist (Pt.fan X Y n (.slot s (k + 1) j')) (par (Pt.fan X Y n (.slot s (k + 1) j'))))
          (dist (par (Pt.fan X Y n (.slot s (k + 1) j')))
            (if j ≤ 0 then Pt.fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k))) :=
        dist_le_max _ _ _
    _ ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
        refine max_le ?_ ?_
        · rw [dist_par (fan_ne_root _ _ _ _)]; exact hw
        · rw [hpar]
          split_ifs
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)

/-- The slots attached to a point (whose points have it as parent). -/
def adj : Pt → Finset Slot
  | .fan x y n (.mark s k) => {(x, y, n, s, k), (x, y, n, s, k + 1)}
  | .fan x y n .tip => {(x, y, n, false, 0), (x, y, n, true, 0)}
  | _ => ∅

theorem mem_adj_of_par_eq {x y : Pt} {n : ℕ} {s : Bool} {k : ℕ} {j : ℤ} {p : Pt}
    (h : par (.fan x y n (.slot s k j)) = p) : (x, y, n, s, k) ∈ adj p := by
  subst h
  rw [par_slot]
  split_ifs
  · simp [adj]
  · cases k with
    | zero => cases s <;> simp [outerPos, adj]
    | succ k => simp [outerPos, adj]

theorem natAbs_add_ge (j d : ℤ) : j.natAbs ≤ (j + d).natAbs + d.natAbs := by omega

/-- The key estimate: in a small ball around `p`, `lift a` moves points by at most
`2 ^ (E + 1)` times the radius, where `E` bounds the shifts of the slots attached to `p`. -/
theorem dist_lift_le (a : Slot → ℤ) (p : Pt) (E : ℕ)
    (hE : ∀ t ∈ adj p, (a t).natAbs ≤ E) {η : ℝ} (hη0 : 0 ≤ η) (hη1 : η ≤ 1 / 2)
    (hη2 : η ≤ wt p * 2⁻¹ ^ (E + 3)) (q : Pt) (hpq : p ∈ anc q)
    (hw : ∀ r ∈ anc q, r ∉ anc p → (wt r : ℝ) < η) :
    dist (lift a q) (lift a p) ≤ 2 ^ (E + 1) * η := by
  have hpow : (1 : ℝ) ≤ 2 ^ (E + 1) := one_le_pow₀ (by norm_num)
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at hpq
    subst hpq; simp only [dist_self]; positivity
  | hs q hq ih =>
    by_cases hqp : q = p
    · subst hqp; simp only [dist_self]; positivity
    have hqp' : q ∉ anc p := fun h => by
      rcases eq_or_rank_lt_of_mem_anc h with h | h
      · exact hqp h
      rcases eq_or_rank_lt_of_mem_anc hpq with h' | h'
      · exact hqp h'.symm
      · omega
    have hwq : (wt q : ℝ) < η := hw q (mem_anc_self q) hqp'
    have hpq' : p ∈ anc (par q) := by
      rw [anc_eq hq, Finset.mem_insert] at hpq
      exact hpq.resolve_left (Ne.symm hqp)
    have hsub : anc (par q) ⊆ anc q := anc_subset_of_mem
      (by rw [anc_eq hq]; exact Finset.mem_insert_of_mem (mem_anc_self _))
    have ih' := ih hpq' (fun r hr hr' => hw r (hsub hr) hr')
    -- the step from `q` to its parent
    have step : dist (lift a q) (lift a (par q)) ≤ 2 ^ (E + 1) * η := by
      cases q with
      | base b =>
        cases b
        · exact absurd rfl hq
        · have : dist (lift a (.base true)) (lift a (par (.base true))) = 1 := by
            have := dist_par (q := .base true) (by simp)
            simpa [lift, par, wt] using this
          rw [this]
          have : (wt (Pt.base true) : ℝ) = 1 := by simp [wt]
          linarith [hwq, this, hη1]
      | fan x y n p' =>
        cases p' with
        | tip =>
          rw [dist_lift_par_of_not_slot a x y n .tip (by intros; simp)]
          nlinarith
        | mark s k =>
          rw [dist_lift_par_of_not_slot a x y n (.mark s k) (by intros; simp)]
          nlinarith
        | slot s k j =>
          by_cases hpar : par (.fan x y n (.slot s k j)) = p
          · -- first step: the shift is bounded by `E`
            have hd := hE _ (mem_adj_of_par_eq hpar)
            set d := a (x, y, n, s, k)
            have hwp : (wt p : ℝ) ≤ 2⁻¹ ^ k := by
              rw [← hpar, par_slot]
              split_ifs
              · simp only [wt]; push_cast
                exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
              · cases k with
                | zero => simp [outerPos, wt]
                | succ k => simp [outerPos, wt]
            have hwq' : (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ j.natAbs < 2⁻¹ ^ k * 2⁻¹ ^ (E + 3) := by
              have := hwq; rw [wt_slot] at this; push_cast at this
              calc _ < η := this
                _ ≤ wt p * 2⁻¹ ^ (E + 3) := hη2
                _ ≤ _ := by gcongr
            have hj : E + 1 < j.natAbs := by
              rw [← pow_add, ← pow_add] at hwq'
              have := (pow_lt_pow_iff_right_of_lt_one₀ (by norm_num : (0 : ℝ) < 2⁻¹)
                (by norm_num)).1 hwq'
              omega
            have hsame : j ≤ 0 ↔ j + d ≤ 0 := by omega
            rw [dist_lift_par_slot_same a x y n s k j hsame]
            have h1 : (2⁻¹ : ℝ) ^ (j + d).natAbs ≤ 2 ^ E * 2⁻¹ ^ j.natAbs := by
              have hle : j.natAbs ≤ (j + d).natAbs + E := by omega
              calc (2⁻¹ : ℝ) ^ (j + d).natAbs
                  = 2 ^ E * 2⁻¹ ^ ((j + d).natAbs + E) := by
                    rw [pow_add, mul_comm (2⁻¹ ^ _ : ℝ), ← mul_assoc, ← mul_pow]; norm_num
                _ ≤ 2 ^ E * 2⁻¹ ^ j.natAbs :=
                    mul_le_mul_of_nonneg_left
                      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hle) (by positivity)
            have hwq2 := hwq; rw [wt_slot] at hwq2; push_cast at hwq2
            calc (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + d).natAbs
                ≤ 2⁻¹ ^ (k + 2) * (2 ^ E * 2⁻¹ ^ j.natAbs) := by gcongr
              _ = 2 ^ E * (2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs) := by ring
              _ ≤ 2 ^ E * η := by gcongr
              _ ≤ 2 ^ (E + 1) * η := by
                  gcongr
                  · norm_num
                  · omega
          · -- later steps: the parent has small weight
            have hpar' : par (.fan x y n (.slot s k j)) ∉ anc p := fun h => by
              rcases eq_or_rank_lt_of_mem_anc h with h | h
              · exact hpar h
              rcases eq_or_rank_lt_of_mem_anc hpq' with h' | h'
              · exact hpar h'.symm
              · omega
            have hwpar : (wt (par (.fan x y n (.slot s k j))) : ℝ) < η :=
              hw _ (hsub (mem_anc_self _)) hpar'
            have hwpar' : (wt (par (.fan x y n (.slot s k j))) : ℝ) < 1 / 2 :=
              lt_of_lt_of_le hwpar hη1
            rw [par_slot] at hwpar hwpar'
            split_ifs at hwpar hwpar' with hj
            · -- parent `mark s k`, so `k ≥ 1`
              simp only [wt] at hwpar hwpar'; push_cast at hwpar hwpar'
              have hk : 1 ≤ k := by
                by_contra hk
                have : k = 0 := by omega
                subst this; norm_num at hwpar'
              refine (dist_lift_par_slot_le a x y n s k j hk).trans ?_
              have : (2⁻¹ : ℝ) ^ k = 2 * 2⁻¹ ^ (k + 1) := by rw [pow_succ]; ring
              rw [this]
              have h4 : (2 : ℝ) ≤ 2 ^ (E + 1) := by
                calc (2 : ℝ) = 2 ^ 1 := by norm_num
                  _ ≤ 2 ^ (E + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
              nlinarith
            · -- parent the outer mark (the tip is excluded by its weight)
              cases k with
              | zero => simp [outerPos, wt] at hwpar'; norm_num at hwpar'
              | succ k =>
                simp only [outerPos, wt] at hwpar; push_cast at hwpar
                refine (dist_lift_par_slot_le a x y n s (k + 1) j (by omega)).trans ?_
                nlinarith
    calc dist (lift a q) (lift a p)
        ≤ max (dist (lift a q) (lift a (par q))) (dist (lift a (par q)) (lift a p)) :=
          dist_le_max _ _ _
      _ ≤ 2 ^ (E + 1) * η := max_le step ih'

/-- The action of the acting group on `Pt`. -/
def act (g : Gsub) (p : Pt) : Pt := (g : Equiv.Perm Pt) p

/-- Points of the slots attached to `p`, used to pin down the shifts near `p`. -/
def pins (p : Pt) : Finset Pt :=
  (adj p).image fun t => .fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)

theorem eq_of_agree_pin {a b : Slot → ℤ} {t : Slot}
    (h : lift a (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)) =
      lift b (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))) : a t = b t := by
  simp only [lift, shiftPos, zero_add, Pt.fan.injEq, Pos.slot.injEq, true_and] at h
  exact h.2.2

theorem continuous_act : Continuous fun x : Gsub × Pt => act x.1 x.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨σ0, p0⟩ => ?_
  obtain ⟨a0, ha0⟩ := exists_lift σ0
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  set E : ℕ := ∑ t ∈ adj p0, (a0 t).natAbs
  set η : ℝ := min (1 / 2) (min (wt p0 * 2⁻¹ ^ (E + 3)) (ε / 2 ^ (E + 2)))
  have hηpos : 0 < η := by
    have := wt_pos p0
    simp only [η, lt_min_iff]
    refine ⟨by norm_num, by positivity, by positivity⟩
  have hη1 : η ≤ 1 / 2 := min_le_left _ _
  have hη2 : η ≤ wt p0 * 2⁻¹ ^ (E + 3) := (min_le_right _ _).trans (min_le_left _ _)
  have hη3 : η ≤ ε / 2 ^ (E + 2) := (min_le_right _ _).trans (min_le_right _ _)
  have hηw : η ≤ wt p0 := hη2.trans (mul_le_of_le_one_right (wt p0).property
    (pow_le_one₀ (by norm_num) (by norm_num)))
  have hW := setOf_agree_mem_nhds σ0 (insert p0 (pins p0))
  have hB : Metric.ball p0 η ∈ 𝓝 p0 := Metric.ball_mem_nhds p0 hηpos
  rw [nhds_prod_eq]
  filter_upwards [prod_mem_prod hW hB] with ⟨g, q⟩ ⟨hg, hq⟩
  simp only [Set.mem_ofPred_eq, Finset.mem_insert] at hg
  simp only [Metric.mem_ball] at hq
  obtain ⟨a, ha⟩ := exists_lift g
  have hgp : (g : Equiv.Perm Pt) p0 = (σ0 : Equiv.Perm Pt) p0 := hg p0 (Or.inl rfl)
  have hE : ∀ t ∈ adj p0, (a t).natAbs ≤ E := by
    intro t ht
    have hpin := hg (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))
      (Or.inr (Finset.mem_image_of_mem _ ht))
    rw [ha, ha0] at hpin
    rw [eq_of_agree_pin hpin]
    exact Finset.single_le_sum (f := fun t => (a0 t).natAbs) (fun _ _ => Nat.zero_le _) ht
  obtain ⟨hanc, hw⟩ := mem_anc_of_dist_lt hq hηw
  have key := dist_lift_le a p0 E hE hηpos.le hη1 hη2 q hanc hw
  change dist ((g : Equiv.Perm Pt) q) ((σ0 : Equiv.Perm Pt) p0) < ε
  rw [← hgp, ha]
  calc dist (lift a q) (lift a p0) ≤ 2 ^ (E + 1) * η := key
    _ ≤ 2 ^ (E + 1) * (ε / 2 ^ (E + 2)) := by gcongr
    _ = ε / 2 := by rw [pow_succ 2 (E + 1)]; field_simp
    _ < ε := by linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end
end _Consolidated_009

-- Source: TbeOp0532/Charts.lean
section _Consolidated_010

/-!
# Compact charts for the graph space

Keep the points with at least one false bit. On the chart where bit α is false, the time, marker
sequence and first α+1 bits recover the point. This makes each chart compact and first
countable. Every countable set misses a common bit and therefore has compact closure.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The clopen part of the compactification on which a chosen bit vanishes. -/
def chart (a : OmegaOne) : Set (Z m) := {p | p.val.2.2 a = false}

omit [CompactSpace D] [T2Space D] in
/-- A single bit defines a clopen chart. -/
theorem clopen_chart (a : OmegaOne) : IsClopen (chart m a) :=
  (isClopen_discrete ({false} : Set Bool)).preimage
    ((continuous_apply a).comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

instance z_compact : CompactSpace (Z m) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
instance chart_compact (a : OmegaOne) : CompactSpace (chart m a) :=
  isCompact_iff_compactSpace.mp (clopen_chart m a).isClosed.isCompact

/-- Projection to time, sequence, and bits up to the chart index. -/
def proj (a : OmegaOne) (p : chart m a) : OnePoint ℕ × Seq D × (Iic a → Bool) :=
  (p.val.val.1,p.val.val.2.1,fun i ↦ p.val.val.2.2 i)

omit [CompactSpace D] [T2Space D] in
/-- The coordinate projection of a chart is continuous. -/
theorem cont_proj (a : OmegaOne) : Continuous (proj m a) := by unfold proj; fun_prop

include hm in
/-- The retained countably many bits suffice to recover any point of this chart. -/
theorem inj_proj (a : OmegaOne) : Injective (proj m a) := by
  intro p q eqn
  have htime := congrArg Prod.fst eqn
  have hz := congrArg (fun x ↦ x.2.1) eqn
  have htime' : p.val.val.1 = q.val.val.1 := htime
  have hi (i : Iic a) := congrArg (fun x ↦ x.2.2 i) eqn
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext htime'
  change p.val.val.2.1 = q.val.val.2.1 at hz
  apply Prod.ext hz
  funext i
  by_cases ia : i ≤ a
  · exact hi ⟨i,ia⟩
  by_cases hp : p.val.val.1 = ∞
  · have p0 : p.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m p.val.property hp (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans p.property : true = false)
    have q0 : q.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m q.val.property (htime'.symm.trans hp) (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans q.property : true = false)
    exact p0.trans q0.symm
  · obtain ⟨n,hn⟩ : p.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : p.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact hp hh
    obtain ⟨z,hp⟩ := finite_slice m hm p.val.property hn.symm
    obtain ⟨z',hq⟩ := finite_slice m hm q.val.property (htime'.symm.trans hn.symm)
    have hzz : z = z' := by
      simpa only [←hp,←hq,graph] using hz
    rw [←hp,←hq,hzz]

include hm in
/-- A chart inherits first countability from its smaller ambient product. -/
theorem chart_fc [FirstCountableTopology D] (a : OmegaOne) :
    FirstCountableTopology (chart m a) := by
  let : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact ((cont_proj m a).isClosedEmbedding (inj_proj m hm a)).isEmbedding.firstCountableTopology

omit [CompactSpace D] [T2Space D] in
/-- Every point of a chart belongs to the example. -/
theorem chart_sub (a : OmegaOne) : chart m a ⊆ Xset m := fun _ hp ↦ ⟨a,hp⟩

include hm in
/-- The open chart neighborhoods give countable local bases. -/
theorem space_fc [FirstCountableTopology D] : FirstCountableTopology (X m) := by
  constructor
  intro x
  obtain ⟨a,ha⟩ := x.property
  let y : chart m a := ⟨x.val,ha⟩
  let : FirstCountableTopology (chart m a) := chart_fc m hm a
  have e := Topology.IsOpenEmbedding.inclusion (chart_sub m a)
    ((clopen_chart m a).isOpen.preimage continuous_subtypeVal)
  change (𝓝 (inclusion (chart_sub m a) y)).IsCountablyGenerated
  rw [← e.map_nhds_eq]
  infer_instance

include hm in
/-- Each point of the example has countably many true bits. -/
theorem countable_bits (hi : Injective m) (x : X m) :
    {i | x.val.val.2.2 i = true}.Countable := by
  by_cases h : x.val.val.1 = ∞
  · obtain ⟨a,ha⟩ := x.property
    refine (OmegaOne.countable_Iic a).mono ?_
    intro i hx
    change i ≤ a
    by_contra! hh
    have h1 := remainder_order m x.val.property h hh hx
    exact nomatch (h1.symm.trans ha : true = false)
  · obtain ⟨n,hn⟩ : x.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : x.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact h hh
    obtain ⟨z,hz⟩ := finite_slice m hm x.val.property hn.symm
    simpa only [←hz,graph] using small_code m hi n z

/-- The chart as a subset of the example. -/
def inChart (a : OmegaOne) : Set (X m) := Subtype.val ⁻¹' chart m a

omit [T2Space D] in
/-- The false-bit chart is compact in the example. -/
theorem compact_inChart (a : OmegaOne) : IsCompact (inChart m a) := by
  have eqn : range (inclusion (chart_sub m a)) = inChart m a := Set.range_inclusion _
  exact eqn ▸ isCompact_range (continuous_inclusion (chart_sub m a))

include hm in
/-- Every countable set is contained in a compact chart and has compact closure. -/
theorem omega_bounded (hi : Injective m) (C : Set (X m)) (hc : C.Countable) :
    IsCompact (closure C) := by
  let S := ⋃ x ∈ C, {i | x.val.val.2.2 i = true}
  have hs : S.Countable := hc.biUnion fun x _ ↦ countable_bits m hm hi x
  obtain ⟨a,ha⟩ := (Set.ne_univ_iff_exists_notMem S).mp (fun e ↦ not_countable_univ (e ▸ hs))
  have sub : C ⊆ inChart m a := by
    intro x hx
    change x.val.val.2.2 a = false
    by_contra! h
    exact ha (mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨hx,Bool.eq_true_of_not_eq_false h⟩⟩)
  exact (compact_inChart m a).of_isClosed_subset isClosed_closure
    (closure_minimal sub (compact_inChart m a).isClosed)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

end
end
end _Consolidated_010

-- Source: TbeOp0635/SigmaCompact.lean
section _Consolidated_011

/-!
# Lindelöf scattered subsets of compact spaces with point-countable families are σ-compact

Let `K` be a compact Hausdorff space such that for every point `p` there is a family of open
`F_σ` sets avoiding `p`, covering `K \ {p}`, and point-countable. Then every Lindelöf scattered
subset of `K` is σ-compact.

This is the argument of the proof of Theorem 1.2 of Avilés and Krupski, specialised to a compact
ambient space carrying the required families (for a compact subset of a Σ-product of real lines
the families are their sets `U_{ξ,n}`; there is then no need for the compactifications `K_γ`).
Their induction on the Cantor–Bendixson rank of the subspace is organised here as a minimal
counterexample: call a point `y ∈ Y` *good* if some open `W ∋ y` has `closure W ∩ Y` σ-compact.
If some point is not good, an isolated non-good point `p` and a closed neighbourhood of it give a
Lindelöf scattered set in which only `p` can fail to be good, and the successor step of their
proof (Lemma 2.4, then Lemma 2.3, then compactness) shows that `p` is good after all.

Lemma 2.3 (Tkachuk's Lemma 3.1, whose proof is not reproduced by Avilés and Krupski; Tkachuk's
paper was not read) is proved here by the standard argument with decreasing open approximations.

## Main results

* `isGδ_of_pointFinite`: Lemma 2.3.
* `isSigmaCompact_of_good`: the successor step.
* `isSigmaCompact_of_isLindelof_of_isScatteredSet`: the theorem.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.3 and the proof of
  Theorem 1.2.
* V. V. Tkachuk, *Lindelöf scattered subspaces of nice σ-products are σ-compact*, Houston J.
  Math. 48 (2022) 171–181, Lemma 3.1 (cited via Avilés and Krupski; not read).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- **Lemma 2.3** (Tkachuk). If `G t` are `G_δ` sets missing `X`, with an open expansion `V t`
point-finite on `X`, then some `G_δ` set contains every `G t` and misses `X`. -/
theorem isGδ_of_pointFinite {ι : Type} {X : Set K} (V G : ι → Set K)
    (hV : ∀ t, IsOpen (V t)) (hG : ∀ t, IsGδ (G t)) (hGV : ∀ t, G t ⊆ V t)
    (hGX : ∀ t, Disjoint (G t) X) (hfin : ∀ x ∈ X, {t | x ∈ V t}.Finite) :
    ∃ G' : Set K, IsGδ G' ∧ (⋃ t, G t) ⊆ G' ∧ Disjoint G' X := by
  classical
  choose O hO hGO using fun t ↦ isGδ_iff_eq_iInter_nat.1 (hG t)
  let P : ι → ℕ → Set K := fun t n ↦ V t ∩ ⋂ i ∈ Finset.range (n + 1), O t i
  have hP : ∀ t n, IsOpen (P t n) := fun t n ↦
    (hV t).inter (isOpen_biInter_finset fun i _ ↦ hO t i)
  refine ⟨⋂ n, ⋃ t, P t n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun t ↦ hP t n,
    ?_, ?_⟩
  · intro y hy
    obtain ⟨t, hyt⟩ := mem_iUnion.1 hy
    have hyO : y ∈ ⋂ n, O t n := hGO t ▸ hyt
    exact mem_iInter.2 fun n ↦ mem_iUnion.2 ⟨t, hGV t hyt,
      mem_iInter₂.2 fun i _ ↦ mem_iInter.1 hyO i⟩
  · rw [Set.disjoint_left]
    intro x hxG hxX
    have hnot : ∀ t, x ∈ V t → ∃ i, x ∉ O t i := by
      intro t _
      by_contra hcon
      push Not at hcon
      have : x ∈ G t := hGO t ▸ mem_iInter.2 hcon
      exact Set.disjoint_left.1 (hGX t) this hxX
    choose! idx hidx using hnot
    let N := (hfin x hxX).toFinset.sup idx
    obtain ⟨t, hxV, hxO⟩ := mem_iUnion.1 (mem_iInter.1 hxG N)
    have hle : idx t ≤ N := Finset.le_sup ((hfin x hxX).mem_toFinset.2 hxV)
    exact hidx t hxV (mem_iInter₂.1 hxO (idx t) (Finset.mem_range.2 (Nat.lt_succ_of_le hle)))

/-- The intersection of a σ-compact set with a closed set is σ-compact. -/
theorem IsSigmaCompact.inter_isClosed {s t : Set K} (hs : IsSigmaCompact s)
    (ht : IsClosed t) : IsSigmaCompact (s ∩ t) := by
  obtain ⟨c, hc, rfl⟩ := hs
  exact ⟨fun n ↦ c n ∩ t, fun n ↦ (hc n).inter_right ht, by rw [iUnion_inter]⟩

/-- A point `y` of `Y` is *good* if it has an open neighbourhood `W` with `closure W ∩ Y`
σ-compact. -/
def IsGoodPoint (Y : Set K) (y : K) : Prop :=
  ∃ W : Set K, IsOpen W ∧ y ∈ W ∧ IsSigmaCompact (closure W ∩ Y)

/-- If every point of `F ∩ Y` is good, `F` is closed and `Y` is Lindelöf, then `F ∩ Y` is
σ-compact. -/
theorem isSigmaCompact_inter_of_good {Y F : Set K} (hY : IsLindelof Y) (hF : IsClosed F)
    (hgood : ∀ y ∈ Y ∩ F, IsGoodPoint Y y) : IsSigmaCompact (F ∩ Y) := by
  choose W hWo hyW hWs using hgood
  let W' : ↥(Y ∩ F) → Set K := fun y ↦ W y.val y.property
  obtain ⟨r, hr, hcov⟩ := (hY.inter_right hF).elim_countable_subcover W'
    (fun y ↦ hWo _ _) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyW y hy⟩
  have heq : F ∩ Y = ⋃ y ∈ r, (closure (W' y) ∩ Y) ∩ F := by
    apply Subset.antisymm
    · intro z hz
      obtain ⟨y, hyr, hzy⟩ := mem_iUnion₂.1 (hcov ⟨hz.2, hz.1⟩)
      exact mem_iUnion₂.2 ⟨y, hyr, ⟨subset_closure hzy, hz.2⟩, hz.1⟩
    · exact iUnion₂_subset fun y _ _ ⟨⟨_, hzY⟩, hzF⟩ ↦ ⟨hzF, hzY⟩
  rw [heq]
  exact isSigmaCompact_biUnion hr fun y _ ↦ IsSigmaCompact.inter_isClosed (hWs _ _) hF

/-- A family of open `F_σ` sets avoiding `p`, covering the complement of `p`, and
point-countable: the family `U` of the proof of Theorem 1.2 of Avilés and Krupski. -/
def IsPointFamily (p : K) (𝒰 : Set (Set K)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U ∧ ∃ F : ℕ → Set K, (∀ n, IsClosed (F n) ∧ p ∉ F n) ∧ U = ⋃ n, F n) ∧
    ⋃₀ 𝒰 = {p}ᶜ ∧ ∀ x, {U ∈ 𝒰 | x ∈ U}.Countable

/-- A set whose complement in a compact space is a `G_δ` set is σ-compact. -/
theorem isSigmaCompact_of_isGδ_compl [CompactSpace K] {Y : Set K} (h : IsGδ Yᶜ) :
    IsSigmaCompact Y := by
  obtain ⟨O, hO, hYO⟩ := isGδ_iff_eq_iInter_nat.1 h
  refine ⟨fun n ↦ (O n)ᶜ, fun n ↦ (hO n).isClosed_compl.isCompact, ?_⟩
  rw [← compl_iInter, ← hYO, compl_compl]

/-- **The successor step of the proof of Theorem 1.2.** Let `Y` be a Lindelöf scattered subset of
a compact Hausdorff space, `p ∈ Y`, and suppose that every point of `Y` other than `p` is good and
that `p` has a family as in `IsPointFamily`. Then `Y` is σ-compact. -/
theorem isSigmaCompact_of_good [CompactSpace K] [T2Space K] {Y : Set K} {p : K}
    (hY : IsLindelof Y) (hsc : IsScatteredSet Y) (hp : p ∈ Y)
    (hgood : ∀ y ∈ Y, y ≠ p → IsGoodPoint Y y) {𝒰 : Set (Set K)} (h𝒰 : IsPointFamily p 𝒰) :
    IsSigmaCompact Y := by
  obtain ⟨hU, hcov, hcount⟩ := h𝒰
  -- traces of members of `𝒰` are σ-compact
  have htr : ∀ U ∈ 𝒰, IsSigmaCompact (U ∩ Y) := by
    intro U hU𝒰
    obtain ⟨-, F, hF, rfl⟩ := hU U hU𝒰
    rw [iUnion_inter]
    exact isSigmaCompact_iUnion _ fun n ↦
      isSigmaCompact_inter_of_good hY (hF n).1 fun y hy ↦
        hgood y hy.1 fun hyp ↦ (hF n).2 (hyp ▸ hy.2)
  choose! k hkc hkeq using htr
  have hdata : AlsterData Y 𝒰 k :=
    { scattered := hsc
      countable := fun x _ ↦ hcount x
      compact := hkc
      subset := fun U hU n ↦ (hkeq U hU) ▸ subset_iUnion (k U) n
      cover := fun U hU ↦ (hkeq U hU).symm.subset }
  obtain ⟨B, hBc, hBcov, hBfin⟩ := exists_blocks 𝒰 hdata
  -- the sets `V b` and `G b`
  let V : B → Set K := fun b ↦ ⋃₀ b.val
  have hVo : ∀ b, IsOpen (V b) := fun b ↦
    isOpen_sUnion fun U hUb ↦ (hU U ((hBc b.val b.property).2 hUb)).1
  have hVY : ∀ b, IsSigmaCompact (V b ∩ Y) := fun b ↦ by
    simp only [V, sUnion_eq_biUnion, iUnion₂_inter]
    exact isSigmaCompact_biUnion (hBc b.val b.property).1 fun U hUb ↦
      ⟨k U, hkc U ((hBc b.val b.property).2 hUb), hkeq U ((hBc b.val b.property).2 hUb)⟩
  let G : B → Set K := fun b ↦ V b \ Y
  have hG : ∀ b, IsGδ (G b) := by
    intro b
    obtain ⟨c, hc, hceq⟩ := hVY b
    have : G b = V b ∩ ⋂ n, (c n)ᶜ := by
      ext z
      simp only [G, Set.mem_sdiff, mem_inter_iff, mem_iInter, mem_compl_iff]
      constructor
      · rintro ⟨hzV, hzY⟩
        exact ⟨hzV, fun n hzc ↦ hzY ((hceq ▸ mem_iUnion.2 ⟨n, hzc⟩ : z ∈ V b ∩ Y).2)⟩
      · rintro ⟨hzV, hzc⟩
        refine ⟨hzV, fun hzY ↦ ?_⟩
        have hz : z ∈ ⋃ n, c n := by
          rw [hceq]
          exact ⟨hzV, hzY⟩
        obtain ⟨n, hn⟩ := mem_iUnion.1 hz
        exact hzc n hn
    rw [this]
    exact (hVo b).isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hc n).isClosed.isOpen_compl)
  obtain ⟨G', hG'δ, hGG', hG'Y⟩ := isGδ_of_pointFinite V G hVo hG (fun b ↦ sdiff_subset)
    (fun b ↦ Set.disjoint_left.2 fun _ hz ↦ hz.2)
    (fun x hx ↦ ((hBfin x hx).preimage Subtype.val_injective.injOn).subset
      fun t ht ↦ ⟨t.property, ht⟩)
  -- `G'` is the complement of `Y`
  have hcompl : G' = Yᶜ := by
    apply Subset.antisymm
    · exact fun z hz hzY ↦ Set.disjoint_left.1 hG'Y hz hzY
    · intro z hzY
      have hzp : z ∈ ⋃₀ 𝒰 := hcov ▸ fun hzp ↦ hzY (hzp ▸ hp)
      obtain ⟨U, hU𝒰, hzU⟩ := hzp
      obtain ⟨b, hbB, hUb⟩ := hBcov U hU𝒰
      exact hGG' (mem_iUnion.2 ⟨⟨b, hbB⟩, ⟨U, hUb, hzU⟩, hzY⟩)
  exact isSigmaCompact_of_isGδ_compl (hcompl ▸ hG'δ)

/-- **Avilés–Krupski, Theorem 1.2, for a compact ambient space.** In a compact Hausdorff space in
which every point has a family as in `IsPointFamily`, every Lindelöf scattered subset is
σ-compact. -/
theorem isSigmaCompact_of_isLindelof_of_isScatteredSet [CompactSpace K] [T2Space K]
    (hfam : ∀ p : K, ∃ 𝒰, IsPointFamily p 𝒰) {Y : Set K} (hY : IsLindelof Y)
    (hsc : IsScatteredSet Y) : IsSigmaCompact Y := by
  by_cases hbad : ∀ y ∈ Y, IsGoodPoint Y y
  · simpa using isSigmaCompact_inter_of_good hY isClosed_univ fun y hy ↦ hbad y hy.1
  push Not at hbad
  obtain ⟨p, ⟨hpY, hpbad⟩, O, hO, hOp⟩ :=
    hsc {y ∈ Y | ¬ IsGoodPoint Y y} (sep_subset _ _) hbad
  have hpO : p ∈ O := (hOp.symm ▸ mem_singleton p : p ∈ O ∩ _).1
  obtain ⟨t, htp, htc, htO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hpO)
  set W := interior t
  have hpW : p ∈ W := mem_interior_iff_mem_nhds.2 htp
  have hWO : closure W ⊆ O := (closure_minimal interior_subset htc).trans htO
  exfalso
  apply hpbad
  refine ⟨W, isOpen_interior, hpW, ?_⟩
  obtain ⟨𝒰, h𝒰⟩ := hfam p
  refine isSigmaCompact_of_good (by simpa [inter_comm] using hY.inter_right isClosed_closure)
    (hsc.mono inter_subset_right) ⟨subset_closure hpW, hpY⟩ ?_ h𝒰
  intro y hy hyp
  have hygood : IsGoodPoint Y y := by
    by_contra hng
    have : y ∈ O ∩ {y ∈ Y | ¬ IsGoodPoint Y y} := ⟨hWO hy.1, hy.2, hng⟩
    rw [hOp] at this
    exact hyp this
  obtain ⟨W', hW'o, hyW', hW's⟩ := hygood
  refine ⟨W', hW'o, hyW', ?_⟩
  have : closure W' ∩ (closure W ∩ Y) = (closure W' ∩ Y) ∩ closure W := by
    ext z
    simp only [mem_inter_iff]
    tauto
  rw [this]
  exact IsSigmaCompact.inter_isClosed hW's isClosed_closure

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end
end _Consolidated_011

-- Source: TbeOp1142/Operators.lean
section _Consolidated_012

/-!
# Cutoff reflections on a separable Lebesgue function space

An area-preserving bijection acts isometrically by pullback. Vertical reflections on half-planes
give the curve of operators, and the motions matching strips conjugate the cutoff reflections.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set MeasureTheory Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The separable space of integrable real functions on the plane modulo a.e. equality. -/
abbrev L := Lp ℝ 1 (volume : Measure Plane)

/-- Pullback by an area-preserving bijection as a surjective isometry. -/
def Motion.pull (M : Motion) : L ≃ᵢ L where
  toFun := Lp.compMeasurePreserving M.e M.mp
  invFun := Lp.compMeasurePreserving M.e.symm (M.mp.symm M.e)
  left_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.self_comp_symm] using
      Lp.compMeasurePreserving_id_apply z
  right_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.symm_comp_self] using
      Lp.compMeasurePreserving_id_apply z
  isometry_toFun := Lp.isometry_compMeasurePreserving M.mp

/-- Reflect the vertical coordinate precisely in the half-plane to the left of the cutoff. -/
def reflect (t : ℝ) (p : Plane) : Plane :=
  (p.1, if p.1 < t then -p.2 else p.2)

/-- Each half-plane reflection is measurable. -/
theorem measurable_reflect (t : ℝ) : Measurable (reflect t) :=
  measurable_fst.prodMk (Measurable.ite (measurableSet_lt measurable_fst measurable_const)
    measurable_snd.neg measurable_snd)

/-- The half-plane reflection as an area-preserving bijection. -/
def cutoff (t : ℝ) : Motion where
  e := {
    toFun := reflect t
    invFun := reflect t
    left_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    right_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    measurable_toFun := measurable_reflect t
    measurable_invFun := measurable_reflect t }
  mp := by
    apply (MeasurePreserving.id (volume : Measure ℝ)).skew_product
      (g := fun x y : ℝ ↦ if x < t then -y else y)
    · exact Measurable.ite (measurableSet_lt measurable_fst measurable_const)
        measurable_snd.neg measurable_snd
    · apply Eventually.of_forall
      intro x
      by_cases hx : x < t
      · simp [hx]
      · simp only [ite_eq_right hx]
        exact Measure.map_id

/-- The pullback operator reflecting the plane vertically to the left of the given cutoff. -/
def curve (t : ℝ) : L ≃ᵢ L := (cutoff t).pull

private theorem conjugate {M : Motion} {a b : ℝ}
    (href : ∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2))
    (hcut : ∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) :
    curve b = M.pull⁻¹ * curve a * M.pull := by
  rw [mul_assoc, eq_inv_mul_iff_mul_eq]
  have hcomp : (cutoff b).e ∘ M.e = M.e ∘ (cutoff a).e := by
    funext p
    change reflect b (M.e p) = M.e (reflect a p)
    by_cases h : p.1 < a
    · simpa [reflect, h, (hcut p).mp h] using (href p).symm
    · simp [reflect, h, (hcut p).not.mp h]
  apply IsometryEquiv.ext
  intro z
  change Lp.compMeasurePreserving M.e M.mp
    (Lp.compMeasurePreserving (cutoff b).e (cutoff b).mp z) =
    Lp.compMeasurePreserving (cutoff a).e (cutoff a).mp (Lp.compMeasurePreserving M.e M.mp z)
  simp only [← Lp.compMeasurePreserving_comp_apply]
  congr 2

/-- A single operator conjugates every cutoff in one increasing sequence and its limit to the
corresponding cutoffs of another sequence. -/
theorem curve_transport {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ g : L ≃ᵢ L, curve b = g⁻¹ * curve a * g ∧
      ∀ n, curve (v n) = g⁻¹ * curve (u n) * g := by
  obtain ⟨M, href, hterms, hlim⟩ := exists_match_strips hu ha hv hb
  exact ⟨M.pull, conjugate href hlim, fun n ↦ conjugate href fun p ↦ hterms p n⟩

/-- Translations of the parameter act by conjugation on the whole curve. -/
theorem curve_translate (d : ℝ) :
    ∃ g : L ≃ᵢ L, ∀ a, curve (a + d) = g⁻¹ * curve a * g := by
  let M := stretch 1 d zero_lt_one
  refine ⟨M.pull, fun a ↦ conjugate (M := M) ?_ ?_⟩
  · intro p
    simp [M, stretch]
  · intro p
    change p.1 < a ↔ 1 * p.1 + d < a + d
    simp

/-- The two endpoint operators differ on the indicator of the unit square. -/
theorem curve_zero_ne_one : curve 0 ≠ curve 1 := by
  let S : Set Plane := Ioo 0 1 ×ˢ Ioo 0 1
  have hS : MeasurableSet S := measurableSet_Ioo.prod measurableSet_Ioo
  have hvol : volume S = 1 := by simp [S, Measure.volume_eq_prod, Real.volume_Ioo]
  let z : L := indicatorConstLp 1 hS (hvol ▸ ENNReal.one_ne_top) (1 : ℝ)
  intro heq
  have he : (curve 0) z = (curve 1) z := congrArg (fun g : L ≃ᵢ L ↦ g z) heq
  have ident (t : ℝ) : (curve t) z =ᵐ[volume]
      (fun p ↦ S.indicator (fun _ ↦ (1 : ℝ)) (reflect t p)) :=
    (Lp.coeFn_compMeasurePreserving z (cutoff t).mp).trans
      ((cutoff t).mp.quasiMeasurePreserving.ae_eq_comp indicatorConstLp_coeFn)
  have h := (ident 0).symm.trans (he ▸ ident 1)
  obtain ⟨p, hp, hval⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae
    (hvol ▸ one_ne_zero) (ae_restrict_of_ae h)
  obtain ⟨⟨hx, hx'⟩, hy, hy'⟩ := hp
  have hnot : (p.1, -p.2) ∉ S := fun hh ↦ (not_lt_of_ge (neg_nonpos.mpr hy.le)) hh.2.1
  simp [reflect, hx.not_gt, hx', hnot, show p ∈ S from ⟨⟨hx, hx'⟩, hy, hy'⟩] at hval

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end
end _Consolidated_012

-- Source: TbeOp2156/Units.lean
section _Consolidated_013

/-!
# Complementary positive units in the cubic order

The two norm equations constrain the trace. Reduction modulo five eliminates two of
the four possible traces for the larger of the two complementary biases.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem norm_one {r : ℝ} {z : ℂ} (he : r ^ 3 + r ^ 2 - 1 = 0)
    (hz : z ^ 3 + z ^ 2 - 1 = 0)
    (hN : ∀ p : ℤ[X], ∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p))
    (p v : ℤ[X]) (hs : 0 ≤ aeval r p) (hv : aeval r p * aeval r v = 1) :
    aeval r p * Complex.normSq (aeval z p) = 1 := by
  obtain ⟨N, h₁⟩ := hN p
  obtain ⟨M, h₂⟩ := hN v
  have hm : aeval z p * aeval z v = 1 := by
    have ht := transfer_zero he (p := p * v - 1) (by simp [hv]) z hz
    exact sub_eq_zero.mp (by simpa using ht)
  have hNM : (N : ℝ) * M = 1 := by
    rw [h₁, h₂, mul_mul_mul_comm, ← Complex.normSq_mul, hv, hm]
    simp
  have hn := Int.eq_one_or_neg_one_of_mul_eq_one (show N * M = 1 by exact_mod_cast hNM)
  have hn' : 0 ≤ (N : ℝ) := h₁ ▸ mul_nonneg hs (Complex.normSq_nonneg _)
  rcases hn with h | h
  · simpa [h] using h₁.symm
  · norm_num [h] at hn'

private theorem no_mod_five (t : ℤ) (ht : t = -2 ∨ t = 0) (y : ZMod 5) :
    y ^ 3 - (t : ZMod 5) * y ^ 2 + (t + 1 : ZMod 5) * y - 1 ≠ 0 := by
  rcases ht with rfl | rfl <;> revert y <;> decide

private theorem classify_larger {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 1 / 2 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) : s = r ∨ s = r ^ 2 := by
  obtain ⟨z, hz, hi⟩ := cubic_conjugate hr hr' he
  let u := aeval z p
  have h₁ : s * Complex.normSq u = 1 := by
    simpa only [hps, u] using norm_one he hz (fun q => (hi q).1) p v (by linarith) (hps ▸ hv)
  have h₂ : (1 - s) * (1 + Complex.normSq u - 2 * u.re) = 1 := by
    have h := norm_one he hz (fun q => (hi q).1) (1 - p) w
      (by simp [hps]; linarith) (by simpa [hps] using hw)
    simpa [hps, u, Complex.normSq_sub] using h
  obtain ⟨a, ha⟩ := (hi p).2
  change (a : ℝ) = aeval r p + 2 * u.re at ha
  rw [hps] at ha
  have eqn : s ^ 3 - (a : ℝ) * s ^ 2 + (a + 1) * s - 1 = 0 := by
    linear_combination (-s) * h₂ + (1 - s) * h₁ + (s - s ^ 2) * ha
  have hlow : -3 < (a : ℝ) := by
    have hn : Complex.normSq u ≤ 2 := by
      nlinarith [mul_nonneg (by linarith : 0 ≤ s - 1 / 2) (Complex.normSq_nonneg u)]
    by_contra! h
    have hh : u.re ≤ -(3/2) := by linarith
    nlinarith [Complex.re_sq_le_normSq u,
      mul_nonneg (by linarith : 0 ≤ -u.re - 3 / 2) (by linarith : 0 ≤ -u.re + 3 / 2)]
  have hhigh : (a : ℝ) < 2 := by
    by_contra! h
    have hs0 : 0 < s := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (mul_nonneg hs0.le (sub_nonneg.mpr hs')),
      mul_nonneg (by linarith : 0 ≤ 2 * s - 1) (sub_nonneg.mpr hs'), pow_pos hs0 3]
  have hn : ¬(a = -2 ∨ a = 0) := by
    intro h
    let q : ℤ[X] := p ^ 3 - C a * p ^ 2 + (C a + 1) * p - 1
    have hq : aeval r q = 0 := by simpa [q, hps] using eqn
    have h₅ := transfer_zero he hq (3 : ZMod 5) (by decide)
    exact no_mod_five a h (aeval (3 : ZMod 5) p) (by simpa [q] using h₅)
  have hlow' : (-3 : ℤ) < a := by exact_mod_cast hlow
  have hhigh' : a < (2 : ℤ) := by exact_mod_cast hhigh
  have hcases : a = -1 ∨ a = 1 := by omega
  rcases hcases with rfl | rfl
  · left
    have h : (s - r) * (s ^ 2 + s * r + r ^ 2 + s + r) = 0 := by
      norm_num at eqn
      linear_combination eqn - he
    have hp : 0 < s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (by positivity))
  · right
    have hroot : (r ^ 2) ^ 3 - (r ^ 2) ^ 2 + 2 * r ^ 2 - 1 = 0 := by
      linear_combination (r ^ 3 - r ^ 2 + 1) * he
    have h : (s - r ^ 2) * (s ^ 2 + s * r ^ 2 + (r ^ 2) ^ 2 - s - r ^ 2 + 2) = 0 := by
      norm_num at eqn
      linear_combination eqn - hroot
    have hr₂ : r ^ 2 < 1 := by nlinarith [mul_pos hr (sub_pos.mpr hr')]
    have hs0 : 0 ≤ s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (ne_of_gt (by
      nlinarith [sq_nonneg s, sq_nonneg (r ^ 2), mul_nonneg hs0 (sq_nonneg r)])))

/-- Classification of positive complementary units when both have inverses in the cubic order. -/
theorem classify_bias {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  by_cases h : 1 / 2 ≤ s
  · rcases classify_larger hr hr' he h hs' p v w hps hv hw with e | e <;> tauto
  · rcases classify_larger hr hr' he (show 1 / 2 ≤ 1 - s by linarith) (by linarith)
      (1 - p) w v (by simp [hps]) hw (by simpa using hv) with e | e
    · exact Or.inr (Or.inl (by linarith))
    · exact Or.inr (Or.inr (Or.inr (by linarith)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_013

-- Source: TbeOp2446/Step.lean
section _Consolidated_014

/-!
# One block of the block-sum construction

Let `S` be the subgroup of `ℕ →ᵇ UnitAddCircle` attached to `u`, assume `S` uncountable and
`|u n|` unbounded, and let `0 < e < η / 2`, `η ≤ 1 / 8`. Given an index `b`, we produce
`g ∈ S` and `b' > b` with `‖g‖ ≤ 2η`, all coordinates of index `< b` or `≥ b'` of norm `< e`,
and some coordinate of index in `[b, b')` of norm `> η / 2`.

Take `M = ∑_{k < b} |coef u k|` and `n'` with `L = |u n'| > max(1, 2η(M + 1) / e)`, and a
nonzero `z ∈ S` with `‖z‖ = ν < min(η, 1 / (2L))`. Then `L‖z 0‖ = ‖z (n' + 1)‖ ≤ ν`. With
`K = ⌈η / ν⌉`, the element `g = K • z` has `η ≤ Kν < 2η` and every coordinate multiplied
exactly by `K`, so `‖g 0‖ < 2η / L < e / (M + 1)`, which bounds the first `b` coordinates by
`e`; a coordinate of `z` of norm `> ν / 2` gives a coordinate of `g` of norm `> η / 2`; and the
tail bound holds since `g k → 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- One block of the construction. -/
theorem exists_step {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable)
    (hunb : ∀ B : ℝ, ∃ n, B < |(u n : ℝ)|) {η e : ℝ} (hη : 0 < η) (hη8 : η ≤ 1 / 8)
    (he : 0 < e) (heη : e < η / 2) (b : ℕ) :
    ∃ g ∈ seqSubgroup u, ∃ b', b < b' ∧ ‖g‖ ≤ 2 * η ∧ (∀ k < b, ‖g k‖ < e) ∧
      (∀ k, b' ≤ k → ‖g k‖ < e) ∧ ∃ k, b ≤ k ∧ k < b' ∧ η / 2 < ‖g k‖ := by
  set M : ℝ := ∑ k ∈ Finset.range b, |(coef u k : ℝ)| with hMdef
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun _ _ => abs_nonneg _
  obtain ⟨n', hn'⟩ := hunb (max 1 (2 * η * (M + 1) / e))
  set L : ℝ := |(u n' : ℝ)| with hLdef
  have hL1 : 1 < L := (le_max_left _ _).trans_lt hn'
  have hL0 : 0 < L := one_pos.trans hL1
  have hLbig : 2 * η * (M + 1) < L * e := (div_lt_iff₀ he).1 ((le_max_right _ _).trans_lt hn')
  obtain ⟨z, hzS, hz0, hzρ⟩ := exists_small_ne_zero hS (ρ := min η (1 / (2 * L))) (by positivity)
  set ν : ℝ := ‖z‖ with hνdef
  have hν : 0 < ν := norm_pos_iff.2 hz0
  have hνη : ν < η := hzρ.trans_le (min_le_left _ _)
  have hνL : L * ν < 1 / 2 := by
    have h := hzρ.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at h
    linarith
  have hz0le : L * ‖z 0‖ ≤ ν := by
    have h1 : ‖z 0‖ ≤ ν := norm_coe_le_norm z 0
    have h2 : |(u n' : ℝ)| * ‖z 0‖ ≤ 1 / 2 := by
      have := mul_le_mul_of_nonneg_left h1 hL0.le
      linarith
    rw [hLdef, ← norm_zsmul_eq_of_le h2]
    have h3 : z (n' + 1) = u n' • z 0 := (mem_seqSubgroup.1 hzS).1 (n' + 1)
    rw [← h3]
    exact norm_coe_le_norm z _
  set K : ℕ := ⌈η / ν⌉₊ with hKdef
  have hKν1 : η ≤ K * ν := (div_le_iff₀ hν).1 (Nat.le_ceil _)
  have hKν2 : K * ν < 2 * η := by
    have h := Nat.ceil_lt_add_one (div_nonneg hη.le hν.le) (R := ℝ)
    rw [← hKdef] at h
    have h' : (K : ℝ) * ν < (η / ν + 1) * ν := mul_lt_mul_of_pos_right h hν
    rw [add_mul, div_mul_cancel₀ _ hν.ne', one_mul] at h'
    linarith
  have hKpos : (0 : ℝ) < K := by
    by_contra! h
    have : (K : ℝ) * ν ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hν.le
    linarith
  set g := K • z with hgdef
  have hgS : g ∈ seqSubgroup u := AddSubgroup.nsmul_mem _ hzS K
  have hg_apply : ∀ k, g k = K • z k := fun k => by simp [hgdef]
  have hg_coord : ∀ k, ‖g k‖ = K * ‖z k‖ := fun k => by
    rw [hg_apply]
    refine norm_nsmul_eq_of_le ?_
    have := mul_le_mul_of_nonneg_left (norm_coe_le_norm z k) hKpos.le
    linarith
  have hg_norm : ‖g‖ ≤ 2 * η := (norm_nsmul_le (n := K) (a := z)).trans hKν2.le
  have hg0 : (M + 1) * ‖g 0‖ < e := by
    rw [hg_coord]
    have hB : (M + 1) * (K * ‖z 0‖) * L ≤ (M + 1) * (K * ν) := by
      have := mul_le_mul_of_nonneg_left hz0le (by positivity : (0 : ℝ) ≤ (M + 1) * K)
      nlinarith
    have hC : (M + 1) * (K * ν) < (M + 1) * (2 * η) :=
      mul_lt_mul_of_pos_left hKν2 (by positivity)
    have hD : (M + 1) * (K * ‖z 0‖) * L < e * L := by nlinarith
    exact lt_of_mul_lt_mul_right hD hL0.le
  have hhead : ∀ k < b, ‖g k‖ < e := by
    intro k hk
    rw [(mem_seqSubgroup.1 hgS).1 k]
    have hcoef : |(coef u k : ℝ)| ≤ M :=
      Finset.single_le_sum (f := fun k => |(coef u k : ℝ)|) (fun _ _ => abs_nonneg _)
        (Finset.mem_range.2 hk)
    have := norm_zsmul_le_abs (coef u k) (g 0)
    have := mul_le_mul_of_nonneg_right hcoef (norm_nonneg (g 0))
    nlinarith [norm_nonneg (g 0)]
  obtain ⟨k0, hk0⟩ := exists_lt_norm_apply (f := z) (c := ν / 2) (by positivity) (by linarith)
  have hgk0 : η / 2 < ‖g k0‖ := by
    rw [hg_coord]
    have := mul_lt_mul_of_pos_left hk0 hKpos
    linarith
  have hk0b : b ≤ k0 := by
    by_contra! h
    linarith [hhead k0 h]
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hgS).2 e he
  refine ⟨g, hgS, max N (max (b + 1) (k0 + 1)), by omega, hg_norm, hhead, fun k hk => ?_,
    k0, hk0b, by omega, hgk0⟩
  simpa using hN k (le_trans (le_max_left _ _) hk)

end TopologyByExample.CharacterizedFSigma

end
end _Consolidated_014

-- Source: TbeOp3190/Construction.lean
section _Consolidated_015

/-!
# The construction of `X`

`exists_kernel` gives a set `K ⊆ ℝ` containing the rationals that meets every compact set of
size continuum and whose complement has size continuum, a modification of a Bernstein set.
Every `G_δ` set containing `K` then has countable complement (`compl_countable_of_kernel`).

`exists_construction` is the transfinite recursion of length continuum: at stage `a` it adds to
`K` and the points chosen so far one new point outside `K` lying in all `G_δ` sets and avoiding
all countable forbidden sets prescribed so far. The `G_δ` sets contain `K`, so they miss only
countably many points, and fewer than continuum many points are excluded at each stage.

`exists_space` combines this with `stage`: the resulting `X ⊇ ℚ` has no good code `c` with
`ℚ ⊆ range c.d ⊆ X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

open TopologyByExample.BernsteinRecursion

/-- A set meeting every compact set of size continuum misses only countably many points of
the complement of any `G_δ` superset. -/
theorem compl_countable_of_kernel {K : Set ℝ} (hK : TbeOp4000.HitsCompact K) {G : Set ℝ}
    (hG : IsGδ G) (hKG : K ⊆ G) : Gᶜ.Countable := by
  obtain ⟨T, hTo, hTc, rfl⟩ := hG
  rw [compl_sInter]
  refine hTc.image _ |>.sUnion ?_
  rintro _ ⟨t, ht, rfl⟩
  have hcl : IsClosed tᶜ := (hTo t ht).isClosed_compl
  let := hcl.polishSpace
  have hc : Countable (tᶜ : Set ℝ) := by
    refine TbeOp4000.countable_of_hitsCompact hK continuous_subtypeVal
      Subtype.val_injective ?_
    convert countable_empty
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    exact fun hyK ↦ hy (hKG hyK t ht)
  exact countable_coe_iff.mp hc

/-- The second coordinate sequence of the paired recursion is injective. -/
theorem second_injective {X : Type} (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Function.Injective (fun a ↦ (pairs C hC a).2) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec C hC b).2.2.2 a h).2.2.2 he.symm)
  · exact h
  · exact False.elim (((pairs_spec C hC a).2.2.2 b h).2.2.2 he)

/-- A modified Bernstein set: it contains the rationals, meets every compact set of size
continuum, and its complement has size continuum. -/
theorem exists_kernel : ∃ K : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ K ∧ TbeOp4000.HitsCompact K ∧
    #(Kᶜ : Set ℝ) = continuum := by
  classical
  let F := {L : NonemptyCompacts ℝ // continuum ≤ #(L : Set ℝ)}
  have hne : Nonempty F := by
    refine ⟨⟨⟨⟨Icc 0 1, isCompact_Icc⟩, nonempty_Icc.mpr zero_le_one⟩, ?_⟩⟩
    change continuum ≤ #(Icc (0 : ℝ) 1)
    rw [Cardinal.mk_Icc_real zero_lt_one]
  have hcard : #F ≤ #Index := by
    rw [cardinal_index]
    exact (mk_subtype_le _).trans cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let C (a : Index) : Set ℝ := ((enum a).val : Set ℝ)
  have hC (a : Index) : #(C a) = continuum :=
    le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) (enum a).property
  let p := pairs C hC
  refine ⟨range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ), subset_union_right, ?_, ?_⟩
  · intro L hL
    obtain ⟨a, ha⟩ := hon ⟨L, hL⟩
    have he : C a = L := congrArg (fun t : F ↦ ((t.val : NonemptyCompacts ℝ) : Set ℝ)) ha
    exact ⟨(p a).1, Or.inl ⟨a, rfl⟩, he ▸ (pairs_spec C hC a).1⟩
  · refine le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) ?_
    let R := range (fun a ↦ (p a).2)
    have hR : #R = continuum := by
      rw [mk_range_eq _ (second_injective C hC), cardinal_index]
    have hsub : R \ range ((↑) : ℚ → ℝ) ⊆ (range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ))ᶜ := by
      rintro y ⟨hyR, hyQ⟩ (hy | hy)
      · exact disjoint_left.mp (disjoint_ranges C hC) hy hyR
      · exact hyQ hy
    refine le_trans ?_ (mk_le_mk_of_subset hsub)
    by_contra hlt
    push Not at hlt
    have hQ : #(range ((↑) : ℚ → ℝ)) < continuum :=
      mk_range_le.trans_lt (by simp [Cardinal.aleph0_lt_continuum])
    have : #R < continuum := by
      calc #R ≤ #((R \ range ((↑) : ℚ → ℝ)) ∪ range ((↑) : ℚ → ℝ) : Set ℝ) :=
            mk_le_mk_of_subset (fun y hy ↦ by
              by_cases h : y ∈ range ((↑) : ℚ → ℝ)
              · exact Or.inr h
              · exact Or.inl ⟨hy, h⟩)
        _ ≤ #(R \ range ((↑) : ℚ → ℝ) : Set ℝ) + #(range ((↑) : ℚ → ℝ)) := mk_union_le _ _
        _ < continuum := add_lt_of_lt aleph0_le_continuum hlt hQ
    exact this.ne hR

/-- Every initial segment `Iic a` has fewer than continuum many elements. -/
theorem cardinal_Iic_lt (a : Index) : #(Iic a) < continuum := by
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_le_continuum (cardinal_initial a))

/-- The points available at a stage: those of the earlier stages, below a given stage. -/
def prevSet (K : Set ℝ) {a : Index} (old : ∀ b, b < a → ℝ) (b : Index) : Set ℝ :=
  K ∪ {y | ∃ c, ∃ hc : c < a, c < b ∧ old c hc = y}

section Recursion

variable (K : Set ℝ) (st : Index → Set ℝ → Set ℝ × Set ℝ)

/-- The step of the recursion: a point outside `K` and outside a set of size below continuum. -/
theorem exists_step (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable) (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable)
    (a : Index) (old : ∀ b, b < a → ℝ) :
    ∃ x, x ∉ K ∧ (∀ b ≤ a, x ∈ (st b (prevSet K old b)).1 ∧ x ∉ (st b (prevSet K old b)).2) ∧
      ∀ c (hc : c < a), x ≠ old c hc := by
  let M : Set ℝ := (⋃ b : Iic a, ((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2)) ∪
    range (fun c : Iio a ↦ old c c.property)
  have hKp (b : Index) : K ⊆ prevSet K old b := subset_union_left
  have hcount (b : Index) :
      #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ)) ≤ ℵ₀ := by
    obtain ⟨hG, hAG, hT⟩ := hst b _ (hKp b)
    exact mk_le_aleph0_iff.mpr ((hK _ hG ((hKp b).trans hAG)).union hT).to_subtype
  have hM : #M < continuum := by
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_
      (mk_range_le.trans_lt (cardinal_initial a)))
    calc _ ≤ Cardinal.sum (fun b : Iic a ↦
          #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ))) :=
          mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iic a ↦ ℵ₀) := sum_le_sum _ _ fun b ↦ hcount b
      _ = #(Iic a) * ℵ₀ := by rw [sum_const, lift_id, lift_aleph0]
      _ < continuum := mul_lt_of_lt aleph0_le_continuum (cardinal_Iic_lt a)
          aleph0_lt_continuum
  obtain ⟨x, hxK, hxM⟩ := exists_outside hKc hM
  refine ⟨x, hxK, fun b hb ↦ ?_, fun c hc he ↦ hxM (Or.inr ⟨⟨c, hc⟩, he.symm⟩)⟩
  have h := fun h' ↦ hxM (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, h'⟩))
  simp only [mem_union, mem_compl_iff] at h
  tauto

/-- The transfinite construction: a set `X ⊇ K` that, for each stage `a`, is a proper
enlargement of some `A ⊇ K` inside the prescribed `G_δ` set and avoiding the prescribed
countable set. -/
theorem exists_construction (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable)
    (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable ∧
      Disjoint A (st a A).2) :
    ∃ X : Set ℝ, K ⊆ X ∧ ∀ a, ∃ A, K ⊆ A ∧ A ⊆ X ∧ (∃ x ∈ X, x ∉ A) ∧ X ⊆ (st a A).1 ∧
      Disjoint X (st a A).2 := by
  have hst' : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable :=
    fun a A h ↦ ⟨(hst a A h).1, (hst a A h).2.1, (hst a A h).2.2.1⟩
  let x : Index → ℝ := wellFounded_lt.fix fun a old ↦ (exists_step K st hK hKc hst' a old).choose
  have hx (a : Index) : x a = (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose := by
    simp only [x]; rw [WellFounded.fix_eq]
  let A (b : Index) : Set ℝ := K ∪ x '' Iio b
  have hprev {a b : Index} (hb : b ≤ a) : prevSet K (fun c (_ : c < a) ↦ x c) b = A b := by
    ext y
    simp only [prevSet, A, mem_union, mem_ofPred_eq, mem_image, mem_Iio]
    constructor
    · rintro (h | ⟨c, _, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb, rfl⟩
    · rintro (h | ⟨c, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb.trans_le hb, hcb, rfl⟩
  have hspec (a : Index) : x a ∉ K ∧ (∀ b ≤ a, x a ∈ (st b (A b)).1 ∧ x a ∉ (st b (A b)).2) ∧
      ∀ c < a, x a ≠ x c := by
    have h := (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose_spec
    rw [← hx] at h
    refine ⟨h.1, fun b hb ↦ ?_, fun c hc ↦ h.2.2 c hc⟩
    rw [← hprev hb]
    exact h.2.1 b hb
  refine ⟨K ∪ range x, subset_union_left, fun a ↦ ⟨A a, subset_union_left, ?_, ?_, ?_, ?_⟩⟩
  · exact union_subset_union_right _ (image_subset_range _ _)
  · refine ⟨x a, Or.inr ⟨a, rfl⟩, ?_⟩
    rintro (h | ⟨c, hc, he⟩)
    · exact (hspec a).1 h
    · exact (hspec a).2.2 c hc he.symm
  · obtain ⟨_, hAG, _, _⟩ := hst a (A a) subset_union_left
    rintro y (hy | ⟨b, rfl⟩)
    · exact hAG (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact hAG (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).1
  · obtain ⟨_, _, _, hAT⟩ := hst a (A a) subset_union_left
    rw [disjoint_left]
    rintro y (hy | ⟨b, rfl⟩)
    · exact disjoint_left.mp hAT (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact disjoint_left.mp hAT (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).2

end Recursion

/-- There is a set `X ⊆ ℝ` containing the rationals for which no code `c` with
`ℚ ⊆ range c.d ⊆ X` is good. -/
theorem exists_space : ∃ X : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ X ∧ ∀ c : Code,
    range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  classical
  obtain ⟨K, hQK, hK, hKc⟩ := exists_kernel
  have hKd : ∀ A, K ⊆ A → Dense A := fun A hA ↦
    Rat.denseRange_cast.mono (hQK.trans hA)
  have hcode : Nonempty Code :=
    ⟨⟨fun _ ↦ 0, fun _ ↦ ∅, ∅, MeasurableSet.empty⟩⟩
  have hcard : #Code ≤ #Index := by rw [cardinal_index]; exact cardinal_code_le
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let st (a : Index) (A : Set ℝ) : Set ℝ × Set ℝ :=
    if h : Dense A then ((stage (enum a) h).choose, (stage (enum a) h).choose_spec.choose)
    else (univ, ∅)
  have hst (a : Index) (A : Set ℝ) (hA : K ⊆ A) : st a A =
      ((stage (enum a) (hKd A hA)).choose, (stage (enum a) (hKd A hA)).choose_spec.choose) := by
    simp only [st, hKd A hA, dite_true]
  obtain ⟨X, hKX, hX⟩ := exists_construction K st (fun G hG hKG ↦
    compl_countable_of_kernel hK hG hKG) hKc (fun a A hA ↦ by
      rw [hst a A hA]
      exact ⟨(stage (enum a) (hKd A hA)).choose_spec.choose_spec.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.2.1⟩)
  refine ⟨X, hQK.trans hKX, fun c hdX hQd ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hon c
  obtain ⟨A, hKA, hAX, hnew, hXG, hXT⟩ := hX a
  rw [hst a A hKA] at hXG hXT
  exact (stage (enum a) (hKd A hKA)).choose_spec.choose_spec.2.2.2.2 X hAX hXG hXT hnew hdX hQd

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_015

-- Source: TbeOp4041/WedgeCover.lean
section _Consolidated_016

/-!
# Refining open covers of the finite wedge

A tree cover can be adjusted so the base point belongs to one specified set.
After this adjustment, three copies of the cover can be joined at that vertex.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X V : Type} [TopologicalSpace X] {p : X} {r : V} {G : SimpleGraph V}
  {U : V → Set X}

/-- Removing the base point from a nonempty open set leaves a point in a nondegenerate
connected Hausdorff space. -/
theorem exists_ne_mem_open [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (p : X) {S : Set X} (ho : IsOpen S) (hne : S.Nonempty) : ∃ x ∈ S, x ≠ p := by
  by_contra! hh
  obtain ⟨a, ha⟩ := hne
  have heq : S = {p} := Set.Subset.antisymm (fun x hx => hh x hx)
    (Set.singleton_subset_iff.mpr (hh a ha ▸ ha))
  have hne : S.Nonempty := ⟨a, ha⟩
  have hfull := (show IsClopen S from ⟨heq ▸ isClosed_singleton, ho⟩).eq_univ hne
  obtain ⟨x, hx⟩ := exists_ne p
  exact hx (hh x (hfull ▸ Set.mem_univ _))

/-- A finite cover with only one member containing the base point. -/
def clean (p : X) (r : V) (U : V → Set X) (a : V) : Set X :=
  {x | x ∈ U a ∧ (a = r ∨ x ≠ p)}

theorem clean_treeCover [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (hU : IsTreeCover G U) (hp : p ∈ U r) : IsTreeCover G (clean p r U) where
  isTree := hU.isTree
  isOpen a := by
    by_cases h : a = r
    · simpa [clean, h] using hU.isOpen r
    · simpa [clean, h, Set.sdiff_eq, Set.inter_def] using (hU.isOpen a).sdiff
        (isClosed_singleton (X := X) (x := p))
  nonempty a := by
    obtain ⟨x, hx, hn⟩ := exists_ne_mem_open p (hU.isOpen a) (hU.nonempty a)
    exact ⟨x, hx, Or.inr hn⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x = p
    · exact ⟨r, hx ▸ hp, Or.inl rfl⟩
    · obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
      exact ⟨a, ha, Or.inr hx⟩
  adj_iff a b hab := by
    rw [hU.adj_iff a b hab]
    constructor
    · intro h
      obtain ⟨x, ⟨ha, hb⟩, hn⟩ := exists_ne_mem_open p ((hU.isOpen a).inter (hU.isOpen b)) h
      exact ⟨x, ⟨ha, Or.inr hn⟩, hb, Or.inr hn⟩
    · exact fun ⟨x, ha, hb⟩ => ⟨x, ha.1, hb.1⟩
  inter_inter_eq_empty a b c hab hbc hac := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro x hx
    exact Set.notMem_empty x (hU.inter_inter_eq_empty a b c hab hbc hac ▸
      (show x ∈ U a ∩ U b ∩ U c from ⟨⟨hx.1.1.1, hx.1.2.1⟩, hx.2.1⟩))

/-- The union of the copies of each cover member with the prescribed vertex label. -/
def member (p : X) (r : V) (U : V → Set X) (v : Nodes r) : Set (Space p) :=
  {z | ∃ i a x, put r i a = v ∧ x ∈ U a ∧ put p i x = z}

omit [TopologicalSpace X] in
theorem mem_member (hr : ∀ a, p ∈ U a ↔ a = r) (i : Fin 3) (x : X) (v : Nodes r) :
    put p i x ∈ member p r U v ↔ ∃ a, put r i a = v ∧ x ∈ U a := by
  constructor
  · rintro ⟨j, a, z, ha, hz, he⟩
    obtain ⟨rfl, h | hp⟩ := put_eq.mp he
    · exact ⟨a, h ▸ ha, hz⟩
    · subst z
      have har := (hr a).mp hz
      subst a
      exact ⟨r, by simpa using ha, hz⟩
  · rintro ⟨a, ha, hx⟩
    exact ⟨i, a, x, ha, hx, rfl⟩

theorem member_treeCover [Finite V] [CompactSpace X] [T2Space X]
    (hU : IsTreeCover G U) (hr : ∀ a, p ∈ U a ↔ a = r) :
    IsTreeCover (graph G r) (member p r U) where
  isTree := graph_isTree hU.isTree r
  isOpen v := by
    apply (isOpen_wedge_iff p _).mpr
    intro i
    have heq : (fun x => put p i x) ⁻¹' member p r U v =
        ⋃ a : {z : V // put r i z = v}, U a.val := by
      ext x
      change (put p i x ∈ member p r U v) ↔ _
      simp only [mem_member hr, Set.mem_iUnion, Subtype.exists, exists_prop]
    rw [heq]
    exact isOpen_iUnion fun a => hU.isOpen _
  nonempty v := by
    obtain ⟨i, a, rfl⟩ := exists_put v
    obtain ⟨x, hx⟩ := hU.nonempty a
    exact ⟨put p i x, i, a, x, rfl, hx, rfl⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro z
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
    exact ⟨put r i a, i, a, x, rfl, ha, rfl⟩
  adj_iff v w hvw := by
    constructor
    · rintro ⟨i, a, b, rfl, rfl, hab⟩
      obtain ⟨x, ha, hb⟩ := (hU.adj_iff a b hab.ne).mp hab
      exact ⟨put p i x, ⟨i, a, x, rfl, ha, rfl⟩, i, b, x, rfl, hb, rfl⟩
    · rintro ⟨z, hv, hw⟩
      obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
      obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
      obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
      have hab : a ≠ b := fun he => hvw (congrArg (put r i) he)
      exact ⟨i, a, b, rfl, rfl, (hU.adj_iff a b hab).mpr ⟨x, ha, hb⟩⟩
  inter_inter_eq_empty v w t hvw hwt hvt := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    rintro z ⟨⟨hv, hw⟩, ht⟩
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
    obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
    obtain ⟨c, rfl, hc⟩ := (mem_member hr i x t).mp ht
    have heq := hU.inter_inter_eq_empty a b c (fun h => hvw (h ▸ rfl))
      (fun h => hwt (h ▸ rfl)) (fun h => hvt (h ▸ rfl))
    exact Set.notMem_empty x (heq ▸ (show x ∈ U a ∩ U b ∩ U c from ⟨⟨ha, hb⟩, hc⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end
end _Consolidated_016

-- Source: TbeOp4583/Shift.lean
section _Consolidated_017

/-!
# Homeomorphisms of the Möbius band sliding the edge

For `a > 0` we build a homeomorphism `shiftHomeo a` of the Möbius band `Mob` that is the identity
on the points `mobQ (s, t)` with `t ≥ a`, but moves the edge point `mobQ (1/2, 0)` to
`mobQ (3/4, 0)`. On the square it is `(s, t) ↦ (s + 4 c(t) s (1 - s), t)` with
`c(t) = max 0 (1 - t / a) / 4`; each horizontal map is an increasing bijection of `[0, 1]` fixing
the endpoints, so the map respects the Möbius identifications and descends to `Mob`.

As `a → 0` these homeomorphisms converge to the identity uniformly on every compact set away from
the edge, but not uniformly on `Mob`. For the Möbius band they witness the failure of the
criterion for equality in Chang and Gartside's Theorem 5 (3), the step by which they show that the
compact-open topology on the homeomorphism group of a compact manifold with boundary is not
minimal; the homeomorphisms themselves are our own choice.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The horizontal map `s ↦ s + 4 c s (1 - s)`. -/
def slide (c s : ℝ) : ℝ := s + 4 * c * s * (1 - s)

/-- `slide c` maps `[0, 1]` into itself for `0 ≤ c ≤ 1/4`. -/
theorem slide_mem {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1) :
    0 ≤ slide c s ∧ slide c s ≤ 1 := by
  unfold slide
  have h1 : 0 ≤ s * (1 - s) := mul_nonneg hs.1 (by linarith)
  constructor
  · nlinarith
  · nlinarith

/-- `slide c` is strictly increasing on `[0, 1]` for `0 ≤ c ≤ 1/4`. -/
theorem slide_lt_slide {c s s' : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s) (hs' : s' ≤ 1)
    (h : s < s') : slide c s < slide c s' := by
  unfold slide
  have : slide c s' - slide c s = (s' - s) * (1 + 4 * c * (1 - s - s')) := by
    unfold slide; ring
  have hpos : 0 < 1 + 4 * c * (1 - s - s') := by nlinarith
  nlinarith

/-- `slide c` is injective on `[0, 1]`. -/
theorem slide_inj {c s s' : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (hs' : 0 ≤ s' ∧ s' ≤ 1) (h : slide c s = slide c s') : s = s' := by
  rcases lt_trichotomy s s' with hlt | heq | hgt
  · exact absurd h (slide_lt_slide hc hs.1 hs'.2 hlt).ne
  · exact heq
  · exact absurd h (slide_lt_slide hc hs'.1 hs.2 hgt).ne'

/-- `slide c s = 0` only for `s = 0`. -/
theorem slide_eq_zero {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (h : slide c s = 0) : s = 0 := by
  unfold slide at h
  have h1 : 0 ≤ s * (1 - s) := mul_nonneg hs.1 (by linarith)
  nlinarith

/-- `slide c s = 1` only for `s = 1`. -/
theorem slide_eq_one {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (h : slide c s = 1) : s = 1 := by
  have := slide_inj hc hs ⟨zero_le_one, le_rfl⟩ (by rw [h]; unfold slide; ring)
  exact this

/-- The height profile `c(t) = max 0 (1 - t / a) / 4`. -/
def profile (a t : ℝ) : ℝ := max 0 (1 - t / a) / 4

/-- The profile takes values in `[0, 1/4]` for `a > 0`, `t ≥ 0`. -/
theorem profile_mem {a t : ℝ} (ha : 0 < a) (ht : 0 ≤ t) :
    0 ≤ profile a t ∧ profile a t ≤ 1 / 4 := by
  unfold profile
  have : 0 ≤ t / a := div_nonneg ht ha.le
  constructor
  · positivity
  · have : max 0 (1 - t / a) ≤ 1 := max_le zero_le_one (by linarith)
    linarith

/-- The profile vanishes for `t ≥ a`. -/
theorem profile_eq_zero {a t : ℝ} (ha : 0 < a) (ht : a ≤ t) : profile a t = 0 := by
  unfold profile
  have : 1 ≤ t / a := (one_le_div ha).2 ht
  rw [max_eq_left (by linarith)]
  simp

/-- The map of the square underlying `shiftHomeo a`. -/
def shiftSq (a : ℝ) (ha : 0 < a) (p : I × I) : I × I :=
  (⟨slide (profile a p.2) p.1, slide_mem (profile_mem ha p.2.property.1) p.1.property⟩, p.2)

/-- `shiftSq` is continuous. -/
theorem continuous_shiftSq (a : ℝ) (ha : 0 < a) : Continuous (shiftSq a ha) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_snd
  unfold slide profile
  fun_prop

/-- `shiftSq` respects the Möbius identifications. -/
theorem shiftSq_rel (a : ℝ) (ha : 0 < a) {p r : I × I} (h : MobRel p r) :
    mobQ (shiftSq a ha p) = mobQ (shiftSq a ha r) := by
  rw [mobQ_eq_iff]
  rcases h with rfl | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · exact Or.inl rfl
  · refine Or.inr (Or.inl ⟨?_, ?_, h3⟩)
    · apply Subtype.ext; simp [shiftSq, h1, slide]
    · apply Subtype.ext; simp [shiftSq, h2, slide]
  · refine Or.inr (Or.inr ⟨?_, ?_, h3⟩)
    · apply Subtype.ext; simp [shiftSq, h1, slide]
    · apply Subtype.ext; simp [shiftSq, h2, slide]

/-- The induced map of the Möbius band. -/
def shiftMob (a : ℝ) (ha : 0 < a) (x : Mob) : Mob :=
  mobQ (shiftSq a ha (surjInv surjective_mobQ x))

/-- `shiftMob` on a point of the square. -/
theorem shiftMob_mobQ (a : ℝ) (ha : 0 < a) (p : I × I) :
    shiftMob a ha (mobQ p) = mobQ (shiftSq a ha p) :=
  shiftSq_rel a ha ((mobQ_eq_iff _ _).1 (surjInv_eq surjective_mobQ (mobQ p)))

/-- `shiftMob` is continuous. -/
theorem continuous_shiftMob (a : ℝ) (ha : 0 < a) : Continuous (shiftMob a ha) := by
  rw [isQuotientMap_mobQ.continuous_iff]
  have : shiftMob a ha ∘ mobQ = mobQ ∘ shiftSq a ha := funext (shiftMob_mobQ a ha)
  rw [this]
  exact continuous_mobQ.comp (continuous_shiftSq a ha)

/-- `shiftMob` is injective. -/
theorem injective_shiftMob (a : ℝ) (ha : 0 < a) : Injective (shiftMob a ha) := by
  intro x y hxy
  obtain ⟨p, rfl⟩ := surjective_mobQ x
  obtain ⟨r, rfl⟩ := surjective_mobQ y
  rw [shiftMob_mobQ, shiftMob_mobQ, mobQ_eq_iff] at hxy
  rw [mobQ_eq_iff]
  have hcp := profile_mem ha p.2.property.1
  have hcr := profile_mem ha r.2.property.1
  rcases hxy with h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · have h2 : p.2 = r.2 := by have := congrArg Prod.snd h; exact this
    have h1 := congrArg (fun z : I × I ↦ (z.1 : ℝ)) h
    simp only [shiftSq] at h1
    rw [h2] at h1
    refine Or.inl (Prod.ext (Subtype.ext ?_) h2)
    exact slide_inj hcr p.1.property r.1.property h1
  · have e1 : (p.1 : ℝ) = 0 :=
      slide_eq_zero hcp p.1.property (congrArg Subtype.val h1)
    have e2 : (r.1 : ℝ) = 1 :=
      slide_eq_one hcr r.1.property (congrArg Subtype.val h2)
    exact Or.inr (Or.inl ⟨Subtype.ext e1, Subtype.ext e2, h3⟩)
  · have e1 : (p.1 : ℝ) = 1 :=
      slide_eq_one hcp p.1.property (congrArg Subtype.val h1)
    have e2 : (r.1 : ℝ) = 0 :=
      slide_eq_zero hcr r.1.property (congrArg Subtype.val h2)
    exact Or.inr (Or.inr ⟨Subtype.ext e1, Subtype.ext e2, h3⟩)

/-- `shiftMob` is surjective. -/
theorem surjective_shiftMob (a : ℝ) (ha : 0 < a) : Surjective (shiftMob a ha) := by
  intro y
  obtain ⟨⟨s, t⟩, rfl⟩ := surjective_mobQ y
  have hc := profile_mem ha t.property.1
  have hcont : ContinuousOn (slide (profile a t)) (Icc 0 1) := by
    unfold slide; fun_prop
  have hivt := intermediate_value_Icc zero_le_one hcont
  have hs : (s : ℝ) ∈ Icc (slide (profile a t) 0) (slide (profile a t) 1) := by
    simp only [slide]
    exact ⟨by simpa using s.property.1, by simpa using s.property.2⟩
  obtain ⟨s₀, hs₀, hs₀eq⟩ := hivt hs
  refine ⟨mobQ (⟨s₀, hs₀⟩, t), ?_⟩
  rw [shiftMob_mobQ]
  congr 1
  exact Prod.ext (Subtype.ext hs₀eq) rfl

/-- The homeomorphism `shiftHomeo a` of the Möbius band. -/
def shiftHomeo (a : ℝ) (ha : 0 < a) : Mob ≃ₜ Mob :=
  (continuous_shiftMob a ha).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨injective_shiftMob a ha, surjective_shiftMob a ha⟩)

/-- `shiftHomeo a` acts as `shiftMob a`. -/
theorem shiftHomeo_apply (a : ℝ) (ha : 0 < a) (x : Mob) :
    shiftHomeo a ha x = shiftMob a ha x := rfl

/-- `shiftHomeo a` is the identity at heights `t ≥ a`. -/
theorem shiftHomeo_apply_of_le (a : ℝ) (ha : 0 < a) (p : I × I) (hp : a ≤ (p.2 : ℝ)) :
    shiftHomeo a ha (mobQ p) = mobQ p := by
  rw [shiftHomeo_apply, shiftMob_mobQ]
  congr 1
  refine Prod.ext (Subtype.ext ?_) rfl
  simp [shiftSq, profile_eq_zero ha hp, slide]

/-- The edge point `mobQ (1/2, 0)`. -/
def edgePt : Mob := mobQ (⟨1 / 2, by norm_num, by norm_num⟩, 0)

/-- The edge point `mobQ (3/4, 0)`. -/
def edgePt' : Mob := mobQ (⟨3 / 4, by norm_num, by norm_num⟩, 0)

/-- `shiftHomeo a` moves `mobQ (1/2, 0)` to `mobQ (3/4, 0)`. -/
theorem shiftHomeo_edgePt (a : ℝ) (ha : 0 < a) : shiftHomeo a ha edgePt = edgePt' := by
  rw [edgePt, shiftHomeo_apply, shiftMob_mobQ, edgePt']
  congr 1
  refine Prod.ext (Subtype.ext ?_) rfl
  simp only [shiftSq, profile, slide, Set.Icc.coe_zero, zero_div, sub_zero]
  norm_num

/-- The two edge points are distinct. -/
theorem edgePt_ne : edgePt ≠ edgePt' := by
  intro h
  have hmem : ((⟨1 / 2, by norm_num, by norm_num⟩ : I), (0 : I)) ∈ chartSet := by
    refine ⟨?_, ?_, ?_⟩ <;> norm_num
  have := congrArg (fun z : I × I ↦ (z.1 : ℝ)) ((mobQ_eq_iff_of_mem_chartSet hmem).1 h)
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp4583

end
end _Consolidated_017

-- Source: TbeOp5269/Space.lean
section _Consolidated_018

/-!
# A ray compactification with an ordinally ordered remainder

The closure of the ray graph is compact. Deleting its all-zero endpoint leaves a
locally compact, separable, connected space with a closed remainder whose
coordinate cuts run through the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped NNReal OnePoint

namespace TopologyByExample.RayCompactification

/-- The product in which the ray graph is compactified. -/
abbrev Ambient := OnePoint ℝ≥0 × (OmegaOne → unitInterval)

private def ramps (t : ℝ≥0) : OmegaOne → unitInterval := fun a ↦ ramp a t

private theorem continuous_ramps : Continuous ramps :=
  continuous_pi fun a ↦ (lipschitz_ramp a).continuous

/-- The ray graph in the ambient product. -/
def graph (t : ℝ≥0) : Ambient := (t, ramps t)

private theorem continuous_graph : Continuous graph :=
  OnePoint.isOpenEmbedding_coe.continuous.prodMk continuous_ramps

/-- The compactification endpoint removed from the final space. -/
def omitted : Ambient := (∞, fun _ ↦ 0)

/-- The compact closure of the graph. -/
abbrev Compactification := closure (range graph)

/-- The graph compactification with the all-zero remainder point removed. -/
abbrev Space := {p : Compactification // p.val ≠ omitted}

/-- Inclusion of the punctured compactification into the ambient product. -/
def ambient (p : Space) : Ambient := p.val.val

private theorem ambient_embedding : IsEmbedding ambient :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem ambient_continuous : Continuous ambient := ambient_embedding.continuous

instance : CompactSpace Compactification :=
  isCompact_iff_compactSpace.1 (isClosed_closure.isCompact)

private theorem open_puncture : IsOpen ({p : Compactification | p.val ≠ omitted}) :=
  (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl

instance : LocallyCompactSpace Space :=
  open_puncture.isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- The dense ray in the punctured compactification. -/
def ray (t : ℝ≥0) : Space :=
  ⟨⟨graph t, subset_closure (mem_range_self t)⟩, fun h ↦
    OnePoint.coe_ne_infty t (congrArg Prod.fst h)⟩

private theorem ray_continuous : Continuous ray :=
  (continuous_graph.subtype_mk _).subtype_mk _

private theorem isEmbedding_graph_ray : IsEmbedding graph :=
  .of_comp continuous_graph continuous_fst OnePoint.isOpenEmbedding_coe.isEmbedding

private theorem ray_embedding : IsEmbedding ray :=
  (IsEmbedding.of_comp_iff ambient_embedding).1 isEmbedding_graph_ray

private theorem ray_dense : DenseRange ray := by
  intro p
  rw [ambient_embedding.isInducing.closure_eq_preimage_closure_image]
  have he : ambient '' range ray = range graph := by
    rw [← range_comp]
    rfl
  rw [he]
  exact p.val.property

private theorem coe_fst_mem_closure_range_graph {t : ℝ≥0} {v : OmegaOne → unitInterval}
    (h : ((t : OnePoint ℝ≥0), v) ∈ closure (range graph)) : v = ramps t := by
  let j : ℝ≥0 × (OmegaOne → unitInterval) → Ambient := Prod.map (↑) id
  have hj : IsOpenEmbedding j := OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id
  have hh : (t, v) ∈ j ⁻¹' closure (range graph) := h
  rw [hj.isOpenMap.preimage_closure_eq_closure_preimage hj.continuous] at hh
  have he : j ⁻¹' range graph = {p | p.2 = ramps p.1} := by
    ext p
    change (∃ a, graph a = j p) ↔ p.2 = ramps p.1
    constructor
    · rintro ⟨s, hs⟩
      have hs₁ : s = p.1 := OnePoint.coe_injective (congrArg Prod.fst hs)
      have hs₂ : p.2 = ramps s := (congrArg Prod.snd hs).symm
      rwa [hs₁] at hs₂
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  have hclosed : IsClosed {p : ℝ≥0 × (OmegaOne → unitInterval) | p.2 = ramps p.1} :=
    isClosed_eq continuous_snd (continuous_ramps.comp continuous_fst)
  rwa [he, hclosed.closure_eq] at hh

private theorem range_ray_eq : range ray = {p : Space | (ambient p).1 ≠ ∞} := by
  ext p
  rcases p with ⟨⟨⟨x, v⟩, hp⟩, hne⟩
  induction x using OnePoint.rec with
  | infty =>
    exact ⟨by rintro ⟨s, h⟩; exact (OnePoint.coe_ne_infty s (congrArg (Prod.fst ∘ ambient) h)).elim,
      fun h ↦ (h rfl).elim⟩
  | coe t =>
    obtain rfl := coe_fst_mem_closure_range_graph hp
    exact ⟨fun _ ↦ OnePoint.coe_ne_infty t, fun _ ↦ ⟨t, rfl⟩⟩

private theorem open_range_ray : IsOpen (range ray) := by
  rw [range_ray_eq]
  exact (isClosed_singleton.preimage (continuous_fst.comp ambient_continuous)).isOpen_compl

private theorem ray_openEmbedding : IsOpenEmbedding ray :=
  ⟨ray_embedding, open_range_ray⟩

private theorem remainder_fst {p : Space} (hp : p ∉ range ray) : (ambient p).1 = ∞ := by
  by_contra h
  exact hp (range_ray_eq.symm ▸ h)

private theorem tail_tendsto :
    Tendsto ((↑) : ℝ≥0 → OnePoint ℝ≥0) atTop (𝓝 ∞) := by
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℝ≥0))

private def cut (a : OmegaOne) : OmegaOne → unitInterval := fun b ↦ if a ≤ b then 1 else 0

private theorem tendsto_sample (a : OmegaOne) :
    Tendsto (graph ∘ rampSample a) atTop (𝓝 (∞, cut a)) := by
  refine (tail_tendsto.comp (tendsto_rampSample_atTop a)).prodMk_nhds (tendsto_pi_nhds.2 fun b ↦ ?_)
  apply tendsto_const_nhds.congr'
  rcases lt_trichotomy b a with h | h | h
  · simp only [cut, ite_eq_right (not_le.2 h)]
    exact (eventually_ramp_rampSample_before h).mono fun _ he ↦ he.symm
  · subst b
    simp only [cut, ite_eq_left le_rfl]
    exact (eventually_ramp_rampSample_self a).mono fun _ he ↦ he.symm
  · simp only [cut, ite_eq_left h.le]
    exact (eventually_ramp_rampSample_after h).mono fun _ he ↦ he.symm

/-- The remainder contains the cut beginning at every countable ordinal. -/
def cutPoint (a : OmegaOne) : Space :=
  ⟨⟨(∞, cut a), mem_closure_of_tendsto (tendsto_sample a)
      (.of_forall fun n ↦ mem_range_self (rampSample a n))⟩, by
    intro h
    have h' := congrArg (fun p : Ambient ↦ p.2 a) h
    change cut a a = 0 at h'
    simp [cut] at h'⟩

private theorem cutPoint_coord (a b : OmegaOne) :
    (ambient (cutPoint a)).2 b = if a ≤ b then 1 else 0 := rfl

private theorem ordered_remainder_coords {p : Space} (hp : p ∉ range ray)
    {a b : OmegaOne} (hab : a < b) : (ambient p).2 a = 0 ∨ (ambient p).2 b = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_ramp_eq_zero_or_eq_one hab)
  let F := graph '' Iic N
  let Q : Set Ambient := {q | q.2 a = 0 ∨ q.2 b = 1}
  have hNc : IsCompact (Iic N) := by
    simpa only [Icc_bot] using (isCompact_Icc (a := (⊥ : ℝ≥0)) (b := N))
  have hF : IsClosed F := (hNc.image continuous_graph).isClosed
  have hQ : IsClosed Q :=
    (isClosed_eq ((continuous_apply a).comp continuous_snd) continuous_const).union
      (isClosed_eq ((continuous_apply b).comp continuous_snd) continuous_const)
  have hcover : range graph ⊆ F ∪ Q := by
    rintro _ ⟨t, rfl⟩
    by_cases h : t ≤ N
    · exact Or.inl ⟨t, h, rfl⟩
    · exact Or.inr (hN t (le_of_not_ge h))
  have h := closure_minimal hcover (hF.union hQ) p.val.property
  refine h.resolve_left ?_
  rintro ⟨t, _, ht⟩
  exact OnePoint.coe_ne_infty t ((congrArg Prod.fst ht).trans (remainder_fst hp))

private theorem remainder_positive_coord {p : Space} (hp : p ∉ range ray) :
    ∃ a : OmegaOne, 0 < (ambient p).2 a := by
  by_contra! h
  apply p.property
  refine Prod.ext (remainder_fst hp) (funext fun a ↦ ?_)
  exact le_antisymm (h a) (unitInterval.nonneg _)

/-- The punctured compactification is connected in the sense of having no nontrivial
clopen sets. -/
theorem preconnectedSpace : PreconnectedSpace Space := ray_dense.preconnectedSpace ray_continuous

/-- The punctured compactification is separable. -/
theorem separableSpace : SeparableSpace Space := ray_dense.separableSpace ray_continuous

/-- No countable family of initial-coordinate neighbourhoods covers the remainder. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  let U : OmegaOne → Set Space := fun a ↦ range ray ∪ {p | 0 < (ambient p).2 a}
  have hU (a : OmegaOne) : IsOpen (U a) := open_range_ray.union
    (isOpen_lt continuous_const
      ((continuous_apply a).comp (continuous_snd.comp ambient_continuous)))
  have hcov : (univ : Set Space) ⊆ ⋃ a, U a := by
    intro p _
    by_cases hp : p ∈ range ray
    · exact mem_iUnion.2 ⟨⊥, Or.inl hp⟩
    · obtain ⟨a, ha⟩ := remainder_positive_coord hp
      exact mem_iUnion.2 ⟨a, Or.inr ha⟩
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_univ_iff.2 hL).elim_countable_subcover U hU hcov
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨c, hbc⟩ := exists_gt b
  obtain ⟨a, har, ha⟩ := mem_iUnion₂.1 (hrcov (mem_univ (cutPoint c)))
  rcases ha with h | h
  · exact (range_ray_eq ▸ h) rfl
  · change 0 < (ambient (cutPoint c)).2 a at h
    rw [cutPoint_coord, ite_eq_right (not_le.2 ((hb har).trans_lt hbc))] at h
    exact lt_irrefl _ h

private def radius (x : ℝ≥0) : ℝ := 1 / ((x : ℝ) + 1)

private theorem radius_pos (x : ℝ≥0) : 0 < radius x := by unfold radius; positivity

private theorem radius_le_one (x : ℝ≥0) : radius x ≤ 1 := by
  unfold radius
  have hx : (0 : ℝ) ≤ x := x.property
  exact (div_le_iff₀ (by positivity)).2 (by linarith)

private theorem radius_tendsto {ι : Type*} {a : ι → ℝ≥0} {l : Filter ι} (ha : Tendsto a l atTop) :
    Tendsto (radius ∘ a) l (𝓝 0) := by
  apply Metric.tendsto_nhds.2
  intro ε hε
  let r : ℝ≥0 := ⟨1 / ε, by positivity⟩
  filter_upwards [ha.eventually (eventually_ge_atTop r)] with x hx
  change 1 / ε ≤ (a x : ℝ) at hx
  have h₁ := (div_le_iff₀ hε).1 hx
  rw [Function.comp_apply, Real.dist_0_eq_abs, abs_of_pos (radius_pos (a x))]
  unfold radius
  exact (div_lt_iff₀ (by positivity)).2 (by linarith [mul_add ε (a x : ℝ) 1])

private theorem shrink_inside_ray (A : Set Space) (hA : IsClosed A) (hAr : A ⊆ range ray) :
    ∃ U : Set Space, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ range ray := by
  classical
  let V := ⋃ a ∈ ray ⁻¹' A, Metric.ball a (radius a)
  let U := ray '' V
  have hVo : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  refine ⟨U, ray_openEmbedding.isOpenMap _ hVo, ?_, ?_⟩
  · intro p hp
    obtain ⟨t, rfl⟩ := hAr hp
    exact ⟨t, mem_iUnion₂.2 ⟨t, hp, Metric.mem_ball_self (radius_pos t)⟩, rfl⟩
  · intro p hp
    by_contra hpW
    let l := 𝓝[U] p
    let : NeBot l := mem_closure_iff_nhdsWithin_neBot.1 hp
    let t := Function.invFun ray
    have hR (x : U) : ray (t x.val) = x.val := by
      obtain ⟨y, _, hy⟩ := x.property
      exact Function.invFun_eq ⟨y, hy⟩
    have hC (x : U) : ∃ a : ℝ≥0, ray a ∈ A ∧ dist (t x.val) a < radius a := by
      obtain ⟨y, hy, hyx⟩ := x.property
      have hty := ray_embedding.injective ((hR x).trans hyx.symm)
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hy
      exact ⟨a, ha, hty.symm ▸ hya⟩
    let a (x : Space) : ℝ≥0 := if h : x ∈ U then (hC ⟨x, h⟩).choose else 0
    have hEv : ∀ᶠ x in l, ray (t x) = x ∧ ray (a x) ∈ A ∧ dist (t x) (a x) < radius (a x) := by
      filter_upwards [self_mem_nhdsWithin (s := U) (a := p)] with x hx
      exact ⟨hR ⟨x, hx⟩, by simpa only [a, dite_eq_left hx] using (hC ⟨x, hx⟩).choose_spec⟩
    have hgt : Tendsto (graph ∘ t) l (𝓝 (ambient p)) :=
      ((ambient_continuous.tendsto p).mono_left nhdsWithin_le_nhds).congr'
        (hEv.mono fun x hx ↦ congrArg ambient hx.1.symm)
    have ht : Tendsto t l atTop := by
      rw [← cocompact_eq_atTop, ← coclosedCompact_eq_cocompact,
        ← OnePoint.comap_coe_nhds_infty, tendsto_comap_iff]
      exact remainder_fst hpW ▸ ((continuous_fst.tendsto (ambient p)).comp hgt)
    have ha : Tendsto a l atTop := by
      refine tendsto_atTop.2 fun r ↦ ?_
      filter_upwards [hEv, ht.eventually (eventually_ge_atTop (r + 1))] with x hx hxt
      have hdist := hx.2.2.trans_le (radius_le_one (a x))
      rw [NNReal.dist_eq] at hdist
      have hlt := (abs_lt.1 hdist).2
      have hr : (r : ℝ) + 1 ≤ t x := hxt
      change (r : ℝ) ≤ a x
      linarith
    have hdist : Tendsto (fun x ↦ dist (t x) (a x)) l (𝓝 0) :=
      squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) (hEv.mono fun _ hx ↦ hx.2.2.le)
        (radius_tendsto ha)
    have hcoord (b : OmegaOne) : Tendsto (fun x ↦ ramp b (a x)) l (𝓝 ((ambient p).2 b)) := by
      have hct : Tendsto (fun x ↦ ramp b (t x)) l (𝓝 ((ambient p).2 b)) :=
        (((continuous_apply b).comp continuous_snd).tendsto (ambient p)).comp hgt
      apply hct.congr_dist
      apply squeeze_zero (fun _ ↦ dist_nonneg) _ hdist
      intro x
      simpa only [NNReal.coe_one, one_mul] using (lipschitz_ramp b).dist_le_mul (t x) (a x)
    have hga : Tendsto (graph ∘ a) l (𝓝 (ambient p)) := by
      have hp' : ambient p = (∞, (ambient p).2) := Prod.ext (remainder_fst hpW) rfl
      rw [hp']
      exact (tail_tendsto.comp ha).prodMk_nhds (tendsto_pi_nhds.2 hcoord)
    have hra : Tendsto (ray ∘ a) l (𝓝 p) := ambient_embedding.isInducing.tendsto_nhds_iff.2 hga
    exact hpW (hAr (hA.mem_of_tendsto hra (hEv.mono fun _ hx ↦ hx.2.1)))

private theorem unbounded_remainder_step {A : Set Space}
    (h : ∀ a : OmegaOne, ∃ p ∈ A \ range ray, (ambient p).2 a ≠ 1) (a : OmegaOne) :
    ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ A \ range ray ∧
      (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
  obtain ⟨p, hp, hpa⟩ := h a
  obtain ⟨c, hc⟩ := remainder_positive_coord hp.2
  obtain ⟨b, hb⟩ := exists_gt (max a c)
  refine ⟨b, p, (le_max_left _ _).trans_lt hb, hp, hpa, ?_⟩
  exact (ordered_remainder_coords hp.2 ((le_max_right _ _).trans_lt hb)).resolve_left hc.ne'

private theorem bounded_remainder (A B : Set Space) (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) :
    (∃ a : OmegaOne, ∀ p ∈ A \ range ray, (ambient p).2 a = 1) ∨
      ∃ b : OmegaOne, ∀ p ∈ B \ range ray, (ambient p).2 b = 1 := by
  classical
  by_contra! h
  obtain ⟨hA', hB'⟩ := h
  let D (n : ℕ) := if Even n then A else B
  have hstep (n : ℕ) (a : OmegaOne) :
      ∃ (b : OmegaOne) (p : Space), a < b ∧ p ∈ D n \ range ray ∧
        (ambient p).2 a ≠ 1 ∧ (ambient p).2 b = 1 := by
    by_cases hn : Even n
    · simpa only [D, ite_eq_left hn] using unbounded_remainder_step hA' a
    · simpa only [D, ite_eq_right hn] using unbounded_remainder_step hB' a
  choose next pt hnext hpt hlow hhigh using hstep
  let b : ℕ → OmegaOne := Nat.rec ⊥ fun n a ↦ next n a
  let q (n : ℕ) := pt n (b n)
  have hmono : StrictMono b := strictMono_nat_of_lt_succ fun n ↦ hnext n (b n)
  have hq (n : ℕ) : q n ∈ D n \ range ray := hpt n (b n)
  have hbdd : BddAbove (range b) := OmegaOne.bddAbove_of_countable (countable_range b)
  let γ := ⨆ n, b n
  have hbLt (n : ℕ) : b n < γ :=
    (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have ht : Tendsto q atTop (𝓝 (cutPoint γ)) := by
    apply ambient_embedding.isInducing.tendsto_nhds_iff.2
    change Tendsto (ambient ∘ q) atTop (𝓝 (∞, cut γ))
    have hf : Tendsto (fun n ↦ (ambient (q n)).1) atTop (𝓝 ∞) :=
      tendsto_const_nhds.congr fun n ↦ (remainder_fst (hq n).2).symm
    refine hf.prodMk_nhds (tendsto_pi_nhds.2 fun a ↦ tendsto_const_nhds.congr' ?_)
    by_cases ha : γ ≤ a
    · simp only [cut, ite_eq_left ha]
      refine .of_forall fun n ↦ ?_
      have hn : (ambient (q n)).2 (b (n + 1)) = 1 := hhigh n (b n)
      have hn0 : (ambient (q n)).2 (b (n + 1)) ≠ 0 := by rw [hn]; exact one_ne_zero
      exact ((ordered_remainder_coords (hq n).2 ((hbLt (n + 1)).trans_le ha)).resolve_left hn0).symm
    · obtain ⟨N, hN⟩ := (lt_ciSup_iff hbdd).1 (lt_of_not_ge ha)
      simp only [cut, ite_eq_right ha]
      filter_upwards [eventually_ge_atTop N] with n hn
      have hna := hN.trans_le (hmono.monotone hn)
      exact ((ordered_remainder_coords (hq n).2 hna).resolve_right (hlow n (b n))).symm
  have hAγ : cutPoint γ ∈ A :=
    hA.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n)
      (fun a b h ↦ by change 2 * a < 2 * b; omega))) (.of_forall fun n ↦ by
        simpa only [Function.comp_apply, D, even_two_mul, ite_eq_left]
          using (hq (2 * n)).1)
  have hBγ : cutPoint γ ∈ B :=
    hB.mem_of_tendsto (ht.comp (StrictMono.tendsto_atTop (φ := fun n : ℕ ↦ 2 * n + 1)
      (fun a b h ↦ by change 2 * a + 1 < 2 * b + 1; omega))) (.of_forall fun n ↦ by
        simpa [D, Nat.not_even_two_mul_add_one] using (hq (2 * n + 1)).1)
  exact Set.disjoint_left.1 hd hAγ hBγ

private theorem exists_compact_closed_of_coord_eq_one (a : OmegaOne) :
    ∃ K : Set Space, IsClosed K ∧ IsCompact K ∧ {p | (ambient p).2 a = 1} ⊆ interior K := by
  let T : Set Ambient := {p | (1 / 2 : ℝ) ≤ ((p.2 a : unitInterval) : ℝ)}
  have hcont : Continuous (fun p : Ambient ↦ ((p.2 a : unitInterval) : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply a).comp continuous_snd)
  have hT : IsClosed T := isClosed_le continuous_const hcont
  let K := ambient ⁻¹' T
  refine ⟨K, hT.preimage ambient_continuous, ?_, ?_⟩
  · apply ambient_embedding.isInducing.isCompact_iff.2
    have he : ambient '' K = closure (range graph) ∩ T := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.val.property, hx⟩
      · rintro ⟨hp, hpT⟩
        have hn : p ≠ omitted := by
          rintro rfl
          change (1 / 2 : ℝ) ≤ (0 : unitInterval).val at hpT
          norm_num at hpT
        exact ⟨⟨⟨p, hp⟩, hn⟩, hpT, rfl⟩
    rw [he]
    exact (isClosed_closure.inter hT).isCompact
  · let U : Set Space := {p | (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)}
    have hU : IsOpen U := isOpen_lt continuous_const (hcont.comp ambient_continuous)
    have hUK : U ⊆ K := fun p hp ↦
      show (1 / 2 : ℝ) ≤ (((ambient p).2 a : unitInterval) : ℝ) from
        le_of_lt (show (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ) from hp)
    apply (hU.subset_interior_iff.2 hUK).trans'
    intro p hp
    change (ambient p).2 a = 1 at hp
    change (1 / 2 : ℝ) < (((ambient p).2 a : unitInterval) : ℝ)
    rw [hp]
    norm_num

/-- The punctured compactification is normal. -/
theorem normalSpace : NormalSpace Space := by
  let : NormalSpace (range ray) := ray_embedding.toHomeomorph.normalSpace
  apply normalSpace_of_open_core open_range_ray shrink_inside_ray
  intro A B hA hB hd
  rcases bounded_remainder A B hA hB hd with ⟨a, ha⟩ | ⟨b, hb⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one a
    exact ⟨K, hK, hKc, Or.inl fun p hp ↦ hKi (ha p hp)⟩
  · obtain ⟨K, hK, hKc, hKi⟩ := exists_compact_closed_of_coord_eq_one b
    exact ⟨K, hK, hKc, Or.inr fun p hp ↦ hKi (hb p hp)⟩

end TopologyByExample.RayCompactification

end
end _Consolidated_018

-- Source: TbeOp3157/Expansion.lean
section _Consolidated_019

/-!
# Point-finite clopen expansions

The Cantor–Bendixson ranks of a countable scattered set give an isolating neighborhood
at each point. Refining these neighborhoods by the earlier members in an enumeration
makes the family point-finite in the ambient space.

Support for TBE-OP-3157.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0635

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private theorem clopen_nhds {x : Space} {V : Set Space} (hV : V ∈ 𝓝 x) :
    ∃ W : Set Space, IsClopen W ∧ x ∈ W ∧ W ⊆ V := by
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : Space → Ultrafilter ℕ)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hx, hs⟩ := hb.mem_nhds_iff.mp hV
  exact ⟨_, ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩, hx, hs⟩

private def rank {D : Set Space} (x : D) : Ordinal :=
  sInf {α | x.val ∉ derivedSet (cbLevel D α)}

private theorem in_level {D : Set Space} {y : D} {α : Ordinal} (h : α ≤ rank y) :
    y.val ∈ cbLevel D α := by
  rw [cbLevel_eq]
  refine ⟨y.property, mem_iInter.mpr fun β => ?_⟩
  by_contra hb
  exact (β.property.trans_le h).not_ge (csInf_le' (s := {γ | y.val ∉ derivedSet (cbLevel D γ)}) hb)

private theorem isolating {D : Set Space} (hD : D.Countable) (x : D) :
    ∃ W : Set Space, IsClopen W ∧ x.val ∈ W ∧ ∀ y : D, y.val ∈ W → y ≠ x → rank y < rank x := by
  have he : {α | x.val ∉ derivedSet (cbLevel D α)}.Nonempty := by
    refine ⟨Order.succ (cbHeight D), ?_⟩
    change x.val ∉ derivedSet (cbLevel D (Order.succ (cbHeight D)))
    rw [cbLevel_succ_cbHeight (scattered_countable hD)]
    simp [derivedSet, AccPt]
  have hr : x.val ∉ derivedSet (cbLevel D (rank x)) := csInf_mem he
  change ¬ AccPt x.val (𝓟 (cbLevel D (rank x))) at hr
  rw [accPt_iff_nhds] at hr
  push Not at hr
  obtain ⟨N, hN, h⟩ := hr
  obtain ⟨W, hW, hx, hs⟩ := clopen_nhds hN
  refine ⟨W, hW, hx, fun y hy hne => lt_of_not_ge fun hle => ?_⟩
  exact hne (Subtype.ext (h y.val ⟨hs hy, in_level hle⟩))

/-- Each countable subset has a point-finite expansion by clopen sets in the ambient space. -/
theorem pointFinite_clopen {D : Set Space} (hD : D.Countable) :
    ∃ U : D → Set Space, (∀ x, IsClopen (U x) ∧ x.val ∈ U x) ∧
      ∀ t, {x | t ∈ U x}.Finite := by
  classical
  choose W hc hw hr using isolating hD
  obtain ⟨e, hinj⟩ := hD.to_subtype.exists_injective_nat
  let S (x : D) := e ⁻¹' Iic (e x)
  have hS (x : D) : (S x).Finite := (finite_Iic (e x)).preimage hinj.injOn
  let C (x z : D) := if x.val ∈ W z then W z else (W z)ᶜ
  let U (x : D) := ⋂ z ∈ S x, C x z
  have hC (x z : D) : IsClopen (C x z) := by
    dsimp [C]
    split_ifs
    · exact hc z
    · exact (hc z).compl
  have hu {x : D} {t : Space} (h : t ∈ U x) {z : D} (hz : e z ≤ e x) :
      t ∈ W z ↔ x.val ∈ W z := by
    have hm : t ∈ C x z := mem_iInter₂.mp h z hz
    by_cases hx : x.val ∈ W z <;> simp_all [C]
  refine ⟨U, fun x => ⟨(hS x).isClopen_biInter (fun z _ => hC x z),
    mem_iInter₂.mpr (fun z _ => by by_cases hx : x.val ∈ W z <;> simp [C, hx])⟩, fun t => ?_⟩
  let A := {x : D | t ∈ U x}
  rcases A.eq_empty_or_nonempty with h | h
  · change A.Finite
    simp [h]
  have hm := csInf_mem (h.image (fun x : D => rank x))
  obtain ⟨x, hx, heq⟩ := hm
  apply (hS x).subset
  intro y hy
  change e y ≤ e x
  by_contra! hlt
  have htx := (hu hx (le_refl (e x))).mpr (hw x)
  have hyw := (hu hy hlt.le).mp htx
  have hdrop := hr x y hyw (fun h => hlt.ne (congrArg e h.symm))
  have hmin := csInf_le' (s := rank '' A) (mem_image_of_mem rank hy)
  exact hdrop.not_ge (heq.trans_le hmin)

end TopologyByExample.OpenProblems.Solutions.TbeOp3157

end
end _Consolidated_019

-- Source: TbeOp1487/Norm.lean
section _Consolidated_020

/-!
# A group norm on `ℝ` for which every nonzero cyclic subgroup is dense

With the atoms `atom n j` of `TbeOp1487.Construction`, let
`D n y = 2⁻ⁿ ∑ⱼ ‖y * atom n j‖`, where `‖x‖` is the distance from `x` to the nearest integer.
This is the average of `‖y c‖` over the atoms of stage `n`, each with weight `2⁻ⁿ`.

## Main results

* `dist_D_succ_le`: `|D (n + 1) y - D n y| ≤ 3 |y| η (n + 1)`, since each child is within
  `3 η (n + 1)` of its parent. Hence `D n y` converges to a limit `normN y`, and
  `|normN y - D n y| ≤ 4 |y| η (n + 1)` (`abs_normN_sub_D_le`).
* `normN` is a group norm on `ℝ` (`normN_add_le`, `normN_neg`, `normN_pos`), bounded by a
  multiple of `|y|` (`normN_le`). Positivity uses the two children of each atom: their
  distance `d` lies in `(η, 3 η)`, and `‖y c‖ + ‖y c'‖ ≥ ‖y d‖ = |y| d`.
* `exists_normN_zsmul_sub_lt`: for `t ≠ 0`, every real `s` and `ε > 0` there is an integer
  `k` with `normN (k t - s) < ε`. One reduces to `t > 0` and `s ∈ [0, t)`, chooses a stage
  `n` with `t ∈ [T n⁻¹, T n]` and `ε n ≤ ε`, takes `k ≤ K n` from the uniform bound (all atoms
  but one are approximated to within `ε n / 4`; the discarded atom has weight `2⁻ⁿ`), and the
  choice of `η (n + 1)` makes the error from the later stages at most `ε n / 3`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- The average of `‖y c‖` over the atoms `c` of stage `n`. -/
def D (n : ℕ) (y : ℝ) : ℝ := ((2 : ℝ) ^ n)⁻¹ * ∑ j, circNorm (y * atom n j)

/-- The averages are nonnegative. -/
theorem D_nonneg (n : ℕ) (y : ℝ) : 0 ≤ D n y :=
  mul_nonneg (by positivity) (Finset.sum_nonneg fun j _ ↦ circNorm_nonneg _)

/-- The averages vanish at `0`. -/
theorem D_zero (n : ℕ) : D n 0 = 0 := by simp [D, circNorm_zero]

/-- The averages are even. -/
theorem D_neg (n : ℕ) (y : ℝ) : D n (-y) = D n y := by
  simp only [D, neg_mul, circNorm_neg]

/-- The averages are subadditive. -/
theorem D_add_le (n : ℕ) (y z : ℝ) : D n (y + z) ≤ D n y + D n z := by
  simp only [D, ← mul_add, ← Finset.sum_add_distrib]
  gcongr with j
  rw [add_mul]
  exact circNorm_add_le _ _

/-- The averages are bounded by a multiple of `|y|`. -/
theorem D_le (n : ℕ) (y : ℝ) : D n y ≤ |y| * (((2 : ℝ) ^ n)⁻¹ * ∑ j, |atom n j|) := by
  rw [D, mul_left_comm]
  gcongr
  rw [Finset.mul_sum]
  gcongr with j
  calc circNorm (y * atom n j) ≤ |y * atom n j| := circNorm_le_abs _
    _ = |y| * |atom n j| := abs_mul _ _

/-- `D n` written as a sum over the indices of stage `n + 1`, each through its parent. -/
theorem D_eq_sum_parent (n : ℕ) (y : ℝ) :
    D n y = ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ j, circNorm (y * atom n (split n j).1) := by
  have hsum : ∑ j, circNorm (y * atom n (split n j).1) = 2 * ∑ p, circNorm (y * atom n p) := by
    rw [Fintype.sum_equiv (split n) _ (fun x ↦ circNorm (y * atom n x.1)) (fun _ ↦ rfl),
      Fintype.sum_prod_type]
    simp [Finset.mul_sum, two_mul]
  rw [hsum, D, pow_succ]
  field_simp

/-- Consecutive averages differ by at most `3 |y| η (n + 1)`. -/
theorem dist_D_succ_le (n : ℕ) (y : ℝ) : |D (n + 1) y - D n y| ≤ 3 * |y| * scale (n + 1) := by
  rw [D_eq_sum_parent n y, D, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul,
    abs_of_pos (by positivity)]
  have hb : ∀ j, |circNorm (y * atom (n + 1) j) - circNorm (y * atom n (split n j).1)| ≤
      |y| * (3 * scale (n + 1)) := by
    intro j
    refine (abs_circNorm_sub_circNorm_le _ _).trans ?_
    rw [← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left (abs_atom_succ_sub_parent n j) (abs_nonneg y)
  calc ((2 : ℝ) ^ (n + 1))⁻¹ * |∑ j, (circNorm (y * atom (n + 1) j) -
        circNorm (y * atom n (split n j).1))|
      ≤ ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ _j : Fin (2 ^ (n + 1)), |y| * (3 * scale (n + 1)) := by
        gcongr
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ ↦ hb j)
    _ = 3 * |y| * scale (n + 1) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast
        field_simp

/-- Geometric bound on the differences of the averages from stage `n` on. -/
theorem dist_D_succ_le_geometric (n : ℕ) (y : ℝ) (i : ℕ) :
    dist (D (n + i) y) (D (n + i + 1) y) ≤ 3 * |y| * scale (n + 1) * (1 / 16) ^ i := by
  rw [Real.dist_eq, abs_sub_comm]
  refine (dist_D_succ_le (n + i) y).trans ?_
  have h := scale_add_le (n + 1) i
  rw [show n + 1 + i = n + i + 1 by omega] at h
  calc 3 * |y| * scale (n + i + 1) ≤ 3 * |y| * (scale (n + 1) * (1 / 16) ^ i) := by gcongr
    _ = _ := by ring

/-- The averages form a Cauchy sequence. -/
theorem cauchySeq_D (y : ℝ) : CauchySeq fun n ↦ D n y := by
  refine cauchySeq_of_le_geometric (1 / 16) (3 * |y| * scale 1) (by norm_num) fun i ↦ ?_
  simpa using dist_D_succ_le_geometric 0 y i

/-- The group norm: the limit of the averages `D n y`. -/
def normN (y : ℝ) : ℝ := limUnder atTop fun n ↦ D n y

/-- The averages converge to `normN y`. -/
theorem tendsto_D (y : ℝ) : Tendsto (fun n ↦ D n y) atTop (𝓝 (normN y)) :=
  (cauchySeq_D y).tendsto_limUnder

/-- The error of the stage-`n` average: `|normN y - D n y| ≤ 4 |y| η (n + 1)`. -/
theorem abs_normN_sub_D_le (n : ℕ) (y : ℝ) : |normN y - D n y| ≤ 4 * |y| * scale (n + 1) := by
  have ht : Tendsto (fun i ↦ D (n + i) y) atTop (𝓝 (normN y)) :=
    (tendsto_D y).comp (tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ by omega)
      fun b ↦ ⟨b, by omega⟩)
  have h := dist_le_of_le_geometric_of_tendsto₀ (f := fun i ↦ D (n + i) y) (1 / 16)
    (3 * |y| * scale (n + 1)) (by norm_num) (fun i ↦ dist_D_succ_le_geometric n y i) ht
  rw [Real.dist_eq, abs_sub_comm] at h
  simp only [Nat.add_zero] at h
  refine h.trans ?_
  have : 0 ≤ |y| * scale (n + 1) := mul_nonneg (abs_nonneg y) (scale_pos _).le
  rw [div_le_iff₀ (by norm_num)]
  nlinarith

/-- `normN` is nonnegative. -/
theorem normN_nonneg (y : ℝ) : 0 ≤ normN y :=
  ge_of_tendsto' (tendsto_D y) fun n ↦ D_nonneg n y

/-- `normN 0 = 0`. -/
theorem normN_zero : normN 0 = 0 :=
  tendsto_nhds_unique (tendsto_D 0) (by simp [D_zero])

/-- `normN` is even. -/
theorem normN_neg (y : ℝ) : normN (-y) = normN y :=
  tendsto_nhds_unique (tendsto_D (-y)) (by simpa [D_neg] using tendsto_D y)

/-- `normN` is subadditive. -/
theorem normN_add_le (y z : ℝ) : normN (y + z) ≤ normN y + normN z :=
  le_of_tendsto_of_tendsto' (tendsto_D (y + z)) ((tendsto_D y).add (tendsto_D z))
    fun n ↦ D_add_le n y z

/-- `normN y` is bounded by a constant times `|y|`. -/
theorem normN_le (y : ℝ) : normN y ≤ |y| * (((2 : ℝ) ^ 0)⁻¹ * ∑ j, |atom 0 j| + 4) := by
  have h1 := abs_normN_sub_D_le 0 y
  have h2 := D_le 0 y
  have h3 := scale_le 1
  have : |y| * scale (0 + 1) ≤ |y| := by
    refine mul_le_of_le_one_right (abs_nonneg y) (h3.trans ?_)
    norm_num
  rw [abs_le] at h1
  nlinarith

/-- `normN` is positive away from `0`. -/
theorem normN_pos {y : ℝ} (hy : y ≠ 0) : 0 < normN y := by
  have hy' : 0 < |y| := abs_pos.mpr hy
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < 1 / (6 * |y|) by positivity)
    (show (1 / 16 : ℝ) < 1 by norm_num)
  have hs : 3 * |y| * scale (n + 1) ≤ 1 / 2 := by
    have h := (scale_le (n + 1)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_succ n))
    have : scale (n + 1) ≤ 1 / (6 * |y|) := h.trans hn.le
    rw [le_div_iff₀ (by positivity)] at this
    linarith
  -- lower bound for `D (n + 1) y` from the pairs of children
  have hpair : ∀ p : Fin (2 ^ n), |y| * scale (n + 1) <
      circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
        circNorm (y * atom (n + 1) ((split n).symm (p, 1))) := by
    intro p
    obtain ⟨g1, g2⟩ := children_gap n p
    set d := atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0))
    have hsub := circNorm_sub_le (y * atom (n + 1) ((split n).symm (p, 1)))
      (y * atom (n + 1) ((split n).symm (p, 0)))
    rw [← mul_sub] at hsub
    have hd0 : 0 < d := (scale_pos _).trans g1
    have habs : |y * d| ≤ 1 / 2 := by
      rw [abs_mul, abs_of_pos hd0]
      nlinarith
    rw [circNorm_eq_abs habs, abs_mul, abs_of_pos hd0] at hsub
    have : |y| * scale (n + 1) < |y| * d := mul_lt_mul_of_pos_left g1 hy'
    linarith
  have hDlow : |y| * scale (n + 1) / 2 < D (n + 1) y := by
    have hsum : ∑ j, circNorm (y * atom (n + 1) j) = ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) := by
      rw [Fintype.sum_equiv (split n) _
        (fun x ↦ circNorm (y * atom (n + 1) ((split n).symm x))) (fun j ↦ by simp),
        Fintype.sum_prod_type]
      simp [Fin.sum_univ_two]
    have hlt : ∑ _p : Fin (2 ^ n), |y| * scale (n + 1) < ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) :=
      Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun p _ ↦ hpair p
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hlt
    rw [D, hsum]
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    push_cast at hlt
    rw [pow_succ, mul_inv]
    calc |y| * scale (n + 1) / 2 = ((2 : ℝ) ^ n)⁻¹ * 2⁻¹ * (2 ^ n * (|y| * scale (n + 1))) := by
          field_simp
      _ < _ := by gcongr
  have htail := abs_normN_sub_D_le (n + 1) y
  have hsc := scale_succ_le (n + 1)
  rw [abs_le] at htail
  have : 4 * |y| * scale (n + 1 + 1) ≤ |y| * scale (n + 1) / 4 := by
    have : 0 ≤ |y| := hy'.le
    nlinarith
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end
end _Consolidated_020

-- Source: TbeOp0917/Geometry.lean
section _Consolidated_021

/-!
# Intersections of subcontinua in the scheduled tree of pseudo-arcs

An active coordinate determines every earlier coordinate. A subcontinuum
crossing from that active set to its complement must therefore contain
the base point of the corresponding copy of the pseudo-arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- The copy at the given node in the scheduled tree. -/
abbrev sheet := stagePiece parent_lt base attachment

/-- The points whose branch uses a given coordinate. -/
def active (j : ℕ) := {x : Space | x.val j ≠ base}

theorem isOpen_active (j : ℕ) : IsOpen (active j) :=
  isOpen_ne_fun ((continuous_apply j).comp continuous_subtypeVal) continuous_const

variable {x y z p : Space} {i j : ℕ}

/-- An active coordinate determines the preceding prefix. -/
theorem active_trunc (hx : x.val j ≠ base) : trunc parent_lt j x = sheet j base := by
  rw [← trunc_trunc parent_lt (Nat.le_succ j) x,
    eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (j + 1) x) (by simpa [trunc] using hx),
    trunc_stagePiece]

theorem active_eq (hx : x.val j ≠ base) (hy : y.val j ≠ base) (hij : i < j) :
    x.val i = y.val i := by
  have he := (active_trunc hx).trans (active_trunc hy).symm
  simpa [trunc, hij] using congrArg (fun z : Space ↦ z.val i) he

/-- The active set has at most one boundary point. -/
theorem active_boundary (hx : x ∈ closure (active j)) (hn : x ∉ active j) :
    x = sheet j base := by
  have he : trunc parent_lt j x = sheet j base := by
    exact closure_minimal (t := {z : Space | trunc parent_lt j z = sheet j base})
      (fun _ h ↦ active_trunc h) (isClosed_eq (continuous_trunc parent_lt j) continuous_const) hx
  refine (trunc_eq_self parent_lt ?_).symm.trans he
  intro m hm
  by_contra hm'
  rcases hm.eq_or_lt with h | h
  · subst m
    exact hn hm'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (isOpen_active m) hm'
  exact hn (fun hb ↦ hz' ((active_eq hz hm' h).trans hb))

variable {K L : Set Space}

/-- A connected set crossing the boundary contains the point of attachment. -/
theorem crossing (hK : IsPreconnected K) (hx : x ∈ K) (hy : y ∈ K)
    (hxj : x ∈ active j) (hyj : y ∉ active j) : sheet j base ∈ K := by
  by_contra hn
  apply hyj
  apply hK.subset_left_of_subset_union (isOpen_active j) isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) _ ⟨x, hx, hxj⟩ hy
  intro z hz
  by_cases h : z ∈ active j
  · exact Or.inl h
  · exact Or.inr fun hc ↦ hn ((active_boundary hc h) ▸ hz)

/-- The projection of the tree to one pseudo-arc. -/
abbrev coord (i : ℕ) (x : Space) := x.val i

theorem continuous_coord (i : ℕ) : Continuous (coord i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A set varies at a coordinate if its corresponding projection is nondegenerate. -/
def Varies (K : Set Space) (i : ℕ) := (coord i '' K).Nontrivial

theorem Varies.of_ne (hx : x ∈ K) (hy : y ∈ K) (hne : x.val i ≠ y.val i) :
    Varies K i := ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hne⟩

/-- When a subcontinuum varies at a coordinate it contains the copy of every
nonbase value of its projection on that sheet. -/
theorem sheet_mem (hK : IsPreconnected K) (hi : Varies K i)
    {t} (ht : t ∈ coord i '' K) (hne : t ≠ base) : sheet i t ∈ K := by
  classical
  obtain ⟨x, hx, rfl⟩ := ht
  have he : trunc parent_lt (i + 1) x = sheet i (coord i x) := by
    rw [eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (i + 1) x) (by simpa [trunc, coord] using hne)]
    simp [trunc, sheet, coord]
  rw [← he]
  by_cases h : ∃ j, i < j ∧ x.val j ≠ base
  · let j := Nat.find h
    obtain ⟨hij, hxj⟩ := Nat.find_spec h
    have heq : trunc parent_lt (i + 1) x = trunc parent_lt j x := by
      apply Subtype.ext
      funext n
      by_cases hl : n < i + 1
      · simp [trunc, Nat.lt_succ_iff.mp hl, show n < j from hl.trans_le hij]
      by_cases hr : n < j
      · have hn : x.val n = base := by
          by_contra hne'
          exact Nat.find_min h hr ⟨by omega, hne'⟩
        simp [trunc, Nat.lt_succ_iff.not.mp hl, hr, hn]
      · simp [trunc, Nat.lt_succ_iff.not.mp hl, hr]
    rw [heq, active_trunc hxj]
    obtain ⟨u, ⟨a, ha, rfl⟩, v, ⟨b, hb, rfl⟩, huv⟩ := hi
    by_cases hax : a.val j ≠ base
    · exact crossing hK hx hb hxj fun hbx ↦ huv (active_eq hax hbx hij)
    · exact crossing hK hx ha hxj hax
  · have hs : x ∈ finiteStage (i + 1) := by
      intro n hn
      by_contra hn'
      exact h ⟨n, hn, hn'⟩
    rwa [trunc_eq_self parent_lt hs]

private theorem third_point {A : Set PseudoArcConstruction.Space}
    (ha : IsPreconnected A) (hnt : A.Nontrivial) (a : PseudoArcConstruction.Space) :
    ∃ t ∈ A, t ≠ a ∧ t ≠ base := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  have hx' : (A ∩ {x}ᶜ).Nonempty := ⟨y, hy, hxy.symm⟩
  have hy' : (A ∩ {y}ᶜ).Nonempty := ⟨x, hx, hxy⟩
  obtain ⟨z, hz, hzx, hzy⟩ := ha _ _ isClosed_singleton.isOpen_compl
    isClosed_singleton.isOpen_compl (by
      intro z _
      by_cases h : z = x
      · exact Or.inr (show z ≠ y by rwa [h])
      · exact Or.inl h) hx' hy'
  change z ≠ x at hzx
  change z ≠ y at hzy
  by_contra! h
  have aux (u) (hu : u ∈ A) : u = a ∨ u = base := or_iff_not_imp_left.mpr (h u hu)
  rcases aux x hx with hc | hc <;> rcases aux y hy with h | h <;>
    rcases aux z hz with h' | h' <;> grind

/-- Two subcontinua meeting only at a point cannot both vary at one
coordinate. Their projections would be nested and lift to a second point. -/
theorem separate_variation (hc : IsCompact K) (hK : IsPreconnected K)
    (hd : IsCompact L) (hL : IsPreconnected L) (hp : p ∈ K) (hp' : p ∈ L)
    (h : ∀ x ∈ K, x ∈ L → x = p) (hk : Varies K i) (hl : Varies L i) : False := by
  have hf := continuous_coord i
  have ha := hK.image _ hf.continuousOn
  have hb := hL.image _ hf.continuousOn
  have hor := PseudoArcConstruction.hasNestedSubcontinua _ _ (hc.image hf) ha (hd.image hf) hb
    ⟨coord i p, mem_image_of_mem _ hp, mem_image_of_mem _ hp'⟩
  have hex : ∃ t ∈ coord i '' K ∩ coord i '' L, t ≠ coord i p ∧ t ≠ base := by
    rcases hor with he | he
    · rw [inter_eq_self_of_subset_left he]
      exact third_point ha hk _
    · rw [inter_eq_self_of_subset_right he]
      exact third_point hb hl _
  obtain ⟨t, ⟨ht, ht'⟩, hne, hb'⟩ := hex
  have he := h _ (sheet_mem hK hk ht hb') (sheet_mem hL hl ht' hb')
  exact hne (by rw [← he]; exact (stagePiece_self parent_lt i t).symm)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_021

-- Source: TbeOp0328/Topology.lean
section _Consolidated_022

/-!
# The topology of the field `K`

`K` carries the topology induced by the ring embedding `e : K → ℝ × ℂ` of
`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction`. This file proves that `K` is
a Hausdorff field with continuous addition, negation and multiplication and with inversion
continuous away from `0`; that it is totally disconnected (the real coordinate is injective and
its image misses the dense set `c₀ + ℚ`); and that it is not zero-dimensional (no clopen
neighbourhood of `0` lies inside the preimage of the unit ball, because `e (K)` meets the boundary
of every open `V ∋ 0` inside the unit ball and `ℝ × ℂ` is completely normal).

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the separation step via complete normality of
`ℝ × ℂ` (instead of explicit distance functions) is the agents' simplification. Not claimed as new;
not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- The topology on `K` induced by `e`. -/
noncomputable instance : TopologicalSpace K := TopologicalSpace.induced e inferInstance

/-- The topology of `K` is induced by `e`. -/
theorem isInducing_e : IsInducing e := ⟨rfl⟩

/-- The embedding `e` is continuous. -/
theorem continuous_e : Continuous e := isInducing_e.continuous

/-- The real embedding `σ` is continuous. -/
theorem continuous_σ : Continuous σ := continuous_fst.comp continuous_e

/-- The complex embedding `τ` is continuous. -/
theorem continuous_τ : Continuous τ := continuous_snd.comp continuous_e

/-- The embedding `e` is injective. -/
theorem e_injective : Function.Injective e := fun _ _ h => σ.injective (congrArg Prod.fst h)

instance : T2Space K := (IsEmbedding.mk isInducing_e e_injective).t2Space

/-- Addition on `K` is continuous. -/
theorem continuous_add_K : Continuous (fun p : K × K => p.1 + p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 + p.2) = fun p => e p.1 + e p.2 := by
    funext p; simp
  rw [this]
  exact (continuous_e.comp continuous_fst).add (continuous_e.comp continuous_snd)

/-- Negation on `K` is continuous. -/
theorem continuous_neg_K : Continuous (fun x : K => -x) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun x : K => -x) = fun x => -e x := by
    funext x; simp
  rw [this]
  exact continuous_e.neg

/-- Multiplication on `K` is continuous. -/
theorem continuous_mul_K : Continuous (fun p : K × K => p.1 * p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 * p.2) = fun p => e p.1 * e p.2 := by
    funext p; simp
  rw [this]
  exact (continuous_e.comp continuous_fst).mul (continuous_e.comp continuous_snd)

/-- Inversion on `K` is continuous on the nonzero elements. -/
theorem continuousOn_inv_K : ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0} := by
  rw [isInducing_e.continuousOn_iff]
  have : (e ∘ fun x : K => x⁻¹) = fun x => ((σ x)⁻¹, (τ x)⁻¹) := by
    funext x; simp [e]
  rw [this]
  refine ContinuousOn.prodMk ?_ ?_
  · exact continuous_σ.continuousOn.inv₀ fun x hx => (map_ne_zero σ).mpr hx
  · exact continuous_τ.continuousOn.inv₀ fun x hx => (map_ne_zero τ).mpr hx

/-- No value of `σ` lies in `c₀ + ℚ`. -/
theorem σ_ne_c_add (k : K) (r : ℚ) : σ k ≠ c₀ + r := by
  intro h
  apply σ_ne_c (k - r)
  rw [map_sub, h, map_ratCast]
  ring

/-- `K` is totally disconnected. -/
theorem totallyDisconnected_K : TotallyDisconnectedSpace K := by
  refine ⟨fun t _ ht x hx y hy => ?_⟩
  by_contra hxy
  have hpre := ht.image σ continuous_σ.continuousOn
  have key : ∀ u ∈ t, ∀ v ∈ t, σ u < σ v → False := by
    intro u hu v hv huv
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_sub_right huv c₀)
    have hmem : c₀ + r ∈ σ '' t :=
      hpre.Icc_subset (mem_image_of_mem σ hu) (mem_image_of_mem σ hv)
        ⟨by linarith, by linarith⟩
    obtain ⟨k, -, hk⟩ := hmem
    exact σ_ne_c_add k r hk
  rcases lt_or_gt_of_ne (fun h => hxy (σ.injective h)) with h | h
  · exact key x hx y hy h
  · exact key y hy x hx h

/-- The image under `e` of a closed set of `K` has closure disjoint from the image of its
complement. -/
theorem disjoint_closure_image {B : Set K} (hB : IsClosed B) :
    Disjoint (closure (e '' B)) (e '' Bᶜ) := by
  obtain ⟨F, hF, rfl⟩ := isInducing_e.isClosed_iff.mp hB
  have hsub : closure (e '' (e ⁻¹' F)) ⊆ F :=
    closure_minimal (image_preimage_subset e F) hF
  refine Set.disjoint_left.mpr fun p hp hq => ?_
  obtain ⟨y, hy, rfl⟩ := hq
  exact hy (hsub hp)

/-- `K` is not zero-dimensional: no clopen neighbourhood of `0` lies inside the preimage
of the unit ball of `ℝ × ℂ`. -/
theorem not_zeroDimensional_K : ¬ ZeroDimensionalSpace K := by
  intro hZ
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen] at hZ
  have hN : e ⁻¹' Metric.ball 0 1 ∈ 𝓝 (0 : K) :=
    continuous_e.continuousAt.preimage_mem_nhds (by
      rw [map_zero]; exact Metric.ball_mem_nhds 0 one_pos)
  obtain ⟨A, hA, h0A, hAN⟩ := hZ.mem_nhds_iff.mp hN
  have h1 : Disjoint (closure (e '' A)) (e '' Aᶜ) := disjoint_closure_image hA.isClosed
  have h2 : Disjoint (e '' A) (closure (e '' Aᶜ)) := by
    have := disjoint_closure_image hA.isOpen.isClosed_compl
    rw [compl_compl] at this
    exact this.symm
  obtain ⟨O, W, hO, hW, hAO, hAW, hOW⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  have hV : IsOpen (O ∩ Metric.ball 0 1) := hO.inter Metric.isOpen_ball
  have h0 : (0 : ℝ × ℂ) ∈ O ∩ Metric.ball 0 1 :=
    ⟨hAO ⟨0, h0A, map_zero e⟩, Metric.mem_ball_self one_pos⟩
  obtain ⟨α, hα⟩ := U_surjective ⟨O ∩ Metric.ball 0 1, hV, h0, inter_subset_right⟩
  have hfr := (pt_spec α).1
  rw [hα] at hfr
  set k := algebraMap (MvPolynomial Idx ℚ) K (MvPolynomial.X α)
  rw [← e_X α] at hfr
  change e k ∈ frontier (O ∩ Metric.ball 0 1) at hfr
  rw [hV.frontier_eq] at hfr
  by_cases hk : k ∈ A
  · exact hfr.2 ⟨hAO ⟨k, hk, rfl⟩, hAN hk⟩
  · have hd : Disjoint (closure (O ∩ Metric.ball 0 1)) W :=
      (hOW.mono_left inter_subset_left).closure_left hW
    exact Set.disjoint_left.mp hd hfr.1 (hAW ⟨k, hk, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_022
