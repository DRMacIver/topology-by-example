/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.CohenNames
import TopologyByExample.Forcing.Iteration.FiniteSupport.Coordinates

/-!
# Avoiding nowhere dense trees with a tail of random coordinates

In a finite support iteration any condition eventually leaves a given increasing
sequence of coordinates unused. We can prescribe the first bits at those places
to avoid an old nowhere dense tree. The real read from this sequence of coordinates
thus avoids every such tree from the model before the sequence begins.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the general fresh-coordinate
lemmas under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: insert tail coordinates `(seqα k, bitIdx(seqα k, ∅, t(k)))` for `N ≤ k < L`
into a condition `q₂` whose domain avoids `seqα k` for all `k ≥ N`. -/
private theorem fsRandom_cohen_extend_tail (M : CTM.{u})
    {book eBook bitIdx α seqα singMap q₂ t : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    (hSingApp : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair n b) =
        {(ZFSet.pair (apply seqα n)
          (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))})
    (N L : ℕ) (htF : ZFSet.IsFunc (zfNat.{u} L) (zfNat.{u} 2) t)
    (hq₂P : q₂ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hq₂Fresh : ∀ k : ℕ, N ≤ k → apply seqα (zfNat.{u} k) ∉ dom q₂) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    ∃ q ∈ P₂.P, P₂.Le q q₂ ∧ restrict q α = restrict q₂ α ∧
      ∀ k : ℕ, N ≤ k → k < L → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} k) b ∈ t →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} k) b)) := by
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hBuild : ∀ m : ℕ, m ≤ L → ∃ q ∈ P₂.P, P₂.Le q q₂ ∧
      restrict q α = restrict q₂ α ∧
      (∀ k : ℕ, max N m ≤ k → apply seqα (zfNat.{u} k) ∉ dom q) ∧
      (∀ k : ℕ, N ≤ k → k < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} k) b ∈ t →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} k) b))) := by
    intro m
    induction m with
    | zero =>
      intro _; exact ⟨q₂, hq₂P, P₂.le_refl q₂ hq₂P, rfl,
        fun k hk => hq₂Fresh k (le_trans (le_max_left N 0) hk), fun k _ hk0 => by omega⟩
    | succ m ih =>
      intro hmL
      obtain ⟨q', hq'P, hq'q₂, hq'R, hq'Fr, hq'Bits⟩ := ih (Nat.le_of_succ_le hmL)
      by_cases hmN : m < N
      · exact ⟨q', hq'P, hq'q₂, hq'R, fun k hk => hq'Fr k (by omega),
          fun k hkN hkm => by omega⟩
      · obtain ⟨b₀, hmb₀, _⟩ := htF.2 (zfNat m) (zfNat_mem_iff.mpr hmL)
        have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hmb₀)).2
        let γm := apply seqα (zfNat.{u} m)
        have hγm2 : γm ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc (zfNat_mem_omega m)
        let ξm := apply bitIdx (ZFSet.pair γm (ZFSet.pair ∅ b₀))
        have hξm1 : ξm ∈ aleph1In M.carrier := (hBitSpec γm hγm2 ∅ ZFSet.omega_zero b₀ hb₀2).1
        have hFrM : γm ∉ dom q' := hq'Fr m (by omega)
        obtain ⟨hqP, hqq', hqSing⟩ :=
          fsIter_insert_fresh_le (book := book) hq'P hγm2 hξm1 hFrM
        have hγmNotα : γm ∉ α := fun hIn => ZFSet.mem_irrefl _ (hSeqSub m hIn)
        have hRestrIns : restrict (insert (ZFSet.pair γm ξm) q') α = restrict q' α := by
          ext z; constructor
          · intro hz; obtain ⟨hzI, a, ha, b, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzI with hp | hzq'
            · exact (hγmNotα ((ZFSet.pair_inj.mp hp).1 ▸ ha)).elim
            · exact mem_restrict.mpr ⟨hzq', a, ha, b, rfl⟩
          · intro hz; obtain ⟨hzq', a, ha, b, rfl⟩ := mem_restrict.mp hz
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzq', a, ha, b, rfl⟩
        refine ⟨insert (ZFSet.pair γm ξm) q', hqP, P₂.le_trans hqq' hq'q₂,
          hRestrIns.trans hq'R, fun k hk hIn => ?_, fun k hkN hkm b hb hkb => ?_⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp hIn
          rcases ZFSet.mem_insert_iff.mp hy with hp | hyq'
          · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hSeqLt m k (by omega))
          · exact hq'Fr k (by omega) (mem_dom.mpr ⟨y, hyq'⟩)
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hkm with hlt | rfl
          · exact P₂.le_trans hqq' (hq'Bits k hkN hlt b hb hkb)
          · have hbEq : b = b₀ := (isFunction_of_isFunc htF).2 _ _ _ hkb hmb₀
            subst hbEq; rw [hSingApp _ (zfNat_mem_omega k) _ hb]; exact hqSing
  obtain ⟨q₃, hq₃P, hq₃q₂, hq₃R, _, hq₃Bits⟩ := hBuild L le_rfl
  exact ⟨q₃, hq₃P, hq₃q₂, hq₃R, hq₃Bits⟩

/-- Helper: density in `P₂` of the set `D` for `fsRandom_cohenReal_avoids_nwd`. -/
private theorem fsRandom_cohen_dense_set_isDense (M : CTM.{u})
    {book eBook bitIdx α seqα F_T singMap : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    (hSingFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))
      (fsDomain M.carrier (aleph2In M.carrier)) singMap)
    (hSingApp : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair n b) =
        {(ZFSet.pair (apply seqα n)
          (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))}) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    P₂.IsDense (ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  dsimp only
  intro p hpP
  obtain ⟨N, hN⟩ := fsDomain_avoids_increasing hSeqLt hpP
  obtain ⟨K, hK, hpK⟩ := exists_generic M P₂ hpP
  let cK := fsRandomCohenReal bitIdx seqα (genericSet P₂ K)
  have hcKC := fsRandomCohenReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hSeqM hSeqFunc hK
  have hcKF := ((mem_cantorRealsIn (M := (M.extend P₂ hK).carrier)).mp hcKC).2
  let s := restrict cK (zfNat.{u} N)
  have hsB : s ∈ rndBinSeqs.{u} := restrict_mem_rndBinSeqs_of_cantor hcKF N
  have hKLower : ∀ m : ℕ, m ≤ N → ∃ q ∈ K, P₂.Le q p ∧
      ∀ i : ℕ, i < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} i) b)) := by
    intro m
    induction m with
    | zero => intro _; exact ⟨p, hpK, P₂.le_refl p hpP, fun i hi => (Nat.not_lt_zero i hi).elim⟩
    | succ m ih =>
      intro hmN
      obtain ⟨q', hq'K, hq'p, hq'All⟩ := ih (Nat.le_of_succ_le hmN)
      obtain ⟨b₀, hmb₀, _⟩ := hcKF.2 (zfNat m) (zfNat_mem_omega m)
      have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hcKF.1 hmb₀)).2
      obtain ⟨_, _, _, _, _, hp', u, huKSet, huPair⟩ := ZFSet.mem_sep.mp hmb₀
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have huK : u ∈ K := (mem_genericSet hK.toIsFilter.subset).mp huKSet
      have huP : u ∈ P₂.P := hK.toIsFilter.subset huK
      have huSing : P₂.Le u (apply singMap (ZFSet.pair (zfNat.{u} m) b₀)) := by
        rw [hSingApp _ (zfNat_mem_omega m) _ hb₀2]
        change ZFSet.pair u _ ∈ fsIterLe M.carrier book (aleph2In M.carrier)
        have hRefl := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book)
          (aleph2In M.carrier) hω2Ins).1 u huP
        rw [mem_fsIterLe_iff (fun _ h => h) h2M] at hRefl ⊢
        have hSingP : ({(ZFSet.pair (apply seqα (zfNat.{u} m))
            (apply bitIdx (ZFSet.pair (apply seqα (zfNat.{u} m)) (ZFSet.pair ∅ b₀))))} :
            ZFSet.{u}) ∈ P₂.P := by
          rw [← hSingApp _ (zfNat_mem_omega m) _ hb₀2]
          exact apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hb₀2⟩)
        refine ⟨huP, hSingP, fun a ha => ?_, fun β hβs hG' => ?_⟩
        · obtain ⟨_, hb⟩ := mem_dom.mp ha
          rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1]; exact mem_dom.mpr ⟨_, huPair⟩
        · obtain ⟨_, hb⟩ := mem_dom.mp hβs
          have hβEq := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
          subst hβEq
          have huFn := ((mem_fsDomain h2M).mp huP).2.2.1
          have hSingFn := ((mem_fsDomain h2M).mp hSingP).2.2.1
          have hAppEq : apply ({(ZFSet.pair (apply seqα (zfNat.{u} m))
              (apply bitIdx (ZFSet.pair (apply seqα (zfNat.{u} m)) (ZFSet.pair ∅ b₀))))} :
              ZFSet.{u}) (apply seqα (zfNat.{u} m)) = apply u (apply seqα (zfNat.{u} m)) :=
            (apply_eq_of_mem hSingFn (ZFSet.mem_singleton.mpr rfl)).trans
              (apply_eq_of_mem huFn huPair).symm
          rw [hAppEq]; exact hRefl.2.2.2 _ (mem_dom.mpr ⟨_, huPair⟩) hG'
      obtain ⟨q, hqK, hqq', hqu⟩ := hK.toIsFilter.directed hq'K huK
      refine ⟨q, hqK, P₂.le_trans hqq' hq'p, fun i hi b hb hib => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact P₂.le_trans hqq' (hq'All i hlt b hb hib)
      · have hbEq : b = b₀ := (isFunction_of_isFunc hcKF).2 _ _ _ (mem_restrict.mp hib).1 hmb₀
        exact hbEq ▸ P₂.le_trans hqu huSing
  obtain ⟨q₀', hq₀'K, hq₀'p, hq₀'Bits⟩ := hKLower N le_rfl
  let αN := apply seqα (zfNat.{u} N)
  have hαN2 : αN ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc (zfNat_mem_omega N)
  have hαNM : αN ∈ M.carrier := TransitiveModel.trans h2M hαN2
  have hαNSub : αN ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαN2 hγ
  have hαNIns : αN ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαN2
  let q₀ := restrict q₀' αN
  have hq₀P : q₀ ∈ fsDomain M.carrier αN :=
    restrict_mem_fsDomain h2M hαNM hαNSub (hK.toIsFilter.subset hq₀'K)
  have hq₀pN : ZFSet.pair q₀ (restrict p αN) ∈ fsIterLe M.carrier book αN :=
    fsIter_le_restrict hω2Ins hαNIns hαNSub hq₀'p
  have hSingInN : ∀ i : ℕ, i < N → ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair (zfNat.{u} i) b) ∈ fsDomain M.carrier αN := fun i hi b hb => by
    have hSingP := apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hb⟩)
    refine (mem_fsDomain_iff_dom_subset hαNM h2M hαNSub).mpr ⟨hSingP, fun γ hγ => ?_⟩
    rw [hSingApp _ (zfNat_mem_omega i) _ hb] at hγ
    obtain ⟨_, hM⟩ := mem_dom.mp hγ
    rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hM)).1]; exact hSeqLt i N hi
  have hq₀Bits : ∀ i : ℕ, i < N → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
      ZFSet.pair q₀ (apply singMap (ZFSet.pair (zfNat.{u} i) b)) ∈
        fsIterLe M.carrier book αN := fun i hi b hb hib => by
    have hLe := fsIter_le_restrict hω2Ins hαNIns hαNSub (hq₀'Bits i hi b hb hib)
    rwa [restrict_eq_self_of_mem_fsDomain hαNM (hSingInN i hi b hb)] at hLe
  by_cases hCaseA : ∀ t ∈ rndBinSeqs.{u}, s ⊆ t → ∀ u ∈ Pα.P, Pα.Le u (restrict q₀ α) →
      ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w
  · obtain ⟨hq₂P, hq₂R, _, hq₂p⟩ :=
      fsIter_compat_of_le_restrict hω2Ins hαNIns hαNSub hpP hq₀P hq₀pN
    have hRestrEq : restrict (q₀ ∪ (p \ restrict p αN)) α = restrict q₀ α := by
      rw [← restrict_restrict_of_subset (hSeqSub N), hq₂R]
    exact ⟨q₀ ∪ (p \ restrict p αN), ZFSet.mem_sep.mpr ⟨hq₂P, Or.inl ⟨s, hsB,
      hRestrEq.symm ▸ hCaseA⟩⟩, hq₂p⟩
  · push Not at hCaseA
    obtain ⟨t, htB, hst, u, huP, huq₀, hIncomp⟩ := hCaseA
    obtain ⟨hq₁P, hq₁R, _, hq₁q₀⟩ :=
      fsIter_compat_of_le_restrict hαNIns hαIns (hSeqSub N) hq₀P huP huq₀
    let q₁ := u ∪ (q₀ \ restrict q₀ α)
    have hq₁pN : ZFSet.pair q₁ (restrict p αN) ∈ fsIterLe M.carrier book αN :=
      (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book) αN hαNIns).2.1
        _ _ _ hq₁q₀ hq₀pN
    obtain ⟨hq₂P, hq₂R, hq₂q₁, hq₂p⟩ :=
      fsIter_compat_of_le_restrict hω2Ins hαNIns hαNSub hpP hq₁P hq₁pN
    let q₂ := q₁ ∪ (p \ restrict p αN)
    have hq₂Fresh : ∀ k : ℕ, N ≤ k → apply seqα (zfNat.{u} k) ∉ dom q₂ := by
      intro k hk hIn
      obtain ⟨y, hy⟩ := mem_dom.mp hIn
      rcases ZFSet.mem_union.mp hy with hy1 | hy2
      · have hkαN : apply seqα (zfNat.{u} k) ∈ αN :=
          ((mem_fsDomain_iff_dom_subset hαNM h2M hαNSub).mp hq₁P).2 (mem_dom.mpr ⟨y, hy1⟩)
        rcases Nat.lt_or_eq_of_le hk with hlt | rfl
        · have hkOrd := isOrdinal_aleph2In.mem (apply_mem_codomain hSeqFunc (zfNat_mem_omega k))
          exact ZFSet.mem_irrefl _ (hkOrd.isTransitive _ (hSeqLt N k hlt) hkαN)
        · exact ZFSet.mem_irrefl _ hkαN
      · exact hN k hk (mem_dom.mpr ⟨y, (ZFSet.mem_sdiff.mp hy2).1⟩)
    obtain ⟨LW, hLW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    obtain ⟨q₃, hq₃P, hq₃q₂, hq₃R, hq₃High⟩ :=
      fsRandom_cohen_extend_tail M hBookM hBookFunc hBitSpec hSeqFunc hSeqLt hSeqSub
        hSingApp N L htF hq₂P hq₂Fresh
    have hRestr3 : restrict q₃ α = u := by
      rw [hq₃R, ← restrict_restrict_of_subset (hSeqSub N), hq₂R, hq₁R]
    refine ⟨q₃, ZFSet.mem_sep.mpr ⟨hq₃P, Or.inr ⟨t, htB, fun w hw v hv ⟨hvr, hvw⟩ =>
        hIncomp v hv (hRestr3 ▸ hvr) w hw hvw, fun nW hnW b hb hnbT => ?_⟩⟩,
      P₂.le_trans hq₃q₂ hq₂p⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hkL : k < L := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (htF.1 hnbT)).1
    by_cases hkN : k < N
    · have hsK : ZFSet.pair (zfNat.{u} k) b ∈ s := by
        obtain ⟨b', hkb', _⟩ := hcKF.2 (zfNat k) (zfNat_mem_omega k)
        have hkb'S : ZFSet.pair (zfNat.{u} k) b' ∈ s :=
          mem_restrict.mpr ⟨hkb', zfNat k, zfNat_mem_iff.mpr hkN, b', rfl⟩
        exact ((isFunction_of_isFunc htF).2 _ _ _ hnbT (hst hkb'S)) ▸ hkb'S
      have hq₁Sing : ZFSet.pair q₁ (apply singMap (ZFSet.pair (zfNat.{u} k) b)) ∈
          fsIterLe M.carrier book αN :=
        (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book) αN hαNIns).2.1
          _ _ _ hq₁q₀ (hq₀Bits k hkN b hb hsK)
      have hq₁Sing2 : P₂.Le q₁ (apply singMap (ZFSet.pair (zfNat.{u} k) b)) :=
        (fsIter_le_iff_of_mem hω2Ins hαNIns hαNSub hq₁P (hSingInN k hkN b hb)).mpr hq₁Sing
      exact P₂.le_trans hq₃q₂ (P₂.le_trans hq₂q₁ hq₁Sing2)
    · exact hq₃High k (Nat.le_of_not_lt hkN) hkL b hb hnbT

/-- Helper: `fsRandomCohenReal bitIdx seqα (genericSet P₂ G)` avoids every nowhere-dense tree
`T ∈ M[G_α]`. -/
theorem fsRandom_cohenReal_avoids_nwd (M : CTM.{u})
    {book eBook bitIdx α seqα : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    ∀ T ∈ (M.extend Pα hGα).carrier, IsNowhereDenseTree T →
      ¬ InTreeBody (fsRandomCohenReal bitIdx seqα (genericSet P₂ G)) T := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  obtain ⟨singMap, hSingM, hSingFunc, hSingApp⟩ :=
    exists_fsRandom_singMap hBitM hBitFunc hSeqM hSeqFunc
  dsimp only
  intro T hTMGα hTNwd
  obtain ⟨τ, hτM, hτName, hTEq⟩ := hTMGα
  obtain ⟨F_T, hFTFuns, _, hFTIff⟩ := ccc_nice_antichain_map M Pα rndBinSeqs_mem hτM hτName
  let D := ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P
  have hDM : D ∈ M.carrier :=
    fsRandom_cohen_dense_set_mem M hBookM hBookFunc hα2 hFTFuns hSingM
  have hDDense : P₂.IsDense D :=
    fsRandom_cohen_dense_set_isDense M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hα2 hSeqM hSeqFunc hSeqLt hSeqSub hSingFunc hSingApp
  -- Meet `D` with `G`, refute Disjunct (a), and extract `t ⊆ c ∧ t ∉ T` from Disjunct (b).
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  have hpR_Gα : restrict p α ∈ Gα :=
    (fsIter_stage_filter_basic M hBookM hBookFunc hα2 (hAllGood α hα2) hG).2.2.2.2.2 p hpG
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨s, hsB, hCaseA⟩ | ⟨t, htB, hB1, hB2⟩
  · -- Disjunct (a) contradicts `IsNowhereDenseTree T`.
    exfalso
    obtain ⟨t, htB, hst, htNotT⟩ := hTNwd.2 s hsB
    have hForced : FSInA Pα.P Pα.le F_T (restrict p α) t := by
      intro u hu hur
      obtain ⟨v, hv, hvu, w, hw, hvw⟩ := hCaseA t htB hst u hu hur
      exact ⟨v, hv, hvu, w, hw, hvw.mem_right, hvw⟩
    have hFTM := TransitiveModel.trans
      (TransitiveModel.funsIn_mem rndBinSeqs_mem (antichainsIn_mem Pα)) hFTFuns
    have htM := TransitiveModel.trans (rndBinSeqs_mem (M := M.carrier)) htB
    exact htNotT (hTEq.symm ▸ (hFTIff t htB Gα hGα).mpr
      (hForced.exists_mem hFTM htM hGα hpR_Gα))
  · -- Disjunct (b) gives `t ⊆ c` and `t ∉ T`.
    intro hInBody
    have htSubC : t ⊆ fsRandomCohenReal bitIdx seqα (genericSet P₂ G) := by
      intro z hzt
      obtain ⟨LW, hLW, htF⟩ := mem_finSeqs.mp htB
      obtain ⟨n, hnL, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
      have hnW : n ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hLW hnL
      have hpSing := hB2 n hnW b hb2 hzt
      have hSingP : apply singMap (ZFSet.pair n b) ∈ P₂.P :=
        apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hb2⟩)
      have hSingG : apply singMap (ZFSet.pair n b) ∈ G := hG.toIsFilter.upward hpG hSingP hpSing
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hb2⟩, n, hnW, b, hb2, rfl,
        apply singMap (ZFSet.pair n b), (mem_genericSet hG.toIsFilter.subset).mpr hSingG, ?_⟩
      rw [hSingApp n hnW b hb2]; exact ZFSet.mem_singleton.mpr rfl
    have htInT : t ∈ T := hInBody t htB htSubC
    obtain ⟨w, hwFT, hwGα⟩ := (hFTIff t htB Gα hGα).mp (hTEq ▸ htInT)
    obtain ⟨v, hvGα, hvr, hvw⟩ := hGα.toIsFilter.directed hpR_Gα hwGα
    exact hB1 w hwFT v (hGα.toIsFilter.subset hvGα) ⟨hvr, hvw⟩

end TopologyByExample.Forcing
