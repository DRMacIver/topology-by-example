/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch09.I9_0

/-!
# Halbeisen 22.4: the pseudo-intersection number is at most the covering number of the meagre sets

The item has one claim: the pseudo-intersection number `𝔭` is at most `cov(𝓜)`, the least number of
meagre subsets of the Baire space that cover it. The statement uses the glossary's `pseudoIntersectionNumber`
(Chapter 9) and `covMeagre` (Chapter 22, with the bridge `covMeagre_eq_meagreSets` to the book's form),
and it is stated as the book states it, with no hypothesis added.

The proof follows the book. A covering family of meagre sets of size below `𝔭` yields a family of fewer
than `𝔭` open dense sets whose intersection avoids the cover. Any such family below `𝔭` has nonempty
intersection: each finite sequence `s` gets a pseudo-intersection `x_s` of the sets that the open dense
sets pick out below `s` (the sets are coded by natural numbers through a fixed bijection of the finite
sequences), a single function dominates the finite bounds that these pseudo-intersections need, and the
open dense sets built from `x_s` and the dominating function are dense by the Baire category theorem.
The domination step is proved directly from the pseudo-intersection number, as a lemma of its own.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set Cardinal

/-! ### Coding finite sequences and the sets `Z_s(D)` -/

/-- A fixed bijection between finite sequences of natural numbers and natural numbers. -/
private def nu : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)

/-- For a finite sequence `s` and a set `D` of functions, the codes of the finite sequences `t` extending
`s` whose basic open set lies inside `D`. -/
private def Zset (s : List ℕ) (D : Set (ℕ → ℕ)) : Set ℕ :=
  {m | ∃ t : List ℕ, nu t = m ∧ s <+: t ∧ baireBasicOpen t ⊆ D}

private lemma Zset_mono {s : List ℕ} {D D' : Set (ℕ → ℕ)} (h : D ⊆ D') : Zset s D ⊆ Zset s D' := by
  rintro m ⟨t, ht, hst, hsub⟩
  exact ⟨t, ht, hst, hsub.trans h⟩

private lemma basic_nonempty (s : List ℕ) : (baireBasicOpen s).Nonempty :=
  ⟨fun i => s.getD i 0, fun _ _ => rfl⟩

/-- A function in the basic open set of a finite sequence `u` has the initial segment `u` of every
longer initial segment of itself. -/
private lemma prefix_of_mem {u : List ℕ} {x : ℕ → ℕ} (h : x ∈ baireBasicOpen u) (M : ℕ)
    (hM : u.length ≤ M) : u <+: (List.range M).map x := by
  have hx : ∀ i, i < u.length → x i = u.getD i 0 := fun i hi => h i hi
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp only [List.length_take, List.length_map, List.length_range]
    omega
  · intro i h1 h2
    simp only [List.getElem_take, List.getElem_map, List.getElem_range]
    rw [hx i h1, List.getD_eq_getElem _ _ h1]

/-- The set `Z_s(D)` is infinite when `D` is open dense. -/
private lemma Zset_infinite (s : List ℕ) {D : Set (ℕ → ℕ)} (hD : IsOpen D) (hd : Dense D) :
    (Zset s D).Infinite := by
  obtain ⟨x, hxD, hxs⟩ := hd.exists_mem_open (isOpen_baireBasicOpen s) (basic_nonempty s)
  obtain ⟨𝒮, h𝒮⟩ := (isBaireOpen_iff_isOpen D).2 hD
  rw [h𝒮] at hxD
  obtain ⟨u, hu𝒮, hxu⟩ := Set.mem_iUnion₂.1 hxD
  have huD : baireBasicOpen u ⊆ D := by
    rw [h𝒮]
    exact fun y hy => Set.mem_iUnion₂.2 ⟨u, hu𝒮, hy⟩
  obtain ⟨M0, hM0u, hM0s⟩ : ∃ M0 : ℕ, u.length ≤ M0 ∧ s.length ≤ M0 :=
    ⟨max u.length s.length, le_max_left _ _, le_max_right _ _⟩
  let T : ℕ → List ℕ := fun k => (List.range (M0 + k)).map x
  have hTlen : ∀ k, (T k).length = M0 + k := fun k => by simp [T]
  refine Set.infinite_of_injective_forall_mem (f := fun k => nu (T k)) ?_ ?_
  · intro a b hab
    have h1 : T a = T b := nu.injective hab
    have h2 := congrArg List.length h1
    rw [hTlen, hTlen] at h2
    omega
  · intro k
    refine ⟨T k, rfl, prefix_of_mem hxs _ (by omega), ?_⟩
    exact (baireBasicOpen_subset_of_prefix (prefix_of_mem hxu _ (by omega))).trans huD

/-! ### Domination from the pseudo-intersection number -/

private lemma aleph0_lt_pseudo : ℵ₀ < pseudoIntersectionNumber :=
  lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one aleph_one_le_pseudoIntersectionNumber

/-- Any family of functions of size below `𝔭` is eventually dominated by a single function. -/
private lemma exists_dominating {G : Set (ℕ → ℕ)} (hG : #G < pseudoIntersectionNumber) :
    ∃ f : ℕ → ℕ, ∀ g ∈ G, EventuallyLT g f := by
  classical
  let col : ℕ → ℕ := fun x => (Nat.unpair x).1
  let val : ℕ → ℕ := fun x => (Nat.unpair x).2
  let gs : (ℕ → ℕ) → ℕ → ℕ := fun g k => (Finset.range (k + 1)).sup g
  let A : (ℕ → ℕ) → Set ℕ := fun g => {x | gs g (col x) < val x}
  let C : ℕ → Set ℕ := fun j => {x | j ≤ col x}
  let F : Set (Set ℕ) := (fun g => A g) '' G ∪ Set.range C
  let Q : Set ℕ → Prop := fun S =>
    ∃ J : ℕ, ∃ K : ℕ → ℕ, ∀ n, J ≤ n → ∀ m, K n < m → Nat.pair n m ∈ S
  have hcol : ∀ n m, col (Nat.pair n m) = n := fun n m => by simp [col]
  have hval : ∀ n m, val (Nat.pair n m) = m := fun n m => by simp [val]
  have Q_A : ∀ g, Q (A g) := fun g => ⟨0, gs g, fun n _ m hm => by
    show gs g (col (Nat.pair n m)) < val (Nat.pair n m)
    rw [hcol, hval]
    exact hm⟩
  have Q_C : ∀ j, Q (C j) := fun j => ⟨j, fun _ => 0, fun n hn m _ => by
    show j ≤ col (Nat.pair n m)
    rw [hcol]
    exact hn⟩
  have Q_univ : Q univ := ⟨0, fun _ => 0, fun _ _ _ _ => trivial⟩
  have Q_inter : ∀ S T, Q S → Q T → Q (S ∩ T) := by
    rintro S T ⟨J1, K1, h1⟩ ⟨J2, K2, h2⟩
    refine ⟨max J1 J2, fun n => max (K1 n) (K2 n), fun n hn m hm => ⟨?_, ?_⟩⟩
    · exact h1 n (le_trans (le_max_left _ _) hn) m (lt_of_le_of_lt (le_max_left _ _) hm)
    · exact h2 n (le_trans (le_max_right _ _) hn) m (lt_of_le_of_lt (le_max_right _ _) hm)
  have Qmem : ∀ x ∈ F, Q x := by
    rintro x (⟨g, -, rfl⟩ | ⟨j, rfl⟩)
    · exact Q_A g
    · exact Q_C j
  have Q_fin : ∀ H : Finset (Set ℕ), (↑H : Set (Set ℕ)) ⊆ F → Q (⋂ x ∈ H, x) := by
    intro H
    induction H using Finset.induction_on with
    | empty => intro _; simpa using Q_univ
    | insert a H ha ih =>
      intro hH
      have haF : a ∈ F := hH (by simp)
      have hHF : (↑H : Set (Set ℕ)) ⊆ F := fun y hy => hH (by simp [hy])
      rw [Finset.set_biInter_insert]
      exact Q_inter _ _ (Qmem a haF) (ih hHF)
  have Q_inf : ∀ S, Q S → S.Infinite := by
    rintro S ⟨J, K, h⟩
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ => Nat.pair (n + J) (K (n + J) + 1)) ?_ ?_
    · intro a b hab
      dsimp only at hab
      have := (Nat.pair_eq_pair.1 hab).1
      omega
    · intro n
      exact h (n + J) (by omega) _ (by omega)
  have hsfip : HasSFIP F := fun H hH => Q_inf _ (Q_fin H hH)
  have hFsub : F ⊆ infSubsets (Set.univ : Set ℕ) := fun x hx =>
    (mem_infSubsets_nat _ _).2 ⟨subset_univ _, Q_inf x (Qmem x hx)⟩
  have hFcard : #F < pseudoIntersectionNumber := by
    have h1 : #F ≤ #((fun g => A g) '' G) + #(Set.range C) := Cardinal.mk_union_le _ _
    have h2 : #((fun g => A g) '' G) ≤ #G := Cardinal.mk_image_le
    have h3 : #(Set.range C) ≤ ℵ₀ := Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_nat)
    have h4 : #G + ℵ₀ < pseudoIntersectionNumber :=
      Cardinal.add_lt_of_lt aleph0_lt_pseudo.le hG aleph0_lt_pseudo
    exact lt_of_le_of_lt (h1.trans (add_le_add h2 h3)) h4
  have hPI : HasPseudoIntersection F := by
    by_contra hnp
    exact absurd (pseudoIntersectionNumber_le_of_witness hFsub hsfip hnp) (not_le.2 hFcard)
  obtain ⟨X, hXinf, hXsub⟩ := hPI
  have hcolX : ∀ n, ∃ x ∈ X, n ≤ col x := by
    intro n
    by_contra hno
    push Not at hno
    have hfin : (X \ C n).Finite := hXsub _ (Or.inr ⟨n, rfl⟩)
    apply hXinf
    refine hfin.subset ?_
    intro x hx
    refine ⟨hx, ?_⟩
    intro hC
    exact absurd (hC : n ≤ col x) (not_le.2 (hno x hx))
  choose sel hselX hseln using hcolX
  refine ⟨fun n => val (sel n), fun g hg => ?_⟩
  have hAF : A g ∈ F := Or.inl ⟨g, hg, rfl⟩
  have hfin : (X \ A g).Finite := hXsub _ hAF
  obtain ⟨M, hM⟩ := (hfin.image col).bddAbove
  refine ⟨M + 1, fun n hn => ?_⟩
  have hmem : sel n ∈ A g := by
    by_contra hnot
    have hle : col (sel n) ≤ M := hM (Set.mem_image_of_mem col ⟨hselX n, hnot⟩)
    have := hseln n
    omega
  have h3 : gs g (col (sel n)) < val (sel n) := hmem
  have h1 : g n ≤ gs g n :=
    Finset.le_sup (f := g) (Finset.mem_range.2 (Nat.lt_succ_self n))
  have h2 : gs g n ≤ gs g (col (sel n)) :=
    Finset.sup_mono (Finset.range_mono (by have := hseln n; omega))
  show g n < val (sel n)
  omega

/-! ### The core: fewer than `𝔭` open dense sets have nonempty intersection -/

private lemma core {ι : Type} (D : ι → Set (ℕ → ℕ)) (hι : #ι < pseudoIntersectionNumber)
    (hopen : ∀ i, IsOpen (D i)) (hdense : ∀ i, Dense (D i)) : (⋂ i, D i).Nonempty := by
  classical
  rcases isEmpty_or_nonempty ι with hE | hne
  · exact ⟨fun _ => 0, by simp⟩
  have := hne
  let i0 : ι := Classical.arbitrary ι
  -- Step 1: for each finite sequence, a pseudo-intersection of the sets `Z_s(D_i)`.
  have hpi : ∀ s : List ℕ, ∃ X : Set ℕ, X.Infinite ∧ ∀ i, AlmostSubset X (Zset s (D i)) := by
    intro s
    let F : Set (Set ℕ) := Set.range (fun i => Zset s (D i))
    have key : ∀ H : Finset (Set ℕ), (↑H : Set (Set ℕ)) ⊆ F →
        ∃ E : Set (ℕ → ℕ), IsOpen E ∧ Dense E ∧ Zset s E ⊆ ⋂ x ∈ H, x := by
      intro H
      induction H using Finset.induction_on with
      | empty => intro _; exact ⟨univ, isOpen_univ, dense_univ, fun m _ => by simp⟩
      | insert a H ha ih =>
        intro hH
        have haF : a ∈ F := hH (by simp)
        have hHF : (↑H : Set (Set ℕ)) ⊆ F := fun y hy => hH (by simp [hy])
        obtain ⟨E, hEo, hEd, hEs⟩ := ih hHF
        obtain ⟨i, rfl⟩ := haF
        refine ⟨E ∩ D i, hEo.inter (hopen i), hEd.inter_of_isOpen_left (hdense i) hEo, ?_⟩
        intro m hm
        rw [Finset.set_biInter_insert]
        exact ⟨Zset_mono Set.inter_subset_right hm, hEs (Zset_mono Set.inter_subset_left hm)⟩
    have hsf : HasSFIP F := fun H hH => by
      obtain ⟨E, hEo, hEd, hEs⟩ := key H hH
      exact Set.Infinite.mono hEs (Zset_infinite s hEo hEd)
    have hsub : F ⊆ infSubsets (Set.univ : Set ℕ) := by
      rintro _ ⟨i, rfl⟩
      exact (mem_infSubsets_nat _ _).2 ⟨subset_univ _, Zset_infinite s (hopen i) (hdense i)⟩
    have hcard : #F < pseudoIntersectionNumber := lt_of_le_of_lt Cardinal.mk_range_le hι
    have hPI : HasPseudoIntersection F := by
      by_contra hnp
      exact absurd (pseudoIntersectionNumber_le_of_witness hsub hsf hnp) (not_le.2 hcard)
    obtain ⟨X, hXinf, hXsub⟩ := hPI
    exact ⟨X, hXinf, fun i => hXsub _ ⟨i, rfl⟩⟩
  choose X hXinf hXsub using hpi
  -- Step 2: finite bounds witnessing `X s ⊆* Z_s(D_i)` above a point.
  have hbd : ∀ s i, ∃ k : ℕ, ∀ m ∈ X s, k ≤ m → m ∈ Zset s (D i) := by
    intro s i
    have hfin : (X s \ Zset s (D i)).Finite := hXsub s i
    obtain ⟨k, hk⟩ := hfin.bddAbove
    refine ⟨k + 1, fun m hm hkm => ?_⟩
    by_contra hno
    have := hk ⟨hm, hno⟩
    omega
  choose kb hkb using hbd
  -- Step 3: a single function dominating the bounds, indexed by natural numbers.
  let g : ι → ℕ → ℕ := fun i n => kb (nu.symm n) i
  have hGcard : #(Set.range g) < pseudoIntersectionNumber := lt_of_le_of_lt Cardinal.mk_range_le hι
  obtain ⟨f, hf⟩ := exists_dominating hGcard
  have hfg : ∀ i, EventuallyLT (g i) f := fun i => hf (g i) ⟨i, rfl⟩
  have hNb : ∀ i, ∃ N : ℕ, ∀ n, f n ≤ g i n → g i n ≤ N := by
    intro i
    obtain ⟨n₀, hn₀⟩ := hfg i
    refine ⟨(Finset.range n₀).sup (g i), fun n hn => ?_⟩
    have hlt : n < n₀ := by
      by_contra h
      have := hn₀ n (by omega)
      omega
    exact Finset.le_sup (f := g i) (Finset.mem_range.2 hlt)
  choose N hN using hNb
  -- Step 4: the open sets `U_N`, their density, and their inclusion in the given open dense sets.
  let U : ℕ → Set (ℕ → ℕ) := fun N => {x | ∃ s : List ℕ, ∃ m ∈ X s,
    f (nu s) ≤ m ∧ N < m ∧ x ∈ baireBasicOpen (nu.symm m)}
  have hUopen : ∀ N, IsOpen (U N) := by
    intro N
    refine (isBaireOpen_iff_isOpen _).1 ⟨{t | ∃ s : List ℕ, ∃ m ∈ X s,
      f (nu s) ≤ m ∧ N < m ∧ nu.symm m = t}, ?_⟩
    ext x
    constructor
    · rintro ⟨s, m, hm, h1, h2, hx⟩
      exact Set.mem_iUnion₂.2 ⟨nu.symm m, ⟨s, m, hm, h1, h2, rfl⟩, hx⟩
    · intro hx
      obtain ⟨t, ht, hxt⟩ := Set.mem_iUnion₂.1 hx
      obtain ⟨s, m, hm, h1, h2, rfl⟩ := ht
      exact ⟨s, m, hm, h1, h2, hxt⟩
  have hUdense : ∀ N, Dense (U N) := by
    intro N
    rw [dense_iff_inter_open]
    intro V hV ⟨p, hp⟩
    obtain ⟨𝒮, h𝒮⟩ := (isBaireOpen_iff_isOpen V).2 hV
    rw [h𝒮] at hp
    obtain ⟨u, hu, hpu⟩ := Set.mem_iUnion₂.1 hp
    have huV : baireBasicOpen u ⊆ V := by
      rw [h𝒮]
      exact fun y hy => Set.mem_iUnion₂.2 ⟨u, hu, hy⟩
    obtain ⟨m, hmX, hmlt⟩ := (hXinf u).exists_gt (kb u i0 + f (nu u) + N)
    obtain ⟨t, htm, hut, htsub⟩ := hkb u i0 m hmX (by omega)
    have hnt : nu.symm m = t := by
      rw [← htm]
      exact nu.symm_apply_apply t
    obtain ⟨x, hx⟩ := basic_nonempty t
    have hxu : x ∈ baireBasicOpen u := (baireBasicOpen_subset_of_prefix hut) hx
    have hxU : x ∈ U N := by
      refine ⟨u, m, hmX, by omega, by omega, ?_⟩
      rw [hnt]
      exact hx
    exact ⟨x, huV hxu, hxU⟩
  have hUsub : ∀ i, U (N i) ⊆ D i := by
    intro i x hx
    obtain ⟨s, m, hm, h1, h2, hxt⟩ := hx
    have hgs : g i (nu s) = kb s i := by simp only [g, Equiv.symm_apply_apply]
    have hk : kb s i ≤ m := by
      by_contra hlt
      have hlt' : m < g i (nu s) := by rw [hgs]; omega
      have := hN i (nu s) (by omega)
      omega
    obtain ⟨t', ht'm, _, hsub'⟩ := hkb s i m hm hk
    have ht'eq : t' = nu.symm m := by
      rw [← ht'm, Equiv.symm_apply_apply]
    rw [ht'eq] at hsub'
    exact hsub' hxt
  have hT : Dense (⋂ n : ℕ, U n) :=
    dense_iInter_of_isOpen (fun n => hUopen n) (fun n => hUdense n)
  obtain ⟨x, hx⟩ := hT.nonempty
  exact ⟨x, Set.mem_iInter.2 fun i => hUsub i (Set.mem_iInter.1 hx (N i))⟩

/-! ### The main result -/

/-- Halbeisen 22.4. The pseudo-intersection number is at most the covering number of the meagre
subsets of the Baire space. -/
theorem pseudoIntersectionNumber_le_covMeagre :
    pseudoIntersectionNumber ≤ covMeagre := by
  obtain ⟨C0, hC0, hU0⟩ := covMeagre_exists_witness
  unfold covMeagre
  refine le_csInf ⟨#C0, C0, hC0, hU0, rfl⟩ ?_
  rintro κ ⟨C, hC, hU, rfl⟩
  by_contra hlt
  push Not at hlt
  have hm : ∀ c : C, ∃ S : Set (Set (ℕ → ℕ)), (∀ N ∈ S, IsNowhereDenseSet N) ∧ S.Countable ∧
      (c.1 : Set (ℕ → ℕ)) = ⋃₀ S :=
    fun c => (isMeagreSet_iff _).2 (hC c.1 c.2)
  choose S hSnd hScount hSeq using hm
  have hO : ∀ p : (Σ c : C, ↥(S c)), ∃ O : Set (ℕ → ℕ), IsOpen O ∧ Dense O ∧
      O ⊆ (p.2.1)ᶜ := by
    intro p
    obtain ⟨O, hOo, hOd, hOs⟩ := hSnd p.1 p.2.1 p.2.2
    exact ⟨O, hOo, (isDenseSet_iff O).1 hOd, hOs⟩
  choose O hOo hOd hOs using hO
  have hι : #(Σ c : C, ↥(S c)) < pseudoIntersectionNumber := by
    rw [Cardinal.mk_sigma]
    have h1 : Cardinal.sum (fun c : C => #(↥(S c))) ≤
        Cardinal.sum (fun _ : C => ℵ₀) :=
      Cardinal.sum_le_sum _ _ (fun c => Cardinal.mk_le_aleph0_iff.2 (hScount c))
    refine lt_of_le_of_lt h1 ?_
    rw [Cardinal.sum_const]
    simp only [Cardinal.lift_id]
    exact Cardinal.mul_lt_of_lt aleph0_lt_pseudo.le hlt aleph0_lt_pseudo
  obtain ⟨x, hx⟩ := core (fun p => O p) hι (fun p => hOo p) (fun p => hOd p)
  have hxU : x ∈ ⋃₀ C := by
    rw [hU]
    exact Set.mem_univ x
  obtain ⟨c, hc, hxc⟩ := Set.mem_sUnion.1 hxU
  have hxS : x ∈ ⋃₀ S ⟨c, hc⟩ := by
    rw [← hSeq ⟨c, hc⟩]
    exact hxc
  obtain ⟨N, hN, hxN⟩ := Set.mem_sUnion.1 hxS
  have hxO := Set.mem_iInter.1 hx ⟨⟨c, hc⟩, ⟨N, hN⟩⟩
  exact hOs ⟨⟨c, hc⟩, ⟨N, hN⟩⟩ hxO hxN

end Halbeisen
