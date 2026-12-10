/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Countable powers of a sum that are not countably dense homogeneous

Let `L` and `M` be spaces and `P = (L ⊕ M)^ℕ`. Suppose that `L` is a nonempty `T₁` space with a
countable family of infinite sets such that every nonempty open set of `L` contains one of them,
that `P` is separable, and that every continuous map from the Cantor space `ℕ → Bool` to `L` has
countable range. Then `P` is not countably dense homogeneous
(`TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous`).

The proof builds two countable dense sets. The first, `E`, is a union of countably many images of
a countable dense subset of the Cantor space under continuous injections `c`, each of which fixes
an initial segment of coordinates and codes a Cantor point in the remaining coordinates; every
nonempty open set of `P` contains the whole range of one of these injections. The second, `D`,
meets the clopen set `W` of points whose first coordinate lies in `L` in a set on which the first
coordinate is injective. A homeomorphism `h` with `h '' E = D` pulls `W` back to a nonempty open
set, which contains the range of some `c`; the first coordinate of `h ∘ c` is then a continuous
map from the Cantor space to `L` with countable range, so by the Baire category theorem one of its
fibres has nonempty interior, and two distinct points of that interior from the dense subset are
sent to two distinct points of `D ∩ W` with the same first coordinate.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Questions 4.17 and 4.22 (read) whether
`(S ⊕ ℙ)^τ` and `(A ⊕ C)^τ` are countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`; this lemma answers
both negatively at `τ = ℵ₀`, and says nothing about uncountable `τ`. No published source
recording this answer was found. The argument was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and was checked by AI agents and by Lean; it has
not been checked by a human. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.SumPowerCdh

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems

/-- An open set of `ℕ → X` containing `z` contains, for some open `V ∋ z` and some bound `n`,
every point that agrees below `n` with a point of `V`. -/
theorem exists_cylinder {X : Type*} [TopologicalSpace X] {O : Set (ℕ → X)} (hO : IsOpen O)
    {z : ℕ → X} (hz : z ∈ O) :
    ∃ (n : ℕ) (V : Set (ℕ → X)), IsOpen V ∧ z ∈ V ∧
      ∀ w ∈ V, ∀ w' : ℕ → X, (∀ i < n, w' i = w i) → w' ∈ O := by
  obtain ⟨I, u, hu, hIO⟩ := isOpen_pi_iff.1 hO z hz
  refine ⟨I.sup id + 1, (I : Set ℕ).pi u, isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1,
    fun i hi ↦ (hu i hi).2, fun w hw w' hw' ↦ hIO fun i hi ↦ ?_⟩
  rw [hw' i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact hw i hi

/-- A sequence of infinite sets admits an injective choice of one point from each. -/
theorem exists_injective_mem {L : Type*} {B : ℕ → Set L} (hB : ∀ k, (B k).Infinite) :
    ∃ a : ℕ → L, Injective a ∧ ∀ k, a k ∈ B k := by
  classical
  choose pick hpick hnot using fun k (s : Finset L) ↦ (hB k).exists_notMem_finset s
  let F : ℕ → Finset L := fun m ↦ Nat.rec ∅ (fun k s ↦ insert (pick k s) s) m
  have key : ∀ i j, i < j → pick i (F i) ∈ F j := by
    intro i j hij
    induction j with
    | zero => omega
    | succ j ih =>
      change pick i (F i) ∈ insert (pick j (F j)) (F j)
      rcases Nat.lt_succ_iff_lt_or_eq.1 hij with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  refine ⟨fun k ↦ pick k (F k), fun i j hij ↦ ?_, fun k ↦ hpick _ _⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := key i j h
    rw [show pick i (F i) = pick j (F j) from hij] at this
    exact hnot j (F j) this
  · have := key j i h
    rw [show pick j (F j) = pick i (F i) from hij.symm] at this
    exact hnot i (F i) this

/-- **The power `(L ⊕ M)^ℕ` is not countably dense homogeneous** when `L` is a nonempty `T₁`
space with a countable family of infinite sets of which every nonempty open set contains one,
the power is separable, and every continuous map from the Cantor space to `L` has countable
range. -/
theorem not_isCountablyDenseHomogeneous {L M : Type*} [TopologicalSpace L] [TopologicalSpace M]
    [T1Space L] [Nonempty L] [SeparableSpace (ℕ → L ⊕ M)]
    {κ : Type*} [Countable κ] (B : κ → Set L) (hBi : ∀ k, (B k).Infinite)
    (hB : ∀ U : Set L, IsOpen U → U.Nonempty → ∃ k, B k ⊆ U)
    (hcount : ∀ g : (ℕ → Bool) → L, Continuous g → (range g).Countable) :
    ¬ IsCountablyDenseHomogeneous (ℕ → L ⊕ M) := by
  classical
  rintro ⟨-, hcdh⟩
  obtain ⟨k₀, -⟩ := hB univ isOpen_univ univ_nonempty
  have : Nonempty κ := ⟨k₀⟩
  obtain ⟨e, he⟩ := exists_surjective_nat κ
  obtain ⟨u₀, -, v₀, -, huv⟩ := (hBi k₀).nontrivial
  obtain ⟨t, ht⟩ := exists_dense_seq (ℕ → L ⊕ M)
  obtain ⟨a, ha_inj, ha⟩ :=
    exists_injective_mem (B := fun m ↦ B (e (Nat.unpair m).1)) fun m ↦ hBi _
  -- The set `D`.
  let d : ℕ → ℕ → L ⊕ M := fun m ↦ update (t (Nat.unpair m).2) 0 (Sum.inl (a m))
  let W : Set (ℕ → L ⊕ M) := (fun z ↦ z 0) ⁻¹' range Sum.inl
  have hWc : IsClopen W := isClopen_range_inl.preimage (continuous_apply 0)
  have hd0 : ∀ m, d m 0 = Sum.inl (a m) := fun m ↦ update_self ..
  let D := range d ∪ (range t \ W)
  have hDW : ∀ p ∈ D, p ∈ W → ∀ q ∈ D, q ∈ W → p 0 = q 0 → p = q := by
    rintro p (⟨m, rfl⟩ | ⟨-, hpW⟩) hp q (⟨m', rfl⟩ | ⟨-, hqW⟩) hq hpq
    · rw [hd0, hd0, Sum.inl.injEq] at hpq
      rw [ha_inj hpq]
    · exact absurd hq hqW
    · exact absurd hp hpW
    · exact absurd hp hpW
  have hDc : D.Countable := (countable_range d).union ((countable_range t).mono sdiff_subset)
  have hDd : Dense D := by
    refine dense_iff_inter_open.2 fun U hU ⟨z, hzU⟩ ↦ ?_
    by_cases hzW : z ∈ W
    · obtain ⟨x, hx⟩ := hzW
      let φ : L × (ℕ → L ⊕ M) → ℕ → L ⊕ M := fun q ↦ update q.2 0 (Sum.inl q.1)
      have hφ : Continuous φ := continuous_snd.update 0 (continuous_inl.comp continuous_fst)
      have hφz : φ (x, z) = z := by simp [φ, hx]
      obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hzU₂, hsub⟩ :=
        isOpen_prod_iff.1 (hU.preimage hφ) x z (by rw [mem_preimage, hφz]; exact hzU)
      obtain ⟨k, hk⟩ := hB U₁ hU₁ ⟨x, hxU₁⟩
      obtain ⟨j, hj⟩ := ht.exists_mem_open hU₂ ⟨z, hzU₂⟩
      obtain ⟨i, rfl⟩ := he k
      have hm := ha (Nat.pair i j)
      simp only [Nat.unpair_pair] at hm
      refine ⟨d (Nat.pair i j), ?_, Or.inl (mem_range_self _)⟩
      have := hsub (mk_mem_prod (hk hm) hj)
      simpa [φ, d, Nat.unpair_pair] using this
    · obtain ⟨j, hj⟩ := ht.exists_mem_open (hU.inter hWc.isClosed.isOpen_compl) ⟨z, hzU, hzW⟩
      exact ⟨t j, hj.1, Or.inr ⟨mem_range_self _, hj.2⟩⟩
  -- The set `E`.
  let c : ℕ × ℕ → (ℕ → Bool) → ℕ → L ⊕ M := fun p b k ↦
    if k < p.2 then t p.1 k else if b (k - p.2) then Sum.inl v₀ else Sum.inl u₀
  have hc : ∀ p, Continuous (c p) := fun p ↦ continuous_pi fun k ↦ by
    by_cases hk : k < p.2
    · simp only [c, hk, ↓reduceIte]
      exact continuous_const
    · simp only [c, hk, ↓reduceIte]
      exact (continuous_of_discreteTopology
        (f := fun β : Bool ↦ if β then (Sum.inl v₀ : L ⊕ M) else Sum.inl u₀)).comp
        (continuous_apply (k - p.2))
  have hc_inj : ∀ p, Injective (c p) := fun p b b' hbb' ↦ funext fun i ↦ by
    have := congrFun hbb' (i + p.2)
    simp only [c, show ¬ i + p.2 < p.2 by omega, ↓reduceIte, Nat.add_sub_cancel] at this
    cases hb : b i <;> cases hb' : b' i <;> simp only [hb, hb', Bool.false_eq_true,
      ↓reduceIte, Sum.inl.injEq] at this ⊢
    · exact (huv this).elim
    · exact (huv this.symm).elim
  have hstar : ∀ O : Set (ℕ → L ⊕ M), IsOpen O → O.Nonempty → ∃ p, range (c p) ⊆ O := by
    rintro O hO ⟨z, hz⟩
    obtain ⟨n, V, hV, hzV, hVO⟩ := exists_cylinder hO hz
    obtain ⟨j, hj⟩ := ht.exists_mem_open hV ⟨z, hzV⟩
    refine ⟨(j, n), ?_⟩
    rintro _ ⟨b, rfl⟩
    exact hVO _ hj _ fun i hi ↦ by simp [c, hi]
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense (ℕ → Bool)
  let E := ⋃ p, c p '' S
  have hEc : E.Countable := countable_iUnion fun p ↦ hSc.image _
  have hEd : Dense E := by
    refine dense_iff_inter_open.2 fun U hU hUne ↦ ?_
    obtain ⟨p, hp⟩ := hstar U hU hUne
    obtain ⟨s, hs⟩ := hSd.nonempty
    exact ⟨c p s, hp (mem_range_self _), mem_iUnion.2 ⟨p, mem_image_of_mem _ hs⟩⟩
  -- No homeomorphism carries `E` onto `D`.
  obtain ⟨h, hh⟩ := hcdh E D hEc hEd hDc hDd
  obtain ⟨p, hp⟩ := hstar (h ⁻¹' W) (hWc.isOpen.preimage h.continuous)
    ⟨h.symm (d 0), by simpa [W] using ⟨a 0, (hd0 0).symm⟩⟩
  let g : (ℕ → Bool) → L := fun b ↦ Sum.elim id (fun _ ↦ u₀) (h (c p b) 0)
  have hg : Continuous g :=
    (continuous_id.sumElim continuous_const).comp
      ((continuous_apply 0).comp (h.continuous.comp (hc p)))
  have hgW : ∀ b, h (c p b) 0 = Sum.inl (g b) := fun b ↦ by
    obtain ⟨x, hx⟩ := hp (mem_range_self b)
    simp [g, ← hx]
  have := (hcount g hg).to_subtype
  obtain ⟨⟨a₀, ha₀⟩, hG⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun q : range g ↦ g ⁻¹' {q.val}) (fun q ↦ isClosed_singleton.preimage hg)
    (eq_univ_of_forall fun b ↦ mem_iUnion.2 ⟨⟨g b, mem_range_self b⟩, rfl⟩)
  set G := interior (g ⁻¹' {a₀})
  obtain ⟨x, hxG, hxS⟩ := hSd.inter_open_nonempty G isOpen_interior hG
  have hGx : (G \ {x}).Nonempty := by
    obtain ⟨n, V, -, hxV, hVG⟩ := exists_cylinder isOpen_interior hxG
    refine ⟨update x n (!x n), hVG x hxV _ fun i hi ↦ update_of_ne hi.ne _ _, fun hx ↦ ?_⟩
    have := congrFun (mem_singleton_iff.1 hx) n
    simp at this
  obtain ⟨y, ⟨hyG, hyx⟩, hyS⟩ :=
    hSd.inter_open_nonempty _ (isOpen_interior.sdiff isClosed_singleton) hGx
  have hgx : g x = a₀ := interior_subset hxG
  have hgy : g y = a₀ := interior_subset hyG
  have hmem : ∀ b ∈ S, h (c p b) ∈ D := fun b hb ↦
    hh ▸ mem_image_of_mem _ (mem_iUnion.2 ⟨p, mem_image_of_mem _ hb⟩)
  have := hDW _ (hmem x hxS) (hp (mem_range_self x)) _ (hmem y hyS) (hp (mem_range_self y))
    (by rw [hgW, hgW, hgx, hgy])
  exact hyx (hc_inj p (h.injective this)).symm

end TopologyByExample.SumPowerCdh
