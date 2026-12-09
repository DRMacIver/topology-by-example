/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TbeOp2893

/-!
# A selection for `F_{2n+1}(X)` gives a selection for `F_{2n+2}(X)`

We prove the problem `Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven`
(Gutev–Nogura, *Open Problems in Topology II*, Chapter 17, Question 6): if a Hausdorff space `X`
has a continuous Vietoris selection on the hyperspace `F_{2n+1}(X)` of nonempty subsets with at
most `2n + 1` points, then it has one on `F_{2n+2}(X)`.

This was proved, for every `n ≥ 1`, by V. Gutev, *Selections and hyperspaces of finite sets*,
Topology Appl. 157 (2010), 83–89, as recorded in his survey *Extension of hyperspace selections*
(arXiv:2310.19085, Theorem 6.4 and Proposition 6.12, read). The 2010 paper itself was not read.
We follow the outline given in the survey (a selection on `[X]^{2n+2}` obtained from the
positive part of the flow defined by the selection on pairs); the precise choice of the
selection on `[X]^{2n+2}` below and the continuity argument are our own reconstruction.

## Proof

Let `s` be the given selection. By the solution of Question 5 (`TbeOp2893.proved`, applied with
`2n + 1 ≥ 3` in place of `n`) it suffices to give a continuous selection on the hyperspace
`[X]^{2n+2}` of sets with exactly `2n + 2` points.

For a finite set `S`, the restriction of `s` to pairs is a *flow* on `S`: `flow a b = 1` if
`s {a, b} = a` and `-1` if `s {a, b} = b` (and `0` if `a = b`). The total flow `φ a` through a
point `a ∈ S` is the sum of `flow a b` over `b ∈ S`. Since the flow is antisymmetric the total
flows sum to zero (`sum_phi`); when `S` has `2n + 2` points each `φ a` is a sum of `2n + 1`
terms equal to `± 1`, hence odd and nonzero (`phi_ne_zero`). So the set `plus S` of points with
positive total flow is nonempty and is not all of `S` (`plus_nonempty`, `plus_card_le`), and
`s (plus S)` is a point of `S`.

Continuity at a `(2n + 2)`-point set `A`: choose disjoint open neighbourhoods of the points of
`A` on which `s` respects all subsets of `A` with at most `2n + 1` points. A nearby
`(2n + 2)`-point set `F` meets each neighbourhood in exactly one point, and the resulting bijection
`F → A` respects `s` on pairs, hence carries `plus F` onto `plus A` (`plus_image`); it also maps
`s (plus F)` to `s (plus A)`, so the new selection at `F` lies in the chosen neighbourhood of
its value at `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch01To17 (HasSymProdSelection HasExactNSelection
  ExactNSubsetSpace GutevNoguraOddSymmetricProductSelectionImpliesNextEven)
open TopologyByExample.OpenProblems.Solutions.TbeOp2893 (selF selF_mem selF_local)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2482

variable {X : Type}

section Flow

variable [DecidableEq X] (sel : Finset X → X)

/-- The flow on pairs defined by a selection `sel`: `1` from `a` to `b` when `sel {a, b} = a`,
`-1` otherwise, and `0` when `a = b`. -/
def flow (a b : X) : ℤ := if a = b then 0 else if sel {a, b} = a then 1 else -1

/-- The total flow through `a` within the finite set `A`. -/
def phi (A : Finset X) (a : X) : ℤ := ∑ b ∈ A, flow sel a b

/-- The points of `A` with positive total flow. -/
def plus (A : Finset X) : Finset X := A.filter fun a => 0 < phi sel A a

variable {sel}

theorem flow_antisymm {a b : X} (h : a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    flow sel b a = -flow sel a b := by
  by_cases hab : a = b
  · subst hab; simp [flow]
  have hba : b ≠ a := Ne.symm hab
  have hp : ({b, a} : Finset X) = {a, b} := Finset.pair_comm b a
  rcases Finset.mem_insert.1 (h hab) with h1 | h1
  · simp [flow, hab, hba, hp, h1]
  · rw [Finset.mem_singleton] at h1
    simp [flow, hab, hba, hp, h1]

theorem sum_phi {A : Finset X}
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∑ a ∈ A, phi sel A a = 0 := by
  have h1 : ∑ a ∈ A, phi sel A a = ∑ a ∈ A, ∑ b ∈ A, flow sel b a := by
    simp only [phi]; exact Finset.sum_comm
  have h2 : ∑ a ∈ A, ∑ b ∈ A, flow sel b a = -∑ a ∈ A, phi sel A a := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [phi, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun b hb => flow_antisymm (hsel a ha b hb)
  linarith

theorem phi_ne_zero {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2) {a : X} (ha : a ∈ A) :
    phi sel A a ≠ 0 := by
  have hterm : ∀ b ∈ A.erase a,
      flow sel a b = 2 * (if sel {a, b} = a then (1 : ℤ) else 0) - 1 := by
    intro b hb
    have hne : a ≠ b := (Finset.ne_of_mem_erase hb).symm
    unfold flow
    rw [ite_eq_right hne]
    split_ifs <;> norm_num
  have h : phi sel A a =
      2 * ∑ b ∈ A.erase a, (if sel {a, b} = a then (1 : ℤ) else 0) - ((A.erase a).card : ℤ) := by
    rw [phi, ← Finset.add_sum_erase A _ ha, Finset.sum_congr rfl hterm, Finset.sum_sub_distrib,
      ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, mul_one]
    simp [flow]
  rw [h, Finset.card_erase_of_mem ha, hA]
  omega

theorem exists_pos {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∃ a ∈ A, 0 < phi sel A a := by
  by_contra hc
  simp only [not_exists, not_and, not_lt] at hc
  obtain ⟨a, ha⟩ : A.Nonempty := Finset.card_pos.1 (by omega)
  exact phi_ne_zero hA ha ((Finset.sum_eq_zero_iff_of_nonpos hc).1 (sum_phi hsel) a ha)

theorem exists_neg {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∃ a ∈ A, phi sel A a < 0 := by
  by_contra hc
  simp only [not_exists, not_and, not_lt] at hc
  obtain ⟨a, ha⟩ : A.Nonempty := Finset.card_pos.1 (by omega)
  exact phi_ne_zero hA ha ((Finset.sum_eq_zero_iff_of_nonneg hc).1 (sum_phi hsel) a ha)

theorem plus_nonempty {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    (plus sel A).Nonempty := by
  obtain ⟨a, ha, hpos⟩ := exists_pos hA hsel
  exact ⟨a, Finset.mem_filter.2 ⟨ha, hpos⟩⟩

theorem plus_card_le {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    (plus sel A).card ≤ 2 * n + 1 := by
  obtain ⟨b, hb, hneg⟩ := exists_neg hA hsel
  have hss : plus sel A ⊂ A :=
    Finset.filter_ssubset.2 ⟨b, hb, fun h => lt_irrefl _ (h.trans hneg)⟩
  have h := Finset.card_lt_card hss
  rw [hA] at h
  exact Nat.le_of_lt_succ h

/-- A bijection respecting the selection on pairs carries the points of positive total flow
onto the points of positive total flow. -/
theorem plus_image {F : Finset X} {ρ : X → X} (hinj : Set.InjOn ρ F)
    (hselF : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → sel {x, y} ∈ ({x, y} : Finset X))
    (hom : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → ρ (sel {x, y}) = sel {ρ x, ρ y}) :
    (plus sel F).image ρ = plus sel (F.image ρ) := by
  have hflow : ∀ x ∈ F, ∀ y ∈ F, flow sel (ρ x) (ρ y) = flow sel x y := by
    intro x hx y hy
    by_cases hxy : x = y
    · subst hxy; simp [flow]
    have hρ : ρ x ≠ ρ y := hinj.ne hx hy hxy
    have hmem : sel {x, y} ∈ F := by
      rcases Finset.mem_insert.1 (hselF x hx y hy hxy) with h | h
      · rw [h]; exact hx
      · rw [Finset.mem_singleton.1 h]; exact hy
    unfold flow
    rw [ite_eq_right hxy, ite_eq_right hρ, ← hom x hx y hy hxy]
    simp only [hinj.eq_iff hmem hx]
  have hphi : ∀ x ∈ F, phi sel (F.image ρ) (ρ x) = phi sel F x := by
    intro x hx
    rw [phi, phi, Finset.sum_image fun y hy z hz h => hinj hy hz h]
    exact Finset.sum_congr rfl fun y hy => hflow x hx y hy
  ext b
  simp only [plus, Finset.mem_image, Finset.mem_filter]
  constructor
  · rintro ⟨x, ⟨hx, hp⟩, rfl⟩
    exact ⟨⟨x, hx, rfl⟩, by rwa [hphi x hx]⟩
  · rintro ⟨⟨x, hx, rfl⟩, hq⟩
    exact ⟨x, ⟨hx, by rwa [← hphi x hx]⟩, rfl⟩

end Flow

section Finsets

variable [TopologicalSpace X] [T2Space X] [Nonempty X] [DecidableEq X] {n : ℕ}
  {s : SymmetricProductSpace X (2 * n + 1) → X}

/-- The new selection on `(2n + 2)`-point sets, read on finite sets: `s` of the set of points of
positive total flow. -/
def gfin (s : SymmetricProductSpace X (2 * n + 1) → X) (A : Finset X) : X :=
  selF s (plus (selF s) A)

theorem selF_pair (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) {a b : X} (hab : a ≠ b) :
    selF s {a, b} ∈ ({a, b} : Finset X) :=
  selF_mem hsm (Finset.insert_nonempty a {b}) (by rw [Finset.card_pair hab]; omega)

theorem gfin_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) {A : Finset X}
    (hA : A.card = 2 * n + 2) : gfin s A ∈ A :=
  Finset.filter_subset _ _ (selF_mem hsm
    (plus_nonempty hA fun _ _ _ _ hab => selF_pair hn hsm hab)
    (plus_card_le hA fun _ _ _ _ hab => selF_pair hn hsm hab))

/-- The local form of continuity of the new selection at a `(2n + 2)`-point set. -/
theorem gfin_local (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    {A : Finset X} (hAc : A.card = 2 * n + 2) {W : Set X} (hW : IsOpen W)
    (hAW : gfin s A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.card = 2 * n + 2 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → gfin s F ∈ W := by
  classical
  set HA := gfin s A with hHA_def
  have hHA : HA ∈ A := gfin_mem hn hsm hAc
  obtain ⟨D, hD, hDdisj⟩ := (A.finite_toSet).t2_separation
  -- shrink the neighbourhood of the chosen point into `W`
  set D' : X → Set X := fun a => if a = HA then D a ∩ W else D a with hD'_def
  have hD'o : ∀ a, IsOpen (D' a) := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact (hD a).2.inter hW
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).2
  have hD'm : ∀ a, a ∈ D' a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact ⟨(hD a).1, h ▸ hAW⟩
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).1
  have hD'D : ∀ a, D' a ⊆ D a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact inter_subset_left
    · simp only [hD'_def, ite_eq_right h]; exact subset_rfl
  have hD'W : D' HA ⊆ W := by simp only [hD'_def, ite_eq_left rfl]; exact inter_subset_right
  -- neighbourhoods from the continuity of `s` at the proper subsets of `A`
  choose! V hV using fun B (hB : B ⊆ A ∧ B.Nonempty ∧ B.card ≤ 2 * n + 1) =>
    selF_local hs hB.2.1 hB.2.2 (hD'o (selF s B)) (hD'm (selF s B))
  set 𝔅 : X → Finset (Finset X) := fun a =>
    A.powerset.filter fun B => B.Nonempty ∧ B.card ≤ 2 * n + 1 ∧ a ∈ B with h𝔅
  have h𝔅mem : ∀ a B, B ∈ 𝔅 a ↔ (B ⊆ A ∧ B.Nonempty ∧ B.card ≤ 2 * n + 1) ∧ a ∈ B := by
    intro a B
    simp only [h𝔅, Finset.mem_filter, Finset.mem_powerset]
    tauto
  set U : X → Set X := fun a => D' a ∩ ⋂ B ∈ 𝔅 a, V B a with hU_def
  have hUD' : ∀ a, U a ⊆ D' a := fun a => inter_subset_left
  have hUD : ∀ a, U a ⊆ D a := fun a => (hUD' a).trans (hD'D a)
  have hUV : ∀ a B, B ⊆ A → B.Nonempty → B.card ≤ 2 * n + 1 → a ∈ B → U a ⊆ V B a :=
    fun a B h1 h2 h3 h4 => inter_subset_right.trans
      (biInter_subset_of_mem ((h𝔅mem a B).2 ⟨⟨h1, h2, h3⟩, h4⟩))
  refine ⟨U, fun a _ => ⟨?_, ?_⟩, ?_⟩
  · refine (hD'o a).inter (isOpen_biInter_finset fun B hB => ?_)
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).1
  · refine ⟨hD'm a, mem_iInter₂.2 fun B hB => ?_⟩
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).2
  intro F hFc hcov hmeet
  -- the map sending each point of `F` to the point of `A` it is close to
  set ρ : X → X := fun x => if h : ∃ a ∈ A, x ∈ D a then h.choose else x with hρ_def
  have hρ : ∀ a ∈ A, ∀ x ∈ D a, ρ x = a := by
    intro a ha x hx
    have h : ∃ a ∈ A, x ∈ D a := ⟨a, ha, hx⟩
    simp only [hρ_def, dite_eq_left h]
    obtain ⟨hcA, hxc⟩ := h.choose_spec
    by_contra hne
    exact Set.disjoint_left.1 (hDdisj (Finset.mem_coe.2 hcA) (Finset.mem_coe.2 ha) hne) hxc hx
  have hρF : ∀ x ∈ F, ρ x ∈ A ∧ x ∈ U (ρ x) := by
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov (Finset.mem_coe.2 hx))
    rw [hρ a ha x (hUD a hxa)]
    exact ⟨ha, hxa⟩
  have himg : F.image ρ = A := by
    apply Finset.Subset.antisymm
    · intro v hv
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
      exact (hρF x hx).1
    · intro a ha
      obtain ⟨x, hx, hxU⟩ := hmeet a ha
      exact Finset.mem_image.2 ⟨x, hx, hρ a ha x (hUD a hxU)⟩
  have hinj : Set.InjOn ρ F := Finset.card_image_iff.1 (by rw [himg, hAc, hFc])
  have hom : ∀ G ⊆ F, G.Nonempty → G.card ≤ 2 * n + 1 →
      ρ (selF s G) = selF s (G.image ρ) := by
    intro G hGF hG hGc
    set B := G.image ρ with hB_def
    have hBA : B ⊆ A := himg ▸ Finset.image_subset_image hGF
    have hBne : B.Nonempty := hG.image ρ
    have hBc : B.card ≤ 2 * n + 1 := Finset.card_image_le.trans hGc
    have hBmem : selF s B ∈ B := selF_mem hsm hBne hBc
    have hin : selF s G ∈ D' (selF s B) := by
      refine (hV B ⟨hBA, hBne, hBc⟩).2 G hG hGc ?_ ?_
      · intro x hx
        have hxF := hGF (Finset.mem_coe.1 hx)
        have hxB : ρ x ∈ B := Finset.mem_image_of_mem ρ (Finset.mem_coe.1 hx)
        exact mem_iUnion₂.2 ⟨ρ x, hxB,
          hUV (ρ x) B hBA hBne hBc hxB (hρF x hxF).2⟩
      · intro b hb
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hb
        exact ⟨x, hx, hUV (ρ x) B hBA hBne hBc hb (hρF x (hGF hx)).2⟩
    exact hρ _ (hBA hBmem) _ (hD'D _ hin)
  have hpair : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → ρ (selF s {x, y}) = selF s {ρ x, ρ y} := by
    intro x hx y hy hxy
    have hsub : ({x, y} : Finset X) ⊆ F :=
      Finset.insert_subset hx (Finset.singleton_subset_iff.2 hy)
    rw [hom _ hsub (Finset.insert_nonempty x {y}) (by rw [Finset.card_pair hxy]; omega),
      Finset.image_insert, Finset.image_singleton]
  have hselF : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → selF s {x, y} ∈ ({x, y} : Finset X) :=
    fun _ _ _ _ hxy => selF_pair hn hsm hxy
  have hplus : (plus (selF s) F).image ρ = plus (selF s) A := by
    rw [plus_image hinj hselF hpair, himg]
  have hkey : ρ (gfin s F) = HA := by
    rw [hHA_def, gfin, gfin, ← hplus]
    exact hom _ (Finset.filter_subset _ _) (plus_nonempty hFc hselF) (plus_card_le hFc hselF)
  have hFmem : gfin s F ∈ F := gfin_mem hn hsm hFc
  have := hUD' _ (hρF _ hFmem).2
  rw [hkey] at this
  exact hD'W this

end Finsets

section Selection

variable [TopologicalSpace X] {m : ℕ}

/-- The finite set underlying a point of `[X]^m`. -/
def toFinE (K : ExactNSubsetSpace X m) : Finset X := K.prop.1.toFinset

theorem coe_toFinE (K : ExactNSubsetSpace X m) : (↑(toFinE K) : Set X) = K.val.val :=
  K.prop.1.coe_toFinset

theorem toFinE_card (K : ExactNSubsetSpace X m) : (toFinE K).card = m := by
  have h := K.prop.2
  rw [Set.ncard_eq_toFinset_card _ K.prop.1] at h
  exact h

variable [T2Space X] [Nonempty X] [DecidableEq X] {n : ℕ}
  {s : SymmetricProductSpace X (2 * n + 1) → X}

/-- The new selection on `[X]^{2n+2}`. -/
def G (s : SymmetricProductSpace X (2 * n + 1) → X) (K : ExactNSubsetSpace X (2 * n + 2)) : X :=
  gfin s (toFinE K)

theorem G_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (K : ExactNSubsetSpace X (2 * n + 2)) :
    G s K ∈ K.val.val := by
  rw [← coe_toFinE]
  exact Finset.mem_coe.2 (gfin_mem hn hsm (toFinE_card K))

theorem continuous_G (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val) :
    Continuous (G s) := by
  classical
  refine continuous_iff_continuousAt.2 fun K => ?_
  rw [ContinuousAt, (nhds_basis_opens _).tendsto_right_iff]
  rintro W ⟨hKW, hW⟩
  obtain ⟨U, hU, h⟩ := gfin_local hn hs hsm (toFinE_card K) hW hKW
  set A := toFinE K with hA_def
  set 𝒪 : Set (VietorisHyperspace X) :=
    {F | F.val ⊆ ⋃ a ∈ A, U a} ∩ ⋂ a ∈ A, {F | (F.val ∩ U a).Nonempty} with h𝒪_def
  have h𝒪 : IsOpen 𝒪 := by
    refine IsOpen.inter ?_ (isOpen_biInter_finset fun a ha => ?_)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inl ⟨_, isOpen_biUnion fun a ha => (hU a ha).1, rfl⟩)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨_, (hU a ha).1, rfl⟩)
  have hK𝒪 : K.val ∈ 𝒪 := by
    refine ⟨fun x hx => ?_, mem_iInter₂.2 fun a ha => ?_⟩
    · have hxA : x ∈ A := by rw [← Finset.mem_coe, hA_def, coe_toFinE]; exact hx
      exact mem_iUnion₂.2 ⟨x, hxA, (hU x hxA).2⟩
    · have haK : a ∈ K.val.val := by rw [← coe_toFinE, ← hA_def]; exact ha
      exact ⟨a, haK, (hU a ha).2⟩
  refine Filter.mem_of_superset ((h𝒪.preimage continuous_subtypeVal).mem_nhds hK𝒪) ?_
  intro F hF
  obtain ⟨hFcov, hFmeet⟩ := hF
  refine h (toFinE F) (toFinE_card F) ?_ fun a ha => ?_
  · rw [coe_toFinE]; exact hFcov
  · obtain ⟨x, hxF, hxU⟩ := mem_iInter₂.1 hFmeet a ha
    exact ⟨x, by rw [← Finset.mem_coe, coe_toFinE]; exact hxF, hxU⟩

end Selection

/-- **Gutev–Nogura, Question 6, answered.** If an infinite Hausdorff space has a continuous
selection on `F_{2n+1}(X)` for some `n ≥ 2`, then it has one on `F_{2n+2}(X)`. -/
theorem proved : GutevNoguraOddSymmetricProductSelectionImpliesNextEven := by
  intro X _ n hinf hT2 hn ⟨s, hs, hsm⟩
  have : Nonempty X := hinf.nonempty
  classical
  exact TbeOp2893.proved X (2 * n + 1) hinf hT2 (by omega) ⟨s, hs, hsm⟩
    ⟨G s, continuous_G (by omega) hs hsm, G_mem (by omega) hsm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2482
