/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.UnionH1

/-!
# From σ-continuous to continuous liftings, part 2: one step of the recursion

Fix a lifted endomorphism `Φ` of `P(ℕ)/Fin`, pairwise disjoint sets `A n` none of which carries
a continuous lifting of `Φ`, and continuous functions `F n : P(ℕ) → P(ℕ)`. This file proves the
step of the recursion of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (preprint), Appendix A (proof of Proposition A.2), which
builds `a n ⊆ A n` such that no `F n` lifts `Φ` at `⋃ n, a n`.

* `UnionH.exists_good_point`: if `R` is relatively comeagre in a piece of `P(A' ∪ C')` (with `A'`,
  `C'` disjoint and `A' ∉ Jcont Φ`) and `G` is continuous, some `a` in the `A'`-trace of the piece
  has a non-meagre set of `z` in the `C'`-trace with `a ∪ z ∈ R` and `G (a ∪ z) ≠* Φ a`. This
  combines the light Kuratowski–Ulam theorem with Lemma A.3′ (`UnionH.mem_Jcont_of_sections`).
* `UnionH.Inv` is the state after `n` steps: the union `p` of the chosen `a j` (`j < n`), and a
  nonempty piece `Cyl (Hi A n) d t` of `P(⋃ j ≥ n, A j)` in which the continuations `b` with
  `F j (p ∪ b) ∩ Φ (A j) ≠* Φ (p ∩ A j)` for all `j < n` are relatively comeagre, and every
  member `b` of which already satisfies the first `n` of the open conditions making up these
  `G_δ` requirements.
* `UnionH.step`: each state extends to a state at stage `n + 1` whose set of completions
  `p ∪ b` is contained in the previous one.

The explicit bookkeeping (the state `Inv`, the shrinking of the piece around a good point so that
finitely many open conditions are forced, and the nesting of the sets of completions) is our own
arrangement of the limit argument of De Bondt–Farah–Vignati; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-! ### The generic step -/

/-- **Choice of the next piece.** Let `A'`, `C'` be disjoint with `A' ∉ Jcont Φ`, let `R` be
relatively comeagre in the piece `Cyl (A' ∪ C') d t` (`d` finite), and let `G` be continuous.
Then some `a` in the trace `Cyl A' d (t ∩ A')` has a non-meagre set of `z` in the trace
`Cyl C' d (t ∩ C')` with `a ∪ z ∈ R` and `G (a ∪ z) ≠* Φ a`. -/
theorem exists_good_point {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A' C' d t : Set ℕ}
    (hdisj : Disjoint A' C') (hA' : A' ∉ Jcont Φ) (hd : d.Finite) (ht : t ∩ d ⊆ A' ∪ C')
    {R : Set (Set ℕ)} (hR : RelComeager (Cyl (A' ∪ C') d t) R) {G : Set ℕ → Set ℕ}
    (hG : Continuous G) :
    ∃ a ∈ Cyl A' d (t ∩ A'),
      ¬ RelMeagre (Cyl C' d (t ∩ C')) {z | a ∪ z ∈ R ∧ ¬ G (a ∪ z) =* Φ a} := by
  have hQ : unionHomeo hdisj ht ⁻¹' {w | w.val ∈ R} ∈
      residual (Cyl A' d (t ∩ A') × Cyl C' d (t ∩ C')) :=
    preimage_mem_residual_homeomorph _ hR
  have hT := residual_sections_of_mem_residual hQ
  have : Nonempty (Cyl C' d (t ∩ C')) :=
    ⟨⟨_, inter_mem_Cyl (A := C') (d := d) (t := t ∩ C')
      fun _ h => (h : _ ∈ (t ∩ C') ∩ d).1.2⟩⟩
  have hnot : ¬ RelComeager (Cyl A' d (t ∩ A'))
      {a | {z : Cyl C' d (t ∩ C') | G (a ∪ z.val) =* Φ a} ∈ residual (Cyl C' d (t ∩ C'))} :=
    fun h => hA' (mem_Jcont_of_sections hΦ hd (fun _ h' => (h' : _ ∈ (t ∩ A') ∩ d).1.2)
      (H := fun q : Set ℕ × Cyl C' d (t ∩ C') => G (q.1 ∪ q.2.val))
      (hG.comp (continuous_union.comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))) h)
  obtain ⟨x, hxT, hxT'⟩ : ∃ x : Cyl A' d (t ∩ A'),
      {z : Cyl C' d (t ∩ C') | (x, z) ∈ unionHomeo hdisj ht ⁻¹' {w | w.val ∈ R}} ∈
        residual (Cyl C' d (t ∩ C')) ∧
      ¬ {z : Cyl C' d (t ∩ C') | G (x.val ∪ z.val) =* Φ x.val} ∈
        residual (Cyl C' d (t ∩ C')) := by
    by_contra! h
    exact hnot (mem_of_superset hT h)
  refine ⟨x.val, x.property, fun hM => hxT' ?_⟩
  filter_upwards [hM, hxT] with z hz1 hz2
  by_contra hne
  exact hz1 ⟨hz2, hne⟩

/-! ### The state of the recursion -/

section Recursion

variable (Φ : Set ℕ → Set ℕ) (A : ℕ → Set ℕ) (F : ℕ → Set ℕ → Set ℕ)

/-- The union of the pieces `A j` with `j < n`. -/
def Lo (n : ℕ) : Set ℕ := {m | ∃ j < n, m ∈ A j}

/-- The union of the pieces `A j` with `n ≤ j`. -/
def Hi (n : ℕ) : Set ℕ := {m | ∃ j, n ≤ j ∧ m ∈ A j}

/-- The requirement at index `j`: `F j y ∩ Φ (A j)` is not almost equal to `c`. -/
def NotAE (j : ℕ) (c : Set ℕ) : Set (Set ℕ) := {y | ¬ F j y ∩ Φ (A j) =* c}

/-- The open approximations of `NotAE`: `F j y ∩ Φ (A j)` and `c` differ beyond `k`. -/
def Oset (j : ℕ) (c : Set ℕ) (k : ℕ) : Set (Set ℕ) :=
  {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (F j y ∩ Φ (A j)) c}

/-- The good continuations at stage `n` of the partial choice `p`. -/
def Rset (n : ℕ) (p : Set ℕ) : Set (Set ℕ) :=
  {b | ∀ j < n, p ∪ b ∈ NotAE Φ A F j (Φ (p ∩ A j))}

/-- The completions `p ∪ b` of a partial choice `p` by members `b` of the piece. -/
def Lset (n : ℕ) (p d t : Set ℕ) : Set (Set ℕ) := (fun b => p ∪ b) '' Cyl (Hi A n) d t

/-- The state of the recursion after `n` steps: the partial choice `p ⊆ ⋃ j < n, A j` and a
nonempty piece `Cyl (Hi A n) d t` with finite window, in which the good continuations are
relatively comeagre and every member satisfies the first `n` open conditions. -/
structure Inv (n : ℕ) (p d t : Set ℕ) : Prop where
  sub : p ⊆ Lo A n
  fin : d.Finite
  nonempty : t ∩ d ⊆ Hi A n
  comeager : RelComeager (Cyl (Hi A n) d t) (Rset Φ A F n p)
  forced : ∀ b ∈ Cyl (Hi A n) d t, ∀ j < n, ∀ k < n, p ∪ b ∈ Oset Φ A F j (Φ (p ∩ A j)) k

variable {Φ A F}

/-- The pieces from `n` on are the piece `A n` and the pieces from `n + 1` on. -/
lemma Hi_succ (n : ℕ) : Hi A n = A n ∪ Hi A (n + 1) := by
  ext m
  constructor
  · rintro ⟨j, hj, hm⟩
    rcases hj.eq_or_lt with rfl | hj
    · exact Or.inl hm
    · exact Or.inr ⟨j, hj, hm⟩
  · rintro (hm | ⟨j, hj, hm⟩)
    · exact ⟨n, le_rfl, hm⟩
    · exact ⟨j, by omega, hm⟩

/-- Distinct pieces of a pairwise disjoint family share no point. -/
lemma disjoint_of_ne (hdisj : Pairwise (Disjoint on A)) {i j : ℕ} (hij : i ≠ j) {m : ℕ}
    (hi : m ∈ A i) (hj : m ∈ A j) : False :=
  Set.disjoint_left.1 (hdisj hij) hi hj

/-- The piece `A n` is disjoint from the pieces from `n + 1` on. -/
lemma disjoint_A_Hi (hdisj : Pairwise (Disjoint on A)) (n : ℕ) : Disjoint (A n) (Hi A (n + 1)) :=
  Set.disjoint_left.2 fun _ hm ⟨_, hj, hm'⟩ => disjoint_of_ne hdisj (by omega) hm hm'

/-- A subset of the pieces from `n` on misses every piece `A j` with `j < n`. -/
lemma Hi_inter_A {n j : ℕ} (hdisj : Pairwise (Disjoint on A)) (hj : j < n) {b : Set ℕ}
    (hb : b ⊆ Hi A n) : b ∩ A j = ∅ := by
  ext m
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hmb hmj
  obtain ⟨i, hi, hmi⟩ := hb hmb
  exact disjoint_of_ne hdisj (by omega) hmi hmj

/-- A subset of the pieces before `n` misses the piece `A n`. -/
lemma Lo_inter_A {n : ℕ} (hdisj : Pairwise (Disjoint on A)) {p : Set ℕ} (hp : p ⊆ Lo A n) :
    p ∩ A n = ∅ := by
  ext m
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hmp hmn
  obtain ⟨i, hi, hmi⟩ := hp hmp
  exact disjoint_of_ne hdisj (by omega) hmi hmn

/-- Each requirement `NotAE` implies each of its open approximations. -/
lemma notAE_subset_oset (j : ℕ) (c : Set ℕ) (k : ℕ) : NotAE Φ A F j c ⊆ Oset Φ A F j c k :=
  fun _ hy => not_almostEq_iff.1 hy k

/-- The approximations `Oset` are open when the `F j` are continuous. -/
lemma isOpen_oset (hF : ∀ k, Continuous (F k)) (j : ℕ) (c : Set ℕ) (k : ℕ) :
    IsOpen (Oset Φ A F j c k) :=
  isOpen_disagree_beyond ((continuous_inter_const _).comp (hF j)) c k

/-- Adding a fixed set is continuous. -/
lemma continuous_union_left (p : Set ℕ) : Continuous fun y : Set ℕ => p ∪ y :=
  continuous_union.comp (continuous_const.prodMk continuous_id)

/-- The initial state. -/
lemma inv_zero : Inv Φ A F 0 ∅ ∅ ∅ where
  sub := empty_subset _
  fin := finite_empty
  nonempty := by simp
  comeager := univ_mem' fun _ j hj => absurd hj (Nat.not_lt_zero j)
  forced _ _ j hj := absurd hj (Nat.not_lt_zero j)

/-- **One step of the recursion.** If `A n ∉ Jcont Φ`, every state at stage `n` extends to a
state at stage `n + 1` whose completions are among the completions of the old one. -/
theorem step (hΦ : LiftedHom Φ) (hdisj : Pairwise (Disjoint on A))
    (hF : ∀ k, Continuous (F k)) {n : ℕ} (hbad : A n ∉ Jcont Φ) {p d t : Set ℕ}
    (h : Inv Φ A F n p d t) :
    ∃ p' d' t', Inv Φ A F (n + 1) p' d' t' ∧ Lset A (n + 1) p' d' t' ⊆ Lset A n p d t := by
  have hsplit := Hi_succ (A := A) n
  have ht : t ∩ d ⊆ A n ∪ Hi A (n + 1) := hsplit ▸ h.nonempty
  have hR : RelComeager (Cyl (A n ∪ Hi A (n + 1)) d t) (Rset Φ A F n p) :=
    hsplit ▸ h.comeager
  obtain ⟨a, ha, hM⟩ := exists_good_point hΦ (disjoint_A_Hi hdisj n) hbad h.fin ht hR
    (G := fun y => F n (p ∪ y) ∩ Φ (A n))
    ((continuous_inter_const _).comp ((hF n).comp (continuous_union_left p)))
  have haA : a ⊆ A n := ha.1
  have hpa_lt : ∀ j < n, (p ∪ a) ∩ A j = p ∩ A j := by
    intro j hj
    rw [union_inter_distrib_right, Hi_inter_A (n := j + 1) hdisj (Nat.lt_succ_self j)
      (fun m hm => ⟨n, by omega, haA hm⟩), union_empty]
  have hpa_n : (p ∪ a) ∩ A n = a := by
    rw [union_inter_distrib_right, Lo_inter_A hdisj h.sub, empty_union, inter_eq_left.2 haA]
  have hsubR : {z | a ∪ z ∈ Rset Φ A F n p ∧ ¬ (fun y => F n (p ∪ y) ∩ Φ (A n)) (a ∪ z) =* Φ a} ⊆
      Rset Φ A F (n + 1) (p ∪ a) := by
    rintro z ⟨hz1, hz2⟩ j hj
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
    · rw [hpa_lt j hj, union_assoc]
      exact hz1 j hj
    · rw [hpa_n]
      change ¬ F j (p ∪ a ∪ z) ∩ Φ (A j) =* Φ a
      rwa [union_assoc]
  have hnm : ¬ RelMeagre (Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1))) (Rset Φ A F (n + 1) (p ∪ a)) :=
    fun h' => hM (h'.mono fun z hz => hsubR hz)
  have hBM : BaireMeasurableSet
      {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) | z.val ∈ Rset Φ A F (n + 1) (p ∪ a)} := by
    have : {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) | z.val ∈ Rset Φ A F (n + 1) (p ∪ a)} =
        ⋂ j ∈ Iio (n + 1), {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) |
          F j (p ∪ a ∪ z.val) ∩ Φ (A j) =* Φ ((p ∪ a) ∩ A j)}ᶜ := by
      ext z
      simp [Rset, NotAE]
    rw [this]
    refine BaireMeasurableSet.biInter (to_countable _) fun j _ => BaireMeasurableSet.compl ?_
    exact baireMeasurableSet_almostEq ((continuous_inter_const _).comp ((hF j).comp
      ((continuous_union_left _).comp continuous_subtypeVal))) continuous_const
  obtain ⟨d1, t1, -, hd1, hsub1, hne1, hR1⟩ := exists_relComeager_subCyl h.fin hBM hnm
  obtain ⟨b, hb1, hbR⟩ := exists_mem_of_relComeager hne1 hR1
  set O : Set (Set ℕ) := ⋂ j ∈ Iio (n + 1), ⋂ k ∈ Iio (n + 1),
    (fun y => p ∪ a ∪ y) ⁻¹' Oset Φ A F j (Φ ((p ∪ a) ∩ A j)) k with hOdef
  have hO : IsOpen O := (finite_Iio _).isOpen_biInter fun j _ =>
    (finite_Iio _).isOpen_biInter fun k _ =>
      (isOpen_oset hF j _ k).preimage (continuous_union_left _)
  have hbO : b ∈ O := by
    simp only [hOdef, mem_iInter₂, mem_preimage, mem_Iio]
    exact fun j hj k _ => notAE_subset_oset j _ k (hbR j hj)
  obtain ⟨m, hm⟩ := exists_cyl_subset hO hbO
  have hsub2 : Cyl (Hi A (n + 1)) (d1 ∪ Iio m) b ⊆ Cyl (Hi A (n + 1)) d1 t1 := by
    rintro X ⟨hXC, hX⟩
    refine ⟨hXC, ?_⟩
    rw [← hb1.2]
    ext k
    have := Set.ext_iff.1 hX k
    simp only [mem_inter_iff, mem_union] at this ⊢
    tauto
  have hcyl : ∀ z ∈ Cyl (Hi A (n + 1)) (d1 ∪ Iio m) b, z ∈ cyl (Iio m) b := by
    rintro z ⟨-, hz⟩
    refine mem_cyl_iff.2 fun k hk => ?_
    have := Set.ext_iff.1 hz k
    simp only [mem_inter_iff, mem_union] at this
    tauto
  refine ⟨p ∪ a, d1 ∪ Iio m, b, ⟨?_, hd1.union (finite_Iio m), ?_, ?_, ?_⟩, ?_⟩
  · refine union_subset (h.sub.trans fun x ⟨j, hj, hx⟩ => ⟨j, by omega, hx⟩) ?_
    exact fun x hx => ⟨n, Nat.lt_succ_self n, haA hx⟩
  · exact inter_subset_left.trans hb1.1
  · exact relComeager_of_subset (hd1.union (finite_Iio m)) hsub2 hR1
  · intro z hz j hj k hk
    have := hm (hcyl z hz)
    simp only [hOdef, mem_iInter₂, mem_preimage, mem_Iio] at this
    exact this j hj k hk
  · rintro _ ⟨z, hz, rfl⟩
    refine ⟨a ∪ z, ?_, by simp only [union_assoc]⟩
    have := union_mem_Cyl ht ha (hsub1 (hsub2 hz))
    rwa [← hsplit] at this

end Recursion

end UnionH

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
