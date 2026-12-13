/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Base
public import TopologyByExample.Theorems.StoneCechClosedCopies

/-!
# Two families of sheets with common ultrafilter limits

At each label we identify the limits along every free ultrafilter of the two
sequences of sheet points. The offset allows finitely many leading sheets to
sit outside this alignment. The topology is induced by real functions with the
stated limits and continuous restrictions to the sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449


/-- A free ultrafilter on the natural numbers. -/
abbrev Free := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ atTop}

/-- A label with the topology of its graph. -/
abbrev Sheet (d : Bool → R → R) (b : Bool) := ↥(range (atGraph d b))

/-- Two sequences of sheets and one common remainder. -/
inductive Sky (d : Bool → R → R) (δ : Bool → ℕ)
| /-- A point on the indicated sheet. -/ node (b : Bool) (n : ℕ) (r : R)
| /-- The common limit over the given label. -/ roof (u : Free) (r : R)

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

/-- Inclusion of the indicated sheet. -/
def sheet (δ : Bool → ℕ) (b : Bool) (n : ℕ) (x : Sheet d b) : Sky d δ :=
  node b n x.val.1

/-- Sheet points in a single branch after the initial offset. -/
def seq (δ : Bool → ℕ) (b : Bool) (r : R) (n : ℕ) : Sky d δ := node b (n + δ b) r

/-- Defining properties of the real functions used to generate the topology. -/
def Good (f : Sky d δ → ℝ) : Prop :=
  (∀ b n, Continuous (f ∘ sheet δ b n)) ∧
    ∀ b r (u : Free), Tendsto (f ∘ seq δ b r) (u.val : Filter ℕ) (𝓝 (f (roof u r)))

/-- Evaluation on the defining tests. -/
def eval (x : Sky d δ) (f : {f : Sky d δ → ℝ // Good f}) : ℝ := f.val x

instance : TopologicalSpace (Sky d δ) := induced eval inferInstance

theorem Good.cont {f : Sky d δ → ℝ} (h : Good f) : Continuous f :=
  (continuous_apply (⟨f, h⟩ : {f : Sky d δ → ℝ // Good f})).comp
    (continuous_induced_dom (f := eval (d := d) (δ := δ)))

theorem continuous_sheet (b n) : Continuous (sheet (d := d) δ b n) :=
  continuous_induced_rng.mpr (continuous_pi fun f => f.property.1 b n)

theorem tendsto_seq (b r) (u : Free) :
    Tendsto (seq (d := d) δ b r) (u.val : Filter ℕ) (𝓝 (roof u r)) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact fun f => f.property.2 b r u

theorem good_iff {f : Sky d δ → ℝ} : Good f ↔ Continuous f :=
  ⟨Good.cont, fun h => ⟨fun _ _ => h.comp (continuous_sheet ..),
    fun b r u => (h.tendsto _).comp (tendsto_seq b r u)⟩⟩

theorem test_continuous {X : Type} [TopologicalSpace X] {g : X → Sky d δ}
    (h : ∀ f : Sky d δ → ℝ, Continuous f → Continuous (f ∘ g)) : Continuous g :=
  continuous_induced_rng.mpr (continuous_pi fun f => h f.val f.property.cont)

/-- Label of a point, also defined on the remainder. -/
def label : Sky d δ → R
  | node _ _ r | roof _ r => r

theorem continuous_label : Continuous (label : Sky d δ → R) := by
  refine IsEmbedding.subtypeVal.continuous_iff.mpr (Good.cont ⟨fun _ _ => ?_, ?_⟩)
  · exact continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
  · exact fun _ _ _ => tendsto_const_nhds

/-- Projection to the Stone–Čech compactification of the indices. -/
def index : Sky d δ → Ultrafilter ℕ
  | node b n _ => pure (n - δ b)
  | roof u _ => u.val

theorem continuous_index : Continuous (index : Sky d δ → Ultrafilter ℕ) := by
  let g (x : Ultrafilter ℕ) (f : C(Ultrafilter ℕ, ℝ)) := f x
  have he : Injective g := by
    intro x y h
    by_contra hne
    obtain ⟨f, hf, hf', -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (disjoint_singleton.mpr hne)
    exact zero_ne_one ((hf rfl).symm.trans ((congrFun h f).trans (hf' rfl)))
  have hg : Continuous g := continuous_pi fun f => f.continuous
  refine (hg.isClosedEmbedding he).isEmbedding.continuous_iff.mpr
    (continuous_pi fun f => Good.cont ⟨fun c m =>
      (continuous_const (y := f (pure (m - δ c)))), ?_⟩)
  intro b r u
  simpa [index, g, seq, comp_def] using (f.continuous.tendsto _).comp
    (Ultrafilter.tendsto_pure_self u.val)

/-- A test on a single sheet, extended by zero. -/
def tile (b : Bool) (n : ℕ) (F : Z → ℝ) : Sky d δ → ℝ
  | node c m r => if c = b ∧ m = n then F (atGraph d c r) else 0
  | roof _ _ => 0

theorem continuous_tile (b n) {F : Z → ℝ} (hF : Continuous F) :
    Continuous (tile (d := d) (δ := δ) b n F) := by
  apply Good.cont
  constructor
  · intro c m
    have he (x : Sheet d c) : atGraph d c x.val.1 = x.val := by
      obtain ⟨x, r, rfl⟩ := x
      rfl
    by_cases h : c = b ∧ m = n
    · refine (hF.comp (continuous_subtypeVal (p := (· ∈ range (atGraph d c))))).congr ?_
      intro x
      simp only [comp_apply, sheet, tile, he]
      split
      · rfl
      · contradiction
    · simpa [sheet, tile, h, comp_def] using
        (continuous_const : Continuous fun _ : Sheet d c => (0 : ℝ))
  · intro c r u
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [(eventually_gt_atTop n).filter_mono u.property] with m hm
    simp [tile, seq, show m + δ c ≠ n by omega]

theorem graph_of_sheet (b n) (x : Sheet d b) :
    atGraph d b (label (sheet δ b n x)) = x.val := by
  obtain ⟨x, r, rfl⟩ := x
  rfl

theorem isEmbedding_sheet (b n) : IsEmbedding (sheet (d := d) δ b n) := by
  let g (x : Sky d δ) := (label x, tile b n (fun z => z.2.val) x)
  have hg : Continuous g := continuous_label.prodMk (continuous_tile b n
    (continuous_subtypeVal.comp continuous_snd))
  have hv : g ∘ sheet δ b n = fun x : Sheet d b => (x.val.1, x.val.2.val) := by
    funext x
    obtain ⟨x, r, rfl⟩ := x
    simp [g, sheet, tile, label, atGraph]
  refine IsEmbedding.of_comp (continuous_sheet b n) hg ?_
  rw [hv]
  exact (IsEmbedding.id.prodMap IsEmbedding.subtypeVal).comp IsEmbedding.subtypeVal

private theorem injective_eval : Injective (eval : Sky d δ → _) := by
  intro x y h
  have eq (f : Sky d δ → ℝ) (hf : Continuous f) : f x = f y := congrFun h ⟨f, good_iff.mpr hf⟩
  have hl : label x = label y := Subtype.ext (eq _ (continuous_subtypeVal.comp continuous_label))
  cases x with
  | node b n r =>
    have he := eq _ (continuous_tile b n (continuous_const (y := (1 : ℝ))))
    cases y with
    | node c m t =>
      have hm : c = b ∧ m = n := by by_contra hn; simp [tile, hn] at he
      change r = t at hl
      rw [hm.1, hm.2, hl]
    | roof u t => simp [tile] at he
  | roof u r =>
    cases y with
    | node c m t =>
      have he := eq _ (continuous_tile c m (continuous_const (y := (1 : ℝ))))
      simp [tile] at he
    | roof v t =>
      have hu : u.val = v.val := by
        by_contra hne
        obtain ⟨f, hf, hf', -⟩ := exists_continuous_zero_one_of_isClosed
          (isClosed_singleton (x := u.val)) (isClosed_singleton (x := v.val))
          (disjoint_singleton.mpr hne)
        exact zero_ne_one ((hf rfl).symm.trans
          ((eq _ (f.continuous.comp continuous_index)).trans (hf' rfl)))
      exact congrArg₂ roof (Subtype.ext hu) hl

instance : T35Space (Sky d δ) := (IsEmbedding.induced injective_eval).t35Space

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
