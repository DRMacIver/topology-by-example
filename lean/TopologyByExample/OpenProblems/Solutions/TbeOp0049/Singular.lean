/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Faces
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Tate
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Squares

/-!
# Higher diagonals and singular chains

An ordered tuple in the vertex set of a standard simplex gives an affine map into
that simplex. Evaluating the tuple operations along singular simplices gives a chain
map for the transposition differential.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {I J K X : Type} [TopologicalSpace X]

/-- Composition of pushforwards. -/
theorem push_push (g : J → K) (f : I → J) (c : Chains I) :
    push g (push f c) = push (g ∘ f) c := by
  refine chainsInduction (P := fun x ↦ push g (push f x) = push (g ∘ f) x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp)

/-- Evaluate a cochain after pushing forward the chain. -/
theorem form_push (g : J → F) (f : I → J) (c : Chains I) :
    form g (push f c) = form (g ∘ f) c := by
  refine chainsInduction (P := fun x ↦ form g (push f x) = form (g ∘ f) x) c
    (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp)

/-- The generating simplex on an ordinal. -/
def top (n : ℕ) := pack n (id : Fin (n + 1) → _)

/-- The ungraded singular basis. -/
abbrev Sx (X : Type) [TopologicalSpace X] := Σ n, Sim X n

/-- Evaluate a tuple by the affine map given by its vertices. -/
def ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) : Sx X :=
  ⟨dim s, σ.comp ⟨StdSimplex.map (unpack s), StdSimplex.continuous_map ℝ _⟩⟩

@[simp]
theorem ev_pack {n : ℕ} (σ : Sim X n) (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
    ev σ (pack m u) = ⟨m, σ.comp ⟨StdSimplex.map u, StdSimplex.continuous_map ℝ _⟩⟩ := by
  let f : (Σ k : ℕ, Fin (k + 1) → Fin (n + 1)) → Sx X :=
    fun p ↦ ⟨p.1, σ.comp ⟨StdSimplex.map p.2, StdSimplex.continuous_map ℝ _⟩⟩
  exact congrArg f (unpack_pack m u)

@[simp]
theorem ev_top {n : ℕ} (σ : Sim X n) : ev σ (top n) = ⟨n, σ⟩ := by
  rw [top, ev_pack]
  congr 1
  ext x
  simp

/-- Evaluation after a change of vertices is evaluation in the induced simplex. -/
theorem ev_change {n m : ℕ} (σ : Sim X n) (u : Fin (m + 1) → Fin (n + 1))
    (s : Face (Fin (m + 1))) :
    ev σ (changeVerts u s) =
      ev (σ.comp ⟨StdSimplex.map u, StdSimplex.continuous_map ℝ _⟩) s := by
  rw [← pack_unpack s, changeVerts_pack, ev_pack, ev_pack]
  congr 1
  ext x
  simp [StdSimplex.map_comp]

/-- Forget the degree of a homogeneous chain. -/
def embed (X : Type) [TopologicalSpace X] (n : ℕ) :=
  push (Sigma.mk (β := Sim X) n)

/-- The singular boundary, with the zero map on vertices. -/
def bd (i : Sx X) := push (ev i.2) (boundaryGen (top i.1))

/-- The ungraded singular diagonal. -/
def D (i : Sx X) := push (Prod.map (ev i.2) (ev i.2)) (diagGen (top i.1))

/-- The boundary of an evaluated tuple. -/
theorem bd_ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) :
    bd (ev σ s) = push (ev σ) (boundaryGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
      bd (ev σ (pack m u)) = push (ev σ) (boundaryGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp [top]
    rw [ev_pack]
    conv_rhs => rw [← he, ← push_boundaryGen, push_push]
    simp only [bd, Function.comp_def, ev_change]
  simpa using h (dim s) (unpack s)

/-- The diagonal of an evaluated tuple. -/
theorem D_ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) :
    D (ev σ s) = push (Prod.map (ev σ) (ev σ)) (diagGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
      D (ev σ (pack m u)) = push (Prod.map (ev σ) (ev σ)) (diagGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp [top]
    rw [ev_pack]
    conv_rhs => rw [← he, ← push_diagGen, push_push]
    simp only [D, Function.comp_def, Prod.map, ev_change]
    rfl
  simpa using h (dim s) (unpack s)

/-- Modulo two the signs of the face maps disappear. -/
theorem bd_succ {n : ℕ} (σ : Sim X (n + 1)) :
    bd ⟨n + 1, σ⟩ = embed X n (concreteBoundary F X n (gen σ)) := by
  have h : (-1 : F) = 1 := by decide
  simp only [bd, top, boundaryGen_pack, embed, gen, concreteBoundary_single, h, one_pow,
    one_smul, map_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  change push _ (gen _) = push _ (gen _)
  simp [stdFaceMap]

theorem bd_zero (σ : Sim X 0) : bd ⟨0, σ⟩ = 0 := by
  simp [bd, top, pack, boundaryGen]

/-- The singular boundary commutes with forgetting the degree. -/
theorem bd_embed {n : ℕ} (c : ConcreteChain F X (n + 1)) :
    extend bd (embed X (n + 1) c) = embed X n (concreteBoundary F X n c) := by
  refine chainsInduction (P := fun x ↦ extend bd (embed X (n + 1) x) =
    embed X n (concreteBoundary F X n x)) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]) ?_
  intro s
  rw [embed, push_gen, extend_gen, bd_succ]

theorem bd_sq (i : Sx X) : extend bd (bd i) = 0 := by
  rcases i with ⟨_ | _ | n, σ⟩
  · rw [bd_zero, map_zero]
  · rw [bd_succ]
    generalize concreteBoundary F X 0 (gen σ) = c
    exact chainsInduction (P := fun x ↦ extend bd (embed X 0 x) = 0) c
      (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp [embed, bd_zero])
  · rw [bd_succ, bd_embed, ← LinearMap.comp_apply (concreteBoundary _ _ _),
       concreteBoundary_comp_concreteBoundary,
      LinearMap.zero_apply, map_zero]

/-- The singular complex of simplices supported in a subset. -/
def patch (U : Set X) : Set (Sx X) := {i | Set.range i.2 ⊆ U}

/-- Evaluating any tuple preserves membership in a patch. -/
theorem ev_patch {U : Set X} {n : ℕ} {σ : Sim X n} (h : (⟨n, σ⟩ : Sx X) ∈ patch U)
    (s : Face (Fin (n + 1))) : ev σ s ∈ patch U := by
  rintro _ ⟨x, rfl⟩
  exact h (Set.mem_range_self _)

theorem bd_support (i j : Sx X) (h : bd i j ≠ 0) :
    j.1 + 1 = i.1 ∧ ∀ U, i ∈ patch U → j ∈ patch U := by
  classical
  rcases i with ⟨_ | n, σ⟩
  · simp [bd_zero] at h
  rw [bd, top, boundaryGen_pack, map_sum] at h
  obtain ⟨u, -, hu⟩ := Finset.exists_ne_zero_of_sum_ne_zero
    (show ∑ u, push (ev σ) (gen (pack n (id ∘ Fin.succAbove u))) j ≠ 0 from
      by simpa only [Finsupp.coe_finsetSum, Finset.sum_apply] using h)
  rw [push_gen] at hu
  have he : j = ev σ (pack n (id ∘ Fin.succAbove u)) :=
    carried_gen (P := fun k ↦ k = _) rfl j hu
  rw [he]
  exact ⟨by simp, fun _ hi ↦ ev_patch hi _⟩

/-- The ungraded singular chain complex with its degree function. -/
def sing (X : Type) [TopologicalSpace X] : Tate.Complex (Sx X) where
  deg := Sigma.fst
  bd := bd
  lower i j h := (bd_support i j h).1
  sq := bd_sq

/-- Patches are subcomplexes. -/
theorem closed_patch (U : Set X) : (sing X).Closed (patch U) :=
  fun i hi j hj ↦ (bd_support i j hj).2 U hi


/-- A cochain evaluated on an extended map. -/
theorem form_extend (f : J → F) (v : I → Chains J) (c : Chains I) :
    form f (extend v c) = form (fun i ↦ form f (v i)) c :=
  Finsupp.linearCombination_linearCombination F f v c

/-- Evaluation of a sum. -/
theorem form_add (f g : I → F) (c : Chains I) :
    form (fun i ↦ f i + g i) c = form f c + form g c := by
  refine chainsInduction (P := fun x ↦ form (fun i ↦ f i + g i) x = form f x + form g x)
    c (by simp) (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp)

/-- A cochain vanishing on the support of a chain evaluates to zero. -/
theorem form_zero {f : I → F} {c : Chains I} (h : ∀ i, c i ≠ 0 → f i = 0) :
    form f c = 0 := by
  rw [form_congr (g := fun _ ↦ 0) h]
  simp [form, Finsupp.linearCombination_apply]

/-- Pull a cochain on pairs of simplices back along the higher diagonal. -/
def pull (k : Sx X → Sx X → F) (i : Sx X) :=
  form (fun p ↦ k p.1 p.2) (D i)

/-- Pullback commutes with the respective coboundaries. -/
theorem pull_delta (k : Sx X → Sx X → F) (i : Sx X) :
    pull ((sing X).delta k) i = (sing X).d (pull k) i := by
  rcases i with ⟨n, σ⟩
  let g : Face (Fin (n + 1)) × Face (Fin (n + 1)) → F :=
    fun p ↦ k (ev σ p.1) (ev σ p.2)
  have h (s t : Face (Fin (n + 1))) :
      (sing X).delta k (ev σ s) (ev σ t) = form g (delta _ (gen (s, t))) := by
    change form _ (bd _) + form _ (bd _) + _ + _ = _
    rw [bd_ev, bd_ev, form_push, form_push, delta_gen]
    simp only [map_add, right, left, form_extend, form_gen]
    rfl
  have h' (s : Face (Fin (n + 1))) : pull k (ev σ s) = form g (diagGen s) := by
    rw [pull, D_ev, form_push]
    rfl
  change form _ (push _ (diagGen (top n))) = form _ (push _ (boundaryGen (top n)))
  rw [form_push, form_push]
  calc
    _ = form g (delta _ (diagGen (top n))) := by
      rw [delta, form_extend]
      refine form_congr fun ⟨s,t⟩ _ ↦ ?_
      change (sing X).delta k (ev σ s) (ev σ t) = _
      simpa only [delta, extend_gen] using h s t
    _ = _ := by
      rw [delta_diagGen, diag, form_extend]
      refine form_congr fun s _ ↦ ?_
      change _ = pull k (ev σ s)
      exact (h' s).symm

/-- Pullback preserves sums. -/
theorem pull_add (k l : Sx X → Sx X → F) (i : Sx X) :
    pull (fun s t ↦ k s t + l s t) i = pull k i + pull l i := by
  unfold pull
  rw [form_add (fun p : Sx X × Sx X ↦ k p.1 p.2) (fun p ↦ l p.1 p.2)]

/-- Pullback to a patch depends only on values on the corresponding square. -/
theorem pull_congr {U : Set X} {i : Sx X} (hi : i ∈ patch U)
    {k l : Sx X → Sx X → F}
    (h : ∀ s ∈ patch U, ∀ t ∈ patch U, k s t = l s t) : pull k i = pull l i := by
  rw [pull, pull, D, form_push, form_push]
  exact form_congr fun p _ ↦ h _ (ev_patch hi p.1) _ (ev_patch hi p.2)

/-- At the lowest possible degree of a cocycle the pulled-back square is the
cocycle itself, since all off-diagonal terms contain a proper face. -/
theorem pull_square_low {U : Set X} {i : Sx X} (hi : i ∈ patch U)
    (f : Sx X → F) (h : ∀ j ∈ patch U, j.1 < i.1 → f j = 0) :
    pull (fun s t ↦ f s * f t) i = f i := by
  rcases i with ⟨n, σ⟩
  obtain ⟨d, hd, hl⟩ := diagGen_decomposition (top n)
  rw [pull, D, hd, map_add, map_add, push_gen, form_gen, form_push]
  simp only [Prod.map, ev_top]
  have h' (s : Face (Fin (n + 1))) (hs : dim s < dim (top n)) :
      f (ev σ s) = 0 := h _ (ev_patch hi s) (by simpa [top, ev] using hs)
  rw [form_zero (c := d) (f := _) ?_, add_zero]
  · exact (by decide : ∀ x : F, x * x = x) _
  rintro ⟨a,b⟩ hp
  change f (ev σ a) * f (ev σ b) = 0
  rcases (hl _ hp).2.2.2 with ha | hb
  · rw [h' a ha, zero_mul]
  rw [h' b hb, mul_zero]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
