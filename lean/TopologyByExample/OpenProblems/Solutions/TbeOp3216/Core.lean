/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Supports

/-!
# Transfer of `κ`-pseudocompactness along uniform homeomorphisms of function spaces

Let `P` and `Q` be pseudocompact and let `Φ : C_p(P) ≃ C_p(Q)` be a bijection such that `Φ` and
its inverse are uniformly continuous for the uniformity of pointwise convergence. Using the finite
supports `supp Φ q ⊆ StoneCech P` of the points `q` of `StoneCech Q`, we show:

* `exists_isOpen_forall_inA_inter_nonempty`: if `supp Φ q` meets an open set `U`, then near `q`
  every member of the family `A_n` meets `U`;
* `isGδ_setOf_supp_inter_nonempty`: the points whose support meets a fixed open set form a
  `G_δ`-set;
* `exists_mem_supp_symm_and_mem_supp`: every point `x` of `StoneCech P` lies in the support of
  some point of the support of `x` with respect to `Φ.symm`;
* `gKappaMeets_of_uniform`: if every nonempty `G_κ`-subset of `StoneCech Q` meets `Q`, then every
  nonempty `G_κ`-subset of `StoneCech P` meets `P` (for infinite `κ`).

These follow M. Krupski, *On κ-pseudocompactess and uniform homeomorphisms of function spaces*,
arXiv:2211.13266 (read; a published version is listed as Results Math. 78 (2023), paper 154,
not read): Lemma 2.7, Proposition 2.8, Lemma 2.10 and the proof of Theorem 1.1. The arguments
are simplified here: the auxiliary sets `Y_n` of the paper (and its Lemma 2.2) are not used, so
the first two statements hold for every point and every `n`, and the `G_δ` description uses a
single intersection over `n`. The write-up and these simplifications are the agents'; the results
are Krupski's.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpVol4
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

variable {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
  [PseudocompactSpace P] [PseudocompactSpace Q]

/-- Krupski, Lemma 2.7 (simplified): if the support of `q` meets an open set `U`, then on a
neighbourhood `V` of `q` every member of `A_n` meets `U`. -/
theorem exists_isOpen_forall_inA_inter_nonempty (Φ : CpSpace P ≃ CpSpace Q)
    (hΦ : IsPointwiseUniformContinuous Φ) {U : Set (StoneCech P)} (hU : IsOpen U) (n : ℕ)
    {q : StoneCech Q} (hq : (supp Φ q ∩ U).Nonempty) :
    ∃ V : Set (StoneCech Q), IsOpen V ∧ q ∈ V ∧
      ∀ q' ∈ V, ∀ A, InA Φ n q' A → (A ∩ U).Nonempty := by
  obtain ⟨x₀, hx₀S, hx₀U⟩ := hq
  obtain ⟨N, hN⟩ := inAny_supp Φ hΦ q
  set S := supp Φ q
  set C : Set (StoneCech P) := (U \ (S \ {x₀}))ᶜ with hC
  have hCc : IsClosed C :=
    (hU.sdiff ((supp_finite Φ hΦ q).sdiff).isClosed).isClosed_compl
  have hx₀C : x₀ ∉ C := by simp [hC, hx₀U]
  have hnot : ¬ InA Φ (N + n) q C := fun h => hx₀C (supp_subset_of_inAny ⟨_, h⟩ hx₀S)
  simp only [InA, hCc, true_and, not_forall, not_le] at hnot
  obtain ⟨f, g, hfg, hgt⟩ := hnot
  obtain ⟨u, hu, hu0, hu1, -⟩ := exists_urysohn hCc isClosed_singleton
    (disjoint_singleton_right.2 hx₀C)
  set H : StoneCech P → ℝ := fun x => ext f x + u x * (ext g x₀ - ext f x₀) with hH
  have hHc : Continuous H := (continuous_ext f).add (hu.mul continuous_const)
  set h := ofBeta hHc
  have hext : ext h = H := ext_ofBeta hHc
  have hHC : ∀ x ∈ C, H x = ext f x := fun x hx => by simp [hH, hu0 hx]
  -- on `S`, `ext h` is close to `ext g`
  have hS : ∀ x ∈ S, |ext h x - ext g x| < 1 := by
    intro x hx
    rw [hext]
    by_cases hxx : x = x₀
    · subst hxx
      simp [hH, hu1 (mem_singleton x)]
    · have hxC : x ∈ C := by simp [hC, hx, hxx]
      rw [hHC x hxC]
      exact hfg x hxC
  have h1 := hN.2 h g hS
  have hgt' : (n : ℝ) < |ext (Φ f) q - ext (Φ h) q| := by
    have := abs_sub_le (ext (Φ f) q) (ext (Φ h) q) (ext (Φ g) q)
    push_cast at hgt
    linarith
  refine ⟨{q' | (n : ℝ) < |ext (Φ f) q' - ext (Φ h) q'|},
    isOpen_lt continuous_const ((continuous_ext _).sub (continuous_ext _)).abs, hgt', ?_⟩
  intro q' hq' A hA
  by_contra hAU
  rw [not_nonempty_iff_eq_empty] at hAU
  have hAC : A ⊆ C := fun x hx hxC => by
    have : x ∈ A ∩ U := ⟨hx, hxC.1⟩
    rw [hAU] at this
    exact this
  have := hA.2 f h (fun x hx => by rw [hext, hHC x (hAC hx)]; simp)
  exact absurd hq' (not_lt.2 this)

/-- Krupski, Proposition 2.8 (simplified): for open `U ⊆ StoneCech P`, the set of points of
`StoneCech Q` whose support meets `U` is a `G_δ`-set. -/
theorem isGδ_setOf_supp_inter_nonempty (Φ : CpSpace P ≃ CpSpace Q)
    (hΦ : IsPointwiseUniformContinuous Φ) {U : Set (StoneCech P)} (hU : IsOpen U) :
    IsGδ {q : StoneCech Q | (supp Φ q ∩ U).Nonempty} := by
  set W : ℕ → Set (StoneCech Q) := fun m => {q' | ∃ V : Set (StoneCech Q), IsOpen V ∧ q' ∈ V ∧
    ∀ q'' ∈ V, ∀ A, InA Φ m q'' A → (A ∩ U).Nonempty} with hW
  have hWo : ∀ m, IsOpen (W m) := fun m => isOpen_iff_forall_mem_open.2 fun q' ⟨V, hV, hq'V, hVA⟩ =>
    ⟨V, fun q'' hq'' => ⟨V, hV, hq'', hVA⟩, hV, hq'V⟩
  convert IsGδ.iInter_of_isOpen hWo using 1
  ext q
  simp only [mem_ofPred_eq, mem_iInter]
  refine ⟨fun hq m => exists_isOpen_forall_inA_inter_nonempty Φ hΦ hU m hq, fun hq => ?_⟩
  obtain ⟨N, hN⟩ := inAny_supp Φ hΦ q
  obtain ⟨V, -, hqV, hVA⟩ := hq N
  exact hVA q hqV _ hN

/-- Restricting the extension of `f` gives back `f`. -/
private theorem ofBeta_ext (f : CpSpace P) : ofBeta (continuous_ext f) = f :=
  Subtype.ext (funext fun x => ext_unit f x)

/-- Krupski, Lemma 2.10: every point `x` of `StoneCech P` lies in the support (for `Φ`) of some
point of its support for `Φ.symm`. -/
theorem exists_mem_supp_symm_and_mem_supp (Φ : CpSpace P ≃ CpSpace Q)
    (hΦ : IsPointwiseUniformContinuous Φ) (hΦ' : IsPointwiseUniformContinuous Φ.symm)
    (x : StoneCech P) : ∃ q ∈ supp Φ.symm x, x ∈ supp Φ q := by
  set T := supp Φ.symm x
  have hT : T.Finite := supp_finite Φ.symm hΦ' x
  obtain ⟨n', hn'⟩ := inAny_supp Φ.symm hΦ' x
  choose nq hnq using fun q => inAny_supp Φ hΦ q
  by_contra hcon
  push Not at hcon
  set F := ⋃ q ∈ T, supp Φ q
  have hF : IsClosed F := (hT.biUnion fun q _ => supp_finite Φ hΦ q).isClosed
  have hxF : x ∉ F := by simp only [F, mem_iUnion, not_exists]; exact hcon
  set M : ℕ := hT.toFinset.sup nq + 1
  have hM : ∀ q ∈ T, nq q + 1 ≤ M := fun q hq =>
    Nat.succ_le_succ (Finset.le_sup (f := nq) (hT.mem_toFinset.2 hq))
  obtain ⟨u, hu, hu0, hu1, -⟩ := exists_urysohn hF isClosed_singleton
    (disjoint_singleton_right.2 hxF)
  set c : ℝ := M * n' + 1
  have huc : Continuous fun p => c * u p := continuous_const.mul hu
  set f := ofBeta huc
  set g : CpSpace P := constCp 0
  have hf : ext f = fun p => c * u p := ext_ofBeta huc
  have hg : ext g = fun _ => 0 := ext_constCp 0
  -- `Φ f` and `Φ g` are close on `T`
  have hclose : ∀ q ∈ T, |ext (Φ f) q - ext (Φ g) q| ≤ nq q := fun q hq =>
    (hnq q).2 f g fun p hp => by
      have hpF : p ∈ F := mem_biUnion hq hp
      simp [hf, hg, hu0 hpF]
  have hMpos : (0 : ℝ) < M := by positivity
  set H : ℕ → StoneCech Q → ℝ := fun k q =>
    ext (Φ f) q + (k / M) * (ext (Φ g) q - ext (Φ f) q) with hH
  have hHc : ∀ k, Continuous (H k) := fun k =>
    (continuous_ext _).add (continuous_const.mul ((continuous_ext _).sub (continuous_ext _)))
  have hstep : ∀ k, |ext (Φ.symm (ofBeta (hHc (k + 1)))) x -
      ext (Φ.symm (ofBeta (hHc k))) x| ≤ n' := fun k =>
    hn'.2 _ _ fun q hq => by
      rw [ext_ofBeta, ext_ofBeta]
      have h1 : H (k + 1) q - H k q = (1 / M) * (ext (Φ g) q - ext (Φ f) q) := by
        simp only [hH]; push_cast; ring
      rw [h1, abs_mul, abs_of_pos (by positivity), abs_sub_comm]
      have h2 : (nq q : ℝ) + 1 ≤ M := by exact_mod_cast hM q hq
      rw [one_div, inv_mul_lt_iff₀ hMpos, mul_one]
      linarith [hclose q hq]
  have htel : ∀ k, |ext (Φ.symm (ofBeta (hHc k))) x -
      ext (Φ.symm (ofBeta (hHc 0))) x| ≤ k * n' := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := abs_sub_le (ext (Φ.symm (ofBeta (hHc (k + 1)))) x)
        (ext (Φ.symm (ofBeta (hHc k))) x) (ext (Φ.symm (ofBeta (hHc 0))) x)
      push_cast
      linarith [hstep k]
  have h0 : ofBeta (hHc 0) = Φ f := by
    rw [← ofBeta_ext (Φ f)]; congr 1; funext q; simp [hH]
  have hMk : ofBeta (hHc M) = Φ g := by
    rw [← ofBeta_ext (Φ g)]; congr 1; funext q; simp only [hH]; field_simp; ring
  have := htel M
  rw [h0, hMk, Equiv.symm_apply_apply, Equiv.symm_apply_apply, hf, hg] at this
  have hc : (0 : ℝ) < c := by simp only [c]; positivity
  simp only [hu1 (mem_singleton x), Pi.one_apply, mul_one, zero_sub, abs_neg,
    abs_of_pos hc] at this
  linarith

/-- The finite subsets of `α` number at most `max ℵ₀ #α`. -/
private theorem mk_finset_le_max (α : Type) : #(Finset α) ≤ max ℵ₀ #α := by
  classical
  refine (Cardinal.mk_le_of_surjective (f := fun l : List α => l.toFinset) fun s =>
    ⟨s.toList, Finset.toList_toFinset s⟩).trans (Cardinal.mk_list_le_max α)

/-- Krupski, proof of Theorem 1.1: if `C_p(P)` and `C_p(Q)` are uniformly homeomorphic (for the
pointwise uniformity) and every nonempty `G_κ`-subset of `StoneCech Q` meets `Q`, then every
nonempty `G_κ`-subset of `StoneCech P` meets `P`. -/
theorem gKappaMeets_of_uniform (Φ : CpSpace P ≃ CpSpace Q)
    (hΦ : IsPointwiseUniformContinuous Φ) (hΦ' : IsPointwiseUniformContinuous Φ.symm)
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hQ : GKappaMeets κ Q) : GKappaMeets κ P := by
  classical
  rintro G ⟨𝒰, h𝒰o, h𝒰κ, rfl⟩ ⟨x, hx⟩
  -- finite intersections of members of `𝒰`
  set W : Finset 𝒰 → Set (StoneCech P) := fun s => ⋂ U ∈ s, (U : Set (StoneCech P)) with hW
  have hWo : ∀ s, IsOpen (W s) := fun s =>
    isOpen_biInter_finset fun U _ => h𝒰o U U.property
  have hGW : ∀ s, ⋂₀ 𝒰 ⊆ W s := fun s p hp => mem_iInter₂.2 fun U _ => hp U U.property
  -- each preimage `K⁻¹(W s)` is a countable intersection of open sets
  have hT : ∀ s, ∃ e : ℕ → Set (StoneCech Q), (∀ k, IsOpen (e k)) ∧
      {q | (supp Φ q ∩ W s).Nonempty} = ⋂ k, e k := fun s => by
    obtain ⟨T, hTo, hTc, hTeq⟩ := isGδ_setOf_supp_inter_nonempty Φ hΦ (hWo s)
    obtain ⟨e, he⟩ := (hTc.insert univ).exists_eq_range (insert_nonempty _ _)
    refine ⟨e, fun k => ?_, ?_⟩
    · have : e k ∈ insert univ T := he ▸ mem_range_self k
      rcases this with h | h
      · rw [h]; exact isOpen_univ
      · exact hTo _ h
    · rw [hTeq, ← sInter_range, ← he, sInter_insert, univ_inter]
  choose e heo heq using hT
  set Gq := {q : StoneCech Q | (supp Φ q ∩ ⋂₀ 𝒰).Nonempty} with hGqdef
  have hGq : Gq = ⋂ s, ⋂ k, e s k := by
    ext q
    simp only [mem_iInter]
    constructor
    · intro hq s k
      have : q ∈ {q | (supp Φ q ∩ W s).Nonempty} :=
        hq.mono (inter_subset_inter_right _ (hGW s))
      rw [heq s] at this
      exact mem_iInter.1 this k
    · intro hq
      have hs : ∀ s, (supp Φ q ∩ W s).Nonempty := fun s => by
        have : q ∈ ⋂ k, e s k := mem_iInter.2 (hq s)
        rw [← heq s] at this
        exact this
      by_contra hne
      have hc : ∀ p ∈ supp Φ q, ∃ U : 𝒰, p ∉ (U : Set (StoneCech P)) := fun p hp => by
        have : p ∉ ⋂₀ 𝒰 := fun h => hne ⟨p, hp, h⟩
        simp only [mem_sInter, not_forall] at this
        obtain ⟨U, hU, hpU⟩ := this
        exact ⟨⟨U, hU⟩, hpU⟩
      choose c hc using hc
      have hfin := supp_finite Φ hΦ q
      set s : Finset 𝒰 :=
        hfin.toFinset.attach.image fun p => c p.val (hfin.mem_toFinset.1 p.property)
      obtain ⟨p, hp, hpW⟩ := hs s
      exact hc p hp (mem_iInter₂.1 hpW _ (Finset.mem_image.2
        ⟨⟨p, hfin.mem_toFinset.2 hp⟩, Finset.mem_attach _ _, rfl⟩))
  have hGqG : IsGKappa κ Gq := by
    refine ⟨range fun z : Finset 𝒰 × ℕ => e z.1 z.2, ?_, ?_, ?_⟩
    · rintro _ ⟨z, rfl⟩
      exact heo _ _
    · calc #(range fun z : Finset 𝒰 × ℕ => e z.1 z.2) ≤ #(Finset 𝒰 × ℕ) := Cardinal.mk_range_le
        _ = #(Finset 𝒰) * ℵ₀ := by simp [Cardinal.mk_prod]
        _ ≤ κ * κ := mul_le_mul' ((mk_finset_le_max _).trans (max_le hκ h𝒰κ)) hκ
        _ = κ := Cardinal.mul_eq_self hκ
    · rw [hGq, sInter_range]
      ext q
      simp only [mem_iInter, Prod.forall]
  obtain ⟨q, -, hxq⟩ := exists_mem_supp_symm_and_mem_supp Φ hΦ hΦ' x
  obtain ⟨y, p, hpS, hpG⟩ := hQ Gq hGqG ⟨q, x, hxq, hx⟩
  obtain ⟨z, rfl⟩ := supp_unit_subset Φ hΦ y hpS
  exact ⟨z, hpG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
