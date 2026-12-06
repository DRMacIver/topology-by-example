/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch14.RR108
import Halbeisen.Ch11.S_ch_implies_ramsey
import Halbeisen.Ch14.I14_9
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch09.I9_0

/-!
# Halbeisen 26.S.cov_m_sufficient_for_ramsey: the meagre covering number as a sufficient condition

This item recalls how several earlier facts combine. The pseudo-intersection number equal to the continuum,
the continuum hypothesis and MA(countable) each give a Ramsey ultrafilter; the pseudo-intersection number is
at most the covering number of the meagre ideal; and MA(countable) is equivalent to the equality of that
covering number with the continuum, which is Related Result 108. The conclusion is that this equality is a
sufficient condition for a Ramsey ultrafilter. Each recalled fact is a separate statement here. The
Ramsey-ultrafilter facts are obtained from the earlier chapters' proofs (Chapter 11 and Chapter 14), and the
Related Result is a hypothesis. The bound of the pseudo-intersection number by the covering number is proved
here by a direct Baire-category argument, which uses only the Chapter 9 and Chapter 22 glossary notions and
the facts that every family of fewer than the pseudo-intersection number functions is dominated and every
family of fewer than it open dense sets has nonempty intersection. Related Result 108 is an explicit hypothesis
of the statements that depend on it, since the book states it without proof. The book's question whether the
equality is also necessary is posed and not answered in this item, so it is not formalized.

Mathias forcing, with its model of ZFC in which `cov(M) < 𝔠` and a Ramsey ultrafilter exists, belongs to the
next item and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 11.8). If the pseudo-intersection
number is the continuum, then there is a Ramsey ultrafilter on `ω`. -/
theorem ramsey_exists_of_pseudoIntersectionNumber_eq_continuum
    (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum hp

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. Under the continuum hypothesis there is a Ramsey ultrafilter
on `ω`. -/
theorem ramsey_exists_of_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_CH hCH

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 14.9). MA(countable) gives a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem ramsey_family_of_ma_countable
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v :=
  exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA

/-! ### Helpers for the bound of the pseudo-intersection number by the covering number -/

/-- The first `m` values of `f`, as a finite sequence. -/
private def prefOf (f : ℕ → ℕ) (m : ℕ) : List ℕ := List.ofFn (fun i : Fin m => f i)

private lemma length_prefOf (f : ℕ → ℕ) (m : ℕ) : (prefOf f m).length = m := by
  simp [prefOf]

private lemma getD_prefOf {f : ℕ → ℕ} {m i : ℕ} (hi : i < m) : (prefOf f m).getD i 0 = f i := by
  simp [prefOf, List.getD_eq_getElem?_getD, hi]

/-- A finite sequence `u` with `f` in its basic open set is an initial segment of every longer prefix of `f`. -/
private lemma prefix_prefOf {u : List ℕ} {f : ℕ → ℕ} {m : ℕ} (hf : f ∈ baireBasicOpen u)
    (hm : u.length ≤ m) : u <+: prefOf f m := by
  have hf' := (mem_baireBasicOpen_iff _ _).1 hf
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp [prefOf, hm]
  · intro i h1 h2
    have h3 := hf' i h1
    simp only [List.getElem_take, prefOf, List.getElem_ofFn]
    rw [List.getD_eq_getElem _ _ h1] at h3
    exact h3.symm

private lemma point_mem_basic (t : List ℕ) : (fun k => t.getD k 0) ∈ baireBasicOpen t :=
  fun _ _ => rfl

/-- The codes of finite sequences: a bijection between `List ℕ` and `ℕ`. -/
private def codeList : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)

/-- The codes of the finite sequences `t` extending `s` whose basic open set lies in `D`. -/
private def Yset (D : Set (ℕ → ℕ)) (s : List ℕ) : Set ℕ :=
  codeList '' {t : List ℕ | s <+: t ∧ baireBasicOpen t ⊆ D}

private lemma Yset_mono {A B : Set (ℕ → ℕ)} (h : A ⊆ B) (s : List ℕ) : Yset A s ⊆ Yset B s := by
  unfold Yset
  exact Set.image_mono fun t ht => ⟨ht.1, ht.2.trans h⟩

/-- A dense open set has infinitely many codes of extensions whose basic open sets lie inside it. -/
private lemma infinite_Yset {V : Set (ℕ → ℕ)} (hV : IsOpen V) (hd : Dense V) (s : List ℕ) :
    (Yset V s).Infinite := by
  obtain ⟨f, hfV, hfs⟩ := hd.exists_mem_open (isOpen_baireBasicOpen s) ⟨_, point_mem_basic s⟩
  obtain ⟨S, hS⟩ := (isBaireOpen_iff_isOpen V).2 hV
  have hfu : f ∈ ⋃ u ∈ S, baireBasicOpen u := by rw [← hS]; exact hfV
  obtain ⟨u, huS, hfu⟩ := Set.mem_iUnion₂.1 hfu
  have huV : baireBasicOpen u ⊆ V := fun p hp => by
    rw [hS]; exact Set.mem_iUnion₂.2 ⟨u, huS, hp⟩
  have hsub : ∀ m, baireBasicOpen (prefOf f (m + (s.length + u.length))) ⊆ V := fun m =>
    (baireBasicOpen_subset_of_prefix (prefix_prefOf hfu (by omega))).trans huV
  have hinj : Function.Injective (fun m : ℕ => codeList (prefOf f (m + (s.length + u.length)))) := by
    intro a b hab
    have h1 := congrArg List.length (codeList.injective hab)
    have h2 : a + (s.length + u.length) = b + (s.length + u.length) := by
      simpa [length_prefOf] using h1
    omega
  refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hinj)
  rintro _ ⟨m, rfl⟩
  exact Set.mem_image_of_mem codeList
    (show prefOf f (m + (s.length + u.length)) ∈
        {t : List ℕ | s <+: t ∧ baireBasicOpen t ⊆ V} from
      ⟨prefix_prefOf hfs (by omega), hsub m⟩)

/-- Finite intersections of open dense sets are open dense. -/
private lemma open_dense_finset_iInter {κ : Type} (D : κ → Set (ℕ → ℕ)) (hO : ∀ i, IsOpen (D i))
    (hD : ∀ i, Dense (D i)) (J : Finset κ) : IsOpen (⋂ i ∈ J, D i) ∧ Dense (⋂ i ∈ J, D i) := by
  classical
  induction J using Finset.induction_on with
  | empty => simp
  | @insert a J ha ih =>
    rw [Finset.set_biInter_insert]
    exact ⟨(hO a).inter ih.1, (hD a).inter_of_isOpen_left ih.2 (hO a)⟩

private lemma yset_inter_infinite {κ : Type} (D : κ → Set (ℕ → ℕ)) (hO : ∀ i, IsOpen (D i))
    (hD : ∀ i, Dense (D i)) (s : List ℕ) (J : Finset κ) : (⋂ i ∈ J, Yset (D i) s).Infinite := by
  obtain ⟨ho, hd⟩ := open_dense_finset_iInter D hO hD J
  refine Set.Infinite.mono ?_ (infinite_Yset ho hd s)
  exact Set.subset_iInter₂ fun i hi => Yset_mono (Set.iInter₂_subset i hi) s

/-- A family of sets, each finite intersection of which is infinite, has the strong finite intersection
property. -/
private lemma hasSFIP_of_finite {κ : Type} (h : κ → Set ℕ) (hJ : ∀ J : Finset κ, (⋂ j ∈ J, h j).Infinite) :
    HasSFIP (Set.range h) := by
  classical
  intro G hG
  rcases isEmpty_or_nonempty κ with hκ | hne
  · have hG0 : G = ∅ := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, -⟩ := hG (Finset.mem_coe.2 hx)
        exact (hκ.false j).elim
      · intro hx
        exact absurd hx (Finset.notMem_empty x)
    subst hG0
    simpa using (Set.infinite_univ : (Set.univ : Set ℕ).Infinite)
  have key : ∀ x ∈ G, ∃ j, h j = x := fun x hx => hG (Finset.mem_coe.2 hx)
  choose! idx hidx using key
  refine (hJ (G.image idx)).mono ?_
  intro p hp
  simp only [Set.mem_iInter₂] at hp ⊢
  intro x hx
  rw [← hidx x hx]
  exact hp (idx x) (Finset.mem_image_of_mem idx hx)

private lemma aleph0_le_pseudo : Cardinal.aleph0 ≤ pseudoIntersectionNumber :=
  (Cardinal.aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber).le

private lemma aleph0_lt_pseudo : Cardinal.aleph0 < pseudoIntersectionNumber :=
  Cardinal.aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber

/-- A family of fewer than `𝔭` sets, each finite intersection of which is infinite, has a pseudo-intersection. -/
private lemma exists_pseudo_of_small {κ : Type} (h : κ → Set ℕ)
    (hJ : ∀ J : Finset κ, (⋂ j ∈ J, h j).Infinite) (hc : Cardinal.mk κ < pseudoIntersectionNumber) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ j, AlmostSubset y (h j) := by
  by_contra hno
  have hSF := hasSFIP_of_finite h hJ
  have hnp : ¬ HasPseudoIntersection (Set.range h) := by
    rintro ⟨y, hyinf, hyF⟩
    exact hno ⟨y, hyinf, fun j => hyF _ (Set.mem_range_self j)⟩
  have h1 := pseudoIntersectionNumber_le_of_witness hSF.subset_infSubsets hSF hnp
  exact (not_lt.2 (h1.trans Cardinal.mk_range_le)) hc

/-- If `x \ Y` is finite then, from some point on, members of `x` lie in `Y`. -/
private lemma threshold_of_almost {x Y : Set ℕ} (h : AlmostSubset x Y) :
    ∃ θ : ℕ, ∀ m ∈ x, θ ≤ m → m ∈ Y := by
  have hfin : (x \ Y).Finite := h
  obtain ⟨B, hB⟩ := hfin.bddAbove
  refine ⟨B + 1, fun m hm hθ => ?_⟩
  by_contra hmY
  have := hB (show m ∈ x \ Y from ⟨hm, hmY⟩)
  omega

/-- A family of fewer than `𝔭` functions is eventually dominated by a single function. -/
private lemma dominated_of_small {κ : Type} (g : κ → ℕ → ℕ) (hc : Cardinal.mk κ < pseudoIntersectionNumber) :
    ∃ f : ℕ → ℕ, ∀ j, ∀ᶠ n in Filter.atTop, g j n ≤ f n := by
  classical
  set gs : κ → ℕ → ℕ := fun j n => (Finset.range (n + 1)).sup (fun k => g j k) with hgs
  have gs_mono : ∀ j, Monotone (gs j) := by
    intro j a b hab
    exact Finset.sup_mono (Finset.range_subset_range.2 (by omega))
  have g_le_gs : ∀ j n, g j n ≤ gs j n := fun j n =>
    Finset.le_sup (f := fun k => g j k) (Finset.mem_range.2 (Nat.lt_succ_self n))
  let E : κ → Set ℕ := fun j => {p | gs j (Nat.unpair p).1 ≤ (Nat.unpair p).2}
  let C : ℕ → Set ℕ := fun k => {p | k ≤ (Nat.unpair p).1}
  let h : κ ⊕ ℕ → Set ℕ := Sum.elim E C
  have hc' : Cardinal.mk (κ ⊕ ℕ) < pseudoIntersectionNumber := by
    simp only [Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.lift_id]
    exact Cardinal.add_lt_of_lt aleph0_le_pseudo hc aleph0_lt_pseudo
  have hJ : ∀ J : Finset (κ ⊕ ℕ), (⋂ j ∈ J, h j).Infinite := by
    intro J
    set K := J.sup (fun j => Sum.elim (fun _ => 0) id j) with hK
    set M := J.sup (fun j => Sum.elim (fun i => gs i K) (fun _ => 0) j) with hM
    refine Set.infinite_of_injective_forall_mem (f := fun m : ℕ => Nat.pair K (m + M)) ?_ ?_
    · intro a b hab
      have := (Nat.pair_eq_pair.1 hab).2
      omega
    · intro m
      simp only [Set.mem_iInter₂]
      intro j hj
      rcases j with i | k
      · show gs i (Nat.unpair (Nat.pair K (m + M))).1 ≤ (Nat.unpair (Nat.pair K (m + M))).2
        rw [Nat.unpair_pair]
        dsimp only
        have h1 : gs i K ≤ M := by
          have := Finset.le_sup (f := fun j => Sum.elim (fun i => gs i K) (fun _ => 0) j) hj
          simpa using this
        omega
      · show k ≤ (Nat.unpair (Nat.pair K (m + M))).1
        rw [Nat.unpair_pair]
        dsimp only
        have h1 : k ≤ K := by
          have := Finset.le_sup (f := fun j => Sum.elim (fun _ => 0) id j) hj
          simpa using this
        exact h1
  obtain ⟨y, hyinf, hyA⟩ := exists_pseudo_of_small h hJ hc'
  have hcol : ∀ n, ∃ p ∈ y, n ≤ (Nat.unpair p).1 := by
    intro n
    by_contra hcon
    have hcon' : ∀ p ∈ y, (Nat.unpair p).1 < n := fun p hp =>
      Nat.lt_of_not_ge (fun h => hcon ⟨p, hp, h⟩)
    apply hyinf
    have hfin : (y \ C n).Finite := hyA (Sum.inr n)
    refine hfin.subset ?_
    intro p hp
    exact ⟨hp, fun hC => absurd hC (not_le.2 (hcon' p hp))⟩
  choose! q hqy hqcol using hcol
  refine ⟨fun n => (Nat.unpair (q n)).2, fun j => ?_⟩
  have hfinE : (y \ E j).Finite := hyA (Sum.inl j)
  obtain ⟨B, hB⟩ := hfinE.bddAbove
  set Cb := (Finset.range (B + 1)).sup (fun p => (Nat.unpair p).1) with hCb
  filter_upwards [Filter.eventually_ge_atTop (Cb + 1)] with n hn
  have hqB : B < q n := by
    by_contra hle
    have hle' : q n ≤ B := Nat.le_of_not_lt hle
    have h1 : (Nat.unpair (q n)).1 ≤ Cb :=
      Finset.le_sup (f := fun p => (Nat.unpair p).1) (Finset.mem_range.2 (Nat.lt_succ_of_le hle'))
    have := hqcol n
    omega
  have hqE : q n ∈ E j := by
    by_contra hnot
    exact absurd (hB ⟨hqy n, hnot⟩) (not_le.2 hqB)
  calc g j n ≤ gs j n := g_le_gs j n
    _ ≤ gs j (Nat.unpair (q n)).1 := gs_mono j (hqcol n)
    _ ≤ (Nat.unpair (q n)).2 := hqE

/-- The open sets `U_E` of the Baire argument: for each finite `E` of finite sequences, the union of the basic open
sets `O_t` with `t` based at some `s` outside `E`, where the code of `t` is in `x s` and at least `f` of the code of
`s`. -/
private def Ufam (x : List ℕ → Set ℕ) (f : ℕ → ℕ) (E : Finset (List ℕ)) : Set (ℕ → ℕ) :=
  ⋃ (s : List ℕ) (_ : s ∉ E) (t : List ℕ) (_ : codeList t ∈ x s ∧ f (codeList s) ≤ codeList t),
    baireBasicOpen t

private lemma Ufam_open (x : List ℕ → Set ℕ) (f : ℕ → ℕ) (E : Finset (List ℕ)) : IsOpen (Ufam x f E) := by
  unfold Ufam
  exact isOpen_iUnion fun s => isOpen_iUnion fun _ => isOpen_iUnion fun t =>
    isOpen_iUnion fun _ => isOpen_baireBasicOpen t

private lemma Ufam_dense (x : List ℕ → Set ℕ) (f : ℕ → ℕ)
    (hfar : ∀ (s : List ℕ) (a : ℕ), ∃ m ∈ x s, a ≤ m ∧ ∃ t : List ℕ, s <+: t ∧ codeList t = m)
    (E : Finset (List ℕ)) : Dense (Ufam x f E) := by
  rw [dense_iff_inter_open]
  intro V hV ⟨z, hz⟩
  obtain ⟨S, hS⟩ := (isBaireOpen_iff_isOpen V).2 hV
  rw [hS] at hz
  obtain ⟨u, huS, hzu⟩ := Set.mem_iUnion₂.1 hz
  have hVu : baireBasicOpen u ⊆ V := fun p hp => by
    rw [hS]; exact Set.mem_iUnion₂.2 ⟨u, huS, hp⟩
  have hinf : (Set.range fun k : ℕ => u ++ [k]).Infinite :=
    Set.infinite_range_of_injective fun a b hab => by simpa using hab
  obtain ⟨_, ⟨k, rfl⟩, hkE⟩ := hinf.exists_notMem_finset E
  obtain ⟨m, hmx, hfm, t, hst, hte⟩ := hfar (u ++ [k]) (f (codeList (u ++ [k])))
  have hus : u <+: t := (List.prefix_append u [k]).trans hst
  refine ⟨fun j => t.getD j 0, hVu (baireBasicOpen_subset_of_prefix hus (point_mem_basic t)), ?_⟩
  unfold Ufam
  simp only [Set.mem_iUnion]
  exact ⟨u ++ [k], hkE, t, ⟨by rw [hte]; exact hmx, by rw [hte]; exact hfm⟩, point_mem_basic t⟩

private lemma Ufam_subset {x : List ℕ → Set ℕ} {f : ℕ → ℕ} {D : Set (ℕ → ℕ)} {N : ℕ} {θ : List ℕ → ℕ}
    (hθ : ∀ s, ∀ m ∈ x s, θ s ≤ m → m ∈ Yset D s)
    (hN : ∀ s : List ℕ, N ≤ codeList s → θ s ≤ f (codeList s)) :
    Ufam x f ((Finset.range N).image codeList.symm) ⊆ D := by
  intro p hp
  unfold Ufam at hp
  simp only [Set.mem_iUnion] at hp
  obtain ⟨s, hsE, t, ⟨hmem, hle⟩, hpt⟩ := hp
  have hcol : N ≤ codeList s := by
    by_contra hlt
    exact hsE (Finset.mem_image.2 ⟨codeList s, Finset.mem_range.2 (not_le.1 hlt), by simp⟩)
  have hmY := hθ s (codeList t) hmem ((hN s hcol).trans hle)
  unfold Yset at hmY
  obtain ⟨t', ⟨-, ht'D⟩, ht'e⟩ := hmY
  have htt : t' = t := codeList.injective ht'e
  subst htt
  exact ht'D hpt

private lemma core_nonempty {κ : Type} (D : κ → Set (ℕ → ℕ)) (hO : ∀ i, IsOpen (D i))
    (hD : ∀ i, Dense (D i)) (hc : Cardinal.mk κ < pseudoIntersectionNumber) : (⋂ i, D i).Nonempty := by
  classical
  rcases isEmpty_or_nonempty κ with hκ | ⟨⟨i0⟩⟩
  · rw [Set.iInter_of_empty]
    exact Set.univ_nonempty
  have hpseudo : ∀ s : List ℕ, ∃ y : Set ℕ, y.Infinite ∧ ∀ i, AlmostSubset y (Yset (D i) s) :=
    fun s => exists_pseudo_of_small (fun i => Yset (D i) s)
      (fun J => yset_inter_infinite D hO hD s J) hc
  choose x hxinf hxA using hpseudo
  have hθ : ∀ i s, ∃ θ : ℕ, ∀ m ∈ x s, θ ≤ m → m ∈ Yset (D i) s :=
    fun i s => threshold_of_almost (hxA s i)
  choose θ hθ using hθ
  obtain ⟨f, hf⟩ := dominated_of_small (fun i n => θ i (codeList.symm n)) hc
  have hfar : ∀ (s : List ℕ) (a : ℕ), ∃ m ∈ x s, a ≤ m ∧ ∃ t : List ℕ, s <+: t ∧ codeList t = m := by
    intro s a
    obtain ⟨m, hmx, hm⟩ := (hxinf s).exists_gt (max a (θ i0 s))
    have hmY := hθ i0 s m hmx ((le_max_right a (θ i0 s)).trans hm.le)
    unfold Yset at hmY
    obtain ⟨t, ⟨hst, -⟩, hte⟩ := hmY
    exact ⟨m, hmx, (le_max_left a (θ i0 s)).trans hm.le, t, hst, hte⟩
  have hBaire := dense_iInter_of_isOpen (f := fun E : Finset (List ℕ) => Ufam x f E)
    (fun E => Ufam_open x f E) (fun E => Ufam_dense x f hfar E)
  obtain ⟨z, hz⟩ := hBaire.nonempty
  refine ⟨z, Set.mem_iInter.2 fun j => ?_⟩
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hf j)
  have hsub := Ufam_subset (θ := θ j) (N := N) (D := D j) (f := f)
    (fun s m hm hθm => hθ j s m hm hθm)
    (fun s hs => by simpa using hN (codeList s) hs)
  exact hsub (Set.mem_iInter.1 hz _)

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Theorem 22.4). The pseudo-intersection number is at
most the covering number of the meagre ideal. -/
theorem pseudoIntersectionNumber_le_covMeagre' :
    pseudoIntersectionNumber ≤ covMeagre := by
  unfold covMeagre
  obtain ⟨C0, hC0, hU0⟩ := covMeagre_exists_witness
  refine le_csInf ⟨_, C0, hC0, hU0, rfl⟩ ?_
  rintro κ ⟨C, hC, hU, rfl⟩
  by_contra hlt
  have hlt' : Cardinal.mk C < pseudoIntersectionNumber := not_le.1 hlt
  have hS : ∀ A : C, ∃ f : ℕ → Set (ℕ → ℕ), (∀ n, IsOpen (f n) ∧ Dense (f n)) ∧
      ∀ x : ℕ → ℕ, (∀ n, x ∈ f n) → x ∉ (A : Set (ℕ → ℕ)) := by
    rintro ⟨A, hA⟩
    obtain ⟨S, hSo, hSd, hScount, hSsub⟩ := mem_residual_iff.1 (hC A hA)
    have hcount : (insert Set.univ S).Countable := hScount.insert _
    obtain ⟨f, hf⟩ := hcount.exists_eq_range (Set.insert_nonempty _ _)
    have hmem : ∀ n, f n ∈ insert Set.univ S := fun n => by
      rw [hf]; exact Set.mem_range_self n
    refine ⟨f, fun n => ?_, fun x hx hxA => ?_⟩
    · rcases hmem n with h | h
      · rw [h]; exact ⟨isOpen_univ, dense_univ⟩
      · exact ⟨hSo _ h, hSd _ h⟩
    · have hxS : x ∈ ⋂₀ S := by
        intro t ht
        have htm : t ∈ insert Set.univ S := Or.inr ht
        rw [hf] at htm
        obtain ⟨n, rfl⟩ := htm
        exact hx n
      exact hSsub hxS hxA
  choose f hfopen hfx using hS
  have hcard : Cardinal.mk (↥C × ℕ) < pseudoIntersectionNumber := by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
    exact Cardinal.mul_lt_of_lt aleph0_le_pseudo hlt' aleph0_lt_pseudo
  obtain ⟨x, hx⟩ := core_nonempty (fun p : ↥C × ℕ => f p.1 p.2)
    (fun p => (hfopen p.1 p.2).1) (fun p => (hfopen p.1 p.2).2) hcard
  have hxU : x ∈ ⋃₀ C := by rw [hU]; exact Set.mem_univ x
  obtain ⟨A, hAC, hxA⟩ := hxU
  exact hfx ⟨A, hAC⟩ x (fun n => Set.mem_iInter.1 hx (⟨A, hAC⟩, n)) hxA

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Related Result 108, taken as a hypothesis). The
statement MA(countable) holds exactly when the covering number of the meagre ideal equals the continuum. -/
theorem ma_countable_iff_covMeagre_eq_continuum_of_related_result
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum) :
    MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} :=
  hRR

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. If the covering number of the meagre ideal equals the continuum,
then there is a Ramsey ultrafilter on `ω`. This uses Related Result 108, taken as a hypothesis. -/
theorem ramsey_exists_of_covMeagre_eq_continuum
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum)
    (hcov : covMeagre = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  have hMA : MAProp (fun (P : Type) [Preorder P] => Countable P) :=
    (show MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} from hRR).2
      hcov
  obtain ⟨U, hU, hcard, -⟩ := exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA
  have hne : U.Nonempty := by
    rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, hcard]
    exact Cardinal.power_ne_zero _ two_ne_zero
  obtain ⟨u, hu⟩ := hne
  exact ⟨u, hU u hu⟩

end Halbeisen
