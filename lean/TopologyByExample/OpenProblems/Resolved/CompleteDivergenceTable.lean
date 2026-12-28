/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Colour

/-!
# Binary tables for a compact space with a Fréchet remainder

This is the branch argument of A. Dow, *Compact C-closed spaces need not be sequential*,
§3. We work in the cube of generators. On its set of cluster points a finite constraint
modulo finite exceptional sets becomes an exact constraint.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Topology Set Filter
open TopologyByExample.BinarySplitting

namespace TopologyByExample.OpenProblems.Resolved.Dow

/-- The rows indexed by natural numbers, and the value at a node for each possible
level of first disagreement. -/
structure Table where
  /-- Natural rows in the binary cube. -/
  row : ℕ → Node → Bool
  /-- Predicted coordinate after leaving a branch. -/
  colour : Node → OmegaOne → Bool

namespace Table

variable (T : Table)

/-- A row with the specified first disagreement has the predicted colour locally,
outside a finite set of natural numbers. -/
def Local : Prop :=
  ∀ (t : Node) (i : Iio t.1), ∃ F : Finset (Iio t.1), (∀ l ∈ F, l < i) ∧
    ∀ᶠ k in atTop, T.row k (ancestor t i) ≠ t.2 i →
      (∀ l ∈ F, T.row k (ancestor t l) = t.2 l) → T.row k t = T.colour t i

/-- A branch cannot attract a subsequence of natural rows. -/
def Diverges : Prop :=
  ∀ (r : Branch) (f : ℕ → ℕ), StrictMono f →
    ¬∀ j, ∀ᶠ k in atTop, T.row (f k) (path r j) = r.bit j

/-- An exit at level i agrees with the branch at the j-th test. -/
def Pass (r : Branch) (i j : OmegaOne) : Prop :=
  j < i ∨ i < j ∧ T.colour (path r j) i = r.bit j

/-- Simultaneous selection from families of exits meeting all finite tests. -/
def Selects : Prop :=
  ∀ (r : Branch) (Y : Set OmegaOne),
    (∀ F : Finset OmegaOne, ∃ i ∈ Y, ∀ j ∈ F, T.Pass r i j) →
      ∃ s : ℕ → OmegaOne, (∀ n, s n ∈ Y) ∧ ∀ j, ∀ᶠ n in atTop, T.Pass r (s n) j

/-- The closed set of cluster points of the natural rows. -/
def kernel : Set (Node → Bool) := {x | MapClusterPt x atTop T.row}

/-- The kernel is closed in the cube. -/
theorem closed_kernel : IsClosed T.kernel := isClosed_setOfPred_clusterPt

private theorem coord (x : Node → Bool) (t : Node) : ∀ᶠ y in 𝓝 x, y t = x t :=
  (show IsOpen {y : Node → Bool | y t = x t} from
    (isOpen_discrete {x t}).preimage
      ((continuous_apply t) : Continuous (fun p : Node → Bool ↦ p t))).mem_nhds
      (x := x) rfl

/-- Finite exceptional sets disappear at all cluster points. -/
theorem at_kernel (h : T.Local) (t : Node) (i : Iio t.1) :
    ∃ F : Finset (Iio t.1), (∀ l ∈ F, l < i) ∧
      ∀ x ∈ T.kernel, x (ancestor t i) ≠ t.2 i →
        (∀ l ∈ F, x (ancestor t l) = t.2 l) → x t = T.colour t i := by
  obtain ⟨F, hF, he⟩ := h t i
  refine ⟨F, hF, fun x hx hi hl ↦ ?_⟩
  have hhit : ∀ᶠ y in 𝓝 x, y t = x t ∧ y (ancestor t i) ≠ t.2 i ∧
      ∀ l ∈ F, y (ancestor t l) = t.2 l := by
    refine (coord x t).and (Eventually.and ?_ ?_)
    · exact (coord x _).mono fun _ hy ↦ hy.symm ▸ hi
    · exact (eventually_all_finset F).mpr fun l hlf ↦
        (coord x _).mono fun _ hy ↦ hy.trans (hl l hlf)
  obtain ⟨k, ⟨hkt, hki, hkl⟩, hk⟩ :=
    ((MapClusterPt.frequently hx hhit).and_eventually he).exists
  exact hkt.symm.trans (hk hki hkl)

/-- Read the branch of any point of the binary cube by recursion. -/
theorem decode (x : Node → Bool) :
    ∃ r : Branch, ∀ i, x (path r i) = r.bit i := by
  let step (i : OmegaOne) (f : ∀ j : OmegaOne, j < i → Bool) :=
    x ⟨i, fun j ↦ f j.val j.property⟩
  exact ⟨⟨wellFounded_lt.fix step⟩, fun i ↦ (wellFounded_lt.fix_eq step i).symm⟩

/-- On the kernel convergence to a point can be tested on its branch alone. -/
theorem tendsto_of_along (h : T.Local) {x : Node → Bool} (hx : x ∈ T.kernel)
    {r : Branch} (hr : ∀ i, x (path r i) = r.bit i)
    {u : ℕ → Node → Bool} (hu : ∀ n, u n ∈ T.kernel)
    (ha : ∀ i, ∀ᶠ n in atTop, u n (path r i) = r.bit i) : Tendsto u atTop (𝓝 x) := by
  have aux (i : OmegaOne) (s : Iio i → Bool) : ∀ᶠ n in atTop, u n ⟨i, s⟩ = x ⟨i, s⟩ := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let t : Node := ⟨i, s⟩
      by_cases hp : path r i = t
      · change ∀ᶠ n in atTop, u n t = x t
        rw [← hp, hr]
        exact ha i
      let S := {l : Iio i | x (ancestor t l) ≠ s l}
      have hs : S.Nonempty := by
        by_contra hn
        apply hp
        refine congrArg (Sigma.mk i) (funext fun j ↦ ?_)
        induction j using WellFoundedLT.induction with
        | ind j hj =>
          have he : path r j.val = ancestor t j :=
            congrArg (Sigma.mk j.val) (funext fun l ↦
              hj ⟨l.val, lt_trans (mem_Iio.mp l.property) (mem_Iio.mp j.property)⟩ l.property)
          rw [← hr, he]
          exact by_contra fun hne ↦ hn ⟨j, hne⟩
      let j := wellFounded_lt.min S hs
      have hj : x (ancestor t j) ≠ t.2 j := wellFounded_lt.min_mem S hs
      obtain ⟨F, hF, hc⟩ := T.at_kernel h t j
      have hl (l) (hl : l ∈ F) : x (ancestor t l) = t.2 l :=
        by_contra fun hn ↦ wellFounded_lt.not_lt_min S (show l ∈ S from hn) (hF l hl)
      have he (l : Iio i) : ∀ᶠ n in atTop, u n (ancestor t l) = x (ancestor t l) :=
        ih l.val l.property _
      filter_upwards [he j, (eventually_all_finset F).mpr fun l _ ↦ he l] with n hn hg
      exact (hc _ (hu n) (hn.symm ▸ hj) fun l hf ↦ (hg l hf).trans (hl l hf)).trans
        (hc _ hx hj hl).symm
  exact tendsto_pi_nhds.mpr fun t ↦
    tendsto_const_nhds.congr' ((aux t.1 t.2).mono fun _ he ↦ he.symm)

/-- First disagreement encodes all on-branch coordinates. -/
theorem first_exit (h : T.Local) {x : Node → Bool} (hx : x ∈ T.kernel)
    {r : Branch} (hr : ∀ i, x (path r i) = r.bit i)
    {y : Node → Bool} (hy : y ∈ T.kernel) (hne : y ≠ x) :
    ∃ i, ∀ j, y (path r j) = r.bit j ↔ T.Pass r i j := by
  let S := {i | y (path r i) ≠ r.bit i}
  have hs : S.Nonempty := by
    by_contra hn
    have he (i) : y (path r i) = r.bit i := by_contra fun hi ↦ hn ⟨i, hi⟩
    exact hne (tendsto_nhds_unique tendsto_const_nhds
      (T.tendsto_of_along h hx hr (fun _ ↦ hy) fun i ↦ Eventually.of_forall fun _ ↦ he i))
  let i := wellFounded_lt.min S hs
  have hi : y (path r i) ≠ r.bit i := wellFounded_lt.min_mem S hs
  have hl (l) (hlt : l < i) : y (path r l) = r.bit l :=
    by_contra fun hn ↦ wellFounded_lt.not_lt_min S (show l ∈ S from hn) hlt
  refine ⟨i, fun j ↦ ?_⟩
  rcases lt_trichotomy j i with hj | rfl | hj
  · exact iff_of_true (hl j hj) (.inl hj)
  · simp [Pass, hi]
  obtain ⟨F, hF, hc⟩ := T.at_kernel h (path r j) ⟨i, hj⟩
  have he : y (path r j) = T.colour (path r j) i :=
    hc y hy hi fun l hf ↦ hl l.val (hF l hf)
  simp [Pass, he, hj, not_lt_of_ge hj.le]

/-- The kernel is Fréchet, expressed using sequences in the ambient cube. -/
theorem approach (h : T.Local) (hs : T.Selects) {A : Set (Node → Bool)}
    (hA : A ⊆ T.kernel) {x} (hx : x ∈ closure A) : x ∈ seqClosure A := by
  by_cases hm : x ∈ A
  · exact subset_seqClosure hm
  have hk := closure_minimal hA T.closed_kernel hx
  obtain ⟨r, hr⟩ := decode x
  let Y := {i | ∃ y ∈ A, ∀ j, y (path r j) = r.bit j ↔ T.Pass r i j}
  have hf (F : Finset OmegaOne) : ∃ i ∈ Y, ∀ j ∈ F, T.Pass r i j := by
    have ht : ∀ᶠ y in 𝓝 x, ∀ j ∈ F, y (path r j) = x (path r j) :=
      (eventually_all_finset F).mpr fun j _ ↦ coord x _
    obtain ⟨y, hy, he⟩ := ((mem_closure_iff_frequently.mp hx).and_eventually ht).exists
    obtain ⟨i, hi⟩ := T.first_exit h hk hr (hA hy) (fun e ↦ hm (e ▸ hy))
    exact ⟨i, ⟨y, hy, hi⟩, fun j hj ↦ (hi j).mp ((he j hj).trans (hr j))⟩
  obtain ⟨s, hy, ht⟩ := hs r Y hf
  choose u hu he using (show ∀ n, ∃ y ∈ A, ∀ j, y (path r j) = r.bit j ↔
      T.Pass r (s n) j from hy)
  exact ⟨u, hu, T.tendsto_of_along h hk hr (fun n ↦ hA (hu n)) fun j ↦
    (ht j).mono fun n hn ↦ (he n j).mpr hn⟩

end Table

end TopologyByExample.OpenProblems.Resolved.Dow
