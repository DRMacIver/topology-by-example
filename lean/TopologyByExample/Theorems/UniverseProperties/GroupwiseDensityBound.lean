/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCardinals
public import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import all TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum

/-!
# The groupwise density number and the bounding number

Shelah's theorem `𝔤 ≤ 𝔟⁺`. The proof is that of his paper. The almost disjoint families come from
a matrix of maximal almost disjoint families of length `𝔥`, as in the base tree theorem of Balcar
and Simon.

## References

* S. Shelah, *Groupwise density cannot be much bigger than the unbounded number*,
  arXiv:math/0612353.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.CardinalCharacteristics

/-! ### Injective choice -/

/-- At most `𝔠` sets of size at least `𝔠` have an injective choice function. -/
theorem exists_injective_mem_of_continuum_le {T Y : Type} (hT : #T ≤ 𝔠) {S : T → Set Y}
    (hS : ∀ t, 𝔠 ≤ #(S t)) : ∃ p : T → Y, Function.Injective p ∧ ∀ t, p t ∈ S t := by
  classical
  rcases isEmpty_or_nonempty T with hT0 | hT0
  · exact ⟨isEmptyElim, fun t ↦ isEmptyElim t, isEmptyElim⟩
  let J : Type := (𝔠 : Cardinal.{0}).ord.ToType
  have hJ : #J = 𝔠 := mk_ord_toType _
  obtain ⟨f⟩ : Nonempty (T ↪ J) := (le_def _ _).mp (hT.trans_eq hJ.symm)
  have hstep (a : J) (old : ∀ b, b < a → Y) :
      ∃ y ∈ S (Function.invFun f a), ∀ b hb, old b hb ≠ y := by
    by_contra! hn
    have h1 : S (Function.invFun f a) ⊆ range fun b : Iio a ↦ old b.val b.property := by
      intro y hy
      obtain ⟨b, hb, h⟩ := hn y hy
      exact ⟨⟨b, hb⟩, h⟩
    refine ((hS _).trans ((mk_le_mk_of_subset h1).trans mk_range_le)).not_gt ?_
    exact (mk_Iio_lt a (by simp [J])).trans_eq hJ
  choose step hmem hne using hstep
  let q : J → Y := wellFounded_lt.fix step
  have hq (a : J) : q a = step a fun b _ ↦ q b := WellFounded.fix_eq _ _ _
  have hlt {a b : J} (h : b < a) : q b ≠ q a := by
    rw [hq a]
    exact hne a (fun b _ ↦ q b) b h
  refine ⟨fun t ↦ q (f t), fun s t h ↦ ?_, fun t ↦ ?_⟩
  · by_contra hst
    rcases lt_or_gt_of_ne (f.injective.ne hst) with h' | h'
    · exact hlt h' h
    · exact hlt h' h.symm
  · have := hmem (f t) fun b _ ↦ q b
    rwa [← hq, Function.leftInverse_invFun f.injective t] at this

/-! ### Almost disjoint families with many members meeting each set -/

/-- The set reached from `D` along a finite binary sequence. -/
private def node (g : Bool → Set ℕ → Set ℕ) (D : Set ℕ) : List Bool → Set ℕ
  | [] => D
  | b :: l => node g D l ∩ g b (node g D l)

/-- The initial segments of a binary sequence, with the last entry first. -/
private def path (x : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => x n :: path x n

private theorem path_congr {x y : ℕ → Bool} : ∀ n, (∀ k < n, x k = y k) → path x n = path y n
  | 0, _ => rfl
  | n + 1, h => by
    rw [path, path, h n n.lt_succ_self, path_congr n fun k hk ↦ h k (hk.trans n.lt_succ_self)]

/-- There are `𝔥` almost disjoint families such that every infinite set meets `𝔠` of their members
in an infinite set. -/
theorem exists_almostDisjoint_families : ∃ M : distributivityNumber.ord.ToType → Set (Set ℕ),
    (∀ i, ∀ A ∈ M i, ∀ B ∈ M i, A ≠ B → (A ∩ B).Finite) ∧
      ∀ D : Set ℕ, D.Infinite →
        𝔠 ≤ #{p : distributivityNumber.ord.ToType × Set ℕ | p.2 ∈ M p.1 ∧ (D ∩ p.2).Infinite} := by
  classical
  obtain ⟨G, M, hG, hno, hMG, hMd, hMi, hMr⟩ := exists_matrix
  refine ⟨M, hMd, fun D hD ↦ ?_⟩
  -- Every infinite set is divided at some level.
  have hdiv (C : Set ℕ) : ∃ (i : distributivityNumber.ord.ToType) (g : Bool → Set ℕ), C.Infinite →
      (∀ b, g b ∈ M i ∧ (C ∩ g b).Infinite) ∧ g true ≠ g false := by
    by_cases hC : C.Infinite
    · by_contra! hn
      obtain ⟨i, hi⟩ := hno C hC
      obtain ⟨A, hA, hCA⟩ := hMi i C hC
      refine hi ((hG i).2.1 A (hMG i hA) C hC (almostSubset_iff.mpr ?_))
      by_contra hd
      obtain ⟨B, hB, hdB⟩ := hMi i _ hd
      have hCB : (C ∩ B).Infinite := hdB.mono (inter_subset_inter_left _ sdiff_subset)
      have hAB := (hn i (fun b ↦ cond b A B)).2 (by rintro (_ | _); exacts [⟨hB, hCB⟩, ⟨hA, hCA⟩])
      simp only [Bool.cond_true, Bool.cond_false] at hAB
      subst hAB
      exact hdB (finite_empty.subset fun x hx ↦ hx.1.2 hx.2)
    · obtain ⟨i, -⟩ := hno univ infinite_univ
      exact ⟨i, fun _ ↦ ∅, fun h ↦ (hC h).elim⟩
  choose lev g hg using hdiv
  let N := node (fun b C ↦ g C b) D
  have hN (l : List Bool) : (N l).Infinite := by
    induction l with
    | nil => exact hD
    | cons b l ih => exact ((hg _ ih).1 b).2
  -- The levels are bounded, as `𝔥` is not the limit of a sequence of smaller cardinals.
  obtain ⟨i, hi⟩ : ∃ i, ∀ l, lev (N l) < i := by
    by_contra! hn
    obtain ⟨A, -, hA⟩ : ∃ A ⊆ (univ : Set ℕ), A.Infinite ∧ ∀ l, ∃ B ∈ M (lev (N l)),
        A ⊆* B ∧ (B \ A).Infinite := by
      by_contra! hc
      refine (?_ : #(range fun l ↦ {A : Set ℕ | A.Infinite ∧ ∃ B ∈ M (lev (N l)),
        A ⊆* B ∧ (B \ A).Infinite}) < distributivityNumber).not_ge (csInf_le' ⟨_,
          forall_mem_range.mpr fun l ↦ denseOpenFamily_refine (hMi _),
          ⟨univ, infinite_univ, fun A hA hAi ↦ ?_⟩, rfl⟩)
      · exact (le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt
          aleph0_lt_distributivityNumber
      · obtain ⟨l, hl⟩ := hc A hA hAi
        exact ⟨_, ⟨l, rfl⟩, fun ⟨_, B, hB, hAB, hBA⟩ ↦ hBA (hl B hB hAB)⟩
    obtain ⟨j, hj⟩ := hno A hA.1
    obtain ⟨l, hl⟩ := hn j
    obtain ⟨B, hB, hAB, -⟩ := hA.2 l
    refine hj ?_
    rcases hl.eq_or_lt with rfl | hl
    · exact (hG _).2.1 B (hMG _ hB) A hA.1 hAB
    · obtain ⟨E, hE, hBE, -⟩ := hMr _ _ hl B hB
      exact (hG _).2.1 E (hMG _ hE) A hA.1 (hAB.trans hBE)
  -- Every branch has a pseudo-intersection, and it meets a member of the family at level `i`.
  have hbr (x : ℕ → Bool) : ∃ E ∈ M i, ∃ P : Set ℕ, (P ∩ E).Infinite ∧ ∀ n, P ⊆* N (path x n) := by
    have hanti : Antitone fun n ↦ N (path x n) := antitone_nat_of_succ_le fun n ↦ inter_subset_left
    obtain ⟨P, hP, hPN⟩ := hasPseudoIntersection_of_countable
      (F := range fun n ↦ N (path x n)) (fun J hJ ↦ by
        choose! k hk using fun s (hs : s ∈ J) ↦ (hJ hs : ∃ n, N (path x n) = s)
        refine (hN (path x (J.sup k))).mono (subset_iInter₂ fun s hs ↦ ?_)
        exact (hanti (Finset.le_sup hs)).trans (hk s hs).le) (countable_range _)
    obtain ⟨E, hE, hPE⟩ := hMi i P hP
    exact ⟨E, hE, P, hPE, fun n ↦ hPN _ ⟨n, rfl⟩⟩
  choose E hE P hPE hPN using hbr
  let φ (x : ℕ → Bool) : {p : distributivityNumber.ord.ToType × Set ℕ |
      p.2 ∈ M p.1 ∧ (D ∩ p.2).Infinite} := ⟨(i, E x), hE x, by
    refine ((hPE x).sdiff (almostSubset_iff.mp (hPN x 0))).mono ?_
    exact fun n hn ↦ ⟨by_contra fun h ↦ hn.2 ⟨hn.1.1, h⟩, hn.1.2⟩⟩
  have hφ : Function.Injective φ := by
    intro x y hxy
    have hExy : E x = E y := congrArg (fun p ↦ p.val.2) hxy
    by_contra hne
    obtain ⟨n, hn, hmin⟩ : ∃ n, x n ≠ y n ∧ ∀ k < n, x k = y k := by
      have h := Function.ne_iff.mp hne
      exact ⟨Nat.find h, Nat.find_spec h, fun k hk ↦ not_not.mp (Nat.find_min h hk)⟩
    set l := path x n with hl
    obtain ⟨F, hF, hEF, -⟩ := hMr _ _ (hi l) _ (hE x)
    obtain ⟨hgl, hgne⟩ := hg _ (hN l)
    -- The member at the level of the node is the chosen one.
    have key (z : ℕ → Bool) (hz : path z n = l) (hzE : E z = E x) : g (N l) (z n) = F := by
      by_contra hc
      have h1 := hPN z (n + 1)
      have h2 : (P z ∩ E x).Infinite := hzE ▸ hPE z
      refine h2 (((h1.union hEF).union (hMd _ _ (hgl (z n)).1 _ hF hc)).subset fun k hk ↦ ?_)
      by_cases hk1 : k ∈ N (path z (n + 1))
      · by_cases hk2 : k ∈ F
        · refine .inr ⟨?_, hk2⟩
          have : k ∈ g (N (path z n)) (z n) := hk1.2
          rwa [hz] at this
        · exact .inl (.inr ⟨hk.2, hk2⟩)
      · exact .inl (.inl ⟨hk.1, hk1⟩)
    have hx := key x rfl rfl
    have hy := key y (path_congr n fun k hk ↦ (hmin k hk).symm) hExy.symm
    have h := hx.trans hy.symm
    cases hxn : x n <;> cases hyn : y n <;> simp only [hxn, hyn] at h hn
    · exact hn rfl
    · exact hgne h.symm
    · exact hgne h
    · exact hn rfl
  calc 𝔠 = #(ℕ → Bool) := by simp
    _ ≤ _ := mk_le_of_injective hφ

/-! ### Interval partitions -/

/-- There are `𝔟` partitions into intervals such that, for every partition into intervals,
infinitely many intervals of one of them contain an interval of the given partition. -/
theorem exists_unbounded_partitions : ∃ (K : Type) (N : K → ℕ → ℕ), #K ≤ boundingNumber ∧
    (∀ k, StrictMono (N k)) ∧ ∀ m : ℕ → ℕ, StrictMono m →
      ∃ k, {j | ∃ i, N k j ≤ m i ∧ m (i + 1) ≤ N k (j + 1)}.Infinite := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  let hull (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f + n + 1
  have hull_lt (f n) : n < hull f n := by simp only [hull]; lia
  have hull_mono (f) {n n' : ℕ} (h : n ≤ n') : f n ≤ hull f n' := by
    have : f n ≤ (Finset.range (n' + 1)).sup f :=
      Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le h))
    simp only [hull]; lia
  let a (f : ℕ → ℕ) (j : ℕ) : ℕ := (hull f)^[j] 0
  have ha (f j) : a f (j + 1) = hull f (a f j) := Function.iterate_succ_apply' _ j 0
  have hmono (f) : StrictMono (a f) := strictMono_nat_of_lt_succ fun j ↦ by
    rw [ha]; exact hull_lt _ _
  refine ⟨F × Bool, fun k j ↦ a k.1.val (2 * j + k.2.toNat), ?_, fun k j j' h ↦ hmono _ (by lia),
    fun m hm ↦ ?_⟩
  · rw [mk_prod, lift_id, lift_id, hc, mk_bool]
    have hb : ℵ₀ ≤ boundingNumber := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingNumber
    exact (mul_le_max_of_aleph0_le_left hb).trans
      (max_le le_rfl ((natCast_lt_aleph0 (n := 2)).le.trans hb))
  obtain ⟨f, hf, hfm⟩ : ∃ f ∈ F, ¬ f ≤ᶠ[atTop] fun n ↦ m (n + 1) := by
    by_contra! hn
    exact hF ⟨_, hn⟩
  rw [EventuallyLE, not_eventually, frequently_atTop] at hfm
  -- Infinitely many intervals lie in the union of two adjacent ones.
  have hT : {j | ∃ i, a f j ≤ m i ∧ m (i + 1) ≤ a f (j + 2)}.Infinite := by
    refine infinite_of_forall_exists_gt fun j₀ ↦ ?_
    obtain ⟨n, hn, hfn⟩ := hfm (a f (j₀ + 1))
    let j := Nat.findGreatest (fun j ↦ a f j ≤ n) n
    have hj0 : a f 0 ≤ n := Nat.zero_le n
    have hj : a f j ≤ n := Nat.findGreatest_spec (P := fun j ↦ a f j ≤ n) (Nat.zero_le n) hj0
    have hj' : n < a f (j + 1) := by
      by_contra! h
      have := Nat.le_findGreatest (P := fun j ↦ a f j ≤ n) ((hmono f).le_apply.trans h) h
      exact (Nat.lt_succ_self j).not_ge this
    refine ⟨j, ⟨n, hj.trans hm.le_apply, ?_⟩, ?_⟩
    · rw [show j + 2 = j + 1 + 1 from rfl, ha]
      exact (not_le.mp hfn).le.trans (hull_mono f hj'.le)
    · have := (hmono f).lt_iff_lt.mp (hn.trans_lt hj')
      lia
  by_contra! hn
  have h1 := hn (⟨f, hf⟩, false)
  have h2 := hn (⟨f, hf⟩, true)
  refine hT (((h1.image fun j ↦ 2 * j).union (h2.image fun j ↦ 2 * j + 1)).subset ?_)
  rintro j ⟨i, h, h'⟩
  rcases Nat.even_or_odd' j with ⟨r, rfl | rfl⟩
  · exact .inl ⟨r, ⟨i, h, h'⟩, rfl⟩
  · exact .inr ⟨r, ⟨i, h, h'⟩, rfl⟩

/-! ### The bound -/

/-- **Shelah.** The groupwise density number is at most the successor of the bounding number. -/
theorem groupwiseDensityNumber_le_succ_boundingNumber :
    groupwiseDensityNumber ≤ Order.succ boundingNumber := by
  classical
  by_contra! hlt
  have hb : ℵ₀ ≤ boundingNumber := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingNumber
  have hc : Order.succ boundingNumber ≤ 𝔠 :=
    hlt.le.trans (groupwiseDensityNumber_le_dominatingNumber.trans dominatingNumber_le_continuum)
  obtain ⟨K, N, hK, hN, hKN⟩ := exists_unbounded_partitions
  obtain ⟨M, hMd, hM⟩ := exists_almostDisjoint_families
  let Q := {m : ℕ → ℕ // StrictMono m}
  let W : Type := (Order.succ boundingNumber).ord.ToType
  have hW : #W = Order.succ boundingNumber := mk_ord_toType _
  choose k hk using fun m : Q ↦ hKN m.val m.property
  let J (m : Q) : Set ℕ := {j | ∃ i, N (k m) j ≤ m.val i ∧ m.val (i + 1) ≤ N (k m) (j + 1)}
  choose! i hi using fun (m : Q) (j : ℕ) (hj : j ∈ J m) ↦ hj
  -- An interval of `N` is determined by any of its points.
  have huniq {n : ℕ → ℕ} (hn : StrictMono n) {x j j' : ℕ} (h1 : n j ≤ x) (h2 : x < n (j + 1))
      (h3 : n j' ≤ x) (h4 : x < n (j' + 1)) : j = j' := by
    have := hn.lt_iff_lt.mp (h1.trans_lt h4)
    have := hn.lt_iff_lt.mp (h3.trans_lt h2)
    lia
  have hinj (m : Q) : InjOn (i m) (J m) := fun j hj j' hj' h ↦ by
    have h1 := hi m j hj
    have h2 := hi m j' hj'
    have h3 := m.property (i m j).lt_succ_self
    rw [← h] at h2
    exact huniq (hN _) h1.1 (h3.trans_le h1.2) h2.1 (h3.trans_le h2.2)
  have hQ : #(W × Q) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, hW]
    refine (mul_le_mul' hc ((mk_subtype_le _).trans ?_)).trans (mul_eq_self aleph0_le_continuum).le
    simp
  obtain ⟨p, hp, hpS⟩ := exists_injective_mem_of_continuum_le hQ (S := fun t : W × Q ↦
    {p : distributivityNumber.ord.ToType × Set ℕ |
      p.2 ∈ M p.1 ∧ (J t.2 ∩ p.2).Infinite}) fun t ↦ hM _ (hk t.2)
  let A (t : W × Q) : Set ℕ :=
    ⋃ n ∈ i t.2 '' (J t.2 ∩ (p t).2), Ico (t.2.val n) (t.2.val (n + 1))
  let G (w : W) : Set (Set ℕ) := {X | X.Infinite ∧ ∃ m, (X \ A (w, m)).Finite}
  have hG (w : W) : GroupwiseDense (G w) := by
    refine ⟨fun _ h ↦ h.1, fun X ⟨_, m, hm⟩ Y hY hYX ↦ ⟨hY, m, (hYX.union hm).subset ?_⟩,
      fun m hm ↦ ?_⟩
    · intro n hn
      by_cases h : n ∈ X
      · exact .inr ⟨h, hn.2⟩
      · exact .inl ⟨hn.1, h⟩
    · have hI : (i ⟨m, hm⟩ '' (J ⟨m, hm⟩ ∩ (p (w, ⟨m, hm⟩)).2)).Infinite :=
        (hpS (w, ⟨m, hm⟩)).2.image ((hinj _).mono inter_subset_left)
      refine ⟨_, hI, ?_, ⟨m, hm⟩, ?_⟩
      · refine infinite_of_forall_exists_gt fun n ↦ ?_
        obtain ⟨r, hr, hnr⟩ := hI.exists_gt n
        exact ⟨m r, mem_iUnion₂.mpr ⟨r, hr, le_rfl, hm r.lt_succ_self⟩, hnr.trans_le hm.le_apply⟩
      · exact finite_empty.subset fun n hn ↦ hn.2 hn.1
  obtain ⟨X, hX⟩ := nonempty_sInter_of_lt_groupwiseDensityNumber (C := range G)
    (forall_mem_range.mpr hG) ((mk_range_le.trans_eq hW).trans_lt hlt)
  have hX' (w : W) : X ∈ G w := hX _ ⟨w, rfl⟩
  choose hXi m hm using hX'
  -- Two of the sets `A` which almost contain `X` come from one partition and one family.
  obtain ⟨v, w, hvw, h⟩ : ∃ v w, v ≠ w ∧
      (k (m v), (p (v, m v)).1) = (k (m w), (p (w, m w)).1) := by
    by_contra! hn
    have h1 : #W ≤ #(K × distributivityNumber.ord.ToType) :=
      mk_le_of_injective (f := fun w ↦ (k (m w), (p (w, m w)).1)) fun v w h ↦
        by_contra fun hne ↦ hn v w hne h
    rw [hW, mk_prod, lift_id, lift_id, mk_ord_toType] at h1
    refine (Order.lt_succ boundingNumber).not_ge (h1.trans ?_)
    exact (mul_le_mul' hK distributivityNumber_le_boundingNumber).trans (mul_eq_self hb).le
  obtain ⟨hkv, hpv⟩ := Prod.mk.inj h
  have hne : (p (v, m v)).2 ≠ (p (w, m w)).2 := fun h ↦
    hvw (congrArg Prod.fst (hp (Prod.ext hpv h)))
  have hfin : ((p (v, m v)).2 ∩ (p (w, m w)).2).Finite :=
    hMd _ _ (hpS (v, m v)).1 _ (hpv ▸ (hpS (w, m w)).1) hne
  have hA (w : W) {n : ℕ} (hn : n ∈ A (w, m w)) :
      ∃ j ∈ (p (w, m w)).2, N (k (m w)) j ≤ n ∧ n < N (k (m w)) (j + 1) := by
    obtain ⟨_, ⟨j, ⟨hj, hjp⟩, rfl⟩, h1, h2⟩ := mem_iUnion₂.mp hn
    have h := hi (m w) j hj
    exact ⟨j, hjp, h.1.trans h1, h2.trans_le h.2⟩
  refine hXi v ((((hm v).union (hm w)).union (hfin.biUnion fun j _ ↦
    finite_Iio (N (k (m v)) (j + 1)))).subset fun n hn ↦ ?_)
  by_cases h1 : n ∈ A (v, m v)
  · by_cases h2 : n ∈ A (w, m w)
    · obtain ⟨j, hj, hj1, hj2⟩ := hA v h1
      obtain ⟨j', hj', hj1', hj2'⟩ := hA w h2
      rw [← hkv] at hj1' hj2'
      obtain rfl := huniq (hN _) hj1 hj2 hj1' hj2'
      exact .inr (mem_iUnion₂.mpr ⟨j, ⟨hj, hj'⟩, hj2⟩)
    · exact .inl (.inr ⟨hn, h2⟩)
  · exact .inl (.inl ⟨hn, h1⟩)

end TopologyByExample.CardinalCharacteristics
