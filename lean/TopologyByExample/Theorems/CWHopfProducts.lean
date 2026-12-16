/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfChains
public import TopologyByExample.Theorems.CWHopfMorphism
public import TopologyByExample.Theorems.CWHopfTensorMap
public import TopologyByExample.Theorems.CWHopfTotal

/-!
# `TopologyByExample.Theorems.CWHopfProducts`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWHopfModels
section _Consolidated_001

/-!
# Acyclic models for natural maps on augmented chains over a field

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

universe v

/-- A functor to augmented chain complexes. -/
structure Diagram (D : Type v) [Category.{u} D] where
  /-- The assigned complex. -/
  obj : D → Chains.{u}
  /-- Maps on total chains. -/
  map : ∀ {X Y : D}, (X ⟶ Y) → V (obj X).B →ₗ[𝕜] V (obj Y).B
  /-- Preservation of composition. -/
  comp : ∀ {X Y Z} (f : X ⟶ Y) (g : Y ⟶ Z) x, map (f ≫ g) x = map g (map f x)
  /-- Naturality of differential. -/
  dm : ∀ {X Y} (f : X ⟶ Y) x, (obj Y).d (map f x) = map f ((obj X).d x)
  /-- Preservation of degrees. -/
  gm : ∀ {X Y} (f : X ⟶ Y) {n x}, x ∈ G (obj X).g n → map f x ∈ G (obj Y).g n
  /-- Preservation of augmentation. -/
  am : ∀ {X Y} (f : X ⟶ Y) x, aug (obj Y).g (map f x) = aug (obj X).g x

variable {D : Type v} [Category.{u} D] {F T : Diagram D}

/-- Families of linear maps. -/
abbrev Maps (F T : Diagram D) :=
  ∀ X, V (F.obj X).B →ₗ[𝕜] V (T.obj X).B

/-- Naturality of a linear family. -/
def Natural (α : Maps F T) : Prop :=
  ∀ {X Y : D} (f : X ⟶ Y) x, α Y (F.map f x) = T.map f (α X x)

/-- A natural transformation of augmented chain complexes. -/
structure Transform (F T : Diagram D) where
  /-- Component maps. -/
  app : Maps F T
  /-- Naturality. -/
  nat : Natural (F := F) (T := T) app
  /-- Chain equation. -/
  d : ∀ X x, (T.obj X).d (app X x) = app X ((F.obj X).d x)
  /-- Preservation of degrees. -/
  g : ∀ X {n x}, x ∈ G (F.obj X).g n → app X x ∈ G (T.obj X).g n
  /-- Preservation of augmentation. -/
  a : ∀ X x, aug (T.obj X).g (app X x) = aug (F.obj X).g x

/-- Each basis vector is the image of a specified generator by a unique map. -/
structure Free (F : Diagram D) where
  /-- Index set for the models. -/
  I : Type u
  /-- Representing object for each generator. -/
  M : I → D
  /-- Distinguished basis vector on each model. -/
  gen : ∀ i, (F.obj (M i)).B
  /-- Index the basis by morphisms out of the models. -/
  idx : ∀ X, (Σ i, M i ⟶ X) ≃ (F.obj X).B
  /-- Degree of generators is preserved. -/
  deg : ∀ X i (f : M i ⟶ X), (F.obj X).g (idx X ⟨i, f⟩) = (F.obj (M i)).g (gen i)
  /-- The generator maps to the corresponding basis vector. -/
  rep : ∀ X i (f : M i ⟶ X), F.map f (e (gen i)) = e (idx X ⟨i, f⟩)

namespace Free

variable (S : Free F)

/-- Images of all model generators. -/
abbrev Values (T : Diagram D) := ∀ i, V (T.obj (S.M i)).B

/-- A choice of generator images extends canonically to a natural map. -/
def extendValues (w : S.Values T) : Maps F T :=
  fun X ↦ extend fun b ↦
    let z := (S.idx X).symm b
    T.map z.2 (w z.1)

theorem extendValues_apply (w : S.Values T) {X : D} {i : S.I} (f : S.M i ⟶ X) :
    S.extendValues (T := T) w X (e (S.idx X ⟨i, f⟩)) = T.map f (w i) := by
  rw [extendValues, extend_e]
  exact congrArg (fun z : Σ j, S.M j ⟶ X ↦ T.map z.2 (w z.1))
    ((S.idx X).symm_apply_apply ⟨i, f⟩)

theorem extendValues_natural (w : S.Values T) :
    Natural (F := F) (T := T) (S.extendValues (T := T) w) := by
  intro X Y g x
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b =>
    obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective b
    rw [S.extendValues_apply, ← S.rep, ← F.comp, S.rep, S.extendValues_apply, T.comp]

/-- A target exact on the source models, each with a chosen vertex available. -/
def Exact (T : Diagram D) : Prop := ∀ i, (T.obj (S.M i)).Acyclic ∧
    ∃ b, (T.obj (S.M i)).g b = 0

end Free

/-- Lifting problem for either a map (`k = 0`) or a homotopy (`k = 1`).
The equation is `d H = β + s • H d`. -/
structure Problem (F T : Diagram D) where
  /-- Degree shift. -/
  k : ℕ
  /-- Sign in the differential formula. -/
  s : 𝕜
  /-- Inhomogeneous term. -/
  β : Maps F T
  /-- Naturality of the term. -/
  nat : Natural (F := F) (T := T) β
  /-- Degree bound. -/
  bg : ∀ X {n x}, x ∈ G (F.obj X).g n → β X x ∈ G (T.obj X).g (n + k - 1)
  /-- Low-degree obstruction vanishes. -/
  bz : ∀ X {n x}, x ∈ G (F.obj X).g n → n + k = 0 → β X x = 0
  /-- Integrability condition. -/
  bd : ∀ X x, (T.obj X).d (β X x) = -(s • β X ((F.obj X).d x))
  /-- Zero augmentation. -/
  ba : ∀ X x, aug (T.obj X).g (β X x) = 0

namespace Problem

variable (P : Problem F T) (S : Free F)

/-- Choose a prescribed filling, falling back to zero outside the admissible inputs. -/
def pick (C : Chains.{u}) (j : ℕ) (x : V C.B) : V C.B := by
  classical
  exact if h : ∃ y ∈ G C.g j, C.d y = x ∧ aug C.g y = if j = 0 then 1 else 0
    then h.choose else 0

private theorem pick_spec (C : Chains.{u}) (h : C.Acyclic ∧ ∃ b, C.g b = 0) {j : ℕ}
    {x : V C.B} (hx : x ∈ G C.g (j - 1)) (hc : C.Cycle x) (hz : j = 0 → x = 0) :
    pick C j x ∈ G C.g j ∧ C.d (pick C j x) = x ∧
      aug C.g (pick C j x) = if j = 0 then 1 else 0 := by
  suffices he : ∃ y ∈ G C.g j, C.d y = x ∧ aug C.g y = if j = 0 then 1 else 0 by
    rw [pick, dite_eq_left he]
    exact he.choose_spec
  cases j with
  | zero =>
    obtain ⟨b, hb⟩ := h.2
    exact ⟨e b, hb ▸ e_mem C.g b, by rw [C.dz b hb, hz rfl], by simp [hb]⟩
  | succ n =>
    obtain ⟨y, hy, he⟩ := h.1 n x hx hc
    exact ⟨y, hy, he, by simpa using C.aug_zero hy (Nat.succ_ne_zero n)⟩

/-- Recursive choices of generator images for a natural lift. -/
def build : ℕ → S.Values T
  | 0 => 0
  | n + 1 => fun i ↦
    let X := S.M i
    let v := e (S.gen i)
    pick (T.obj X) (n + P.k) (P.β X v + P.s •
      S.extendValues (T := T) (build n) X ((F.obj X).d v))

private def stage (n : ℕ) : Maps F T := S.extendValues (T := T) (P.build S n)

private theorem stage_spec (h : S.Exact T) (n : ℕ) (X : D) {x : V (F.obj X).B}
    (hx : x ∈ G (F.obj X).g n) :
    P.stage S (n + 1) X x ∈ G (T.obj X).g (n + P.k) ∧
    (T.obj X).d (P.stage S (n + 1) X x) =
      P.β X x + P.s • P.stage S n X ((F.obj X).d x) ∧
    aug (T.obj X).g (P.stage S (n + 1) X x) =
      (if P.k = 0 then aug (F.obj X).g x else 0) := by
  induction n using Nat.strong_induction_on generalizing X with
  | ind n ih =>
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun j hj ↦ ?_)
  · refine ⟨by rw [map_add]; exact Submodule.add_mem _ ha.1 hb.1, ?_, ?_⟩
    · simp only [map_add, ha.2.1, hb.2.1, smul_add]
      abel
    · simp only [map_add, ha.2.2, hb.2.2]
      split <;> simp
  · refine ⟨by rw [map_smul]; exact Submodule.smul_mem _ r ha.1, ?_, ?_⟩
    · simp only [map_smul, ha.2.1, smul_add]
      rw [smul_comm r P.s]
    · simp only [map_smul, ha.2.2]
      split <;> simp
  obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective j
  rw [S.deg] at hj
  let Y := S.M i
  let v := e (S.gen i)
  have hv : v ∈ G (F.obj Y).g n := hj ▸ e_mem _ _
  let a := (F.obj Y).d v
  let z := P.β Y v + P.s • P.stage S n Y a
  have ha : a ∈ G (F.obj Y).g (n - 1) := (F.obj Y).d_mem hv
  have hz : z ∈ G (T.obj Y).g (n + P.k - 1) ∧ (T.obj Y).Cycle z ∧
      (n + P.k = 0 → z = 0) := by
    cases n with
    | zero =>
      have az : a = 0 := (F.obj Y).d_zero hv
      have he : z = P.β Y v := by simp [z, az]
      rw [he]
      refine ⟨P.bg Y hv, ⟨?_, P.ba Y v⟩, P.bz Y hv⟩
      rw [P.bd, (F.obj Y).d_zero hv]
      simp
    | succ m =>
      obtain ⟨hg, hd, hu⟩ := ih m (by omega) Y ha
      refine ⟨Submodule.add_mem _ (P.bg Y hv) (Submodule.smul_mem _ _ ?_), ⟨?_, ?_⟩,
        fun he ↦ by omega⟩
      · rwa [show m + 1 + P.k - 1 = m + P.k by omega]
      · dsimp only [z]
        rw [map_add, map_smul, P.bd, hd]
        simp [a, (F.obj Y).dd]
      · dsimp only [z]
        rw [map_add, map_smul, P.ba, hu]
        simp [a, (F.obj Y).ad]
  have hp := pick_spec (T.obj Y) (h i) hz.1 hz.2.1 hz.2.2
  have he : P.stage S (n + 1) X (e (S.idx X ⟨i, f⟩)) = T.map f (pick (T.obj Y) (n + P.k) z) := by
    rw [stage, S.extendValues_apply]
    rfl
  rw [he]
  refine ⟨T.gm f hp.1, ?_, ?_⟩
  · rw [T.dm, hp.2.1, ← S.rep, P.nat, F.dm]
    have hn : Natural (F := F) (T := T) (P.stage S n) :=
      S.extendValues_natural (T := T) _
    rw [hn f]
    simp only [z, a, v, Y, map_add, map_smul]
  · rw [T.am, hp.2.2, aug_e, S.deg, hj]
    split_ifs <;> first | rfl | omega

/-- The linear natural solution, assembled degree by degree. -/
def solve : Maps F T := S.extendValues (T := T)
  (fun i ↦ P.build S ((F.obj (S.M i)).g (S.gen i) + 1) i)

theorem solve_nat : Natural (F := F) (T := T) (P.solve S) :=
  S.extendValues_natural (T := T) _

private theorem solve_stage {X : D} {n : ℕ} {x : V (F.obj X).B} (hx : x ∈ G (F.obj X).g n) :
    P.solve S X x = P.stage S (n + 1) X x := by
  refine glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun _ _ ha ↦ by simp [ha]) (fun b hb ↦ ?_)
  obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective b
  rw [S.deg] at hb
  rw [solve, stage, S.extendValues_apply, S.extendValues_apply, hb]

theorem solve_d (h : S.Exact T) (X : D) (x : V (F.obj X).B) :
    (T.obj X).d (P.solve S X x) =
      P.β X x + P.s • P.solve S X ((F.obj X).d x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb, smul_add]; abel
  | smul r _ ha => simp only [map_smul, ha, smul_add]; rw [smul_comm r P.s]
  | basis b =>
    have hb := e_mem (F.obj X).g b
    rw [P.solve_stage S hb, (P.stage_spec S h _ _ hb).2.1]
    by_cases hz : (F.obj X).g b = 0
    · simp [(F.obj X).dz b hz]
    rw [P.solve_stage S ((F.obj X).dg b), Nat.sub_add_cancel (by omega)]

end Problem

namespace Free

variable (S : Free F)

/-- Constructing an augmented chain map as a lifting problem. -/
def mapProblem (F T : Diagram D) : Problem F T where
  k := 0
  s := 1
  β := 0
  nat := by intro X Y f x; simp
  bg := by intros; simp
  bz := by intros; simp
  bd := by intros; simp
  ba := by intros; simp

/-- Existence in the acyclic models theorem. -/
def transform (h : S.Exact T) : Transform F T where
  app := (mapProblem F T).solve S
  nat := (mapProblem F T).solve_nat S
  d X x := by
    rw [(mapProblem F T).solve_d S h]
    simp [mapProblem]
  g X n x hx := by
    rw [(mapProblem F T).solve_stage S hx]
    exact ((mapProblem F T).stage_spec S h _ _ hx).1
  a X x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b =>
      have hb := e_mem (F.obj X).g b
      rw [(mapProblem F T).solve_stage S hb, ((mapProblem F T).stage_spec S h _ _ hb).2.2]
      exact ite_eq_left rfl

private def homotopyProblem (f g : Transform F T) : Problem F T where
  k := 1
  s := -1
  β := f.app - g.app
  nat := by intro X Y a x; simp [f.nat a, g.nat a]
  bg := by
    intro X n x hx
    exact Submodule.sub_mem _ (f.g X hx) (g.g X hx)
  bz := by intro X n x hx hn; omega
  bd := by intro X x; simp [f.d, g.d]
  ba := by intro X x; simp [f.a, g.a]

/-- Uniqueness up to chain homotopy, evaluated on cycles. -/
theorem homologous (h : S.Exact T) (f g : Transform F T) (X : D) {x : V (F.obj X).B}
    (hx : (F.obj X).d x = 0) : ∃ y, (T.obj X).d y = f.app X x - g.app X x := by
  refine ⟨(homotopyProblem f g).solve S X x, ?_⟩
  rw [(homotopyProblem f g).solve_d S h, hx, map_zero, smul_zero, add_zero]
  rfl

end Free

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWHopfMap
section _Consolidated_002

/-!
# Continuous maps on total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Lefschetz (Simplex)

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Postcomposition on all singular simplices. -/
def post (f : C(X, Y)) : V (SX X) →ₗ[𝕜] V (SX Y) :=
  extend fun s ↦ e ⟨s.1, f.comp s.2⟩

private theorem post_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    post f (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    rw [incl_e, post, extend_e]
    change _ = incl Y n (concreteMapChain 𝕜 f n (Finsupp.single i 1))
    rw [concreteMapChain_single]
    exact (incl_e Y n _).symm

/-- Induced map on total chains. -/
def singMap (f : C(X, Y)) : Morphism (sing X) (sing Y) where
  app := post f
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b =>
      obtain ⟨_ | n, s⟩ := b
      · rw [post, extend_e, (sing X).dz _ rfl, (sing Y).dz _ rfl, map_zero]
      · rw [← incl_e, post_incl, d_incl, d_incl, post_incl,
          ← LinearMap.comp_apply (concreteBoundary 𝕜 Y n), concreteBoundary_comp_mapChain]
        rfl
  g := by
    intro n x hx
    rw [← incl_proj X n hx, post_incl]
    exact incl_mem _ _ _
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b => rw [post, extend_e, aug_e, aug_e]

@[simp]
theorem singMap_e (f : C(X, Y)) (n : ℕ) (s : Simplex X n) :
    (singMap f).app (e ⟨n, s⟩) = e ⟨n, f.comp s⟩ := by
  exact extend_e _ _

theorem singMap_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    (singMap f).app (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) :=
  post_incl _ _ _

theorem singMap_comp (g : C(Y, Z)) (f : C(X, Y)) (x : V (SX X)) :
    (singMap (g.comp f)).app x = (singMap g).app ((singMap f).app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e, singMap_e, singMap_e]; rfl

@[simp]
theorem singMap_id (x : V (SX X)) : (singMap (ContinuousMap.id X)).app x = x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e]; rfl

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWHopfSpaces
section _Consolidated_003

/-!
# Simplex models for the total singular chain functor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory Convexity

universe v
variable {D : Type v} [Category.{u} D] {F T U : Diagram D}

/-- Package a diagram map as a chain map. -/
def Diagram.act (F : Diagram D) {X Y : D} (f : X ⟶ Y) : Morphism (F.obj X) (F.obj Y) where
  app := F.map f
  d := F.dm f
  g := F.gm f
  a := F.am f

/-- Component of a natural transformation as a chain map. -/
def Transform.atObj (f : Transform F T) (X : D) : Morphism (F.obj X) (T.obj X) where
  app := f.app X
  d := f.d X
  g := f.g X
  a := f.a X

/-- A family of chain maps forms a natural transformation if it commutes with maps. -/
def mkTransform (f : ∀ X, Morphism (F.obj X) (T.obj X))
    (h : ∀ {X Y} (g : X ⟶ Y) x, (f Y).app (F.map g x) = T.map g ((f X).app x)) :
    Transform F T where
  app X := (f X).app
  nat := h
  g X := (f X).g
  d X := (f X).d
  a X := (f X).a

/-- Composition of natural transformations. -/
def Transform.comp (g : Transform T U) (f : Transform F T) : Transform F U :=
  mkTransform (fun X ↦ (g.atObj X).comp (f.atObj X)) (by
    intro X Y a x
    exact (congrArg (g.app Y) (f.nat a x)).trans (g.nat a _))

/-- The identity natural transformation. -/
def Transform.id (F : Diagram D) : Transform F F :=
  mkTransform (fun X ↦ Morphism.id (F.obj X)) (by intros; rfl)

/-- The total singular chain functor. -/
abbrev singular : Diagram TopCat.{u} where
  obj X := sing X
  map f := (singMap f.hom).app
  comp f g := singMap_comp g.hom f.hom
  dm f := (singMap f.hom).d
  gm f := (singMap f.hom).g
  am f := (singMap f.hom).a

/-- The universal simplex in the ambient universe of spaces. -/
abbrev Δ (n : ℕ) := ULift.{u} (StdSimplex ℝ (Fin (n + 1)))

/-- The identity simplex of the model. -/
def η (n : ℕ) : Lefschetz.Simplex (Δ.{u} n) n := Homeomorph.ulift.symm.toContinuousMap

/-- Represent a singular simplex by a continuous map from a model. -/
def represent (X : TopCat.{u}) (n : ℕ) (s : Lefschetz.Simplex X n) :
    TopCat.of (Δ.{u} n) ⟶ X :=
  TopCat.ofHom (s.comp Homeomorph.ulift.toContinuousMap)

/-- Representability of each degree of the singular chain functor. -/
def freeSing : Free singular.{u} where
  I := ULift.{u} ℕ
  M i := TopCat.of (Δ i.down)
  gen i := ⟨i.down, η i.down⟩
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ ⟨i.down, f.hom.comp (η _)⟩
      invFun := fun ⟨n, s⟩ ↦ ⟨⟨n⟩, represent X n s⟩
      left_inv := by rintro ⟨⟨n⟩, f⟩; rfl
      right_inv := by rintro ⟨n, s⟩; rfl }
  deg _ _ _ := rfl
  rep _ i f := singMap_e f.hom i.down _

omit [Coefficients] in
/-- A universal simplex is contractible. -/
theorem model_contractible (n : ℕ) : ContractibleSpace (Δ.{u} n) :=
  Homeomorph.ulift.contractibleSpace_iff.mpr inferInstance

/-- Nonempty spaces have a basis element of degree zero. -/
theorem sing_vertex (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ∃ b, (sing X).g b = 0 :=
  ⟨⟨0, ContinuousMap.const _ (Classical.arbitrary X)⟩, rfl⟩

theorem sing_exact : freeSing.{u}.Exact singular := by
  intro i
  have := model_contractible.{u} i.down
  exact ⟨sing_acyclic (Δ i.down), sing_vertex (Δ i.down)⟩

/-- Pairs of spaces. -/
abbrev Pairs := TopCat.{u} × TopCat.{u}

/-- The singular chain functor on products. -/
abbrev prodSing : Diagram Pairs.{u} where
  obj X := sing (X.1 × X.2)
  map f := (singMap (f.1.hom.prodMap f.2.hom)).app
  comp f g := singMap_comp (g.1.hom.prodMap g.2.hom) (f.1.hom.prodMap f.2.hom)
  dm f := (singMap (f.1.hom.prodMap f.2.hom)).d
  gm f := (singMap (f.1.hom.prodMap f.2.hom)).g
  am f := (singMap (f.1.hom.prodMap f.2.hom)).a

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWHopfProducts
section _Consolidated_004

/-!
# Natural products and the universal cross product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

universe v
variable {D : Type v} [Category.{u} D] {F T U W : Diagram D}

/-- Pointwise tensor product. -/
abbrev pair (F T : Diagram D) : Diagram D where
  obj X := tensor (F.obj X) (T.obj X)
  map f := (tmap (F.act f) (T.act f)).app
  dm f := (tmap (F.act f) (T.act f)).d
  gm f := (tmap (F.act f) (T.act f)).g
  am f := (tmap (F.act f) (T.act f)).a
  comp := by
    intro X Y Z f g x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
      exact congrArg₂ (fun a b ↦ tens a b) (F.comp f g _) (T.comp f g _)

theorem pair_map (F T : Diagram D) {X Y : D} (f : X ⟶ Y) (x y) :
    (pair F T).map f (tens x y) = tens (F.map f x) (T.map f y) :=
  tmap_tens (F.act f) (T.act f) x y

/-- Tensor two natural transformations. -/
def Transform.prod (f : Transform F T) (g : Transform U W) :
    Transform (pair F U) (pair T W) :=
  mkTransform (fun X ↦ tmap (f.atObj X) (g.atObj X)) (by
    intro X Y a x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, pair_map, tmap_tens, tmap_tens, pair_map]
      exact congrArg₂ (fun a b ↦ tens a b) (f.nat a _) (g.nat a _))

/-- Singular chains on the first space of a pair. -/
abbrev first : Diagram Pairs.{u} where
  obj X := sing X.1
  map f := singular.map f.1
  comp f g := singular.comp f.1 g.1
  dm f := singular.dm f.1
  gm f := singular.gm f.1
  am f := singular.am f.1

/-- Singular chains on the second space of a pair. -/
abbrev second : Diagram Pairs.{u} where
  obj X := sing X.2
  map f := singular.map f.2
  comp f g := singular.comp f.2 g.2
  dm f := singular.dm f.2
  gm f := singular.gm f.2
  am f := singular.am f.2

/-- The tensor product of singular chains is free on pairs of simplices. -/
def freePair : Free (pair first.{u} second) where
  I := freeSing.I × freeSing.I
  M i := (freeSing.M i.1, freeSing.M i.2)
  gen i := (freeSing.gen i.1, freeSing.gen i.2)
  idx X :=
    { toFun := fun ⟨i, f⟩ ↦ (freeSing.idx X.1 ⟨i.1, f.1⟩, freeSing.idx X.2 ⟨i.2, f.2⟩)
      invFun := fun ⟨⟨m, s⟩, ⟨n, t⟩⟩ ↦
        ⟨(⟨m⟩, ⟨n⟩), represent X.1 m s, represent X.2 n t⟩
      left_inv := by rintro ⟨⟨⟨m⟩, ⟨n⟩⟩, ⟨f, g⟩⟩; rfl
      right_inv := by rintro ⟨⟨m, s⟩, ⟨n, t⟩⟩; rfl }
  deg _ _ _ := rfl
  rep := by
    intro X i f
    rw [← tens_e, pair_map]
    exact (congrArg₂ (fun a b ↦ tens a b) (freeSing.rep X.1 i.1 f.1)
      (freeSing.rep X.2 i.2 f.2)).trans (tens_e _ _)

theorem prod_exact : freePair.{u}.Exact prodSing := by
  intro i
  let X := Δ.{u} i.1.down
  let Y := Δ.{u} i.2.down
  have hx : ContractibleSpace X := model_contractible _
  have hy : ContractibleSpace Y := model_contractible _
  exact ⟨sing_acyclic (X × Y), sing_vertex (X × Y)⟩

/-- The natural cross-product map obtained from acyclic models. -/
def cross : Transform (pair first.{u} second) prodSing :=
  freePair.transform prod_exact

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_004
