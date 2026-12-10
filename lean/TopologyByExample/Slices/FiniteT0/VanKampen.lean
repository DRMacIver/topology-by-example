/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic
public import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
public import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Free groupoid and path subdivision lemmas for van Kampen

This file connects the two definitions of free groupoids used in Mathlib and subdivides
paths into pieces subordinate to open covers of their ambient spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Filter Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v

/-- The free groupoid on a quiver has the universal property for maps to single-object
groupoids used by the Nielsen–Schreier theorem. -/
@[instance_reducible]
def freeGroupoidIsFree (V : Type u) [q : Quiver.{u} V] :
    IsFreeGroupoid (Quiver.FreeGroupoid V) where
  quiverGenerators := ⟨fun a b ↦ @Quiver.Hom V q a.as b.as⟩
  of := fun g ↦ (Quiver.FreeGroupoid.of V).map g
  unique_lift := by
    intro G _ f
    let φ : V ⥤q SingleObj G :=
      ⟨fun _ ↦ SingleObj.star G, fun {x y} g ↦ @f ⟨x⟩ ⟨y⟩ g⟩
    refine ⟨Quiver.FreeGroupoid.lift φ, ?_, ?_⟩
    · rintro ⟨x⟩ ⟨y⟩ g
      have h := Quiver.FreeGroupoid.lift_spec φ
      exact congrArg (fun F : V ⥤q SingleObj G ↦ (F.map g : G)) h
    · intro F hF
      apply Quiver.FreeGroupoid.lift_unique
      apply Prefunctor.ext (fun _ ↦ Subsingleton.elim _ _)
      intro x y g
      exact hF ⟨x⟩ ⟨y⟩ g

/-- The vertex groups in the free groupoid on a connected quiver are free. -/
theorem isFreeGroup_end_freeGroupoid {V : Type u} [Quiver.{u} V]
    [IsConnected (Quiver.FreeGroupoid V)] (x : Quiver.FreeGroupoid V) :
    IsFreeGroup (End x) := by
  let _ := freeGroupoidIsFree V
  infer_instance

/-- A path admits a subdivision whose segments are contained in members of an open cover. -/
theorem exists_subdivision_subordinate {X : Type u} [TopologicalSpace X] {a b : X}
    (γ : Path a b) {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hU : (⋃ i, U i) = univ) :
    ∃ (n : ℕ) (t : Fin (n + 1) → I), Monotone t ∧ t 0 = 0 ∧ t (Fin.last n) = 1 ∧
      ∀ k : Fin n, ∃ i, range (γ.subpath (t k.castSucc) (t k.succ)) ⊆ U i := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric
    (s := (univ : Set I)) (c := fun i ↦ γ ⁻¹' U i) isCompact_univ
    (fun i ↦ (ho i).preimage γ.continuous) (by rw [← preimage_iUnion, hU, preimage_univ])
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  let n : ℕ := m + 1
  have hn : (0 : ℝ) < (n : ℝ) := by positivity
  let t (i : Fin (n + 1)) : I :=
    ⟨(i.val : ℝ) / n, div_nonneg (Nat.cast_nonneg _) hn.le,
      (div_le_one hn).2 (Nat.cast_le.mpr (Nat.le_of_lt_succ i.isLt))⟩
  have ht : Monotone t := fun _ _ hij ↦
    div_le_div_of_nonneg_right (Nat.cast_le.mpr hij) hn.le
  refine ⟨n, t, ht, ?_, ?_, fun k ↦ ?_⟩
  · apply Subtype.ext
    change ((0 : ℕ) : ℝ) / n = 0
    simp
  · apply Subtype.ext
    exact div_self hn.ne'
  obtain ⟨i, hi⟩ := hball (t k.castSucc) (mem_univ _)
  refine ⟨i, ?_⟩
  have htk : t k.castSucc ≤ t k.succ := ht (Nat.le_succ _)
  rw [Path.range_subpath_of_le _ _ _ htk]
  rintro _ ⟨s, hs, rfl⟩
  apply hi
  have hs₀ : (t k.castSucc : ℝ) ≤ (s : ℝ) := hs.1
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hs₀)]
  calc
    (s : ℝ) - (t k.castSucc : ℝ) ≤ (t k.succ : ℝ) - (t k.castSucc : ℝ) :=
      sub_le_sub_right (show (s : ℝ) ≤ (t k.succ : ℝ) from hs.2) _
    _ = 1 / (n : ℝ) := by
      change ((k.val + 1 : ℕ) : ℝ) / n - (k.val : ℝ) / n = 1 / (n : ℝ)
      rw [← sub_div, Nat.cast_add]
      simp
    _ < δ := by simpa [n] using hm

/-- Every arrow of the fundamental groupoid is a composite of arrows represented by paths
contained in members of an open cover. This formulation is the induction principle for
proving a property closed under composition on the ambient groupoid. -/
theorem fundamentalGroupoid_openCover_induction {X : Type u} [TopologicalSpace X]
    {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hU : (⋃ i, U i) = univ)
    (P : ∀ {x y : FundamentalGroupoid X}, (x ⟶ y) → Prop)
    (hId : ∀ x : FundamentalGroupoid X, P (𝟙 x))
    (hComp : ∀ {x y z : FundamentalGroupoid X} {f : x ⟶ y} {g : y ⟶ z},
      P f → P g → P (f ≫ g))
    (hLocal : ∀ (i : ι) {a b : X} (γ : Path a b), range γ ⊆ U i →
      P (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
    {x y : FundamentalGroupoid X} (f : x ⟶ y) : P f := by
  obtain ⟨a⟩ := x
  obtain ⟨b⟩ := y
  induction f using Quotient.inductionOn with
  | h γ =>
    change P (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))
    let arrow {c d : X} (p : Path c d) :=
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
    have subpaths (n : ℕ) (t : Fin (n + 1) → I)
        (ht : ∀ k : Fin n, P (arrow (γ.subpath (t k.castSucc) (t k.succ)))) :
        P (arrow (γ.subpath (t 0) (t (Fin.last n)))) := by
      induction n with
      | zero =>
        simp only [Fin.reduceLast, Path.subpath_self]
        exact hId ⟨γ (t 0)⟩
      | succ n ih =>
        have hfirst := ih (t ∘ Fin.castSucc) (fun k ↦ ht k.castSucc)
        have hlast := ht (Fin.last n)
        have h := hComp hfirst hlast
        change P (arrow (γ.subpath (t 0) (t (Fin.last n).castSucc)) ≫
          arrow (γ.subpath (t (Fin.last n).castSucc) (t (Fin.last (n + 1))))) at h
        have he : arrow (γ.subpath (t 0) (t (Fin.last n).castSucc)) ≫
            arrow (γ.subpath (t (Fin.last n).castSucc) (t (Fin.last (n + 1)))) =
            arrow (γ.subpath (t 0) (t (Fin.last (n + 1)))) :=
          Path.Homotopic.mk_subpath_trans_mk_subpath γ _ _ _
        rwa [he] at h
    obtain ⟨n, t, _, h0, h1, ht⟩ := exists_subdivision_subordinate γ U ho hU
    have h := subpaths n t (fun k ↦ by
      obtain ⟨i, hi⟩ := ht k
      exact hLocal i _ hi)
    have useSubpath {s r : I} (hs : s = 0) (hr : r = 1)
        (hp : P (arrow (γ.subpath s r))) : P (arrow (γ.subpath 0 1)) := by
      subst s
      subst r
      exact hp
    have h01 := useSubpath h0 h1 h
    have hEq {c d : X} (e : c = d) : P (eqToHom (congrArg FundamentalGroupoid.mk e)) := by
      subst d
      exact hId ⟨c⟩
    have hp := hComp (hEq γ.source.symm) (hComp h01 (hEq γ.target))
    have he : eqToHom (congrArg FundamentalGroupoid.mk γ.source.symm) ≫
        arrow (γ.subpath 0 1) ≫ eqToHom (congrArg FundamentalGroupoid.mk γ.target) =
        arrow γ := by
      rw [show eqToHom (congrArg FundamentalGroupoid.mk γ.source.symm) ≫
          arrow (γ.subpath 0 1) ≫ eqToHom (congrArg FundamentalGroupoid.mk γ.target) =
          (Path.Homotopic.Quotient.mk (γ.subpath 0 1)).cast γ.source.symm γ.target.symm from
        FundamentalGroupoid.conj_eqToHom γ.source.symm γ.target.symm]
      simp only [arrow, Path.subpath_zero_one, Path.Homotopic.Quotient.mk_cast,
        Path.Homotopic.Quotient.cast_cast, Path.Homotopic.Quotient.cast_rfl_rfl]
    rwa [he] at hp

/-- Functors to a single-object groupoid agree globally if they agree on the arrows
represented by paths in each member of an open cover. -/
theorem fundamentalGroupoid_functor_ext_of_openCover
    {X : Type u} [TopologicalSpace X] {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hU : (⋃ i, U i) = univ) {G : Type*} [Group G]
    (F₁ F₂ : FundamentalGroupoid X ⥤ SingleObj G)
    (h : ∀ (i : ι) {a b : X} (γ : Path a b), range γ ⊆ U i →
      (F₁.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
        F₂.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) :
    F₁ = F₂ := by
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b f
  apply heq_of_eq
  apply fundamentalGroupoid_openCover_induction U ho hU
    (P := fun f ↦ (F₁.map f : G) = F₂.map f) (f := f)
  · intro x
    rw [F₁.map_id, F₂.map_id]
    rfl
  · intro x y z f g hf hg
    rw [Functor.map_comp, Functor.map_comp]
    change (F₁.map g : G) * F₁.map f = (F₂.map g : G) * F₂.map f
    rw [hf, hg]
  · exact h

/-- Each segment of a subdivision that is subordinate to a chart remains subordinate
to that chart at nearby times in a homotopy. -/
theorem eventually_subdivision_subordinate_of_homotopy
    {X : Type u} [TopologicalSpace X] {a b : X} {p q : Path a b} (H : p.Homotopy q)
    (r : I) {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    {n : ℕ} (t : Fin (n + 1) → I) (ht : Monotone t) (chart : Fin n → ι)
    (hchart : ∀ k, range ((H.eval r).subpath (t k.castSucc) (t k.succ)) ⊆ U (chart k)) :
    ∀ᶠ r' in 𝓝 r, ∀ k, range ((H.eval r').subpath (t k.castSucc) (t k.succ)) ⊆ U (chart k) := by
  rw [Filter.eventually_all]
  intro k
  have hk : t k.castSucc ≤ t k.succ := ht (Nat.le_succ _)
  have hnear := (isCompact_Icc (α := I)).eventually_forall_of_forall_eventually
    (x₀ := r) (K := Icc (t k.castSucc) (t k.succ))
    (P := fun s y ↦ H (s, y) ∈ U (chart k)) (fun y hy ↦ by
      have hh := hchart k
      rw [Path.range_subpath_of_le _ _ _ hk] at hh
      exact (ho _).preimage H.continuous |>.mem_nhds (hh ⟨y, hy, rfl⟩))
  filter_upwards [hnear] with s hs
  rw [Path.range_subpath_of_le _ _ _ hk]
  rintro _ ⟨y, hy, rfl⟩
  exact hs y hy

end TopologyByExample.FinitePoset
