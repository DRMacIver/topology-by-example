/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SharpPrelim

/-!
# `OCA_T` implies `OCA#`

We prove `ocaSharp_of_ocat : OCAT → OCASharp`: Todorčević's open colouring axiom implies the
axiom `OCA#` of De Bondt, Farah and Vignati (in our indexing of `OCA#`, where each countable family
of open sets is indexed by `ℕ`).

The argument is that of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), Theorem 3.3, adapting an argument of Moore. Given `X` and
`V`, we colour the separable metrizable space `Y = 2^ℕ × ℕ^ℕ × X` by the open graph `K₀` of pairs
`((a, μ, x), (b, ν, y))` with `a ≠ b`, `μ (Δ a b) = ν (Δ a b)` and
`(x, y) ∈ V (Δ a b) (μ (Δ a b))`.

* An uncountable `K₀`-homogeneous set yields the second alternative of `OCA#`, the index of a
  meet `s` being read off a chosen element of the homogeneous set extending `s⌢1`.
* A countable cover by `K₀`-free sets passes to closures; the Baire category theorem in
  `2^ℕ × ℕ^ℕ`, applied to each fibre over `x ∈ X`, gives a basic cylinder in the fibre of one
  closed piece, and sorting the points `x` by the piece and the cylinder gives the first
  alternative. Placing the piece of cylinder length `m` at an index `n ≥ m` (we use
  `Nat.pair m code`) and the monotonicity of `⋃ k, V n k` in `n` replace DFV's indexing; this
  re-indexing is our own bookkeeping.

The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- The prefix of length `n` of a sequence of natural numbers. -/
def prefNat (μ : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n => μ i

/-- The open graph `K₀` on `2^ℕ × ℕ^ℕ × X` used to derive `OCA#` from `OCA_T`. -/
def sharpGraph {X : Type*} (V : ℕ → ℕ → Set (X × X)) :
    Set (((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X)) :=
  {pq | pq.1.1 ≠ pq.2.1 ∧ pq.1.2.1 (delta pq.1.1 pq.2.1) = pq.2.2.1 (delta pq.1.1 pq.2.1) ∧
    (pq.1.2.2, pq.2.2.2) ∈ V (delta pq.1.1 pq.2.1) (pq.1.2.1 (delta pq.1.1 pq.2.1))}

section Graph

variable {X : Type*} (V : ℕ → ℕ → Set (X × X))

/-- `K₀` as a union of explicitly open pieces. -/
lemma sharpGraph_eq_iUnion : sharpGraph V = ⋃ d, ⋃ k,
    ({pq : ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) |
      (∀ i < d, pq.1.1 i = pq.2.1 i) ∧ pq.1.1 d ≠ pq.2.1 d ∧ pq.1.2.1 d = k ∧
        pq.2.2.1 d = k} ∩ (fun pq => (pq.1.2.2, pq.2.2.2)) ⁻¹' V d k) := by
  ext ⟨⟨a, μ, x⟩, ⟨b, ν, y⟩⟩
  simp only [sharpGraph, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_preimage]
  constructor
  · rintro ⟨hab, hμ, hV⟩
    obtain ⟨h1, h2⟩ := delta_spec hab
    exact ⟨delta a b, μ (delta a b), ⟨h2, h1, rfl, hμ.symm⟩, hV⟩
  · rintro ⟨d, k, ⟨h2, h1, hμ, hν⟩, hV⟩
    have hd : delta a b = d := delta_eq_of h2 h1
    refine ⟨fun h => h1 (h ▸ rfl), ?_, ?_⟩
    · rw [hd, hμ, hν]
    · rw [hd, hμ]
      exact hV

/-- `K₀` is open. -/
lemma isOpen_sharpGraph [TopologicalSpace X] (hVo : ∀ j k, IsOpen (V j k)) :
    IsOpen (sharpGraph V) := by
  rw [sharpGraph_eq_iUnion]
  refine isOpen_iUnion fun d => isOpen_iUnion fun k => IsOpen.inter ?_ ?_
  · have h1 : IsOpen {pq : ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) |
        ∀ i ∈ Finset.range d, pq.1.1 i = pq.2.1 i} := by
      simp only [ofPred_forall]
      refine isOpen_biInter_finset fun i _ => ?_
      exact isOpen_setOf_of_discrete (g := fun pq :
        ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) => (pq.1.1 i, pq.2.1 i))
        (by fun_prop) (fun u => u.1 = u.2)
    have h2 := isOpen_setOf_of_discrete (g := fun pq :
        ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) =>
          (pq.1.1 d, pq.2.1 d, pq.1.2.1 d, pq.2.2.1 d))
        (by fun_prop) (fun u => u.1 ≠ u.2.1 ∧ u.2.2.1 = k ∧ u.2.2.2 = k)
    convert h1.inter h2 using 1
    ext pq
    simp
  · exact (hVo d k).preimage (by fun_prop)

/-- `K₀` is symmetric. -/
lemma sharpGraph_symm (hVs : ∀ j k x y, (x, y) ∈ V j k → (y, x) ∈ V j k) :
    ∀ p q, (p, q) ∈ sharpGraph V → (q, p) ∈ sharpGraph V := by
  rintro ⟨a, μ, x⟩ ⟨b, ν, y⟩ ⟨hab, hμ, hV⟩
  simp only at hab hμ hV
  refine ⟨Ne.symm hab, ?_, ?_⟩ <;> simp only [delta_comm b a]
  · exact hμ.symm
  · rw [← hμ]
    exact hVs _ _ _ _ hV

/-- `K₀` is irreflexive. -/
lemma sharpGraph_irrefl : ∀ p, (p, p) ∉ sharpGraph V := fun _ h => h.1 rfl

end Graph

/-- The homogeneous case of the proof of `OCA#` from `OCA_T`. -/
lemma ocaSharp_homogeneous {X : Type} {V : ℕ → ℕ → Set (X × X)}
    (hVi : ∀ j k x, (x, x) ∉ V j k) (H : Set ((ℕ → Bool) × (ℕ → ℕ) × X))
    (hHunc : ¬ H.Countable) (hH : ∀ p ∈ H, ∀ q ∈ H, p ≠ q → (p, q) ∈ sharpGraph V) :
    ∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → X) (ρ : List Bool → ℕ),
      ¬ Z.Countable ∧ InjOn f Z ∧
        ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (f a, f b) ∈ V (delta a b) (ρ (pref a (delta a b))) := by
  classical
  obtain ⟨p₀, -⟩ : H.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hHunc (h ▸ countable_empty)
  have : Nonempty ((ℕ → Bool) × (ℕ → ℕ) × X) := ⟨p₀⟩
  have hinj : InjOn Prod.fst H := by
    intro p hp q hq hpq
    by_contra hne
    exact (hH p hp q hq hne).1 hpq
  set Z : Set (ℕ → Bool) := Prod.fst '' H with hZdef
  set g : (ℕ → Bool) → (ℕ → Bool) × (ℕ → ℕ) × X := invFunOn Prod.fst H with hgdef
  have hgH : ∀ a ∈ Z, g a ∈ H := fun a ha => invFunOn_mem ha
  have hg1 : ∀ a ∈ Z, (g a).1 = a := fun a ha => invFunOn_eq ha
  have hK : ∀ u ∈ Z, ∀ v ∈ Z, u ≠ v →
      (g u).2.1 (delta u v) = (g v).2.1 (delta u v) ∧
        ((g u).2.2, (g v).2.2) ∈ V (delta u v) ((g u).2.1 (delta u v)) := by
    intro u hu v hv huv
    have hne : g u ≠ g v := fun h => huv (by rw [← hg1 u hu, ← hg1 v hv, h])
    obtain ⟨-, h1, h2⟩ := hH _ (hgH u hu) _ (hgH v hv) hne
    rw [hg1 u hu, hg1 v hv] at h1 h2
    exact ⟨h1, h2⟩
  refine ⟨Z, fun a => (g a).2.2, fun s => if h : ∃ c ∈ Z, pref c s.length = s ∧
      c s.length = true then (g h.choose).2.1 s.length else 0, ?_, ?_, ?_⟩
  · intro hZ
    exact hHunc (countable_of_injective_of_countable_image hinj hZ)
  · intro a ha b hb hab
    by_contra hne
    have h2 := (hK a ha b hb hne).2
    simp only at hab
    rw [hab] at h2
    exact hVi _ _ _ h2
  · intro a ha b hb hab
    set d := delta a b with hd
    obtain ⟨hdiff, hagree⟩ := delta_spec hab
    have hex : ∃ c ∈ Z, pref c (pref a d).length = pref a d ∧ c (pref a d).length = true := by
      rw [length_pref]
      cases hda : a d
      · refine ⟨b, hb, pref_eq_pref_iff.2 fun i hi => (hagree i hi).symm, ?_⟩
        rw [hda] at hdiff
        cases hdb : b d
        · exact absurd hdb.symm hdiff
        · rfl
      · exact ⟨a, ha, rfl, hda⟩
    beta_reduce
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    obtain ⟨hcZ, hcp, hct⟩ := hex.choose_spec
    set c := hex.choose
    rw [length_pref] at hcp hct ⊢
    have hca : ∀ i < d, c i = a i := pref_eq_pref_iff.1 hcp
    have hkey : (g c).2.1 d = (g a).2.1 d := by
      cases hda : a d
      · -- `c` and `a` first differ at `d`
        have hne : c ≠ a := fun h => by rw [h, hda] at hct; exact Bool.false_ne_true hct
        have hdc : delta c a = d := delta_eq_of hca (by rw [hct, hda]; decide)
        have := (hK c hcZ a ha hne).1
        rwa [hdc] at this
      · -- `c` and `b` first differ at `d`
        have hdb : b d = false := by
          rw [hda] at hdiff
          cases h : b d
          · rfl
          · exact absurd h.symm hdiff
        have hne : c ≠ b := fun h => by rw [h, hdb] at hct; exact Bool.false_ne_true hct
        have hdc : delta c b = d :=
          delta_eq_of (fun i hi => (hca i hi).trans (hagree i hi)) (by rw [hct, hdb]; decide)
        have h1 := (hK c hcZ b hb hne).1
        rw [hdc] at h1
        rw [h1, ← (hK a ha b hb hab).1]
    rw [hkey]
    exact (hK a ha b hb hab).2

/-- A neighbourhood of `x` in `ℕ → α`, for discrete `α`, contains all sequences agreeing with
`x` below some `m`. -/
lemma exists_cylinder_subset {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    {u : Set (ℕ → α)} {x : ℕ → α} (hu : u ∈ 𝓝 x) :
    ∃ m, ∀ y : ℕ → α, (∀ i < m, y i = x i) → y ∈ u := by
  obtain ⟨t, ⟨y, n, rfl⟩, hxt, htu⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => α)).mem_nhds_iff.1 hu
  refine ⟨n, fun z hz => htu ?_⟩
  rw [PiNat.mem_cylinder_iff_eq] at hxt
  rw [← hxt]
  exact hz

/-- Baire category in a fibre: if closed sets `D k` cover `2^ℕ × ℕ^ℕ × X`, then for each `x` some
`D k` contains a whole cylinder of the fibre over `x`. -/
lemma exists_cylinder_fibre {X : Type*} [TopologicalSpace X]
    (D : ℕ → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hDc : ∀ k, IsClosed (D k))
    (hDU : ∀ p, ∃ k, p ∈ D k) (x : X) :
    ∃ (k m : ℕ) (a : ℕ → Bool) (μ : ℕ → ℕ), ∀ (a' : ℕ → Bool) (μ' : ℕ → ℕ),
      (∀ i < m, a' i = a i) → (∀ i < m, μ' i = μ i) → (a', μ', x) ∈ D k := by
  have hc : ∀ k, IsClosed ((fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k) :=
    fun k => (hDc k).preimage (by fun_prop)
  have hU : ⋃ k, (fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k = univ :=
    eq_univ_of_forall fun w => mem_iUnion.2 (hDU _)
  obtain ⟨k, ⟨a₀, μ₀⟩, hw⟩ := nonempty_interior_of_iUnion_of_closed hc hU
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (isOpen_interior.mem_nhds hw)
  obtain ⟨m₁, hm₁⟩ := exists_cylinder_subset hu
  obtain ⟨m₂, hm₂⟩ := exists_cylinder_subset hv
  refine ⟨k, max m₁ m₂, a₀, μ₀, fun a' μ' ha hμ => ?_⟩
  exact interior_subset (s := (fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k)
    (huv (show (a', μ') ∈ u ×ˢ v from ⟨hm₁ a' fun i hi => ha i (lt_max_of_lt_left hi),
      hm₂ μ' fun i hi => hμ i (lt_max_of_lt_right hi)⟩))

/-- The covering case of the proof of `OCA#` from `OCA_T`. -/
lemma ocaSharp_cover {X : Type} [TopologicalSpace X] {V : ℕ → ℕ → Set (X × X)}
    (hVo : ∀ j k, IsOpen (V j k))
    (hmono : ∀ m n, m ≤ n → ∀ x y k, (x, y) ∈ V n k → ∃ k', (x, y) ∈ V m k')
    (C : ℕ → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hCU : ⋃ n, C n = univ)
    (hCfree : ∀ n, ∀ p ∈ C n, ∀ q ∈ C n, (p, q) ∉ sharpGraph V) :
    ∃ C' : ℕ → Set X, (⋃ n, C' n) = univ ∧
      ∀ n, ∀ x ∈ C' n, ∀ y ∈ C' n, ∀ k, (x, y) ∉ V n k := by
  classical
  have hDfree : ∀ n, ∀ p ∈ closure (C n), ∀ q ∈ closure (C n), (p, q) ∉ sharpGraph V := by
    intro n p hp q hq hpq
    have hdis : Disjoint (sharpGraph V) (C n ×ˢ C n) := by
      rw [Set.disjoint_left]
      rintro ⟨p', q'⟩ h ⟨hp', hq'⟩
      exact hCfree n p' hp' q' hq' h
    have := hdis.closure_right (isOpen_sharpGraph V hVo)
    rw [closure_prod_eq] at this
    exact Set.disjoint_left.1 this hpq ⟨hp, hq⟩
  have hfib := fun x => exists_cylinder_fibre (fun n => closure (C n))
    (fun _ => isClosed_closure) (fun p => by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hCU ▸ mem_univ p)
      exact ⟨n, subset_closure hn⟩) x
  choose kx mx ax μx hx using hfib
  let key : X → ℕ × ℕ × List Bool × List ℕ :=
    fun x => (kx x, mx x, pref (ax x) (mx x), prefNat (μx x) (mx x))
  refine ⟨fun n => {x | Nat.pair (mx x) (Encodable.encode (key x)) = n}, ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨_, rfl⟩
  · rintro n x rfl y hy k hxy
    simp only [mem_ofPred_eq] at hy
    obtain ⟨-, henc⟩ := Nat.pair_eq_pair.1 hy
    have hkey : key y = key x := Encodable.encode_injective henc
    simp only [key, Prod.mk.injEq] at hkey
    obtain ⟨hk, hm, ha, hμ⟩ := hkey
    rw [hm] at ha hμ
    have ha' : ∀ i < mx x, ax y i = ax x i := pref_eq_pref_iff.1 ha
    have hμ' : ∀ i < mx x, μx y i = μx x i := ofFn_eq_ofFn_iff.1 hμ
    obtain ⟨k', hk'⟩ := hmono (mx x) _ (Nat.left_le_pair _ _) x y k hxy
    set m := mx x with hmdef
    let a' : ℕ → Bool := fun i => if i < m then ax x i else false
    let b' : ℕ → Bool := fun i => if i < m then ax x i else true
    let μ' : ℕ → ℕ := fun i => if i < m then μx x i else k'
    have h1 : (a', μ', x) ∈ closure (C (kx x)) :=
      hx x a' μ' (fun i hi => by simp [a', hmdef, hi]) (fun i hi => by simp [μ', hmdef, hi])
    have h2 : (b', μ', y) ∈ closure (C (kx x)) := by
      have := hx y b' μ'
      rw [hm, hk] at this
      exact this (fun i hi => by simp [b', hi, ha' i hi])
        (fun i hi => by simp [μ', hi, hμ' i hi])
    have hd : delta a' b' = m :=
      delta_eq_of (fun i hi => by simp [a', b', hi]) (by simp [a', b'])
    refine hDfree (kx x) _ h1 _ h2 ?_
    simp only [sharpGraph, mem_ofPred_eq]
    rw [hd]
    refine ⟨fun h => ?_, by trivial, ?_⟩
    · have := congrFun h m
      simp [a', b'] at this
    · simpa [μ'] using hk'

/-- **`OCA_T` implies `OCA#`** (De Bondt–Farah–Vignati, Theorem 3.3). -/
theorem ocaSharp_of_ocat : OCAT → OCASharp := by
  intro hT X _ hsep hmet V hVo hVs hVi hVd
  have hmono : ∀ m n, m ≤ n → ∀ x y k, (x, y) ∈ V n k → ∃ k', (x, y) ∈ V m k' := by
    intro m n hmn
    induction hmn with
    | refl => exact fun x y k h => ⟨k, h⟩
    | step _ ih =>
      intro x y k h
      obtain ⟨k', hk'⟩ := mem_iUnion.1 (hVd _ (mem_iUnion.2 ⟨k, h⟩))
      exact ih x y k' hk'
  rcases hT ((ℕ → Bool) × (ℕ → ℕ) × X) inferInstance inferInstance (sharpGraph V)
      (isOpen_sharpGraph V hVo) (sharpGraph_symm V hVs) (sharpGraph_irrefl V) with
    ⟨C, hCU, hCfree⟩ | ⟨H, hHunc, hH⟩
  · exact Or.inl (ocaSharp_cover hVo hmono C hCU hCfree)
  · exact Or.inr (ocaSharp_homogeneous hVi H hHunc hH)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
